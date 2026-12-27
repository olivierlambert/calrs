//! Exercise the booking and identity tools through an actual MCP OAuth grant.
use super::super::{api, mcp};
use super::*;
use chrono::DateTime;
use std::collections::BTreeSet;

const PENDING: &str = "list_pending_approvals";
const LIST: &str = "list_bookings";
const ONE: &str = "get_booking";
const DEFAULT: &str = "event-types:read calendar:read invites:write";

async fn invoke(app: &Router, token: &str, name: &str) -> Response {
    app.clone()
        .oneshot(mcp::rpc(
            token,
            json!({
                "jsonrpc":"2.0", "id":1, "method":"tools/call",
                "params":{"name":name, "arguments":{}}
            }),
        ))
        .await
        .unwrap()
}

#[tokio::test]
async fn mcp_discovers_read_tools_without_granting_new_scopes_by_default() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, _, session, _) = setup_test_app().await;
    let meta = json_body(
        app.clone()
            .oneshot(get("/.well-known/oauth-protected-resource/mcp"))
            .await
            .unwrap(),
    )
    .await;
    let supported = meta["scopes_supported"].as_array().unwrap();
    for scope in ["profile:read", "bookings:read", "slots:read"] {
        assert!(supported.contains(&json!(scope)), "{meta}");
    }
    let no_token = invoke(&app, "", PENDING).await;
    assert_eq!(no_token.status(), StatusCode::UNAUTHORIZED);
    let challenge = no_token.headers()["www-authenticate"].to_str().unwrap();
    assert!(
        challenge.contains(&format!("scope=\"{DEFAULT}\"")),
        "{challenge}"
    );

    let (_, tokens) = issue_tokens(&app, &session).await;
    assert_eq!(tokens["scope"], DEFAULT);
    let token = tokens["access_token"].as_str().unwrap();
    let discovery = json_body(
        app.clone()
            .oneshot(mcp::rpc(
                token,
                json!({
                    "jsonrpc":"2.0","id":1,"method":"tools/list"
                }),
            ))
            .await
            .unwrap(),
    )
    .await;
    let tools = discovery["result"]["tools"].as_array().unwrap();
    for name in [
        "whoami",
        PENDING,
        LIST,
        ONE,
        "get_booking_link",
        "get_available_slots",
    ] {
        let tool = tools
            .iter()
            .find(|t| t["name"] == name)
            .unwrap_or_else(|| panic!("missing {name}"));
        assert_eq!(tool["annotations"]["readOnlyHint"], true, "{name}");
        assert_eq!(tool["inputSchema"]["additionalProperties"], false, "{name}");
        if name == LIST {
            let required = tool["inputSchema"]["required"].as_array().unwrap();
            for key in ["status", "from", "to"] {
                assert!(required.contains(&json!(key)), "{tool}");
            }
        }
    }
    for (name, scope) in [
        ("whoami", "profile:read"),
        (PENDING, "bookings:read"),
        (LIST, "bookings:read"),
        (ONE, "bookings:read"),
    ] {
        let response = invoke(&app, token, name).await;
        assert_eq!(response.status(), StatusCode::FORBIDDEN, "{name}");
        let challenge = response.headers()["www-authenticate"].to_str().unwrap();
        assert!(
            challenge.contains(&format!("scope=\"{scope}\"")),
            "{challenge}"
        );
    }
}

#[tokio::test]
async fn mcp_identity_and_booking_consent_is_explicit_and_resource_specific() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, _, session, _) = setup_test_app().await;
    let client = register_client(&app).await;
    for explicit in [false, true] {
        let mut uri = authorization_uri(&client);
        if explicit {
            uri.push_str("&scope=profile:read%20bookings:read");
        }
        let response = app.clone().oneshot(get(&uri)).await.unwrap();
        let request = request_cookie(&response);
        let page = app
            .clone()
            .oneshot(
                Request::builder()
                    .uri("/oauth/consent")
                    .header(
                        "cookie",
                        format!("__Host-calrs_session={session}; __Host-calrs_oauth={request}"),
                    )
                    .body(Body::empty())
                    .unwrap(),
            )
            .await
            .unwrap();
        let html = body_string(page).await;
        for key in ["oauth-profile-read", "oauth-bookings-read"] {
            let label = crate::i18n::translate("en", key, None);
            assert_eq!(html.contains(&label), explicit, "{label}");
        }
    }
    let token = grant(&app, &session, "bookings:read").await;
    assert_eq!(
        invoke(&app, &token, "whoami").await.status(),
        StatusCode::FORBIDDEN
    );
    let (status, _) = api::send(&app, api::api_get("/api/v1/bookings", &token)).await;
    assert_eq!(status, StatusCode::UNAUTHORIZED);
    let api_token = issue_tokens_for(
        &app,
        &session,
        "https://cal.example/api/v1",
        Some("bookings:read"),
    )
    .await;
    let response = invoke(&app, api_token["access_token"].as_str().unwrap(), PENDING).await;
    assert_eq!(response.status(), StatusCode::UNAUTHORIZED);
}

