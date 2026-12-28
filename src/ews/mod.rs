//! Microsoft Exchange Web Services (EWS) calendar provider.
//!
//! Targets on-prem **Exchange 2019** and earlier (2016, 2013) which all speak
//! the same SOAP protocol at `<host>/EWS/Exchange.asmx`. The implementation
//! intentionally keeps surface area minimal: we discover calendar folders,
//! fetch / write events, and run delta sync — nothing more. Anything more
//! exotic (free/busy of other users, room booking, delegate access) belongs
//! in a follow-up PR.
//!
//! ## Authentication
//!
//! HTTP Basic over TLS. NTLM and Kerberos are common in on-prem environments
//! but require additional crates (`reqwest` does not natively negotiate
//! either). For now, admins should either enable Basic on a service mailbox
//! or place a reverse proxy in front that handles the negotiate handshake.
//! See `docs/ews.md` (planned) for setup details.
//!
//! ## Layout
//!
//! - `autodiscover` — POX Autodiscover lookup so users can configure a source
//!   with just an email address.
//! - `soap` — envelope wrapping, basic auth, response parsing helpers.
//! - `operations` — typed wrappers for FindFolder, FindItem, GetItem,
//!   CreateItem, DeleteItem, SyncFolderItems.
//! - `parse` — XML response decoders.
//! - `ical` — synthesise an iCalendar block from EWS structured fields, used
//!   when MIME content is unavailable.
//!
//! The public surface is [`EwsProvider`], which implements
//! [`crate::providers::CalendarProvider`].

pub mod autodiscover;
#[cfg(test)]
mod fixtures;
pub mod global;
pub mod ical;
pub mod operations;
pub mod parse;
pub mod soap;

use anyhow::Result;
use async_trait::async_trait;
use std::collections::HashMap;

use crate::providers::{CalendarProvider, DeltaResult, RawEvent, RemoteCalendar};

/// EWS-backed calendar provider. Constructed from the SOAP endpoint URL plus
/// credentials. Designed to be cheap to clone — no HTTP client cached on the
/// instance because each request rebuilds one with the appropriate timeout.
///
/// When `impersonate_email` is `Some`, every SOAP envelope carries a
/// `t:ExchangeImpersonation` header so requests execute as that mailbox. The
/// authenticating `username` must be a service account holding the
/// `ApplicationImpersonation` RBAC role. This powers the admin-controlled
/// "Global EWS" mode where a single service account fronts every user's
/// calendar without users entering any credentials themselves.
pub struct EwsProvider {
    endpoint: String,
    username: String,
    password: zeroize::Zeroizing<String>,
    impersonate_email: Option<String>,
}

impl EwsProvider {
    pub fn new(endpoint: &str, username: &str, password: &str) -> Self {
        Self {
            endpoint: endpoint.trim_end_matches('/').to_string(),
            username: username.to_string(),
            password: zeroize::Zeroizing::new(password.to_string()),
            impersonate_email: None,
        }
    }

    /// Build a provider that impersonates `mailbox_email`. The connecting
    /// account must hold the `ApplicationImpersonation` RBAC role on Exchange.
    pub fn with_impersonation(
        endpoint: &str,
        username: &str,
        password: &str,
        mailbox_email: &str,
    ) -> Self {
        Self {
            endpoint: endpoint.trim_end_matches('/').to_string(),
            username: username.to_string(),
            password: zeroize::Zeroizing::new(password.to_string()),
            impersonate_email: Some(mailbox_email.to_string()),
        }
    }

    fn impersonate(&self) -> Option<&str> {
        self.impersonate_email.as_deref()
    }

    /// Validate the URL the same way the CalDAV path does (HTTPS only,
    /// no SSRF-prone hostnames). Re-exported here so the source-add flow can
    /// validate before persisting.
    pub fn validate_url(url: &str) -> Result<()> {
        crate::caldav::validate_caldav_url(url)
    }
}

/// The EWS error codes that mean the folder is gone or does not take writes
/// from this account (#47): a retry gets the same answer.
const PERMANENT_WRITE_FAULTS: [&str; 2] = ["ErrorAccessDenied", "ErrorFolderNotFound"];

