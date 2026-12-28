//! Personal host notifications and SMS verification (#496).

use super::*;
use crate::{auth::AuthUser, sms};
use hmac::{Hmac, Mac};
use rand::Rng;
use sha2::Sha256;

#[derive(sqlx::FromRow, serde::Serialize)]
struct Preferences {
    #[serde(skip)]
    phone_enc: Option<String>,
    sms_revision: String,
    email_request: bool,
    email_confirmed: bool,
    email_reminder: bool,
    email_cancelled: bool,
    email_rescheduled: bool,
    sms_request: bool,
    sms_confirmed: bool,
    sms_reminder: bool,
    sms_cancelled: bool,
    sms_rescheduled: bool,
}

pub(super) async fn settings_context(
    pool: &SqlitePool,
    user_id: &str,
    key: &[u8; 32],
) -> minijinja::Value {
    let Ok(preferences) = sqlx::query_as::<_, Preferences>(
        "SELECT * FROM host_notification_preferences WHERE user_id = ?",
    )
    .bind(user_id)
    .fetch_optional(pool)
    .await
    else {
        // Do not present defaults as the user's choices on a failed read.
        return minijinja::Value::UNDEFINED;
    };
    let phone = preferences.as_ref().and_then(|p| p.phone_enc.as_deref());
    let digits = phone
        .and_then(|enc| crate::crypto::decrypt_password(key, enc).ok())
        .filter(|number| sms::phone::is_e164(number))
        .map(|number| number[number.len() - 4..].to_string());
    let pending = sqlx::query_scalar::<_, String>(
        "SELECT sms_revision FROM host_sms_verifications WHERE user_id = ?
         AND delivered = 1 AND expires_at > datetime('now') AND attempts < 5",
    )
    .bind(user_id)
    .fetch_optional(pool)
    .await
    .unwrap_or(None);
    let configured = host_alerts::sms_config(pool, key).await.is_some();
    context! {
        configured => configured,
        pending => pending,
        has_number => phone.is_some(),
        digits => digits,
        flags => preferences,
    }
}

fn notice(status: &'static str) -> Response {
    Redirect::to(&format!(
        "/dashboard/settings?host_notice={status}#host-notifications"
    ))
    .into_response()
}

fn rejected(auth: &AuthUser, headers: &HeaderMap, csrf: &Option<String>) -> Option<Response> {
    if auth.impersonation.is_some() {
        return Some(axum::http::StatusCode::FORBIDDEN.into_response());
    }
    verify_csrf_token(headers, csrf).err()
}

pub(super) async fn save(
    State(state): State<Arc<AppState>>,
    auth: AuthUser,
    headers: HeaderMap,
    Form(mut fields): Form<HashMap<String, String>>,
) -> Response {
    if let Some(response) = rejected(&auth, &headers, &fields.remove("_csrf")) {
        return response;
    }
    let id = &auth.user.id;
    let checked = |name: &str| fields.get(name).is_some_and(|v| v == "on");
    let edit_sms = can_enable_sms(&state.pool, &auth.user).await
        && host_alerts::sms_config(&state.pool, &state.secret_key)
            .await
            .is_some();
    let result: Result<bool, sqlx::Error> = async {
        let mut tx = state.pool.begin().await?;
        sqlx::query(
            "INSERT INTO host_notification_preferences
             (user_id, email_request, email_confirmed, email_reminder, email_cancelled, email_rescheduled)
             VALUES (?, ?, ?, ?, ?, ?)
             ON CONFLICT(user_id) DO UPDATE SET
             email_request = excluded.email_request, email_confirmed = excluded.email_confirmed,
             email_reminder = excluded.email_reminder, email_cancelled = excluded.email_cancelled,
             email_rescheduled = excluded.email_rescheduled",
        )
        .bind(id)
        .bind(checked("email_request"))
        .bind(checked("email_confirmed"))
        .bind(checked("email_reminder"))
        .bind(checked("email_cancelled"))
        .bind(checked("email_rescheduled"))
        .execute(&mut *tx)
        .await?;
        // Never enable texts on an unverified number, including a stale form
        // submitted after removal. Preserve choices while SMS is unavailable.
        if edit_sms {
            let current: Option<String> = sqlx::query_scalar(
                "SELECT sms_revision FROM host_notification_preferences WHERE user_id = ? AND verified_at IS NOT NULL",
            ).bind(id).fetch_optional(&mut *tx).await?;
            if current.as_ref() != fields.get("sms_revision") {
                return Ok(false); // Roll back the stale email edits too.
            }
            sqlx::query(
                "UPDATE host_notification_preferences SET sms_request = ?, sms_confirmed = ?,
                 sms_reminder = ?, sms_cancelled = ?, sms_rescheduled = ?
                 WHERE user_id = ? AND verified_at IS NOT NULL",
            )
            .bind(checked("sms_request"))
            .bind(checked("sms_confirmed"))
            .bind(checked("sms_reminder"))
            .bind(checked("sms_cancelled"))
            .bind(checked("sms_rescheduled"))
            .bind(id)
            .execute(&mut *tx)
            .await?;
        }
        tx.commit().await?;
        Ok(true)
    }.await;
    match result {
        Ok(true) => notice("saved"),
        Ok(false) => notice("stale"),
        Err(e) => internal_error_response("save host notifications", &e),
    }
}

