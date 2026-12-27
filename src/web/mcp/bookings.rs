//! Read-only summaries. Select only fields safe to forward to an assistant.
//! Visibility follows REST, while a decision always requires dashboard rights.
use super::*;
use crate::models::User;
use chrono::DateTime;
use sqlx::{FromRow, Row};

const PAGE: usize = 50;
const INVALID_ROW: &str = "Could not read the booking time. Try again later.";

pub(super) async fn whoami(pool: &SqlitePool, user: &User, args: Value) -> Result<Value, String> {
    if args != json!({}) {
        return Err("whoami takes no arguments.".into());
    }
    // Read address and evidence together. A booking address or an admin's
    // Exchange mailbox confirmation is not proof from the identity provider.
    let (email, verified, timezone): (String, bool, String) = sqlx::query_as(
        "SELECT email, email_verified_by_idp, timezone FROM users WHERE id = ? AND enabled = 1",
    )
    .bind(&user.id)
    .fetch_one(pool)
    .await
    .map_err(db_error)?;
    Ok(json!({"id":user.id, "email":email, "email_verified":verified, "timezone":timezone}))
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Filters {
    status: String,
    from: String,
    to: String,
    cursor: Option<String>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Id {
    id: String,
}

fn after(cursor: Option<String>) -> Result<(String, String), String> {
    let Some(cursor) = cursor else {
        return Ok((String::new(), String::new()));
    };
    api::decode_cursor(&cursor)
        .filter(|(start, id)| {
            (crate::booking_time::naive(start).is_some()
                || DateTime::parse_from_rfc3339(start).is_ok())
                && !id.is_empty()
                && id.len() <= 64
                && !id.contains('\n')
        })
        .ok_or_else(|| "Invalid cursor.".into())
}

const COLUMNS: &str = "b.id, b.uid, b.status, substr(b.guest_name,1,255) AS guest_name, b.time_version, b.start_at, b.end_at,
        b.pending_expires_at, b.pending_expired_at, et.id AS event_type_id, substr(et.title,1,255) AS event_title,
        a.user_id AS owner, COALESCE(NULLIF(et.timezone, ''), u.timezone, 'UTC') AS zone,
        strftime('%Y-%m-%dT%H:%M:%SZ', COALESCE(b.pending_received_at,b.pending_since,b.created_at)) AS requested_at,
        strftime('%Y-%m-%dT%H:%M:%SZ','now') AS observed_at";
const JOINS: &str = "JOIN event_types et ON et.id=b.event_type_id
        LEFT JOIN accounts a ON a.id=et.account_id LEFT JOIN users u ON u.id=a.user_id";

#[derive(FromRow)]
struct Summary {
    id: String,
    uid: String,
    status: String,
    guest_name: String,
    time_version: i32,
    start_at: String,
    end_at: String,
    pending_expires_at: Option<String>,
    pending_expired_at: Option<String>,
    event_type_id: String,
    event_title: String,
    owner: Option<String>,
    zone: String,
    requested_at: Option<String>,
    observed_at: DateTime<Utc>,
}

impl Summary {
    fn render(&self, user: &User) -> Result<(DateTime<Utc>, Value), String> {
        let pending = self.status == "pending";
        let timeout = if pending {
            self.pending_expires_at.as_deref()
        } else {
            None
        };
        let (start, deadline) =
            decision_times(self.time_version, &self.start_at, &self.zone, timeout)
                .ok_or(INVALID_ROW)?;
        let end = if self.time_version == 1 {
            self.end_at.parse::<DateTime<Utc>>().ok()
        } else {
            crate::booking_time::naive(&self.end_at).and_then(|end| {
                crate::time_off::to_utc(self.zone.parse().unwrap_or(Tz::UTC), end, true)
            })
        }
        .ok_or(INVALID_ROW)?;
        let expired =
            self.pending_expired_at.is_some() || (pending && deadline <= self.observed_at);
        let status = if expired { "expired" } else { &self.status };
        let can_decide = pending && !expired && self.owner.as_ref() == Some(&user.id);
        Ok((
            start,
            json!({
                "id":self.id, "uid":self.uid, "status":status,
                "guest_name":self.guest_name, "event_type_id":self.event_type_id,
                "event_title":self.event_title, "start":start, "end":end,
                "duration_min":(end-start).num_minutes(), "requested_at":self.requested_at,
                "decision_deadline":pending.then_some(deadline).or_else(||
                    self.pending_expired_at.as_ref().and_then(|at| at.parse().ok())),
                "can_decide":can_decide,
            }),
        ))
    }
}

fn next(rows: &[Summary]) -> Option<String> {
    (rows.len() > PAGE).then(|| api::encode_cursor(&rows[PAGE - 1].start_at, &rows[PAGE - 1].id))
}

pub(super) async fn approvals(
    pool: &SqlitePool,
    user: &User,
    args: Value,
) -> Result<Value, String> {
    let args: ListArgs =
        serde_json::from_value(args).map_err(|_| "Expected an object with an optional cursor.")?;
    let (start, id) = after(args.cursor)?;
    // One SQLite snapshot and one clock for the count and rows, including
    // when the final page disappears between reads. Materialize only keys.
    let rows = sqlx::query(&format!(
        "WITH queue AS (
            SELECT b.id, b.start_at {} AND {PENDING_OPEN_SQL}
         ), page AS (
            SELECT id, start_at FROM queue WHERE (start_at,id) > (?,?)
            ORDER BY start_at,id LIMIT {}
         )
         SELECT totals.total, details.*
         FROM (SELECT COUNT(*) AS total FROM queue) totals
         LEFT JOIN (SELECT {COLUMNS} FROM page JOIN bookings b ON b.id=page.id {JOINS}) details ON TRUE
         ORDER BY details.start_at, details.id",
         dashboard::PENDING_SCOPE, PAGE + 1
    ))
    .bind(&user.id)
    .bind(start)
    .bind(id)
    .fetch_all(pool)
    .await
    .map_err(db_error)?;
    let total: i64 = rows
        .first()
        .ok_or("Could not read the approval count.")?
        .try_get("total")
        .map_err(db_error)?;
    let mut page = Vec::new();
    for row in rows {
        if row
            .try_get::<Option<String>, _>("id")
            .map_err(db_error)?
            .is_some()
        {
            page.push(Summary::from_row(&row).map_err(db_error)?);
        }
    }
    let mut bookings = Vec::new();
    for row in page.iter().take(PAGE) {
        let (_, booking) = row.render(user)?;
        if booking["can_decide"] != true {
            // A malformed legacy deadline must never create a false action.
            return Err(INVALID_ROW.into());
        }
        bookings.push(booking);
    }
    Ok(json!({
        "bookings":bookings, "total":total, "next_cursor":next(&page),
        "timezone":user.timezone,
        "dashboard_url":format!("{}/dashboard/bookings#bk-pending", crate::oauth::issuer())
    }))
}

pub(super) async fn list(pool: &SqlitePool, user: &User, args: Value) -> Result<Value, String> {
    let args: Filters = serde_json::from_value(args)
        .map_err(|_| "Expected status, from, to and an optional cursor.")?;
    if !matches!(
        args.status.as_str(),
        "pending" | "confirmed" | "cancelled" | "declined"
    ) {
        return Err("Expected pending, confirmed, cancelled or declined.".into());
    }
    let instant = |s: &str| {
        DateTime::parse_from_rfc3339(s)
            .ok()
            .map(|t| t.with_timezone(&Utc))
            .filter(|t| (1970..=9998).contains(&t.year()))
            .ok_or("Expected RFC3339 timestamps between 1970 and 9998.")
    };
    let (from, to) = (instant(&args.from)?, instant(&args.to)?);
    if to <= from || to - from > Duration::days(366) {
        return Err("Expected a positive interval of at most 366 days.".into());
    }
    let (start, id) = after(args.cursor)?;
    // Widen for legacy local clocks, then filter UTC instants exactly.
    // Page on the stored pair even when a boundary row is filtered out.
    let rows: Vec<Summary> = sqlx::query_as(&format!(
        "SELECT {COLUMNS} FROM bookings b {JOINS}
          WHERE {NOTE_HOSTS} AND b.status=? AND (b.start_at,b.id) > (?,?)
            AND b.start_at >= ? AND b.start_at < ?
            AND b.pending_expired_at IS NULL
            AND (b.status != 'pending' OR {PENDING_OPEN_SQL})
          ORDER BY b.start_at,b.id LIMIT {}",
        PAGE + 1
    ))
    .bind(&user.id)
    .bind(&user.id)
    .bind(&user.id)
    .bind(&user.id)
    .bind(args.status)
    .bind(start)
    .bind(id)
    .bind((from - Duration::days(1)).format("%Y-%m-%d").to_string())
    .bind((to + Duration::days(2)).format("%Y-%m-%d").to_string())
    .fetch_all(pool)
    .await
    .map_err(db_error)?;
    let mut bookings = Vec::new();
    for row in rows.iter().take(PAGE) {
        let (start, booking) = row.render(user)?;
        if (from..to).contains(&start) && booking["status"] != "expired" {
            bookings.push(booking);
        }
    }
    Ok(
        json!({"bookings":bookings, "next_cursor":next(&rows), "timezone":user.timezone,
        "dashboard_url":format!("{}/dashboard/bookings",crate::oauth::issuer())}),
    )
}

pub(super) async fn get(pool: &SqlitePool, user: &User, args: Value) -> Result<Value, String> {
    let Id { id } = serde_json::from_value(args).map_err(|_| "Expected a booking id.")?;
    if id.trim().is_empty() || id.len() > 64 {
        return Err("Invalid booking id.".into());
    }
    let row: Summary = sqlx::query_as(&format!(
        "SELECT {COLUMNS} FROM bookings b {JOINS} WHERE b.id=? AND {NOTE_HOSTS}"
    ))
    .bind(id)
    .bind(&user.id)
    .bind(&user.id)
    .bind(&user.id)
    .bind(&user.id)
    .fetch_optional(pool)
    .await
    .map_err(db_error)?
    .ok_or("Booking not found or not permitted.")?;
    Ok(json!({"booking":row.render(user)?.1}))
}