#[tokio::test]
async fn mcp_whoami_uses_current_identity_and_only_the_idp_verification_flag() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, _) = setup_test_app().await;
    let owner = api::user_id(&pool, "testuser").await;
    let other = insert_role_user(&pool, "another@example.com", "user").await;
    sqlx::query("UPDATE users SET auth_provider = 'oidc', oidc_subject = 'subject', timezone = 'Pacific/Auckland', email_trusted = 1 WHERE id = ?")
        .bind(&owner).execute(&pool).await.unwrap();
    let token = grant(&app, &session, "profile:read").await;
    assert_eq!(
        invoke(&app, &token, PENDING).await.status(),
        StatusCode::FORBIDDEN
    );
    for verified in [false, true, false] {
        sqlx::query("UPDATE users SET email_verified_by_idp = ? WHERE id = ?")
            .bind(verified)
            .bind(&owner)
            .execute(&pool)
            .await
            .unwrap();
        let profile = read(&app, &token, "whoami", json!({})).await;
        assert_eq!(
            profile,
            json!({
                "id":owner, "email":"test@example.com", "timezone":"Pacific/Auckland", "email_verified":verified
            })
        );
    }
    let result = mcp::call(&app, &token, "whoami", json!({"user_id":other})).await;
    assert_eq!(result["isError"], true, "{result}");
}

fn at(days: i64) -> DateTime<Utc> {
    (Utc::now().date_naive() + Duration::days(days))
        .and_hms_opt(12, 0, 0)
        .unwrap()
        .and_utc()
}

fn window(status: &str, start: DateTime<Utc>) -> Value {
    json!({"status":status, "from":utc_stamp(start), "to":utc_stamp(start + Duration::hours(1))})
}

async fn booking(pool: &SqlitePool, et: &str, start: DateTime<Utc>, status: &str) -> String {
    insert_v1_booking(pool, et, "private@example.com", start, 30, status, &[]).await
}

fn ids(page: &Value) -> BTreeSet<String> {
    page["bookings"]
        .as_array()
        .unwrap()
        .iter()
        .map(|b| b["id"].as_str().unwrap().to_owned())
        .collect()
}

