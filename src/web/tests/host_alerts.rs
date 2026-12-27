//! Organizer channels are independent of guest phone collection and SMTP.
use super::*;
use crate::web::host_alerts::{send_sms, Event};

const PHONE: &str = "+33612345678";
const OTHER: &str = "+33622345678";

async fn opt_in(pool: &SqlitePool, email: &str, phone: &str) {
    let n = sqlx::query(
        "INSERT INTO host_notification_preferences
        (user_id, phone_enc, verified_at, email_request, sms_request, sms_confirmed, sms_cancelled, sms_rescheduled)
        SELECT id, ?, datetime('now'), 0, 1, 1, 1, 1 FROM users WHERE email = ?",
    )
    .bind(crate::crypto::encrypt_password(&[0; 32], phone).unwrap())
    .bind(email)
    .execute(pool)
    .await
    .unwrap();
    assert_eq!(n.rows_affected(), 1);
}

async fn gateway(pool: &SqlitePool) -> Arc<std::sync::Mutex<Vec<String>>> {
    assert!(!crate::sms::sms_env_active());
    let (port, messages) = emails::spawn_sms_webhook().await;
    emails::use_sms_webhook(pool, port).await;
    messages
}

fn texts(messages: &std::sync::Mutex<Vec<String>>) -> Vec<(String, String)> {
    messages
        .lock()
        .unwrap()
        .iter()
        .map(|message| {
            let payload: serde_json::Value =
                serde_json::from_str(message.split_once("\r\n\r\n").unwrap().1).unwrap();
            (
                payload["to"].as_str().unwrap().to_string(),
                payload["text"].as_str().unwrap().to_string(),
            )
        })
        .collect()
}

#[tokio::test]
async fn request_without_smtp_texts_only_the_verified_host_in_their_language() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, _, _) = setup_test_app().await;
    let messages = gateway(&pool).await;
    sqlx::query("UPDATE event_types SET requires_confirmation=1, sms_phone_mode='off'")
        .execute(&pool)
        .await
        .unwrap();
    set_user_language(&pool, "test@example.com", "fr").await;
    opt_in(&pool, "test@example.com", PHONE).await;
    let csrf = "request-sms";
    let response = app
        .oneshot(post_form_unauthed(
            "/test-meeting/book",
            csrf,
            &book_body(csrf),
        ))
        .await
        .unwrap();
    assert!(response.status().is_success() || response.status().is_redirection());
    drain_emails(std::time::Duration::from_secs(5)).await;
    let sent = texts(&messages);
    assert_eq!(sent.len(), 1);
    assert_eq!(sent[0].0, PHONE);
    assert!(sent[0]
        .1
        .starts_with(&crate::i18n::translate("fr", "sms-host-request", None)));
    assert!(!sent[0].1.to_lowercase().contains("guest"));
    let (id, phone): (String, Option<String>) =
        sqlx::query_as("SELECT id,guest_phone FROM bookings WHERE status='pending'")
            .fetch_one(&pool)
            .await
            .unwrap();
    assert!(phone.is_none());
    send_sms(&pool, &[0; 32], &id, Event::Request, Some(0)).await;
    assert_eq!(texts(&messages).len(), 1);
    assert_eq!(crate::sms::sent_today(&pool).await, 1);
}

#[tokio::test]
async fn an_email_opt_out_never_suppresses_the_guest_receipt_or_reenables_sms() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, _, _) = setup_test_app().await;
    let messages = gateway(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    sqlx::query("UPDATE event_types SET requires_confirmation=1")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO host_notification_preferences (user_id,email_request) SELECT id,0 FROM users",
    )
    .execute(&pool)
    .await
    .unwrap();
    let csrf = "mail-opt-out";
    let response = app
        .oneshot(post_form_unauthed(
            "/test-meeting/book",
            csrf,
            &book_body(csrf),
        ))
        .await
        .unwrap();
    assert!(response.status().is_success() || response.status().is_redirection());
    drain_emails(std::time::Duration::from_secs(5)).await;
    let received = mails.lock().unwrap();
    assert!(received.iter().any(|m| m.is_to("guest@test.com")));
    assert!(!received.iter().any(|m| m.is_to("test@example.com")));
    assert!(texts(&messages).is_empty());
}

