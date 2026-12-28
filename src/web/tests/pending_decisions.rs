//! A host decision cannot beat the expiry sweep once the window has closed.

use super::*;

async fn assert_host_decisions_closed(
    app: &Router,
    pool: &SqlitePool,
    session: &str,
    id: &str,
    expected: &str,
) {
    let token: String = sqlx::query_scalar("SELECT confirm_token FROM bookings WHERE id = ?")
        .bind(id)
        .fetch_one(pool)
        .await
        .unwrap();
    let approve = format!("/booking/approve/{token}");
    let decline = format!("/booking/decline/{token}");
    let csrf = "csrf-late-decision";
    let form = format!("_csrf={csrf}");
    for request in [
        get(&approve),
        get(&decline),
        post_bare(&approve),
        post_form_unauthed(&decline, csrf, &form),
    ] {
        let response = app.clone().oneshot(request).await.unwrap();
        let body = body_string(response).await;
        assert!(body.contains(expected), "{body}");
        assert!(!body.contains("guest@example.com"), "{body}");
        assert_eq!(booking_status(pool, id).await, "pending");
    }
    let move_uri = format!("/dashboard/bookings/{id}/move");
    let move_form = format!(
        "{form}&host_revision=pending-0&date={}&time=10%3A00&tz=UTC",
        far_future_monday()
    );
    for request in [
        get_authed(&move_uri, session),
        post_form(&move_uri, session, csrf, &move_form),
    ] {
        let response = app.clone().oneshot(request).await.unwrap();
        assert_eq!(response.status(), 404);
        assert_eq!(booking_status(pool, id).await, "pending");
    }
    for action in ["confirm", "cancel"] {
        let uri = format!("/dashboard/bookings/{id}/{action}");
        let response = app
            .clone()
            .oneshot(post_form(&uri, session, csrf, &form))
            .await
            .unwrap();
        assert!(response.status().is_redirection());
        assert_eq!(booking_status(pool, id).await, "pending");
    }
}

#[tokio::test]
async fn email_and_dashboard_refuse_decisions_before_the_sweep_runs() {
    let (app, pool, session, et_id) = setup_test_app().await;
    let now = Utc::now();
    for (start, expiry) in [
        (now + Duration::days(2), Some(now - Duration::minutes(1))),
        (now - Duration::minutes(1), None),
        (now - Duration::days(1), Some(now + Duration::days(1))),
    ] {
        let id = insert_v1_booking(
            &pool,
            &et_id,
            "guest@example.com",
            start,
            30,
            "pending",
            &[("pending_expires_at", expiry.map(utc_stamp))],
        )
        .await;
        assert_host_decisions_closed(&app, &pool, &session, &id, "Expired — No response").await;
        assert_eq!(
            sweep_pending_requests(&pool, &[0; 32], now).await.expired,
            1
        );
        for action in ["approve", "decline"] {
            let path = format!("/booking/{action}/confirm-{id}");
            let response = app.clone().oneshot(get(&path)).await.unwrap();
            let body = body_string(response).await;
            assert!(body.contains("Expired — No response"), "{body}");
            assert!(!body.contains("guest@example.com"));
        }
    }
}

#[tokio::test]
async fn legacy_decisions_respect_the_event_type_timezone() {
    let (app, pool, session, et_id) = setup_test_app().await;
    sqlx::query("UPDATE event_types SET timezone = 'Pacific/Kiritimati' WHERE id = ?")
        .bind(&et_id)
        .execute(&pool)
        .await
        .unwrap();
    // Looks future in UTC, but the meeting has already started in UTC+14.
    let start = Utc::now().naive_utc() + Duration::hours(13);
    let (id, _, _) = insert_test_booking(
        &pool,
        &et_id,
        &start.format("%Y-%m-%dT%H:%M:%S").to_string(),
        &(start + Duration::minutes(30))
            .format("%Y-%m-%dT%H:%M:%S")
            .to_string(),
        "pending",
    )
    .await;
    assert_host_decisions_closed(&app, &pool, &session, &id, "Invalid link").await;
}

