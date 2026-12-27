//! Exercise refused writes through the same HTTP handlers as the dashboard.
use super::*;

async fn refuse(pool: &SqlitePool, action: &str, refusal: &str) {
    sqlx::query(&format!(
        "CREATE TRIGGER refuse BEFORE {action} BEGIN SELECT RAISE({refusal}); END"
    ))
    .execute(pool)
    .await
    .unwrap();
}

async fn assert_failed(response: Response) {
    assert_eq!(response.status(), 500);
    let text = body_string(response).await;
    assert!(!text.contains("private database detail"));
    assert!(!text.contains("new-password"));
}

const REFUSALS: [&str; 2] = ["ABORT, 'private database detail'", "IGNORE"];

#[tokio::test]
async fn refused_creation_does_not_attempt_discovery() {
    let _lock = crate::test_support::ENV_LOCK.lock().await;
    let _env = crate::test_support::EnvGuard::new();
    std::env::set_var("CALRS_ALLOW_PRIVATE_HOSTS", "127.0.0.1");
    let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let url = format!("http://{}/dav/", listener.local_addr().unwrap());
    for refusal in REFUSALS {
        let (app, pool, session, _) = setup_test_app_with(1).await;
        refuse(&pool, "INSERT ON caldav_sources", refusal).await;
        let form = format!(
            "_csrf=test&name=New&url={url}&username=alice&password=new-password&no_test=on"
        );
        tokio::select! {
            result = app.oneshot(post_form("/dashboard/sources/new", &session, "test", &form)) => assert_failed(result.unwrap()).await,
            _ = listener.accept() => panic!("a source that was not saved started syncing"),
        }
    }
}

#[tokio::test]
async fn refused_source_edits_are_reported_with_or_without_password_rotation() {
    for refusal in REFUSALS {
        let (app, pool, session, _) = setup_test_app_with(1).await;
        let sid = seed_source(&pool, "Before", "old").await;
        refuse(&pool, "UPDATE ON caldav_sources", refusal).await;
        for password in ["", "new-password"] {
            let form = format!("_csrf=test&name=After&url=https://192.0.2.10/dav/&username=alice&password={password}&no_test=on");
            let result = app
                .clone()
                .oneshot(post_form(
                    &format!("/dashboard/sources/{sid}/edit"),
                    &session,
                    "test",
                    &form,
                ))
                .await
                .unwrap();
            assert_failed(result).await;
            let (name, enc): (String, String) =
                sqlx::query_as("SELECT name,password_enc FROM caldav_sources WHERE id=?")
                    .bind(&sid)
                    .fetch_one(&pool)
                    .await
                    .unwrap();
            assert_eq!(name, "Before");
            assert_eq!(
                crate::crypto::decrypt_password(&[0; 32], &enc)
                    .unwrap()
                    .as_str(),
                "old"
            );
        }
    }
}

#[tokio::test]
async fn refused_removal_and_write_calendar_changes_are_reported() {
    for (action, path, body) in [
        ("DELETE ON caldav_sources", "remove", "_csrf=test"),
        (
            "UPDATE OF write_calendar_href ON caldav_sources",
            "write-calendar",
            "_csrf=test&calendar_href=/cals/mine/",
        ),
    ] {
        for refusal in REFUSALS {
            let (app, pool, session, _) = setup_test_app_with(1).await;
            let sid = seed_source(&pool, "Before", "old").await;
            seed_two_calendars(&pool, &sid).await;
            refuse(&pool, action, refusal).await;
            let result = app
                .oneshot(post_form(
                    &format!("/dashboard/sources/{sid}/{path}"),
                    &session,
                    "test",
                    body,
                ))
                .await
                .unwrap();
            assert_failed(result).await;
            let href: Option<String> =
                sqlx::query_scalar("SELECT write_calendar_href FROM caldav_sources WHERE id=?")
                    .bind(&sid)
                    .fetch_one(&pool)
                    .await
                    .unwrap();
            assert_eq!(href, None);
        }
    }
}

async fn assert_original_calendars(pool: &SqlitePool, sid: &str) {
    let count: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM calendars c JOIN events e ON e.calendar_id=c.id
         WHERE c.source_id=? AND c.sync_enabled=1 AND c.ctag='ctag-1' AND c.sync_token='tok-1' AND c.sync_generation=0")
        .bind(sid).fetch_one(pool).await.unwrap();
    assert_eq!(count, 2);
}