#[tokio::test]
async fn mcp_pending_queue_is_unbounded_redacted_and_rechecks_after_decisions() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, et) = setup_test_app().await;
    sqlx::query("UPDATE users SET timezone = 'Europe/Paris'")
        .execute(&pool)
        .await
        .unwrap();
    let token = grant(&app, &session, "bookings:read").await;
    let start = at(500);
    let id = booking(&pool, &et, start, "pending").await;
    // The guest moved this request yesterday. The configured deadline comes
    // well before the meeting and the event type duration has since changed.
    sqlx::query("UPDATE event_types SET duration_min = 60")
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "UPDATE bookings SET pending_received_at = datetime(?), pending_expires_at = ?,
          guest_phone = '+33612345678', notes = 'private guest note', host_notes = 'private host note',
          meeting_url = 'https://secret.example/room', cancel_token = 'private-cancel',
          reschedule_token = 'private-move', confirm_token = 'private-confirm' WHERE id = ?",
    )
    .bind(utc_stamp(at(-1))).bind(utc_stamp(at(1))).bind(&id).execute(&pool).await.unwrap();
    sqlx::query(
        "INSERT INTO booking_answers (id,booking_id,position,key,kind,label,value,answered_at)
         VALUES ('a',?,0,'k','text','Question','private answer',datetime('now'))",
    )
    .bind(&id)
    .execute(&pool)
    .await
    .unwrap();

    let expired = booking(&pool, &et, start + Duration::minutes(1), "pending").await;
    let past = booking(&pool, &et, at(-2), "pending").await;
    for (row, deadline) in [(&expired, at(-1)), (&past, at(1))] {
        sqlx::query("UPDATE bookings SET pending_expires_at = ? WHERE id = ?")
            .bind(utc_stamp(deadline))
            .bind(row)
            .execute(&pool)
            .await
            .unwrap();
    }
    let queue = read(&app, &token, PENDING, json!({})).await;
    assert_eq!(queue["total"], 1);
    assert_eq!(
        queue["dashboard_url"],
        "https://cal.example/dashboard/bookings#bk-pending"
    );
    assert_eq!(queue["timezone"], "Europe/Paris");
    assert_eq!(queue.get("next_cursor"), Some(&Value::Null));
    // A fragment is resolved by the browser. Check the actual section it
    // points to, including which requests still have an approval form.
    let response = app
        .clone()
        .oneshot(get_authed("/dashboard/bookings", &session))
        .await
        .unwrap();
    assert_eq!(response.status(), StatusCode::OK);
    let html = body_string(response).await;
    let section = html
        .split_once("id=\"bk-pending\"")
        .unwrap()
        .1
        .split_once("</section>")
        .unwrap()
        .0;
    assert!(section.contains(&format!("<span class=\"num\">{}</span>", queue["total"])));
    let actionable = ids(&queue);
    for row in [&id, &past, &expired] {
        assert_eq!(
            section.contains(&format!("/dashboard/bookings/{row}/confirm")),
            actionable.contains(row)
        );
    }
    let expected = json!({
        "id":id, "uid":format!("uid-{id}"), "status":"pending", "guest_name":"Guest",
        "event_title":"Test Meeting", "event_type_id":et,
        "start":utc_stamp(start), "end":utc_stamp(start + Duration::minutes(30)),
        "duration_min":30, "requested_at":utc_stamp(at(-1)), "decision_deadline":utc_stamp(at(1)),
        "can_decide":true
    });
    // Exact allowlist for both the structured result and its text fallback.
    assert_eq!(queue["bookings"], json!([expected]));
    let page = read(&app, &token, LIST, window("pending", start)).await;
    assert_eq!(page["bookings"], queue["bookings"]);
    assert!(page.get("total").is_none());
    assert_eq!(page["timezone"], queue["timezone"]);
    let old = read(&app, &token, LIST, window("pending", at(-2))).await;
    assert_eq!(old["bookings"], json!([]));
    for stale in [&past, &expired] {
        let detail = read(&app, &token, ONE, json!({"id":stale})).await;
        assert_eq!(detail["booking"]["status"], "expired");
        assert_eq!(detail["booking"]["can_decide"], false);
    }
    let details = read(&app, &token, ONE, json!({"id":id})).await;
    assert_eq!(details, json!({"booking":expected}));

    sqlx::query("UPDATE bookings SET status = 'confirmed' WHERE id = ?")
        .bind(&id)
        .execute(&pool)
        .await
        .unwrap();
    let current = read(&app, &token, ONE, json!({"id":id})).await;
    assert_eq!(current["booking"]["status"], "confirmed");
    assert_eq!(current["booking"]["can_decide"], false);
    assert_eq!(read(&app, &token, PENDING, json!({})).await["total"], 0);

    let sweep = sweep_pending_requests(&pool, &[0; 32], Utc::now()).await;
    assert_eq!(sweep.expired, 2);
    for stale in [&past, &expired] {
        assert_eq!(booking_status(&pool, stale).await, "declined");
        let auto = read(&app, &token, ONE, json!({"id":stale})).await;
        assert_eq!(auto["booking"]["status"], "expired");
        assert_eq!(auto["booking"]["can_decide"], false);
    }
}