// Separate MAC domains for the short-lived rate-limit identifier and code.
// The latter is bound to the account and randomized ciphertext of this send.
fn mac(key: &[u8; 32], parts: &[&str]) -> Hmac<Sha256> {
    let mut mac = Hmac::<Sha256>::new_from_slice(key).expect("HMAC accepts any key length");
    mac.update(b"calrs/host-sms");
    for part in parts {
        mac.update(&[0]);
        mac.update(part.as_bytes());
    }
    mac
}

async fn reserve(
    pool: &SqlitePool,
    user_id: &str,
    phone_mac: &[u8],
    phone_enc: &str,
    code_mac: &[u8],
) -> Result<bool, sqlx::Error> {
    let mut tx = pool.begin().await?;
    // Take the SQLite write lock before counting. A pair of racing sends
    // must not both see the last available reservation.
    sqlx::query("DELETE FROM host_sms_requests WHERE requested_at <= datetime('now', '-1 hour')")
        .execute(&mut *tx)
        .await?;
    sqlx::query("DELETE FROM host_sms_verifications WHERE expires_at <= datetime('now')")
        .execute(&mut *tx)
        .await?;
    let inserted = sqlx::query(
        "INSERT INTO host_sms_requests (user_id, phone_mac)
         SELECT ?1, ?2 WHERE
         NOT EXISTS (SELECT 1 FROM host_notification_preferences WHERE user_id = ?1 AND verified_at IS NOT NULL)
         AND NOT EXISTS (SELECT 1 FROM host_sms_requests
             WHERE (user_id = ?1 OR phone_mac = ?2) AND requested_at > datetime('now', '-1 minute'))
         AND (SELECT COUNT(*) FROM host_sms_requests WHERE user_id = ?1) < 5
         AND (SELECT COUNT(*) FROM host_sms_requests WHERE phone_mac = ?2) < 5",
    )
    .bind(user_id)
    .bind(phone_mac)
    .execute(&mut *tx)
    .await?
    .rows_affected() == 1;
    if inserted {
        sqlx::query(
            "INSERT OR REPLACE INTO host_sms_verifications (user_id, phone_enc, code_mac, expires_at)
             VALUES (?, ?, ?, datetime('now', '+10 minutes'))",
        )
        .bind(user_id)
        .bind(phone_enc)
        .bind(code_mac)
        .execute(&mut *tx)
        .await?;
    }
    tx.commit().await?;
    Ok(inserted)
}

#[derive(Deserialize)]
pub(super) struct PhoneForm {
    _csrf: Option<String>,
    phone: String,
}

pub(super) async fn send_code(
    State(state): State<Arc<AppState>>,
    auth: AuthUser,
    headers: HeaderMap,
    Form(form): Form<PhoneForm>,
) -> Response {
    if let Some(response) = rejected(&auth, &headers, &form._csrf) {
        return response;
    }
    let pool = &state.pool;
    let key = &state.secret_key;
    if !can_enable_sms(pool, &auth.user).await {
        return notice("unavailable");
    }
    let Some(config) = host_alerts::sms_config(pool, key).await else {
        return notice("unavailable");
    };
    let Some(phone) = sms::phone::normalize(&form.phone, &config.default_country_code) else {
        return notice("invalid");
    };
    let Ok(encrypted) = crate::crypto::encrypt_password(key, &phone) else {
        return notice("failed");
    };
    let id = &auth.user.id;
    let code = format!("{:06}", rand::rngs::OsRng.gen_range(0..1_000_000));
    let code_mac = mac(key, &["code", id, &encrypted, &code])
        .finalize()
        .into_bytes();
    let phone_mac = mac(key, &["destination", &phone]).finalize().into_bytes();
    match reserve(pool, id, &phone_mac, &encrypted, &code_mac).await {
        Ok(true) => {}
        Ok(false) => return notice("limited"),
        Err(e) => return internal_error_response("reserve host verification", &e),
    }

    // Do not log gateway errors: a provider may echo the number or message.
    let body = {
        let mut args = fluent_bundle::FluentArgs::new();
        args.set("code", code.as_str());
        crate::i18n::translate(auth.lang, "host-settings-text", Some(&args))
    };
    let sent = sms::send_metered(pool, &config, "host_verification", &phone, &body)
        .await
        .is_ok();
    // A removal or a later request during the network call wins.
    let sql = if sent {
        "UPDATE host_sms_verifications SET delivered = 1 WHERE user_id = ? AND phone_enc = ?"
    } else {
        "DELETE FROM host_sms_verifications WHERE user_id = ? AND phone_enc = ?"
    };
    match sqlx::query(sql)
        .bind(id)
        .bind(encrypted)
        .execute(pool)
        .await
    {
        Ok(r) if sent && r.rows_affected() == 1 => notice("sent"),
        Ok(_) => notice("failed"),
        Err(e) => internal_error_response("complete host verification send", &e),
    }
}