#[tokio::test]
async fn failed_mailbox_cleanup_rolls_back_the_source_and_its_calendars() {
    let (app, pool, session, _) = setup_test_app_with(1).await;
    let path = seed_ews_source(&pool).await;
    let sid = path.split('/').nth(3).unwrap();
    seed_two_calendars(&pool, sid).await;
    refuse(
        &pool,
        "UPDATE OF write_calendar_href ON caldav_sources",
        REFUSALS[0],
    )
    .await;
    let response = app.oneshot(post_form(&path,&session,"test",
        "_csrf=test&name=New&url=https://192.0.2.10/EWS/Exchange.asmx&username=newuser&password=new-password&no_test=on")).await.unwrap();
    assert_failed(response).await;
    let user: String = sqlx::query_scalar("SELECT username FROM caldav_sources WHERE id=?")
        .bind(sid)
        .fetch_one(&pool)
        .await
        .unwrap();
    assert_eq!(user, "olduser");
    assert_original_calendars(&pool, sid).await;
}

#[tokio::test]
async fn disabling_two_calendars_rolls_back_if_the_second_cleanup_fails() {
    let (app, pool, session, _) = setup_test_app_with(1).await;
    let sid = seed_source(&pool, "Before", "old").await;
    seed_two_calendars(&pool, &sid).await;
    refuse(
        &pool,
        "DELETE ON events WHEN (SELECT count(*) FROM events)=1",
        REFUSALS[0],
    )
    .await;
    let revision = get_picker_revision(&app, &session, &sid).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            "test",
            &format!("_csrf=test&calendar_revision={revision}"),
        ))
        .await
        .unwrap();
    assert_failed(response).await;
    assert_original_calendars(&pool, &sid).await;
}

#[tokio::test]
async fn a_busy_force_sync_leaves_the_running_sync_markers_alone() {
    let (app, pool, session, _) = setup_test_app_with(1).await;
    let sid = seed_source(&pool, "Before", "old").await;
    seed_two_calendars(&pool, &sid).await;
    let _sync = crate::commands::sync::source_lock(&sid)
        .await
        .lock_owned()
        .await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/force-sync"),
            &session,
            "test",
            "_csrf=test",
        ))
        .await
        .unwrap();
    assert!(body_string(response).await.contains("still being synced"));
    assert_original_calendars(&pool, &sid).await;
}

