//! Decision-window reminders (#497), including mixed storage formats for
//! the original booking date and rescheduled request date.
use super::*;
use chrono::DateTime;

fn january() -> DateTime<Utc> {
    Utc.with_ymd_and_hms(Utc::now().year() + 1, 1, 6, 20, 0, 0)
        .unwrap()
}

async fn waiting(
    pool: &SqlitePool,
    et: &str,
    received: DateTime<Utc>,
    start: DateTime<Utc>,
    timeout: Option<DateTime<Utc>>,
) -> String {
    insert_v1_booking(
        pool,
        et,
        "guest@example.com",
        start,
        30,
        "pending",
        &[
            (
                "created_at",
                Some(received.format("%Y-%m-%d %H:%M:%S").to_string()),
            ),
            ("pending_since", timeout.map(|_| utc_stamp(received))),
            (
                "pending_expires_at",
                Some(utc_stamp(timeout.unwrap_or(start))),
            ),
        ],
    )
    .await
}

async fn nudges(pool: &SqlitePool, at: DateTime<Utc>) -> usize {
    sweep_pending_requests(pool, &[0; 32], at).await.nudged
}

#[tokio::test]
async fn sms_only_waits_out_quiet_hours_and_claims_twice_across_restarts() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (host, _, et) = seed_test_data(&pool).await;
    let (port, messages) = emails::spawn_sms_webhook().await;
    emails::use_sms_webhook(&pool, port).await;
    sqlx::query("UPDATE users SET timezone = 'Europe/Paris' WHERE id = ?")
        .bind(&host)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO host_notification_preferences
            (user_id, phone_enc, verified_at, email_reminder, sms_reminder)
         VALUES (?, ?, datetime('now'), 0, 1)",
    )
    .bind(host)
    .bind(crate::crypto::encrypt_password(&[0; 32], "+33612345678").unwrap())
    .execute(&pool)
    .await
    .unwrap();

    // +24h is 21:00 in Paris in January, still 20:00 in UTC.
    let at = |hours| january() + Duration::hours(hours);
    let id = waiting(&pool, &et, at(0), at(62), None).await;
    assert_eq!(nudges(&pool, at(24)).await, 0);
    assert_eq!(nudges(&pool, at(35) - Duration::seconds(1)).await, 0);
    let (a, b) = tokio::join!(nudges(&pool, at(35)), nudges(&pool, at(35)));
    assert_eq!(a + b, 1, "08:00 in the host's time zone");
    drain_emails(std::time::Duration::from_secs(5)).await;
    assert_eq!(messages.lock().unwrap().len(), 1);
    crate::db::migrate(&pool).await.unwrap();
    assert_eq!(nudges(&pool, at(35)).await, 0);
    assert_eq!(nudges(&pool, at(38)).await, 0, "save the final reminder");
    let (a, b) = tokio::join!(nudges(&pool, at(60)), nudges(&pool, at(60)));
    assert_eq!(a + b, 1);
    assert_eq!(nudges(&pool, at(61)).await, 0);
    drain_emails(std::time::Duration::from_secs(5)).await;
    let claims: (String, String) = sqlx::query_as(
        "SELECT pending_reminder_sent_at, pending_final_reminder_sent_at FROM bookings WHERE id = ?",
    )
    .bind(&id)
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(claims, (utc_stamp(at(35)), utc_stamp(at(60))));
    let messages = messages.lock().unwrap();
    assert_eq!(messages.len(), 2);
    assert!(messages.iter().all(|body| body.contains("33612345678")));
}

#[tokio::test]
async fn halfway_merges_with_nearby_times_and_uses_the_hosts_local_deadline() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (host, _, et) = seed_test_data(&pool).await;
    sqlx::query("UPDATE users SET timezone = 'Asia/Kolkata'")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE event_types SET timezone = 'Europe/Paris'")
        .execute(&pool)
        .await
        .unwrap();

    // Halfway at +23h, then the +24h and start -24h triggers collide.
    // The final start -2h falls exactly at the earlier expiry.
    let at = |hours| january() + Duration::hours(hours);
    waiting(&pool, &et, at(0), at(48), Some(at(46))).await;
    assert_eq!(nudges(&pool, at(23)).await, 0, "no provider");
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    sqlx::query(
        "INSERT INTO host_notification_preferences (user_id, email_reminder) VALUES (?, 0)",
    )
    .bind(host)
    .execute(&pool)
    .await
    .unwrap();
    assert_eq!(nudges(&pool, at(23)).await, 0, "email disabled");
    sqlx::query("UPDATE host_notification_preferences SET email_reminder = 1")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(nudges(&pool, at(23)).await, 1);
    let mail = mail_to(&mails, "test@example.com").await;
    assert!(mail.contains("23:30 (Asia/Kolkata)"), "{mail}");
    for hour in [24, 25, 45, 46] {
        assert_eq!(nudges(&pool, at(hour)).await, 0);
    }
}