/// The fault code of an EWS write error when a retry will not change it.
pub(crate) fn permanent_write_fault(message: &str) -> Option<&'static str> {
    let fault = message.strip_prefix(soap::SOAP_FAULT_PREFIX)?;
    PERMANENT_WRITE_FAULTS
        .into_iter()
        .find(|code| fault.starts_with(code))
}

/// Mark an EWS write error as a permanent refusal when it is one.
fn permanent_if_refused(e: anyhow::Error) -> anyhow::Error {
    match permanent_write_fault(&e.root_cause().to_string()) {
        Some(code) => anyhow::Error::new(crate::providers::PermanentRefusal {
            summary: code.to_string(),
            message: format!("{e:#}"),
        }),
        None => e,
    }
}

#[async_trait]
impl CalendarProvider for EwsProvider {
    fn impersonation_target(&self) -> Option<(&str, &str)> {
        self.impersonate()
            .map(|email| (email, self.endpoint.as_str()))
    }

    async fn check_connection(&self) -> Result<bool> {
        operations::check_connection(
            &self.endpoint,
            &self.username,
            &self.password,
            self.impersonate(),
        )
        .await
    }

    async fn list_calendars(&self) -> Result<Vec<RemoteCalendar>> {
        let folders = operations::list_calendar_folders(
            &self.endpoint,
            &self.username,
            &self.password,
            self.impersonate(),
        )
        .await?;
        Ok(folders
            .into_iter()
            .map(|f| RemoteCalendar {
                id: f.id,
                display_name: f.display_name,
                color: None,
                change_marker: f.change_key,
                sync_state: None,
                read_only: false,
                shared: false,
            })
            .collect())
    }

    async fn fetch_events(&self, calendar_id: &str) -> Result<Vec<RawEvent>> {
        let items = operations::list_items(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            self.impersonate(),
        )
        .await?;
        Ok(synth_raw_events(items))
    }

    async fn fetch_events_since(
        &self,
        calendar_id: &str,
        since_utc: &str,
    ) -> Result<Vec<RawEvent>> {
        // CalendarView wants both endpoints; pick a generous upper bound far
        // enough out to cover every booking horizon calrs supports today.
        // The 2-year window matches what the slot picker exposes — anything
        // beyond that is going to be replaced by a fresh sync long before it
        // becomes relevant.
        let (start, end) = calendar_view_window(since_utc);
        let items = operations::list_all_items_in_window(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            start,
            end,
            self.impersonate(),
        )
        .await?;
        Ok(synth_raw_events(items))
    }

    async fn sync_delta(&self, calendar_id: &str, sync_state: Option<&str>) -> Result<DeltaResult> {
        // Cursor-seeding mode (see trait docs): the caller has already
        // populated the local cache via `fetch_events` and only wants a
        // starting cursor. EWS's `SyncFolderItems` without a state walks
        // the entire folder before returning one, which is prohibitively
        // costly on large mailboxes (and there's no smaller cursor-only
        // EWS call to swap in). For now, EWS sources rely on full fetches
        // via `fetch_events` — `stored_sync_state` stays `None` and every
        // sync re-fetches the folder. The follow-up is to swap in a
        // `CalendarView`-based incremental sync, see issue tracker.
        if sync_state.is_none() {
            return Ok(DeltaResult::default());
        }

        let delta = operations::sync_folder_items(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            sync_state,
            self.impersonate(),
        )
        .await?;

        // Real incremental sync: resolve added/changed items into iCal text.
        // We pull MIME so we get full RRULE / EXDATE fidelity.
        let ids: Vec<&str> = delta
            .added_or_changed
            .iter()
            .map(|(id, _uid)| id.as_str())
            .collect();
        let mime_pairs = if ids.is_empty() {
            Vec::new()
        } else {
            operations::get_items_mime(
                &self.endpoint,
                &self.username,
                &self.password,
                &ids,
                self.impersonate(),
            )
            .await?
        };
        // Index MIME by ItemId so the order matches.
        let mut mime_by_id: HashMap<String, String> = mime_pairs.into_iter().collect();

        let mut added_or_changed = Vec::with_capacity(delta.added_or_changed.len());
        for (id, _uid) in delta.added_or_changed {
            if let Some(ical) = mime_by_id.remove(&id) {
                added_or_changed.push(RawEvent {
                    remote_id: id,
                    ical,
                });
            }
        }

        // For deleted items, EWS gives us the ItemId; the iCalendar UID is
        // not surfaced in the Delete change. calrs's orphan sweep (driven
        // off the local `events` table) catches anything we miss here.
        let deleted_uids = delta.deleted_item_ids;

        Ok(DeltaResult {
            added_or_changed,
            deleted_uids,
            new_sync_state: delta.new_sync_state,
        })
    }

