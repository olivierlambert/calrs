//! OAuth coverage for the two booking-page tools, including their separate scopes.
use super::super::{api, mcp};
use super::*;

const SLOTS: &str = "get_available_slots";
const LINK: &str = "get_booking_link";

fn day_args(id: &str) -> Value {
    let day = far_future_monday();
    json!({"event_type_id":id, "from":day, "to":day})
}

#[tokio::test]
async fn mcp_availability_requires_the_specific_scope_for_each_tool() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, _, session, _) = setup_test_app().await;
    for (granted, tool, required) in [
        ("event-types:read", SLOTS, "slots:read"),
        ("slots:read", LINK, "event-types:read"),
    ] {
        let token = grant(&app, &session, granted).await;
        let response = app
            .clone()
            .oneshot(mcp::rpc(
                &token,
                json!({
                    "jsonrpc":"2.0", "id":1, "method":"tools/call",
                    "params":{"name":tool, "arguments":{}}
                }),
            ))
            .await
            .unwrap();
        assert_eq!(response.status(), StatusCode::FORBIDDEN);
        assert!(response.headers()["www-authenticate"]
            .to_str()
            .unwrap()
            .contains(&format!("scope=\"{required}\"")));
    }
}

#[tokio::test]
async fn mcp_slots_match_rest_without_refreshing_sources_or_resource_feeds() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, id) = setup_test_app().await;
    let token = grant(&app, &session, "slots:read").await;
    let owner = api::user_id(&pool, "testuser").await;
    let day = far_future_monday();
    let compact = day.replace('-', "");
    let account: String = sqlx::query_scalar(
        "UPDATE event_types SET timezone = 'Asia/Tokyo' WHERE id = ? RETURNING account_id",
    )
    .bind(&id)
    .fetch_one(&pool)
    .await
    .unwrap();
    // 10:00–11:00 local busy on the host's stale calendar, 11:00–12:00
    // occupied in the resource cache, 12:00 held by a pending request.
    seed_synced_event(
        &pool,
        &account,
        &format!("{compact}T010000"),
        &format!("{compact}T020000"),
        "UTC",
        "OPAQUE",
    )
    .await;
    let resource = insert_resource(&pool, "Lab").await;
    attach_resource(&pool, &id, &resource).await;
    sqlx::query("UPDATE resources SET last_synced_at = NULL")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO resource_events (id, resource_id, uid, start_at, end_at, all_day, timezone)
                 VALUES ('occupied', ?, 'other', ?, ?, 0, 'UTC')",
    )
    .bind(resource)
    .bind(format!("{compact}T020000"))
    .bind(format!("{compact}T030000"))
    .execute(&pool)
    .await
    .unwrap();
    let start = NaiveDate::parse_from_str(&day, "%Y-%m-%d")
        .unwrap()
        .and_hms_opt(3, 0, 0)
        .unwrap()
        .and_utc();
    insert_v1_booking(&pool, &id, "guest@example.com", start, 30, "pending", &[]).await;

    let result = read(&app, &token, SLOTS, day_args(&id)).await;
    assert_eq!(result["timezone"], "Asia/Tokyo");
    assert_eq!(result["cached"], true);
    let slots = result["slots"].as_array().unwrap();
    assert_eq!(slots.len(), 11, "{result}");
    assert_eq!(
        slots[0],
        json!({
            "start":format!("{day}T00:00:00Z"), "end":format!("{day}T00:30:00Z"),
            "date":day, "time":"09:00"
        })
    );
    assert_eq!(slots[2]["time"], "12:30");
    let untouched: bool = sqlx::query_scalar(
        "SELECT last_synced IS NULL AND last_sync_error_at IS NULL
            AND (SELECT last_synced_at IS NULL FROM resources) FROM caldav_sources",
    )
    .fetch_one(&pool)
    .await
    .unwrap();
    assert!(untouched);

    // Keep REST's normal refresh path local too, then compare the entire list.
    sqlx::query("UPDATE caldav_sources SET last_synced = datetime('now')")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE resources SET last_synced_at = datetime('now')")
        .execute(&pool)
        .await
        .unwrap();
    let pat = api::pat(&pool, &owner, "slots:read").await;
    let uri = format!("/api/v1/event-types/{id}/slots?from={day}&to={day}");
    let (status, mut rest) = api::send(&app, api::api_get(&uri, &pat)).await;
    assert_eq!(status, StatusCode::OK, "{rest}");
    rest["cached"] = json!(true);
    assert_eq!(result, rest);

    // A failed read must never make the lab appear free.
    sqlx::query("ALTER TABLE resource_events RENAME TO missing_feed")
        .execute(&pool)
        .await
        .unwrap();
    let reply = mcp::call(&app, &token, SLOTS, day_args(&id)).await;
    assert_eq!(reply["isError"], true, "{reply}");
    assert!(!reply.to_string().contains("resource_events"));
}

