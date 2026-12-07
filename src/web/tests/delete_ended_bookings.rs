use super::*;

async fn exists(pool: &SqlitePool, id: &str) -> bool {
    sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM bookings WHERE id = ?")
        .bind(id)
        .fetch_one(pool)
        .await
        .unwrap()
        == 1
}

#[tokio::test]
async fn delete_ended_rows_cascades_and_rejects_active_or_foreign_rows_atomically() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let other = insert_role_user(&pool, "other@example.com", "user").await;
    let other_et = insert_personal_et(&pool, &other, "other-meeting").await;
    let now = Utc::now() + Duration::days(1);
    let cancelled = insert_v1_booking(&pool, &et, "a@example.com", now, 30, "cancelled", &[]).await;
    let declined = insert_v1_booking(&pool, &et, "b@example.com", now, 30, "declined", &[]).await;
    let active = insert_v1_booking(&pool, &et, "c@example.com", now, 30, "confirmed", &[]).await;
    let foreign =
        insert_v1_booking(&pool, &other_et, "d@example.com", now, 30, "cancelled", &[]).await;
    sqlx::query("INSERT INTO booking_attendees (id, booking_id, email) VALUES (?, ?, 'attendee@example.com')")
        .bind(uuid::Uuid::new_v4().to_string()).bind(&cancelled).execute(&pool).await.unwrap();

    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, &[cancelled.clone(), active.clone()]).await,
        Err(DeleteEndedError::NotAllowed)
    ));
    assert!(exists(&pool, &cancelled).await);
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, &[cancelled.clone(), foreign.clone()]).await,
        Err(DeleteEndedError::NotAllowed)
    ));
    assert!(exists(&pool, &cancelled).await);
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, &[cancelled.clone(), cancelled.clone()]).await,
        Err(DeleteEndedError::InvalidSelection)
    ));

    delete_ended_booking_rows(&pool, &owner, &[cancelled.clone(), declined.clone()])
        .await
        .unwrap();
    assert!(!exists(&pool, &cancelled).await);
    assert!(!exists(&pool, &declined).await);
    assert!(exists(&pool, &active).await);
    assert!(exists(&pool, &foreign).await);
    let children: i64 =
        sqlx::query_scalar("SELECT COUNT(*) FROM booking_attendees WHERE booking_id = ?")
            .bind(&cancelled)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(children, 0);
}

