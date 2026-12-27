//! Organizer alerts (#496). Guest consent and event type phone fields
//! never enable a host SMS, nor does the absence of SMTP disable one.
use super::*;
use chrono::{DateTime, Timelike};

#[derive(Clone, Copy, PartialEq, Eq)]
pub(crate) enum Event {
    Request,
    Confirmed,
    Reminder,
    Cancelled,
    Rescheduled,
}

impl Event {
    pub(super) fn created(pending: bool) -> Self {
        if pending {
            Self::Request
        } else {
            Self::Confirmed
        }
    }

    fn name(self) -> &'static str {
        match self {
            Self::Request => "request",
            Self::Confirmed => "confirmed",
            Self::Reminder => "reminder",
            Self::Cancelled => "cancelled",
            Self::Rescheduled => "rescheduled",
        }
    }
}

/// Trial templates replace the entire message (including verification codes).
/// Never pass a code to such a provider, even when debug logging is enabled.
pub(super) async fn sms_config(pool: &SqlitePool, key: &[u8; 32]) -> Option<crate::sms::SmsConfig> {
    use crate::sms;
    sms::load_config(pool, key)
        .await
        .ok()
        .flatten()
        .filter(|config| {
            config.provider != sms::kinds::TWILIO || !sms::twilio::trial_mode_enabled()
        })
}

struct Channels {
    email: bool,
    phone_enc: Option<String>,
    language: Option<String>,
}

fn quiet(now: DateTime<Utc>, timezone: &str) -> bool {
    let local = now.with_timezone(&timezone.parse::<Tz>().unwrap_or(Tz::UTC));
    !(8..21).contains(&local.hour())
}

async fn channels(pool: &SqlitePool, user_id: &str, event: Event, now: DateTime<Utc>) -> Channels {
    // Only the enum's fixed names enter the SQL. Enforce the instance policy
    // again when delivering, including after a role or admin setting change.
    type ChannelRow = (bool, Option<String>, String, Option<String>);
    let row = sqlx::query_as::<_, ChannelRow>(&format!(
        "SELECT u.enabled AND COALESCE(p.email_{kind}, 1),
                CASE WHEN u.enabled AND p.sms_{kind} AND p.verified_at IS NOT NULL AND
                  (u.role = 'admin' OR (SELECT sms_allow_all_users FROM auth_config WHERE id='singleton'))
                  THEN p.phone_enc END, COALESCE(u.timezone, 'UTC'), u.language
         FROM users u LEFT JOIN host_notification_preferences p ON p.user_id = u.id WHERE u.id = ?",
        kind = event.name()
    ))
    .bind(user_id)
    .fetch_optional(pool)
    .await;
    match row {
        Ok(Some((email, phone, timezone, language))) => Channels {
            email,
            phone_enc: phone.filter(|_| event != Event::Reminder || !quiet(now, &timezone)),
            language: crate::email::supported_language(language),
        },
        other => {
            if let Err(e) = other {
                tracing::warn!(error = %e, "could not read host notification preferences");
            }
            Channels {
                email: false,
                phone_enc: None,
                language: None,
            }
        }
    }
}

pub(crate) async fn email_enabled(pool: &SqlitePool, user_id: Option<&str>, event: Event) -> bool {
    match user_id {
        Some(id) => channels(pool, id, event, Utc::now()).await.email,
        // A legacy recipient without an account has no user preferences.
        None => true,
    }
}

pub(super) async fn reminder_channels(
    pool: &SqlitePool,
    user_id: &str,
    now: DateTime<Utc>,
) -> (bool, bool) {
    let c = channels(pool, user_id, Event::Reminder, now).await;
    (c.email, c.phone_enc.is_some())
}

fn message(event: Event, lang: &str, base_url: Option<&str>) -> String {
    let mut body = crate::i18n::translate(lang, &format!("sms-host-{}", event.name()), None);
    if let Some(base) = base_url {
        body.push_str(&format!(
            " {}/dashboard/bookings",
            base.trim_end_matches('/')
        ));
    }
    body
}