#[derive(Deserialize)]
pub(super) struct CodeForm {
    _csrf: Option<String>,
    sms_revision: Option<String>,
    code: String,
}

pub(super) async fn verify_code(
    State(state): State<Arc<AppState>>,
    auth: AuthUser,
    headers: HeaderMap,
    Form(form): Form<CodeForm>,
) -> Response {
    if let Some(response) = rejected(&auth, &headers, &form._csrf) {
        return response;
    }
    if !can_enable_sms(&state.pool, &auth.user).await
        || host_alerts::sms_config(&state.pool, &state.secret_key)
            .await
            .is_none()
    {
        return notice("unavailable");
    }
    let id = &auth.user.id;
    let result: Result<bool, sqlx::Error> = async {
        let mut tx = state.pool.begin().await?;
        // Claim the attempt before comparing, including across simultaneous requests.
        let challenge: Option<(String, Vec<u8>, i64)> = sqlx::query_as(
            "UPDATE host_sms_verifications SET attempts = attempts + 1
             WHERE user_id = ? AND sms_revision = ? AND delivered = 1
             AND expires_at > datetime('now') AND attempts < 5
             RETURNING phone_enc, code_mac, attempts",
        )
        .bind(id)
        .bind(&form.sms_revision)
        .fetch_optional(&mut *tx)
        .await?;
        let Some((encrypted, tag, attempts)) = challenge else {
            return Ok(false);
        };
        let valid = mac(&state.secret_key, &["code", id, &encrypted, form.code.trim()])
            .verify_slice(&tag).is_ok();
        if valid {
            sqlx::query(
                "INSERT INTO host_notification_preferences (user_id, phone_enc, verified_at)
                 VALUES (?, ?, datetime('now'))
                 ON CONFLICT(user_id) DO UPDATE SET phone_enc = excluded.phone_enc, verified_at = excluded.verified_at,
                 sms_revision = excluded.sms_revision,
                 sms_request = 0, sms_confirmed = 0, sms_reminder = 0, sms_cancelled = 0, sms_rescheduled = 0
                 WHERE host_notification_preferences.verified_at IS NULL",
            )
            .bind(id)
            .bind(encrypted)
            .execute(&mut *tx)
            .await?;
        }
        if valid || attempts >= 5 {
            sqlx::query("DELETE FROM host_sms_verifications WHERE user_id = ?")
                .bind(id)
                .execute(&mut *tx)
                .await?;
        }
        tx.commit().await?;
        Ok(valid)
    }.await;
    match result {
        Ok(true) => notice("verified"),
        Ok(false) => notice("expired"),
        Err(e) => internal_error_response("verify host number", &e),
    }
}

#[derive(Deserialize)]
pub(super) struct RemoveForm {
    _csrf: Option<String>,
    sms_revision: Option<String>,
}

pub(super) async fn remove_phone(
    State(state): State<Arc<AppState>>,
    auth: AuthUser,
    headers: HeaderMap,
    Form(form): Form<RemoveForm>,
) -> Response {
    if let Some(response) = rejected(&auth, &headers, &form._csrf) {
        return response;
    }
    // Removal remains available after the gateway or policy is switched off.
    let result: Result<bool, sqlx::Error> = async {
        let mut tx = state.pool.begin().await?;
        let cancelled = sqlx::query("DELETE FROM host_sms_verifications WHERE user_id = ? AND sms_revision = ?")
            .bind(&auth.user.id)
            .bind(&form.sms_revision)
            .execute(&mut *tx)
            .await?;
        let removed = sqlx::query(
            "UPDATE host_notification_preferences SET phone_enc = NULL, verified_at = NULL,
             sms_request = 0, sms_confirmed = 0, sms_reminder = 0, sms_cancelled = 0, sms_rescheduled = 0
             WHERE user_id = ? AND sms_revision = ? AND verified_at IS NOT NULL",
        )
        .bind(&auth.user.id)
        .bind(&form.sms_revision)
        .execute(&mut *tx)
        .await?;
        tx.commit().await?;
        Ok(cancelled.rows_affected() + removed.rows_affected() > 0)
    }.await;
    match result {
        Ok(true) => notice("removed"),
        Ok(false) => notice("stale"),
        Err(e) => internal_error_response("remove host number", &e),
    }
}
