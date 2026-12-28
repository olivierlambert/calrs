//! Host decision reminders (#497). Claims belong to a pending window, so
//! a slow relay, a restart or another worker cannot repeat the same reminder.
use super::*;
use chrono::DateTime;
use sqlx::FromRow;

type Host = (String, String, String, Option<String>);

#[derive(FromRow)]
struct Request {
    id: String,
    uid: String,
    owner: String,
    ics_sequence: i64,
    time_version: i32,
    start_at: String,
    zone: String,
    received: String,
    pending_since: Option<String>,
    pending_expires_at: Option<String>,
    first: Option<String>,
}

/// Keep the halfway nudge for explicit timeouts, except when it would
/// immediately repeat the original request. Otherwise leave two hours
/// between messages, including the original. If there are three useful
/// times, save the second reminder for the last one (usually start - 2h).
/// Give missed ticks up to 12h to catch up, covering an entire quiet night.
fn due(
    now: DateTime<Utc>,
    received: DateTime<Utc>,
    start: DateTime<Utc>,
    deadline: DateTime<Utc>,
    explicit: bool,
    first: Option<DateTime<Utc>>,
) -> bool {
    let gap = Duration::hours(2);
    if now >= deadline || now <= received || first.is_some_and(|sent| now - sent < gap) {
        return false;
    }
    let halfway = received + (deadline - received) / 2;
    let halfway = (explicit && halfway - received >= Duration::minutes(30)).then_some(halfway);
    let times = [
        received + Duration::hours(24),
        start - Duration::hours(24),
        start - gap,
    ];
    let useful = times.into_iter().filter(|&at| {
        at - received >= gap && at < deadline && halfway.is_none_or(|half| (at - half).abs() >= gap)
    });
    let timely = |at| at <= now && now - at < Duration::hours(12);
    if let Some(sent) = first {
        // Reserve a still-upcoming halfway nudge even if an earlier trigger
        // was claimed. A late claim also absorbs intervening triggers.
        let next = halfway
            .filter(|&half| half - sent >= gap && now - half < Duration::hours(12))
            .or_else(|| useful.max());
        return next.is_some_and(|at| at - sent >= gap && timely(at));
    }
    if halfway.is_some_and(|half| half > now && half - now < gap) {
        return false;
    }
    useful.chain(halfway).any(timely)
}

impl Request {
    fn due_deadline(&self, now: DateTime<Utc>) -> Option<DateTime<Utc>> {
        let (start, deadline) = decision_times(
            self.time_version,
            &self.start_at,
            &self.zone,
            self.pending_expires_at.as_deref(),
        )?;
        let received = self.received.parse::<DateTime<Utc>>().ok()?;
        let first = self
            .first
            .as_deref()
            .map(str::parse::<DateTime<Utc>>)
            .transpose()
            .ok()?;
        due(
            now,
            received,
            start,
            deadline,
            self.pending_since.is_some(),
            first,
        )
        .then_some(deadline)
    }

    /// Compare the exact snapshot used for scheduling in the write itself,
    /// including the old claim. A concurrent reschedule or decision wins.
    async fn claim(&self, pool: &SqlitePool, now: DateTime<Utc>, deadline: DateTime<Utc>) -> bool {
        let result = sqlx::query(
            "UPDATE bookings SET
                pending_final_reminder_sent_at = CASE WHEN pending_reminder_sent_at IS NOT NULL THEN ?1 END,
                pending_reminder_sent_at = COALESCE(pending_reminder_sent_at, ?1)
             WHERE id = ?2 AND status = 'pending' AND ics_sequence = ?3 AND start_at = ?4
               AND pending_since IS ?5 AND pending_expires_at IS ?6
               AND strftime('%Y-%m-%dT%H:%M:%SZ', COALESCE(pending_received_at, pending_since, created_at)) = ?7
               AND pending_reminder_sent_at IS ?8 AND pending_final_reminder_sent_at IS NULL
               AND datetime(?9) > datetime('now')",
        )
        .bind(now.format("%Y-%m-%dT%H:%M:%SZ").to_string())
        .bind(&self.id)
        .bind(self.ics_sequence)
        .bind(&self.start_at)
        .bind(&self.pending_since)
        .bind(&self.pending_expires_at)
        .bind(&self.received)
        .bind(&self.first)
        .bind(deadline)
        .execute(pool)
        .await;
        match result {
            Ok(r) => r.rows_affected() == 1,
            Err(error) => {
                tracing::warn!(%error, booking = %self.id, "cannot claim host reminder");
                false
            }
        }
    }

    /// A decision or move can also land between the claim and delivery.
    async fn is_open(&self, pool: &SqlitePool, deadline: DateTime<Utc>) -> bool {
        sqlx::query_scalar(
            "SELECT EXISTS(SELECT 1 FROM bookings WHERE id = ? AND status = 'pending'
                AND ics_sequence = ? AND start_at = ? AND pending_expires_at IS ?
                AND pending_since IS ?
                AND strftime('%Y-%m-%dT%H:%M:%SZ', COALESCE(pending_received_at, pending_since, created_at)) = ?
                AND datetime(?) > datetime('now'))",
        )
        .bind(&self.id)
        .bind(self.ics_sequence)
        .bind(&self.start_at)
        .bind(&self.pending_expires_at)
        .bind(&self.pending_since)
        .bind(&self.received)
        .bind(deadline)
        .fetch_one(pool)
        .await
        .unwrap_or(false)
    }
}

