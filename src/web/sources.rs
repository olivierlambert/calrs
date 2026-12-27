//! Calendar sources: add, edit, test, sync, remove, write-back setup, Google connect.

use super::*;

// --- Dashboard: Sources ---

#[derive(Deserialize)]
pub(super) struct SourcesQuery {
    /// Outcome of the last "Bookings by meeting" save: `saved` or `refused`.
    destinations: Option<String>,
    /// A refused write destination (`write-calendar`).
    error: Option<String>,
}

pub(super) async fn dashboard_sources(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Query(query): Query<SourcesQuery>,
) -> impl IntoResponse {
    let user = &auth_user.user;
    let error_message = match query.error.as_deref() {
        Some("write-calendar") => {
            crate::i18n::translate(auth_user.lang, "sources-write-calendar-refused", None)
        }
        _ => String::new(),
    };

    #[allow(clippy::type_complexity)]
    let sources: Vec<(
        String,
        String,
        String,
        String,
        Option<String>,
        bool,
        Option<String>,
        String,
        String,
        Option<String>,
        Option<String>,
        Option<String>,
        bool,
    )> = sqlx::query_as(
        "SELECT cs.id, cs.name, cs.url, cs.username, cs.last_synced, cs.enabled, cs.write_calendar_href, cs.auth_type, cs.provider_type, cs.last_sync_error, cs.sync_failing_since, cs.last_full_sync, cs.managed
         FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE a.user_id = ?
         ORDER BY cs.created_at",
    )
    .bind(&user.id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    // Every calendar of the user's sources, for the synced count (#324) and
    // the write-back choices.
    let all_calendars: Vec<(String, String, Option<String>, bool, bool)> = sqlx::query_as(
        "SELECT c.source_id, c.href, c.display_name, c.sync_enabled, c.read_only
         FROM calendars c
         JOIN caldav_sources cs ON cs.id = c.source_id
         JOIN accounts a ON a.id = cs.account_id
         WHERE a.user_id = ?
         ORDER BY c.display_name",
    )
    .bind(&user.id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    let sources_ctx: Vec<minijinja::Value> = sources
        .iter()
        .map(
            |(
                id,
                name,
                url,
                username,
                last_synced,
                enabled,
                write_cal,
                auth_type,
                provider_type,
                last_sync_error,
                sync_failing_since,
                last_full_sync,
                managed,
            )| {
                let source_calendars = || all_calendars.iter().filter(|c| &c.0 == id);
                // A Microsoft source with no complete snapshot yet makes its
                // owner busy everywhere (`microsoft_coverage_gap`).
                let not_ready = *enabled
                    && provider_type == crate::providers::factory::kinds::MICROSOFT
                    && last_full_sync.is_none();
                // Write-back choices: every calendar can receive bookings,
                // synced or not (#324), except one the account cannot write
                // to, unless it is already the one configured.
                let cals: Vec<minijinja::Value> = source_calendars()
                    .filter(|(_, href, _, _, read_only)| {
                        !*read_only || write_cal.as_deref() == Some(href.as_str())
                    })
                    .map(|(_, href, display, _, _)| {
                        context! {
                            href => href,
                            name => display.as_deref().unwrap_or(href),
                        }
                    })
                    .collect();
                // Selected before the account lost write access: still
                // shown, with a warning, since its writes now fail.
                let write_calendar_read_only =
                    source_calendars().any(|(_, href, _, _, read_only)| {
                        *read_only && write_cal.as_deref() == Some(href.as_str())
                    });
                let calendar_count = source_calendars().count();
                let synced_count = source_calendars()
                    .filter(|(_, _, _, sync_enabled, _)| *sync_enabled)
                    .count();
                // Only the rendered error chain survives a sync. Match the
                // CalDAV status text, not a 401 in a calendar URL (#485).
                let check_password = !*managed
                    && provider_type == crate::providers::factory::kinds::CALDAV
                    && auth_type == "basic"
                    && last_sync_error
                        .as_deref()
                        .is_some_and(|error| error.contains("returned 401 Unauthorized"));
                context! {
                    id => id,
                    synced_count => synced_count,
                    calendar_count => calendar_count,
                    id_short => &id[..8.min(id.len())],
                    name => name,
                    url => url,
                    // A managed source's username is the shared service
                    // account: not something every user needs to read.
                    username => if *managed && user.role != "admin" { "" } else { username.as_str() },
                    last_synced => last_synced.as_deref().unwrap_or("never"),
                    last_synced_iso => utc_iso(last_synced.as_deref()),
                    // Availability is still served from the last good sync;
                    // this tells the owner it is stale (#162).
                    sync_error => last_sync_error.as_deref().unwrap_or(""),
                    check_password => check_password,
                    sync_failing_since => sync_failing_since.as_deref().unwrap_or(""),
                    enabled => enabled,
                    write_calendar_href => write_cal.as_deref().unwrap_or(""),
                    write_calendar_read_only => write_calendar_read_only,
                    not_ready => not_ready,
                    auth_type => auth_type,
                    provider_type => provider_type,
                    provider_label => crate::providers::factory::label(provider_type),
                    // Provisioned by the admin's global Exchange config.
                    managed => managed,
                    calendars => cals,
                }
            },
        )
        .collect();

    // Bookings by meeting (#47): every event type the user hosts, with the
    // calendar its confirmed bookings go to. Shown once there is a calendar
    // to choose.
    let choices = destination_choices(&state.pool, &user.id).await;
    let destination_calendars: Vec<minijinja::Value> = choices
        .iter()
        .map(|(id, name)| context! { id => id, name => name })
        .collect();
    let mut destinations: Vec<minijinja::Value> = Vec::new();
    for (id, title, team, selected, refused) in hosted_event_types(&state.pool, &user.id).await {
        // A stored choice whose source is disabled stays selected, marked
        // unavailable, so saving the page unchanged keeps it.
        let unavailable =
            unavailable_option(&state.pool, &user.id, auth_user.lang, &selected, &choices).await;
        if destination_calendars.is_empty() && unavailable.is_none() {
            continue;
        }
        destinations.push(context! {
            id => id,
            title => title,
            team => team,
            selected => selected,
            unavailable => unavailable,
            refused => refused,
        });
    }
    let destinations_status = match query.destinations.as_deref() {
        Some("saved") => "saved",
        Some("refused") => "refused",
        _ => "",
    };

    let tmpl = match state.templates.get_template("dashboard_sources.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);

    Html(
        tmpl.render(context! {
            sidebar => sidebar_context(&auth_user, "sources"),
            lang => auth_user.lang,
            sources => sources_ctx,
            error => error_message,
            destinations => destinations,
            destination_calendars => destination_calendars,
            destinations_status => destinations_status,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
            lock_user_sources => ews_admin::source_lockdown(&state, &auth_user).await.is_some(),
            is_admin => user.role == "admin",
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

#[derive(Deserialize)]
pub(super) struct SourceForm {
    _csrf: Option<String>,
    provider: Option<String>,
    /// Backend protocol: "caldav" (default) or "ews".
    #[serde(default)]
    provider_type: Option<String>,
    name: String,
    url: String,
    username: String,
    password: String,
    no_test: Option<String>,
}

/// Resolve and validate the provider type from a form input. Defaults to
/// `caldav` when the field is missing (older clients) and rejects unknown
/// values rather than silently coercing.
fn parse_provider_type(raw: Option<&str>) -> Result<String, String> {
    let value = raw
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .unwrap_or("caldav");
    match value {
        crate::providers::factory::kinds::CALDAV => Ok("caldav".to_string()),
        crate::providers::factory::kinds::EWS => Ok("ews".to_string()),
        other => Err(format!("Unknown provider type '{}'", other)),
    }
}

/// Preset list shown in the source-add form. Tuple is
/// `(id, display name, default URL, backend)`, where `backend` is `caldav`
/// or `ews`. The template uses the backend tag to keep the Backend dropdown
/// in sync with the preset choice.
fn caldav_providers() -> Vec<(&'static str, &'static str, &'static str, &'static str)> {
    vec![
        (
            "bluemind",
            "BlueMind",
            "https://mail.example.com/dav/",
            "caldav",
        ),
        (
            "nextcloud",
            "Nextcloud",
            "https://cloud.example.com/remote.php/dav",
            "caldav",
        ),
        (
            "fastmail",
            "Fastmail",
            "https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/",
            "caldav",
        ),
        ("icloud", "iCloud", "https://caldav.icloud.com/", "caldav"),
        (
            "zimbra",
            "Zimbra",
            "https://mail.example.com/dav/",
            "caldav",
        ),
        (
            "sogo",
            "SOGo",
            "https://mail.example.com/SOGo/dav/",
            "caldav",
        ),
        ("radicale", "Radicale", "https://cal.example.com/", "caldav"),
        (
            "baikal",
            "Baikal",
            "https://cal.example.com/dav.php/",
            "caldav",
        ),
        (
            "kerio",
            "Kerio Connect",
            "https://mail.example.com/caldav/",
            "caldav",
        ),
        ("google", "Google Calendar", "", "caldav"),
        (
            "exchange",
            "Microsoft Exchange on-premises (EWS)",
            "https://mail.example.com/EWS/Exchange.asmx",
            "ews",
        ),
        ("other", "Other / Generic CalDAV", "", "caldav"),
    ]
}

pub(super) async fn new_source_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
) -> Response {
    if let Some(resp) = ews_admin::source_lockdown(&state, &auth_user).await {
        return resp;
    }
    let tmpl = match state.templates.get_template("source_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e).into_response(),
    };

    let providers: Vec<minijinja::Value> = caldav_providers()
        .iter()
        .map(|(id, name, url, backend)| context! { id => id, name => name, url => url, backend => backend })
        .collect();

    let (google_configured, microsoft_configured) = oauth_connect_configured(&state).await;

    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);
    Html(
        tmpl.render(context! {
            providers => providers,
            form_provider => "bluemind",
            form_provider_type => "caldav",
            form_name => "",
            form_url => "https://mail.example.com/dav/",
            form_username => "",
            error => "",
            google_oauth2_configured => google_configured,
            microsoft_oauth2_configured => microsoft_configured,
            sidebar => sidebar_context(&auth_user, "sources"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
    .into_response()
}

/// A trigger can refuse a write without returning a SQL error.
fn require_source_write(
    result: Result<sqlx::sqlite::SqliteQueryResult, sqlx::Error>,
) -> Result<(), sqlx::Error> {
    if result?.rows_affected() == 1 {
        Ok(())
    } else {
        Err(sqlx::Error::RowNotFound)
    }
}

pub(super) async fn create_source(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Form(form): Form<SourceForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    if let Some(resp) = ews_admin::source_lockdown(&state, &auth_user).await {
        return resp;
    }
    let user = &auth_user.user;

    let account_id: Option<String> =
        sqlx::query_scalar("SELECT id FROM accounts WHERE user_id = ? LIMIT 1")
            .bind(&user.id)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None);

    let account_id = match account_id {
        Some(id) => id,
        None => {
            return render_source_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, "form-error-no-account", None),
                &form,
            )
            .await
            .into_response()
        }
    };

    let url = form.url.trim().to_string();
    let username = form.username.trim().to_string();
    let name = form.name.trim().to_string();

    if url.is_empty() || username.is_empty() || name.is_empty() || form.password.is_empty() {
        return render_source_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "form-error-all-fields-required", None),
            &form,
        )
        .await
        .into_response();
    }

    let provider_type = match parse_provider_type(form.provider_type.as_deref()) {
        Ok(p) => p,
        Err(msg) => {
            return render_source_form_error(&state, &auth_user, &msg, &form)
                .await
                .into_response();
        }
    };

    // Validate URL against SSRF (HTTPS-only, no private targets) for both
    // CalDAV and EWS — the validator is shared.
    if let Err(e) = crate::providers::factory::validate_url(&provider_type, &url) {
        return render_source_form_error(&state, &auth_user, &e.to_string(), &form)
            .await
            .into_response();
    }

    // Test connection unless skip requested
    let skip_test = form.no_test.as_deref() == Some("on");
    if !skip_test {
        let client =
            match crate::providers::build_provider(&provider_type, &url, &username, &form.password)
            {
                Ok(c) => c,
                Err(e) => {
                    return render_source_form_error(&state, &auth_user, &e.to_string(), &form)
                        .await
                        .into_response();
                }
            };
        match client.check_connection().await {
            Ok(_) => {} // fine, even if features not explicitly advertised
            Err(e) => {
                let msg = tr1(
                    auth_user.lang,
                    "form-error-connection-failed",
                    "error",
                    &e.to_string(),
                );
                return render_source_form_error(&state, &auth_user, &msg, &form)
                    .await
                    .into_response();
            }
        }
    }

    let id = uuid::Uuid::new_v4().to_string();
    let password_enc = match crate::crypto::encrypt_password(&state.secret_key, &form.password) {
        Ok(enc) => enc,
        Err(_) => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "form-error-encryption",
                None,
            ))
            .into_response()
        }
    };

    let saved = sqlx::query(
        "INSERT INTO caldav_sources (id, account_id, name, url, username, password_enc, provider_type) VALUES (?, ?, ?, ?, ?, ?, ?)",
    )
    .bind(&id)
    .bind(&account_id)
    .bind(&name)
    .bind(&url)
    .bind(&username)
    .bind(&password_enc)
    .bind(&provider_type)
    .execute(&state.pool)
    .await;

    if let Err(e) = require_source_write(saved) {
        return internal_error_response("create calendar source", &e);
    }

    tracing::info!(source_name = %name, provider = %provider_type, user = %auth_user.user.email, "calendar source added");

    discover_password_source(&state, &id).await
}

/// A new or moved source starts with no selected calendar. Read its saved
/// credentials under the same lock as the scheduler and list it for review.
async fn discover_password_source(state: &AppState, source_id: &str) -> Response {
    match run_sync_for_source(&state.pool, &state.secret_key, source_id, false).await {
        Ok((_, 0)) => Redirect::to("/dashboard/sources").into_response(),
        Ok(_) => Redirect::to(&format!(
            "/dashboard/sources/{source_id}/edit?setup=1#calendars"
        ))
        .into_response(),
        Err(e) => internal_error_response("discover calendar source", &e),
    }
}

/// A Google or Microsoft connection needs a calendar selection before
/// write-back setup. A reconnect keeps both choices. The flag tells the
/// Microsoft callback whether a background fetch has anything to read.
pub(super) async fn oauth_calendar_destination(
    pool: &SqlitePool,
    source_id: &str,
) -> Result<(String, bool), sqlx::Error> {
    let (write, listed, synced): (Option<String>, i64, i64) = sqlx::query_as(
        "SELECT cs.write_calendar_href, COUNT(c.id), COALESCE(SUM(c.sync_enabled), 0)
         FROM caldav_sources cs LEFT JOIN calendars c ON c.source_id = cs.id
         WHERE cs.id = ? GROUP BY cs.id",
    )
    .bind(source_id)
    .fetch_one(pool)
    .await?;
    let destination = if listed > 0 && synced == 0 {
        format!("/dashboard/sources/{source_id}/calendars?setup=1")
    } else if synced > 0 && write.as_deref().is_none_or(str::is_empty) {
        format!("/dashboard/sources/{source_id}/setup-write")
    } else {
        "/dashboard/sources".to_string()
    };
    Ok((destination, synced > 0))
}

/// Whether the Google and Microsoft connect cards can start a flow.
async fn oauth_connect_configured(state: &AppState) -> (bool, bool) {
    let google = sqlx::query_scalar::<_, Option<String>>(
        "SELECT google_oauth2_client_id FROM auth_config LIMIT 1",
    )
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten()
    .map(|s| !s.is_empty())
    .unwrap_or(false);
    let microsoft = crate::microsoft_oauth::load_config(&state.pool)
        .await
        .is_ok();
    (google, microsoft)
}

async fn render_source_form_error(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    error: &str,
    form: &SourceForm,
) -> Html<String> {
    let tmpl = match state.templates.get_template("source_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    let providers: Vec<minijinja::Value> = caldav_providers()
        .iter()
        .map(|(id, name, url, backend)| context! { id => id, name => name, url => url, backend => backend })
        .collect();

    let (google_configured, microsoft_configured) = oauth_connect_configured(state).await;
    let (impersonating, impersonating_name, _) = impersonation_ctx(auth_user);
    Html(
        tmpl.render(context! {
            providers => providers,
            form_provider => form.provider.as_deref().unwrap_or("other"),
            form_provider_type => form.provider_type.as_deref().unwrap_or("caldav"),
            form_name => form.name.as_str(),
            form_url => form.url.as_str(),
            form_username => form.username.as_str(),
            error => error,
            google_oauth2_configured => google_configured,
            microsoft_oauth2_configured => microsoft_configured,
            sidebar => sidebar_context(auth_user, "sources"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

/// Only the non-secret fields are shown again after an unsuccessful edit.
struct SourceEdit<'a> {
    provider_type: &'a str,
    preset: Option<&'a str>,
    name: &'a str,
    url: &'a str,
    username: &'a str,
}

/// What the calendars card of the edit page says above its list.
#[derive(Clone, Copy, PartialEq)]
enum CalendarsCard {
    Plain,
    /// Back from saving the card.
    Saved,
    /// The source was just added: nothing is synced yet, and saving runs
    /// the first sync.
    Setup,
}

/// Render the source form in editing mode with the given values.
async fn render_source_edit_form(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    source_id: &str,
    fields: SourceEdit<'_>,
    error: &str,
    card: CalendarsCard,
) -> Html<String> {
    // The card below the connection: the calendars the source lists, as
    // cached by its last sync or listing.
    let picker = match load_calendar_picker(&state.pool, source_id, &auth_user.user.id).await {
        Ok(Some(picker)) => picker,
        Ok(None) => {
            return internal_error_html("load calendar selection", &sqlx::Error::RowNotFound)
        }
        Err(e) => return internal_error_html("load calendar selection", &e),
    };

    let tmpl = match state.templates.get_template("source_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    // The preset only supplies hints. The stored protocol decides which
    // hints apply, and OAuth connections have their own reconnect flow.
    let mut presets = caldav_providers();
    presets.retain(|(id, _, _, backend)| *backend == fields.provider_type && *id != "google");
    let default_preset = if fields.provider_type == crate::providers::factory::kinds::EWS {
        "exchange"
    } else {
        "other"
    };
    let preset = fields
        .preset
        .filter(|p| presets.iter().any(|(id, ..)| id == p))
        .unwrap_or(default_preset);
    let providers: Vec<minijinja::Value> = presets
        .iter()
        .map(|(id, name, url, backend)| context! { id => id, name => name, url => url, backend => backend })
        .collect();

    let (impersonating, impersonating_name, _) = impersonation_ctx(auth_user);
    Html(
        tmpl.render(context! {
            editing => true,
            source_id => source_id,
            providers => providers,
            form_provider => preset,
            form_provider_type => fields.provider_type,
            form_name => fields.name,
            form_url => fields.url,
            form_username => fields.username,
            error => error,
            calendars => picker.values(),
            calendar_revision => picker.revision,
            sync_new => picker.sync_new,
            calendars_saved => card == CalendarsCard::Saved,
            setup => card == CalendarsCard::Setup,
            return_to => "edit",
            sidebar => sidebar_context(auth_user, "sources"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

#[derive(Deserialize)]
pub(super) struct SourceEditQuery {
    /// Back from saving the calendars card.
    saved: Option<String>,
    /// The source was just added: the calendars card runs the first sync.
    setup: Option<String>,
}

impl SourceEditQuery {
    fn card(&self) -> CalendarsCard {
        if self.setup.is_some() {
            CalendarsCard::Setup
        } else if self.saved.is_some() {
            CalendarsCard::Saved
        } else {
            CalendarsCard::Plain
        }
    }

    /// The same visit, on the calendars page.
    fn calendars_page(&self, source_id: &str) -> String {
        let query = match self.card() {
            CalendarsCard::Setup => "?setup=1",
            CalendarsCard::Saved => "?saved=1",
            CalendarsCard::Plain => "",
        };
        format!("/dashboard/sources/{source_id}/calendars{query}")
    }
}

pub(super) async fn edit_source_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Path(source_id): Path<String>,
    Query(query): Query<SourceEditQuery>,
) -> impl IntoResponse {
    let user = &auth_user.user;
    // A managed source takes its endpoint and credentials from the admin's
    // global Exchange config: there is nothing to edit on the row itself,
    // but its owner still picks its calendars.
    if ews_admin::is_managed_source(&state.pool, &user.id, &source_id).await {
        return Redirect::to(&query.calendars_page(&source_id)).into_response();
    }
    // Verify ownership and load current values.
    let source: Option<(String, String, String, String, String)> = sqlx::query_as(
        "SELECT cs.name, cs.url, cs.username, cs.auth_type, cs.provider_type
         FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE cs.id = ? AND a.user_id = ?",
    )
    .bind(&source_id)
    .bind(&user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (name, url, username, auth_type, provider_type) = match source {
        Some(s) => s,
        None => return Redirect::to("/dashboard/sources").into_response(),
    };

    // OAuth2 sources can't be edited via the basic-auth form; the only
    // useful "edit" is re-running the consent flow. Their calendars are
    // picked on the calendars page.
    if auth_type == "oauth2" {
        return Redirect::to(&query.calendars_page(&source_id)).into_response();
    }

    render_source_edit_form(
        &state,
        &auth_user,
        &source_id,
        SourceEdit {
            provider_type: &provider_type,
            preset: None,
            name: &name,
            url: &url,
            username: &username,
        },
        "",
        query.card(),
    )
    .await
    .into_response()
}

pub(super) async fn update_source(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    Form(form): Form<SourceForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;
    if ews_admin::is_managed_source(&state.pool, &user.id, &source_id).await {
        return ews_admin::forbidden(auth_user.lang, "sources-managed-no-edit");
    }

    // Confirm the source belongs to this user and grab the existing
    // password (used as fallback when the form leaves it blank).
    #[allow(clippy::type_complexity)]
    let existing: Option<(String, Option<String>, String)> = sqlx::query_as(
        "SELECT cs.password_enc, cs.auth_type, cs.provider_type
         FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE cs.id = ? AND a.user_id = ?",
    )
    .bind(&source_id)
    .bind(&user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (existing_password_enc, auth_type, provider_type) = match existing {
        Some(row) => row,
        None => return Redirect::to("/dashboard/sources").into_response(),
    };

    // OAuth2 sources don't have a password to decrypt and can't be reached
    // with basic auth — reject the update outright.
    if auth_type.as_deref() == Some("oauth2") {
        return Redirect::to("/dashboard/sources").into_response();
    }

    let url = form.url.trim().to_string();
    let username = form.username.trim().to_string();
    let name = form.name.trim().to_string();

    let render_error = async |error: &str| {
        render_source_edit_form(
            &state,
            &auth_user,
            &source_id,
            SourceEdit {
                provider_type: &provider_type,
                preset: form.provider.as_deref(),
                name: &name,
                url: &url,
                username: &username,
            },
            error,
            CalendarsCard::Plain,
        )
        .await
        .into_response()
    };

    if url.is_empty() || username.is_empty() || name.is_empty() {
        return render_error("Name, URL, and username are required.").await;
    }

    if let Err(e) = crate::providers::factory::validate_url(&provider_type, &url) {
        return render_error(&e.to_string()).await;
    }

    // Resolve the password we'll actually use for the test + storage.
    // Empty form password means "keep existing"; we decrypt the stored
    // blob so the connection test exercises the same credentials that
    // sync will use afterwards.
    let password_changed = !form.password.is_empty();
    let plaintext_password = if password_changed {
        zeroize::Zeroizing::new(form.password.clone())
    } else {
        match crate::crypto::decrypt_password(&state.secret_key, &existing_password_enc) {
            Ok(p) => p,
            Err(_) => {
                return render_error(&crate::i18n::translate(
                    auth_user.lang,
                    "error-decrypt-failed",
                    None,
                ))
                .await;
            }
        }
    };

    let skip_test = form.no_test.as_deref() == Some("on");
    if !skip_test {
        let client = match crate::providers::build_provider(
            &provider_type,
            &url,
            &username,
            &plaintext_password,
        ) {
            Ok(client) => client,
            Err(e) => return render_error(&e.to_string()).await,
        };
        if let Err(e) = client.check_connection().await {
            return render_error(&tr1(
                auth_user.lang,
                "form-error-connection-failed",
                "error",
                &e.to_string(),
            ))
            .await;
        }
    }

    let new_enc = if password_changed {
        match crate::crypto::encrypt_password(&state.secret_key, &plaintext_password) {
            Ok(enc) => Some(enc),
            Err(_) => {
                return render_error(&crate::i18n::translate(
                    auth_user.lang,
                    "form-error-encryption",
                    None,
                ))
                .await
            }
        }
    } else {
        None
    };
    let moved = match crate::commands::source::save_source_edit(
        &state.pool,
        &source_id,
        &name,
        &url,
        &username,
        new_enc.as_deref(),
    )
    .await
    {
        Ok(moved) => moved,
        Err(e) => return internal_error_response("edit calendar source", &e),
    };

    tracing::info!(
        source_id = %source_id,
        source_name = %name,
        password_changed = %password_changed,
        user = %auth_user.user.email,
        provider = %provider_type, "calendar source updated"
    );

    // With "Skip connection test" the next scheduled sync will list the
    // calendars. The old account's opt-in was cleared in the same edit.
    if moved && !skip_test {
        return discover_password_source(&state, &source_id).await;
    }

    Redirect::to("/dashboard/sources").into_response()
}

pub(super) async fn remove_source(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    let user = &auth_user.user;
    // Only an admin may remove a source the global Exchange config
    // provisioned; otherwise a user could drop the central link.
    if user.role != "admin" && ews_admin::is_managed_source(&state.pool, &user.id, &source_id).await
    {
        return ews_admin::forbidden(auth_user.lang, "sources-managed-no-remove");
    }

    // Verify source belongs to this user before deleting
    let removed = sqlx::query(
        "DELETE FROM caldav_sources WHERE id = ? AND account_id IN (SELECT id FROM accounts WHERE user_id = ?)",
    )
    .bind(&source_id)
    .bind(&user.id)
    .execute(&state.pool)
    .await;

    if let Err(e) = require_source_write(removed) {
        return internal_error_response("remove calendar source", &e);
    }

    tracing::info!(source_id = %source_id, user = %auth_user.user.email, "calendar source removed");

    Redirect::to("/dashboard/sources").into_response()
}

pub(super) async fn test_source(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let source: Option<(
        String,
        String,
        Option<String>,
        String,
        String,
        Option<String>,
        Option<String>,
        String,
    )> = sqlx::query_as(
        "SELECT cs.url, cs.username, cs.password_enc, cs.name, cs.auth_type, cs.access_token_enc, cs.token_expires_at, cs.provider_type
         FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE cs.id = ? AND a.user_id = ?",
    )
    .bind(&source_id)
    .bind(&user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (
        url,
        username,
        password_enc,
        name,
        auth_type,
        access_token_enc,
        token_expires_at,
        provider_type,
    ) = match source {
        Some(s) => s,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "error-source-not-found",
                None,
            ))
            .into_response()
        }
    };

    let label = crate::providers::factory::label(&provider_type);

    // EWS sources go through the provider trait; CalDAV (basic or OAuth2) keeps
    // the existing CaldavClient path so OAuth2 refresh + ctag stay intact.
    let result = if provider_type == crate::providers::factory::kinds::MICROSOFT {
        match crate::microsoft_oauth::build_provider_for_source(
            &state.pool,
            &state.secret_key,
            &source_id,
        )
        .await
        {
            Ok(client) => match client.check_connection().await {
                Ok(true) => {
                    crate::i18n::translate(auth_user.lang, "source-test-microsoft-ok", None)
                }
                _ => crate::i18n::translate(auth_user.lang, "source-test-microsoft-failed", None),
            },
            Err(_) => {
                crate::i18n::translate(auth_user.lang, "source-test-microsoft-credentials", None)
            }
        }
    } else if provider_type == crate::providers::factory::kinds::EWS {
        let provider = crate::ews::global::provider_for_source(
            &state.pool,
            &state.secret_key,
            &source_id,
            &url,
            &username,
            password_enc.as_deref(),
        )
        .await;
        match provider {
            Ok(None) => crate::i18n::translate(
                auth_user.lang,
                crate::ews::global::idle_reason(&state.pool, &state.secret_key, &source_id)
                    .await
                    .unwrap_or("sources-managed-global-disabled"),
                None,
            ),
            Ok(Some(client)) => match client.check_connection().await {
                Ok(true) => format!("'{}' — connection OK ({}).", name, label),
                Ok(false) => format!(
                    "'{}' — connected but {} features not explicitly advertised. Sync may still work.",
                    name, label,
                ),
                Err(e) => format!("'{}' — connection failed: {}", name, e),
            },
            Err(e) => format!("'{}' — could not build provider: {}", name, e),
        }
    } else {
        let client = match crate::oauth2_caldav::build_client_for_source(
            &state.pool,
            &state.secret_key,
            &source_id,
            &url,
            &auth_type,
            &username,
            password_enc.as_deref(),
            access_token_enc.as_deref(),
            token_expires_at.as_deref(),
        )
        .await
        {
            Ok(c) => c,
            Err(_) => {
                return Html(crate::i18n::translate(
                    auth_user.lang,
                    "error-decrypt-failed",
                    None,
                ))
                .into_response()
            }
        };
        match client.check_connection().await {
            Ok(true) => format!("'{}' — connection OK, CalDAV supported.", name),
            Ok(false) => format!(
                "'{}' — connected but CalDAV not explicitly detected. Sync may still work.",
                name
            ),
            Err(e) => format!("'{}' — connection failed: {}", name, e),
        }
    };

    // Return a simple page with back link
    let tmpl = match state.templates.get_template("source_test.html") {
        Ok(t) => t,
        Err(_) => {
            return Html(format!(
                "<p>{}</p><p><a href=\"/dashboard\">Back to dashboard</a></p>",
                result
            ))
            .into_response()
        }
    };
    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);
    Html(
        tmpl.render(context! {
            result => result,
            sidebar => sidebar_context(&auth_user, "sources"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
    .into_response()
}

/// How long the dashboard's Sync button waits for a sync of the same source
/// already running before it says so instead.
const SYNC_BUTTON_WAIT: std::time::Duration = if cfg!(test) {
    std::time::Duration::from_millis(300)
} else {
    std::time::Duration::from_secs(20)
};

/// Read credentials and clear markers only after the previous sync has
/// finished. Otherwise it can restore a ctag just before a forced fetch.
async fn run_sync_for_source(
    pool: &SqlitePool,
    key: &[u8; 32],
    source_id: &str,
    force: bool,
) -> Result<(Vec<String>, usize), sqlx::Error> {
    let lock = crate::commands::sync::source_lock(source_id).await;
    let Ok(_guard) = tokio::time::timeout(SYNC_BUTTON_WAIT, lock.lock_owned()).await else {
        return Ok((
            vec![
                "Sync not started: this source is still being synced. Try again in a minute."
                    .to_string(),
            ],
            0,
        ));
    };
    let (url, username, password, auth, access, expires, provider):
        (String, String, Option<String>, String, Option<String>, Option<String>, String) =
        sqlx::query_as("SELECT url, username, password_enc, auth_type, access_token_enc, token_expires_at, provider_type
                        FROM caldav_sources WHERE id = ?")
            .bind(source_id).fetch_one(pool).await?;
    if force {
        sqlx::query("UPDATE calendars SET sync_token = NULL, ctag = NULL WHERE source_id = ?")
            .bind(source_id)
            .execute(pool)
            .await?;
    }
    match crate::commands::sync::sync_one_source(
        pool,
        key,
        source_id,
        &url,
        &username,
        password.as_deref(),
        &auth,
        access.as_deref(),
        expires.as_deref(),
        &provider,
    )
    .await
    {
        Ok(()) => {
            let count: i64 =
                sqlx::query_scalar("SELECT COUNT(*) FROM calendars WHERE source_id = ?")
                    .bind(source_id)
                    .fetch_one(pool)
                    .await?;
            Ok((vec!["Sync complete.".to_string()], count as usize))
        }
        Err(e) => Ok((vec![format!("Sync failed: {}", e)], 0)),
    }
}

pub(super) async fn force_sync_source(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    sync_from_dashboard(&state, &auth_user, &source_id, true).await
}

pub(super) async fn sync_source(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    sync_from_dashboard(&state, &auth_user, &source_id, false).await
}

async fn sync_from_dashboard(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    sid: &str,
    force: bool,
) -> Response {
    let Some((name, _)) = owned_source(&state.pool, sid, &auth_user.user.id).await else {
        return Html(crate::i18n::translate(
            auth_user.lang,
            "error-source-not-found",
            None,
        ))
        .into_response();
    };
    tracing::info!(source_id = %sid, force, "calendar sync triggered from dashboard");
    let (messages, calendar_count) =
        match run_sync_for_source(&state.pool, &state.secret_key, sid, force).await {
            Ok(result) => result,
            Err(e) => return internal_error_response("sync calendar source", &e),
        };
    if force {
        return render_sync_result(state, auth_user, &name, &messages).into_response();
    }

    // If write_calendar_href is not yet configured and we found calendars,
    // redirect to the write-calendar setup page (onboarding flow).
    let write_href: Option<String> =
        sqlx::query_scalar("SELECT write_calendar_href FROM caldav_sources WHERE id = ?")
            .bind(sid)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None)
            .flatten();

    if write_href.is_none() && calendar_count > 0 {
        let joined_messages = messages.join("\n");
        let encoded_messages = urlencoding::encode(&joined_messages);
        return Redirect::to(&format!(
            "/dashboard/sources/{}/setup-write?sync_messages={}",
            sid, encoded_messages
        ))
        .into_response();
    }

    render_sync_result(state, auth_user, &name, &messages).into_response()
}

fn render_sync_result(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    source_name: &str,
    messages: &[String],
) -> Html<String> {
    let tmpl = match state.templates.get_template("source_test.html") {
        Ok(t) => t,
        Err(_) => {
            return Html(format!(
                "<p>{}</p><p><a href=\"/dashboard\">Back to dashboard</a></p>",
                messages.join("<br>")
            ))
        }
    };
    let (impersonating, impersonating_name, _) = impersonation_ctx(auth_user);
    Html(
        tmpl.render(context! {
            result => messages.join("\n"),
            source_name => source_name,
            sidebar => sidebar_context(auth_user, "sources"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

#[derive(Deserialize)]
pub(super) struct SetupWriteQuery {
    sync_messages: Option<String>,
}

pub(super) async fn setup_write_calendar(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Path(source_id): Path<String>,
    Query(query): Query<SetupWriteQuery>,
) -> impl IntoResponse {
    let user = &auth_user.user;

    // Fetch source name and verify ownership
    let source: Option<(String, String)> = sqlx::query_as(
        "SELECT cs.id, cs.name FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE cs.id = ? AND a.user_id = ?",
    )
    .bind(&source_id)
    .bind(&user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (_sid, source_name) = match source {
        Some(s) => s,
        None => return Redirect::to("/dashboard/sources").into_response(),
    };

    // Get calendars for this source, sorted by event count (most events first)
    let calendars: Vec<(String, Option<String>, Option<String>, i64)> = sqlx::query_as(
        "SELECT c.href, c.display_name, c.color,
                (SELECT COUNT(*) FROM events e WHERE e.calendar_id = c.id) as event_count
         FROM calendars c WHERE c.source_id = ? AND c.read_only = 0
         ORDER BY event_count DESC, c.display_name",
    )
    .bind(&source_id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    if calendars.is_empty() {
        return Redirect::to("/dashboard/sources").into_response();
    }

    let cal_values: Vec<minijinja::Value> = calendars
        .iter()
        .map(|(href, name, color, event_count)| {
            context! {
                href => href,
                name => name.as_deref().unwrap_or(href),
                color => color,
                event_count => event_count,
            }
        })
        .collect();

    let tmpl = match state.templates.get_template("source_write_setup.html") {
        Ok(t) => t,
        Err(e) => return internal_error_response("template render", &e),
    };

    Html(
        tmpl.render(context! {
            lang => auth_user.lang,
            source_id => source_id,
            source_name => source_name,
            calendars => cal_values,
            sync_messages => query.sync_messages,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
    .into_response()
}

#[derive(Deserialize)]
pub(super) struct WriteCalendarForm {
    _csrf: Option<String>,
    calendar_href: String,
}

pub(super) async fn set_write_calendar(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    Form(form): Form<WriteCalendarForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    // Verify source belongs to this user
    let owned: Option<(String,)> = sqlx::query_as(
        "SELECT cs.id FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE cs.id = ? AND a.user_id = ?",
    )
    .bind(&source_id)
    .bind(&user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    if owned.is_none() {
        return Redirect::to("/dashboard/sources").into_response();
    }

    let href = if form.calendar_href.is_empty() {
        None
    } else {
        Some(form.calendar_href)
    };
    // A destination must be one of this source's calendars that the account
    // can write to; an empty one turns write-back off. A refusal says so.
    if href.is_some() {
        let writable: bool = sqlx::query_scalar(
            "SELECT EXISTS(SELECT 1 FROM calendars WHERE source_id = ? AND href = ? AND read_only = 0)",
        )
        .bind(&source_id)
        .bind(&href)
        .fetch_one(&state.pool)
        .await
        .unwrap_or(false);
        if !writable {
            tracing::info!(source_id = %source_id, "write calendar refused: not a writable calendar of the source");
            return Redirect::to("/dashboard/sources?error=write-calendar").into_response();
        }
    }

    // A mailbox edit or a refresh may remove the calendar between the
    // form check and the write. Never reinstall a stale destination.
    let saved = sqlx::query(
        "UPDATE caldav_sources SET write_calendar_href = ?1 WHERE id = ?2 AND
         (?1 IS NULL OR EXISTS (SELECT 1 FROM calendars WHERE source_id = ?2 AND href = ?1 AND read_only = 0))",
    )
    .bind(&href).bind(&source_id).execute(&state.pool).await;

    if let Err(e) = require_source_write(saved) {
        return internal_error_response("save write calendar", &e);
    }

    tracing::info!(source_id = %source_id, "write calendar configured");

    Redirect::to("/dashboard/sources").into_response()
}

/// Save the "Bookings by meeting" choices of the sources page (#47): one
/// `et_<event type id>` field per event type, holding a calendar id or empty
/// for the source setting. Every choice is checked before any is saved: the
/// user must host the event type and own the calendar.
pub(super) async fn save_write_destinations(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Form(fields): Form<Vec<(String, String)>>,
) -> impl IntoResponse {
    let csrf = fields
        .iter()
        .find(|(name, _)| name == "_csrf")
        .map(|(_, value)| value.clone());
    if let Err(resp) = verify_csrf_token(&headers, &csrf) {
        return resp;
    }
    let user_id = &auth_user.user.id;
    let choices: Vec<(&str, &str)> = fields
        .iter()
        .filter_map(|(name, value)| Some((name.strip_prefix("et_")?, value.trim())))
        .collect();
    match set_destinations(&state.pool, user_id, &choices).await {
        Ok(true) => {
            Redirect::to("/dashboard/sources?destinations=saved#destinations").into_response()
        }
        Ok(false) => {
            tracing::warn!(%user_id, "write destination refused");
            Redirect::to("/dashboard/sources?destinations=refused#destinations").into_response()
        }
        Err(e) => internal_error_response("saving write destinations", &e),
    }
}

// --- Google Calendar OAuth2 connect flow ---

pub(super) async fn google_connect(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
) -> impl IntoResponse {
    // Load Google OAuth2 client credentials
    let creds: Option<(Option<String>, Option<String>)> = sqlx::query_as(
        "SELECT google_oauth2_client_id, google_oauth2_client_secret FROM auth_config LIMIT 1",
    )
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let client_id = match creds.and_then(|(id, _)| id).filter(|s| !s.is_empty()) {
        Some(id) => id,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "google-error-not-configured",
                None,
            ))
            .into_response();
        }
    };

    let base_url = crate::settings::base_url().unwrap_or_default();
    if base_url.is_empty() {
        return Html(crate::i18n::translate(
            auth_user.lang,
            "google-error-no-base-url",
            None,
        ))
        .into_response();
    }

    let redirect_uri = format!(
        "{}/dashboard/sources/google/callback",
        base_url.trim_end_matches('/')
    );
    let csrf_state = uuid::Uuid::new_v4().to_string();

    let auth_url =
        crate::oauth2_caldav::build_google_auth_url(&client_id, &redirect_uri, &csrf_state);

    // Store state in cookies via Set-Cookie headers (CookieJar's String→Cookie
    // conversion treats the whole formatted string as the cookie name and drops
    // attributes, so set the headers directly).
    let cookie_opts = "; HttpOnly; Secure; SameSite=Lax; Path=/; Max-Age=600";
    let state_cookie = format!("__Host-calrs_google_state={}{}", csrf_state, cookie_opts);
    let user_cookie = format!(
        "__Host-calrs_google_user={}{}",
        auth_user.user.id, cookie_opts
    );

    let mut headers = axum::http::HeaderMap::new();
    headers.append(
        axum::http::header::SET_COOKIE,
        state_cookie.parse().unwrap(),
    );
    headers.append(axum::http::header::SET_COOKIE, user_cookie.parse().unwrap());

    (headers, Redirect::to(&auth_url)).into_response()
}

#[derive(Deserialize)]
pub(super) struct GoogleCallbackQuery {
    code: Option<String>,
    state: Option<String>,
    error: Option<String>,
}

pub(super) async fn google_callback(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    jar: axum_extra::extract::CookieJar,
    Query(query): Query<GoogleCallbackQuery>,
) -> impl IntoResponse {
    // Check for errors from Google
    if let Some(error) = &query.error {
        // `error` comes from the query string: anyone can put markup in it.
        return Html(tr1(
            auth_user.lang,
            "google-error-authorization",
            "error",
            &crate::email::h(error),
        ))
        .into_response();
    }

    // Verify CSRF state
    let stored_state = jar
        .get("__Host-calrs_google_state")
        .map(|c| c.value().to_string())
        .unwrap_or_default();
    let query_state = query.state.unwrap_or_default();
    if stored_state.is_empty() || stored_state != query_state {
        return Html(crate::i18n::translate(
            auth_user.lang,
            "error-oauth-invalid-state",
            None,
        ))
        .into_response();
    }

    // Cross-tab defense-in-depth: the user cookie set at /connect must match
    // the current session. Guards against a tab swap where the OAuth flow was
    // started as user A but the callback fires while user B is logged in.
    let stored_user = jar
        .get("__Host-calrs_google_user")
        .map(|c| c.value().to_string())
        .unwrap_or_default();
    if stored_user.is_empty() || stored_user != auth_user.user.id {
        tracing::warn!(
            session_user = %auth_user.user.id,
            cookie_user = %stored_user,
            "Google OAuth2 callback: user cookie missing or does not match session"
        );
        return Html(
            "Session changed during Google authorization. Please start the connect flow again."
                .to_string(),
        )
        .into_response();
    }

    let code = match query.code {
        Some(c) => c,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "error-oauth-no-code",
                None,
            ))
            .into_response()
        }
    };

    // Load Google OAuth2 credentials
    let creds: Option<(String, String)> = sqlx::query_as(
        "SELECT google_oauth2_client_id, google_oauth2_client_secret FROM auth_config LIMIT 1",
    )
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (client_id, client_secret_enc) = match creds {
        Some(c) => c,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "error-oauth-not-configured",
                None,
            ))
            .into_response()
        }
    };

    // The stored Google OAuth2 client secret is encrypted at rest; the
    // startup migration ensures any pre-existing plaintext is upgraded
    // before we reach this path.
    let client_secret = match crate::crypto::decrypt_value(&state.secret_key, &client_secret_enc) {
        Ok(s) => s,
        Err(e) => return internal_error_response("decrypt google_oauth2 client_secret", &e),
    };

    let base_url = crate::settings::base_url().unwrap_or_default();
    let redirect_uri = format!(
        "{}/dashboard/sources/google/callback",
        base_url.trim_end_matches('/')
    );

    // Exchange code for tokens
    let (access_token, refresh_token, expires_in) =
        match crate::oauth2_caldav::exchange_google_code(
            &client_id,
            &client_secret,
            &code,
            &redirect_uri,
        )
        .await
        {
            Ok(t) => t,
            Err(e) => {
                return Html(tr1(
                    auth_user.lang,
                    "google-error-token-exchange",
                    "error",
                    &crate::email::h(&e.to_string()),
                ))
                .into_response()
            }
        };

    // Identify the Google account that authorized us; its email is what goes in the CalDAV URL.
    // The local calrs user's email is unrelated and may not match the Google account.
    let google_email = match crate::oauth2_caldav::fetch_google_email(&access_token).await {
        Ok(e) => e,
        Err(e) => {
            return Html(tr1(
                auth_user.lang,
                "google-error-account-email",
                "error",
                &crate::email::h(&e.to_string()),
            ))
            .into_response();
        }
    };
    let caldav_url = crate::oauth2_caldav::google_caldav_url_for_email(&google_email);

    // Test the CalDAV connection (PROPFIND requires the per-user URL)
    let client = crate::caldav::CaldavClient::with_bearer(&caldav_url, &access_token);
    if let Err(e) = client.check_connection().await {
        tracing::warn!(error = %e, "Google CalDAV connection test failed (non-fatal)");
    }

    // Get user's account
    let account: Option<(String,)> =
        sqlx::query_as("SELECT a.id FROM accounts a WHERE a.user_id = ? LIMIT 1")
            .bind(&auth_user.user.id)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None);

    let account_id = match account {
        Some((id,)) => id,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "error-no-scheduling-account",
                None,
            ))
            .into_response()
        }
    };

    // Encrypt tokens
    let access_token_enc = match crate::crypto::encrypt_password(&state.secret_key, &access_token) {
        Ok(enc) => enc,
        Err(_) => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "form-error-encryption",
                None,
            ))
            .into_response()
        }
    };
    let refresh_token_enc = match crate::crypto::encrypt_password(&state.secret_key, &refresh_token)
    {
        Ok(enc) => enc,
        Err(_) => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "form-error-encryption",
                None,
            ))
            .into_response()
        }
    };
    let expires_at = (chrono::Utc::now() + chrono::Duration::seconds(expires_in)).to_rfc3339();
    // Only start the first sync once the credentials have been saved (#481).
    let source_id = match save_google_source(
        &state.pool,
        &account_id,
        &google_email,
        &caldav_url,
        GoogleTokens {
            access_enc: &access_token_enc,
            refresh_enc: &refresh_token_enc,
            expires_at: &expires_at,
        },
        ews_admin::source_lockdown(&state, &auth_user).await,
        auth_user.lang,
    )
    .await
    {
        Ok(id) => id,
        Err(response) => return *response,
    };

    let calendar_count =
        match run_sync_for_source(&state.pool, &state.secret_key, &source_id, false).await {
            Ok((_, count)) => count,
            Err(e) => {
                tracing::warn!(%source_id, error = %e, "could not start Google calendar sync");
                0
            }
        };

    // Clear transient cookies. The browser only honors removal of
    // __Host-prefixed cookies when the Set-Cookie also has Secure and Path=/,
    // so emit explicit expiring headers (matches admin_stop_impersonate).
    let clear_opts = "; HttpOnly; Secure; SameSite=Lax; Path=/; Max-Age=0";
    let mut headers = axum::http::HeaderMap::new();
    headers.append(
        axum::http::header::SET_COOKIE,
        format!("__Host-calrs_google_state={}", clear_opts)
            .parse()
            .unwrap(),
    );
    headers.append(
        axum::http::header::SET_COOKIE,
        format!("__Host-calrs_google_user={}", clear_opts)
            .parse()
            .unwrap(),
    );

    let redirect = if calendar_count > 0 {
        match oauth_calendar_destination(&state.pool, &source_id).await {
            Ok((destination, _)) => Redirect::to(&destination),
            Err(error) => {
                tracing::warn!(%source_id, %error, "could not read Google calendar selection");
                Redirect::to("/dashboard/sources")
            }
        }
    } else {
        Redirect::to("/dashboard/sources")
    };
    (headers, redirect).into_response()
}

pub(super) struct GoogleTokens<'a> {
    pub(super) access_enc: &'a str,
    pub(super) refresh_enc: &'a str,
    pub(super) expires_at: &'a str,
}

pub(super) async fn save_google_source(
    pool: &SqlitePool,
    account_id: &str,
    google_email: &str,
    caldav_url: &str,
    tokens: GoogleTokens<'_>,
    creation_blocked: Option<Response>,
    lang: &str,
) -> Result<String, Box<Response>> {
    let save_error = |error: sqlx::Error| {
        tracing::error!(%account_id, %error, "could not save Google Calendar credentials");
        Box::new(
            (
                axum::http::StatusCode::INTERNAL_SERVER_ERROR,
                Html(tr1(
                    lang,
                    "admin-resource-credentials-failed",
                    "error",
                    &crate::i18n::translate(lang, "auth-error-internal", None),
                )),
            )
                .into_response(),
        )
    };

    // The per-user CalDAV URL identifies the linked Google account. Only a
    // successful lookup with no match permits creating a new source.
    let existing: Option<String> = sqlx::query_scalar(
        "SELECT id FROM caldav_sources WHERE account_id = ? AND auth_type = 'oauth2' AND oauth2_provider = 'google' AND url = ? LIMIT 1",
    )
    .bind(account_id)
    .bind(caldav_url)
    .fetch_optional(pool)
    .await
    .map_err(save_error)?;

    let (source_id, result) = if let Some(id) = existing {
        let result = sqlx::query(
            "UPDATE caldav_sources SET access_token_enc = ?, refresh_token_enc = ?, token_expires_at = ?
             WHERE id = ? AND account_id = ? AND auth_type = 'oauth2' AND oauth2_provider = 'google' AND url = ?",
        )
        .bind(tokens.access_enc)
        .bind(tokens.refresh_enc)
        .bind(tokens.expires_at)
        .bind(&id)
        .bind(account_id)
        .bind(caldav_url)
        .execute(pool)
        .await;
        (id, result)
    } else {
        // The admin's lock only applies to first-time connections.
        if let Some(response) = creation_blocked {
            return Err(Box::new(response));
        }
        let id = uuid::Uuid::new_v4().to_string();
        let result = sqlx::query(
            "INSERT INTO caldav_sources (id, account_id, name, url, username, auth_type, oauth2_provider, access_token_enc, refresh_token_enc, token_expires_at)
             VALUES (?, ?, 'Google Calendar', ?, ?, 'oauth2', 'google', ?, ?, ?)",
        )
        .bind(&id)
        .bind(account_id)
        .bind(caldav_url)
        .bind(google_email)
        .bind(tokens.access_enc)
        .bind(tokens.refresh_enc)
        .bind(tokens.expires_at)
        .execute(pool)
        .await;
        (id, result)
    };

    if result.map_err(save_error)?.rows_affected() != 1 {
        return Err(save_error(sqlx::Error::RowNotFound));
    }
    tracing::info!(%account_id, %source_id, "Google Calendar source saved via OAuth2");
    Ok(source_id)
}

// --- Calendars synced by a source (#324) ---

/// The name and write calendar of source `source_id`, if `user_id` owns it.
async fn owned_source(
    pool: &SqlitePool,
    source_id: &str,
    user_id: &str,
) -> Option<(String, Option<String>)> {
    sqlx::query_as(
        "SELECT cs.name, cs.write_calendar_href FROM caldav_sources cs
         JOIN accounts a ON a.id = cs.account_id
         WHERE cs.id = ? AND a.user_id = ?",
    )
    .bind(source_id)
    .bind(user_id)
    .fetch_optional(pool)
    .await
    .unwrap_or(None)
}

#[derive(sqlx::FromRow)]
struct PickerCalendar {
    id: String,
    href: String,
    display_name: Option<String>,
    color: Option<String>,
    sync_enabled: bool,
    sync_generation: i64,
    event_count: i64,
}

struct CalendarPicker {
    source_name: String,
    write_href: Option<String>,
    managed: bool,
    sync_new: bool,
    revision: String,
    calendars: Vec<PickerCalendar>,
}

impl CalendarPicker {
    /// Read the source and its choices from a single snapshot, both when
    /// drawing the picker and when verifying the submitted revision.
    async fn read(
        conn: &mut sqlx::SqliteConnection,
        source_id: &str,
        user_id: &str,
    ) -> Result<Option<Self>, sqlx::Error> {
        use sha2::{Digest, Sha256};

        let source = sqlx::query_as::<
            _,
            (
                String,
                Option<String>,
                bool,
                bool,
                String,
                String,
                Option<String>,
            ),
        >(
            "SELECT cs.name, cs.write_calendar_href, cs.managed, cs.sync_new_calendars,
                    cs.url, cs.username, cs.impersonate_email
             FROM caldav_sources cs JOIN accounts a ON a.id = cs.account_id
             WHERE cs.id = ? AND a.user_id = ?",
        )
        .bind(source_id)
        .bind(user_id)
        .fetch_optional(&mut *conn)
        .await?;
        let Some((source_name, write_href, managed, sync_new, url, username, mailbox)) = source
        else {
            return Ok(None);
        };
        let calendars = sqlx::query_as::<_, PickerCalendar>(
            "SELECT c.id, c.href, c.display_name, c.color, c.sync_enabled, c.sync_generation,
                    (SELECT COUNT(*) FROM events e WHERE e.calendar_id = c.id) AS event_count
             FROM calendars c WHERE c.source_id = ?
             ORDER BY c.display_name, c.href, c.id",
        )
        .bind(source_id)
        .fetch_all(conn)
        .await?;

        // A source can move to another account, even while the list is
        // empty. Include the connection identity without exposing it in the
        // form. Ordinary syncs changing only event counts must not invalidate it.
        let selection: Vec<_> = calendars
            .iter()
            .map(|c| (&c.id, c.sync_enabled, c.sync_generation))
            .collect();
        let snapshot =
            serde_json::json!([source_id, url, username, mailbox, managed, sync_new, selection]);
        let revision = hex::encode(Sha256::digest(snapshot.to_string()));
        Ok(Some(Self {
            source_name,
            write_href,
            managed,
            sync_new,
            revision,
            calendars,
        }))
    }

    fn values(&self) -> Vec<minijinja::Value> {
        self.calendars
            .iter()
            .map(|cal| {
                context! {
                    id => cal.id,
                    name => cal.display_name.as_deref().unwrap_or(&cal.href),
                    // The color lands in a style attribute: only a hex color.
                    color => cal.color.as_deref().filter(|c| is_css_hex_color(c)),
                    sync_enabled => cal.sync_enabled,
                    event_count => cal.event_count,
                    is_write => self.write_href.as_deref() == Some(cal.href.as_str()),
                }
            })
            .collect()
    }
}

async fn load_calendar_picker(
    pool: &SqlitePool,
    source_id: &str,
    user_id: &str,
) -> Result<Option<CalendarPicker>, sqlx::Error> {
    let mut tx = pool.begin().await?;
    let picker = CalendarPicker::read(&mut tx, source_id, user_id).await?;
    tx.commit().await?;
    Ok(picker)
}

#[derive(Deserialize)]
pub(super) struct SourceCalendarsQuery {
    saved: Option<String>,
    /// Set on the first visit after the source was added: nothing is
    /// synced yet and saving runs the first sync.
    setup: Option<String>,
}

pub(super) async fn source_calendars_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Path(source_id): Path<String>,
    Query(query): Query<SourceCalendarsQuery>,
) -> impl IntoResponse {
    let picker = match load_calendar_picker(&state.pool, &source_id, &auth_user.user.id).await {
        Ok(Some(picker)) => picker,
        Ok(None) => return Redirect::to("/dashboard/sources").into_response(),
        Err(e) => return internal_error_response("load calendar selection", &e),
    };

    let tmpl = match state.templates.get_template("source_calendars.html") {
        Ok(t) => t,
        Err(e) => return internal_error_response("template render", &e),
    };
    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);
    Html(
        tmpl.render(context! {
            sidebar => sidebar_context(&auth_user, "sources"),
            lang => auth_user.lang,
            source_id => source_id,
            source_name => picker.source_name,
            calendars => picker.values(),
            calendar_revision => picker.revision,
            managed => picker.managed,
            sync_new => picker.sync_new,
            saved => query.saved.is_some(),
            setup => query.setup.is_some(),
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
    .into_response()
}

/// `#rgb`, `#rgba`, `#rrggbb` or `#rrggbbaa`, the forms CalDAV servers send.
fn is_css_hex_color(value: &str) -> bool {
    value.strip_prefix('#').is_some_and(|hex| {
        matches!(hex.len(), 3 | 4 | 6 | 8) && hex.chars().all(|c| c.is_ascii_hexdigit())
    })
}

#[derive(Deserialize)]
pub(super) struct SourceCalendarsForm {
    _csrf: Option<String>,
    calendar_revision: Option<String>,
    /// Ids of the calendars to sync, one repeated field per checked box.
    /// Every other calendar of the source is turned off.
    #[serde(default)]
    sync: Vec<String>,
    /// Checkbox: calendars the source lists later start synced.
    sync_new: Option<String>,
    /// Hidden field of the card on the edit page: go back there.
    return_to: Option<String>,
    /// Hidden field of the setup visit: save, then run the first sync.
    setup: Option<String>,
}

pub(super) async fn update_source_calendars(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(source_id): Path<String>,
    axum_extra::extract::Form(form): axum_extra::extract::Form<SourceCalendarsForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let mut tx = match state.pool.begin().await {
        Ok(tx) => tx,
        Err(e) => return internal_error_response("begin calendar selection", &e),
    };
    let picker = match CalendarPicker::read(&mut tx, &source_id, &auth_user.user.id).await {
        Ok(Some(picker)) => picker,
        Ok(None) => return Redirect::to("/dashboard/sources").into_response(),
        Err(e) => return internal_error_response("read calendar selection", &e),
    };
    // Missing checkboxes mean "disable", but only for the exact selection
    // displayed to this user. A stale page cannot opt a new mailbox in.
    if form.calendar_revision.as_deref() != Some(picker.revision.as_str()) {
        return (
            axum::http::StatusCode::CONFLICT,
            crate::i18n::translate(auth_user.lang, "directory-error", None),
        )
            .into_response();
    }
    let choices: Vec<_> = picker
        .calendars
        .into_iter()
        .map(|cal| {
            let enabled = form.sync.contains(&cal.id);
            (cal.id, enabled)
        })
        .collect();
    match crate::commands::sync::save_calendar_selection_tx(
        tx,
        &source_id,
        &choices,
        Some(form.sync_new.is_some()),
    )
    .await
    {
        Ok(true) => {}
        Ok(false) => {
            return internal_error_response("save calendar selection", &sqlx::Error::RowNotFound)
        }
        Err(e) => return internal_error_response("save calendar selection", &e),
    }
    tracing::info!(source_id = %source_id, synced = form.sync.len(), sync_new = form.sync_new.is_some(), "calendar selection saved");

    if form.setup.is_some() {
        return first_sync_after_setup(&state, &source_id).await;
    }
    if form.return_to.as_deref() == Some("edit") {
        return Redirect::to(&format!(
            "/dashboard/sources/{source_id}/edit?saved=1#calendars"
        ))
        .into_response();
    }
    Redirect::to(&format!("/dashboard/sources/{source_id}/calendars?saved=1")).into_response()
}

/// Save and sync uses the same locking and fresh credentials as Sync.
async fn first_sync_after_setup(state: &AppState, source_id: &str) -> Response {
    let (messages, calendar_count) =
        match run_sync_for_source(&state.pool, &state.secret_key, source_id, false).await {
            Ok(result) => result,
            Err(e) => return internal_error_response("sync calendar source", &e),
        };

    if calendar_count == 0 {
        return Redirect::to("/dashboard/sources").into_response();
    }
    let encoded_messages = urlencoding::encode(&messages.join("\n")).into_owned();
    Redirect::to(&format!(
        "/dashboard/sources/{source_id}/setup-write?sync_messages={encoded_messages}"
    ))
    .into_response()
}