    async fn put_event(&self, calendar_id: &str, uid: &str, ics: &str) -> Result<()> {
        // EWS does not expose a true PUT-by-UID operation. The convention is
        // to look the UID up via FindItem, delete the existing entry (if
        // any), then create the new item.
        let existing = operations::find_items_by_uid(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            uid,
            self.impersonate(),
        )
        .await
        .unwrap_or_default();
        for item_id in &existing {
            if let Err(e) = operations::delete_item(
                &self.endpoint,
                &self.username,
                &self.password,
                item_id,
                self.impersonate(),
            )
            .await
            {
                tracing::warn!(uid = %uid, error = %e, "EWS could not delete prior copy before re-create; continuing");
            }
        }
        operations::create_item_from_ics(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            ics,
            self.impersonate(),
        )
        .await
        .map_err(permanent_if_refused)?;
        Ok(())
    }

    async fn delete_event(&self, calendar_id: &str, uid: &str) -> Result<()> {
        let existing = operations::find_items_by_uid(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            uid,
            self.impersonate(),
        )
        .await?;
        for item_id in &existing {
            operations::delete_item(
                &self.endpoint,
                &self.username,
                &self.password,
                item_id,
                self.impersonate(),
            )
            .await?;
        }
        Ok(())
    }

    async fn default_calendar(&self) -> Result<Option<String>> {
        operations::default_calendar_folder_id(
            &self.endpoint,
            &self.username,
            &self.password,
            self.impersonate(),
        )
        .await
    }

    async fn event_exists(&self, calendar_id: &str, uid: &str) -> Result<bool> {
        // Same lookup `put_event` and `delete_event` use to find a prior
        // copy, so a write it cannot see here would also be invisible to a
        // later cancellation.
        let found = operations::find_items_by_uid(
            &self.endpoint,
            &self.username,
            &self.password,
            calendar_id,
            uid,
            self.impersonate(),
        )
        .await?;
        Ok(!found.is_empty())
    }
}

/// Build a `RawEvent` for each item via [`ical::synth_vcalendar`].
///
/// We don't follow up with a MIME `GetItem` for recurring items: `CalendarView`
/// already expanded every occurrence in the requested window, and for those
/// virtual occurrence IDs Exchange frequently returns the metadata block
/// without `MimeContent` — which the parser then silently drops, losing the
/// entire series. Synthesising directly from the occurrence's own Start/End
/// keeps every one, and the `RECURRENCE-ID` emitted by `synth_vcalendar`
/// makes them addressable under their shared master UID.
fn synth_raw_events(items: Vec<parse::EwsCalendarItem>) -> Vec<RawEvent> {
    let mut out = Vec::with_capacity(items.len());
    for item in &items {
        if let Some(ics) = ical::synth_vcalendar(item) {
            out.push(RawEvent {
                remote_id: item.item_id.clone(),
                ical: ics,
            });
        }
    }
    out
}

/// Width of the sync's `CalendarView` window, from its start.
pub(crate) const SYNC_WINDOW_DAYS: i64 = 730;