#[tokio::test]
async fn mcp_links_are_public_only_and_both_tools_respect_management_rights() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, id) = setup_test_app().await;
    let token = grant(&app, &session, "event-types:read slots:read").await;
    let (team, team_et) = seed_team_event_type(&pool).await;
    for (event, path) in [
        (&id, "u/testuser/test-meeting"),
        (&team_et, "team/horizon-team/team-sync"),
    ] {
        assert_eq!(
            read(&app, &token, LINK, json!({"event_type_id":event})).await,
            json!({"url":format!("https://cal.example/{path}")})
        );
    }
    sqlx::query("UPDATE teams SET visibility='private', invite_token='never-disclose' WHERE id=?")
        .bind(&team)
        .execute(&pool)
        .await
        .unwrap();
    let missing = mcp::call(&app, &token, LINK, json!({"event_type_id":"unknown"})).await;
    assert_eq!(missing["isError"], true);
    assert_eq!(
        mcp::call(&app, &token, LINK, json!({"event_type_id":team_et})).await,
        missing
    );
    // A team admin can still inspect the schedule without sharing a URL.
    let schedule = read(&app, &token, SLOTS, day_args(&team_et)).await;
    assert!(!schedule["slots"].as_array().unwrap().is_empty());
    assert!(!schedule.to_string().contains("never-disclose"));
    for visibility in ["private", "internal"] {
        sqlx::query("UPDATE event_types SET visibility=? WHERE id=?")
            .bind(visibility)
            .bind(&id)
            .execute(&pool)
            .await
            .unwrap();
        assert_eq!(
            mcp::call(&app, &token, LINK, json!({"event_type_id":id})).await,
            missing
        );
    }
    // A global admin with no team role, or just a member, has no extra reach.
    sqlx::query("UPDATE team_members SET role='member' WHERE team_id=?")
        .bind(&team)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE teams SET visibility='public' WHERE id=?")
        .bind(&team)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE event_types SET enabled=0, visibility='public' WHERE id=?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    let other = insert_role_user(&pool, "colleague@test.com", "user").await;
    let colleague = insert_personal_et(&pool, &other, "colleague").await;
    let internal = insert_personal_et(&pool, &other, "internal").await;
    sqlx::query("UPDATE event_types SET visibility='internal' WHERE id=?")
        .bind(&internal)
        .execute(&pool)
        .await
        .unwrap();
    for denied in [&id, &team_et, &colleague, &internal] {
        assert_eq!(
            mcp::call(&app, &token, LINK, json!({"event_type_id":denied})).await,
            missing
        );
        let reply = mcp::call(&app, &token, SLOTS, day_args(denied)).await;
        assert_eq!(reply["isError"], true, "{reply}");
    }
    let count: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM booking_invites")
        .fetch_one(&pool)
        .await
        .unwrap();
    assert_eq!(count, 0);
}

#[tokio::test]
async fn mcp_availability_bounds_arguments_and_refuses_oversized_results() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, id) = setup_test_app().await;
    let token = grant(&app, &session, "event-types:read slots:read").await;
    let day = NaiveDate::parse_from_str(&far_future_monday(), "%Y-%m-%d").unwrap();
    let date = |n| (day + Duration::days(n)).to_string();
    for (name, args) in [
        (SLOTS, json!({"event_type_id":id, "from":date(0)})),
        (
            SLOTS,
            json!({"event_type_id":id, "from":"2027-02-29", "to":date(1)}),
        ),
        (
            SLOTS,
            json!({"event_type_id":id, "from":date(1), "to":date(0)}),
        ),
        (
            SLOTS,
            json!({"event_type_id":id, "from":date(0), "to":date(31)}),
        ),
        (
            SLOTS,
            json!({"event_type_id":id, "from":date(400), "to":date(400)}),
        ),
        (
            SLOTS,
            json!({"event_type_id":id, "from":date(0), "to":date(1), "timezone":"UTC"}),
        ),
        (LINK, json!({"event_type_id":id, "expires_days":7})),
        (LINK, json!({"event_type_id":""})),
    ] {
        assert_eq!(
            mcp::call(&app, &token, name, args.clone()).await["isError"],
            true,
            "{args}"
        );
    }
    let range = json!({"event_type_id":id, "from":date(0), "to":date(30)});
    let normal = read(&app, &token, SLOTS, range.clone()).await;
    assert!(!normal["slots"].as_array().unwrap().is_empty());
    sqlx::query("UPDATE event_types SET duration_min=1, slot_interval_min=1 WHERE id=?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    let oversized = mcp::call(&app, &token, SLOTS, range).await;
    assert_eq!(oversized["isError"], true);
    assert!(oversized["content"][0]["text"]
        .as_str()
        .unwrap()
        .contains("shorter date range"));
    assert!(oversized.get("structuredContent").is_none());
    let small = read(&app, &token, SLOTS, day_args(&id)).await;
    assert_eq!(small["slots"].as_array().unwrap().len(), 480);
    set_horizon(&pool, &id, 1).await;
    assert_eq!(
        read(&app, &token, SLOTS, day_args(&id)).await["slots"],
        json!([])
    );
}
