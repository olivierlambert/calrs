//! Event type forms (personal and team), availability overrides, form parsing helpers.

use super::*;

/// Parse a dynamic group username string like "alice+bob+carol" into individual usernames.
/// Returns the deduplicated list, or an error if fewer than 2 valid usernames.
/// Parse a numeric form field, defaulting to `default` if empty or invalid.
fn parse_int_field(s: &str, default: i32) -> i32 {
    let trimmed = s.trim();
    if trimmed.is_empty() {
        default
    } else {
        trimmed.parse().unwrap_or(default)
    }
}

fn parse_optional_positive_int(s: &str) -> Option<i32> {
    let trimmed = s.trim();
    if trimmed.is_empty() {
        None
    } else {
        trimmed.parse::<i32>().ok().filter(|v| *v > 0)
    }
}

/// Parse a day count where zero is meaningful (a booking horizon of 0 means
/// "today only"). Blank, unparseable, or negative input stores NULL, which
/// every horizon check treats as "no limit".
pub(super) fn parse_optional_day_count(s: &str) -> Option<i32> {
    let trimmed = s.trim();
    if trimmed.is_empty() {
        None
    } else {
        trimmed.parse::<i32>().ok().filter(|v| *v >= 0)
    }
}

/// Parse and validate the bookable date range from the event type form.
/// Blank fields are no bound. A malformed date or an end before the start is
/// rejected; the error is the Fluent key of the message to show.
pub(super) fn parse_bookable_range(
    form: &EventTypeForm,
) -> Result<(Option<NaiveDate>, Option<NaiveDate>), &'static str> {
    // A field that is filled in but unreadable is an error, not "no limit":
    // silently dropping it would open the event type on every day.
    let parse = |s: &str| match s.trim() {
        "" => Ok(None),
        t => parse_optional_date(Some(t))
            .map(Some)
            .ok_or("form-error-bookable-range-invalid"),
    };
    let from = parse(&form.bookable_from)?;
    let until = parse(&form.bookable_until)?;
    match (from, until) {
        (Some(f), Some(u)) if f > u => Err("form-error-bookable-range-order"),
        range => Ok(range),
    }
}

/// Convert a (value, unit) pair from the event type form into a minute count
/// suitable for storage. Returns `None` when the value is blank, zero, or
/// invalid (no restriction). Unit defaults to minutes if missing or unknown.
fn parse_notice_to_minutes(value: &str, unit: &str) -> Option<i32> {
    let v = value.trim();
    if v.is_empty() {
        return None;
    }
    let n: i32 = match v.parse() {
        Ok(n) if n > 0 => n,
        _ => return None,
    };
    let multiplier = match unit.trim() {
        "days" => 1440,
        "hours" => 60,
        _ => 1, // minutes (default)
    };
    n.checked_mul(multiplier).filter(|m| *m > 0)
}

/// Pick the most natural unit for displaying a stored minute value back in
/// the form: divisible by 1440 → days, divisible by 60 → hours, else
/// minutes. Returns `(value, unit)`. Zero / negative / NULL all collapse to
/// `(0, "minutes")` so the form shows an empty restriction.
fn minutes_to_notice_form(min: Option<i32>) -> (i32, &'static str) {
    let m = min.unwrap_or(0);
    if m <= 0 {
        return (0, "minutes");
    }
    if m % 1440 == 0 {
        (m / 1440, "days")
    } else if m % 60 == 0 {
        (m / 60, "hours")
    } else {
        (m, "minutes")
    }
}

#[derive(Deserialize)]
pub(super) struct PriorityForm {
    _csrf: Option<String>,
    priority: String,
}

/// Single source of truth for "is this user allowed to manage this event type?"
/// Policy:
///   - Global admin: always yes.
///   - Personal event type (team_id IS NULL): account owner only.
///   - Team event type: team admin only (regular members cannot mutate).
///
/// Takes an event_type_id (not slug) to avoid slug-collision ambiguity.
pub(super) async fn can_manage_event_type(
    pool: &SqlitePool,
    user: &crate::models::User,
    event_type_id: &str,
) -> bool {
    if user.role == "admin" {
        return true;
    }
    owns_or_admins_team_of(pool, &user.id, event_type_id).await
}

/// The owner of a personal event type, or an admin of its team. No global
/// admin bypass: MCP tokens use this, so an admin's integration reaches only
/// what the admin would manage as an ordinary user.
pub(super) async fn owns_or_admins_team_of(
    pool: &SqlitePool,
    user_id: &str,
    event_type_id: &str,
) -> bool {
    sqlx::query_scalar::<_, i64>(
        "SELECT COUNT(*) FROM event_types et
         LEFT JOIN accounts a ON a.id = et.account_id
         LEFT JOIN team_members tm ON tm.team_id = et.team_id AND tm.user_id = ? AND tm.role = 'admin'
         WHERE et.id = ? AND (
             (et.team_id IS NULL AND a.user_id = ?) OR
             (et.team_id IS NOT NULL AND tm.user_id IS NOT NULL)
         )",
    )
    .bind(user_id)
    .bind(event_type_id)
    .bind(user_id)
    .fetch_one(pool)
    .await
    .unwrap_or(0)
        > 0
}

/// The ids of the event types called `slug` that `user` may manage, at most
/// two: enough to tell "exactly one" from "several". A global admin may
/// manage every event type; anyone else their own personal ones and those
/// of the teams they admin. Slugs are unique per account and per team, not
/// across them, so a slug alone can name several event types (#85,
/// FINDING-15): callers act only on exactly one.
pub(super) async fn manageable_event_type_ids_by_slug(
    pool: &SqlitePool,
    user: &crate::models::User,
    slug: &str,
) -> Vec<String> {
    let ids = if user.role == "admin" {
        sqlx::query_scalar("SELECT id FROM event_types WHERE slug = ? ORDER BY id LIMIT 2")
            .bind(slug)
            .fetch_all(pool)
            .await
    } else {
        sqlx::query_scalar(
            "SELECT id FROM (
                 SELECT et.id FROM event_types et
                 JOIN accounts a ON a.id = et.account_id
                 WHERE a.user_id = ? AND et.slug = ? AND et.team_id IS NULL
                 UNION
                 SELECT et.id FROM event_types et
                 JOIN team_members tm ON tm.team_id = et.team_id
                 WHERE tm.user_id = ? AND tm.role = 'admin' AND et.slug = ?
             )
             ORDER BY id
             LIMIT 2",
        )
        .bind(&user.id)
        .bind(slug)
        .bind(&user.id)
        .bind(slug)
        .fetch_all(pool)
        .await
    };
    ids.unwrap_or_default()
}

/// What the `{key}` of an overrides URL names. The pages are addressed by
/// event type id; a slug is the URL they had before #85, kept working only
/// when it names exactly one event type the user may manage.
pub(super) enum OverridesTarget {
    /// An event type the user may manage: (id, title, team_id).
    EventType(String, String, Option<String>),
    /// A slug naming exactly one event type the user may manage: its id.
    LegacySlug(String),
    /// Nothing the user may manage, or a slug several event types share.
    NotFound,
}

pub(super) async fn resolve_overrides_target(
    pool: &SqlitePool,
    user: &crate::models::User,
    key: &str,
) -> OverridesTarget {
    let by_id: Option<(String, String, Option<String>)> =
        sqlx::query_as("SELECT id, title, team_id FROM event_types WHERE id = ?")
            .bind(key)
            .fetch_optional(pool)
            .await
            .unwrap_or(None);
    if let Some((id, title, team_id)) = by_id {
        if can_manage_event_type(pool, user, &id).await {
            return OverridesTarget::EventType(id, title, team_id);
        }
    }
    match manageable_event_type_ids_by_slug(pool, user, key)
        .await
        .as_slice()
    {
        [id] => OverridesTarget::LegacySlug(id.clone()),
        _ => OverridesTarget::NotFound,
    }
}

/// The overrides page of event type `et_id`.
pub(super) fn overrides_url(et_id: &str) -> String {
    format!("/dashboard/event-types/{et_id}/overrides")
}

/// The phone mode persisted on an event type. A vanished row or a failed
/// read degrades to `off`, the safe default the sibling field reads use.
/// The value is normalised so whatever the column holds maps to a mode the
/// form's select knows: an unknown value must never leave the select with
/// no selected option (the browser would then render the first one).
pub(super) async fn stored_sms_phone_mode(pool: &SqlitePool, event_type_id: &str) -> String {
    match sqlx::query_scalar::<_, String>("SELECT sms_phone_mode FROM event_types WHERE id = ?")
        .bind(event_type_id)
        .fetch_optional(pool)
        .await
    {
        Ok(Some(mode)) => crate::sms::phone_mode::parse(&mode).to_string(),
        _ => crate::sms::phone_mode::OFF.to_string(),
    }
}

// --- Event type CRUD ---

#[derive(Deserialize)]
pub(super) struct EventTypeForm {
    pub(super) _csrf: Option<String>,
    pub(super) title: String,
    pub(super) slug: String,
    pub(super) description: Option<String>,
    #[serde(default)]
    pub(super) duration_min: String,
    #[serde(default)]
    slot_interval_min: String,
    #[serde(default)]
    pub(super) buffer_before: String,
    #[serde(default)]
    pub(super) buffer_after: String,
    #[serde(default)]
    pub(super) min_notice_min: String,
    pub(super) requires_confirmation: Option<String>, // checkbox: "on" or absent
    pub(super) sms_phone_mode: Option<String>,        // checkbox: "on" or absent
    // Guest email footer (#223); only honoured for users who may edit it.
    pub(super) guest_email_footer: Option<String>,
    // Lead capture: the toggle and its one-time acknowledgement ride along
    // with the rest of the form. Absent means off / not acknowledging now.
    #[serde(default)]
    pub(super) lead_capture: Option<String>,
    #[serde(default)]
    pub(super) lead_capture_acknowledged: Option<String>,
    pub(super) visibility: Option<String>, // "public", "internal", or "private"
    pub(super) location_type: Option<String>, // "link", "phone", "in_person", "custom", "jitsi_auto", "webhook_auto", "google_meet"
    pub(super) location_value: Option<String>,
    /// The landing page section, free text; absent: left as stored.
    pub(super) section: Option<String>,
    // Optional per-event-type pattern override for the jitsi_auto provider.
    // NULL/empty falls back to the org-wide default pattern from auth_config.
    meeting_pattern_override: Option<String>,
    // Availability schedule
    avail_days: Option<String>,  // comma-separated: "1,2,3,4,5"
    avail_start: Option<String>, // legacy: "09:00"
    avail_end: Option<String>,   // legacy: "17:00"
    pub(super) avail_windows: Option<String>, // "09:00-12:00,13:00-17:00"
    pub(super) avail_schedule: Option<String>, // "1:09:00-17:00;2:09:00-12:00,13:00-17:00"
    /// The booking questions (#210) as the editor's script serialises them
    /// (JSON, see `questions::EditorQuestion`). Absent: left as stored.
    pub(super) questions: Option<String>,
    /// The notes field: off, optional or required. Absent: left as stored.
    pub(super) notes_mode: Option<String>,
    // Scheduling mode (round_robin / collective)
    pub(super) scheduling_mode: Option<String>,
    // Team (optional)
    pub(super) team_id: Option<String>,
    // Calendar selection (comma-separated IDs)
    calendar_ids: Option<String>,
    // Where the editor's confirmed bookings of this event type are written
    // (#47): a calendar id, or empty for the source setting. Absent when the
    // form did not show the field, which leaves the stored choice alone.
    pub(super) write_calendar_id: Option<String>,
    pub(super) resource_ids: Option<String>,
    resource_scheduling_mode: Option<String>,
    // Reminder
    #[serde(default)]
    pub(super) reminder_minutes: String,
    // Additional guests
    #[serde(default)]
    pub(super) max_additional_guests: String,
    // Member priorities for round-robin (creation flow): "uid1:3,uid2:1,uid3:2"
    #[serde(default)]
    member_priorities: String,
    // Default calendar view for guests (month / week / column)
    pub(super) default_calendar_view: Option<String>,
    #[serde(default, deserialize_with = "week_start::deserialize_preference")]
    week_start: Option<Option<WeekStart>>,
    // Booking frequency limits: "1:day,5:week,10:month"
    #[serde(default)]
    frequency_limits: String,
    // Show only the earliest available slot per day
    first_slot_only: Option<String>, // checkbox: "on" or absent
    // Watcher teams (comma-separated team IDs)
    pub(super) watcher_team_ids: Option<String>,
    // Timezone in which the availability rules are interpreted. IANA name
    // (e.g. "Europe/Paris"). Optional on submit — if blank, create falls back
    // to the submitting user's timezone.
    pub(super) timezone: Option<String>,
    // Minimum notice required for guest-initiated cancel. The form posts a
    // numeric value plus a unit (minutes / hours / days); the handler
    // converts to minutes and stores NULL when the value is empty.
    #[serde(default)]
    cancel_notice_value: String,
    #[serde(default)]
    cancel_notice_unit: String,
    // Minimum notice required for guest-initiated reschedule. Same shape.
    #[serde(default)]
    reschedule_notice_value: String,
    #[serde(default)]
    reschedule_notice_unit: String,
    // Rolling booking horizon in days: how far ahead a guest may book. Blank
    // stores NULL (no limit); 0 means today only.
    #[serde(default)]
    pub(super) booking_horizon_days: String,
    // Bookable date range: the first and last calendar day (event type
    // timezone, inclusive) an appointment may take place on. Blank = no bound.
    #[serde(default)]
    pub(super) bookable_from: String,
    #[serde(default)]
    pub(super) bookable_until: String,
    // Pending requests (#234), shown when requires_confirmation is on.
    // Checkbox: "on" or absent.
    pub(super) pending_blocks_slot: Option<String>,
    // "never" or a number of hours from PENDING_EXPIRY_CHOICES. Its presence
    // is also the marker that the form carried the section at all.
    pub(super) pending_expiry_hours: Option<String>,
}

/// Longest event type title accepted, the same limit as team names.
const MAX_EVENT_TYPE_TITLE: usize = 255;
/// Longest meeting accepted by the form and the server: a day.
const MAX_EVENT_TYPE_DURATION: i32 = 24 * 60;

/// Server-side checks on an event type form (personal or team, create or
/// edit). Returns the slug to store, or the Fluent key of the first problem.
///
/// The slug is trimmed, lowercased and has spaces turned into dashes, as
/// both forms always did; left blank, it is derived from the title. Any
/// other character outside `[a-z0-9-]` is refused rather than dropped, the
/// rule teams already follow and the one the form's own pattern shows.
/// Numbers left blank keep their defaults; a value that is there has to
/// parse and be in range, instead of silently becoming the default.
pub(super) fn validate_event_type_form(form: &EventTypeForm) -> Result<String, &'static str> {
    let title = form.title.trim();
    if title.is_empty() {
        return Err("form-error-event-type-title-required");
    }
    if title.chars().count() > MAX_EVENT_TYPE_TITLE {
        return Err("form-error-event-type-title-length");
    }
    if let Some(footer) = form.guest_email_footer.as_deref() {
        if let Err(e) = crate::email::normalize_guest_footer(footer) {
            return Err(e.message_key());
        }
    }

    let optional_number = |s: &str| -> Result<Option<i32>, ()> {
        let s = s.trim();
        if s.is_empty() {
            Ok(None)
        } else {
            s.parse().map(Some).map_err(|_| ())
        }
    };
    match optional_number(&form.duration_min) {
        Ok(None) => {}
        Ok(Some(d)) if (1..=MAX_EVENT_TYPE_DURATION).contains(&d) => {}
        _ => return Err("form-error-event-type-duration"),
    }
    match (
        optional_number(&form.buffer_before),
        optional_number(&form.buffer_after),
    ) {
        (Ok(before), Ok(after))
            if crate::booking_window::valid_buffers(
                before.unwrap_or_default(),
                after.unwrap_or_default(),
            ) => {}
        _ => return Err("form-error-event-type-number"),
    }
    for field in [
        &form.min_notice_min,
        &form.reminder_minutes,
        &form.max_additional_guests,
    ] {
        if !matches!(optional_number(field), Ok(None) | Ok(Some(0..))) {
            return Err("form-error-event-type-number");
        }
    }
    if !matches!(
        optional_number(&form.booking_horizon_days),
        Ok(None) | Ok(Some(0..))
    ) {
        return Err("form-error-event-type-horizon");
    }

    let slug = form.slug.trim().to_lowercase().replace(' ', "-");
    if slug.is_empty() {
        let mut derived: String = title
            .to_lowercase()
            .chars()
            .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
            .collect();
        while derived.contains("--") {
            derived = derived.replace("--", "-");
        }
        let derived = derived.trim_matches('-').to_string();
        if derived.is_empty() {
            return Err("form-error-title-required");
        }
        return Ok(derived);
    }
    if !slug
        .chars()
        .all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-')
        || !slug.chars().any(|c| c.is_ascii_alphanumeric())
    {
        return Err("form-error-slug-charset");
    }
    Ok(slug)
}

/// The scheduling mode a team event type form posted: `collective`, or
/// `round_robin` for anything else, including a form without the field.
pub(super) fn posted_scheduling_mode(form: &EventTypeForm) -> &'static str {
    match form.scheduling_mode.as_deref() {
        Some("collective") => "collective",
        _ => "round_robin",
    }
}

/// The visibility an event type form posted, `public` unless it is one of
/// the three known values.
fn posted_visibility(form: &EventTypeForm) -> &'static str {
    match form.visibility.as_deref() {
        Some("internal") => "internal",
        Some("private") => "private",
        _ => "public",
    }
}

/// The reminder lead time an event type form posted, in minutes; `None`
/// (no reminder) when blank or zero.
fn posted_reminder_minutes(form: &EventTypeForm) -> Option<i32> {
    Some(parse_int_field(&form.reminder_minutes, 0)).filter(|v| *v > 0)
}