#[tokio::test]
async fn delete_route_requires_csrf_and_only_shows_owner_action() {
    let (app, pool, session, et) = setup_test_app().await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "a@example.com",
        Utc::now() + Duration::days(1),
        30,
        "declined",
        &[],
    )
    .await;
    let page = body_string(
        app.clone()
            .oneshot(get_authed("/dashboard/bookings", &session))
            .await
            .unwrap(),
    )
    .await;
    assert!(page.contains(&format!("/dashboard/bookings/{id}/delete")));
    assert!(page.contains("class=\"bk-delete-select\" type=\"checkbox\""));
    // Bulk deletion must only submit visible, selected bookings.
    assert!(page.contains("function selectedBookings()"));
    assert!(page.contains("box.closest('[hidden]')"));
    assert!(page.contains("box.checked = false"));
    assert!(page.contains("calrs:list-filtered"));
    assert!(page.contains("button.disabled = selected.length === 0"));
    assert!(page.contains("window.confirm"));
    assert!(page.contains("__COUNT__"));
    assert!(!page.contains("return !!this.elements.booking_ids.value"));
    assert!(page.contains("Permanently delete this booking?"));
    let uri = format!("/dashboard/bookings/{id}/delete");
    let response = app
        .clone()
        .oneshot(post_form(&uri, &session, "good", "_csrf=bad"))
        .await
        .unwrap();
    assert_eq!(response.status(), axum::http::StatusCode::FORBIDDEN);
    assert!(exists(&pool, &id).await);
    let response = app
        .oneshot(post_form(&uri, &session, "good", "_csrf=good"))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn delete_waits_for_resource_calendar_cleanup() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "a@example.com",
        Utc::now() + Duration::days(1),
        30,
        "cancelled",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();
    sqlx::query("INSERT INTO resources (id, name, feed_url) VALUES ('resource', 'Room', 'https://example.com/feed.ics')")
        .execute(&pool).await.unwrap();
    sqlx::query("INSERT INTO resource_events (id, resource_id, uid, start_at, end_at) VALUES ('event', 'resource', ?, '2026-12-01', '2026-12-01')")
        .bind(&uid).execute(&pool).await.unwrap();
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    assert!(exists(&pool, &id).await);
    sqlx::query("UPDATE resource_events SET status = 'CANCELLED' WHERE id = 'event'")
        .execute(&pool)
        .await
        .unwrap();
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn delete_requires_successful_remote_resource_release_even_without_cached_event() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "a@example.com",
        Utc::now() + Duration::days(1),
        30,
        "cancelled",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();
    sqlx::query("INSERT INTO resources (id, name, feed_url, caldav_url) VALUES ('room', 'Room', 'https://example.com/feed.ics', 'https://example.com/caldav')")
        .execute(&pool).await.unwrap();
    sqlx::query("INSERT INTO event_type_resources (event_type_id, resource_id) VALUES (?, 'room')")
        .bind(&et)
        .execute(&pool)
        .await
        .unwrap();
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    sqlx::query(
        "INSERT INTO booking_resource_releases (booking_uid, resource_id) VALUES (?, 'room')",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    sqlx::query(
        "UPDATE booking_resource_releases SET released_at = datetime('now') WHERE booking_uid = ?",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn failed_webhook_delivery_does_not_block_deletion() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "a@example.com",
        Utc::now() + Duration::days(1),
        30,
        "declined",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();
    sqlx::query("INSERT INTO webhooks (id, user_id, event_type_id, url, secret_enc) VALUES ('hook', ?, ?, 'https://example.com/hook', 'secret')")
        .bind(&owner).bind(&et).execute(&pool).await.unwrap();
    sqlx::query("INSERT INTO webhook_deliveries (id, webhook_id, booking_uid, event, payload, state, next_attempt_at) VALUES ('delivery', 'hook', ?, 'booking.cancelled', '{}', 'failed', datetime('now'))")
        .bind(&uid).execute(&pool).await.unwrap();
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
    let retained: i64 =
        sqlx::query_scalar("SELECT COUNT(*) FROM webhook_deliveries WHERE booking_uid = ?")
            .bind(&uid)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(retained, 0);
}

#[tokio::test]
async fn bulk_route_deletes_selected_ended_bookings() {
    let (app, pool, session, et) = setup_test_app().await;
    let now = Utc::now() + Duration::days(1);
    let first = insert_v1_booking(&pool, &et, "a@example.com", now, 30, "cancelled", &[]).await;
    let second = insert_v1_booking(&pool, &et, "b@example.com", now, 30, "declined", &[]).await;
    let active = insert_v1_booking(&pool, &et, "c@example.com", now, 30, "confirmed", &[]).await;
    let page = body_string(
        app.clone()
            .oneshot(get_authed("/dashboard/bookings", &session))
            .await
            .unwrap(),
    )
    .await;
    assert!(page.contains("delete-ended-selected"));
    assert!(!page.contains(&format!("/dashboard/bookings/{active}/delete")));
    let response = app
        .oneshot(post_form(
            "/dashboard/bookings/delete",
            &session,
            "csrf",
            &format!("_csrf=csrf&booking_ids={first}%2C{second}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    assert!(!exists(&pool, &first).await);
    assert!(!exists(&pool, &second).await);
    assert!(exists(&pool, &active).await);
}

#[tokio::test]
async fn delete_waits_for_cached_api_response() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "a@example.com",
        Utc::now() + Duration::days(1),
        30,
        "cancelled",
        &[],
    )
    .await;
    sqlx::query("INSERT INTO api_idempotency (user_id, key, request_hash, status, response, created_at, lease_at) VALUES (?, 'key', 'hash', 201, ?, 1, 1)")
        .bind(&owner).bind(format!(r#"{{"id":"{id}"}}"#)).execute(&pool).await.unwrap();
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    assert!(exists(&pool, &id).await);
}

#[tokio::test]
async fn delete_ledger_aware_round_robin_ignores_unused_resource() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;

    let id = insert_v1_booking(
        &pool,
        &et,
        "round-robin@example.com",
        Utc::now() + Duration::days(1),
        30,
        "cancelled",
        &[],
    )
    .await;

    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();

    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url)
         VALUES
         ('room-a', 'Room A', 'https://example.com/a.ics',
          'https://example.com/caldav/a'),
         ('room-b', 'Room B', 'https://example.com/b.ics',
          'https://example.com/caldav/b')",
    )
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "UPDATE event_types SET resource_scheduling_mode = 'round_robin'
         WHERE id = ?",
    )
    .bind(&et)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO event_type_resources (event_type_id, resource_id)
         VALUES (?, 'room-a'), (?, 'room-b')",
    )
    .bind(&et)
    .bind(&et)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "UPDATE bookings
         SET resource_release_version = 1,
             assigned_resource_id = 'room-a'
         WHERE id = ?",
    )
    .bind(&id)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO booking_resource_releases
         (booking_uid, resource_id, released_at)
         VALUES (?, 'room-a', datetime('now'))",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();

    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn delete_ledger_aware_declined_booking_without_reservation() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;

    let id = insert_v1_booking(
        &pool,
        &et,
        "declined@example.com",
        Utc::now() + Duration::days(1),
        30,
        "declined",
        &[],
    )
    .await;

    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url)
         VALUES ('room', 'Room', 'https://example.com/feed.ics',
                 'https://example.com/caldav')",
    )
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO event_type_resources (event_type_id, resource_id)
         VALUES (?, 'room')",
    )
    .bind(&et)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query("UPDATE bookings SET resource_release_version = 1 WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();

    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();

    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn delete_ledger_aware_pending_detached_resource_blocks_bulk_delete() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let now = Utc::now() + Duration::days(1);

    let safe = insert_v1_booking(&pool, &et, "safe@example.com", now, 30, "declined", &[]).await;

    let blocked =
        insert_v1_booking(&pool, &et, "blocked@example.com", now, 30, "cancelled", &[]).await;

    sqlx::query(
        "UPDATE bookings SET resource_release_version = 1
         WHERE id IN (?, ?)",
    )
    .bind(&safe)
    .bind(&blocked)
    .execute(&pool)
    .await
    .unwrap();

    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&blocked)
        .fetch_one(&pool)
        .await
        .unwrap();

    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url)
         VALUES ('detached', 'Detached Room',
                 'https://example.com/feed.ics',
                 'https://example.com/caldav')",
    )
    .execute(&pool)
    .await
    .unwrap();

    // No event_type_resources association: the resource was detached.
    sqlx::query(
        "INSERT INTO booking_resource_releases
         (booking_uid, resource_id, released_at)
         VALUES (?, 'detached', NULL)",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    let ids = vec![safe.clone(), blocked.clone()];

    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, &ids).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));

    assert!(exists(&pool, &safe).await);
    assert!(exists(&pool, &blocked).await);

    sqlx::query(
        "UPDATE booking_resource_releases
         SET released_at = datetime('now')
         WHERE booking_uid = ?",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    delete_ended_booking_rows(&pool, &owner, &ids)
        .await
        .unwrap();

    assert!(!exists(&pool, &safe).await);
    assert!(!exists(&pool, &blocked).await);
}

