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
    assert!(page.contains("has-delete-select"));
    assert!(page.contains("return !!this.elements.booking_ids.value"));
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
