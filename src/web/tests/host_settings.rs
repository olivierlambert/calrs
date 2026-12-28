//! Personal preferences and the metered verification flow (#496).

use super::*;

const BASE: &str = "/dashboard/settings/notifications";
const PHONE: &str = "phone=06+12+34+56+78";

async fn submit(app: &Router, session: &str, action: &str, fields: &str) -> String {
    let response = app
        .clone()
        .oneshot(post_form(
            &format!("{BASE}{action}"),
            session,
            "host",
            &format!("_csrf=host&{fields}"),
        ))
        .await
        .unwrap();
    assert_eq!(response.status(), 303);
    response.headers()["location"]
        .to_str()
        .unwrap()
        .strip_prefix("/dashboard/settings?host_notice=")
        .unwrap()
        .strip_suffix("#host-notifications")
        .unwrap()
        .to_string()
}

async fn page(app: &Router, session: &str) -> String {
    let response = app
        .clone()
        .oneshot(get_authed("/dashboard/settings", session))
        .await
        .unwrap();
    let body = body_string(response).await;
    assert!(body.contains("id=\"host-notifications\""));
    body
}

fn input<'a>(page: &'a str, name: &str) -> &'a str {
    page.split_once(&format!("name=\"{name}\""))
        .unwrap()
        .1
        .split_once('>')
        .unwrap()
        .0
}

fn revision(html: &str) -> String {
    let value = input(html, "sms_revision")
        .split_once("value=\"")
        .unwrap()
        .1
        .split_once('"')
        .unwrap()
        .0;
    format!("sms_revision={value}")
}

async fn gateway(pool: &SqlitePool) -> Arc<std::sync::Mutex<Vec<String>>> {
    // Never let an operator's environment override the loopback mock.
    assert!(!crate::sms::sms_env_active());
    let (port, requests) = emails::spawn_sms_webhook().await;
    emails::use_sms_webhook(pool, port).await;
    requests
}

fn latest_code(requests: &std::sync::Mutex<Vec<String>>, phone: &str) -> String {
    let messages = requests.lock().unwrap();
    let body = messages.last().unwrap().split_once("\r\n\r\n").unwrap().1;
    let payload: serde_json::Value = serde_json::from_str(body).unwrap();
    assert_eq!(payload["to"], phone);
    payload["text"]
        .as_str()
        .unwrap()
        .split(|c: char| !c.is_ascii_digit())
        .find(|s| s.len() == 6)
        .unwrap()
        .to_owned()
}

#[tokio::test]
async fn host_preferences_default_to_email_and_are_account_scoped() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, session, _) = setup_test_app().await;
    let initial = page(&app, &session).await;
    for name in [
        "request",
        "confirmed",
        "reminder",
        "cancelled",
        "rescheduled",
    ] {
        assert!(input(&initial, &format!("email_{name}")).contains("checked"));
        let sms = input(&initial, &format!("sms_{name}"));
        assert!(!sms.contains("checked") && sms.contains("disabled"));
    }
    for action in ["", "/send", "/verify", "/remove"] {
        let response = app
            .clone()
            .oneshot(post_form(
                &format!("{BASE}{action}"),
                &session,
                "host",
                "_csrf=wrong&phone=invalid&code=123456",
            ))
            .await
            .unwrap();
        assert_eq!(response.status(), 403);
    }
    let (other, _) =
        insert_test_user_with_session(&pool, "Other", "other@example.com", "other").await;
    let impersonating = format!("{session}; __Host-calrs_impersonate={other}");
    let response = app
        .clone()
        .oneshot(post_form(BASE, &impersonating, "host", "_csrf=host"))
        .await
        .unwrap();
    assert_eq!(response.status(), 403);
    let _gateway = gateway(&pool).await;
    assert_eq!(
        submit(
            &app,
            &session,
            "",
            &format!("user_id={other}&email_request=on&email_rescheduled=on&sms_confirmed=on")
        )
        .await,
        "saved"
    );
    let stored = page(&app, &session).await;
    assert!(input(&stored, "email_request").contains("checked"));
    assert!(input(&stored, "email_rescheduled").contains("checked"));
    assert!(!input(&stored, "email_confirmed").contains("checked"));
    assert!(!input(&stored, "sms_confirmed").contains("checked"));
    let count: i64 =
        sqlx::query_scalar("SELECT COUNT(*) FROM host_notification_preferences WHERE user_id = ?")
            .bind(other)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(count, 0);
}

