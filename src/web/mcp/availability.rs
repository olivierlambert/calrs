//! Read-only MCP tools for booking pages and cached availability.
use super::*;
use crate::web::api;

// A month of minute-by-minute slots would yield tens of thousands of
// entries, twice over (JSON text and structuredContent). Never truncate
// silently: the client can request smaller windows down to a single day.
const MAX_SLOTS: usize = 2_000;
const NOT_AVAILABLE: &str = "Event type not found, disabled, or not permitted.";

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SlotArgs {
    event_type_id: String,
    from: String,
    to: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct LinkArgs {
    event_type_id: String,
}

fn check_id(id: &str) -> Result<(), String> {
    if id.trim().is_empty() || id.len() > 64 {
        return Err("Invalid event_type_id.".into());
    }
    Ok(())
}

fn date(raw: &str) -> Result<NaiveDate, String> {
    NaiveDate::parse_from_str(raw, "%Y-%m-%d")
        .ok()
        .filter(|day| raw.len() == 10 && day.to_string() == raw)
        .ok_or_else(|| "Use YYYY-MM-DD dates for from and to.".into())
}

pub(super) async fn get_available_slots(
    pool: &SqlitePool,
    user: &crate::models::User,
    arguments: Value,
) -> Result<Value, String> {
    let args: SlotArgs = serde_json::from_value(arguments)
        .map_err(|_| "Expected event_type_id, from and to only.")?;
    let id = args.event_type_id;
    check_id(&id)?;
    let (from, to) = (date(&args.from)?, date(&args.to)?);
    if to < from || (to - from).num_days() >= api::MAX_SLOT_DAYS {
        return Err(format!(
            "to must be on or after from, at most {} days in all.",
            api::MAX_SLOT_DAYS
        ));
    }
    if api::event_type_access(pool, &user.id, &id)
        .await
        .map_err(db_error)?
        != Some(true)
    {
        return Err(NOT_AVAILABLE.into());
    }
    let tz = get_host_tz(pool, &id).await;
    let today = Utc::now().with_timezone(&tz).date_naive();
    if from < today - Duration::days(1) || from > today + Duration::days(MAX_DAYS_AHEAD + 1) {
        return Err("from must be between yesterday and a year ahead.".into());
    }
    let slots = api::slots_for_dates(pool, None, &id, tz, tz, from, to)
        .await
        .map_err(db_error)?;
    if slots.len() > MAX_SLOTS {
        return Err(format!(
            "More than {MAX_SLOTS} slots. Request a shorter date range."
        ));
    }
    Ok(json!({
        "event_type_id": id, "timezone": tz.name(),
        "from": args.from, "to": args.to, "cached": true, "slots": slots,
    }))
}

pub(super) async fn get_booking_link(
    pool: &SqlitePool,
    user: &crate::models::User,
    arguments: Value,
) -> Result<Value, String> {
    let args: LinkArgs =
        serde_json::from_value(arguments).map_err(|_| "Expected event_type_id only.")?;
    check_id(&args.event_type_id)?;
    // Check access and public visibility in the same read. In particular,
    // a public event in a private team needs a token. Never retrieve that
    // token or call the invite creator from this read-only tool.
    let row: Option<(bool, String, String)> = sqlx::query_as(&format!(
        "SELECT et.team_id IS NOT NULL,
                CASE WHEN et.team_id IS NULL THEN u.username ELSE t.slug END, et.slug
         FROM event_types et
         LEFT JOIN accounts a ON a.id = et.account_id
         LEFT JOIN users u ON u.id = a.user_id
         LEFT JOIN teams t ON t.id = et.team_id
         WHERE et.id = ? AND et.enabled = 1 AND et.visibility = 'public'
           AND ((et.team_id IS NULL AND u.enabled AND u.username <> '')
                OR (et.team_id IS NOT NULL AND t.visibility = 'public' AND t.slug <> ''))
           AND {MANAGES_EVENT_TYPE}"
    ))
    .bind(args.event_type_id)
    .bind(&user.id)
    .bind(&user.id)
    .fetch_optional(pool)
    .await
    .map_err(db_error)?;
    let Some((team, owner, slug)) = row else {
        return Err(NOT_AVAILABLE.into());
    };
    let route = if team { "team" } else { "u" };
    let url = format!(
        "{}/{route}/{}/{}",
        crate::oauth::issuer(),
        urlencoding::encode(&owner),
        urlencoding::encode(&slug)
    );
    Ok(json!({"url": url}))
}