#[tokio::test]
async fn resource_push_without_credentials_preserves_release_ledger() {
    let pool = setup_test_db().await;
    let (_, _, et) = seed_test_data(&pool).await;

    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;

    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();

    sqlx::query("UPDATE users SET lend_resource_write = 0")
        .execute(&pool)
        .await
        .unwrap();

    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url)
         VALUES ('room', 'Room',
                 'https://example.invalid/feed.ics',
                 'https://example.invalid/dav/')",
    )
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO event_type_resources (event_type_id, resource_id)
         VALUES (?, 'room')",
    )
    .bind(&et)
    .execute(&pool)
    .await
    .unwrap();

    let details = crate::email::BookingDetails {
        utc_times: None,
        event_title: "Test meeting".into(),
        date: "2027-01-15".into(),
        start_time: "10:00".into(),
        end_time: "10:30".into(),
        guest_name: "Guest".into(),
        guest_email: "guest@example.com".into(),
        guest_timezone: "UTC".into(),
        host_name: "Host".into(),
        host_email: "host@example.com".into(),
        uid: uid.clone(),
        notes: None,
        guest_phone: None,
        location: None,
        reminder_minutes: None,
        additional_attendees: vec![],
        guest_language: None,
        host_language: None,
        host_timezone: "UTC".into(),
        resource_name: Some("Room".into()),
        sequence: 0,
        attendee_languages: vec![],
        guest_footer: None,
        answers: vec![],
    };

    let key = [0u8; 32];

    // No credentials and no previous reservation.
    crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details).await;

    let row: Option<Option<String>> = sqlx::query_scalar(
        "SELECT released_at FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(&uid)
    .fetch_optional(&pool)
    .await
    .unwrap();

    assert_eq!(row, None);

    // An earlier uncertain write must remain tracked.
    sqlx::query(
        "INSERT INTO booking_resource_releases
         (booking_uid, resource_id, released_at)
         VALUES (?, 'room', NULL)",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details).await;

    let row: Option<Option<String>> = sqlx::query_scalar(
        "SELECT released_at FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(&uid)
    .fetch_optional(&pool)
    .await
    .unwrap();

    assert_eq!(row, Some(None));

    // A previous successful release must not become pending again.
    let released = "2026-12-01 10:00:00";

    sqlx::query(
        "UPDATE booking_resource_releases SET released_at = ?
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(released)
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details).await;

    let row: Option<Option<String>> = sqlx::query_scalar(
        "SELECT released_at FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(&uid)
    .fetch_optional(&pool)
    .await
    .unwrap();

    assert_eq!(row, Some(Some(released.to_string())));
}

#[tokio::test]
async fn resource_release_cache_failure_keeps_detached_release_retryable() {
    use std::sync::atomic::{AtomicUsize, Ordering};

    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;

    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "cancelled",
        &[],
    )
    .await;

    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();

    let hits = std::sync::Arc::new(AtomicUsize::new(0));
    let seen = hits.clone();

    let app = axum::Router::new().fallback(move |method: axum::http::Method| {
        let seen = seen.clone();
        async move {
            if method == axum::http::Method::DELETE {
                let previous = seen.fetch_add(1, Ordering::SeqCst);
                if previous == 0 {
                    axum::http::StatusCode::NO_CONTENT
                } else {
                    axum::http::StatusCode::NOT_FOUND
                }
            } else {
                axum::http::StatusCode::METHOD_NOT_ALLOWED
            }
        }
    });

    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();

    let url = format!("http://{}/dav/", listener.local_addr().unwrap());

    let server = tokio::spawn(async move {
        axum::serve(listener, app).await.unwrap();
    });

    let key = [0u8; 32];
    let password = crate::crypto::encrypt_password(&key, "test-password").unwrap();

    sqlx::query(
        "INSERT INTO resources
         (id, name, feed_url, caldav_url,
          caldav_username, caldav_password)
         VALUES ('room', 'Detached room',
                 'https://example.invalid/feed.ics',
                 ?, 'service', ?)",
    )
    .bind(&url)
    .bind(&password)
    .execute(&pool)
    .await
    .unwrap();

    // The resource is deliberately no longer attached to the event type.
    sqlx::query(
        "UPDATE bookings SET resource_release_version = 1
         WHERE id = ?",
    )
    .bind(&id)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO booking_resource_releases
         (booking_uid, resource_id, released_at)
         VALUES (?, 'room', NULL)",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO resource_events
         (id, resource_id, uid, start_at, end_at)
         VALUES ('event', 'room', ?,
                 '20270115T100000', '20270115T103000')",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    // Force the local cache deletion to fail after remote success.
    sqlx::query(
        "CREATE TRIGGER test_fail_resource_cleanup
         BEFORE DELETE ON resource_events
         BEGIN
             SELECT RAISE(ABORT, 'simulated cache cleanup failure');
         END",
    )
    .execute(&pool)
    .await
    .unwrap();

    crate::web::resource_delete_booking(&pool, &key, &uid).await;

    assert_eq!(hits.load(Ordering::SeqCst), 1);

    let released: Option<String> = sqlx::query_scalar(
        "SELECT released_at FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(&uid)
    .fetch_one(&pool)
    .await
    .unwrap();

    assert_eq!(released, None);

    let cached: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM resource_events WHERE uid = ?")
        .bind(&uid)
        .fetch_one(&pool)
        .await
        .unwrap();

    assert_eq!(cached, 1);

    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));

    sqlx::query("DROP TRIGGER test_fail_resource_cleanup")
        .execute(&pool)
        .await
        .unwrap();

    // The remote event is already gone (404), but cleanup must retry.
    crate::web::resource_delete_booking(&pool, &key, &uid).await;

    assert_eq!(hits.load(Ordering::SeqCst), 2);

    let released: Option<String> = sqlx::query_scalar(
        "SELECT released_at FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(&uid)
    .fetch_one(&pool)
    .await
    .unwrap();

    assert!(released.is_some());

    let cached: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM resource_events WHERE uid = ?")
        .bind(&uid)
        .fetch_one(&pool)
        .await
        .unwrap();

    assert_eq!(cached, 0);

    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();

    assert!(!exists(&pool, &id).await);

    server.abort();
}

#[tokio::test]
async fn resource_release_waits_for_inflight_push() {
    use std::sync::{Arc, Mutex};
    use tokio::sync::Notify;

    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;

    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;

    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();

    let started = Arc::new(Notify::new());
    let finish_put = Arc::new(Notify::new());
    let operations = Arc::new(Mutex::new(Vec::new()));

    let handler_started = started.clone();
    let handler_finish = finish_put.clone();
    let handler_operations = operations.clone();

    let app = axum::Router::new().fallback(move |method: axum::http::Method| {
        let started = handler_started.clone();
        let finish = handler_finish.clone();
        let operations = handler_operations.clone();

        async move {
            match method {
                axum::http::Method::PUT => {
                    started.notify_one();
                    finish.notified().await;
                    operations.lock().unwrap().push("PUT");
                    axum::http::StatusCode::CREATED
                }
                axum::http::Method::DELETE => {
                    operations.lock().unwrap().push("DELETE");
                    axum::http::StatusCode::NO_CONTENT
                }
                _ => axum::http::StatusCode::METHOD_NOT_ALLOWED,
            }
        }
    });

    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();

    let url = format!("http://{}/dav/", listener.local_addr().unwrap());

    let server = tokio::spawn(async move {
        axum::serve(listener, app).await.unwrap();
    });

    let key = [0u8; 32];
    let password = crate::crypto::encrypt_password(&key, "test-password").unwrap();

    sqlx::query(
        "INSERT INTO resources
         (id, name, feed_url, caldav_url,
          caldav_username, caldav_password)
         VALUES ('room', 'Room',
                 'https://example.invalid/feed.ics',
                 ?, 'service', ?)",
    )
    .bind(&url)
    .bind(&password)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query(
        "INSERT INTO event_type_resources (event_type_id, resource_id)
         VALUES (?, 'room')",
    )
    .bind(&et)
    .execute(&pool)
    .await
    .unwrap();

    sqlx::query("UPDATE bookings SET resource_release_version = 1 WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();

    let details = crate::email::BookingDetails {
        uid: uid.clone(),
        event_title: "Test meeting".into(),
        date: "2027-01-15".into(),
        start_time: "10:00".into(),
        end_time: "10:30".into(),
        guest_name: "Guest".into(),
        guest_email: "guest@example.com".into(),
        guest_timezone: "UTC".into(),
        host_name: "Host".into(),
        host_email: "host@example.com".into(),
        host_timezone: "UTC".into(),
        guest_footer: None,
        answers: vec![],
        ..Default::default()
    };

    let push = crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details);

    let cancel_and_release = async {
        started.notified().await;

        sqlx::query("UPDATE bookings SET status = 'cancelled' WHERE id = ?")
            .bind(&id)
            .execute(&pool)
            .await
            .unwrap();

        let release = crate::web::resource_delete_booking(&pool, &key, &uid);

        tokio::pin!(release);

        assert!(
            tokio::time::timeout(std::time::Duration::from_millis(100), release.as_mut(),)
                .await
                .is_err(),
            "release must wait for the in-flight reservation"
        );

        assert!(operations.lock().unwrap().is_empty());

        finish_put.notify_one();
        release.await;
    };

    tokio::time::timeout(std::time::Duration::from_secs(10), async {
        tokio::join!(push, cancel_and_release);
    })
    .await
    .expect("concurrent resource operations must finish");

    assert_eq!(*operations.lock().unwrap(), vec!["PUT", "DELETE"]);

    let released: Option<String> = sqlx::query_scalar(
        "SELECT released_at FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'room'",
    )
    .bind(&uid)
    .fetch_one(&pool)
    .await
    .unwrap();

    assert!(released.is_some());

    // A delayed push must not recreate a cancelled booking's event.
    tokio::time::timeout(
        std::time::Duration::from_secs(2),
        crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details),
    )
    .await
    .expect("late push must be skipped");

    assert_eq!(*operations.lock().unwrap(), vec!["PUT", "DELETE"]);

    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();

    assert!(!exists(&pool, &id).await);

    server.abort();
}

#[tokio::test]
async fn resource_release_targets_survive_collection_change_and_second_push() {
    use std::sync::{
        atomic::{AtomicBool, Ordering},
        Arc, Mutex,
    };

    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();

    let allow_old_delete = Arc::new(AtomicBool::new(false));
    let calls = Arc::new(Mutex::new(Vec::new()));
    let allow = allow_old_delete.clone();
    let seen = calls.clone();
    let app =
        axum::Router::new().fallback(move |method: axum::http::Method, uri: axum::http::Uri| {
            let allow = allow.clone();
            let seen = seen.clone();
            async move {
                let old = uri.path().starts_with("/old/");
                let collection = if old { "old" } else { "new" };
                seen.lock().unwrap().push((method.clone(), collection));
                match method {
                    axum::http::Method::PUT => axum::http::StatusCode::CREATED,
                    axum::http::Method::DELETE if old && !allow.load(Ordering::SeqCst) => {
                        axum::http::StatusCode::FORBIDDEN
                    }
                    axum::http::Method::DELETE if old => axum::http::StatusCode::NO_CONTENT,
                    axum::http::Method::DELETE => axum::http::StatusCode::NOT_FOUND,
                    _ => axum::http::StatusCode::METHOD_NOT_ALLOWED,
                }
            }
        });
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let base = format!("http://{}", listener.local_addr().unwrap());
    let old = format!("{base}/old/");
    let new = format!("{base}/new/");
    let server = tokio::spawn(async move {
        axum::serve(listener, app).await.unwrap();
    });
    let key = [0u8; 32];
    let password = crate::crypto::encrypt_password(&key, "test-password").unwrap();
    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url, caldav_username, caldav_password)
         VALUES ('room', 'Room', 'https://example.invalid/feed.ics', ?, 'service', ?)",
    )
    .bind(&old)
    .bind(&password)
    .execute(&pool)
    .await
    .unwrap();
    sqlx::query("INSERT INTO event_type_resources (event_type_id, resource_id) VALUES (?, 'room')")
        .bind(&et)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE bookings SET resource_release_version = 1 WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();

    let details = crate::email::BookingDetails {
        uid: uid.clone(),
        event_title: "Test meeting".into(),
        date: "2027-01-15".into(),
        start_time: "10:00".into(),
        end_time: "10:30".into(),
        guest_name: "Guest".into(),
        guest_email: "guest@example.com".into(),
        guest_timezone: "UTC".into(),
        host_name: "Host".into(),
        host_email: "host@example.com".into(),
        host_timezone: "UTC".into(),
        guest_footer: None,
        answers: vec![],
        ..Default::default()
    };

    crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details).await;
    sqlx::query("UPDATE resources SET caldav_url = ? WHERE id = 'room'")
        .bind(&new)
        .execute(&pool)
        .await
        .unwrap();
    // A second push must not overwrite the unresolved first target.
    crate::web::calendar_push::resource_push_booking(&pool, &key, &uid, &details).await;
    let targets: Vec<String> = sqlx::query_scalar(
        "SELECT collection_url FROM booking_resource_releases
         WHERE booking_uid = ? AND released_at IS NULL ORDER BY collection_url",
    )
    .bind(&uid)
    .fetch_all(&pool)
    .await
    .unwrap();
    assert_eq!(targets, vec![new.clone(), old.clone()]);
    assert_eq!(
        *calls.lock().unwrap(),
        vec![
            (axum::http::Method::PUT, "old"),
            (axum::http::Method::PUT, "new")
        ]
    );

    sqlx::query("UPDATE bookings SET status = 'cancelled' WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO resource_events (id, resource_id, uid, start_at, end_at)
         VALUES ('event', 'room', ?, '20270115T100000', '20270115T103000')",
    )
    .bind(&uid)
    .execute(&pool)
    .await
    .unwrap();

    crate::web::resource_delete_booking(&pool, &key, &uid).await;
    let remaining: Vec<String> = sqlx::query_scalar(
        "SELECT collection_url FROM booking_resource_releases
         WHERE booking_uid = ? AND released_at IS NULL",
    )
    .bind(&uid)
    .fetch_all(&pool)
    .await
    .unwrap();
    assert_eq!(remaining, vec![old]);
    assert!(calls
        .lock()
        .unwrap()
        .contains(&(axum::http::Method::DELETE, "old")));
    assert!(calls
        .lock()
        .unwrap()
        .contains(&(axum::http::Method::DELETE, "new")));
    let cached: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM resource_events WHERE uid = ?")
        .bind(&uid)
        .fetch_one(&pool)
        .await
        .unwrap();
    assert_eq!(cached, 1);
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));

    allow_old_delete.store(true, Ordering::SeqCst);
    crate::web::resource_delete_booking(&pool, &key, &uid).await;
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
    server.abort();
}