async fn deliver(
    pool: &SqlitePool,
    key: &[u8; 32],
    config: &crate::sms::SmsConfig,
    recipient: Channels,
    event: Event,
) {
    let Some(phone) = recipient.phone_enc else {
        return;
    };
    let Ok(phone) = crate::crypto::decrypt_password(key, &phone) else {
        tracing::warn!("could not read verified host phone");
        return;
    };
    let body = message(
        event,
        recipient.language.as_deref().unwrap_or("en"),
        crate::settings::base_url().as_deref(),
    );
    let label = format!("host_{}", event.name());
    if let Err(e) = crate::sms::send_metered(pool, config, &label, &phone, &body).await {
        // Provider errors can quote the recipient number.
        use crate::sms::MeteredSendError::*;
        let reason = match e {
            Ledger(_) => "ledger",
            OverCap => "daily cap",
            Gateway(e) => e.kind(),
        };
        tracing::warn!(event = label, reason, "host SMS not delivered");
    }
}

/// The sweep already claimed the reminder. Re-read consent and the decision
/// window after any background work, immediately before sending.
pub(super) async fn send_reminder_sms(
    pool: &SqlitePool,
    key: &[u8; 32],
    user_id: &str,
    booking_id: &str,
    now: DateTime<Utc>,
    sequence: i64,
) {
    let Some(config) = sms_config(pool, key).await else {
        return;
    };
    let recipient = channels(pool, user_id, Event::Reminder, now).await;
    let open = sqlx::query_scalar::<_, bool>(&format!(
        "SELECT EXISTS(SELECT 1 FROM bookings b WHERE id = ? AND ics_sequence = ?
            AND status = 'pending' AND {PENDING_OPEN_SQL})"
    ))
    .bind(booking_id)
    .bind(sequence)
    .fetch_one(pool)
    .await
    .unwrap_or(false);
    if open {
        deliver(pool, key, &config, recipient, Event::Reminder).await;
    }
}

/// An alert must not hold up the booking response or its guest emails.
pub(super) fn queue(state: &AppState, booking_id: &str, event: Event, sequence: Option<i64>) {
    let pool = state.pool.clone();
    let key = state.secret_key.clone();
    let id = booking_id.to_string();
    spawn_emails(async move { send_sms(&pool, &key, &id, event, sequence).await });
}

pub(crate) async fn send_sms(
    pool: &SqlitePool,
    key: &[u8; 32],
    booking_id: &str,
    event: Event,
    sequence: Option<i64>,
) {
    let Some(config) = sms_config(pool, key).await else {
        return;
    };
    let Ok(Some(uid)) = sqlx::query_scalar::<_, String>("SELECT uid FROM bookings WHERE id = ?")
        .bind(booking_id)
        .fetch_optional(pool)
        .await
    else {
        return;
    };
    let Ok(hosts) = reschedule_hosts(pool, &uid, "").await else {
        return;
    };
    let status = match event {
        Event::Request => "b.status = 'pending'",
        Event::Confirmed => "b.status = 'confirmed'",
        Event::Rescheduled => "b.status IN ('pending', 'confirmed')",
        Event::Cancelled => "b.status = 'cancelled'",
        Event::Reminder => return, // the pending sweep owns both claims
    };
    let claim = format!(
        "INSERT INTO host_sms_claims (booking_id, user_id, event, sequence)
         SELECT id, ?, ?, ics_sequence FROM bookings b
          WHERE id = ? AND {status} AND (?4 IS NULL OR ics_sequence = ?4)
            AND (b.status != 'pending' OR {PENDING_OPEN_SQL})
         ON CONFLICT DO NOTHING"
    );
    for id in hosts.user_ids {
        let recipient = channels(pool, &id, event, Utc::now()).await;
        if recipient.phone_enc.is_none() {
            continue;
        }
        match sqlx::query(&claim)
            .bind(&id)
            .bind(event.name())
            .bind(booking_id)
            .bind(sequence)
            .execute(pool)
            .await
        {
            Ok(r) if r.rows_affected() == 1 => deliver(pool, key, &config, recipient, event).await,
            Ok(_) => {}
            Err(error) => tracing::warn!(%error, "could not claim host alert"),
        }
    }
}