#[tokio::test]
async fn obsolete_and_short_notice_triggers_are_skipped() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (_, _, et) = seed_test_data(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    let at = |minutes| january() + Duration::minutes(minutes);
    // Already beyond +24h by a day, start -24h passed twelve hours ago.
    waiting(&pool, &et, at(-48 * 60), at(12 * 60), None).await;
    // The -2h reminder would repeat the initial notification immediately.
    waiting(&pool, &et, at(-1), at(119), None).await;
    // A configured but very short decision window.
    waiting(&pool, &et, at(-15), at(300), Some(at(15))).await;
    assert_eq!(nudges(&pool, at(0)).await, 0);
    assert_eq!(nudges(&pool, at(10)).await, 0);
    assert!(mails.lock().unwrap().is_empty());
}

#[tokio::test]
async fn missed_follow_up_falls_back_to_day_before_and_resets_on_move() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (_, _, et) = seed_test_data(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    let at = |hours| january() + Duration::hours(hours);
    let id = waiting(&pool, &et, at(0), at(96), None).await;
    assert_eq!(nudges(&pool, at(71)).await, 0);
    assert_eq!(nudges(&pool, at(72)).await, 1);
    assert_eq!(nudges(&pool, at(94)).await, 1);
    assert_eq!(settled_mails_to(&mails, "test@example.com").await.len(), 2);
    // The guest picks a new time without a configured timeout. The
    // pending_received_at column is a SQLite UTC datetime for this case.
    sqlx::query(
        "UPDATE bookings SET start_at = ?1, pending_expires_at = ?1,
         pending_received_at = datetime(?2), ics_sequence = ics_sequence + 1 WHERE id = ?3",
    )
    .bind(utc_stamp(at(200)))
    .bind(utc_stamp(at(95)))
    .bind(id)
    .execute(&pool)
    .await
    .unwrap();
    assert_eq!(nudges(&pool, at(118)).await, 0);
    assert_eq!(nudges(&pool, at(119)).await, 1);
    assert_eq!(settled_mails_to(&mails, "test@example.com").await.len(), 3);
}

#[tokio::test]
async fn decision_or_move_after_claim_stops_delivery() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (_, _, et) = seed_test_data(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    let at = |hours| january() + Duration::hours(hours);
    // Force the transition precisely between the guarded claim and its
    // background delivery, without relying on task scheduling.
    for (offset, change) in [
        "status = 'confirmed'",
        "status = 'declined'",
        "status = 'cancelled'",
        "ics_sequence = ics_sequence + 1, pending_received_at = start_at",
    ]
    .into_iter()
    .enumerate()
    {
        let id = waiting(&pool, &et, at(0), at(72 + offset as i64), None).await;
        sqlx::raw_sql(&format!(
            "CREATE TRIGGER just_after_claim AFTER UPDATE OF pending_reminder_sent_at ON bookings
             WHEN NEW.pending_reminder_sent_at IS NOT NULL
             BEGIN UPDATE bookings SET {change} WHERE id = NEW.id; END;"
        ))
        .execute(&pool)
        .await
        .unwrap();
        assert_eq!(nudges(&pool, at(24)).await, 1, "{change}");
        sqlx::query("DROP TRIGGER just_after_claim")
            .execute(&pool)
            .await
            .unwrap();
        assert!(
            settled_mails_to(&mails, "test@example.com")
                .await
                .is_empty(),
            "{id} {change}"
        );
    }
}

#[tokio::test]
async fn malformed_date_does_not_block_a_collective_without_an_account_owner() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (_, _, personal) = seed_test_data(&pool).await;
    let (_, team) = seed_team_event_type(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    sqlx::query("UPDATE event_types SET scheduling_mode = 'collective' WHERE id = ?")
        .bind(&team)
        .execute(&pool)
        .await
        .unwrap();
    let at = |hours| january() + Duration::hours(hours);
    let broken = waiting(&pool, &personal, at(0), at(72), None).await;
    sqlx::query("UPDATE bookings SET created_at = 'unknown' WHERE id = ?")
        .bind(broken)
        .execute(&pool)
        .await
        .unwrap();
    waiting(&pool, &team, at(0), at(72), None).await;
    sqlx::query("UPDATE accounts SET user_id = NULL")
        .execute(&pool)
        .await
        .unwrap();
    assert_eq!(nudges(&pool, at(24)).await, 1);
    let mail = mail_to(&mails, "test@example.com").await;
    assert!(mail.contains("Team Sync"), "{mail}");
}

#[tokio::test]
async fn missed_halfway_after_a_first_claim_still_allows_the_final_reminder() {
    let _env = crate::test_support::ENV_LOCK.lock().await;
    let pool = setup_test_db().await;
    let (_, _, et) = seed_test_data(&pool).await;
    let (port, mails) = spawn_capturing_mta().await;
    use_capturing_mta(&pool, port).await;
    let at = |hours| january() + Duration::hours(hours);
    let id = waiting(&pool, &et, at(0), at(72), Some(at(72))).await;
    sqlx::query("UPDATE bookings SET pending_reminder_sent_at = ? WHERE id = ?")
        .bind(utc_stamp(at(24)))
        .bind(id)
        .execute(&pool)
        .await
        .unwrap();
    // A restart missed halfway at +36h. Do not replay that reminder or
    // use the only remaining claim for the day-before reminder at +48h.
    assert_eq!(nudges(&pool, at(49)).await, 0);
    assert_eq!(nudges(&pool, at(70)).await, 1);
    assert_eq!(nudges(&pool, at(71)).await, 0);
    assert_eq!(settled_mails_to(&mails, "test@example.com").await.len(), 1);
}