#[tokio::test]
async fn host_sms_verification_is_private_metered_and_single_use() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, session, _) = setup_test_app().await;
    let requests = gateway(&pool).await;
    let (_, other) =
        insert_test_user_with_session(&pool, "Other", "other@example.com", "other").await;
    assert_eq!(submit(&app, &other, "/send", PHONE).await, "unavailable");
    assert_eq!(
        submit(&app, &session, "/send", "phone=invalid").await,
        "invalid"
    );
    assert!(requests.lock().unwrap().is_empty());
    let (a, b) = tokio::join!(
        submit(&app, &session, "/send", PHONE),
        submit(&app, &session, "/send", PHONE)
    );
    assert!(matches!(
        (a.as_str(), b.as_str()),
        ("sent", "limited") | ("limited", "sent")
    ));
    assert_eq!(requests.lock().unwrap().len(), 1);
    assert_eq!(crate::sms::sent_today(&pool).await, 1);
    let pending = page(&app, &session).await;
    let code = format!(
        "{}&code={}",
        revision(&pending),
        latest_code(&requests, "+33612345678")
    );
    assert!(pending.contains("autocomplete=\"one-time-code\""));
    assert!(!pending.contains("612345678"));
    assert!(input(&pending, "sms_request").contains("disabled"));

    sqlx::query("UPDATE auth_config SET sms_allow_all_users = 1")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(
        submit(&app, &other, "/send", "phone=%2B33612345678").await,
        "limited"
    );
    assert_eq!(submit(&app, &other, "/verify", &code).await, "expired");
    assert_eq!(
        submit(&app, &other, "/remove", &revision(&pending)).await,
        "stale"
    );
    assert_eq!(submit(&app, &session, "/verify", &code).await, "verified");
    assert_eq!(submit(&app, &session, "/verify", &code).await, "expired");
    let encrypted: String = sqlx::query_scalar(
        "SELECT phone_enc FROM host_notification_preferences WHERE verified_at IS NOT NULL",
    )
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(
        crate::crypto::decrypt_password(&[0; 32], &encrypted)
            .unwrap()
            .as_str(),
        "+33612345678"
    );
    let verified = page(&app, &session).await;
    assert!(
        verified.contains("5678")
            && !verified.contains("612345678")
            && !verified.contains(&encrypted)
    );
    assert!(!input(&verified, "sms_request").contains("disabled"));
    assert!(!input(&verified, "sms_request").contains("checked"));
    assert_eq!(
        submit(
            &app,
            &session,
            "",
            &format!(
                "{}&sms_request=on&sms_reminder=on&email_cancelled=on",
                revision(&verified)
            )
        )
        .await,
        "saved"
    );
    let saved = page(&app, &session).await;
    assert!(input(&saved, "sms_request").contains("checked"));
    assert!(input(&saved, "sms_reminder").contains("checked"));
    assert!(!input(&saved, "email_request").contains("checked"));
    assert!(!input(&saved, "sms_cancelled").contains("checked"));
    sqlx::query("UPDATE sms_config SET enabled = 0")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(
        submit(&app, &session, "/remove", &revision(&verified)).await,
        "removed"
    );
    let removed: bool = sqlx::query_scalar(
        "SELECT phone_enc IS NULL AND verified_at IS NULL AND NOT sms_request AND NOT sms_reminder
         AND email_cancelled AND NOT email_request FROM host_notification_preferences",
    )
    .fetch_one(&pool)
    .await
    .unwrap();
    assert!(removed);
}