#[tokio::test]
async fn mcp_booking_visibility_follows_the_host_roster_but_only_owners_decide() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, own) = setup_test_app().await;
    let me = api::user_id(&pool, "testuser").await;
    let other = insert_role_user(&pool, "other@example.com", "user").await;
    let personal = insert_personal_et(&pool, &other, "personal").await;
    let (_, team) = insert_team_with_et(
        &pool,
        "team",
        "intro",
        &[(&me, "member"), (&other, "admin")],
    )
    .await;
    sqlx::query("UPDATE event_types SET scheduling_mode = 'collective' WHERE id = ?")
        .bind(&team)
        .execute(&pool)
        .await
        .unwrap();
    let start = at(10);
    let own_id = booking(&pool, &own, start, "pending").await;
    let shared = booking(&pool, &team, start, "pending").await;
    let assigned = booking(&pool, &team, start + Duration::minutes(2), "pending").await;
    let elsewhere = booking(&pool, &team, start + Duration::minutes(3), "pending").await;
    for (id, host) in [(&assigned, &me), (&elsewhere, &other)] {
        sqlx::query("UPDATE bookings SET assigned_user_id = ? WHERE id = ?")
            .bind(host)
            .bind(id)
            .execute(&pool)
            .await
            .unwrap();
    }
    let private = booking(&pool, &personal, start, "pending").await;
    let claimed = booking(&pool, &personal, start + Duration::minutes(4), "confirmed").await;
    sqlx::query("UPDATE bookings SET claimed_by_user_id = ? WHERE id = ?")
        .bind(&me)
        .bind(&claimed)
        .execute(&pool)
        .await
        .unwrap();

    let token = grant(&app, &session, "bookings:read").await;
    let queue = read(&app, &token, PENDING, json!({})).await;
    assert_eq!(queue["total"], 1);
    assert_eq!(ids(&queue), BTreeSet::from([own_id.clone()]));
    let page = read(&app, &token, LIST, window("pending", start)).await;
    assert_eq!(
        ids(&page),
        BTreeSet::from([own_id.clone(), shared.clone(), assigned.clone()])
    );
    for item in page["bookings"].as_array().unwrap() {
        assert_eq!(item["can_decide"], item["id"] == own_id);
        let got = read(&app, &token, ONE, json!({"id":item["id"]})).await;
        assert_eq!(&got["booking"], item);
    }
    let history = read(&app, &token, LIST, window("confirmed", start)).await;
    assert_eq!(ids(&history), BTreeSet::from([claimed]));
    assert_eq!(history["bookings"][0]["can_decide"], false);

    // Recheck the membership on every call, even on an outstanding grant.
    sqlx::query(
        "INSERT INTO event_type_member_weights (event_type_id,user_id,weight) VALUES (?,?,0)",
    )
    .bind(&team)
    .bind(&me)
    .execute(&pool)
    .await
    .unwrap();
    let page = read(&app, &token, LIST, window("pending", start)).await;
    assert_eq!(ids(&page), BTreeSet::from([own_id, assigned]));
    let missing = mcp::call(
        &app,
        &token,
        ONE,
        json!({"id":uuid::Uuid::new_v4().to_string()}),
    )
    .await;
    assert_eq!(missing["isError"], true, "{missing}");
    for id in [private, shared, elsewhere] {
        let hidden = mcp::call(&app, &token, ONE, json!({"id":id})).await;
        assert_eq!(hidden, missing, "visibility leaks for {id}");
    }
}

#[tokio::test]
async fn mcp_both_booking_lists_page_equal_starts_without_duplicates_or_lost_rows() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, et) = setup_test_app().await;
    let token = grant(&app, &session, "bookings:read").await;
    let start = at(5);
    let owner = api::user_id(&pool, "testuser").await;
    let types = [
        et,
        insert_personal_et(&pool, &owner, "second").await,
        insert_personal_et(&pool, &owner, "third").await,
    ];
    // Entries 49, 50 and 51 start together across three event types.
    let mut all = BTreeSet::new();
    for minute in 0..17 {
        for event in &types {
            all.insert(booking(&pool, event, start + Duration::minutes(minute), "pending").await);
        }
    }
    for (tool, mut args) in [(LIST, window("pending", start)), (PENDING, json!({}))] {
        let first = read(&app, &token, tool, args.clone()).await;
        assert_eq!(first["bookings"].as_array().unwrap().len(), 50);
        assert!(first["next_cursor"].is_string());
        args["cursor"] = first["next_cursor"].clone();
        let second = read(&app, &token, tool, args.clone()).await;
        assert_eq!(second["bookings"].as_array().unwrap().len(), 1);
        assert_eq!(second.get("next_cursor"), Some(&Value::Null));
        let mut seen = ids(&first);
        seen.extend(ids(&second));
        assert_eq!(seen, all, "{tool}");
        if tool == PENDING {
            // A concurrent decision can empty the last page while the
            // previous page is still actionable. Its total must survive.
            sqlx::query("UPDATE bookings SET status = 'confirmed' WHERE id = ?")
                .bind(second["bookings"][0]["id"].as_str().unwrap())
                .execute(&pool)
                .await
                .unwrap();
            let changed = read(&app, &token, tool, args).await;
            assert_eq!(changed["total"], 50);
            assert_eq!(changed["bookings"], json!([]));
            assert_eq!(changed["next_cursor"], Value::Null);
        }
        for page in [first, second] {
            if tool == PENDING {
                assert_eq!(page["total"], 51);
            } else {
                assert!(page.get("total").is_none());
            }
        }
    }
}