pub(super) async fn sweep(
    pool: &SqlitePool,
    key: &[u8; 32],
    smtp: Option<&crate::email::SmtpConfig>,
    now: DateTime<Utc>,
) -> usize {
    let sms = host_alerts::sms_config(pool, key).await.is_some();
    if smtp.is_none() && !sms {
        return 0;
    }
    let rows = sqlx::query(
        "SELECT b.id, b.uid, COALESCE(a.user_id, '') AS owner, b.ics_sequence, b.time_version, b.start_at,
                COALESCE(NULLIF(et.timezone, ''), u.timezone, 'UTC') AS zone,
                strftime('%Y-%m-%dT%H:%M:%SZ', COALESCE(b.pending_received_at, b.pending_since, b.created_at)) AS received,
                b.pending_since, b.pending_expires_at, b.pending_reminder_sent_at AS first
         FROM bookings b JOIN event_types et ON et.id = b.event_type_id
         JOIN accounts a ON a.id = et.account_id LEFT JOIN users u ON u.id = a.user_id
         WHERE b.status = 'pending' AND b.pending_final_reminder_sent_at IS NULL",
    )
    .fetch_all(pool)
    .await;
    let requests = match rows {
        Ok(rows) => rows,
        Err(error) => {
            tracing::warn!(%error, "cannot load pending requests for host reminders");
            return 0;
        }
    };

    let mut count = 0;
    for row in requests {
        // Decode separately so an unparseable legacy row cannot block
        // delivery for the other hosts.
        let Ok(request) = Request::from_row(&row) else {
            continue;
        };
        let now = now.max(Utc::now());
        let Some(deadline) = request.due_deadline(now) else {
            continue;
        };
        let mut email_hosts = Vec::new();
        let mut sms_ids = Vec::new();
        for host in pending_host_recipients(pool, &request.uid, &request.owner).await {
            let (email_ok, sms_ok) = host_alerts::reminder_channels(pool, &host.0, now).await;
            if sms && sms_ok {
                sms_ids.push(host.0.clone());
            }
            if smtp.is_some() && email_ok {
                email_hosts.push(host);
            }
        }
        // One claim for the whole roster. Defer while nobody can be reached.
        // If anyone can, omit quiet-hour texts instead of queuing a replay.
        if (email_hosts.is_empty() && sms_ids.is_empty())
            || !request.claim(pool, now, deadline).await
        {
            continue;
        }
        count += 1;
        let (pool, key, smtp) = (
            pool.clone(),
            crate::crypto::SecretKey::new(*key),
            smtp.cloned(),
        );
        spawn_emails(async move {
            let email = async {
                if let Some(config) = smtp.as_ref().filter(|_| !email_hosts.is_empty()) {
                    send_email(&pool, config, &request, deadline, email_hosts).await;
                }
            };
            let sms = async {
                for id in sms_ids {
                    if !request.is_open(&pool, deadline).await {
                        break;
                    }
                    host_alerts::send_reminder_sms(
                        &pool,
                        &key,
                        &id,
                        &request.id,
                        now.max(Utc::now()),
                        request.ics_sequence,
                    )
                    .await;
                }
            };
            tokio::join!(email, sms);
        });
    }
    count
}

/// Repeat the approval request, including the actual decision deadline.
async fn send_email(
    pool: &SqlitePool,
    smtp_config: &crate::email::SmtpConfig,
    request: &Request,
    expires: DateTime<Utc>,
    hosts: Vec<Host>,
) {
    let Some((
        uid,
        guest_name,
        guest_email,
        start_at,
        end_at,
        event_title,
        guest_timezone,
        guest_language,
        _guest_phone,
        _sms_phone_mode,
        _et_id,
        _owner_user_id,
        confirm_token,
    )) = load_pending_row(pool, &request.id).await
    else {
        return;
    };
    let stored_tz = request.zone.parse::<Tz>().unwrap_or(Tz::UTC);
    let guest_tz = guest_timezone.parse::<Tz>().unwrap_or(Tz::UTC);
    let (date, start_time, end_time) =
        booking_strings_in_guest_tz(&start_at, &end_at, stored_tz, guest_tz);
    let base_url = crate::settings::base_url();
    // Read like the approval request it repeats, so the two cannot differ.
    let GuestInput {
        notes,
        phone: guest_phone,
        answers,
    } = booking_guest_input(pool, &uid).await;
    let details = crate::email::BookingDetails {
        utc_times: crate::booking_time::ics_times(&start_at, &end_at),
        event_title,
        date,
        start_time,
        end_time,
        guest_name,
        guest_email,
        guest_timezone,
        uid: uid.clone(),
        notes,
        guest_phone,
        answers,
        guest_language,
        resource_name: booking_resource_label(pool, &uid).await,
        // Host-only reminder: the guest footer is for guests.
        guest_footer: None,
        ..Default::default()
    };
    for (host_id, name, email, language) in hosts {
        if !host_alerts::email_enabled(pool, Some(&host_id), host_alerts::Event::Reminder).await {
            continue;
        }
        let host_timezone =
            sqlx::query_scalar::<_, String>("SELECT timezone FROM users WHERE id = ?")
                .bind(&host_id)
                .fetch_optional(pool)
                .await
                .ok()
                .flatten()
                .unwrap_or_else(|| stored_tz.name().to_owned());
        // Per recipient: each must still be allowed to read them (#173).
        let host_notes = host_notes_for_reader(pool, &uid, Some(&host_id)).await;
        let host_details = crate::email::BookingDetails {
            host_name: name,
            host_email: email,
            host_language: language,
            host_timezone,
            ..details.clone()
        };
        if !request.is_open(pool, expires).await {
            return;
        }
        log_email_result(
            crate::email::send_host_approval_reminder(
                smtp_config,
                &host_details,
                confirm_token.as_deref(),
                base_url.as_deref(),
                expires,
                host_notes.as_deref(),
            )
            .await,
            "host_approval_reminder",
            &uid,
        );
    }
}