#[tokio::test]
async fn team_sms_follows_assignment_and_active_members_and_claims_each_revision_once() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (_, pool, _, _) = setup_test_app_with(5).await;
    let messages = gateway(&pool).await;
    let (team, et) = seed_team_event_type(&pool).await;
    let bob = insert_role_user(&pool, "bob@test.com", "admin").await;
    sqlx::query(
        "INSERT INTO team_members(team_id,user_id,role,source) VALUES(?,?,'member','direct')",
    )
    .bind(&team)
    .bind(&bob)
    .execute(&pool)
    .await
    .unwrap();
    opt_in(&pool, "bob@test.com", OTHER).await;
    opt_in(&pool, "test@example.com", PHONE).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.test",
        Utc::now() + Duration::days(5),
        30,
        "confirmed",
        &[("assigned_user_id", Some(bob.clone()))],
    )
    .await;
    let send = || send_sms(&pool, &[0; 32], &id, Event::Confirmed, Some(0));
    tokio::join!(send(), send());
    assert_eq!(
        texts(&messages).iter().map(|m| &m.0).collect::<Vec<_>>(),
        [OTHER]
    );
    sqlx::query("UPDATE event_types SET scheduling_mode='collective' WHERE id=?")
        .bind(&et)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE bookings SET assigned_user_id=NULL,ics_sequence=1 WHERE id=?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    send_sms(&pool, &[0; 32], &id, Event::Rescheduled, Some(0)).await;
    assert_eq!(texts(&messages).len(), 1, "a superseded move must not send");
    send_sms(&pool, &[0; 32], &id, Event::Rescheduled, Some(1)).await;
    let mut recipients: Vec<_> = texts(&messages).into_iter().skip(1).map(|m| m.0).collect();
    recipients.sort();
    assert_eq!(recipients, [PHONE, OTHER]);
    sqlx::query("UPDATE users SET role='user' WHERE id=?")
        .bind(&bob)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE bookings SET status='cancelled' WHERE id=?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    send_sms(&pool, &[0; 32], &id, Event::Cancelled, None).await;
    assert_eq!(texts(&messages).len(), 4);
    assert_eq!(texts(&messages)[3].0, PHONE);
}

#[tokio::test]
async fn a_full_budget_or_an_expired_request_never_contacts_the_gateway() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, _, et) = setup_test_app().await;
    let messages = gateway(&pool).await;
    opt_in(&pool, "test@example.com", PHONE).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.test",
        Utc::now() + Duration::days(5),
        30,
        "pending",
        &[("pending_expires_at", Some("2020-01-01T10:00:00Z".into()))],
    )
    .await;
    send_sms(&pool, &[0; 32], &id, Event::Request, Some(0)).await;
    assert_eq!(crate::sms::sent_today(&pool).await, 0);
    sqlx::query("UPDATE sms_config SET daily_cap=1")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO sms_usage(id,event,provider,segments) VALUES ('spent','test','webhook',1)",
    )
    .execute(&pool)
    .await
    .unwrap();
    let csrf = "over-cap";
    let response = app
        .oneshot(post_form_unauthed(
            "/test-meeting/book",
            csrf,
            &book_body(csrf),
        ))
        .await
        .unwrap();
    assert!(response.status().is_success() || response.status().is_redirection());
    drain_emails(std::time::Duration::from_secs(5)).await;
    assert_eq!(crate::sms::sent_today(&pool).await, 1);
    assert!(texts(&messages).is_empty());
    assert_eq!(
        sqlx::query_scalar::<_, i64>("SELECT count(*) FROM bookings WHERE status='confirmed'")
            .fetch_one(&pool)
            .await
            .unwrap(),
        1
    );
}

#[tokio::test]
async fn gateway_disconnect_keeps_one_charge_and_never_replays_an_alert() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    assert!(!crate::sms::sms_env_active());
    let (app, pool, _, _) = setup_test_app().await;
    let (url, received) = sms_spend::spawn_gateway(0, std::time::Duration::ZERO).await;
    sqlx::query(
        "INSERT INTO sms_config (id, provider, sender, base_url, default_country_code)
                 VALUES ('cfg', 'webhook', 'calrs', ?, '+33')",
    )
    .bind(url)
    .execute(&pool)
    .await
    .unwrap();
    opt_in(&pool, "test@example.com", PHONE).await;
    let csrf = "no-receipt";
    let response = app
        .oneshot(post_form_unauthed(
            "/test-meeting/book",
            csrf,
            &book_body(csrf),
        ))
        .await
        .unwrap();
    assert!(response.status().is_success() || response.status().is_redirection());
    drain_emails(std::time::Duration::from_secs(5)).await;
    let id: String = sqlx::query_scalar("SELECT id FROM bookings WHERE status='confirmed'")
        .fetch_one(&pool)
        .await
        .unwrap();
    send_sms(&pool, &[0; 32], &id, Event::Confirmed, Some(0)).await;
    assert_eq!(received.load(std::sync::atomic::Ordering::SeqCst), 1);
    assert_eq!(crate::sms::sent_today(&pool).await, 1);
}