#[tokio::test]
async fn host_sms_limits_survive_expiry_bad_codes_and_removal() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, session, _) = setup_test_app().await;
    let requests = gateway(&pool).await;
    for i in 0..5 {
        sqlx::query("UPDATE host_sms_requests SET requested_at = datetime('now', '-2 minutes')")
            .execute(&pool)
            .await
            .unwrap();
        assert_eq!(submit(&app, &session, "/send", PHONE).await, "sent");
        let code = latest_code(&requests, "+33612345678");
        let token = revision(&page(&app, &session).await);
        if i == 0 {
            let wrong = if code == "123456" { "654321" } else { "123456" };
            for _ in 0..5 {
                assert_eq!(
                    submit(&app, &session, "/verify", &format!("{token}&code={wrong}")).await,
                    "expired"
                );
            }
        } else if i == 1 {
            sqlx::query("UPDATE host_sms_verifications SET expires_at = datetime('now')")
                .execute(&pool)
                .await
                .unwrap();
        } else {
            assert_eq!(submit(&app, &session, "/remove", &token).await, "removed");
        }
        assert_eq!(
            submit(&app, &session, "/verify", &format!("{token}&code={code}")).await,
            "expired"
        );
    }
    sqlx::query("UPDATE host_sms_requests SET requested_at = datetime('now', '-2 minutes')")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(
        submit(&app, &session, "/send", "phone=0612345679").await,
        "limited"
    );
    assert_eq!(requests.lock().unwrap().len(), 5);
    // With the local throttle reset, the gateway's daily cap still applies.
    sqlx::query("UPDATE host_sms_requests SET requested_at = datetime('now', '-1 hour')")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE sms_config SET daily_cap = 1")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(submit(&app, &session, "/send", PHONE).await, "failed");
    assert_eq!(requests.lock().unwrap().len(), 5);
    let pending: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM host_sms_verifications")
        .fetch_one(&pool)
        .await
        .unwrap();
    assert_eq!(pending, 0);
}

#[tokio::test]
async fn host_sms_replacement_requires_a_fresh_opt_in_and_rejects_stale_forms() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, session, _) = setup_test_app().await;
    let requests = gateway(&pool).await;
    assert_eq!(submit(&app, &session, "/send", PHONE).await, "sent");
    let pending = revision(&page(&app, &session).await);
    let code = latest_code(&requests, "+33612345678");
    assert_eq!(
        submit(&app, &session, "/verify", &format!("{pending}&code={code}")).await,
        "verified"
    );
    let old = revision(&page(&app, &session).await);
    let options = format!("{old}&sms_confirmed=on&email_request=on");
    assert_eq!(submit(&app, &session, "", &options).await, "saved");
    assert_eq!(submit(&app, &session, "/remove", &old).await, "removed");
    sqlx::query("UPDATE host_sms_requests SET requested_at = datetime('now', '-2 minutes')")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(
        submit(&app, &session, "/send", "phone=0612345679").await,
        "sent"
    );
    let code = latest_code(&requests, "+33612345679");
    let current = revision(&page(&app, &session).await);
    assert_eq!(
        submit(&app, &session, "/verify", &format!("{pending}&code={code}")).await,
        "expired"
    );
    assert_eq!(
        submit(
            &app,
            &session,
            "/verify",
            &format!("{current}&code={code}&phone=0612345678")
        )
        .await,
        "verified"
    );
    assert_eq!(submit(&app, &session, "", &options).await, "stale");
    assert_eq!(submit(&app, &session, "/remove", &old).await, "stale");
    let verified = page(&app, &session).await;
    assert!(verified.contains("5679"));
    assert!(input(&verified, "email_request").contains("checked"));
    assert!(!input(&verified, "sms_confirmed").contains("checked"));
}

#[tokio::test]
async fn host_sms_gateway_refusal_discards_the_code_and_releases_the_charge() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    assert!(!crate::sms::sms_env_active());
    let (app, pool, session, _) = setup_test_app().await;
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    emails::use_sms_webhook(&pool, listener.local_addr().unwrap().port()).await;
    let mock = Router::new().route(
        "/sms",
        post(|| async { axum::http::StatusCode::BAD_REQUEST }),
    );
    tokio::spawn(async move { axum::serve(listener, mock).await.unwrap() });
    assert_eq!(submit(&app, &session, "/send", PHONE).await, "failed");
    assert_eq!(crate::sms::sent_today(&pool).await, 0);
    let pending: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM host_sms_verifications")
        .fetch_one(&pool)
        .await
        .unwrap();
    assert_eq!(pending, 0);
    assert_eq!(submit(&app, &session, "/send", PHONE).await, "limited");
}