/// Stores the member weights the create form posts for a new team event
/// type (`"uid1:3,uid2:1"`: round-robin priority 1 to 3, or 0 for a member a
/// collective event type excludes), inside the event type's transaction.
/// Weights are clamped to the 0..=3 the edit form's priority buttons
/// produce, and entries for users who are not members of `team_id` are
/// ignored.
async fn save_created_member_weights(
    tx: &mut Tx<'_>,
    et_id: &str,
    team_id: &str,
    raw: &str,
) -> sqlx::Result<()> {
    if raw.is_empty() {
        return Ok(());
    }
    let members: std::collections::HashSet<String> =
        sqlx::query_scalar("SELECT user_id FROM team_members WHERE team_id = ?")
            .bind(team_id)
            .fetch_all(&mut **tx)
            .await?
            .into_iter()
            .collect();
    for entry in raw.split(',') {
        let Some((uid, weight)) = entry.split_once(':') else {
            continue;
        };
        let uid = uid.trim();
        if !members.contains(uid) {
            continue;
        }
        let weight = weight.trim().parse::<i64>().unwrap_or(1).clamp(0, 3);
        sqlx::query(
            "INSERT OR REPLACE INTO event_type_member_weights (event_type_id, user_id, weight) VALUES (?, ?, ?)",
        )
        .bind(et_id)
        .bind(uid)
        .bind(weight)
        .execute(&mut **tx)
        .await?;
    }
    Ok(())
}

/// Replaces the watcher teams of `et_id` with those a team event type form
/// posted (comma-separated team ids), inside the event type's transaction.
/// Absent (a form without the section) leaves them as stored. Ids outside
/// `allowed` are ignored: a team admin cannot have another team's members
/// emailed the bookings. Teams in `keep` (attached watchers the editor may
/// not change, see [`locked_watcher_teams`]) stay whatever was posted.
async fn save_watcher_teams(
    tx: &mut Tx<'_>,
    et_id: &str,
    raw: Option<&str>,
    allowed: &std::collections::HashSet<String>,
    keep: &std::collections::HashSet<String>,
) -> sqlx::Result<()> {
    let Some(raw) = raw else { return Ok(()) };
    sqlx::query("DELETE FROM event_type_watchers WHERE event_type_id = ?")
        .bind(et_id)
        .execute(&mut **tx)
        .await?;
    let posted = raw
        .split(',')
        .map(str::trim)
        .filter(|wid| allowed.contains(*wid));
    for wid in posted.chain(keep.iter().map(String::as_str)) {
        sqlx::query(
            "INSERT OR IGNORE INTO event_type_watchers (event_type_id, team_id) VALUES (?, ?)",
        )
        .bind(et_id)
        .bind(wid)
        .execute(&mut **tx)
        .await?;
    }
    Ok(())
}

/// Template context for the "Required resources" section of the event type
/// form: (all resources, comma-joined selected ids, scheduling mode).
/// Resources the user may attach to an event type belonging to `team_id`.
/// Global admins: every resource. Team admins of `team_id`: that team's
/// allowlist (`resource_teams`). Anyone else, including personal event
/// types, gets none: attachment stays global-admin only there (a plain
/// user could otherwise read a resource's schedule through public slot
/// availability, or spam reservations into its calendar).
pub(super) async fn attachable_resources(
    pool: &SqlitePool,
    user_id: &str,
    is_admin: bool,
    team_id: Option<&str>,
) -> Vec<(String, String)> {
    if is_admin {
        return sqlx::query_as("SELECT id, name FROM resources ORDER BY name")
            .fetch_all(pool)
            .await
            .unwrap_or_default();
    }
    let Some(team_id) = team_id else {
        return Vec::new();
    };
    sqlx::query_as(
        "SELECT r.id, r.name FROM resources r
         JOIN resource_teams rt ON rt.resource_id = r.id
         JOIN team_members tm ON tm.team_id = rt.team_id
         WHERE rt.team_id = ? AND tm.user_id = ? AND tm.role = 'admin'
         ORDER BY r.name",
    )
    .bind(team_id)
    .bind(user_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default()
}

/// Union of the allowlists of every team the user administers, for create
/// forms where the team is picked in the form itself. The save path
/// re-validates against the team actually submitted.
pub(super) async fn attachable_resources_any_team(
    pool: &SqlitePool,
    user_id: &str,
) -> Vec<(String, String)> {
    sqlx::query_as(
        "SELECT DISTINCT r.id, r.name FROM resources r
         JOIN resource_teams rt ON rt.resource_id = r.id
         JOIN team_members tm ON tm.team_id = rt.team_id
         WHERE tm.user_id = ? AND tm.role = 'admin'
         ORDER BY r.name",
    )
    .bind(user_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default()
}

async fn resources_form_ctx(
    pool: &SqlitePool,
    et_id: Option<&str>,
    available: &[(String, String)],
) -> (Vec<minijinja::Value>, String, String) {
    // An empty `available` hides the form section entirely, and the
    // matching save is skipped so existing attachments survive edits
    // untouched.
    let resources_all: Vec<minijinja::Value> = available
        .iter()
        .map(|(id, name)| context! { id => id, name => name })
        .collect();
    let (selected, mode) = match et_id {
        Some(et) => {
            let ids: Vec<(String,)> = sqlx::query_as(
                "SELECT resource_id FROM event_type_resources WHERE event_type_id = ?",
            )
            .bind(et)
            .fetch_all(pool)
            .await
            .unwrap_or_default();
            let mode: String =
                sqlx::query_scalar("SELECT resource_scheduling_mode FROM event_types WHERE id = ?")
                    .bind(et)
                    .fetch_optional(pool)
                    .await
                    .unwrap_or(None)
                    .unwrap_or_else(|| "all".to_string());
            (
                ids.iter()
                    .map(|(id,)| id.as_str())
                    .collect::<Vec<_>>()
                    .join(","),
                mode,
            )
        }
        None => (String::new(), "all".to_string()),
    };
    (resources_all, selected, mode)
}

/// Persist the event type's resource selection + scheduling mode
/// (delete-then-insert, mirroring the calendar junction). Unknown resource
/// ids are dropped by inserting through a SELECT on `resources`.
async fn save_event_type_resources(
    pool: &SqlitePool,
    et_id: &str,
    resource_ids: &Option<String>,
    mode: &Option<String>,
) {
    let _ = sqlx::query("DELETE FROM event_type_resources WHERE event_type_id = ?")
        .bind(et_id)
        .execute(pool)
        .await;
    if let Some(ids) = resource_ids {
        for rid in ids.split(',').map(str::trim).filter(|s| !s.is_empty()) {
            let _ = sqlx::query(
                "INSERT INTO event_type_resources (event_type_id, resource_id)
                 SELECT ?, id FROM resources WHERE id = ?",
            )
            .bind(et_id)
            .bind(rid)
            .execute(pool)
            .await;
        }
    }
    let mode = match mode.as_deref() {
        Some("round_robin") => "round_robin",
        _ => "all",
    };
    let _ = sqlx::query("UPDATE event_types SET resource_scheduling_mode = ? WHERE id = ?")
        .bind(mode)
        .bind(et_id)
        .execute(pool)
        .await;
}

/// Authorization wrapper around [`save_event_type_resources`]. Global
/// admins save as-is. Team admins are restricted to `team_id`'s allowlist:
/// submitted ids outside it are dropped, and existing attachments outside
/// it are preserved (the form never showed them, so a team admin's save
/// must not detach what a global admin attached). Users with no allowlist
/// skip the save entirely, scheduling mode included.
pub(super) async fn save_event_type_resources_authorized(
    pool: &SqlitePool,
    et_id: &str,
    user_id: &str,
    is_admin: bool,
    team_id: Option<&str>,
    resource_ids: &Option<String>,
    mode: &Option<String>,
) {
    if is_admin {
        save_event_type_resources(pool, et_id, resource_ids, mode).await;
        return;
    }
    let allowed = attachable_resources(pool, user_id, false, team_id).await;
    if allowed.is_empty() {
        return;
    }
    let allowed_ids: std::collections::HashSet<&str> =
        allowed.iter().map(|(id, _)| id.as_str()).collect();
    let existing: Vec<(String,)> =
        sqlx::query_as("SELECT resource_id FROM event_type_resources WHERE event_type_id = ?")
            .bind(et_id)
            .fetch_all(pool)
            .await
            .unwrap_or_default();
    let kept = existing
        .iter()
        .map(|(id,)| id.as_str())
        .filter(|id| !allowed_ids.contains(*id));
    let submitted = resource_ids
        .as_deref()
        .unwrap_or("")
        .split(',')
        .map(str::trim)
        .filter(|s| !s.is_empty() && allowed_ids.contains(*s));
    let merged = kept.chain(submitted).collect::<Vec<_>>().join(",");
    save_event_type_resources(pool, et_id, &Some(merged), mode).await;
}

pub(super) async fn new_event_type_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Query(query): Query<std::collections::HashMap<String, String>>,
) -> impl IntoResponse {
    let user = &auth_user.user;
    let preset = query.get("preset").map(|s| s.as_str()).unwrap_or("");

    // Only team admins can create team event types — regular members see no
    // teams in the dropdown.
    let groups_ctx =
        form_teams_with_members(&state.pool, &form_admin_teams(&state.pool, user).await).await;
    // Watcher teams, offered once a team is picked.
    let watcher_teams_ctx = if groups_ctx.is_empty() {
        Vec::new()
    } else {
        form_watcher_teams(&state.pool, user).await
    };
    let calendars_ctx = form_calendars(&state.pool, &user.id).await;

    // Pre-fill availability from user's default schedule
    ensure_user_avail_seeded(&state.pool, &user.id).await;
    let user_avail = load_user_avail_schedule(&state.pool, &user.id).await;

    let booking_form_ctx = questions::editor_context(&state.pool, None).await;
    let tmpl = match state.templates.get_template("event_type_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    let attachable = if user.role == "admin" {
        attachable_resources(&state.pool, &user.id, true, None).await
    } else {
        attachable_resources_any_team(&state.pool, &user.id).await
    };
    let (resources_all, selected_resource_ids, resource_scheduling_mode) =
        resources_form_ctx(&state.pool, None, &attachable).await;
    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);
    Html(
        tmpl.render(context! {
            sidebar => sidebar_context(&auth_user, "event-types"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
            editing => false,
            preset => preset,
            teams => groups_ctx,
            watcher_teams => watcher_teams_ctx,
            selected_watcher_team_ids => "",
            form_scheduling_mode => "round_robin",
            calendars => calendars_ctx,
            selected_calendar_ids => "",
            write_destination => destination_form_ctx(&state.pool, &user.id, auth_user.lang, None, "").await,
            resources_all => resources_all,
            can_manage_resources => auth_user.user.role == "admin",
            can_enable_sms => can_enable_sms(&state.pool, &auth_user.user).await,
            can_edit_guest_footer => can_edit_guest_footer(&state.pool, &auth_user.user).await,
            form_guest_email_footer => "",
            selected_resource_ids => selected_resource_ids,
            resource_scheduling_mode => resource_scheduling_mode,
            form_title => "",
            form_slug => "",
            form_description => "",
            form_duration => 30,
            form_slot_interval => 0,
            form_buffer_before => 0,
            form_buffer_after => 0,
            form_min_notice => 60,
            form_requires_confirmation => matches!(preset, "private"),
            form_visibility => match preset { "private" => "private", "internal" => "internal", _ => "public" },
            form_location_type => "link",
            form_section => "",
            section_suggestions => section_suggestions(&state.pool, &user.id, None, true).await,
            order_url => "/dashboard/event-types/order",
            form_location_value => "",
            form_meeting_pattern_override => "",
            form_avail_schedule => user_avail,
            form_questions => booking_form_ctx.questions_json,
            form_notes_mode => booking_form_ctx.notes_mode,
            questions_preview_url => booking_form_ctx.preview_url,
            form_reminder_minutes => 1440,
            form_max_additional_guests => 0,
            lead => lead_form_ctx(&state.pool, None, None).await,
            form_default_calendar_view => "month",
            week_start_setting => week_start::new_event(&state.pool, &user.id).await,
            form_first_slot_only => false,
            form_frequency_limits => "",
            form_timezone => &user.timezone,
            form_cancel_notice_value => 0,
            form_cancel_notice_unit => "minutes",
            form_reschedule_notice_value => 0,
            form_reschedule_notice_unit => "minutes",
            form_booking_horizon_days => "",
            form_pending => PendingSettings::DEFAULT.context(),
            tz_options => timezone_options(&user.timezone, auth_user.lang),
            error => "",
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

pub(super) async fn create_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Form(mut form): Form<EventTypeForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    // Find the user's account
    let account_id: Option<String> =
        sqlx::query_scalar("SELECT id FROM accounts WHERE user_id = ? LIMIT 1")
            .bind(&user.id)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None);

    let account_id = match account_id {
        Some(id) => id,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    // A user who may not edit the footer has any posted value ignored before
    // it is validated, so an over-long one cannot refuse a save that never
    // touches the footer.
    if !can_edit_guest_footer(&state.pool, user).await {
        form.guest_email_footer = None;
    }
    let slug = match validate_event_type_form(&form) {
        Ok(slug) => slug,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::NewPersonal,
            )
            .await
            .into_response()
        }
    };
    // The booking questions (#210), validated before anything is written.
    let booking_questions =
        match questions::editor_questions(&state.pool, None, form.questions.as_deref()).await {
            Ok(questions) => questions,
            Err(e) => {
                return render_event_type_form_error(
                    &state,
                    &auth_user,
                    &e.message(auth_user.lang),
                    &form,
                    FormTarget::NewPersonal,
                )
                .await
                .into_response()
            }
        };

    // Check if a team_id was provided and it's non-empty
    let team_id = form.team_id.as_deref().filter(|s| !s.trim().is_empty());

    if let Some(key) = slug_conflict(&state.pool, &slug, &account_id, team_id, None).await {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, key, None),
            &form,
            FormTarget::NewPersonal,
        )
        .await
        .into_response();
    }

    let et_id = uuid::Uuid::new_v4().to_string();
    let requires_confirmation = form.requires_confirmation.as_deref() == Some("on");
    let sms_phone_mode =
        resolve_phone_mode(&state.pool, user, form.sms_phone_mode.as_deref(), None).await;
    // A footer that is not set is none on create.
    let guest_email_footer =
        resolve_guest_footer(&state.pool, user, form.guest_email_footer.as_deref())
            .await
            .flatten();

    let location_type = form.location_type.as_deref().unwrap_or("link");
    let location_value = form
        .location_value
        .as_deref()
        .filter(|s| !s.trim().is_empty());

    let (bookable_from, bookable_until) = match parse_bookable_range(&form) {
        Ok(range) => range,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::NewPersonal,
            )
            .await
            .into_response();
        }
    };

    let location_required = !meeting::is_auto_location(location_type);
    if location_required && location_value.is_none() {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "form-error-location-required", None),
            &form,
            FormTarget::NewPersonal,
        )
        .await
        .into_response();
    }

    if !acceptable_destination(
        &state.pool,
        &user.id,
        None,
        form.write_calendar_id.as_deref().unwrap_or("").trim(),
    )
    .await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "write-destination-not-yours", None),
            &form,
            FormTarget::NewPersonal,
        )
        .await
        .into_response();
    }

    // Only team admins (or global admins) can create team event types.
    // Run this before the Google Meet prerequisite check so a non-admin
    // cannot probe whether a team has Google write-back configured.
    if let Some(tid) = team_id {
        let is_global_admin = user.role == "admin";
        if !is_global_admin && !is_team_admin(&state.pool, &user.id, tid).await {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, "form-error-not-team-admin", None),
                &form,
                FormTarget::NewPersonal,
            )
            .await
            .into_response();
        }
    }

    if let Some(err) =
        google_meet_location_error(&state.pool, location_type, Some(&user.id), team_id, None).await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &err,
            &form,
            FormTarget::NewPersonal,
        )
        .await
        .into_response();
    }

    let visibility = posted_visibility(&form);
    let reminder_minutes = posted_reminder_minutes(&form);
    // Only a team event type has a scheduling mode of its own.
    let scheduling_mode = match team_id {
        Some(_) => posted_scheduling_mode(&form),
        None => "round_robin",
    };

    let default_calendar_view = match form.default_calendar_view.as_deref().unwrap_or("month") {
        v @ ("month" | "week" | "column") => v.to_string(),
        _ => "month".to_string(),
    };

    let first_slot_only = form.first_slot_only.as_deref() == Some("on");
    let timezone = normalize_event_type_tz(form.timezone.as_deref(), &user.timezone);
    let cancel_notice_min =
        parse_notice_to_minutes(&form.cancel_notice_value, &form.cancel_notice_unit);
    let reschedule_notice_min =
        parse_notice_to_minutes(&form.reschedule_notice_value, &form.reschedule_notice_unit);
    let booking_horizon_days = parse_optional_day_count(&form.booking_horizon_days);

    let meeting_pattern_override = form
        .meeting_pattern_override
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_string);

    let watchable = match team_id {
        Some(_) => watchable_team_ids(&state.pool, user).await,
        None => Default::default(),
    };

    // The event type, its booking questions (#210) and a team event type's
    // member weights and watchers are written in one transaction: a refused
    // question list never leaves a half-saved type.
    let written = async {
        let mut tx = state.pool.begin().await?;
        sqlx::query(
            "INSERT INTO event_types (id, account_id, slug, title, description, duration_min, slot_interval_min, buffer_before, buffer_after, min_notice_min, requires_confirmation, location_type, location_value, team_id, created_by_user_id, reminder_minutes, visibility, max_additional_guests, scheduling_mode, default_calendar_view, first_slot_only, timezone, cancel_notice_min, reschedule_notice_min, meeting_pattern_override, sms_phone_mode, guest_email_footer, booking_horizon_days, bookable_from, bookable_until, week_start)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
        )
        .bind(&et_id)
        .bind(&account_id)
        .bind(&slug)
        .bind(form.title.trim())
        .bind(form.description.as_deref().filter(|s| !s.trim().is_empty()))
        .bind(parse_int_field(&form.duration_min, 30))
        .bind(parse_optional_positive_int(&form.slot_interval_min))
        .bind(parse_int_field(&form.buffer_before, 0))
        .bind(parse_int_field(&form.buffer_after, 0))
        .bind(parse_int_field(&form.min_notice_min, 60))
        .bind(requires_confirmation as i32)
        .bind(location_type)
        .bind(location_value)
        .bind(team_id)
        .bind(if team_id.is_some() { Some(&user.id) } else { None })
        .bind(reminder_minutes)
        .bind(visibility)
        .bind(parse_int_field(&form.max_additional_guests, 0))
        .bind(scheduling_mode)
        .bind(&default_calendar_view)
        .bind(first_slot_only as i32)
        .bind(&timezone)
        .bind(cancel_notice_min)
        .bind(reschedule_notice_min)
        .bind(&meeting_pattern_override)
        .bind(&sms_phone_mode)
        .bind(&guest_email_footer)
        .bind(booking_horizon_days)
        .bind(bookable_from)
        .bind(bookable_until)
        .bind(form.week_start.flatten().map(WeekStart::key))
        .execute(&mut *tx)
        .await?;
        questions::save_in(
            &mut tx,
            &et_id,
            booking_questions.as_deref(),
            form.notes_mode.as_deref(),
        )
        .await?;
        save_section_in(&mut tx, &et_id, form.section.as_deref()).await?;
        if let Some(tid) = team_id {
            save_created_member_weights(&mut tx, &et_id, tid, &form.member_priorities).await?;
            save_watcher_teams(
                &mut tx,
                &et_id,
                form.watcher_team_ids.as_deref(),
                &watchable,
                &std::collections::HashSet::new(),
            )
            .await?;
        }
        tx.commit().await
    }
    .await;
    if let Err(e) = written {
        return event_type_write_failed(&state, &auth_user, &form, FormTarget::NewPersonal, &e)
            .await;
    }
    save_pending_settings(&state.pool, &et_id, &form, true).await;

    tracing::info!(slug = %slug, user = %auth_user.user.email, "event type created");

    // Create availability rules. Pass the user's profile-default schedule as a
    // fallback so an empty submission falls back to it instead of hardcoded
    // Mon-Fri 09:00-17:00.
    ensure_user_avail_seeded(&state.pool, &auth_user.user.id).await;
    let user_default = load_user_avail_schedule(&state.pool, &auth_user.user.id).await;
    let schedule = parse_avail_schedule(
        form.avail_schedule.as_deref(),
        form.avail_days.as_deref(),
        form.avail_windows.as_deref(),
        form.avail_start.as_deref(),
        form.avail_end.as_deref(),
        Some(&user_default),
    );

    for (day, windows) in &schedule {
        for (ws, we) in windows {
            let rule_id = uuid::Uuid::new_v4().to_string();
            let _ = sqlx::query(
                "INSERT INTO availability_rules (id, event_type_id, day_of_week, start_time, end_time) VALUES (?, ?, ?, ?, ?)",
            )
            .bind(&rule_id)
            .bind(&et_id)
            .bind(day)
            .bind(ws)
            .bind(we)
            .execute(&state.pool)
            .await;
        }
    }

    // Save calendar selections
    if let Some(ref cal_ids_str) = form.calendar_ids {
        for cal_id in cal_ids_str.split(',') {
            let cal_id = cal_id.trim();
            if !cal_id.is_empty() {
                let _ = sqlx::query(
                    "INSERT INTO event_type_calendars (event_type_id, calendar_id) VALUES (?, ?)",
                )
                .bind(&et_id)
                .bind(cal_id)
                .execute(&state.pool)
                .await;
            }
        }
    }

    // Save booking frequency limits
    save_frequency_limits(&state.pool, &et_id, &form.frequency_limits).await;

    // The creator's own destination. On a team event type it only covers
    // the bookings they host; a creator who is not a member hosts none.
    if let Some(calendar_id) = form.write_calendar_id.as_deref() {
        let _ = set_destination(&state.pool, &user.id, &et_id, calendar_id).await;
    }

    save_event_type_resources_authorized(
        &state.pool,
        &et_id,
        &auth_user.user.id,
        auth_user.user.role == "admin",
        team_id,
        &form.resource_ids,
        &form.resource_scheduling_mode,
    )
    .await;

    after_event_type_save(
        &state.pool,
        &et_id,
        &match team_id {
            Some(tid) => format!("/dashboard/group-event-types/{}/{}/edit", tid, slug),
            None => format!("/dashboard/event-types/{}/edit", slug),
        },
        auth_user.lang,
    )
    .await
}