#[tokio::test]
async fn orphan_cancellation_honors_assigned_hosts_channels_without_account_owner() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (member, _, _) = seed_test_data(&pool).await;
    let (_, et) = insert_team_with_et(&pool, "team", "meeting", &[(&member, "member")]).await;
    let (base, _dav) = writeback_failures::spawn_mock_dav(writeback_failures::DavMode::Ok).await;
    let source = seed_write_source(&pool, &member, &base).await;
    let messages = gateway(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    opt_in(&pool, "test@example.com", PHONE).await;
    sqlx::query("UPDATE host_notification_preferences SET email_cancelled = 0 WHERE user_id = ?")
        .bind(&member)
        .execute(&pool)
        .await
        .unwrap();
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.test",
        Utc::now() + Duration::days(5),
        30,
        "confirmed",
        &[
            ("assigned_user_id", Some(member)),
            ("caldav_source_id", Some(source.clone())),
            ("caldav_calendar_href", Some("/dav/cal/".into())),
        ],
    )
    .await;
    let uid = format!("uid-{id}");
    assert!(crate::commands::sync::cancel_orphan_unverified(&pool, &[0; 32], &source, &uid).await);
    assert!(!crate::commands::sync::cancel_orphan_unverified(&pool, &[0; 32], &source, &uid).await);
    assert_eq!(
        settled_mails_to(&mails, "guest@example.test").await.len(),
        1
    );
    assert!(settled_mails_to(&mails, "test@example.com")
        .await
        .is_empty());
    let sent = texts(&messages);
    assert_eq!(sent.len(), 1);
    assert_eq!(sent[0].0, PHONE);
    assert!(sent[0]
        .1
        .starts_with(&crate::i18n::translate("en", "sms-host-cancelled", None)));
}

#[tokio::test]
async fn guest_cancellation_honors_assigned_hosts_opt_out_without_account_owner() {
    check_guest_cancellation_recipient(false).await;
}

#[tokio::test]
async fn guest_cancellation_skips_a_host_removed_before_notification() {
    check_guest_cancellation_recipient(true).await;
}

async fn check_guest_cancellation_recipient(remove_host: bool) {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let (app, pool, _, _) = setup_test_app().await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    let (_, et) = seed_team_event_type(&pool).await;
    let member = insert_role_user(&pool, "assigned@example.test", "user").await;
    sqlx::query(
        "INSERT INTO host_notification_preferences (user_id, email_cancelled) VALUES (?, 0)",
    )
    .bind(&member)
    .execute(&pool)
    .await
    .unwrap();
    insert_v1_booking(
        &pool,
        &et,
        "guest@example.test",
        Utc::now() + Duration::days(5),
        30,
        "confirmed",
        &[("assigned_user_id", Some(member))],
    )
    .await;
    sqlx::query("UPDATE accounts SET user_id = NULL")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE bookings SET cancel_token = 'cancel-assigned'")
        .execute(&pool)
        .await
        .unwrap();
    if remove_host {
        // Force the host lookup to fail after the booking changes state.
        sqlx::query(
            "CREATE TRIGGER remove_host AFTER UPDATE OF status ON bookings
             WHEN NEW.status = 'cancelled' BEGIN
               DELETE FROM users WHERE id = OLD.assigned_user_id;
             END",
        )
        .execute(&pool)
        .await
        .unwrap();
    }
    let response = app
        .oneshot(post_form_unauthed(
            "/booking/cancel/cancel-assigned",
            "cancel",
            "_csrf=cancel",
        ))
        .await
        .unwrap();
    assert!(response.status().is_success() || response.status().is_redirection());
    mail_to(&mails, "guest@example.test").await;
    let remaining: i64 =
        sqlx::query_scalar("SELECT COUNT(*) FROM users WHERE email = 'assigned@example.test'")
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(remaining, i64::from(!remove_host));
    assert!(settled_mails_to(&mails, "assigned@example.test")
        .await
        .is_empty());
}