#[tokio::test]
async fn api_decline_refuses_an_expired_request() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = super::oauth::environment();
    let (app, pool, _, et_id) = setup_test_app().await;
    let owner = super::api::user_id(&pool, "testuser").await;
    let token = super::api::pat(&pool, &owner, "bookings:write").await;
    let id = insert_v1_booking(
        &pool,
        &et_id,
        "guest@example.com",
        Utc::now() + Duration::days(1),
        30,
        "pending",
        &[("pending_expires_at", Some(utc_stamp(Utc::now())))],
    )
    .await;
    let request = super::api::api_post(
        &format!("/api/v1/bookings/{id}/cancel"),
        &token,
        &serde_json::json!({}),
    );
    let (status, body) = super::api::send(&app, request).await;
    assert_eq!(status, axum::http::StatusCode::CONFLICT, "{body}");
    assert_eq!(super::api::error_code(&body), "booking_not_active");
    assert_eq!(booking_status(&pool, &id).await, "pending");
}

#[tokio::test]
async fn deadline_is_checked_again_when_writing_the_decision_and_resource_pick() {
    let pool = setup_test_db().await;
    let (_, _, et_id) = seed_test_data(&pool).await;
    let start = Utc::now() + Duration::days(1);
    let id = insert_v1_booking(
        &pool,
        &et_id,
        "guest@example.com",
        start,
        30,
        "pending",
        &[],
    )
    .await;
    let token = format!("confirm-{id}");
    let start_at = utc_stamp(start);
    let resource = insert_resource(&pool, "Room").await;
    let approve = || PendingDecision::ApproveWithResources(Some(resource.clone()));
    let deadline = pending_decision_deadline(&pool, &id).await.unwrap();

    // The deadline changed while the handler was refreshing calendars.
    sqlx::query("UPDATE bookings SET pending_expires_at = ? WHERE id = ?")
        .bind(utc_stamp(Utc::now()))
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    for decision in [approve(), PendingDecision::Decline] {
        assert!(
            !apply_pending_decision(&pool, &id, &start_at, Some(&token), &deadline, decision).await
        );
    }
    let row: (String, Option<String>) =
        sqlx::query_as("SELECT status, assigned_resource_id FROM bookings WHERE id = ?")
            .bind(&id)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(row, ("pending".into(), None));

    sqlx::query("UPDATE bookings SET pending_expires_at = NULL WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    // The resolved deadline also applies to legacy rows with no stored deadline.
    let elapsed = utc_stamp(Utc::now() - Duration::minutes(1));
    assert!(!apply_pending_decision(&pool, &id, &start_at, None, &elapsed, approve()).await);
    // Neither a dashboard action for a previous slot nor a replaced email
    // token can decide the current request.
    let old_start = utc_stamp(start - Duration::hours(1));
    assert!(!apply_pending_decision(&pool, &id, &old_start, None, &deadline, approve()).await);
    assert!(
        !apply_pending_decision(&pool, &id, &start_at, Some("stale"), &deadline, approve()).await
    );
    assert!(
        apply_pending_decision(&pool, &id, &start_at, Some(&token), &deadline, approve()).await
    );
    let row: (String, Option<String>) =
        sqlx::query_as("SELECT status, assigned_resource_id FROM bookings WHERE id = ?")
            .bind(&id)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert_eq!(row, ("confirmed".into(), Some(resource)));
}

#[tokio::test]
async fn stale_guest_links_cannot_revive_or_cancel_a_due_request_before_the_sweep() {
    let (app, pool, _, et) = setup_test_app().await;
    let now = Utc::now();
    let id = insert_v1_booking(
        &pool,
        &et,
        "guest@example.com",
        now + Duration::days(2),
        30,
        "pending",
        &[("pending_expires_at", Some(utc_stamp(now)))],
    )
    .await;
    let (cancel, reschedule): (String, String) =
        sqlx::query_as("SELECT cancel_token, reschedule_token FROM bookings WHERE id = ?")
            .bind(&id)
            .fetch_one(&pool)
            .await
            .unwrap();
    let csrf = "expiry-test";
    for (action, token) in [("cancel", cancel), ("reschedule", reschedule)] {
        let path = format!("/booking/{action}/{token}");
        let form = format!(
            "_csrf={csrf}&date={}&time=10%3A00&tz=UTC",
            far_future_monday()
        );
        for request in [get(&path), post_form_unauthed(&path, csrf, &form)] {
            let response = app.clone().oneshot(request).await.unwrap();
            let body = body_string(response).await;
            assert!(body.contains("Invalid link"), "{body}");
        }
    }
    assert!(cancel_from_status(&pool, &id, "pending").await.is_none());
    assert_eq!(booking_status(&pool, &id).await, "pending");
    assert_eq!(
        sweep_pending_requests(&pool, &[0; 32], now).await.expired,
        1
    );
}