pub(super) async fn edit_event_type_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Path(slug): Path<String>,
    Query(query): Query<HashMap<String, String>>,
) -> impl IntoResponse {
    let user = &auth_user.user;

    let et: Option<(String, String, String, Option<String>, i32, i32, i32, i32, i32, String, Option<String>, Option<i32>, String, i32, String, Option<String>)> = sqlx::query_as(
        "SELECT et.id, et.slug, et.title, et.description, et.duration_min, et.buffer_before, et.buffer_after, et.min_notice_min, et.requires_confirmation, et.location_type, et.location_value, et.reminder_minutes, et.visibility, et.max_additional_guests, et.scheduling_mode, et.team_id
         FROM event_types et
         JOIN accounts a ON a.id = et.account_id
         WHERE a.user_id = ? AND et.slug = ? AND et.team_id IS NULL",
    )
    .bind(&user.id)
    .bind(&slug)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (
        et_id,
        et_slug,
        et_title,
        et_desc,
        duration,
        buf_before,
        buf_after,
        min_notice,
        requires_conf,
        loc_type,
        loc_value,
        reminder_min,
        visibility,
        max_additional_guests,
        scheduling_mode,
        team_id,
    ) = match et {
        Some(e) => e,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "error-event-type-not-found",
                None,
            ))
        }
    };

    let slot_interval: Option<i32> =
        sqlx::query_scalar("SELECT slot_interval_min FROM event_types WHERE id = ?")
            .bind(&et_id)
            .fetch_one(&state.pool)
            .await
            .unwrap_or(None);

    let default_calendar_view: String =
        sqlx::query_scalar("SELECT default_calendar_view FROM event_types WHERE id = ?")
            .bind(&et_id)
            .fetch_one(&state.pool)
            .await
            .unwrap_or_else(|_| "month".to_string());

    let first_slot_only: i32 =
        sqlx::query_scalar("SELECT first_slot_only FROM event_types WHERE id = ?")
            .bind(&et_id)
            .fetch_one(&state.pool)
            .await
            .unwrap_or(0);

    // With no timezone of its own the event type follows its owner's, so
    // show that one: posted back unchanged, the save keeps the column NULL.
    let form_timezone: String = match stored_event_type_tz(&state.pool, &et_id).await {
        Some(tz) => tz,
        None => event_type_followed_tz(&state.pool, &et_id).await,
    };

    // Min-notice for guest-initiated cancel and reschedule (NULL = no
    // restriction). Pulled separately to keep the existing tuple compact.
    let cancel_notice_min: Option<i32> = sqlx::query_scalar::<_, Option<i32>>(
        "SELECT cancel_notice_min FROM event_types WHERE id = ?",
    )
    .bind(&et_id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten();
    let reschedule_notice_min: Option<i32> = sqlx::query_scalar::<_, Option<i32>>(
        "SELECT reschedule_notice_min FROM event_types WHERE id = ?",
    )
    .bind(&et_id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten();
    let (form_cancel_notice_value, form_cancel_notice_unit) =
        minutes_to_notice_form(cancel_notice_min);
    let (form_reschedule_notice_value, form_reschedule_notice_unit) =
        minutes_to_notice_form(reschedule_notice_min);
    // Blank renders as "no limit"; 0 is a real value meaning "today only".
    let booking_window = get_booking_window(&state.pool, &et_id).await;
    let form_booking_horizon_days = booking_window
        .horizon_days
        .map(|v| v.to_string())
        .unwrap_or_default();
    let form_pending = PendingSettings::load(&state.pool, &et_id).await.context();
    let booking_window_warnings =
        booking_window_warnings(&state.pool, &et_id, &booking_window, auth_user.lang).await;

    let meeting_pattern_override: Option<String> = sqlx::query_scalar::<_, Option<String>>(
        "SELECT meeting_pattern_override FROM event_types WHERE id = ?",
    )
    .bind(&et_id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten();

    // Get current availability rules
    let all_rules: Vec<(i32, String, String)> = sqlx::query_as(
        "SELECT day_of_week, start_time, end_time FROM availability_rules WHERE event_type_id = ? ORDER BY day_of_week, start_time",
    )
    .bind(&et_id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    let avail_days: String = {
        let mut days: Vec<i32> = all_rules.iter().map(|(d, _, _)| *d).collect();
        days.sort();
        days.dedup();
        days.iter()
            .map(|d| d.to_string())
            .collect::<Vec<_>>()
            .join(",")
    };

    // Collect distinct time windows (preserving order)
    let mut windows: Vec<(String, String)> = Vec::new();
    for (_, s, e) in &all_rules {
        let pair = (s.clone(), e.clone());
        if !windows.contains(&pair) {
            windows.push(pair);
        }
    }
    let avail_windows: String = windows
        .iter()
        .map(|(s, e)| format!("{}-{}", s, e))
        .collect::<Vec<_>>()
        .join(",");
    // Legacy fields for backward compat
    let (avail_start, avail_end) = windows
        .first()
        .cloned()
        .unwrap_or_else(|| ("09:00".to_string(), "17:00".to_string()));

    // Build per-day schedule string
    let avail_schedule = build_avail_schedule(&all_rules);

    let calendars_ctx = form_calendars(&state.pool, &user.id).await;

    // Get currently selected calendars for this event type
    let selected_cals: Vec<(String,)> =
        sqlx::query_as("SELECT calendar_id FROM event_type_calendars WHERE event_type_id = ?")
            .bind(&et_id)
            .fetch_all(&state.pool)
            .await
            .unwrap_or_default();

    let selected_calendar_ids: String = selected_cals
        .iter()
        .map(|(id,)| id.as_str())
        .collect::<Vec<_>>()
        .join(",");

    // Fetch team members with per-ET weights (round-robin priority OR collective exclusion)
    let is_round_robin_group = team_id.is_some() && scheduling_mode == "round_robin";
    let is_collective_team = team_id.is_some() && scheduling_mode == "collective";
    let members_ctx: Vec<minijinja::Value> = if is_round_robin_group || is_collective_team {
        form_priority_members(&state.pool, team_id.as_deref().unwrap_or(""), &et_id).await
    } else {
        Vec::new()
    };

    // Fetch booking frequency limits
    let freq_limits: Vec<(i32, String, i32)> = sqlx::query_as(
        "SELECT max_bookings, period, per_member FROM booking_frequency_limits WHERE event_type_id = ?",
    )
    .bind(&et_id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    let form_frequency_limits = freq_limits
        .iter()
        .map(|(c, p, m)| {
            if *m != 0 {
                format!("{}:{}:m", c, p)
            } else {
                format!("{}:{}", c, p)
            }
        })
        .collect::<Vec<_>>()
        .join(",");

    let form_sms_phone_mode = stored_sms_phone_mode(&state.pool, &et_id).await;

    let booking_form_ctx = questions::editor_context(&state.pool, Some(&et_id)).await;
    let tmpl = match state.templates.get_template("event_type_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    // Never shown blank when it cannot be read: saving that form would erase it.
    let form_guest_email_footer = match stored_guest_footer(&state.pool, &et_id).await {
        Ok(footer) => footer,
        Err(e) => return internal_error_html("read stored guest footer", &e),
    };
    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);

    let dg_eligible_ctx = form_dg_eligible_users(&state.pool, &user.id).await;

    // Personal event types (this handler is scoped team_id IS NULL) stay
    // global-admin only for resource attachment.
    let attachable = attachable_resources(
        &state.pool,
        &auth_user.user.id,
        auth_user.user.role == "admin",
        None,
    )
    .await;
    let (resources_all, selected_resource_ids2, resource_scheduling_mode) =
        resources_form_ctx(&state.pool, Some(&et_id), &attachable).await;
    Html(
        tmpl.render(context! {
            editing => true,
            overrides_url => overrides_url(&et_id),
            form_enabled => event_type_enabled(&state.pool, &et_id).await,
            toggle_url => format!("/dashboard/event-types/{et_slug}/toggle"),
            original_slug => et_slug,
            calendars => calendars_ctx,
            selected_calendar_ids => selected_calendar_ids,
            write_destination => destination_form_ctx(
                &state.pool,
                &user.id,
                auth_user.lang,
                Some(&et_id),
                &stored_destination(&state.pool, &et_id, &user.id).await.unwrap_or_default(),
            )
            .await,
            resources_all => resources_all,
            can_manage_resources => auth_user.user.role == "admin",
            can_enable_sms => can_enable_sms(&state.pool, &auth_user.user).await,
            can_edit_guest_footer => can_edit_guest_footer(&state.pool, &auth_user.user).await,
            form_guest_email_footer => form_guest_email_footer,
            selected_resource_ids => selected_resource_ids2,
            resource_scheduling_mode => resource_scheduling_mode,
            form_title => et_title,
            form_slug => et_slug,
            form_description => et_desc.unwrap_or_default(),
            form_duration => duration,
            form_slot_interval => slot_interval.unwrap_or(0),
            form_buffer_before => buf_before,
            form_buffer_after => buf_after,
            form_min_notice => min_notice,
            form_requires_confirmation => requires_conf != 0,
            form_sms_phone_mode => form_sms_phone_mode,
            form_visibility => visibility,
            form_location_type => loc_type,
            form_section => stored_section(&state.pool, &et_id).await,
            section_suggestions => section_suggestions(&state.pool, &user.id, None, true).await,
            order_url => "/dashboard/event-types/order",
            form_location_value => loc_value.unwrap_or_default(),
            form_meeting_pattern_override => meeting_pattern_override.clone().unwrap_or_default(),
            form_avail_days => avail_days,
            form_avail_start => avail_start,
            form_avail_end => avail_end,
            form_avail_windows => avail_windows,
            form_avail_schedule => avail_schedule,
            form_questions => booking_form_ctx.questions_json,
            form_notes_mode => booking_form_ctx.notes_mode,
            questions_preview_url => booking_form_ctx.preview_url,
            form_reminder_minutes => reminder_min.unwrap_or(0),
            form_max_additional_guests => max_additional_guests,
            lead => lead_form_ctx(&state.pool, Some(&et_id), None).await,
            form_scheduling_mode => scheduling_mode,
            form_default_calendar_view => default_calendar_view,
            week_start_setting => week_start::event(&state.pool, &et_id).await,
            form_first_slot_only => first_slot_only != 0,
            form_frequency_limits => form_frequency_limits,
            form_timezone => &form_timezone,
            form_cancel_notice_value => form_cancel_notice_value,
            form_cancel_notice_unit => form_cancel_notice_unit,
            form_reschedule_notice_value => form_reschedule_notice_value,
            form_reschedule_notice_unit => form_reschedule_notice_unit,
            form_booking_horizon_days => form_booking_horizon_days,
            form_pending => form_pending,
            form_bookable_from => format_optional_date(booking_window.bookable_from),
            form_bookable_until => format_optional_date(booking_window.bookable_until),
            booking_window_warnings => booking_window_warnings,
            saved => query.contains_key("saved"),
            tz_options => timezone_options(&form_timezone, auth_user.lang),
            is_group => team_id.is_some(),
            is_round_robin_group => is_round_robin_group,
            is_collective_team => is_collective_team,
            priority_members => members_ctx,
            owner_username => auth_user.user.username.as_deref().unwrap_or(""),
            dg_eligible_users => dg_eligible_ctx,
            error => "",
            sidebar => sidebar_context(&auth_user, "event-types"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

pub(super) async fn update_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(slug): Path<String>,
    Form(mut form): Form<EventTypeForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let et: Option<(String, String)> = sqlx::query_as(
        "SELECT et.id, et.account_id
         FROM event_types et
         JOIN accounts a ON a.id = et.account_id
         WHERE a.user_id = ? AND et.slug = ? AND et.team_id IS NULL",
    )
    .bind(&user.id)
    .bind(&slug)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let (et_id, account_id) = match et {
        Some(e) => e,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    // A user who may not edit the footer has any posted value ignored before
    // it is validated, so an over-long one cannot refuse a save that never
    // touches the footer.
    if !can_edit_guest_footer(&state.pool, user).await {
        form.guest_email_footer = None;
    }
    let new_slug = match validate_event_type_form(&form) {
        Ok(slug) => slug,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::EditPersonal {
                    et_id: &et_id,
                    slug: &slug,
                },
            )
            .await
            .into_response()
        }
    };
    // The booking questions (#210), validated before anything is written.
    let booking_questions =
        match questions::editor_questions(&state.pool, Some(&et_id), form.questions.as_deref())
            .await
        {
            Ok(questions) => questions,
            Err(e) => {
                return render_event_type_form_error(
                    &state,
                    &auth_user,
                    &e.message(auth_user.lang),
                    &form,
                    FormTarget::EditPersonal {
                        et_id: &et_id,
                        slug: &slug,
                    },
                )
                .await
                .into_response()
            }
        };
    let requires_confirmation = form.requires_confirmation.as_deref() == Some("on");
    let sms_phone_mode = resolve_phone_mode(
        &state.pool,
        user,
        form.sms_phone_mode.as_deref(),
        Some(&et_id),
    )
    .await;
    // `None` keeps the stored footer: the update below leaves the column.
    let guest_email_footer =
        resolve_guest_footer(&state.pool, user, form.guest_email_footer.as_deref()).await;
    let visibility = posted_visibility(&form);

    // Check slug uniqueness (and the reserved slug) if changed
    if new_slug != slug {
        if let Some(key) =
            slug_conflict(&state.pool, &new_slug, &account_id, None, Some(&et_id)).await
        {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::EditPersonal {
                    et_id: &et_id,
                    slug: &slug,
                },
            )
            .await
            .into_response();
        }
    }

    let location_type = form.location_type.as_deref().unwrap_or("link");
    let location_value = form
        .location_value
        .as_deref()
        .filter(|s| !s.trim().is_empty());

    let (bookable_from, bookable_until) = match parse_bookable_range(&form) {
        Ok(range) => range,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::EditPersonal {
                    et_id: &et_id,
                    slug: &slug,
                },
            )
            .await
            .into_response();
        }
    };

    let location_required = !meeting::is_auto_location(location_type);
    if location_required && location_value.is_none() {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "form-error-location-required", None),
            &form,
            FormTarget::EditPersonal {
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    if !acceptable_destination(
        &state.pool,
        &user.id,
        Some(&et_id),
        form.write_calendar_id.as_deref().unwrap_or("").trim(),
    )
    .await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "write-destination-not-yours", None),
            &form,
            FormTarget::EditPersonal {
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    if let Some(err) = google_meet_location_error(
        &state.pool,
        location_type,
        Some(&user.id),
        None,
        Some(&et_id),
    )
    .await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &err,
            &form,
            FormTarget::EditPersonal {
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    let reminder_minutes = posted_reminder_minutes(&form);

    let default_calendar_view = match form.default_calendar_view.as_deref().unwrap_or("month") {
        v @ ("month" | "week" | "column") => v.to_string(),
        _ => "month".to_string(),
    };

    let timezone = resolve_event_type_tz(
        form.timezone.as_deref(),
        stored_event_type_tz(&state.pool, &et_id).await.as_deref(),
        &event_type_followed_tz(&state.pool, &et_id).await,
    );
    let cancel_notice_min =
        parse_notice_to_minutes(&form.cancel_notice_value, &form.cancel_notice_unit);
    let reschedule_notice_min =
        parse_notice_to_minutes(&form.reschedule_notice_value, &form.reschedule_notice_unit);
    let booking_horizon_days = parse_optional_day_count(&form.booking_horizon_days);

    let meeting_pattern_override = form
        .meeting_pattern_override
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_string);

    // Lead capture rides along with the form. Settle it before anything else is
    // written, so a refusal (no acknowledgement) saves nothing.
    if let Err(refusal) = apply_lead_capture_toggle(
        &state.pool,
        &et_id,
        form.lead_capture.is_some(),
        form.lead_capture_acknowledged.as_deref() == Some("on"),
    )
    .await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, refusal.message_key(), None),
            &form,
            FormTarget::EditPersonal {
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    // The event type and its booking questions (#210) are written in one
    // transaction: a refused question list never leaves a half-saved type.
    let written = async {
        let mut tx = state.pool.begin().await?;
        sqlx::query(
            "UPDATE event_types SET slug = ?, title = ?, description = ?, duration_min = ?, slot_interval_min = ?, buffer_before = ?, buffer_after = ?, min_notice_min = ?, requires_confirmation = ?, location_type = ?, location_value = ?, reminder_minutes = ?, visibility = ?, max_additional_guests = ?, scheduling_mode = ?, default_calendar_view = ?, first_slot_only = ?, timezone = ?, cancel_notice_min = ?, reschedule_notice_min = ?, meeting_pattern_override = ?, sms_phone_mode = ?, guest_email_footer = CASE WHEN ? THEN ? ELSE guest_email_footer END, booking_horizon_days = ?, bookable_from = ?, bookable_until = ?, week_start = CASE WHEN ? THEN ? ELSE week_start END WHERE id = ?",
        )
        .bind(&new_slug)
        .bind(form.title.trim())
        .bind(form.description.as_deref().filter(|s| !s.trim().is_empty()))
        .bind(parse_int_field(&form.duration_min, 30))
        .bind(parse_optional_positive_int(&form.slot_interval_min))
        .bind(parse_int_field(&form.buffer_before, 0))
        .bind(parse_int_field(&form.buffer_after, 0))
        .bind(parse_int_field(&form.min_notice_min, 60))
        .bind(requires_confirmation as i32)
        .bind(location_type)
        .bind(location_value)
        .bind(reminder_minutes)
        .bind(visibility)
        .bind(parse_int_field(&form.max_additional_guests, 0))
        // A personal event type has no scheduling mode of its own.
        .bind("round_robin")
        .bind(&default_calendar_view)
        .bind(if form.first_slot_only.as_deref() == Some("on") { 1 } else { 0 })
        .bind(&timezone)
        .bind(cancel_notice_min)
        .bind(reschedule_notice_min)
        .bind(&meeting_pattern_override)
        .bind(&sms_phone_mode)
        .bind(guest_email_footer.is_some())
        .bind(guest_email_footer.flatten())
        .bind(booking_horizon_days)
        .bind(bookable_from)
        .bind(bookable_until)
        .bind(form.week_start.is_some())
        .bind(form.week_start.flatten().map(WeekStart::key))
        .bind(&et_id)
        .execute(&mut *tx)
        .await?;
        questions::save_in(
            &mut tx,
            &et_id,
            booking_questions.as_deref(),
            form.notes_mode.as_deref(),
        )
        .await?;
        save_section_in(&mut tx, &et_id, form.section.as_deref()).await?;
        tx.commit().await
    }
    .await;
    if let Err(e) = written {
        return event_type_write_failed(
            &state,
            &auth_user,
            &form,
            FormTarget::EditPersonal {
                et_id: &et_id,
                slug: &slug,
            },
            &e,
        )
        .await;
    }
    save_pending_settings(&state.pool, &et_id, &form, false).await;

    // Update availability rules: delete old, insert new. Pass the user's
    // profile-default schedule as a fallback so an empty submission falls back
    // to it instead of hardcoded Mon-Fri 09:00-17:00.
    let _ = sqlx::query("DELETE FROM availability_rules WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;

    ensure_user_avail_seeded(&state.pool, &auth_user.user.id).await;
    let user_default = load_user_avail_schedule(&state.pool, &auth_user.user.id).await;
    let schedule = parse_avail_schedule(
        form.avail_schedule.as_deref(),
        form.avail_days.as_deref(),
        form.avail_windows.as_deref(),
        form.avail_start.as_deref(),
        form.avail_end.as_deref(),
        Some(&user_default),
    );

    for (day, windows) in &schedule {
        for (ws, we) in windows {
            let rule_id = uuid::Uuid::new_v4().to_string();
            let _ = sqlx::query(
                "INSERT INTO availability_rules (id, event_type_id, day_of_week, start_time, end_time) VALUES (?, ?, ?, ?, ?)",
            )
            .bind(&rule_id)
            .bind(&et_id)
            .bind(day)
            .bind(ws)
            .bind(we)
            .execute(&state.pool)
            .await;
        }
    }

    // Update calendar selections: delete old, insert new
    let _ = sqlx::query("DELETE FROM event_type_calendars WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;

    if let Some(ref cal_ids_str) = form.calendar_ids {
        for cal_id in cal_ids_str.split(',') {
            let cal_id = cal_id.trim();
            if !cal_id.is_empty() {
                let _ = sqlx::query(
                    "INSERT INTO event_type_calendars (event_type_id, calendar_id) VALUES (?, ?)",
                )
                .bind(&et_id)
                .bind(cal_id)
                .execute(&state.pool)
                .await;
            }
        }
    }

    // Update booking frequency limits: delete old, insert new
    let _ = sqlx::query("DELETE FROM booking_frequency_limits WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    save_frequency_limits(&state.pool, &et_id, &form.frequency_limits).await;

    if let Some(calendar_id) = form.write_calendar_id.as_deref() {
        let _ = set_destination(&state.pool, &user.id, &et_id, calendar_id).await;
    }

    save_event_type_resources_authorized(
        &state.pool,
        &et_id,
        &auth_user.user.id,
        auth_user.user.role == "admin",
        None,
        &form.resource_ids,
        &form.resource_scheduling_mode,
    )
    .await;

    after_event_type_save(
        &state.pool,
        &et_id,
        &format!("/dashboard/event-types/{}/edit", new_slug),
        auth_user.lang,
    )
    .await
}

pub(super) async fn update_event_type_member_priority(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((slug, target_user_id)): Path<(String, String)>,
    Form(form): Form<PriorityForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    // Resolve a personal event type owned by this user (team priority is
    // handled by the group-scoped route).
    let et: Option<(String,)> = sqlx::query_as(
        "SELECT et.id FROM event_types et \
         JOIN accounts a ON a.id = et.account_id \
         WHERE a.user_id = ? AND et.slug = ? AND et.team_id IS NULL",
    )
    .bind(&user.id)
    .bind(&slug)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let et_id = match et {
        Some((id,)) => id,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    let weight: i64 = match form.priority.as_str() {
        "high" => 3,
        "medium" => 2,
        "exclude" => 0,
        _ => 1,
    };

    let _ = sqlx::query(
        "INSERT INTO event_type_member_weights (event_type_id, user_id, weight) \
         VALUES (?, ?, ?) \
         ON CONFLICT(event_type_id, user_id) DO UPDATE SET weight = excluded.weight",
    )
    .bind(&et_id)
    .bind(&target_user_id)
    .bind(weight)
    .execute(&state.pool)
    .await;

    tracing::info!(
        slug,
        target_user_id,
        priority = form.priority.as_str(),
        "updated member priority for event type"
    );

    Redirect::to(&format!("/dashboard/event-types/{}/edit", slug)).into_response()
}

pub(super) async fn update_group_event_type_member_priority(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((team_id, slug, target_user_id)): Path<(String, String, String)>,
    Form(form): Form<PriorityForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;
    let is_admin = user.role == "admin";

    // Resolve event type within the addressed team. Two teams may share the
    // same slug, so the team_id from the route is required for the lookup
    // to be unambiguous.
    let et: Option<(String,)> = if is_admin {
        sqlx::query_as(
            "SELECT et.id FROM event_types et \
             WHERE et.team_id = ? AND et.slug = ?",
        )
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    } else {
        sqlx::query_as(
            "SELECT et.id FROM event_types et \
             JOIN team_members tm ON tm.team_id = et.team_id \
             WHERE tm.user_id = ? AND tm.role = 'admin' AND et.team_id = ? AND et.slug = ?",
        )
        .bind(&user.id)
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    };

    let et_id = match et {
        Some((id,)) => id,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    let weight: i64 = match form.priority.as_str() {
        "high" => 3,
        "medium" => 2,
        "exclude" => 0,
        _ => 1,
    };

    let _ = sqlx::query(
        "INSERT INTO event_type_member_weights (event_type_id, user_id, weight) \
         VALUES (?, ?, ?) \
         ON CONFLICT(event_type_id, user_id) DO UPDATE SET weight = excluded.weight",
    )
    .bind(&et_id)
    .bind(&target_user_id)
    .bind(weight)
    .execute(&state.pool)
    .await;

    tracing::info!(
        slug,
        target_user_id,
        priority = form.priority.as_str(),
        "updated member priority for group event type"
    );

    Redirect::to(&format!(
        "/dashboard/group-event-types/{}/{}/edit",
        team_id, slug
    ))
    .into_response()
}

/// Toggle form: `then=edit` (the disabled banner on the edit form) returns to
/// that form instead of the list. Any other value is ignored, so the redirect
/// target is never taken from the request.
#[derive(Deserialize)]
pub(super) struct ToggleForm {
    _csrf: Option<String>,
    then: Option<String>,
}

impl ToggleForm {
    fn redirect(&self, edit_url: String) -> axum::response::Response {
        match self.then.as_deref() {
            Some("edit") => Redirect::to(&edit_url).into_response(),
            _ => Redirect::to("/dashboard/event-types").into_response(),
        }
    }
}

pub(super) async fn toggle_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(slug): Path<String>,
    Form(form): Form<ToggleForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let _ = sqlx::query(
        "UPDATE event_types SET enabled = CASE WHEN enabled = 1 THEN 0 ELSE 1 END
         WHERE slug = ? AND team_id IS NULL AND account_id IN (SELECT id FROM accounts WHERE user_id = ?)",
    )
    .bind(&slug)
    .bind(&user.id)
    .execute(&state.pool)
    .await;

    tracing::debug!(event_type_id = %slug, "event type toggled");

    form.redirect(format!("/dashboard/event-types/{slug}/edit"))
}

pub(super) async fn delete_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(slug): Path<String>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    // Find the personal event type owned by this user (team event types are
    // managed via the team-scoped routes).
    let et: Option<(String,)> = sqlx::query_as(
        "SELECT et.id FROM event_types et
         JOIN accounts a ON a.id = et.account_id
         WHERE et.slug = ? AND a.user_id = ? AND et.team_id IS NULL",
    )
    .bind(&slug)
    .bind(&user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);

    let et_id = match et {
        Some((id,)) => id,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    // Check for active bookings (confirmed or pending)
    let active_count: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM bookings WHERE event_type_id = ? AND status IN ('confirmed', 'pending')",
    )
    .bind(&et_id)
    .fetch_one(&state.pool)
    .await
    .unwrap_or(0);

    if active_count > 0 {
        // Can't delete — has active bookings. Just redirect back.
        return Redirect::to("/dashboard/event-types").into_response();
    }

    // Delete in order: availability_rules, availability_overrides, event_type_calendars, bookings (past/cancelled), then event_type
    let _ = sqlx::query("DELETE FROM availability_rules WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM availability_overrides WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM event_type_calendars WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM bookings WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM event_types WHERE id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;

    tracing::info!(event_type_id = %et_id, user = %auth_user.user.email, "event type deleted");

    Redirect::to("/dashboard/event-types").into_response()
}

/// Whether event type `et_id` is enabled; a missing row counts as enabled so
/// the edit form shows no banner for it.
async fn event_type_enabled(pool: &SqlitePool, et_id: &str) -> bool {
    sqlx::query_scalar::<_, i32>("SELECT enabled FROM event_types WHERE id = ?")
        .bind(et_id)
        .fetch_optional(pool)
        .await
        .ok()
        .flatten()
        .map(|e| e != 0)
        .unwrap_or(true)
}

// --- Event type form context, shared by the form pages and their error re-render ---

/// Teams `user` may create event types for: every team for a global admin,
/// otherwise the teams they administer.
async fn form_admin_teams(pool: &SqlitePool, user: &crate::models::User) -> Vec<(String, String)> {
    if user.role == "admin" {
        sqlx::query_as("SELECT t.id, t.name FROM teams t ORDER BY t.name")
            .fetch_all(pool)
            .await
            .unwrap_or_default()
    } else {
        sqlx::query_as(
            "SELECT t.id, t.name FROM teams t JOIN team_members tm ON tm.team_id = t.id WHERE tm.user_id = ? AND tm.role = 'admin' ORDER BY t.name",
        )
        .bind(&user.id)
        .fetch_all(pool)
        .await
        .unwrap_or_default()
    }
}

/// `teams` with their enabled members, for the team picker of the personal
/// create form and its client-side priority card.
async fn form_teams_with_members(
    pool: &SqlitePool,
    teams: &[(String, String)],
) -> Vec<minijinja::Value> {
    let mut out = Vec::new();
    for (id, name) in teams {
        let team_members: Vec<(String, String, Option<String>, String)> = sqlx::query_as(
            "SELECT u.id, u.name, u.avatar_path, u.timezone FROM users u \
             JOIN team_members tm ON tm.user_id = u.id \
             WHERE tm.team_id = ? AND u.enabled = 1 ORDER BY u.name",
        )
        .bind(id)
        .fetch_all(pool)
        .await
        .unwrap_or_default();
        let members_ctx: Vec<minijinja::Value> = team_members
            .iter()
            .map(|(uid, uname, ap, tz)| {
                context! {
                    user_id => uid,
                    name => uname,
                    has_avatar => ap.is_some(),
                    initials => compute_initials(uname),
                    timezone => tz,
                }
            })
            .collect();
        out.push(context! { id => id, name => name, members => members_ctx });
    }
    out
}

/// Every synced calendar of the user, for the calendar selection. With none
/// selected, only the busy ones (`is_busy = 1`) are checked, which leaves out
/// a colleague's shared one. A calendar that is not synced (#324) never
/// blocks, so it is not offered.
async fn form_calendars(pool: &SqlitePool, user_id: &str) -> Vec<minijinja::Value> {
    let calendars: Vec<(String, Option<String>, String)> = sqlx::query_as(
        "SELECT c.id, c.display_name, cs.name FROM calendars c
         JOIN caldav_sources cs ON cs.id = c.source_id
         JOIN accounts a ON a.id = cs.account_id
         WHERE a.user_id = ? AND c.sync_enabled = 1
         ORDER BY cs.name, c.display_name",
    )
    .bind(user_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    calendars
        .iter()
        .map(|(id, display_name, source_name)| context! {
            id => id,
            name => format!("{} ({})", display_name.as_deref().unwrap_or("Unnamed"), source_name),
        })
        .collect()
}

/// Enabled members of `team_id` with their weight on event type `et_id`
/// (round-robin priority, or 0 for a member a collective event type
/// excludes). Also selects each timezone so admins can spot a member whose
/// timezone is still the server default, which silently puts their working
/// hours in the wrong local time.
async fn form_priority_members(
    pool: &SqlitePool,
    team_id: &str,
    et_id: &str,
) -> Vec<minijinja::Value> {
    let members: Vec<(String, String, Option<String>, String)> = sqlx::query_as(
        "SELECT u.id, u.name, u.avatar_path, u.timezone \
         FROM users u JOIN team_members tm ON tm.user_id = u.id \
         WHERE tm.team_id = ? AND u.enabled = 1 \
         ORDER BY u.name",
    )
    .bind(team_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    let et_weights: Vec<(String, i64)> = sqlx::query_as(
        "SELECT user_id, weight FROM event_type_member_weights WHERE event_type_id = ?",
    )
    .bind(et_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    let wmap: std::collections::HashMap<String, i64> = et_weights.into_iter().collect();
    members
        .iter()
        .map(|(uid, name, avatar_path, timezone)| {
            let w = wmap.get(uid).copied().unwrap_or(1);
            context! {
                user_id => uid,
                name => name,
                has_avatar => avatar_path.is_some(),
                initials => compute_initials(name),
                weight => w,
                timezone => timezone,
            }
        })
        .collect()
}

/// Teams `user` may name as watchers of a team event type: every team for
/// a global admin, otherwise the teams `user` belongs to.
async fn watchable_teams(pool: &SqlitePool, user: &crate::models::User) -> Vec<(String, String)> {
    if user.role == "admin" {
        sqlx::query_as("SELECT id, name FROM teams ORDER BY name")
            .fetch_all(pool)
            .await
            .unwrap_or_default()
    } else {
        sqlx::query_as(
            "SELECT t.id, t.name FROM teams t JOIN team_members tm ON tm.team_id = t.id WHERE tm.user_id = ? ORDER BY t.name",
        )
        .bind(&user.id)
        .fetch_all(pool)
        .await
        .unwrap_or_default()
    }
}

/// The ids of [`watchable_teams`].
async fn watchable_team_ids(
    pool: &SqlitePool,
    user: &crate::models::User,
) -> std::collections::HashSet<String> {
    watchable_teams(pool, user)
        .await
        .into_iter()
        .map(|(id, _)| id)
        .collect()
}

/// Watcher teams attached to `et_id` that `user` may not change, because
/// they are not among [`watchable_teams`] (id, name, private), by name. The
/// edit form shows them as read-only rows and the save keeps them (#405).
/// Empty for a global admin.
async fn locked_watcher_teams(
    pool: &SqlitePool,
    user: &crate::models::User,
    et_id: &str,
) -> Vec<(String, String, bool)> {
    let watchable = watchable_team_ids(pool, user).await;
    let attached: Vec<(String, String, bool)> = sqlx::query_as(
        "SELECT t.id, t.name, t.visibility = 'private' FROM event_type_watchers w \
         JOIN teams t ON t.id = w.team_id WHERE w.event_type_id = ? ORDER BY t.name",
    )
    .bind(et_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    attached
        .into_iter()
        .filter(|(id, _, _)| !watchable.contains(id))
        .collect()
}

/// [`locked_watcher_teams`] as template context. A private team's name is
/// not shown to someone outside it: it reads "A private team".
async fn form_locked_watcher_teams(
    pool: &SqlitePool,
    user: &crate::models::User,
    et_id: &str,
    lang: &str,
) -> Vec<minijinja::Value> {
    locked_watcher_teams(pool, user, et_id)
        .await
        .into_iter()
        .map(|(id, name, private)| {
            let name = if private {
                crate::i18n::translate(lang, "etf-watcher-team-private", None)
            } else {
                name
            };
            context! { id => id, name => name }
        })
        .collect()
}

/// [`watchable_teams`], for the watcher section of the event type form.
async fn form_watcher_teams(
    pool: &SqlitePool,
    user: &crate::models::User,
) -> Vec<minijinja::Value> {
    watchable_teams(pool, user)
        .await
        .iter()
        .map(|(id, name)| context! { id => id, name => name })
        .collect()
}

/// Users the dynamic group link picker offers (excluding `user_id`).
async fn form_dg_eligible_users(pool: &SqlitePool, user_id: &str) -> Vec<minijinja::Value> {
    let users: Vec<(String, String, String, Option<String>)> = sqlx::query_as(
        "SELECT id, username, name, avatar_path FROM users WHERE enabled = 1 AND allow_dynamic_group = 1 AND id != ? AND username IS NOT NULL ORDER BY name",
    )
    .bind(user_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    users
        .iter()
        .map(|(id, username, name, avatar_path)| {
            context! {
                id => id,
                username => username,
                name => name,
                has_avatar => avatar_path.is_some(),
                initials => compute_initials(name),
            }
        })
        .collect()
}

/// The form error key for `slug` when another event type already holds it,
/// `None` when it is free. The schema keeps slugs unique per account
/// (personal and team event types alike, since a team event type is stored
/// under its creator's account) and per team (#313). `exclude_id` is the event
/// type being edited.
pub(super) async fn slug_conflict(
    pool: &SqlitePool,
    slug: &str,
    account_id: &str,
    team_id: Option<&str>,
    exclude_id: Option<&str>,
) -> Option<&'static str> {
    let taken = |scope: &'static str, value: String| async move {
        sqlx::query_scalar::<_, i64>(&format!(
            "SELECT 1 FROM event_types WHERE {scope} = ? AND slug = ? AND id IS NOT ?"
        ))
        .bind(value)
        .bind(slug)
        .bind(exclude_id)
        .fetch_optional(pool)
        .await
        .ok()
        .flatten()
        .is_some()
    };
    if let Some(tid) = team_id {
        if taken("team_id", tid.to_string()).await {
            return Some("form-error-event-type-slug-taken-team");
        }
    }
    if taken("account_id", account_id.to_string()).await {
        return Some("form-error-event-type-slug-taken");
    }
    None
}

/// Response for a failed event type INSERT or UPDATE: a slug taken between
/// `slug_conflict` and the write re-renders the form, anything else is a 500.
/// Either way nothing is reported as saved.
async fn event_type_write_failed(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    form: &EventTypeForm,
    target: FormTarget<'_>,
    error: &sqlx::Error,
) -> axum::response::Response {
    let Some(key) = slug_taken_key(error) else {
        return internal_error_response("save event type", error);
    };
    render_event_type_form_error(
        state,
        auth_user,
        &crate::i18n::translate(auth_user.lang, key, None),
        form,
        target,
    )
    .await
    .into_response()
}

/// The form error key for a write refused by one of the slug constraints:
/// the team message when the `(team_id, slug)` index refused it, the account
/// one otherwise. `None` for any other error.
pub(super) fn slug_taken_key(error: &sqlx::Error) -> Option<&'static str> {
    let db = error.as_database_error()?;
    if !db.is_unique_violation() {
        return None;
    }
    if db.message().contains("event_types.team_id") {
        Some("form-error-event-type-slug-taken-team")
    } else {
        Some("form-error-event-type-slug-taken")
    }
}

/// Which form an error re-render is for. The page must carry the same team,
/// calendar and member context as the form it replaces: a section left out
/// is not posted back, and the resubmit then silently drops what it held (a
/// team create turning personal, a collective event type turning
/// round-robin, watchers or calendars cleared).
#[derive(Clone, Copy)]
enum FormTarget<'a> {
    NewPersonal,
    EditPersonal {
        et_id: &'a str,
        slug: &'a str,
    },
    NewTeam {
        team_id: &'a str,
    },
    EditTeam {
        team_id: &'a str,
        et_id: &'a str,
        slug: &'a str,
    },
}

async fn render_event_type_form_error(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    error: &str,
    form: &EventTypeForm,
    target: FormTarget<'_>,
) -> Html<String> {
    // The questions as posted, so a refused save keeps the edits (#210).
    let booking_form_ctx = questions::editor_context(
        &state.pool,
        match target {
            FormTarget::EditPersonal { et_id, .. } | FormTarget::EditTeam { et_id, .. } => {
                Some(et_id)
            }
            _ => None,
        },
    )
    .await;
    let tmpl = match state.templates.get_template("event_type_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };
    let pool = &state.pool;
    let user = &auth_user.user;
    let editing = matches!(
        target,
        FormTarget::EditPersonal { .. } | FormTarget::EditTeam { .. }
    );
    let edited_event_type_id = match target {
        FormTarget::EditPersonal { et_id, .. } | FormTarget::EditTeam { et_id, .. } => Some(et_id),
        _ => None,
    };
    let scheduling_mode = posted_scheduling_mode(form);
    let posted_team = form.team_id.as_deref().unwrap_or("");
    let (is_group, form_team_id) = match target {
        FormTarget::NewTeam { team_id } | FormTarget::EditTeam { team_id, .. } => (true, team_id),
        _ => (false, posted_team),
    };
    let teams = match target {
        FormTarget::NewPersonal | FormTarget::NewTeam { .. } => {
            form_teams_with_members(pool, &form_admin_teams(pool, user).await).await
        }
        _ => Vec::new(),
    };
    let watcher_teams = match target {
        FormTarget::EditPersonal { .. } => Vec::new(),
        FormTarget::NewPersonal if teams.is_empty() => Vec::new(),
        _ => form_watcher_teams(pool, user).await,
    };
    let locked_watcher_teams = match target {
        FormTarget::EditTeam { et_id, .. } => {
            form_locked_watcher_teams(pool, user, et_id, auth_user.lang).await
        }
        _ => Vec::new(),
    };
    let priority_members = match target {
        FormTarget::EditTeam { team_id, et_id, .. } => {
            form_priority_members(pool, team_id, et_id).await
        }
        _ => Vec::new(),
    };
    let calendars = match target {
        FormTarget::NewPersonal | FormTarget::EditPersonal { .. } => {
            form_calendars(pool, &user.id).await
        }
        _ => Vec::new(),
    };
    // The destination the form posted, so a resubmit keeps it.
    let write_destination = match target {
        FormTarget::NewPersonal => {
            destination_form_ctx(
                pool,
                &user.id,
                auth_user.lang,
                None,
                form.write_calendar_id.as_deref().unwrap_or(""),
            )
            .await
        }
        FormTarget::EditPersonal { et_id, .. } => {
            destination_form_ctx(
                pool,
                &user.id,
                auth_user.lang,
                Some(et_id),
                form.write_calendar_id.as_deref().unwrap_or(""),
            )
            .await
        }
        _ => None,
    };
    // The stored slug: what the member priority buttons post to, since they
    // save at once, before the form (and its possibly changed slug) is saved.
    let original_slug = match target {
        FormTarget::EditPersonal { slug, .. } | FormTarget::EditTeam { slug, .. } => slug,
        _ => "",
    };
    let dg_eligible_users = match target {
        FormTarget::EditPersonal { .. } => form_dg_eligible_users(pool, &user.id).await,
        _ => Vec::new(),
    };

    let mut week_start_setting = match target {
        FormTarget::EditPersonal { et_id, .. } | FormTarget::EditTeam { et_id, .. } => {
            week_start::event(pool, et_id).await
        }
        _ => week_start::new_event(pool, &user.id).await,
    };
    if let Some(value) = form.week_start {
        week_start_setting.value = value;
    }

    // Echo the submitted resource selection back. Omitting resources_all
    // would hide the section entirely and a resubmit after a validation
    // error would then silently detach every resource.
    let attachable = if auth_user.user.role == "admin" {
        attachable_resources(&state.pool, &auth_user.user.id, true, None).await
    } else {
        attachable_resources_any_team(&state.pool, &auth_user.user.id).await
    };
    let resources_all: Vec<minijinja::Value> = attachable
        .iter()
        .map(|(id, name)| context! { id => id, name => name })
        .collect();

    // A form opened before the footer policy let this user edit footers has
    // no footer field: show the stored footer, so a resubmit from this page
    // posts it back rather than a blank that would clear it. A blank that was
    // posted stays blank.
    let form_guest_email_footer = match (&form.guest_email_footer, target) {
        (Some(posted), _) => posted.clone(),
        (None, FormTarget::EditPersonal { et_id, .. } | FormTarget::EditTeam { et_id, .. }) => {
            match stored_guest_footer(pool, et_id).await {
                Ok(footer) => footer,
                Err(e) => return internal_error_html("read stored guest footer", &e),
            }
        }
        (None, _) => String::new(),
    };

    let (impersonating, impersonating_name, _) = impersonation_ctx(auth_user);
    Html(
        tmpl.render(context! {
            resources_all => resources_all,
            can_manage_resources => auth_user.user.role == "admin",
            can_enable_sms => can_enable_sms(&state.pool, &auth_user.user).await,
            can_edit_guest_footer => can_edit_guest_footer(&state.pool, &auth_user.user).await,
            form_guest_email_footer => form_guest_email_footer,
            selected_resource_ids => form.resource_ids.clone().unwrap_or_default(),
            resource_scheduling_mode => form.resource_scheduling_mode.as_deref().unwrap_or("all"),
            editing => editing,
            overrides_url => match target {
                FormTarget::EditPersonal { et_id, .. } | FormTarget::EditTeam { et_id, .. } => {
                    overrides_url(et_id)
                }
                _ => String::new(),
            },
            form_title => form.title.as_str(),
            form_slug => form.slug.as_str(),
            form_description => form.description.as_deref().unwrap_or(""),
            form_duration => parse_int_field(&form.duration_min, 30),
            form_slot_interval => parse_optional_positive_int(&form.slot_interval_min).unwrap_or(0),
            form_buffer_before => form.buffer_before.as_str(),
            form_buffer_after => form.buffer_after.as_str(),
            form_min_notice => parse_int_field(&form.min_notice_min, 60),
            form_requires_confirmation => form.requires_confirmation.as_deref() == Some("on"),
            form_sms_phone_mode => crate::sms::phone_mode::parse(form.sms_phone_mode.as_deref().unwrap_or("")),
            form_visibility => form.visibility.as_deref().unwrap_or("public"),
            form_location_type => form.location_type.as_deref().unwrap_or("link"),
            form_section => form.section.as_deref().unwrap_or(""),
            section_suggestions => section_suggestions(pool, &user.id, (!form_team_id.is_empty()).then_some(form_team_id), form_team_id.is_empty()).await,
            order_url => if !form_team_id.is_empty() {
                format!("/dashboard/teams/{form_team_id}/order")
            } else {
                "/dashboard/event-types/order".to_string()
            },
            form_location_value => form.location_value.as_deref().unwrap_or(""),
            form_meeting_pattern_override => form.meeting_pattern_override.as_deref().unwrap_or(""),
            form_avail_days => form.avail_days.as_deref().unwrap_or("1,2,3,4,5"),
            form_avail_start => form.avail_start.as_deref().unwrap_or("09:00"),
            form_avail_end => form.avail_end.as_deref().unwrap_or("17:00"),
            form_avail_windows => form.avail_windows.as_deref().unwrap_or(""),
            form_avail_schedule => form.avail_schedule.as_deref().unwrap_or(""),
            form_questions => form.questions.as_deref().unwrap_or(&booking_form_ctx.questions_json),
            form_notes_mode => form.notes_mode.as_deref().map(questions::notes_mode).unwrap_or(booking_form_ctx.notes_mode),
            questions_preview_url => booking_form_ctx.preview_url,
            form_default_calendar_view => form.default_calendar_view.as_deref().unwrap_or("month"),
            week_start_setting => week_start_setting,
            form_first_slot_only => form.first_slot_only.as_deref() == Some("on"),
            form_frequency_limits => form.frequency_limits.as_str(),
            form_timezone => form.timezone.as_deref().unwrap_or(&auth_user.user.timezone),
            form_cancel_notice_value => parse_int_field(&form.cancel_notice_value, 0),
            form_cancel_notice_unit => match form.cancel_notice_unit.as_str() {
                "hours" => "hours",
                "days" => "days",
                _ => "minutes",
            },
            form_reschedule_notice_value => parse_int_field(&form.reschedule_notice_value, 0),
            form_reschedule_notice_unit => match form.reschedule_notice_unit.as_str() {
                "hours" => "hours",
                "days" => "days",
                _ => "minutes",
            },
            // Preserve what the user typed, so a validation error doesn't
            // silently blank the horizon back to "no limit".
            form_booking_horizon_days => form.booking_horizon_days.trim(),
            form_bookable_from => form.bookable_from.trim(),
            form_bookable_until => form.bookable_until.trim(),
            form_pending => PendingSettings::from_form(form)
                .unwrap_or(PendingSettings::DEFAULT)
                .context(),
            form_reminder_minutes => parse_int_field(&form.reminder_minutes, 0),
            form_max_additional_guests => parse_int_field(&form.max_additional_guests, 0),
            lead => lead_form_ctx(&state.pool, edited_event_type_id, Some(form.lead_capture.is_some())).await,
            form_scheduling_mode => scheduling_mode,
            is_group => is_group,
            form_team_id => form_team_id,
            teams => teams,
            watcher_teams => watcher_teams,
            locked_watcher_teams => locked_watcher_teams,
            selected_watcher_team_ids => form.watcher_team_ids.as_deref().unwrap_or(""),
            is_round_robin_group => is_group && scheduling_mode == "round_robin",
            is_collective_team => is_group && scheduling_mode == "collective",
            priority_members => priority_members,
            calendars => calendars,
            selected_calendar_ids => form.calendar_ids.as_deref().unwrap_or(""),
            write_destination => write_destination,
            owner_username => user.username.as_deref().unwrap_or(""),
            original_slug => original_slug,
            form_member_priorities => form.member_priorities.as_str(),
            dg_eligible_users => dg_eligible_users,
            tz_options => timezone_options(form.timezone.as_deref().unwrap_or(&auth_user.user.timezone), auth_user.lang),
            error => error,
            sidebar => sidebar_context(auth_user, "event-types"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

// --- Availability overrides ---

pub(super) async fn overrides_page(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Path(key): Path<String>,
) -> impl IntoResponse {
    let (et_id, et_title, team_id) =
        match resolve_overrides_target(&state.pool, &auth_user.user, &key).await {
            OverridesTarget::EventType(id, title, team_id) => (id, title, team_id),
            OverridesTarget::LegacySlug(id) => {
                return Redirect::to(&overrides_url(&id)).into_response()
            }
            OverridesTarget::NotFound => return dashboard_not_found(&state, &auth_user),
        };
    let is_team = team_id.is_some();

    let overrides: Vec<(String, String, Option<String>, Option<String>, i32)> = sqlx::query_as(
        "SELECT id, date, start_time, end_time, is_blocked FROM availability_overrides WHERE event_type_id = ? ORDER BY date, start_time",
    )
    .bind(&et_id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    // Dashboard handler: stays English until the dashboard surface is translated.
    let overrides_ctx: Vec<minijinja::Value> = overrides
        .iter()
        .map(|(id, date, start_time, end_time, is_blocked)| {
            let date_label = NaiveDate::parse_from_str(date, "%Y-%m-%d")
                .map(|d| crate::i18n::format_long_date(d, "en"))
                .unwrap_or_else(|_| date.clone());
            context! {
                id => id,
                date => date,
                date_label => date_label,
                start_time => start_time,
                end_time => end_time,
                is_blocked => *is_blocked != 0,
            }
        })
        .collect();

    let tmpl = match state.templates.get_template("overrides.html") {
        Ok(t) => t,
        Err(e) => return internal_error_response("template render", &e),
    };

    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);

    Html(
        tmpl.render(context! {
            sidebar => sidebar_context(&auth_user, "event-types"),
            lang => auth_user.lang,
            event_type_title => et_title,
            event_type_id => et_id,
            overrides => overrides_ctx,
            is_team => is_team,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_default(),
    )
    .into_response()
}

#[derive(Deserialize)]
pub(super) struct OverrideForm {
    _csrf: Option<String>,
    date: String,
    override_type: String,
    start_time: Option<String>,
    end_time: Option<String>,
}

pub(super) async fn create_override(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(key): Path<String>,
    Form(form): Form<OverrideForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    // A form from a page opened before the URLs moved to ids still posts to
    // the slug: accepted when the slug names exactly one event type.
    let et_id = match resolve_overrides_target(&state.pool, user, &key).await {
        OverridesTarget::EventType(id, _, _) | OverridesTarget::LegacySlug(id) => id,
        OverridesTarget::NotFound => return dashboard_not_found(&state, &auth_user),
    };
    let back = overrides_url(&et_id);

    // Validate date
    if NaiveDate::parse_from_str(&form.date, "%Y-%m-%d").is_err() {
        return Redirect::to(&back).into_response();
    }

    let is_blocked = form.override_type != "custom";
    let (start_time, end_time) = if !is_blocked {
        let s = form.start_time.as_deref().unwrap_or("");
        let e = form.end_time.as_deref().unwrap_or("");
        if s.is_empty() || e.is_empty() || s >= e {
            return Redirect::to(&back).into_response();
        }
        (Some(s.to_string()), Some(e.to_string()))
    } else {
        (None, None)
    };

    let id = uuid::Uuid::new_v4().to_string();
    let _ = sqlx::query(
        "INSERT INTO availability_overrides (id, event_type_id, date, start_time, end_time, is_blocked) VALUES (?, ?, ?, ?, ?, ?)",
    )
    .bind(&id)
    .bind(&et_id)
    .bind(&form.date)
    .bind(&start_time)
    .bind(&end_time)
    .bind(if is_blocked { 1 } else { 0 })
    .execute(&state.pool)
    .await;

    tracing::info!(
        override_id = %id,
        event_type_id = %et_id,
        date = %form.date,
        is_blocked = is_blocked,
        "availability override created"
    );

    Redirect::to(&back).into_response()
}

#[derive(Deserialize)]
pub(super) struct DeleteOverrideForm {
    _csrf: Option<String>,
}

pub(super) async fn delete_override(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((key, override_id)): Path<(String, String)>,
    Form(form): Form<DeleteOverrideForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    // Look up the override's event type, then check management policy via
    // `can_manage_event_type` so the rule lives in one place.
    let target_et_id: Option<String> =
        sqlx::query_scalar("SELECT event_type_id FROM availability_overrides WHERE id = ?")
            .bind(&override_id)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None);

    // Back to the page of the override's own event type, whatever the URL
    // said; the path key only matters when there is no such override.
    if let Some(et_id) = target_et_id {
        if can_manage_event_type(&state.pool, user, &et_id).await {
            let _ = sqlx::query("DELETE FROM availability_overrides WHERE id = ?")
                .bind(&override_id)
                .execute(&state.pool)
                .await;
            tracing::info!(override_id = %override_id, deleted_by = %user.email, "availability override deleted");
            return Redirect::to(&overrides_url(&et_id)).into_response();
        }
    }

    Redirect::to(&format!(
        "/dashboard/event-types/{}/overrides",
        urlencoding::encode(&key)
    ))
    .into_response()
}

// --- Group event type handlers ---

pub(super) async fn new_group_event_type_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
) -> impl IntoResponse {
    let user = &auth_user.user;
    let is_admin = user.role == "admin";

    let groups = form_admin_teams(&state.pool, user).await;

    if groups.is_empty() {
        return Html(if is_admin {
            crate::i18n::translate(auth_user.lang, "team-event-type-no-teams", None)
        } else {
            crate::i18n::translate(auth_user.lang, "team-event-type-not-team-admin", None)
        });
    }

    // With their members, for the priority card of the creation flow.
    let groups_ctx = form_teams_with_members(&state.pool, &groups).await;

    // Pre-fill availability from user's default schedule
    ensure_user_avail_seeded(&state.pool, &user.id).await;
    let user_avail = load_user_avail_schedule(&state.pool, &user.id).await;

    // The same watcher choice as the edit form.
    let watcher_teams_ctx = form_watcher_teams(&state.pool, user).await;

    let booking_form_ctx = questions::editor_context(&state.pool, None).await;
    let tmpl = match state.templates.get_template("event_type_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);
    let attachable = if auth_user.user.role == "admin" {
        attachable_resources(&state.pool, &auth_user.user.id, true, None).await
    } else {
        attachable_resources_any_team(&state.pool, &auth_user.user.id).await
    };
    let (resources_all, selected_resource_ids, resource_scheduling_mode) =
        resources_form_ctx(&state.pool, None, &attachable).await;
    Html(
        tmpl.render(context! {
            editing => false,
            is_group => true,
            teams => groups_ctx,
            resources_all => resources_all,
            can_manage_resources => auth_user.user.role == "admin",
            can_enable_sms => can_enable_sms(&state.pool, &auth_user.user).await,
            can_edit_guest_footer => can_edit_guest_footer(&state.pool, &auth_user.user).await,
            form_guest_email_footer => "",
            selected_resource_ids => selected_resource_ids,
            resource_scheduling_mode => resource_scheduling_mode,
            form_team_id => groups.first().map(|(id, _)| id.as_str()).unwrap_or(""),
            form_title => "",
            form_slug => "",
            form_description => "",
            form_duration => 30,
            form_slot_interval => 0,
            form_buffer_before => 0,
            form_buffer_after => 0,
            form_min_notice => 60,
            form_requires_confirmation => false,
            form_scheduling_mode => "round_robin",
            form_visibility => "public",
            form_reminder_minutes => 1440,
            form_max_additional_guests => 0,
            form_location_type => "link",
            form_section => "",
            section_suggestions => section_suggestions(&state.pool, &user.id, None, false).await,
            order_url => groups
                .first()
                .map(|(id, _)| format!("/dashboard/teams/{id}/order"))
                .unwrap_or_default(),
            form_location_value => "",
            form_meeting_pattern_override => "",
            form_avail_schedule => user_avail,
            form_questions => booking_form_ctx.questions_json,
            form_notes_mode => booking_form_ctx.notes_mode,
            questions_preview_url => booking_form_ctx.preview_url,
            form_default_calendar_view => "month",
            week_start_setting => week_start::new_event(&state.pool, &user.id).await,
            form_first_slot_only => false,
            form_frequency_limits => "",
            form_booking_horizon_days => "",
            form_pending => PendingSettings::DEFAULT.context(),
            form_timezone => &user.timezone,
            tz_options => timezone_options(&user.timezone, auth_user.lang),
            watcher_teams => watcher_teams_ctx,
            selected_watcher_team_ids => "",
            error => "",
            sidebar => sidebar_context(&auth_user, "event-types"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

pub(super) async fn create_group_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Form(mut form): Form<EventTypeForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let team_id = match form.team_id.as_deref().filter(|s| !s.trim().is_empty()) {
        Some(tid) => tid.to_string(),
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    let is_admin = user.role == "admin";

    // Only team admins (and global admins) can create team event types
    if !is_admin && !is_team_admin(&state.pool, &user.id, &team_id).await {
        return Html(crate::i18n::translate(
            auth_user.lang,
            "form-error-not-team-admin",
            None,
        ))
        .into_response();
    }

    // Find the user's account
    let account_id: Option<String> =
        sqlx::query_scalar("SELECT id FROM accounts WHERE user_id = ? LIMIT 1")
            .bind(&user.id)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None);

    let account_id = match account_id {
        Some(id) => id,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    // A user who may not edit the footer has any posted value ignored before
    // it is validated, so an over-long one cannot refuse a save that never
    // touches the footer.
    if !can_edit_guest_footer(&state.pool, user).await {
        form.guest_email_footer = None;
    }
    let slug = match validate_event_type_form(&form) {
        Ok(slug) => slug,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::NewTeam { team_id: &team_id },
            )
            .await
            .into_response()
        }
    };
    // The booking questions (#210), validated before anything is written.
    let booking_questions =
        match questions::editor_questions(&state.pool, None, form.questions.as_deref()).await {
            Ok(questions) => questions,
            Err(e) => {
                return render_event_type_form_error(
                    &state,
                    &auth_user,
                    &e.message(auth_user.lang),
                    &form,
                    FormTarget::NewTeam { team_id: &team_id },
                )
                .await
                .into_response()
            }
        };

    if let Some(key) = slug_conflict(&state.pool, &slug, &account_id, Some(&team_id), None).await {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, key, None),
            &form,
            FormTarget::NewTeam { team_id: &team_id },
        )
        .await
        .into_response();
    }

    let et_id = uuid::Uuid::new_v4().to_string();
    let requires_confirmation = form.requires_confirmation.as_deref() == Some("on");
    let sms_phone_mode =
        resolve_phone_mode(&state.pool, user, form.sms_phone_mode.as_deref(), None).await;
    // A footer that is not set is none on create.
    let guest_email_footer =
        resolve_guest_footer(&state.pool, user, form.guest_email_footer.as_deref())
            .await
            .flatten();
    let location_type = form.location_type.as_deref().unwrap_or("link");
    let location_value = form
        .location_value
        .as_deref()
        .filter(|s| !s.trim().is_empty());

    // Auto-meeting providers compute their own URL per booking; the static
    // location_value field is not used and may be empty.
    let (bookable_from, bookable_until) = match parse_bookable_range(&form) {
        Ok(range) => range,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::NewTeam { team_id: &team_id },
            )
            .await
            .into_response();
        }
    };

    let location_required = !meeting::is_auto_location(location_type);
    if location_required && location_value.is_none() {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "form-error-location-required", None),
            &form,
            FormTarget::NewTeam { team_id: &team_id },
        )
        .await
        .into_response();
    }

    if let Some(err) =
        google_meet_location_error(&state.pool, location_type, None, Some(&team_id), None).await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &err,
            &form,
            FormTarget::NewTeam { team_id: &team_id },
        )
        .await
        .into_response();
    }

    let default_calendar_view = match form.default_calendar_view.as_deref().unwrap_or("month") {
        v @ ("month" | "week" | "column") => v.to_string(),
        _ => "month".to_string(),
    };

    let first_slot_only = form.first_slot_only.as_deref() == Some("on");
    let timezone = normalize_event_type_tz(form.timezone.as_deref(), &user.timezone);
    let cancel_notice_min =
        parse_notice_to_minutes(&form.cancel_notice_value, &form.cancel_notice_unit);
    let reschedule_notice_min =
        parse_notice_to_minutes(&form.reschedule_notice_value, &form.reschedule_notice_unit);
    let booking_horizon_days = parse_optional_day_count(&form.booking_horizon_days);

    let meeting_pattern_override = form
        .meeting_pattern_override
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_string);

    let watchable = watchable_team_ids(&state.pool, user).await;

    // The event type, its booking questions (#210), member weights and
    // watchers are written in one transaction: a refused question list never
    // leaves a half-saved type.
    let written = async {
        let mut tx = state.pool.begin().await?;
        sqlx::query(
            "INSERT INTO event_types (id, account_id, slug, title, description, duration_min, slot_interval_min, buffer_before, buffer_after, min_notice_min, requires_confirmation, location_type, location_value, team_id, created_by_user_id, reminder_minutes, visibility, max_additional_guests, scheduling_mode, default_calendar_view, first_slot_only, timezone, cancel_notice_min, reschedule_notice_min, meeting_pattern_override, sms_phone_mode, guest_email_footer, booking_horizon_days, bookable_from, bookable_until, week_start)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
        )
        .bind(&et_id)
        .bind(&account_id)
        .bind(&slug)
        .bind(form.title.trim())
        .bind(form.description.as_deref().filter(|s| !s.trim().is_empty()))
        .bind(parse_int_field(&form.duration_min, 30))
        .bind(parse_optional_positive_int(&form.slot_interval_min))
        .bind(parse_int_field(&form.buffer_before, 0))
        .bind(parse_int_field(&form.buffer_after, 0))
        .bind(parse_int_field(&form.min_notice_min, 60))
        .bind(requires_confirmation as i32)
        .bind(location_type)
        .bind(location_value)
        .bind(&team_id)
        .bind(&user.id)
        .bind(posted_reminder_minutes(&form))
        .bind(posted_visibility(&form))
        .bind(parse_int_field(&form.max_additional_guests, 0))
        .bind(posted_scheduling_mode(&form))
        .bind(&default_calendar_view)
        .bind(first_slot_only as i32)
        .bind(&timezone)
        .bind(cancel_notice_min)
        .bind(reschedule_notice_min)
        .bind(&meeting_pattern_override)
        .bind(&sms_phone_mode)
        .bind(&guest_email_footer)
        .bind(booking_horizon_days)
        .bind(bookable_from)
        .bind(bookable_until)
        .bind(form.week_start.flatten().map(WeekStart::key))
        .execute(&mut *tx)
        .await?;
        questions::save_in(
            &mut tx,
            &et_id,
            booking_questions.as_deref(),
            form.notes_mode.as_deref(),
        )
        .await?;
        save_section_in(&mut tx, &et_id, form.section.as_deref()).await?;
        save_created_member_weights(&mut tx, &et_id, &team_id, &form.member_priorities).await?;
        save_watcher_teams(
            &mut tx,
            &et_id,
            form.watcher_team_ids.as_deref(),
            &watchable,
            &std::collections::HashSet::new(),
        )
        .await?;
        tx.commit().await
    }
    .await;
    if let Err(e) = written {
        return event_type_write_failed(
            &state,
            &auth_user,
            &form,
            FormTarget::NewTeam { team_id: &team_id },
            &e,
        )
        .await;
    }
    save_pending_settings(&state.pool, &et_id, &form, true).await;

    // Create availability rules. Pass the creating user's profile-default
    // schedule as a fallback so an empty submission falls back to it instead
    // of hardcoded Mon-Fri 09:00-17:00.
    ensure_user_avail_seeded(&state.pool, &user.id).await;
    let user_default = load_user_avail_schedule(&state.pool, &user.id).await;
    let schedule = parse_avail_schedule(
        form.avail_schedule.as_deref(),
        form.avail_days.as_deref(),
        form.avail_windows.as_deref(),
        form.avail_start.as_deref(),
        form.avail_end.as_deref(),
        Some(&user_default),
    );

    for (day, windows) in &schedule {
        for (ws, we) in windows {
            let rule_id = uuid::Uuid::new_v4().to_string();
            let _ = sqlx::query(
                "INSERT INTO availability_rules (id, event_type_id, day_of_week, start_time, end_time) VALUES (?, ?, ?, ?, ?)",
            )
            .bind(&rule_id)
            .bind(&et_id)
            .bind(day)
            .bind(ws)
            .bind(we)
            .execute(&state.pool)
            .await;
        }
    }

    // Save booking frequency limits
    save_frequency_limits(&state.pool, &et_id, &form.frequency_limits).await;

    save_event_type_resources_authorized(
        &state.pool,
        &et_id,
        &auth_user.user.id,
        auth_user.user.role == "admin",
        Some(&team_id),
        &form.resource_ids,
        &form.resource_scheduling_mode,
    )
    .await;

    after_event_type_save(
        &state.pool,
        &et_id,
        &format!("/dashboard/group-event-types/{}/{}/edit", team_id, slug),
        auth_user.lang,
    )
    .await
}

pub(super) async fn edit_group_event_type_form(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    Path((team_id, slug)): Path<(String, String)>,
    Query(query): Query<HashMap<String, String>>,
) -> impl IntoResponse {
    let user = &auth_user.user;

    let is_admin = user.role == "admin";

    let et: Option<(
        String,
        String,
        String,
        Option<String>,
        i32,
        i32,
        i32,
        i32,
        i32,
        String,
        Option<String>,
        Option<i32>,
        String,
        String,
        i32,
        String,
    )> = if is_admin {
        sqlx::query_as(
            "SELECT et.id, et.slug, et.title, et.description, et.duration_min, et.buffer_before, et.buffer_after, et.min_notice_min, et.requires_confirmation, et.location_type, et.location_value, et.reminder_minutes, et.team_id, et.visibility, et.max_additional_guests, et.scheduling_mode
             FROM event_types et
             WHERE et.team_id = ? AND et.slug = ?",
        )
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    } else {
        sqlx::query_as(
            "SELECT et.id, et.slug, et.title, et.description, et.duration_min, et.buffer_before, et.buffer_after, et.min_notice_min, et.requires_confirmation, et.location_type, et.location_value, et.reminder_minutes, et.team_id, et.visibility, et.max_additional_guests, et.scheduling_mode
             FROM event_types et
             JOIN team_members tm ON tm.team_id = et.team_id
             WHERE tm.user_id = ? AND tm.role = 'admin' AND et.team_id = ? AND et.slug = ?",
        )
        .bind(&user.id)
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    };

    let (
        et_id,
        et_slug,
        et_title,
        et_desc,
        duration,
        buf_before,
        buf_after,
        min_notice,
        requires_conf,
        loc_type,
        loc_value,
        reminder_min,
        team_id,
        visibility,
        max_additional_guests,
        scheduling_mode,
    ) = match et {
        Some(e) => e,
        None => {
            return Html(crate::i18n::translate(
                auth_user.lang,
                "error-event-type-not-found",
                None,
            ))
        }
    };

    let slot_interval: Option<i32> =
        sqlx::query_scalar("SELECT slot_interval_min FROM event_types WHERE id = ?")
            .bind(&et_id)
            .fetch_one(&state.pool)
            .await
            .unwrap_or(None);

    let default_calendar_view: String =
        sqlx::query_scalar("SELECT default_calendar_view FROM event_types WHERE id = ?")
            .bind(&et_id)
            .fetch_one(&state.pool)
            .await
            .unwrap_or_else(|_| "month".to_string());

    let first_slot_only: i32 =
        sqlx::query_scalar("SELECT first_slot_only FROM event_types WHERE id = ?")
            .bind(&et_id)
            .fetch_one(&state.pool)
            .await
            .unwrap_or(0);

    // With no timezone of its own the event type follows its owner's, so
    // show that one: posted back unchanged, the save keeps the column NULL.
    let form_timezone: String = match stored_event_type_tz(&state.pool, &et_id).await {
        Some(tz) => tz,
        None => event_type_followed_tz(&state.pool, &et_id).await,
    };

    // Min-notice for guest-initiated cancel and reschedule (NULL = no
    // restriction). Pulled separately to keep the existing tuple compact.
    let cancel_notice_min: Option<i32> = sqlx::query_scalar::<_, Option<i32>>(
        "SELECT cancel_notice_min FROM event_types WHERE id = ?",
    )
    .bind(&et_id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten();
    let reschedule_notice_min: Option<i32> = sqlx::query_scalar::<_, Option<i32>>(
        "SELECT reschedule_notice_min FROM event_types WHERE id = ?",
    )
    .bind(&et_id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten();
    let (form_cancel_notice_value, form_cancel_notice_unit) =
        minutes_to_notice_form(cancel_notice_min);
    let (form_reschedule_notice_value, form_reschedule_notice_unit) =
        minutes_to_notice_form(reschedule_notice_min);
    // Blank renders as "no limit"; 0 is a real value meaning "today only".
    let booking_window = get_booking_window(&state.pool, &et_id).await;
    let form_booking_horizon_days = booking_window
        .horizon_days
        .map(|v| v.to_string())
        .unwrap_or_default();
    let form_pending = PendingSettings::load(&state.pool, &et_id).await.context();
    let booking_window_warnings =
        booking_window_warnings(&state.pool, &et_id, &booking_window, auth_user.lang).await;

    let meeting_pattern_override: Option<String> = sqlx::query_scalar::<_, Option<String>>(
        "SELECT meeting_pattern_override FROM event_types WHERE id = ?",
    )
    .bind(&et_id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None)
    .flatten();

    // Get current availability rules
    let all_rules: Vec<(i32, String, String)> = sqlx::query_as(
        "SELECT day_of_week, start_time, end_time FROM availability_rules WHERE event_type_id = ? ORDER BY day_of_week, start_time",
    )
    .bind(&et_id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    let avail_days: String = {
        let mut days: Vec<i32> = all_rules.iter().map(|(d, _, _)| *d).collect();
        days.sort();
        days.dedup();
        days.iter()
            .map(|d| d.to_string())
            .collect::<Vec<_>>()
            .join(",")
    };

    let mut windows: Vec<(String, String)> = Vec::new();
    for (_, s, e) in &all_rules {
        let pair = (s.clone(), e.clone());
        if !windows.contains(&pair) {
            windows.push(pair);
        }
    }
    let avail_windows: String = windows
        .iter()
        .map(|(s, e)| format!("{}-{}", s, e))
        .collect::<Vec<_>>()
        .join(",");
    let (avail_start, avail_end) = windows
        .first()
        .cloned()
        .unwrap_or_else(|| ("09:00".to_string(), "17:00".to_string()));

    // Build per-day schedule string
    let avail_schedule = build_avail_schedule(&all_rules);

    // Fetch team members with per-ET weights (round-robin priority OR collective exclusion)
    let is_round_robin_group = scheduling_mode == "round_robin";
    let is_collective_team = scheduling_mode == "collective";
    let members_ctx: Vec<minijinja::Value> = if is_round_robin_group || is_collective_team {
        form_priority_members(&state.pool, &team_id, &et_id).await
    } else {
        Vec::new()
    };

    let watcher_teams_ctx = form_watcher_teams(&state.pool, user).await;
    let locked_watcher_teams_ctx =
        form_locked_watcher_teams(&state.pool, user, &et_id, auth_user.lang).await;

    // Load selected watcher team IDs
    let selected_watchers: Vec<(String,)> =
        sqlx::query_as("SELECT team_id FROM event_type_watchers WHERE event_type_id = ?")
            .bind(&et_id)
            .fetch_all(&state.pool)
            .await
            .unwrap_or_default();
    let selected_watcher_team_ids: String = selected_watchers
        .iter()
        .map(|(id,)| id.as_str())
        .collect::<Vec<_>>()
        .join(",");

    // Fetch booking frequency limits
    let freq_limits: Vec<(i32, String, i32)> = sqlx::query_as(
        "SELECT max_bookings, period, per_member FROM booking_frequency_limits WHERE event_type_id = ?",
    )
    .bind(&et_id)
    .fetch_all(&state.pool)
    .await
    .unwrap_or_default();

    let form_frequency_limits = freq_limits
        .iter()
        .map(|(c, p, m)| {
            if *m != 0 {
                format!("{}:{}:m", c, p)
            } else {
                format!("{}:{}", c, p)
            }
        })
        .collect::<Vec<_>>()
        .join(",");

    let form_sms_phone_mode = stored_sms_phone_mode(&state.pool, &et_id).await;

    let booking_form_ctx = questions::editor_context(&state.pool, Some(&et_id)).await;
    let tmpl = match state.templates.get_template("event_type_form.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("template render", &e),
    };

    let attachable = attachable_resources(
        &state.pool,
        &auth_user.user.id,
        auth_user.user.role == "admin",
        Some(&team_id),
    )
    .await;
    let (resources_all, selected_resource_ids, resource_scheduling_mode) =
        resources_form_ctx(&state.pool, Some(&et_id), &attachable).await;
    // Never shown blank when it cannot be read: saving that form would erase it.
    let form_guest_email_footer = match stored_guest_footer(&state.pool, &et_id).await {
        Ok(footer) => footer,
        Err(e) => return internal_error_html("read stored guest footer", &e),
    };
    let (impersonating, impersonating_name, _) = impersonation_ctx(&auth_user);
    Html(
        tmpl.render(context! {
            editing => true,
            is_group => true,
            overrides_url => overrides_url(&et_id),
            form_enabled => event_type_enabled(&state.pool, &et_id).await,
            toggle_url => format!("/dashboard/group-event-types/{team_id}/{et_slug}/toggle"),
            form_team_id => team_id,
            original_slug => et_slug,
            resources_all => resources_all,
            can_manage_resources => auth_user.user.role == "admin",
            can_enable_sms => can_enable_sms(&state.pool, &auth_user.user).await,
            can_edit_guest_footer => can_edit_guest_footer(&state.pool, &auth_user.user).await,
            form_guest_email_footer => form_guest_email_footer,
            selected_resource_ids => selected_resource_ids,
            resource_scheduling_mode => resource_scheduling_mode,
            form_title => et_title,
            form_slug => et_slug,
            form_description => et_desc.unwrap_or_default(),
            form_duration => duration,
            form_slot_interval => slot_interval.unwrap_or(0),
            form_buffer_before => buf_before,
            form_buffer_after => buf_after,
            form_min_notice => min_notice,
            form_requires_confirmation => requires_conf != 0,
            form_sms_phone_mode => form_sms_phone_mode,
            form_visibility => visibility,
            form_location_type => loc_type,
            form_section => stored_section(&state.pool, &et_id).await,
            section_suggestions => section_suggestions(&state.pool, &user.id, Some(&team_id), false).await,
            order_url => format!("/dashboard/teams/{team_id}/order"),
            form_location_value => loc_value.unwrap_or_default(),
            form_meeting_pattern_override => meeting_pattern_override.clone().unwrap_or_default(),
            form_avail_days => avail_days,
            form_avail_start => avail_start,
            form_avail_end => avail_end,
            form_avail_windows => avail_windows,
            form_avail_schedule => avail_schedule,
            form_questions => booking_form_ctx.questions_json,
            form_notes_mode => booking_form_ctx.notes_mode,
            questions_preview_url => booking_form_ctx.preview_url,
            form_reminder_minutes => reminder_min.unwrap_or(0),
            form_max_additional_guests => max_additional_guests,
            lead => lead_form_ctx(&state.pool, Some(&et_id), None).await,
            form_scheduling_mode => scheduling_mode,
            form_default_calendar_view => default_calendar_view,
            week_start_setting => week_start::event(&state.pool, &et_id).await,
            form_first_slot_only => first_slot_only != 0,
            form_frequency_limits => form_frequency_limits,
            form_timezone => &form_timezone,
            form_cancel_notice_value => form_cancel_notice_value,
            form_cancel_notice_unit => form_cancel_notice_unit,
            form_reschedule_notice_value => form_reschedule_notice_value,
            form_reschedule_notice_unit => form_reschedule_notice_unit,
            form_booking_horizon_days => form_booking_horizon_days,
            form_pending => form_pending,
            form_bookable_from => format_optional_date(booking_window.bookable_from),
            form_bookable_until => format_optional_date(booking_window.bookable_until),
            booking_window_warnings => booking_window_warnings,
            saved => query.contains_key("saved"),
            tz_options => timezone_options(&form_timezone, auth_user.lang),
            is_round_robin_group => is_round_robin_group,
            is_collective_team => is_collective_team,
            priority_members => members_ctx,
            watcher_teams => watcher_teams_ctx,
            locked_watcher_teams => locked_watcher_teams_ctx,
            selected_watcher_team_ids => selected_watcher_team_ids,
            error => "",
            sidebar => sidebar_context(&auth_user, "event-types"),
            lang => auth_user.lang,
            impersonating => impersonating,
            impersonating_name => impersonating_name,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

pub(super) async fn update_group_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((team_id, slug)): Path<(String, String)>,
    Form(mut form): Form<EventTypeForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let is_admin = user.role == "admin";

    let et: Option<(String, String)> = if is_admin {
        sqlx::query_as(
            "SELECT et.id, et.team_id
             FROM event_types et
             WHERE et.team_id = ? AND et.slug = ?",
        )
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    } else {
        sqlx::query_as(
            "SELECT et.id, et.team_id
             FROM event_types et
             JOIN team_members tm ON tm.team_id = et.team_id
             WHERE tm.user_id = ? AND tm.role = 'admin' AND et.team_id = ? AND et.slug = ?",
        )
        .bind(&user.id)
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    };

    let (et_id, team_id) = match et {
        Some(e) => e,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    // A user who may not edit the footer has any posted value ignored before
    // it is validated, so an over-long one cannot refuse a save that never
    // touches the footer.
    if !can_edit_guest_footer(&state.pool, user).await {
        form.guest_email_footer = None;
    }
    let new_slug = match validate_event_type_form(&form) {
        Ok(slug) => slug,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::EditTeam {
                    team_id: &team_id,
                    et_id: &et_id,
                    slug: &slug,
                },
            )
            .await
            .into_response()
        }
    };
    // The booking questions (#210), validated before anything is written.
    let booking_questions =
        match questions::editor_questions(&state.pool, Some(&et_id), form.questions.as_deref())
            .await
        {
            Ok(questions) => questions,
            Err(e) => {
                return render_event_type_form_error(
                    &state,
                    &auth_user,
                    &e.message(auth_user.lang),
                    &form,
                    FormTarget::EditTeam {
                        team_id: &team_id,
                        et_id: &et_id,
                        slug: &slug,
                    },
                )
                .await
                .into_response()
            }
        };
    let requires_confirmation = form.requires_confirmation.as_deref() == Some("on");
    let sms_phone_mode = resolve_phone_mode(
        &state.pool,
        user,
        form.sms_phone_mode.as_deref(),
        Some(&et_id),
    )
    .await;
    // `None` keeps the stored footer: the update below leaves the column.
    let guest_email_footer =
        resolve_guest_footer(&state.pool, user, form.guest_email_footer.as_deref()).await;
    let visibility = posted_visibility(&form);

    // Check slug uniqueness if changed: within the team, and within the
    // account the event type is stored under (its creator's).
    if new_slug != slug {
        let owner_account: String =
            sqlx::query_scalar("SELECT account_id FROM event_types WHERE id = ?")
                .bind(&et_id)
                .fetch_one(&state.pool)
                .await
                .unwrap_or_default();
        if let Some(key) = slug_conflict(
            &state.pool,
            &new_slug,
            &owner_account,
            Some(&team_id),
            Some(&et_id),
        )
        .await
        {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::EditTeam {
                    team_id: &team_id,
                    et_id: &et_id,
                    slug: &slug,
                },
            )
            .await
            .into_response();
        }
    }

    let location_type = form.location_type.as_deref().unwrap_or("link");
    let location_value = form
        .location_value
        .as_deref()
        .filter(|s| !s.trim().is_empty());

    let (bookable_from, bookable_until) = match parse_bookable_range(&form) {
        Ok(range) => range,
        Err(key) => {
            return render_event_type_form_error(
                &state,
                &auth_user,
                &crate::i18n::translate(auth_user.lang, key, None),
                &form,
                FormTarget::EditTeam {
                    team_id: &team_id,
                    et_id: &et_id,
                    slug: &slug,
                },
            )
            .await
            .into_response();
        }
    };

    let location_required = !meeting::is_auto_location(location_type);
    if location_required && location_value.is_none() {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, "form-error-location-required", None),
            &form,
            FormTarget::EditTeam {
                team_id: &team_id,
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    if let Some(err) = google_meet_location_error(
        &state.pool,
        location_type,
        None,
        Some(&team_id),
        Some(&et_id),
    )
    .await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &err,
            &form,
            FormTarget::EditTeam {
                team_id: &team_id,
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    let reminder_minutes = posted_reminder_minutes(&form);

    let default_calendar_view = match form.default_calendar_view.as_deref().unwrap_or("month") {
        v @ ("month" | "week" | "column") => v.to_string(),
        _ => "month".to_string(),
    };

    let timezone = resolve_event_type_tz(
        form.timezone.as_deref(),
        stored_event_type_tz(&state.pool, &et_id).await.as_deref(),
        &event_type_followed_tz(&state.pool, &et_id).await,
    );
    let cancel_notice_min =
        parse_notice_to_minutes(&form.cancel_notice_value, &form.cancel_notice_unit);
    let reschedule_notice_min =
        parse_notice_to_minutes(&form.reschedule_notice_value, &form.reschedule_notice_unit);
    let booking_horizon_days = parse_optional_day_count(&form.booking_horizon_days);

    let meeting_pattern_override = form
        .meeting_pattern_override
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_string);

    // A watcher team already attached that the editor may not change (they
    // are not in it) stays, whatever the form posted: the form shows it as a
    // read-only row (#405).
    let watchable = watchable_team_ids(&state.pool, user).await;
    let locked_watchers: std::collections::HashSet<String> =
        locked_watcher_teams(&state.pool, user, &et_id)
            .await
            .into_iter()
            .map(|(id, _, _)| id)
            .collect();

    // Lead capture rides along with the form. Settle it before anything else is
    // written, so a refusal (no acknowledgement) saves nothing.
    if let Err(refusal) = apply_lead_capture_toggle(
        &state.pool,
        &et_id,
        form.lead_capture.is_some(),
        form.lead_capture_acknowledged.as_deref() == Some("on"),
    )
    .await
    {
        return render_event_type_form_error(
            &state,
            &auth_user,
            &crate::i18n::translate(auth_user.lang, refusal.message_key(), None),
            &form,
            FormTarget::EditTeam {
                team_id: &team_id,
                et_id: &et_id,
                slug: &slug,
            },
        )
        .await
        .into_response();
    }

    // The event type, its booking questions (#210) and its watchers are
    // written in one transaction: a refused question list never leaves a
    // half-saved type.
    let written = async {
        let mut tx = state.pool.begin().await?;
        sqlx::query(
            "UPDATE event_types SET slug = ?, title = ?, description = ?, duration_min = ?, slot_interval_min = ?, buffer_before = ?, buffer_after = ?, min_notice_min = ?, requires_confirmation = ?, location_type = ?, location_value = ?, reminder_minutes = ?, visibility = ?, max_additional_guests = ?, scheduling_mode = ?, default_calendar_view = ?, first_slot_only = ?, timezone = ?, cancel_notice_min = ?, reschedule_notice_min = ?, meeting_pattern_override = ?, sms_phone_mode = ?, guest_email_footer = CASE WHEN ? THEN ? ELSE guest_email_footer END, booking_horizon_days = ?, bookable_from = ?, bookable_until = ?, week_start = CASE WHEN ? THEN ? ELSE week_start END WHERE id = ?",
        )
        .bind(&new_slug)
        .bind(form.title.trim())
        .bind(form.description.as_deref().filter(|s| !s.trim().is_empty()))
        .bind(parse_int_field(&form.duration_min, 30))
        .bind(parse_optional_positive_int(&form.slot_interval_min))
        .bind(parse_int_field(&form.buffer_before, 0))
        .bind(parse_int_field(&form.buffer_after, 0))
        .bind(parse_int_field(&form.min_notice_min, 60))
        .bind(requires_confirmation as i32)
        .bind(location_type)
        .bind(location_value)
        .bind(reminder_minutes)
        .bind(visibility)
        .bind(parse_int_field(&form.max_additional_guests, 0))
        .bind(posted_scheduling_mode(&form))
        .bind(&default_calendar_view)
        .bind(if form.first_slot_only.as_deref() == Some("on") { 1 } else { 0 })
        .bind(&timezone)
        .bind(cancel_notice_min)
        .bind(reschedule_notice_min)
        .bind(&meeting_pattern_override)
        .bind(&sms_phone_mode)
        .bind(guest_email_footer.is_some())
        .bind(guest_email_footer.flatten())
        .bind(booking_horizon_days)
        .bind(bookable_from)
        .bind(bookable_until)
        .bind(form.week_start.is_some())
        .bind(form.week_start.flatten().map(WeekStart::key))
        .bind(&et_id)
        .execute(&mut *tx)
        .await?;
        questions::save_in(
            &mut tx,
            &et_id,
            booking_questions.as_deref(),
            form.notes_mode.as_deref(),
        )
        .await?;
        save_section_in(&mut tx, &et_id, form.section.as_deref()).await?;
        save_watcher_teams(
            &mut tx,
            &et_id,
            form.watcher_team_ids.as_deref(),
            &watchable,
            &locked_watchers,
        )
        .await?;
        tx.commit().await
    }
    .await;
    if let Err(e) = written {
        return event_type_write_failed(
            &state,
            &auth_user,
            &form,
            FormTarget::EditTeam {
                team_id: &team_id,
                et_id: &et_id,
                slug: &slug,
            },
            &e,
        )
        .await;
    }
    save_pending_settings(&state.pool, &et_id, &form, false).await;

    // Update availability rules. Pass the editing user's profile-default
    // schedule as a fallback so an empty submission falls back to it instead
    // of hardcoded Mon-Fri 09:00-17:00.
    let _ = sqlx::query("DELETE FROM availability_rules WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;

    ensure_user_avail_seeded(&state.pool, &user.id).await;
    let user_default = load_user_avail_schedule(&state.pool, &user.id).await;
    let schedule = parse_avail_schedule(
        form.avail_schedule.as_deref(),
        form.avail_days.as_deref(),
        form.avail_windows.as_deref(),
        form.avail_start.as_deref(),
        form.avail_end.as_deref(),
        Some(&user_default),
    );

    for (day, windows) in &schedule {
        for (ws, we) in windows {
            let rule_id = uuid::Uuid::new_v4().to_string();
            let _ = sqlx::query(
                "INSERT INTO availability_rules (id, event_type_id, day_of_week, start_time, end_time) VALUES (?, ?, ?, ?, ?)",
            )
            .bind(&rule_id)
            .bind(&et_id)
            .bind(day)
            .bind(ws)
            .bind(we)
            .execute(&state.pool)
            .await;
        }
    }

    // Update booking frequency limits: delete old, insert new
    let _ = sqlx::query("DELETE FROM booking_frequency_limits WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    save_frequency_limits(&state.pool, &et_id, &form.frequency_limits).await;

    save_event_type_resources_authorized(
        &state.pool,
        &et_id,
        &auth_user.user.id,
        auth_user.user.role == "admin",
        Some(&team_id),
        &form.resource_ids,
        &form.resource_scheduling_mode,
    )
    .await;

    after_event_type_save(
        &state.pool,
        &et_id,
        &format!("/dashboard/group-event-types/{}/{}/edit", team_id, new_slug),
        auth_user.lang,
    )
    .await
}

pub(super) async fn toggle_group_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((team_id, slug)): Path<(String, String)>,
    Form(form): Form<ToggleForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &form._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let is_admin = user.role == "admin";

    // Scope by team_id from the route to disambiguate slugs shared across teams.
    let et: Option<(String,)> = if is_admin {
        sqlx::query_as("SELECT id FROM event_types WHERE team_id = ? AND slug = ?")
            .bind(&team_id)
            .bind(&slug)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None)
    } else {
        sqlx::query_as(
            "SELECT et.id FROM event_types et \
             JOIN team_members tm ON tm.team_id = et.team_id \
             WHERE et.team_id = ? AND et.slug = ? AND tm.user_id = ? AND tm.role = 'admin' \
             LIMIT 1",
        )
        .bind(&team_id)
        .bind(&slug)
        .bind(&user.id)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    };

    if let Some((et_id,)) = et {
        let _ = sqlx::query(
            "UPDATE event_types SET enabled = CASE WHEN enabled = 1 THEN 0 ELSE 1 END WHERE id = ?",
        )
        .bind(&et_id)
        .execute(&state.pool)
        .await;

        tracing::debug!(event_type_id = %et_id, event_type_slug = %slug, "group event type toggled");
    }

    form.redirect(format!(
        "/dashboard/group-event-types/{team_id}/{slug}/edit"
    ))
}

pub(super) async fn delete_group_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((team_id, slug)): Path<(String, String)>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    let user = &auth_user.user;

    let is_admin = user.role == "admin";

    let et: Option<(String,)> = if is_admin {
        sqlx::query_as(
            "SELECT et.id FROM event_types et
             WHERE et.team_id = ? AND et.slug = ?",
        )
        .bind(&team_id)
        .bind(&slug)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    } else {
        sqlx::query_as(
            "SELECT et.id FROM event_types et
             JOIN team_members tm ON tm.team_id = et.team_id
             WHERE et.team_id = ? AND et.slug = ? AND tm.user_id = ? AND tm.role = 'admin' LIMIT 1",
        )
        .bind(&team_id)
        .bind(&slug)
        .bind(&user.id)
        .fetch_optional(&state.pool)
        .await
        .unwrap_or(None)
    };

    let et_id = match et {
        Some((id,)) => id,
        None => return Redirect::to("/dashboard/event-types").into_response(),
    };

    // Check for active bookings
    let active_count: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM bookings WHERE event_type_id = ? AND status IN ('confirmed', 'pending')",
    )
    .bind(&et_id)
    .fetch_one(&state.pool)
    .await
    .unwrap_or(0);

    if active_count > 0 {
        return Redirect::to("/dashboard/event-types").into_response();
    }

    // Delete in order: availability_rules, availability_overrides, event_type_calendars, bookings, event_type
    let _ = sqlx::query("DELETE FROM availability_rules WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM availability_overrides WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM event_type_calendars WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM bookings WHERE event_type_id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;
    let _ = sqlx::query("DELETE FROM event_types WHERE id = ?")
        .bind(&et_id)
        .execute(&state.pool)
        .await;

    tracing::info!(event_type_id = %et_id, user = %auth_user.user.email, "group event type deleted");

    Redirect::to("/dashboard/event-types").into_response()
}

// --- Duplicate event type (#235) ---

/// Copies the personal event type `slug` owned by the caller and opens the
/// copy's edit form; anything else lands back on the list.
pub(super) async fn duplicate_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path(slug): Path<String>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    let et_id: Option<String> = sqlx::query_scalar(
        "SELECT et.id FROM event_types et
         JOIN accounts a ON a.id = et.account_id
         WHERE et.slug = ? AND a.user_id = ? AND et.team_id IS NULL",
    )
    .bind(&slug)
    .bind(&auth_user.user.id)
    .fetch_optional(&state.pool)
    .await
    .unwrap_or(None);
    duplicate_and_open(&state, &auth_user, et_id, |s| {
        format!("/dashboard/event-types/{s}/edit")
    })
    .await
}

/// Copies the team event type `slug` of `team_id` for a team admin (or a
/// global admin) and opens the copy's edit form; anything else lands back on
/// the list.
pub(super) async fn duplicate_group_event_type(
    State(state): State<Arc<AppState>>,
    auth_user: crate::auth::AuthUser,
    headers: HeaderMap,
    Path((team_id, slug)): Path<(String, String)>,
    Form(csrf): Form<CsrfForm>,
) -> impl IntoResponse {
    if let Err(resp) = verify_csrf_token(&headers, &csrf._csrf) {
        return resp;
    }
    let et_id: Option<String> =
        sqlx::query_scalar("SELECT id FROM event_types WHERE team_id = ? AND slug = ?")
            .bind(&team_id)
            .bind(&slug)
            .fetch_optional(&state.pool)
            .await
            .unwrap_or(None);
    duplicate_and_open(&state, &auth_user, et_id, |s| {
        format!("/dashboard/group-event-types/{team_id}/{s}/edit")
    })
    .await
}

/// Duplicates `et_id` when the caller may manage it and redirects to the
/// copy's edit form at `edit_url(new_slug)`; a missing or foreign event type
/// or a failed copy redirects to the list instead.
async fn duplicate_and_open(
    state: &AppState,
    auth_user: &crate::auth::AuthUser,
    et_id: Option<String>,
    edit_url: impl Fn(&str) -> String,
) -> axum::response::Response {
    let list = Redirect::to("/dashboard/event-types").into_response();
    let Some(et_id) = et_id else { return list };
    if !can_manage_event_type(&state.pool, &auth_user.user, &et_id).await {
        return list;
    }
    match duplicate_event_type_rows(&state.pool, &et_id, &auth_user.user, auth_user.lang).await {
        Some(new_slug) => {
            tracing::info!(event_type_id = %et_id, new_slug = %new_slug, user_id = %auth_user.user.id, "event type duplicated");
            Redirect::to(&edit_url(&new_slug)).into_response()
        }
        None => list,
    }
}

/// Copies event type `et_id` with every setting and child row (availability
/// rules and overrides, calendar selection, member weights, booking limits,
/// watchers, resources) under the first free `<slug>-copy[-N]` slug, titled
/// per `event-types-duplicate-title` in `lang`, disabled, and credited to
/// `user`. Returns the new slug; `None` when the source is gone or a write
/// failed, in which case nothing is kept. Bookings and invite links belong to
/// the original and are not copied.
///
/// A copy is a new event type, so it follows the create rules for SMS: when
/// `user` may not enable SMS, the copy starts with it `off` rather than
/// inheriting a mode an admin set on the original. Resources are kept, since
/// they only restrict availability and a member could not re-attach them.
///
/// The slug is chosen before the write transaction, so two copies of one
/// event type made at the same instant can pick the same slug and the later
/// insert then hits the unique constraint; a locked database fails the same
/// way. Each attempt is all-or-nothing, so the copy is simply retried with
/// a fresh slug lookup.
pub(super) async fn duplicate_event_type_rows(
    pool: &SqlitePool,
    et_id: &str,
    user: &crate::models::User,
    lang: &str,
) -> Option<String> {
    let keep_sms = can_enable_sms(pool, user).await;
    let keep_footer = can_edit_guest_footer(pool, user).await;
    for _ in 0..DUPLICATE_ATTEMPTS {
        if let Some(slug) =
            duplicate_event_type_once(pool, et_id, &user.id, keep_sms, keep_footer, lang).await
        {
            return Some(slug);
        }
    }
    None
}

const DUPLICATE_ATTEMPTS: u32 = 3;

/// `event_types` columns a copy gets of its own rather than from the source.
const COPY_OWN_COLUMNS: [&str; 8] = [
    "id",
    "slug",
    "title",
    "enabled",
    "created_at",
    "created_by_user_id",
    "sms_phone_mode",
    "guest_email_footer",
];

/// A UUID v4 minted by SQLite, one per row, so copied child rows get ids of
/// the same shape as every other primary key.
const SQL_UUID_V4: &str = "lower(hex(randomblob(4))) || '-' || lower(hex(randomblob(2))) || '-4' || substr(lower(hex(randomblob(2))), 2) || '-' || substr('89ab', 1 + (abs(random()) % 4), 1) || substr(lower(hex(randomblob(2))), 2) || '-' || lower(hex(randomblob(6)))";

/// Child tables copied along with an event type: table, the columns after
/// `event_type_id`, and whether rows carry their own `id` (minted fresh).
const COPIED_CHILD_TABLES: [(&str, &str, bool); 9] = [
    (
        "availability_rules",
        "day_of_week, start_time, end_time",
        true,
    ),
    (
        "availability_overrides",
        "date, start_time, end_time, is_blocked",
        true,
    ),
    (
        "booking_frequency_limits",
        "max_bookings, period, per_member",
        true,
    ),
    ("event_type_calendars", "calendar_id", false),
    ("event_type_member_weights", "user_id, weight", false),
    ("event_type_watchers", "team_id", false),
    ("event_type_resources", "resource_id", false),
    ("event_type_write_targets", "user_id, calendar_id", false),
    // The booking questions (#210), with fresh ids; past answers stay with
    // the original's bookings.
    (
        "event_type_questions",
        "position, key, kind, label, help_text, required, options, consent, link_url, in_calendar",
        true,
    ),
];

type Tx<'a> = sqlx::Transaction<'a, sqlx::Sqlite>;

async fn duplicate_event_type_once(
    pool: &SqlitePool,
    et_id: &str,
    user_id: &str,
    keep_sms: bool,
    keep_footer: bool,
    lang: &str,
) -> Option<String> {
    let (account_id, team_id, slug, title): (String, Option<String>, String, String) =
        sqlx::query_as("SELECT account_id, team_id, slug, title FROM event_types WHERE id = ?")
            .bind(et_id)
            .fetch_optional(pool)
            .await
            .ok()??;
    let new_slug = free_copy_slug(pool, &account_id, team_id.as_deref(), &slug).await?;
    let new_title = tr1(lang, "event-types-duplicate-title", "title", &title);
    let new_id = uuid::Uuid::new_v4().to_string();

    let mut tx = pool.begin().await.ok()?;
    let columns = copied_columns(&mut tx).await.ok()?;
    sqlx::query(&format!(
        "INSERT INTO event_types (id, slug, title, enabled, created_by_user_id, sms_phone_mode, guest_email_footer, {columns})
         SELECT ?, ?, ?, 0, ?, CASE WHEN ? THEN sms_phone_mode ELSE 'off' END, CASE WHEN ? THEN guest_email_footer ELSE NULL END, {columns}
         FROM event_types WHERE id = ?"
    ))
    .bind(&new_id)
    .bind(&new_slug)
    .bind(&new_title)
    .bind(user_id)
    .bind(keep_sms)
    .bind(keep_footer)
    .bind(et_id)
    .execute(&mut *tx)
    .await
    .ok()
    // Zero rows means the source vanished since the lookup: no copy to open.
    .filter(|done| done.rows_affected() == 1)?;
    copy_event_type_children(&mut tx, et_id, &new_id)
        .await
        .ok()?;
    tx.commit().await.ok()?;
    Some(new_slug)
}

/// Every `event_types` column outside `COPY_OWN_COLUMNS`, read from the live
/// schema so a column added later is copied too, as a comma-separated list.
async fn copied_columns(tx: &mut Tx<'_>) -> sqlx::Result<String> {
    let names: Vec<(String,)> = sqlx::query_as("SELECT name FROM pragma_table_info('event_types')")
        .fetch_all(&mut **tx)
        .await?;
    Ok(names
        .into_iter()
        .map(|(name,)| name)
        .filter(|name| !COPY_OWN_COLUMNS.contains(&name.as_str()))
        .collect::<Vec<_>>()
        .join(", "))
}

/// Returns `<slug>-copy`, or `<slug>-copy-N` for the smallest N from 2 that
/// no event type of the same account or team already uses. Slugs are unique
/// per account, and team event types are also looked up by (team, slug).
async fn free_copy_slug(
    pool: &SqlitePool,
    account_id: &str,
    team_id: Option<&str>,
    slug: &str,
) -> Option<String> {
    for n in 1..=200u32 {
        let candidate = match n {
            1 => format!("{slug}-copy"),
            _ => format!("{slug}-copy-{n}"),
        };
        let taken: Option<(i64,)> = sqlx::query_as(
            "SELECT 1 FROM event_types WHERE slug = ? AND (account_id = ? OR team_id = ?)",
        )
        .bind(&candidate)
        .bind(account_id)
        .bind(team_id)
        .fetch_optional(pool)
        .await
        .ok()?;
        if taken.is_none() {
            return Some(candidate);
        }
    }
    None
}

/// Copies every row of each `COPIED_CHILD_TABLES` table from event type
/// `from` onto `to` inside `tx`; rows with their own `id` get a fresh UUID v4
/// minted by SQLite (`SQL_UUID_V4`).
async fn copy_event_type_children(tx: &mut Tx<'_>, from: &str, to: &str) -> sqlx::Result<()> {
    for (table, columns, has_id) in COPIED_CHILD_TABLES {
        let (id_column, id_value) = if has_id {
            ("id, ", format!("{SQL_UUID_V4}, "))
        } else {
            ("", String::new())
        };
        sqlx::query(&format!(
            "INSERT INTO {table} ({id_column}event_type_id, {columns})
             SELECT {id_value}?, {columns} FROM {table} WHERE event_type_id = ?"
        ))
        .bind(to)
        .bind(from)
        .execute(&mut **tx)
        .await?;
    }
    Ok(())
}