#[tokio::test]
async fn mcp_history_uses_inclusive_exclusive_utc_bounds_and_legacy_local_times() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, pool, session, et) = setup_test_app().await;
    let token = grant(&app, &session, "bookings:read").await;
    sqlx::query("UPDATE event_types SET timezone = 'Europe/Paris'")
        .execute(&pool)
        .await
        .unwrap();
    let from = Utc.with_ymd_and_hms(2022, 7, 7, 8, 0, 0).unwrap();
    // Offset +02:00 in Paris that summer. The interval includes starts
    // at 08:00 UTC, even when the booking ends outside it.
    let args = json!({"status":"confirmed", "from":"2022-07-07T10:00:00+02:00", "to":"2022-07-07T08:15:00Z"});
    let (legacy, _, _) = insert_test_booking(
        &pool,
        &et,
        "2022-07-07T10:00:00",
        "2022-07-07T10:30:00",
        "confirmed",
    )
    .await;
    booking(&pool, &et, from - Duration::seconds(1), "confirmed").await;
    booking(&pool, &et, from + Duration::minutes(15), "confirmed").await;
    let page = read(&app, &token, LIST, args).await;
    assert_eq!(ids(&page), BTreeSet::from([legacy]));
    let item = &page["bookings"][0];
    assert_eq!(item["start"], "2022-07-07T08:00:00Z");
    assert_eq!(item["end"], "2022-07-07T08:30:00Z");
    assert_eq!(item["can_decide"], false);
    for status in ["cancelled", "declined"] {
        let id = booking(&pool, &et, from, status).await;
        let page = read(&app, &token, LIST, window(status, from)).await;
        assert_eq!(ids(&page), BTreeSet::from([id]));
        assert_eq!(page["bookings"][0]["status"], status);
        assert_eq!(page["bookings"][0]["can_decide"], false);
    }
}

#[tokio::test]
async fn mcp_booking_tools_reject_bad_cursors_unknown_fields_and_invalid_windows() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = environment();
    let (app, _, session, _) = setup_test_app().await;
    let token = grant(&app, &session, "bookings:read").await;
    let start = at(-10);
    let valid = json!({"status":"confirmed","from":utc_stamp(start),"to":utc_stamp(start+Duration::days(366))});
    assert_eq!(
        read(&app, &token, LIST, valid.clone()).await["bookings"],
        json!([])
    );
    let mut invalid = vec![
        (PENDING, json!({"from":utc_stamp(start)})),
        (PENDING, json!({"cursor":"!bad"})),
        (ONE, json!({})),
        (ONE, json!({"id":""})),
        (ONE, json!({"id":"x".repeat(65)})),
        (ONE, json!({"id":"x","include_notes":true})),
    ];
    for key in ["status", "from", "to"] {
        let mut args = valid.clone();
        args.as_object_mut().unwrap().remove(key);
        invalid.push((LIST, args));
    }
    for (field, value) in [
        ("status", json!("expired")),
        ("from", json!("2022-07-07")),
        ("to", json!("2022-07-07T08:15:00")),
        ("to", json!(utc_stamp(start))),
        ("to", json!(utc_stamp(start - Duration::minutes(1)))),
        (
            "to",
            json!(utc_stamp(
                start + Duration::days(366) + Duration::seconds(1)
            )),
        ),
        ("cursor", json!("!bad")),
        ("can_decide", json!(true)),
    ] {
        let mut args = valid.clone();
        args[field] = value;
        invalid.push((LIST, args));
    }
    for (name, args) in invalid {
        let result = mcp::call(&app, &token, name, args.clone()).await;
        assert_eq!(result["isError"], true, "{name} {args} -> {result}");
    }
}