#[tokio::test]
async fn legacy_assignment_change_retains_unreleased_old_resource() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url)
         VALUES ('old-room', 'Old room', 'https://example.invalid/feed.ics',
                 'https://example.invalid/dav/old/')",
    )
    .execute(&pool)
    .await
    .unwrap();
    sqlx::query("UPDATE bookings SET assigned_resource_id = 'old-room' WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    let mut tx = pool.begin().await.unwrap();
    crate::web::calendar_push::remember_legacy_resource_release(&mut tx, &uid, "old-room")
        .await
        .unwrap();
    sqlx::query("UPDATE bookings SET assigned_resource_id = NULL WHERE id = ?")
        .bind(&id)
        .execute(&mut *tx)
        .await
        .unwrap();
    tx.commit().await.unwrap();
    sqlx::query("UPDATE users SET lend_resource_write = 0")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE bookings SET status = 'cancelled' WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    crate::web::resource_delete_booking(&pool, &[0u8; 32], &uid).await;
    let target: String = sqlx::query_scalar(
        "SELECT collection_url FROM booking_resource_releases
         WHERE booking_uid = ? AND resource_id = 'old-room' AND released_at IS NULL",
    )
    .bind(&uid)
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(target, "https://example.invalid/dav/old/");
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
}

#[tokio::test]
async fn legacy_declined_requires_reliable_confirmation_history() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let now = Utc::now() + Duration::days(1);
    let old = insert_v1_booking(&pool, &et, "old@example.com", now, 30, "declined", &[]).await;
    let new = insert_v1_booking(&pool, &et, "new@example.com", now, 30, "declined", &[]).await;
    let same_second =
        insert_v1_booking(&pool, &et, "same@example.com", now, 30, "declined", &[]).await;
    let confirmed = insert_v1_booking(
        &pool,
        &et,
        "confirmed@example.com",
        now,
        30,
        "confirmed",
        &[],
    )
    .await;
    sqlx::query("UPDATE bookings SET status = 'declined' WHERE id = ?")
        .bind(&confirmed)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url)
         VALUES ('room', 'Room', 'https://example.invalid/feed.ics', 'https://example.invalid/dav/')",
    ).execute(&pool).await.unwrap();
    sqlx::query("INSERT INTO event_type_resources (event_type_id, resource_id) VALUES (?, 'room')")
        .bind(&et)
        .execute(&pool)
        .await
        .unwrap();
    for (id, modifier) in [
        (&old, "-1 second"),
        (&new, "+1 second"),
        (&same_second, "+0 seconds"),
        (&confirmed, "+1 second"),
    ] {
        sqlx::query(
            "UPDATE bookings SET created_at = datetime(
                (SELECT applied_at FROM _migrations WHERE name = '071_booking_first_confirmed'), ?)
             WHERE id = ?",
        )
        .bind(modifier)
        .bind(id)
        .execute(&pool)
        .await
        .unwrap();
    }
    for id in [&old, &same_second, &confirmed] {
        assert!(matches!(
            delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(id)).await,
            Err(DeleteEndedError::PendingSideEffects)
        ));
    }
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&new))
        .await
        .unwrap();
    assert!(!exists(&pool, &new).await);
}

