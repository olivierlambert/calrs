//! Calendar source forms.

use super::*;

mod persistence;

async fn save_test_google_source(
    pool: &SqlitePool,
    account_id: &str,
    access: &str,
    creation_blocked: Option<Response>,
) -> Result<String, Box<Response>> {
    let email = "calendar@example.org";
    save_google_source(
        pool,
        account_id,
        email,
        &crate::oauth2_caldav::google_caldav_url_for_email(email),
        GoogleTokens {
            access_enc: access,
            refresh_enc: &format!("{access}-refresh"),
            expires_at: "2026-12-26T14:00:00+00:00",
        },
        creation_blocked,
        "en",
    )
    .await
}

#[tokio::test]
async fn google_reconnect_updates_the_existing_source_even_when_creation_is_locked() {
    let pool = setup_test_db().await;
    let (_, account, _) = seed_test_data(&pool).await;
    let locked = || Some(axum::http::StatusCode::FORBIDDEN.into_response());
    let refused = save_test_google_source(&pool, &account, "first", locked())
        .await
        .unwrap_err();
    assert_eq!(refused.status(), 403);
    let id = save_test_google_source(&pool, &account, "first", None)
        .await
        .unwrap();
    let initially_enabled: bool =
        sqlx::query_scalar("SELECT sync_new_calendars FROM caldav_sources WHERE id = ?")
            .bind(&id)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert!(!initially_enabled);
    let (own, _) = seed_two_calendars(&pool, &id).await;
    sqlx::query("UPDATE calendars SET sync_enabled = 0 WHERE source_id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(
        oauth_calendar_destination(&pool, &id).await.unwrap(),
        (format!("/dashboard/sources/{id}/calendars?setup=1"), false)
    );
    crate::commands::sync::save_calendar_selection(&pool, &id, &[(own, true)], Some(true))
        .await
        .unwrap();
    assert_eq!(
        oauth_calendar_destination(&pool, &id).await.unwrap(),
        (format!("/dashboard/sources/{id}/setup-write"), true)
    );
    sqlx::query("UPDATE caldav_sources SET write_calendar_href = '/cals/mine/' WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    let updated = save_test_google_source(&pool, &account, "second", locked())
        .await
        .unwrap();
    assert_eq!(updated, id);
    assert_eq!(
        oauth_calendar_destination(&pool, &id).await.unwrap(),
        ("/dashboard/sources".into(), true)
    );
    let selection: Vec<(String, bool, bool)> = sqlx::query_as(
        "SELECT c.href, c.sync_enabled, cs.sync_new_calendars FROM calendars c
         JOIN caldav_sources cs ON cs.id = c.source_id WHERE cs.id = ? ORDER BY c.href",
    )
    .bind(&id)
    .fetch_all(&pool)
    .await
    .unwrap();
    assert_eq!(
        selection,
        [
            ("/cals/colleague/".into(), false, true),
            ("/cals/mine/".into(), true, true)
        ]
    );
    let rows: Vec<(String, String, String)> = sqlx::query_as(
        "SELECT access_token_enc, refresh_token_enc, token_expires_at FROM caldav_sources",
    )
    .fetch_all(&pool)
    .await
    .unwrap();
    assert_eq!(rows.len(), 1);
    assert_eq!(rows[0].0, "second");
    assert_eq!(rows[0].1, "second-refresh");
    assert_eq!(rows[0].2, "2026-12-26T14:00:00+00:00");
}

#[tokio::test]
async fn google_source_write_failure_or_zero_rows_never_returns_a_source_to_sync() {
    for operation in ["INSERT", "UPDATE"] {
        for refusal in ["RAISE(ABORT, 'private database detail')", "RAISE(IGNORE)"] {
            // Keep each injected failure on its own connection and schema.
            // No cached statement can outlive a dropped or replaced trigger.
            let pool = setup_test_db_with(1).await;
            let (_, account, _) = seed_test_data(&pool).await;
            let expected = if operation == "UPDATE" {
                save_test_google_source(&pool, &account, "original", None)
                    .await
                    .unwrap();
                vec!["original"]
            } else {
                vec![]
            };
            sqlx::query(&format!(
                "CREATE TRIGGER refuse_tokens BEFORE {operation} ON caldav_sources
                 BEGIN SELECT {refusal}; END"
            ))
            .execute(&pool)
            .await
            .unwrap();
            let response = save_test_google_source(&pool, &account, "new-secret", None)
                .await
                .unwrap_err();
            assert_eq!(response.status(), 500);
            let body = body_string(*response).await;
            assert!(body.contains("Could not store credentials"));
            assert!(!body.contains("new-secret"));
            assert!(!body.contains("private database detail"));
            let stored: Vec<String> =
                sqlx::query_scalar("SELECT access_token_enc FROM caldav_sources")
                    .fetch_all(&pool)
                    .await
                    .unwrap();
            assert_eq!(stored, expected, "{operation} with {refusal}");
        }
    }
}

#[tokio::test]
async fn sources_page_returns_200() {
    let (app, _, session, _) = setup_test_app().await;
    let response = app
        .oneshot(get_authed("/dashboard/sources", &session))
        .await
        .unwrap();
    assert_eq!(response.status(), 200);
}

#[tokio::test]
async fn new_source_form_returns_200() {
    let (app, _, session, _) = setup_test_app().await;
    let response = app
        .oneshot(get_authed("/dashboard/sources/new", &session))
        .await
        .unwrap();
    assert_eq!(response.status(), 200);
    let form = body_string(response).await;
    assert!(form.contains(r#"value="kerio""#));
    assert!(form.contains(r#"id="help-kerio""#));
    assert!(form.contains("mail.example.com"));
    assert!(form.contains("Kerio Connect"));
}

/// Whether `body` has an element whose text is `text`, ignoring the
/// whitespace templates leave around it (`<button ...>\n  Save\n</button>`).
fn contains_element_text(body: &str, text: &str) -> bool {
    body.split_whitespace()
        .collect::<Vec<_>>()
        .join(" ")
        .replace("> ", ">")
        .replace(" <", "<")
        .contains(&format!(">{text}<"))
}

/// Helper for the source-edit tests: insert a caldav source for the test user.
/// Returns the source id. Encrypts with the all-zeroes test secret_key so
/// the update handler's decrypt-on-keep-existing path works. The edit
/// requests post an IP literal from TEST-NET-1 (192.0.2.0/24), which
/// `validate_caldav_url` checks without a DNS lookup, so these tests also
/// pass on a builder with no network (discussion #274).
async fn seed_source(pool: &SqlitePool, name: &str, password: &str) -> String {
    let account_id: (String,) = sqlx::query_as(
        "SELECT id FROM accounts WHERE user_id = (SELECT id FROM users WHERE username = 'testuser') LIMIT 1",
    )
    .fetch_one(pool)
    .await
    .unwrap();
    let id = uuid::Uuid::new_v4().to_string();
    let enc = crate::crypto::encrypt_password(&[0u8; 32], password).unwrap();
    sqlx::query(
        "INSERT INTO caldav_sources (id, account_id, name, url, username, password_enc) VALUES (?, ?, ?, 'https://example.com/dav/old/', 'olduser', ?)",
    )
    .bind(&id)
    .bind(&account_id.0)
    .bind(name)
    .bind(&enc)
    .execute(pool)
    .await
    .unwrap();
    id
}

#[tokio::test]
async fn edit_source_form_renders_prefilled() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "My Source", "old-pw").await;

    let response = app
        .oneshot(get_authed(
            &format!("/dashboard/sources/{}/edit", sid),
            &session,
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), 200);
    let body = body_string(response).await;
    assert!(
        body.contains("Edit calendar source"),
        "should render in editing mode"
    );
    assert!(body.contains("My Source"), "name pre-filled");
    // minijinja escapes '/' as '&#x2f;' in attribute values; check both the
    // host and a path segment (which won't include slashes).
    assert!(body.contains("example.com"), "url host pre-filled");
    assert!(
        body.contains("dav") && body.contains("old"),
        "url path pre-filled"
    );
    assert!(body.contains("olduser"), "username pre-filled");
    assert!(
        body.contains("Leave blank to keep existing"),
        "password placeholder"
    );
    assert!(body.contains(r#"value="caldav" selected"#));
    assert!(body.contains(r#"data-backend="caldav" selected>Other"#));
    assert!(!body.contains(r#"data-backend="ews""#));
}

async fn seed_ews_source(pool: &SqlitePool) -> String {
    let id = seed_source(pool, "My Exchange", "old-pw").await;
    sqlx::query("UPDATE caldav_sources SET provider_type='ews', url='https://mail.example.org/EWS/Exchange.asmx' WHERE id=?")
        .bind(&id)
        .execute(pool)
        .await
        .unwrap();
    format!("/dashboard/sources/{id}/edit")
}

fn assert_ews_edit_form(html: &str) {
    let (_, backend) = html.split_once(r#"<select id="provider_type""#).unwrap();
    assert!(backend.split_once('>').unwrap().0.contains("disabled"));
    assert!(html.contains(r#"value="ews" selected"#));
    assert!(html.contains(r#"id="url-label">EWS endpoint URL</label>"#));
    assert!(html.contains(r#"data-backend="ews" selected>Microsoft Exchange"#));
    assert!(!html.contains(r#"data-backend="caldav""#));
    assert!(!html.contains("old-pw"));
}

#[tokio::test]
async fn edit_ews_source_keeps_the_backend_and_preset_on_errors() {
    let (app, pool, session, _) = setup_test_app().await;
    let path = seed_ews_source(&pool).await;
    let page = body_string(
        app.clone()
            .oneshot(get_authed(&path, &session))
            .await
            .unwrap(),
    )
    .await;
    assert_ews_edit_form(&page);
    assert!(page.contains("mail.example.org"));
    // Older edit pages submitted the CalDAV "other" preset even for EWS.
    for url in ["", "ftp://192.0.2.10/bad"] {
        let body = format!("_csrf=edit&provider_type=caldav&provider=other&name=Edited&url={url}&username=alice&password=&no_test=on");
        let response = app
            .clone()
            .oneshot(post_form(&path, &session, "edit", &body))
            .await
            .unwrap();
        let html = body_string(response).await;
        assert_ews_edit_form(&html);
        assert!(html.contains(r#"role="alert""#));
        assert!(html.contains(r#"value="Edited""#));
    }
}

/// Only an EWS GetFolder probe succeeds. A CalDAV OPTIONS probe fails.
#[tokio::test]
async fn edit_ews_source_checks_the_stored_protocol_before_saving() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = crate::test_support::EnvGuard::new();
    std::env::set_var("CALRS_ALLOW_PRIVATE_HOSTS", "127.0.0.1");
    let (app, pool, session, _) = setup_test_app().await;
    let path = seed_ews_source(&pool).await;
    sqlx::query("UPDATE caldav_sources SET sync_new_calendars = 1")
        .execute(&pool)
        .await
        .unwrap();
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let base = format!("http://{}", listener.local_addr().unwrap());
    let exchange = Router::new().route("/EWS/Exchange.asmx", axum::routing::post(|body: String| async move {
        if body.contains("<m:FindFolder ") {
            return format!(r#"<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/" xmlns:m="{}" xmlns:t="http://schemas.microsoft.com/exchange/services/2006/types">
                <s:Body><m:FindFolderResponse><m:ResponseMessages>
                <m:FindFolderResponseMessage ResponseClass="Success"><m:ResponseCode>NoError</m:ResponseCode>
                <m:RootFolder TotalItemsInView="1"><t:Folders><t:CalendarFolder>
                <t:FolderId Id="exchange-calendar" ChangeKey="CK"/><t:DisplayName>Calendar</t:DisplayName>
                </t:CalendarFolder></t:Folders></m:RootFolder>
                </m:FindFolderResponseMessage></m:ResponseMessages></m:FindFolderResponse></s:Body>
                </s:Envelope>"#, crate::ews::soap::NS_MESSAGES);
        }
        assert!(body.contains("<m:GetFolder>"));
        format!(r#"<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/" xmlns:m="{}">
            <s:Body><m:GetFolderResponse><m:ResponseMessages>
            <m:GetFolderResponseMessage ResponseClass="Success"><m:ResponseCode>NoError</m:ResponseCode>
            <m:Folders/></m:GetFolderResponseMessage></m:ResponseMessages></m:GetFolderResponse></s:Body>
            </s:Envelope>"#, crate::ews::soap::NS_MESSAGES)
    }));
    let server = tokio::spawn(async move { axum::serve(listener, exchange).await.unwrap() });
    for endpoint in ["/EWS/Exchange.asmx", "/missing"] {
        let body = format!("_csrf=edit&provider_type=caldav&provider=other&name=Updated&url={base}{endpoint}&username=olduser&password=");
        let response = app
            .clone()
            .oneshot(post_form(&path, &session, "edit", &body))
            .await
            .unwrap();
        if endpoint == "/missing" {
            let html = body_string(response).await;
            assert!(html.contains("Connection failed"));
            assert_ews_edit_form(&html);
        } else {
            assert!(response.status().is_redirection());
            assert_eq!(
                response.headers()["location"],
                format!("{path}?setup=1#calendars")
            );
        }
    }
    server.abort();
    let calendar: (String, bool, bool) = sqlx::query_as(
        "SELECT c.href, c.sync_enabled, cs.sync_new_calendars FROM calendars c
         JOIN caldav_sources cs ON cs.id = c.source_id",
    )
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(calendar, ("exchange-calendar".into(), false, false));
    let row: (String, String, String) =
        sqlx::query_as("SELECT name,provider_type,url FROM caldav_sources")
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(
        row,
        (
            "Updated".into(),
            "ews".into(),
            format!("{base}/EWS/Exchange.asmx")
        )
    );
}

fn picker_revision(body: &str) -> &str {
    body.split_once(r#"name="calendar_revision" value=""#)
        .expect("calendar revision field")
        .1
        .split_once('"')
        .unwrap()
        .0
}

async fn get_picker_revision(app: &Router, session: &str, sid: &str) -> String {
    let response = app
        .clone()
        .oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/calendars"),
            session,
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), 200);
    picker_revision(&body_string(response).await).to_owned()
}

/// The edit page lists the source's calendars in a card below the
/// connection, and saving that card comes back to the edit page.
#[tokio::test]
async fn the_edit_page_shows_the_calendars_card() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (mine, colleague) = seed_two_calendars(&pool, &sid).await;

    let body = body_string(
        app.clone()
            .oneshot(get_authed(
                &format!("/dashboard/sources/{sid}/edit"),
                &session,
            ))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains(r#"id="calendars""#));
    assert!(body.contains(&format!(r#"value="{mine}""#)));
    assert!(body.contains(&format!(r#"value="{colleague}""#)));
    assert!(body.contains(r#"<input type="hidden" name="return_to" value="edit">"#));

    let csrf = "test-csrf-edit-card";
    let revision = picker_revision(&body);
    let response = app
        .clone()
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            csrf,
            &format!("_csrf={csrf}&calendar_revision={revision}&sync={mine}&return_to=edit"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    let location = response.headers()["location"].to_str().unwrap();
    assert_eq!(
        location,
        format!("/dashboard/sources/{sid}/edit?saved=1#calendars")
    );
    let colleague_synced: bool =
        sqlx::query_scalar("SELECT sync_enabled FROM calendars WHERE id = ?")
            .bind(&colleague)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert!(!colleague_synced);

    let body = body_string(
        app.oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/edit?saved=1"),
            &session,
        ))
        .await
        .unwrap(),
    )
    .await;
    assert!(body.contains("Newly checked calendars are fetched at the next sync"));
}

#[tokio::test]
async fn update_source_changes_fields_and_keeps_password_when_blank() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "My Source", "old-pw").await;

    let csrf = "test-csrf-update-source";
    let body = format!(
        "_csrf={}&name=Renamed&url=https%3A%2F%2F192.0.2.10%2Fdav%2Fnew%2F&username=newuser&password=&no_test=on",
        csrf
    );
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{}/edit", sid),
            &session,
            csrf,
            &body,
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection() || response.status() == 200);

    let row: (String, String, String, String) =
        sqlx::query_as("SELECT name, url, username, password_enc FROM caldav_sources WHERE id = ?")
            .bind(&sid)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(row.0, "Renamed");
    assert_eq!(row.1, "https://192.0.2.10/dav/new/");
    assert_eq!(row.2, "newuser");
    // Decrypt the stored blob and confirm the password is unchanged.
    let pw = crate::crypto::decrypt_password(&[0u8; 32], &row.3)
        .unwrap()
        .to_string();
    assert_eq!(pw, "old-pw", "blank password must keep the existing one");
}

#[tokio::test]
async fn update_source_rotates_password() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "My Source", "old-pw").await;

    let csrf = "test-csrf-rotate";
    let body = format!(
        "_csrf={}&name=My+Source&url=https%3A%2F%2F192.0.2.10%2Fdav%2Fold%2F&username=olduser&password=new-pw-rotated&no_test=on",
        csrf
    );
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{}/edit", sid),
            &session,
            csrf,
            &body,
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection() || response.status() == 200);

    let enc: (String,) = sqlx::query_as("SELECT password_enc FROM caldav_sources WHERE id = ?")
        .bind(&sid)
        .fetch_one(&pool)
        .await
        .unwrap();
    let pw = crate::crypto::decrypt_password(&[0u8; 32], &enc.0)
        .unwrap()
        .to_string();
    assert_eq!(
        pw, "new-pw-rotated",
        "non-blank password must replace the existing one"
    );
}

#[tokio::test]
async fn update_source_404_for_other_user_source() {
    // The edit handler must scope by user_id; trying to edit a source the
    // current user doesn't own should redirect away (not leak/edit).
    let (app, pool, session, _) = setup_test_app().await;

    // Insert an account belonging to a *different* user, and a source under it.
    let other_user_id = uuid::Uuid::new_v4().to_string();
    let other_account_id = uuid::Uuid::new_v4().to_string();
    sqlx::query("INSERT INTO users (id, email, name, role, auth_provider, username, enabled) VALUES (?, 'other@example.com', 'Other', 'user', 'local', 'otheruser', 1)")
        .bind(&other_user_id)
        .execute(&pool).await.unwrap();
    sqlx::query("INSERT INTO accounts (id, name, email, timezone, user_id) VALUES (?, 'Other', 'other@example.com', 'UTC', ?)")
        .bind(&other_account_id)
        .bind(&other_user_id)
        .execute(&pool).await.unwrap();
    let other_sid = uuid::Uuid::new_v4().to_string();
    let enc = crate::crypto::encrypt_password(&[0u8; 32], "secret").unwrap();
    sqlx::query("INSERT INTO caldav_sources (id, account_id, name, url, username, password_enc) VALUES (?, ?, 'Other source', 'https://other.example.com/', 'someone', ?)")
        .bind(&other_sid)
        .bind(&other_account_id)
        .bind(&enc)
        .execute(&pool).await.unwrap();

    let response = app
        .oneshot(get_authed(
            &format!("/dashboard/sources/{}/edit", other_sid),
            &session,
        ))
        .await
        .unwrap();
    // Handler redirects to /dashboard/sources for unauthorised access.
    assert!(response.status().is_redirection());
}

/// A validation error re-renders the form with the connect cards as they
/// are, not as "not configured".
#[tokio::test]
async fn source_form_error_keeps_the_microsoft_card_configured() {
    let (app, pool, session, _) = setup_test_app().await;
    crate::microsoft_oauth::save_config(
        &pool,
        &[0u8; 32],
        "00000000-0000-0000-0000-000000000001",
        "secret",
        "common",
    )
    .await
    .unwrap();
    let csrf = "test-csrf-source-error";
    let response = app
        .oneshot(post_form(
            "/dashboard/sources/new",
            &session,
            csrf,
            &format!("_csrf={csrf}&name=&url=&username=&password="),
        ))
        .await
        .unwrap();
    let body = body_string(response).await;
    assert!(body.contains("action=\"/dashboard/sources/microsoft/connect\""));
}

/// A callback that fails (here a state that was never issued) renders the
/// error in the user's language with a way back to the sources page, not a
/// bare text response.
#[tokio::test]
async fn a_failed_microsoft_callback_renders_a_page_with_a_way_back() {
    let (app, pool, session, _) = setup_test_app().await;
    sqlx::query("UPDATE users SET language = 'es'")
        .execute(&pool)
        .await
        .unwrap();
    let response = app
        .oneshot(get_authed(
            "/dashboard/sources/microsoft/callback?state=unknown&code=abc",
            &session,
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), axum::http::StatusCode::BAD_REQUEST);
    assert!(response
        .headers()
        .get("content-type")
        .unwrap()
        .to_str()
        .unwrap()
        .starts_with("text/html"));
    assert_eq!(response.headers().get("cache-control").unwrap(), "no-store");
    let body = body_string(response).await;
    assert!(
        body.contains(&crate::i18n::translate("es", "microsoft-error-state", None)),
        "{body}"
    );
    // minijinja escapes the slashes; the browser reads it as /dashboard/sources.
    assert!(
        body.contains("href=\"&#x2f;dashboard&#x2f;sources\""),
        "{body}"
    );
    assert!(body.contains(&crate::i18n::translate("es", "source-calendars-back", None)));
}

#[test]
fn microsoft_sources_open_outlook_on_the_web() {
    use crate::web::dashboard::calendar_web_url;
    let graph = "https://graph.microsoft.com/v1.0";
    assert_eq!(
        calendar_web_url(
            graph,
            "oauth2",
            "microsoft",
            Some("6e4f1d3a-2b5c-4d7e-8f90-1a2b3c4d5e6f")
        ),
        "https://outlook.office.com/calendar/"
    );
    assert_eq!(
        calendar_web_url(graph, "oauth2", "microsoft", Some("4b0c4d0f0a6a3e29")),
        "https://outlook.live.com/calendar/"
    );
    assert_eq!(
        calendar_web_url(graph, "oauth2", "microsoft", None),
        "https://outlook.office.com/calendar/"
    );
    assert_eq!(
        calendar_web_url(
            "https://apidata.googleusercontent.com/caldav/v2/",
            "oauth2",
            "caldav",
            None
        ),
        "https://calendar.google.com/"
    );
}

async fn seed_calendar(pool: &SqlitePool, source: &str, href: &str, read_only: bool, events: u32) {
    let id = uuid::Uuid::new_v4().to_string();
    sqlx::query("INSERT INTO calendars (id, source_id, href, display_name, read_only) VALUES (?, ?, ?, ?, ?)")
        .bind(&id)
        .bind(source)
        .bind(href)
        .bind(format!("Calendar {href}"))
        .bind(read_only)
        .execute(pool)
        .await
        .unwrap();
    for n in 0..events {
        sqlx::query("INSERT INTO events (id, calendar_id, uid, start_at, end_at) VALUES (?, ?, ?, '20260101T090000Z', '20260101T100000Z')")
            .bind(uuid::Uuid::new_v4().to_string())
            .bind(&id)
            .bind(format!("{href}-{n}"))
            .execute(pool)
            .await
            .unwrap();
    }
}

/// A colleague's calendar shared read-only is not offered for write-back,
/// even though it holds the most events (the setup page pre-selects the
/// busiest calendar), and a crafted form cannot select it.
#[tokio::test]
async fn read_only_calendars_are_not_write_back_choices() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Microsoft Calendar", "pw").await;
    seed_calendar(&pool, &sid, "own", false, 1).await;
    seed_calendar(&pool, &sid, "colleague", true, 5).await;

    let body = body_string(
        app.clone()
            .oneshot(get_authed(
                &format!("/dashboard/sources/{sid}/setup-write"),
                &session,
            ))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("value=\"own\" checked"), "{body}");
    assert!(!body.contains("Calendar colleague"));

    let body = body_string(
        app.clone()
            .oneshot(get_authed("/dashboard/sources", &session))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("Calendar own"));
    assert!(!body.contains("Calendar colleague"));
    // Nor can it be an event type's destination (#47).
    let calendar_id = |href: &'static str| {
        let pool = pool.clone();
        let sid = sid.clone();
        async move {
            sqlx::query_scalar::<_, String>(
                "SELECT id FROM calendars WHERE source_id = ? AND href = ?",
            )
            .bind(&sid)
            .bind(href)
            .fetch_one(&pool)
            .await
            .unwrap()
        }
    };
    let user: String = sqlx::query_scalar("SELECT id FROM users WHERE username = 'testuser'")
        .fetch_one(&pool)
        .await
        .unwrap();
    assert!(is_destination_choice(&pool, &user, &calendar_id("own").await).await);
    assert!(!is_destination_choice(&pool, &user, &calendar_id("colleague").await).await);

    let csrf = "csrf-read-only";
    let write_target = || async {
        sqlx::query_scalar::<_, Option<String>>(
            "SELECT write_calendar_href FROM caldav_sources WHERE id = ?",
        )
        .bind(&sid)
        .fetch_one(&pool)
        .await
        .unwrap()
    };
    for href in ["colleague", "own"] {
        app.clone()
            .oneshot(post_form(
                &format!("/dashboard/sources/{sid}/write-calendar"),
                &session,
                csrf,
                &format!("_csrf={csrf}&calendar_href={href}"),
            ))
            .await
            .unwrap();
    }
    assert_eq!(write_target().await.as_deref(), Some("own"));
    app.clone()
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/write-calendar"),
            &session,
            csrf,
            &format!("_csrf={csrf}&calendar_href=colleague"),
        ))
        .await
        .unwrap();
    assert_eq!(write_target().await.as_deref(), Some("own"));

    // Already configured before it was known to be read-only: still shown,
    // so the form does not silently read as "none".
    sqlx::query("UPDATE caldav_sources SET write_calendar_href = 'colleague' WHERE id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();
    let body = body_string(
        app.oneshot(get_authed("/dashboard/sources", &session))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("value=\"colleague\" selected"), "{body}");
    assert!(
        body.contains(&crate::i18n::translate(
            "en",
            "sources-write-calendar-read-only",
            None
        )),
        "a read-only destination is flagged"
    );
}

/// A destination that is not one of the source's calendars is refused, and
/// an empty one turns write-back off.
#[tokio::test]
async fn unknown_write_destinations_are_refused() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Microsoft Calendar", "pw").await;
    seed_calendar(&pool, &sid, "own", false, 0).await;
    let csrf = "csrf-unknown-destination";
    let target = || async {
        sqlx::query_scalar::<_, Option<String>>(
            "SELECT write_calendar_href FROM caldav_sources WHERE id = ?",
        )
        .bind(&sid)
        .fetch_one(&pool)
        .await
        .unwrap()
    };
    for (href, expected) in [
        ("own", Some("own")),
        ("not-a-calendar", Some("own")),
        ("", None),
    ] {
        let response = app
            .clone()
            .oneshot(post_form(
                &format!("/dashboard/sources/{sid}/write-calendar"),
                &session,
                csrf,
                &format!("_csrf={csrf}&calendar_href={href}"),
            ))
            .await
            .unwrap();
        assert_eq!(target().await.as_deref(), expected, "{href}");
        // A refusal says so instead of redirecting silently.
        let location = response.headers().get("location").unwrap();
        assert_eq!(
            location == "/dashboard/sources?error=write-calendar",
            href == "not-a-calendar",
            "{href}"
        );
    }
    let body = body_string(
        app.oneshot(get_authed(
            "/dashboard/sources?error=write-calendar",
            &session,
        ))
        .await
        .unwrap(),
    )
    .await;
    assert!(body.contains(
        &crate::i18n::translate("en", "sources-write-calendar-refused", None)
            .replace('\'', "&#x27;")
    ));
}

// --- Calendars synced by a source (#324) ---

/// Two calendars under `source_id`, each with one cached busy event on
/// 2026-06-18 10:00-11:30 Paris. Returns (mine, colleague) calendar ids.
async fn seed_two_calendars(pool: &SqlitePool, source_id: &str) -> (String, String) {
    let mut ids = Vec::new();
    for (href, name, color) in [
        ("/cals/mine/", "Mine", "#3b82f6"),
        ("/cals/colleague/", "Colleague", "red;background:url(x)"),
    ] {
        let cal_id = uuid::Uuid::new_v4().to_string();
        sqlx::query("INSERT INTO calendars (id, source_id, href, display_name, color, is_busy, ctag, sync_token) VALUES (?, ?, ?, ?, ?, 1, 'ctag-1', 'tok-1')")
            .bind(&cal_id).bind(source_id).bind(href).bind(name).bind(color)
            .execute(pool).await.unwrap();
        sqlx::query("INSERT INTO events (id, calendar_id, uid, summary, start_at, end_at, all_day, timezone, status, transp) VALUES (?, ?, ?, 'Busy', '20260618T100000', '20260618T113000', 0, 'Europe/Paris', 'CONFIRMED', 'OPAQUE')")
            .bind(uuid::Uuid::new_v4().to_string()).bind(&cal_id).bind(format!("ev-{name}"))
            .execute(pool).await.unwrap();
        ids.push(cal_id);
    }
    (ids.remove(0), ids.remove(0))
}

async fn busy_on_june_18(pool: &SqlitePool, user_id: &str) -> usize {
    let paris: Tz = "Europe/Paris".parse().unwrap();
    fetch_busy_times_for_user(
        pool,
        user_id,
        dt(2026, 6, 18, 9, 0),
        dt(2026, 6, 18, 12, 0),
        paris,
        None,
    )
    .await
    .len()
}

#[tokio::test]
async fn source_calendars_page_lists_calendars_with_their_state() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (mine, colleague) = seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE calendars SET sync_enabled = 0 WHERE id = ?")
        .bind(&colleague)
        .execute(&pool)
        .await
        .unwrap();

    let response = app
        .oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), 200);
    let body = body_string(response).await;
    assert!(body.contains("Calendars to sync"));
    assert!(body.contains("Select all") && body.contains("Select none"));
    assert!(body.contains(&format!("value=\"{mine}\" checked")));
    assert!(body.contains(&format!("value=\"{colleague}\" >")));
    // A hex color is drawn, anything else never reaches the style attribute.
    assert!(body.contains("background: #3b82f6"));
    assert!(!body.contains("url(x)"));
}

#[tokio::test]
async fn saving_the_calendar_selection_stops_syncing_the_unchecked_ones() {
    let (app, pool, session, _) = setup_test_app().await;
    let user_id: String = sqlx::query_scalar("SELECT id FROM users WHERE username = 'testuser'")
        .fetch_one(&pool)
        .await
        .unwrap();
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (mine, colleague) = seed_two_calendars(&pool, &sid).await;
    assert_eq!(busy_on_june_18(&pool, &user_id).await, 2);

    let csrf = "test-csrf-calendars";
    let revision = get_picker_revision(&app, &session, &sid).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            csrf,
            &format!("_csrf={csrf}&calendar_revision={revision}&sync={mine}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());

    let state: Vec<(String, bool, Option<String>, Option<String>, i64)> = sqlx::query_as(
        "SELECT c.id, c.sync_enabled, c.ctag, c.sync_token,
                (SELECT COUNT(*) FROM events e WHERE e.calendar_id = c.id)
         FROM calendars c WHERE c.source_id = ?",
    )
    .bind(&sid)
    .fetch_all(&pool)
    .await
    .unwrap();
    for (id, enabled, ctag, token, events) in &state {
        if id == &mine {
            // Unchanged: still synced, sync state and events kept.
            assert!(*enabled);
            assert_eq!(ctag.as_deref(), Some("ctag-1"));
            assert_eq!(token.as_deref(), Some("tok-1"));
            assert_eq!(*events, 1);
        } else {
            assert_eq!(id, &colleague);
            assert!(!*enabled);
            assert!(ctag.is_none() && token.is_none());
            assert_eq!(*events, 0, "the unsynced calendar's events are dropped");
        }
    }
    assert_eq!(
        busy_on_june_18(&pool, &user_id).await,
        1,
        "only the synced calendar blocks"
    );

    // Even an event a sync in flight wrote back never blocks.
    sqlx::query("INSERT INTO events (id, calendar_id, uid, summary, start_at, end_at, all_day, timezone, status, transp) VALUES ('late', ?, 'late', 'Busy', '20260618T100000', '20260618T113000', 0, 'Europe/Paris', 'CONFIRMED', 'OPAQUE')")
        .bind(&colleague)
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(busy_on_june_18(&pool, &user_id).await, 1);
}

/// An event type whose conflict calendars are all turned off must not end
/// up with no busy time at all: it falls back to every synced calendar,
/// as an empty selection does, so the host cannot be double-booked.
#[tokio::test]
async fn conflict_selection_of_only_unsynced_calendars_falls_back_to_all() {
    let (app, pool, session, _) = setup_test_app().await;
    let user_id: String = sqlx::query_scalar("SELECT id FROM users WHERE username = 'testuser'")
        .fetch_one(&pool)
        .await
        .unwrap();
    let et_id: String =
        sqlx::query_scalar("SELECT id FROM event_types WHERE slug = 'test-meeting'")
            .fetch_one(&pool)
            .await
            .unwrap();
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (mine, colleague) = seed_two_calendars(&pool, &sid).await;
    sqlx::query("INSERT INTO event_type_calendars (event_type_id, calendar_id) VALUES (?, ?)")
        .bind(&et_id)
        .bind(&colleague)
        .execute(&pool)
        .await
        .unwrap();

    let csrf = "test-csrf-fallback";
    let revision = get_picker_revision(&app, &session, &sid).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            csrf,
            &format!("_csrf={csrf}&calendar_revision={revision}&sync={mine}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());

    let paris: Tz = "Europe/Paris".parse().unwrap();
    let busy = fetch_busy_times_for_user(
        &pool,
        &user_id,
        dt(2026, 6, 18, 9, 0),
        dt(2026, 6, 18, 12, 0),
        paris,
        Some(&et_id),
    )
    .await;
    assert_eq!(busy.len(), 1, "the synced calendar still blocks");
}

#[tokio::test]
async fn saving_with_nothing_checked_turns_every_calendar_off() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    seed_two_calendars(&pool, &sid).await;

    let csrf = "test-csrf-none";
    let revision = get_picker_revision(&app, &session, &sid).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            csrf,
            &format!("_csrf={csrf}&calendar_revision={revision}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    let synced: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM calendars WHERE source_id = ? AND sync_enabled = 1",
    )
    .bind(&sid)
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(synced, 0);
}

#[tokio::test]
async fn calendar_selection_requires_csrf_and_ownership() {
    let (app, pool, session, _) = setup_test_app().await;

    // A source owned by another user.
    let other_user_id = uuid::Uuid::new_v4().to_string();
    let other_account_id = uuid::Uuid::new_v4().to_string();
    sqlx::query("INSERT INTO users (id, email, name, role, auth_provider, username, enabled) VALUES (?, 'other@example.com', 'Other', 'user', 'local', 'otheruser', 1)")
        .bind(&other_user_id)
        .execute(&pool).await.unwrap();
    sqlx::query("INSERT INTO accounts (id, name, email, timezone, user_id) VALUES (?, 'Other', 'other@example.com', 'UTC', ?)")
        .bind(&other_account_id)
        .bind(&other_user_id)
        .execute(&pool).await.unwrap();
    let other_sid = uuid::Uuid::new_v4().to_string();
    sqlx::query("INSERT INTO caldav_sources (id, account_id, name, url, username) VALUES (?, ?, 'Other source', 'https://other.example.com/', 'someone')")
        .bind(&other_sid)
        .bind(&other_account_id)
        .execute(&pool).await.unwrap();
    seed_two_calendars(&pool, &other_sid).await;

    let csrf = "test-csrf-foreign";
    let response = app
        .clone()
        .oneshot(post_form(
            &format!("/dashboard/sources/{other_sid}/calendars"),
            &session,
            csrf,
            &format!("_csrf={csrf}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    let response = app
        .clone()
        .oneshot(get_authed(
            &format!("/dashboard/sources/{other_sid}/calendars"),
            &session,
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());

    // Own source, but the CSRF token does not match the cookie.
    let sid = seed_source(&pool, "Mine", "pw").await;
    seed_two_calendars(&pool, &sid).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            csrf,
            "_csrf=wrong",
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), 403);

    let disabled: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM calendars WHERE sync_enabled = 0")
        .fetch_one(&pool)
        .await
        .unwrap();
    assert_eq!(disabled, 0, "nothing was changed");
}

#[tokio::test]
async fn sources_dashboard_links_the_calendar_selection() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (_, colleague) = seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE calendars SET sync_enabled = 0 WHERE id = ?")
        .bind(&colleague)
        .execute(&pool)
        .await
        .unwrap();
    let response = app
        .oneshot(get_authed("/dashboard/sources", &session))
        .await
        .unwrap();
    let body = body_string(response).await;
    assert!(body.contains(&format!("/dashboard/sources/{sid}/calendars")));
    assert!(body.contains("Calendars synced: 1 of 2"));
}

/// The first visit after a source was added: nothing is synced yet, the
/// page says so and offers "Save and sync".
#[tokio::test]
async fn the_setup_visit_of_the_calendar_picker() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (mine, colleague) = seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE calendars SET sync_enabled = 0 WHERE source_id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();

    let response = app
        .oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/calendars?setup=1"),
            &session,
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), 200);
    let body = body_string(response).await;
    assert!(body.contains("nothing is fetched until you save"));
    assert!(body.contains("Save and sync"));
    assert!(body.contains(r#"<input type="hidden" name="setup" value="1">"#));
    assert!(body.contains(&format!("value=\"{mine}\" >")));
    assert!(body.contains(&format!("value=\"{colleague}\" >")));
}

/// The same visit on the edit page, where a source added with a password
/// lands: setup help, "Save and sync", and back to the edit page.
#[tokio::test]
async fn the_setup_visit_of_the_edit_page() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE calendars SET sync_enabled = 0 WHERE source_id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();

    let body = body_string(
        app.oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/edit?setup=1"),
            &session,
        ))
        .await
        .unwrap(),
    )
    .await;
    assert!(body.contains("nothing is fetched until you save"));
    assert!(contains_element_text(&body, "Save and sync"));
    assert!(body.contains(r#"<input type="hidden" name="setup" value="1">"#));
    assert!(body.contains(r#"<input type="hidden" name="return_to" value="edit">"#));
}

/// A source without a connection form (OAuth here) has its calendars
/// picked on the calendars page: its edit link goes there, setup included.
#[tokio::test]
async fn the_edit_page_of_an_oauth_source_is_its_calendars_page() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Google Calendar", "pw").await;
    sqlx::query("UPDATE caldav_sources SET auth_type = 'oauth2' WHERE id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();

    let response = app
        .oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/edit?setup=1"),
            &session,
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    assert_eq!(
        response.headers()["location"],
        format!("/dashboard/sources/{sid}/calendars?setup=1")
    );
}

/// The setting for calendars found later is off until the owner checks
/// it; saving the picker stores it, and the page shows it checked.
#[tokio::test]
async fn saving_the_picker_stores_the_setting_for_new_calendars() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    let (mine, _) = seed_two_calendars(&pool, &sid).await;

    let body = body_string(
        app.clone()
            .oneshot(get_authed(
                &format!("/dashboard/sources/{sid}/calendars?setup=1"),
                &session,
            ))
            .await
            .unwrap(),
    )
    .await;
    assert!(
        body.contains(r#"name="sync_new" value="on" >"#),
        "off until the owner checks it"
    );

    let csrf = "test-csrf-sync-new";
    let revision = picker_revision(&body);
    let response = app
        .clone()
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            csrf,
            &format!("_csrf={csrf}&calendar_revision={revision}&sync={mine}&sync_new=on"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    let sync_new: bool =
        sqlx::query_scalar("SELECT sync_new_calendars FROM caldav_sources WHERE id = ?")
            .bind(&sid)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert!(sync_new);

    let body = body_string(
        app.oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
        ))
        .await
        .unwrap(),
    )
    .await;
    assert!(body.contains(r#"name="sync_new" value="on" checked"#));
    assert!(contains_element_text(&body, "Save"));
}

/// A source with no calendar yet still renders the form, with its message.
#[tokio::test]
async fn the_picker_of_a_source_without_calendars() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;

    let body = body_string(
        app.oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
        ))
        .await
        .unwrap(),
    )
    .await;
    assert!(body.contains("No calendars found for this source yet"));
    assert!(contains_element_text(&body, "Save"));
}

/// A managed source syncs the calendars it finds later anyway: no setting.
#[tokio::test]
async fn the_picker_of_a_managed_source_has_no_setting_for_new_calendars() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Exchange", "pw").await;
    seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE caldav_sources SET managed = 1 WHERE id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();

    let body = body_string(
        app.oneshot(get_authed(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
        ))
        .await
        .unwrap(),
    )
    .await;
    assert!(!body.contains(r#"name="sync_new""#));
}

/// A source whose calendars are all off (a picker left without saving)
/// says it blocks nothing.
#[tokio::test]
async fn sources_dashboard_warns_when_no_calendar_is_synced() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Kerio", "pw").await;
    seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE calendars SET sync_enabled = 0 WHERE source_id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();
    let body = body_string(
        app.oneshot(get_authed("/dashboard/sources", &session))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("No calendar of this source is synced"));
}

/// #388: the Sync button waits a little for a sync of the same source
/// already running, then says so instead of hanging behind it.
#[tokio::test]
async fn sync_button_does_not_hang_behind_a_running_sync() {
    let (app, pool, session, _) = setup_test_app().await;
    let account: String = sqlx::query_scalar(
        "SELECT a.id FROM accounts a JOIN users u ON u.id = a.user_id WHERE u.username = 'testuser'",
    )
    .fetch_one(&pool)
    .await
    .unwrap();
    let source = uuid::Uuid::new_v4().to_string();
    sqlx::query("INSERT INTO caldav_sources (id, account_id, name, url, username, password_enc) VALUES (?, ?, 'busy', 'https://dav.example.com/', 'u', 'deadbeef')")
        .bind(&source).bind(&account).execute(&pool).await.unwrap();
    let lock = crate::commands::sync::source_lock(&source).await;
    let _being_synced = lock.lock().await;

    let csrf = "csrf-sync-busy";
    let response = tokio::time::timeout(
        std::time::Duration::from_secs(5),
        app.oneshot(post_form(
            &format!("/dashboard/sources/{source}/sync"),
            &session,
            csrf,
            &format!("_csrf={csrf}"),
        )),
    )
    .await
    .expect("the Sync button hung behind the running sync")
    .unwrap();
    assert_eq!(response.status(), 200);
    assert!(body_string(response).await.contains("still being synced"));
    let error: Option<String> =
        sqlx::query_scalar("SELECT last_sync_error_at FROM caldav_sources WHERE id = ?")
            .bind(&source)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(error, None, "no second sync ran");
}

/// Exercise the whole dashboard setup against a DAV server that records
/// each request, including the first sync after saving the picker.
#[tokio::test]
async fn password_source_setup_fetches_only_the_calendar_picked_by_the_owner() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = crate::test_support::EnvGuard::new();
    std::env::set_var("CALRS_ALLOW_PRIVATE_HOSTS", "127.0.0.1");
    let (app, pool, session, _) = setup_test_app().await;
    let (url, requests) = crate::commands::sync::spawn_two_calendar_dav().await;
    let response = app
        .clone()
        .oneshot(post_form(
            "/dashboard/sources/new",
            &session,
            "test",
            &format!("_csrf=test&name=Work&url={url}&username=alice&password=pw&no_test=on"),
        ))
        .await
        .unwrap();
    let (source, mine): (String, String) = sqlx::query_as(
        "SELECT source_id, id FROM calendars WHERE href = '/cals/mine/' AND sync_enabled = 0",
    )
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(
        response.headers()["location"],
        format!("/dashboard/sources/{source}/edit?setup=1#calendars")
    );
    assert!(requests
        .lock()
        .unwrap()
        .iter()
        .all(|r| r.starts_with("PROPFIND ")));

    let revision = get_picker_revision(&app, &session, &source).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{source}/calendars"),
            &session,
            "test",
            &format!("_csrf=test&calendar_revision={revision}&setup=1&return_to=edit&sync={mine}"),
        ))
        .await
        .unwrap();
    assert!(response.headers()["location"]
        .to_str()
        .unwrap()
        .starts_with(&format!("/dashboard/sources/{source}/setup-write?")));
    let requests = requests.lock().unwrap();
    assert!(requests.iter().any(|r| r.starts_with("REPORT /cals/mine")));
    assert!(!requests.iter().any(|r| r.contains("/cals/colleague")));
}