/// The `CalendarView` window for a sync from `since_utc`: from there to
/// roughly two years later (the horizon over which calrs ever needs
/// free/busy data). An unparseable `since_utc` starts the window now.
fn calendar_view_window(
    since_utc: &str,
) -> (chrono::DateTime<chrono::Utc>, chrono::DateTime<chrono::Utc>) {
    use chrono::{DateTime, Duration, Utc};

    let start = DateTime::parse_from_rfc3339(since_utc)
        .map(|d| d.with_timezone(&Utc))
        .unwrap_or_else(|_| Utc::now());
    (start, start + Duration::days(SYNC_WINDOW_DAYS))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn calendar_view_window_extends_two_years() {
        let (start, end) = calendar_view_window("2026-05-06T00:00:00Z");
        assert_eq!(start.to_rfc3339(), "2026-05-06T00:00:00+00:00");
        assert_eq!(end.to_rfc3339(), "2028-05-05T00:00:00+00:00");
    }

    #[test]
    fn calendar_view_window_falls_back_for_garbage_input() {
        let (start, end) = calendar_view_window("not-a-date");
        assert!((chrono::Utc::now() - start).num_seconds().abs() < 60);
        assert_eq!(end - start, chrono::Duration::days(730));
    }

    #[test]
    fn ews_provider_trims_trailing_slash() {
        let p = EwsProvider::new("https://mail.example.com/EWS/Exchange.asmx/", "u", "p");
        assert_eq!(p.endpoint, "https://mail.example.com/EWS/Exchange.asmx");
    }

    // End-to-end probe against a real Exchange server. Ignored by default
    // because Exchange cannot be unit-tested; run explicitly with:
    //   EWS_URL=https://mail.example.com/EWS/Exchange.asmx \
    //   EWS_USER=alice@example.com \
    //   EWS_PASS=...                                       \
    //   cargo test ews_smoke -- --ignored --nocapture
    // Use EWS_EMAIL instead of EWS_URL to exercise autodiscover.
    #[tokio::test]
    #[ignore = "needs a real Exchange server; set EWS_URL/EWS_USER/EWS_PASS"]
    async fn ews_smoke() -> anyhow::Result<()> {
        let _ = tracing_subscriber::fmt()
            .with_env_filter(
                tracing_subscriber::EnvFilter::try_from_default_env()
                    .unwrap_or_else(|_| "calrs=debug,reqwest=info".into()),
            )
            .try_init();

        let url = std::env::var("EWS_URL").ok();
        let email = std::env::var("EWS_EMAIL").ok();
        let user = std::env::var("EWS_USER").expect("set EWS_USER");
        let pass = std::env::var("EWS_PASS").expect("set EWS_PASS");

        // --- 1. Resolve EWS endpoint -------------------------------------
        let endpoint = match url {
            Some(u) => {
                println!("[1] Using URL from EWS_URL: {}", u);
                u
            }
            None => {
                let email = email.expect("set EWS_URL or EWS_EMAIL for autodiscover");
                println!("[1] Running autodiscover for {}", email);
                autodiscover::discover_ews_url(&email, &pass).await?
            }
        };
        println!("    endpoint = {}", endpoint);

        let provider = EwsProvider::new(&endpoint, &user, &pass);

        // --- 2. check_connection -----------------------------------------
        print!("[2] check_connection()… ");
        match provider.check_connection().await {
            Ok(true) => println!("OK (calendar features advertised)"),
            Ok(false) => println!("connected, features uncertain"),
            Err(e) => {
                println!("FAILED: {:#}", e);
                return Err(e);
            }
        }

        // --- 3. list_calendars -------------------------------------------
        println!("[3] list_calendars()…");
        let calendars = provider.list_calendars().await?;
        println!("    {} calendar(s) discovered", calendars.len());
        for c in &calendars {
            println!(
                "    - {} (id={}…)",
                c.display_name.as_deref().unwrap_or("(unnamed)"),
                &c.id[..c.id.len().min(40)]
            );
        }
        if calendars.is_empty() {
            println!("    (no calendars — stopping here)");
            return Ok(());
        }

        // --- 4. fetch_events_since (last 7 days) -------------------------
        let target = &calendars[0];
        let since = (chrono::Utc::now() - chrono::Duration::days(7)).to_rfc3339();
        println!(
            "[4] fetch_events_since(target={}, since={})…",
            target.display_name.as_deref().unwrap_or(&target.id),
            since
        );
        let events = provider.fetch_events_since(&target.id, &since).await?;
        println!("    {} event(s) returned in the window", events.len());
        for ev in events.iter().take(3) {
            let preview = ev.ical.lines().take(8).collect::<Vec<_>>().join(" | ");
            println!("    - {}…", preview.chars().take(140).collect::<String>());
        }

        println!("\nSmoke test PASSED.");
        Ok(())
    }
}