#[tokio::test]
async fn bulk_route_rejects_duplicate_ids_before_calendar_release() {
    use std::sync::{
        atomic::{AtomicUsize, Ordering},
        Arc,
    };
    let (app, pool, session, et) = setup_test_app().await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "cancelled",
        &[],
    )
    .await;
    let hits = Arc::new(AtomicUsize::new(0));
    let seen = hits.clone();
    let dav = axum::Router::new().fallback(move |method: axum::http::Method| {
        let seen = seen.clone();
        async move {
            if method == axum::http::Method::DELETE {
                seen.fetch_add(1, Ordering::SeqCst);
                axum::http::StatusCode::NO_CONTENT
            } else {
                axum::http::StatusCode::METHOD_NOT_ALLOWED
            }
        }
    });
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let url = format!("http://{}/dav/", listener.local_addr().unwrap());
    let server = tokio::spawn(async move {
        axum::serve(listener, dav).await.unwrap();
    });
    let password = crate::crypto::encrypt_password(&[0u8; 32], "test-password").unwrap();
    sqlx::query(
        "INSERT INTO resources (id, name, feed_url, caldav_url, caldav_username, caldav_password)
         VALUES ('room', 'Room', 'https://example.invalid/feed.ics', ?, 'service', ?)",
    )
    .bind(&url)
    .bind(&password)
    .execute(&pool)
    .await
    .unwrap();
    sqlx::query("INSERT INTO event_type_resources (event_type_id, resource_id) VALUES (?, 'room')")
        .bind(&et)
        .execute(&pool)
        .await
        .unwrap();

    let response = app
        .clone()
        .oneshot(post_form(
            "/dashboard/bookings/delete",
            &session,
            "csrf",
            &format!("_csrf=csrf&booking_ids={id}%2C{id}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    assert!(response
        .headers()
        .get("location")
        .unwrap()
        .to_str()
        .unwrap()
        .contains("delete-invalid-selection"));
    assert_eq!(hits.load(Ordering::SeqCst), 0);
    assert!(exists(&pool, &id).await);

    let response = app
        .oneshot(post_form(
            "/dashboard/bookings/delete",
            &session,
            "csrf",
            &format!("_csrf=csrf&booking_ids={id}"),
        ))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    assert_eq!(hits.load(Ordering::SeqCst), 1);
    assert!(!exists(&pool, &id).await);
    server.abort();
}

#[tokio::test]
async fn host_calendar_write_intent_blocks_delete_until_remote_cleanup() {
    use std::sync::{
        atomic::{AtomicBool, Ordering},
        Arc,
    };
    use tokio::sync::Notify;

    let (app, pool, session, et) = setup_test_app().await;
    let owner: String = sqlx::query_scalar(
        "SELECT a.user_id FROM accounts a JOIN event_types et ON et.account_id = a.id WHERE et.id = ?",
    )
    .bind(&et)
    .fetch_one(&pool)
    .await
    .unwrap();
    let id = insert_v1_booking(
        &pool,
        &et,
        "host-race@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();

    let put_started = Arc::new(Notify::new());
    let finish_put = Arc::new(Notify::new());
    let stored = Arc::new(AtomicBool::new(false));
    let permit_delete = Arc::new(AtomicBool::new(false));
    let (started, finish, event, allow) = (
        put_started.clone(),
        finish_put.clone(),
        stored.clone(),
        permit_delete.clone(),
    );
    let dav = axum::Router::new().fallback(move |method: axum::http::Method| {
        let (started, finish, event, allow) = (
            started.clone(),
            finish.clone(),
            event.clone(),
            allow.clone(),
        );
        async move {
            use axum::http::{Method, StatusCode};
            match method {
                Method::PUT => {
                    started.notify_one();
                    finish.notified().await;
                    event.store(true, Ordering::SeqCst);
                    StatusCode::CREATED
                }
                Method::HEAD => {
                    if event.load(Ordering::SeqCst) {
                        StatusCode::OK
                    } else {
                        StatusCode::NOT_FOUND
                    }
                }
                Method::DELETE => {
                    if !allow.load(Ordering::SeqCst) {
                        StatusCode::SERVICE_UNAVAILABLE
                    } else {
                        event.store(false, Ordering::SeqCst);
                        StatusCode::NO_CONTENT
                    }
                }
                _ => StatusCode::METHOD_NOT_ALLOWED,
            }
        }
    });
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let base = format!("http://{}/dav/", listener.local_addr().unwrap());
    let server = tokio::spawn(async move {
        axum::serve(listener, dav).await.unwrap();
    });
    seed_write_source(&pool, &owner, &base).await;

    let (details, _) = writeback::writeback_details(&pool, &uid).await.unwrap();
    let push = crate::web::calendar_push::caldav_push_booking_for_user(
        &pool,
        &[0u8; 32],
        &owner,
        &uid,
        &details,
        crate::web::calendar_push::CopyOwner::Host,
        &[],
    );
    let cancel = async {
        put_started.notified().await;
        sqlx::query("UPDATE bookings SET status = 'cancelled' WHERE id = ?")
            .bind(&id)
            .execute(&pool)
            .await
            .unwrap();
        assert!(matches!(
            delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
            Err(DeleteEndedError::PendingSideEffects)
        ));
        finish_put.notify_one();
    };
    let (failures, ()) = tokio::time::timeout(std::time::Duration::from_secs(10), async {
        tokio::join!(push, cancel)
    })
    .await
    .expect("host calendar operations must finish");
    assert!(failures.is_empty(), "{failures:?}");
    assert!(stored.load(Ordering::SeqCst));
    let in_flight: i64 = sqlx::query_scalar(
        "SELECT in_flight FROM booking_calendar_write_intents WHERE booking_uid = ?",
    )
    .bind(&uid)
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(in_flight, 0);

    let uri = format!("/dashboard/bookings/{id}/delete");
    let _ = app
        .clone()
        .oneshot(post_form(&uri, &session, "csrf", "_csrf=csrf"))
        .await
        .unwrap();
    assert!(exists(&pool, &id).await);
    assert!(stored.load(Ordering::SeqCst));

    permit_delete.store(true, Ordering::SeqCst);
    let response = app
        .oneshot(post_form(&uri, &session, "csrf", "_csrf=csrf"))
        .await
        .unwrap();
    assert!(response.status().is_redirection());
    assert!(!stored.load(Ordering::SeqCst));
    assert!(!exists(&pool, &id).await);
    server.abort();
}

#[tokio::test]
async fn cancellation_guard_blocks_delete_without_other_side_effects() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "cancel-guard@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;
    sqlx::query(
        "UPDATE bookings SET status = 'cancelled', cancellation_in_progress = 1 WHERE id = ?",
    )
    .bind(&id)
    .execute(&pool)
    .await
    .unwrap();
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    assert!(exists(&pool, &id).await);
    crate::db::finish_booking_cancellation(&pool, &id).await;
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn token_decline_sets_and_clears_cancellation_guard() {
    let (app, pool, session, et) = setup_test_app().await;
    let owner: String = sqlx::query_scalar(
        "SELECT a.user_id FROM accounts a JOIN event_types et ON et.account_id = a.id WHERE et.id = ?",
    )
    .bind(&et).fetch_one(&pool).await.unwrap();
    let id = insert_v1_booking(
        &pool,
        &et,
        "decline-guard@example.com",
        Utc::now() + Duration::days(1),
        30,
        "pending",
        &[],
    )
    .await;
    let token = uuid::Uuid::new_v4().to_string();
    sqlx::query("UPDATE bookings SET confirm_token = ? WHERE id = ?")
        .bind(&token)
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "CREATE TRIGGER test_decline_requires_guard BEFORE UPDATE OF status ON bookings
         WHEN OLD.status = 'pending' AND NEW.status = 'declined' AND NEW.cancellation_in_progress != 1
         BEGIN SELECT RAISE(ABORT, 'decline without cancellation guard'); END",
    ).execute(&pool).await.unwrap();
    let response = app
        .oneshot(post_form(
            &format!("/booking/decline/{token}"),
            &session,
            "csrf",
            "_csrf=csrf",
        ))
        .await
        .unwrap();
    assert!(response.status().is_success());
    let state: (String, i64) =
        sqlx::query_as("SELECT status, cancellation_in_progress FROM bookings WHERE id = ?")
            .bind(&id)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(state, ("declined".to_string(), 0));
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
}

#[tokio::test]
async fn meet_write_intent_uses_selected_source_and_rejects_late_creation() {
    let pool = setup_test_db().await;
    let (owner, _, et) = seed_test_data(&pool).await;
    let id = insert_v1_booking(
        &pool,
        &et,
        "meet-guard@example.com",
        Utc::now() + Duration::days(1),
        30,
        "confirmed",
        &[],
    )
    .await;
    let uid: String = sqlx::query_scalar("SELECT uid FROM bookings WHERE id = ?")
        .bind(&id)
        .fetch_one(&pool)
        .await
        .unwrap();
    let source = seed_write_source(&pool, &owner, "https://example.invalid/dav/").await;
    let (url, username, provider, href): (String, String, String, String) = sqlx::query_as(
        "SELECT url, username, provider_type, write_calendar_href FROM caldav_sources WHERE id = ?",
    )
    .bind(&source)
    .fetch_one(&pool)
    .await
    .unwrap();
    assert!(crate::db::begin_meet_calendar_write(
        &pool,
        &uid,
        &owner,
        &source,
        "https://wrong.example.invalid/",
        &href,
    )
    .await
    .unwrap()
    .is_none());
    let intent = crate::db::begin_meet_calendar_write(&pool, &uid, &owner, &source, &url, &href)
        .await
        .unwrap()
        .expect("confirmed booking must acquire a write intent");
    let recorded: (String, String, String, String, i64) = sqlx::query_as(
        "SELECT source_url, source_username, provider_type, calendar_href, in_flight
         FROM booking_calendar_write_intents WHERE id = ?",
    )
    .bind(&intent)
    .fetch_one(&pool)
    .await
    .unwrap();
    assert_eq!(recorded, (url.clone(), username, provider, href.clone(), 1));
    sqlx::query("UPDATE bookings SET status = 'cancelled' WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    assert!(
        crate::db::begin_meet_calendar_write(&pool, &uid, &owner, &source, &url, &href,)
            .await
            .unwrap()
            .is_none()
    );
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    crate::db::finish_calendar_write(&pool, &intent, true).await;
    assert!(matches!(
        delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id)).await,
        Err(DeleteEndedError::PendingSideEffects)
    ));
    // Simulate a cleanup already verified by the provider: this test is
    // about intent creation, not the Google network implementation.
    sqlx::query("DELETE FROM booking_calendar_write_intents WHERE id = ? AND in_flight = 0")
        .bind(&intent)
        .execute(&pool)
        .await
        .unwrap();
    delete_ended_booking_rows(&pool, &owner, std::slice::from_ref(&id))
        .await
        .unwrap();
    assert!(!exists(&pool, &id).await);
}