#[tokio::test]
async fn force_sync_does_not_continue_after_a_failed_reset() {
    let (app, pool, session, _) = setup_test_app_with(1).await;
    let sid = seed_source(&pool, "Before", "old").await;
    seed_two_calendars(&pool, &sid).await;
    // Do not contact a server even if a regression runs the sync.
    sqlx::query("UPDATE caldav_sources SET password_enc='invalid' WHERE id=?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();
    refuse(&pool, "UPDATE OF sync_token ON calendars", REFUSALS[0]).await;
    let response = app
        .oneshot(post_form(
            &format!("/dashboard/sources/{sid}/force-sync"),
            &session,
            "test",
            "_csrf=test",
        ))
        .await
        .unwrap();
    assert_failed(response).await;
    assert_original_calendars(&pool, &sid).await;
}

#[tokio::test]
async fn refused_auto_sync_setting_rolls_back_selection_and_cached_events() {
    for refusal in REFUSALS {
        let (app, pool, session, _) = setup_test_app_with(1).await;
        let sid = seed_source(&pool, "Work", "pw").await;
        seed_two_calendars(&pool, &sid).await;
        refuse(
            &pool,
            "UPDATE OF sync_new_calendars ON caldav_sources",
            refusal,
        )
        .await;
        let revision = get_picker_revision(&app, &session, &sid).await;
        let response = app
            .oneshot(post_form(
                &format!("/dashboard/sources/{sid}/calendars"),
                &session,
                "test",
                &format!("_csrf=test&sync_new=on&setup=1&calendar_revision={revision}"),
            ))
            .await
            .unwrap();
        assert_failed(response).await;
        assert_original_calendars(&pool, &sid).await;
        let automatic: bool =
            sqlx::query_scalar("SELECT sync_new_calendars FROM caldav_sources WHERE id=?")
                .bind(&sid)
                .fetch_one(&pool)
                .await
                .unwrap();
        assert!(!automatic);
    }
}

#[tokio::test]
async fn caldav_password_rotation_keeps_choices_but_a_new_account_starts_unchecked() {
    let (app, pool, session, _) = setup_test_app().await;
    let sid = seed_source(&pool, "Work", "pw").await;
    seed_two_calendars(&pool, &sid).await;
    sqlx::query("UPDATE caldav_sources SET url='https://192.0.2.10/dav/', sync_new_calendars=1, write_calendar_href='/cals/mine/' WHERE id=?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();
    for username in ["olduser", "newuser"] {
        let response = app.clone()
            .oneshot(post_form(
                &format!("/dashboard/sources/{sid}/edit"),
                &session,
                "test",
                &format!("_csrf=test&name=Edited&url=https://192.0.2.10/dav/&username={username}&password=rotated&no_test=on"),
            ))
            .await
            .unwrap();
        assert_eq!(response.status(), 303);
        let row: (bool, Option<String>, i64) = sqlx::query_as(
            "SELECT sync_new_calendars, write_calendar_href, (SELECT COUNT(*) FROM calendars WHERE source_id=cs.id)
             FROM caldav_sources cs WHERE id=?",
        )
        .bind(&sid)
        .fetch_one(&pool)
        .await
        .unwrap();
        if username == "olduser" {
            assert_eq!(row, (true, Some("/cals/mine/".into()), 2));
            assert_original_calendars(&pool, &sid).await;
        } else {
            assert_eq!(row, (false, None, 0));
        }
    }
}

#[tokio::test]
async fn stale_picker_cannot_clear_a_new_mailbox_or_reenable_automatic_sync() {
    let (app, pool, session, _) = setup_test_app_with(1).await;
    let sid = seed_source(&pool, "Work", "pw").await;
    let empty = get_picker_revision(&app, &session, &sid).await;
    let (mine, _) = seed_two_calendars(&pool, &sid).await;
    let listed = get_picker_revision(&app, &session, &sid).await;

    // Another tab reconnects the same source to a different account.
    assert!(crate::commands::source::save_source_edit(
        &pool,
        &sid,
        "Work",
        "https://example.com/dav/old/",
        "newuser",
        None,
    )
    .await
    .unwrap());

    let submit = |revision: &str, checked: &str| {
        let request = post_form(
            &format!("/dashboard/sources/{sid}/calendars"),
            &session,
            "test",
            &format!("_csrf=test&calendar_revision={revision}&sync_new=on{checked}"),
        );
        app.clone().oneshot(request)
    };
    // Empty before and after the move: calendar IDs alone are insufficient.
    assert_eq!(submit(&empty, "").await.unwrap().status(), 409);
    seed_two_calendars(&pool, &sid).await;
    assert_eq!(
        submit(&listed, &format!("&sync={mine}"))
            .await
            .unwrap()
            .status(),
        409
    );
    assert_original_calendars(&pool, &sid).await;
    let automatic: bool =
        sqlx::query_scalar("SELECT sync_new_calendars FROM caldav_sources WHERE id=?")
            .bind(&sid)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert!(!automatic);
}

#[tokio::test]
async fn stale_picker_preserves_calendars_discovered_while_the_page_was_open() {
    let (app, pool, session, _) = setup_test_app_with(1).await;
    let sid = seed_source(&pool, "Work", "pw").await;
    sqlx::query("UPDATE caldav_sources SET sync_new_calendars = 1 WHERE id = ?")
        .bind(&sid)
        .execute(&pool)
        .await
        .unwrap();
    let revision = get_picker_revision(&app, &session, &sid).await;
    seed_two_calendars(&pool, &sid).await;
    for body in [
        "_csrf=test".to_owned(),
        format!("_csrf=test&calendar_revision={revision}"),
    ] {
        let response = app
            .clone()
            .oneshot(post_form(
                &format!("/dashboard/sources/{sid}/calendars"),
                &session,
                "test",
                &body,
            ))
            .await
            .unwrap();
        assert_eq!(response.status(), 409);
        assert_original_calendars(&pool, &sid).await;
    }
    let automatic: bool =
        sqlx::query_scalar("SELECT sync_new_calendars FROM caldav_sources WHERE id=?")
            .bind(&sid)
            .fetch_one(&pool)
            .await
            .unwrap();
    assert!(automatic);
}
