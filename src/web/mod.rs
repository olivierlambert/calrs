mod admin;
mod admin_stats;
mod api;
mod api_doc;
mod api_tokens;
mod availability;
mod booking;
mod booking_actions;
mod booking_commit;
mod booking_notes;
mod branding;
mod calendar_push;
pub mod captcha;
mod connected_apps;
mod dashboard;
mod directory;
mod event_types;
mod ews_admin;
mod format;
mod hosts;
mod invites;
mod landing;
mod leads;
mod listing;
mod mcp;
pub mod meeting;
mod microsoft;
mod notify;
mod overview_stats;
mod pending;
mod public_pages;
pub(crate) mod questions;
mod sources;
mod teams;
mod time_off;
mod webhook_pages;
pub(crate) mod webhooks;
mod week_start;
mod write_targets;
pub(crate) mod writeback;

use crate::booking_window::{
    day_end_in, day_start_in, horizon_last_date, parse_optional_date, slot_busy_window, today_in,
    BookingWindow, MAX_DAYS_AHEAD,
};
use crate::utils::{convert_event_to_tz, parse_ical_datetime};
use axum::extract::{DefaultBodyLimit, Form, Multipart, Path, Query, State};
use axum::http::HeaderMap;
use axum::response::Redirect;
use axum::response::{Html, IntoResponse, Response};
use axum::routing::{get, post};
use axum::Router;
use chrono::{
    Datelike, Duration, Local, NaiveDate, NaiveDateTime, NaiveTime, Offset, TimeZone, Timelike, Utc,
};
use chrono_tz::{OffsetName, Tz};
use listing::PageParams;
use minijinja::{context, Environment};
use serde::Deserialize;
use sqlx::SqlitePool;
use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::Arc;
use subtle::ConstantTimeEq;
use tokio::sync::Mutex;
use tower_http::set_header::SetResponseHeaderLayer;
use tower_http::trace::TraceLayer;
use week_start::{WeekStart, WeekStartSetting};

use admin::*;
pub(crate) use availability::expand_recurring_into_busy;
use availability::*;
use booking::*;
use booking_actions::*;
use booking_commit::{finish_on_disconnect, BookingCommit};
pub(crate) use booking_notes::host_notes_for_reader;
use booking_notes::*;
use branding::*;
pub(crate) use calendar_push::resource_delete_booking;
use calendar_push::*;
pub(crate) use calendar_push::{
    booking_additional_attendees, booking_attendee_languages, booking_guest_input,
    booking_ics_sequence, with_invite_holders, GuestInput,
};
pub(crate) use calendar_push::{caldav_delete_booking, claimant_delete_booking};
use dashboard::*;
use directory::*;
use event_types::*;
use format::*;
pub(crate) use hosts::booking_host_identity;
use hosts::*;
use invites::*;
use landing::*;
pub use leads::run_lead_purge_loop;
use leads::{
    admin_ctx as lead_admin_ctx, admin_update_lead_capture, admin_update_legal_mentions,
    apply_toggle as apply_lead_capture_toggle, dashboard_leads, form_ctx as lead_form_ctx,
    lead_archive, lead_badge, lead_capture_record, lead_delete, lead_delete_all, lead_export,
    lead_set_contacted, lead_unarchive, page_ctx as lead_page_ctx,
};
use microsoft::*;
pub use notify::drain_emails;
pub use notify::run_reminder_loop;
pub(crate) use notify::spawn_emails;
use notify::*;
use pending::*;
use public_pages::*;
use sources::*;
use teams::*;
use time_off::*;
use webhook_pages::*;
pub use webhooks::run_webhook_loop;
use write_targets::*;

/// Simple per-IP rate limiter for login attempts.
/// Tracks (attempt_count, window_start) per IP.
pub struct RateLimiter {
    state: Mutex<RateLimiterState>,
    max_attempts: u32,
    window: std::time::Duration,
}

struct RateLimiterState {
    attempts: HashMap<String, (u32, std::time::Instant)>,
    last_sweep: std::time::Instant,
}

impl RateLimiter {
    pub fn new(max_attempts: u32, window_secs: u64) -> Self {
        Self {
            state: Mutex::new(RateLimiterState {
                attempts: HashMap::new(),
                last_sweep: std::time::Instant::now(),
            }),
            max_attempts,
            window: std::time::Duration::from_secs(window_secs),
        }
    }

    /// Returns true if the request should be rejected (rate limited).
    pub async fn check_limited(&self, key: &str) -> bool {
        let mut state = self.state.lock().await;
        let now = std::time::Instant::now();

        // Evict entries whose window has elapsed. Bounded by "at most once per
        // window" so the work is amortized; without this the HashMap would
        // grow without bound under traffic from many distinct IPs.
        if now.duration_since(state.last_sweep) >= self.window {
            let window = self.window;
            state
                .attempts
                .retain(|_, (_, start)| now.duration_since(*start) <= window);
            state.last_sweep = now;
        }

        if let Some((count, start)) = state.attempts.get_mut(key) {
            if now.duration_since(*start) > self.window {
                // Window expired, reset
                *count = 1;
                *start = now;
                false
            } else if *count >= self.max_attempts {
                true
            } else {
                *count += 1;
                false
            }
        } else {
            state.attempts.insert(key.to_string(), (1, now));
            false
        }
    }
}

/// Per-key rate limiter whose counters are also kept in SQLite
/// (`rate_limit_counters`), so a restart does not hand every address a
/// fresh budget (#85, FINDING-10). Same rule as [`RateLimiter`]: a key's
/// window opens at its first request and admits `max_attempts` requests
/// until it closes (or the clock goes back past its start).
///
/// The decision is made in memory, under a lock held for no await. Only a
/// request under budget writes its new count through to the database, so a
/// flood of refused requests never touches SQLite's single writer. A failed
/// write is logged and the in-memory decision stands. [`Self::load`] reads
/// the open windows back at startup; [`prune_rate_limit_counters`] deletes
/// closed ones every few minutes.
pub struct PersistentRateLimiter {
    pool: SqlitePool,
    bucket: &'static str,
    max_attempts: u32,
    window_secs: i64,
    state: std::sync::Mutex<PersistentLimiterState>,
}

struct PersistentLimiterState {
    /// key to (count, window start in unix seconds)
    counts: HashMap<String, (u32, i64)>,
    last_sweep: i64,
}

impl PersistentRateLimiter {
    /// A limiter with the counts of `bucket` whose window is still open at
    /// `now`.
    pub async fn load(
        pool: SqlitePool,
        bucket: &'static str,
        max_attempts: u32,
        window_secs: i64,
    ) -> Self {
        Self::load_at(
            pool,
            bucket,
            max_attempts,
            window_secs,
            Utc::now().timestamp(),
        )
        .await
    }

    pub(crate) async fn load_at(
        pool: SqlitePool,
        bucket: &'static str,
        max_attempts: u32,
        window_secs: i64,
        now: i64,
    ) -> Self {
        let rows: Vec<(String, i64, i64)> = sqlx::query_as(
            "SELECT key, count, window_start FROM rate_limit_counters
             WHERE bucket = ? AND window_start <= ? AND window_start >= ?",
        )
        .bind(bucket)
        .bind(now)
        .bind(now - window_secs)
        .fetch_all(&pool)
        .await
        .unwrap_or_else(|e| {
            tracing::warn!(bucket, error = %e, "rate limit counters not reloaded");
            Vec::new()
        });
        let counts = rows
            .into_iter()
            .map(|(key, count, start)| {
                let count = u32::try_from(count.max(0)).unwrap_or(u32::MAX);
                (key, (count.min(max_attempts), start))
            })
            .collect();
        Self {
            pool,
            bucket,
            max_attempts,
            window_secs,
            state: std::sync::Mutex::new(PersistentLimiterState {
                counts,
                last_sweep: now,
            }),
        }
    }

    /// Returns true if the request should be rejected (rate limited).
    pub async fn check_limited(&self, key: &str) -> bool {
        self.check_limited_at(key, Utc::now().timestamp()).await
    }

    pub(crate) async fn check_limited_at(&self, key: &str, now: i64) -> bool {
        let window = self.window_secs;
        let closed = |start: i64| now < start || now - start > window;
        let (count, start) = {
            let mut state = match self.state.lock() {
                Ok(state) => state,
                Err(poisoned) => poisoned.into_inner(),
            };
            if closed(state.last_sweep) || now - state.last_sweep >= window {
                state.counts.retain(|_, (_, start)| !closed(*start));
                state.last_sweep = now;
            }
            let entry = state.counts.entry(key.to_string()).or_insert((0, now));
            if closed(entry.1) {
                *entry = (0, now);
            }
            if entry.0 >= self.max_attempts {
                return true;
            }
            entry.0 += 1;
            *entry
        };
        // Write-through. Two requests can finish their writes out of order:
        // within a window the larger count wins.
        if let Err(e) = sqlx::query(
            "INSERT INTO rate_limit_counters (bucket, key, window_start, expires_at, count)
             VALUES (?, ?, ?, ?, ?)
             ON CONFLICT(bucket, key) DO UPDATE SET
                 count = CASE WHEN window_start = excluded.window_start
                              THEN MAX(count, excluded.count) ELSE excluded.count END,
                 window_start = excluded.window_start,
                 expires_at = excluded.expires_at",
        )
        .bind(self.bucket)
        .bind(key)
        .bind(start)
        .bind(start + window)
        .bind(i64::from(count))
        .execute(&self.pool)
        .await
        {
            tracing::warn!(bucket = self.bucket, error = %e, "rate limit counter not persisted");
        }
        false
    }
}

/// Deletes the persistent rate limit counters whose window closed before
/// `now` (unix seconds). Called every five minutes from the reminder loop.
pub(crate) async fn prune_rate_limit_counters(
    pool: &SqlitePool,
    now: i64,
) -> Result<u64, sqlx::Error> {
    sqlx::query("DELETE FROM rate_limit_counters WHERE expires_at < ? OR window_start > ?")
        .bind(now)
        .bind(now)
        .execute(pool)
        .await
        .map(|r| r.rows_affected())
}

pub struct AppState {
    pub pool: SqlitePool,
    pub templates: Environment<'static>,
    pub login_limiter: RateLimiter,
    /// Booking POSTs, per client address (10 per 5 minutes). Persisted in
    /// SQLite so a restart does not reset it.
    pub booking_limiter: PersistentRateLimiter,
    /// MCP `create_invite_link` calls, per user (10 per 5 minutes).
    pub mcp_invite_limiter: PersistentRateLimiter,
    /// "Send test" on the webhooks page, per user (#168).
    pub webhook_test_limiter: RateLimiter,
    /// OAuth authorizations, token exchanges and revocations, per client
    /// address (`oauth::rate_limit`).
    pub oauth_limiter: RateLimiter,
    /// OAuth client registrations, per client address.
    pub oauth_register_limiter: RateLimiter,
    /// MCP tool calls, per user (`mcp::handle`).
    pub mcp_limiter: RateLimiter,
    /// Other MCP requests (initialize, ping, tools/list), per user.
    pub mcp_request_limiter: RateLimiter,
    /// REST API requests, per token (`api::authenticate`).
    pub api_limiter: RateLimiter,
    /// REST API slot reads and writes, per user (`api::heavy_limit`).
    pub api_heavy_limiter: RateLimiter,
    /// Personal access tokens just created, waiting to be shown once on the
    /// page the creation redirects to (`api_tokens`): flash id to
    /// (user id, secret, created).
    pub(crate) api_token_flash:
        std::sync::Mutex<HashMap<String, (String, String, std::time::Instant)>>,
    /// Per-IP limit on the public lead-capture endpoint. Looser than the
    /// booking limiter: a guest types many keystrokes in one session.
    pub lead_capture_limiter: RateLimiter,
    pub data_dir: PathBuf,
    /// Wiped from memory when the state is dropped (#85, FINDING-14).
    pub secret_key: crate::crypto::SecretKey,
    pub theme_css: tokio::sync::RwLock<String>,
    pub company_link: tokio::sync::RwLock<Option<String>>,
    pub captcha_config: tokio::sync::RwLock<Option<captcha::CaptchaConfig>>,
    /// Global EWS impersonation: when `Some`, every user has a managed source
    /// row that the sync loop drives with the SOAP `ExchangeImpersonation`
    /// header. Reloaded when the admin saves changes.
    pub ews_global: tokio::sync::RwLock<Option<crate::ews::global::EwsGlobalConfig>>,
    /// Org-wide meeting provider config (Jitsi + webhook). Cached so guest
    /// slot/booking pages don't hit `auth_config` on every render. Rebuilt
    /// when the admin saves changes.
    pub meeting_config: tokio::sync::RwLock<meeting::MeetingConfig>,
    /// CSP for booking form pages: relaxed with captcha origins when captcha
    /// is enabled, identical to `csp_baseline` otherwise. Rebuilt on admin save.
    pub csp: tokio::sync::RwLock<String>,
    /// Strict baseline CSP served on every non-booking page regardless of
    /// captcha configuration.
    pub csp_baseline: String,
    /// German-speaking visitors are addressed as "Sie" (`de-formal`) rather
    /// than "du" (`auth_config.german_formal`). Applied to each request by
    /// `german_formal_middleware`; updated on admin save.
    pub german_formal: std::sync::atomic::AtomicBool,
    /// The admin overview's booking-wide figures, kept for a minute on
    /// instances where they are slow to compute (#343).
    pub(crate) admin_figures: admin_stats::FiguresCache,
}

// --- CSRF protection (double-submit cookie pattern) ---

/// Generate a random CSRF token using UUID v4.
pub fn generate_csrf_token() -> String {
    uuid::Uuid::new_v4().to_string()
}

/// Cookie name for the CSRF token. The `__Host-` prefix forces the browser to
/// enforce Secure, Path=/, and no Domain, so the token cannot be overwritten
/// by a sibling subdomain.
pub const CSRF_COOKIE_NAME: &str = "__Host-calrs_csrf";

/// Build the Set-Cookie header value for a CSRF token.
///
/// `HttpOnly` is intentionally omitted, the double-submit pattern needs the
/// client JS in `base.html` to read the cookie and inject it into the form.
/// `Secure` is set so the token never leaks over plaintext HTTP; modern
/// browsers still honour `Secure` cookies on localhost for dev over HTTP.
///
/// `cross_site=true` switches the cookie to `SameSite=None` so the booking
/// page can read it from inside a third-party iframe (the embed flow). The
/// double-submit token-vs-cookie comparison still defends against CSRF — we
/// never relied on SameSite for that. Browsers blocking all third-party
/// cookies (Safari ITP, Chrome with 3P cookies disabled) still won't deliver
/// it; that's an upstream-platform limitation outside our control.
pub fn csrf_cookie_value(token: &str) -> String {
    csrf_cookie_value_for(token, false)
}

pub fn csrf_cookie_value_for(token: &str, cross_site: bool) -> String {
    let same_site = if cross_site { "None" } else { "Lax" };
    // In the cross-site (embed) case also mark the cookie `Partitioned` (CHIPS).
    // Browsers that block unpartitioned third-party cookies (Safari 18.4+,
    // Firefox 131+, Chrome with 3P cookies disabled) will then still deliver it
    // inside the embed iframe, so the double-submit CSRF check keeps working.
    // `Partitioned` requires `Secure` + `Path=/`, both already set, and is
    // compatible with the `__Host-` prefix.
    let partitioned = if cross_site { "; Partitioned" } else { "" };
    format!(
        "{}={}; Path=/; Secure; SameSite={}; Max-Age=86400{}",
        CSRF_COOKIE_NAME, token, same_site, partitioned
    )
}

/// Extract the CSRF cookie value from request headers.
pub fn csrf_token_from_headers(headers: &HeaderMap) -> Option<String> {
    let prefix = format!("{}=", CSRF_COOKIE_NAME);
    headers
        .get_all(axum::http::header::COOKIE)
        .iter()
        .filter_map(|v| v.to_str().ok())
        .flat_map(|s| s.split(';'))
        .find_map(|part| {
            let part = part.trim();
            part.strip_prefix(&prefix).map(|v| v.to_string())
        })
}

/// Verify that the CSRF form field matches the cookie value.
///
/// The two tokens are compared with `subtle::ConstantTimeEq` to avoid leaking
/// any partial-match timing information that could otherwise be used to
/// recover a valid token byte by byte.
#[allow(clippy::result_large_err)]
pub fn verify_csrf_token(
    headers: &HeaderMap,
    form_token: &Option<String>,
) -> Result<(), axum::response::Response> {
    let cookie_token = csrf_token_from_headers(headers);
    let valid = match (cookie_token.as_deref(), form_token.as_deref()) {
        (Some(cookie), Some(form)) if !cookie.is_empty() => {
            bool::from(cookie.as_bytes().ct_eq(form.as_bytes()))
        }
        _ => false,
    };
    if valid {
        Ok(())
    } else {
        Err((
            axum::http::StatusCode::FORBIDDEN,
            Html("403 Forbidden: CSRF token mismatch".to_string()),
        )
            .into_response())
    }
}

// --- Error sanitization helpers ---
//
// Internal errors (template render failures, DB errors, OIDC token-exchange
// errors) used to be `format!`'d straight into the HTTP response body. The
// detail leaks internal layout (template paths, schema hints, IdP URLs and
// occasionally token contents) to anyone who can trigger the path. These
// helpers funnel the detail to the structured log instead and return a
// generic message to the user.

/// Internal-error response (500). Use for any server-side failure on a path
/// where the user cannot fix the cause themselves.
pub(crate) fn internal_error_response<E: std::fmt::Display + ?Sized>(
    context: &str,
    error: &E,
) -> Response {
    tracing::error!(error = %error, context = %context, "internal error");
    (
        axum::http::StatusCode::INTERNAL_SERVER_ERROR,
        Html("An internal error occurred. Please try again.".to_string()),
    )
        .into_response()
}

/// Same as `internal_error_response` but yields `Html<String>` so it can be
/// returned from helper functions whose signature is `Html<String>` (these
/// are then themselves wrapped via `.into_response()` at the call site).
pub(crate) fn internal_error_html<E: std::fmt::Display + ?Sized>(
    context: &str,
    error: &E,
) -> Html<String> {
    tracing::error!(error = %error, context = %context, "internal error");
    Html("An internal error occurred. Please try again.".to_string())
}

/// Same as `internal_error_response` but yields a plain `String` for sites
/// that compose the response inline, e.g. as a fallback template body via
/// `unwrap_or_else`.
pub(crate) fn internal_error_body<E: std::fmt::Display + ?Sized>(
    context: &str,
    error: &E,
) -> String {
    tracing::error!(error = %error, context = %context, "internal error");
    "An internal error occurred. Please try again.".to_string()
}

/// OIDC-flow failure response. Rendered to the user when the auth handshake
/// breaks down (token exchange, ID token verification, configuration). The
/// underlying error from `openidconnect` can include the IdP's response
/// body, token endpoint URL, or token contents, so it never reaches the
/// client.
pub(crate) fn oidc_error_response<E: std::fmt::Display + ?Sized>(
    context: &str,
    error: &E,
) -> Response {
    tracing::error!(error = %error, context = %context, "oidc auth failure");
    oidc_failure_response()
}

/// Same as `oidc_error_response`, for a `std::error::Error`: also logs the
/// `source()` chain as `cause`. `oauth2` errors keep the useful part there
/// (a token response that fails to parse displays only as "Failed to parse
/// server response"), so logging `Display` alone hides the reason (#264).
/// Only for errors whose sources cannot carry token material; the token
/// exchange's parse failure is logged by its own path in `auth.rs`.
pub(crate) fn oidc_error_response_with_source(
    context: &str,
    error: &(dyn std::error::Error + 'static),
) -> Response {
    tracing::error!(
        error = %error,
        cause = %error_source_chain(error),
        context = %context,
        "oidc auth failure"
    );
    oidc_failure_response()
}

/// The `source()` chain of `error`, outermost first, joined with ": ".
/// Empty when the error has no source.
pub(crate) fn error_source_chain(error: &(dyn std::error::Error + 'static)) -> String {
    let mut parts = Vec::new();
    let mut current = error.source();
    while let Some(e) = current {
        parts.push(e.to_string());
        current = e.source();
    }
    parts.join(": ")
}

/// The generic OIDC failure response, for a caller that already logged the
/// detail itself.
pub(crate) fn oidc_failure_response() -> Response {
    (
        axum::http::StatusCode::INTERNAL_SERVER_ERROR,
        Html("Authentication failed. Please try again or contact your administrator.".to_string()),
    )
        .into_response()
}

/// The client address of a request, from the TCP peer and, when the peer
/// is a trusted proxy, `X-Forwarded-For` (`crate::trusted_proxies`).
///
/// Trust model:
///
/// - **Behind a reverse proxy** on a trusted address (by default loopback,
///   private, unique local and link-local ranges, so a proxy on the same
///   host or Docker network; `CALRS_TRUSTED_PROXIES` or the admin System
///   settings to change it), `X-Forwarded-For` is read right to left past
///   the trusted hops; the first address that is not one is the client.
///   Everything to its left is whatever the client sent.
/// - **Directly exposed**, the TCP peer is not trusted: it is the client,
///   and any `X-Forwarded-For` it sends is ignored, so it cannot claim a
///   fresh address per request.
/// - A trusted peer that sends no header is itself the address, shared by
///   every client behind it.
///
/// The peer comes from [`peer_addr_middleware`] (axum `ConnectInfo`;
/// `calrs serve` serves with `into_make_service_with_connect_info`). With
/// no peer the header is ignored and the address is unknown (logged once).
/// Neither `X-Real-IP` nor `Forwarded` (RFC 7239) is honoured.
pub fn client_address(headers: &HeaderMap) -> crate::trusted_proxies::ClientAddress {
    let peer = headers
        .get(PEER_ADDR_HEADER)
        .and_then(|v| v.to_str().ok())
        .and_then(|v| v.parse::<std::net::IpAddr>().ok());
    if peer.is_none() {
        static WARNED: std::sync::Once = std::sync::Once::new();
        WARNED.call_once(|| {
            tracing::warn!(
                "no peer address on a request: the router is not served with connection \
                 info, so X-Forwarded-For is ignored and every client shares one rate limit"
            );
        });
    }
    // Every line, in order: HAProxy appends a line of its own rather than
    // extending the one the client sent.
    let lines: Vec<&[u8]> = headers
        .get_all("x-forwarded-for")
        .iter()
        .map(|v| v.as_bytes())
        .collect();
    crate::trusted_proxies::client_address(peer, &lines, &crate::trusted_proxies::current())
}

/// The rate-limit identity of a request's client ([`client_address`]): the
/// address, with IPv6 grouped by /64 (`trusted_proxies::rate_key`), or
/// `"unknown"`. Every per-address limiter keys on this.
pub fn client_ip_for_rate_limit(headers: &HeaderMap) -> String {
    crate::trusted_proxies::rate_key(client_address(headers).ip())
}

/// Internal request header carrying the TCP peer address to
/// [`client_address`]. Set only by [`peer_addr_middleware`],
/// which first removes any copy the client sent.
pub const PEER_ADDR_HEADER: &str = "x-calrs-peer-addr";

/// Records the TCP peer address (axum `ConnectInfo`) as
/// [`PEER_ADDR_HEADER`], so the limiters, which read only headers, know who
/// they are talking to. A client-sent copy of the
/// header is always dropped, so only the socket decides.
async fn peer_addr_middleware(
    mut request: axum::extract::Request,
    next: axum::middleware::Next,
) -> axum::response::Response {
    // `MockConnectInfo` is how tests give a router without a socket a peer.
    let peer = request
        .extensions()
        .get::<axum::extract::ConnectInfo<std::net::SocketAddr>>()
        .map(|info| info.0)
        .or_else(|| {
            request
                .extensions()
                .get::<axum::extract::connect_info::MockConnectInfo<std::net::SocketAddr>>()
                .map(|mock| mock.0)
        })
        .map(|addr| addr.ip().to_string());
    let headers = request.headers_mut();
    headers.remove(PEER_ADDR_HEADER);
    if let Some(value) = peer.and_then(|ip| axum::http::HeaderValue::from_str(&ip).ok()) {
        headers.insert(PEER_ADDR_HEADER, value);
    }
    next.run(request).await
}

/// Form struct for POST endpoints that only need CSRF validation.
#[derive(Deserialize)]
struct CsrfForm {
    _csrf: Option<String>,
}

/// Query struct for CSRF validation on multipart endpoints.
#[derive(Deserialize)]
struct CsrfQuery {
    _csrf: Option<String>,
}

async fn get_company_link(pool: &SqlitePool) -> Option<String> {
    sqlx::query_scalar::<_, Option<String>>(
        "SELECT company_link FROM auth_config WHERE id = 'singleton'",
    )
    .fetch_optional(pool)
    .await
    .ok()
    .flatten()
    .flatten()
    .filter(|s| !s.is_empty())
    // Defense in depth: even if a bad value reached the DB (legacy data,
    // manual edit), refuse to render anything but http(s). The admin
    // update handler is the primary gate; this is the backstop.
    .filter(|s| is_safe_company_link(s))
}

/// Wrap an HTML render in a response. When `embed=1`, override the global
/// `X-Frame-Options: SAMEORIGIN` so legacy browsers don't refuse the iframe.
/// The matching `frame-ancestors *` CSP override is added by `csp_middleware`
/// — that keeps the CSP composition (captcha allowances + embed framing) in
/// one place. Modern browsers honour CSP's frame-ancestors over the legacy
/// header per CSP Level 2.
fn html_response(body: String, embed: &EmbedParams) -> Response {
    let mut resp = Html(body).into_response();
    if embed.is_embedded() {
        // `ALLOWALL` is non-standard; modern browsers ignore it once CSP
        // frame-ancestors is set, but it prevents the global SAMEORIGIN
        // layer from re-asserting itself for browsers that don't speak CSP.
        resp.headers_mut().insert(
            axum::http::header::X_FRAME_OPTIONS,
            axum::http::HeaderValue::from_static("ALLOWALL"),
        );
    }
    resp
}

/// Middleware that ensures a CSRF cookie is set on every response.
///
/// When the request URL carries `embed=1`, the cookie is issued with
/// `SameSite=None; Secure` so the booking flow inside a third-party iframe
/// can read its own cookie. Outside the embed flow, the strict `SameSite=Lax`
/// default applies.
async fn csrf_cookie_middleware(
    headers: HeaderMap,
    request: axum::extract::Request,
    next: axum::middleware::Next,
) -> axum::response::Response {
    let cross_site_cookie =
        is_embedded_booking_request(request.uri().path(), request.uri().query());
    // The REST API is Bearer-only and never reads cookies: no CSRF cookie
    // for its answers.
    let api = request.uri().path() == "/api/v1" || request.uri().path().starts_with("/api/v1/");
    let mut response = next.run(request).await;
    if api {
        return response;
    }

    // Handlers rendering an explicit CSRF field may already issue its cookie.
    // Do not replace it with a different token on a first visit.
    let csrf_cookie_prefix = format!("{CSRF_COOKIE_NAME}=");
    let response_sets_csrf = response
        .headers()
        .get_all("set-cookie")
        .iter()
        .any(|value| {
            value
                .to_str()
                .is_ok_and(|cookie| cookie.starts_with(&csrf_cookie_prefix))
        });
    if csrf_token_from_headers(&headers).is_none() && !response_sets_csrf {
        let token = generate_csrf_token();
        if let Ok(cookie_val) = csrf_cookie_value_for(&token, cross_site_cookie).parse() {
            response
                .headers_mut()
                .append(axum::http::header::SET_COOKIE, cookie_val);
        }
    }

    response
}

/// Detects the `embed=1` (or `embed=true`) query param without pulling in a
/// full URL parser. Tolerates extra params and arbitrary parameter order.
fn is_embed_request(query: Option<&str>) -> bool {
    let Some(q) = query else { return false };
    q.split('&').any(|pair| {
        let (k, v) = pair.split_once('=').unwrap_or((pair, ""));
        k == "embed" && (v == "1" || v == "true")
    })
}

/// Public booking surfaces that may legitimately be loaded inside a
/// third-party iframe.
///
/// SECURITY: this gates BOTH the relaxed `frame-ancestors *` CSP swap and the
/// `SameSite=None` CSRF cookie. It must never match authenticated or sensitive
/// surfaces (`/auth/...`, `/dashboard/...`, asset routes), otherwise those
/// pages become frameable by any site — e.g. `/auth/login?embed=1` would be a
/// fully functional login form inside an attacker's iframe (clickjacking /
/// login CSRF). The embed=1 flag alone is NOT sufficient; the path must also
/// be a booking surface.
fn is_embeddable_path(path: &str) -> bool {
    // Modern user/team booking routes (allowlist).
    if path == "/u"
        || path.starts_with("/u/")
        || path == "/team"
        || path.starts_with("/team/")
        || path == "/g"
        || path.starts_with("/g/")
    {
        return true;
    }
    // Legacy single-user booking pages: only `/{slug}` and `/{slug}/book`.
    // Everything is a single top-level segment, so reject any path whose first
    // segment is a reserved (non-booking) route. New reserved top-level routes
    // must be added to RESERVED below to stay out of the embed surface.
    let trimmed = path.trim_start_matches('/');
    if trimmed.is_empty() {
        return false;
    }
    let mut segs = trimmed.split('/');
    let first = segs.next().unwrap_or("");
    let rest: Vec<&str> = segs.collect();
    let shape_ok = rest.is_empty() || (rest.len() == 1 && rest[0] == "book");
    if !shape_ok {
        return false;
    }
    const RESERVED: &[&str] = &[
        "auth",
        "dashboard",
        "avatar",
        "team-avatar",
        "logo",
        "favicon",
        "favicon.ico",
        "accent.css",
        "brand-logo",
        "embed.js",
        "fonts",
        "t",
        "booking",
        "u",
        "team",
        "g",
    ];
    !RESERVED.contains(&first)
}

/// True when the request is both flagged `embed=1` and targets an embeddable
/// booking surface. This is the single gate for embed-mode behavior changes.
fn is_embedded_booking_request(path: &str, query: Option<&str>) -> bool {
    is_embed_request(query) && is_embeddable_path(path)
}

fn build_csp(captcha: &Option<captcha::CaptchaConfig>) -> String {
    let (wasm_eval, worker_src, script_extra, connect_extra) = match captcha.as_ref() {
        Some(c) => {
            let widget_origin = c.widget_script_origin();
            let instance_origin = c.instance_origin();
            // A custom WASM URL is fetched by the widget, so its origin joins
            // connect-src (and only connect-src: it is never a script).
            let wasm_origin = c
                .wasm_origin()
                .filter(|o| *o != widget_origin && *o != instance_origin)
                .map(|o| format!(" {o}"))
                .unwrap_or_default();
            (
                " 'wasm-unsafe-eval'",
                "worker-src blob:; ",
                format!(" {}", widget_origin),
                format!(" {} {}{}", instance_origin, widget_origin, wasm_origin),
            )
        }
        None => ("", "", String::new(), String::new()),
    };
    format!(
        "default-src 'self'; img-src 'self' data:; \
         style-src 'self' 'unsafe-inline'; \
         script-src 'self' 'unsafe-inline'{}{}; \
         {}connect-src 'self'{}; \
         object-src 'none'; base-uri 'self'; frame-ancestors 'self'",
        wasm_eval, script_extra, worker_src, connect_extra
    )
}

/// Booking form pages (`…/book`) are the only pages that embed the captcha
/// widget, so they are the only ones that get the relaxed CSP when captcha is
/// enabled. Every other page keeps the strict baseline policy.
fn is_booking_form_path(path: &str) -> bool {
    path.ends_with("/book")
}

/// Load `auth_config.german_formal`; off when unset or unreadable.
pub(crate) async fn load_german_formal(pool: &SqlitePool) -> bool {
    sqlx::query_scalar::<_, i64>("SELECT german_formal FROM auth_config WHERE id = 'singleton'")
        .fetch_optional(pool)
        .await
        .ok()
        .flatten()
        .is_some_and(|v| v != 0)
}

/// Tell `i18n::detect_from_headers` whether a browser asking for German gets
/// the formal register. The marker header is internal: a copy sent by the
/// client is always removed first, so only the instance setting decides.
async fn german_formal_middleware(
    State(state): State<Arc<AppState>>,
    mut request: axum::extract::Request,
    next: axum::middleware::Next,
) -> axum::response::Response {
    let headers = request.headers_mut();
    headers.remove(crate::i18n::GERMAN_FORMAL_HEADER);
    if state
        .german_formal
        .load(std::sync::atomic::Ordering::Relaxed)
    {
        headers.insert(
            crate::i18n::GERMAN_FORMAL_HEADER,
            axum::http::HeaderValue::from_static("1"),
        );
    }
    next.run(request).await
}

async fn csp_middleware(
    State(state): State<Arc<AppState>>,
    request: axum::extract::Request,
    next: axum::middleware::Next,
) -> axum::response::Response {
    let booking_page = is_booking_form_path(request.uri().path());
    let embed_mode = is_embedded_booking_request(request.uri().path(), request.uri().query());
    let mut response = next.run(request).await;
    if !response
        .headers()
        .contains_key(axum::http::header::CONTENT_SECURITY_POLICY)
    {
        let strict = if booking_page {
            state.csp.read().await.clone()
        } else {
            state.csp_baseline.clone()
        };
        // In embed mode, swap the default `frame-ancestors 'self'` for `*` so
        // the page can be loaded inside a third-party iframe. The replacement
        // is safe because `build_csp` is the sole producer of the strict CSP
        // string and always uses that exact directive.
        let csp = if embed_mode {
            strict.replace("frame-ancestors 'self'", "frame-ancestors *")
        } else {
            strict
        };
        if let Ok(val) = axum::http::HeaderValue::from_str(&csp) {
            response
                .headers_mut()
                .insert(axum::http::header::CONTENT_SECURITY_POLICY, val);
        }
    }
    response
}

pub async fn create_router(
    pool: SqlitePool,
    data_dir: PathBuf,
    secret_key: impl Into<crate::crypto::SecretKey>,
) -> Router {
    let secret_key: crate::crypto::SecretKey = secret_key.into();
    let mut env = Environment::new();
    env.set_undefined_behavior(minijinja::UndefinedBehavior::Lenient);
    env.set_loader(minijinja::path_loader("templates"));
    crate::i18n::register(&mut env);
    register_company_logo(&mut env, data_dir.clone());

    // Populate the process-global runtime-settings cache (base URL, private-host
    // allowlist) so synchronous readers and email/link builders see DB values.
    crate::settings::load_from_db(&pool).await;

    let initial_theme_css = build_theme_css(&pool).await;
    let initial_company_link = get_company_link(&pool).await;
    let initial_captcha = captcha::load_captcha_config(&pool, &secret_key).await;
    let initial_ews_global = crate::ews::global::load_ews_global_config(&pool, &secret_key).await;
    let initial_meeting = meeting::load_config(&pool, &secret_key).await;
    let initial_csp = build_csp(&initial_captcha);
    let initial_german_formal = load_german_formal(&pool).await;

    // 10 booking POSTs per IP per 5 minutes, counted in SQLite.
    let booking_limiter = PersistentRateLimiter::load(pool.clone(), "booking", 10, 300).await;
    // MCP invite links, per user: a bucket of its own, so no client address
    // can ever be mistaken for a user's key.
    let mcp_invite_limiter = PersistentRateLimiter::load(pool.clone(), "mcp-invite", 10, 300).await;

    let state = Arc::new(AppState {
        pool,
        templates: env,
        // 10 login attempts per IP per 15 minutes
        login_limiter: RateLimiter::new(10, 900),
        booking_limiter,
        mcp_invite_limiter,
        webhook_test_limiter: RateLimiter::new(10, 600),
        oauth_limiter: RateLimiter::new(60, 300),
        oauth_register_limiter: RateLimiter::new(30, 900),
        mcp_limiter: RateLimiter::new(120, 60),
        mcp_request_limiter: RateLimiter::new(600, 60),
        api_limiter: RateLimiter::new(300, 60),
        api_heavy_limiter: RateLimiter::new(60, 300),
        api_token_flash: std::sync::Mutex::new(HashMap::new()),
        lead_capture_limiter: RateLimiter::new(crate::leads::limits::MAX_REQUESTS_PER_MINUTE, 60),
        secret_key,
        data_dir,
        theme_css: tokio::sync::RwLock::new(initial_theme_css),
        company_link: tokio::sync::RwLock::new(initial_company_link),
        captcha_config: tokio::sync::RwLock::new(initial_captcha),
        ews_global: tokio::sync::RwLock::new(initial_ews_global),
        meeting_config: tokio::sync::RwLock::new(initial_meeting),
        csp: tokio::sync::RwLock::new(initial_csp),
        csp_baseline: build_csp(&None),
        german_formal: std::sync::atomic::AtomicBool::new(initial_german_formal),
        admin_figures: admin_stats::FiguresCache::default(),
    });

    Router::new()
        .merge(crate::auth::auth_router())
        .merge(crate::mfa::router())
        .merge(crate::oauth::router())
        .merge(mcp::router())
        .merge(connected_apps::router())
        .merge(api::router())
        .merge(api_tokens::router())
        .route("/", get(root_redirect))
        .route("/dashboard", get(dashboard))
        .route("/dashboard/event-types", get(dashboard_event_types))
        .route(
            "/dashboard/availability/default",
            get(dashboard_availability_default),
        )
        .route("/dashboard/bookings", get(dashboard_bookings))
        .route("/dashboard/sidebar-hints", get(sidebar_hints))
        .route("/dashboard/teams", get(dashboard_teams))
        .route(
            "/dashboard/teams/new",
            get(show_team_form).post(create_team),
        )
        .route("/dashboard/sources", get(dashboard_sources))
        .route("/dashboard/invite-links", get(dashboard_organization))
        .route("/dashboard/directory", get(dashboard_directory))
        .route(
            "/dashboard/directory/{event_type_id}/favorite",
            post(set_directory_favorite),
        )
        .route(
            "/dashboard/organization",
            get(|| async { Redirect::permanent("/dashboard/invite-links") }),
        )
        .route("/dashboard/bookings/{id}/cancel", post(cancel_booking))
        .route("/dashboard/bookings/{id}/confirm", post(confirm_booking))
        .route(
            "/dashboard/bookings/{id}/notes",
            get(booking_notes_page).post(save_booking_notes),
        )
        .route(
            "/dashboard/event-types/new",
            get(new_event_type_form).post(create_event_type),
        )
        .route(
            "/dashboard/event-types/{slug}/edit",
            get(edit_event_type_form).post(update_event_type),
        )
        .route(
            "/dashboard/event-types/{slug}/priority/{user_id}",
            post(update_event_type_member_priority),
        )
        .route(
            "/dashboard/event-types/{slug}/toggle",
            post(toggle_event_type),
        )
        .route(
            "/dashboard/event-types/{slug}/duplicate",
            post(duplicate_event_type),
        )
        .route(
            "/dashboard/event-types/{slug}/delete",
            post(delete_event_type),
        )
        // Invite management
        .route(
            "/dashboard/invites/{event_type_id}",
            get(invite_management_page),
        )
        .route(
            "/dashboard/invites/{event_type_id}/send",
            post(send_invite_bulk),
        )
        .route("/dashboard/invites/{invite_id}/delete", post(delete_invite))
        .route(
            "/dashboard/invites/{event_type_id}/quick-link",
            post(generate_quick_link),
        )
        // Availability overrides
        .route(
            "/dashboard/event-types/{slug}/overrides",
            get(overrides_page).post(create_override),
        )
        .route(
            "/dashboard/event-types/{slug}/overrides/{override_id}/delete",
            post(delete_override),
        )
        // Embed code generator
        .route("/dashboard/event-types/{slug}/embed", get(embed_page))
        // Calendar source management
        .route(
            "/dashboard/sources/new",
            get(new_source_form).post(create_source),
        )
        .route(
            "/dashboard/sources/{id}/edit",
            get(edit_source_form).post(update_source),
        )
        .route("/dashboard/sources/{id}/remove", post(remove_source))
        .route("/dashboard/sources/{id}/test", post(test_source))
        .route("/dashboard/sources/google/connect", get(google_connect))
        .route("/dashboard/sources/google/callback", get(google_callback))
        .route("/dashboard/sources/microsoft/connect", post(microsoft_connect))
        .route("/dashboard/sources/microsoft/callback", get(microsoft_callback))
        .route("/dashboard/sources/{id}/sync", post(sync_source))
        .route(
            "/dashboard/sources/{id}/force-sync",
            post(force_sync_source),
        )
        .route(
            "/dashboard/sources/{id}/setup-write",
            get(setup_write_calendar),
        )
        .route(
            "/dashboard/sources/{id}/write-calendar",
            post(set_write_calendar),
        )
        .route(
            "/dashboard/sources/{id}/calendars",
            get(source_calendars_form).post(update_source_calendars),
        )
        .route(
            "/dashboard/sources/destinations",
            post(save_write_destinations),
        )
        // Settings & avatar
        .route(
            "/dashboard/settings",
            get(settings_page).post(settings_save),
        )
        .route("/dashboard/settings/timezone", post(update_timezone))
        // Room for the multipart framing around a 2 MB avatar, as for the
        // logo below: Axum's default limit covers the whole body.
        .route(
            "/dashboard/settings/avatar",
            post(upload_avatar).layer(DefaultBodyLimit::max(AVATAR_MAX_BYTES + 64 * 1024)),
        )
        .route("/dashboard/settings/avatar/delete", post(delete_avatar))
        .route("/avatar/{user_id}", get(serve_avatar))
        // The order and sections of the landing pages
        .route(
            "/dashboard/event-types/order",
            get(personal_page_order).post(personal_page_order_move),
        )
        .route(
            "/dashboard/teams/{team_id}/order",
            get(team_page_order).post(team_page_order_move),
        )
        // Team settings & avatar
        .route(
            "/dashboard/teams/{team_id}/settings",
            get(team_settings_page).post(team_settings_save),
        )
        .route(
            "/dashboard/teams/{team_id}/avatar",
            post(upload_team_avatar).layer(DefaultBodyLimit::max(AVATAR_MAX_BYTES + 64 * 1024)),
        )
        .route(
            "/dashboard/teams/{team_id}/avatar/delete",
            post(delete_team_avatar),
        )
        .route("/dashboard/teams/{team_id}/delete", post(delete_team))
        .route("/team-avatar/{team_id}", get(serve_team_avatar))
        // Troubleshoot
        .route("/dashboard/troubleshoot", get(troubleshoot))
        // Time off (#46)
        .route("/dashboard/time-off", get(time_off_page).post(add_time_off))
        .route("/dashboard/time-off/{id}/delete", post(delete_time_off))
        // Admin routes
        .route("/dashboard/admin", get(admin_dashboard))
        .route(
            "/dashboard/admin/users/{id}/toggle-role",
            post(admin_toggle_role),
        )
        .route(
            "/dashboard/admin/users/{id}/toggle-enabled",
            post(admin_toggle_enabled),
        )
        .route(
            "/dashboard/admin/users/{id}/delete",
            post(admin_delete_user),
        )
        .route("/dashboard/admin/auth", post(admin_update_auth))
        .route("/dashboard/admin/general", post(admin_update_general))
        .route("/dashboard/admin/accent", post(admin_update_accent))
        .route("/dashboard/admin/oidc", post(admin_update_oidc))
        .route(
            "/dashboard/admin/google-oauth2",
            post(admin_update_google_oauth2),
        )
        .route("/dashboard/admin/microsoft-oauth2", post(admin_update_microsoft_oauth2))
        .route("/dashboard/admin/captcha", post(admin_update_captcha))
        .route("/dashboard/admin/resources", post(admin_create_resource))
        .route(
            "/dashboard/admin/resources/{id}",
            post(admin_update_resource),
        )
        .route(
            "/dashboard/admin/resources/{id}/delete",
            post(admin_delete_resource),
        )
        .route(
            "/dashboard/admin/resources/{id}/sync",
            post(admin_sync_resource),
        )
        .route(
            "/dashboard/admin/resources/{id}/test-write",
            post(admin_test_write_resource),
        )
        .route("/dashboard/admin/smtp", post(admin_update_smtp))
        .route("/dashboard/admin/smtp/test", post(admin_update_smtp_test))
        .route("/dashboard/admin/smtp/clear", post(admin_update_smtp_clear))
        .route(
            "/dashboard/admin/ews",
            post(ews_admin::admin_update_ews_global),
        )
        .route(
            "/dashboard/admin/ews/trust",
            post(ews_admin::admin_trust_email),
        )
        .route(
            "/dashboard/admin/ews/remove",
            post(ews_admin::admin_remove_managed_sources),
        )
        .route(
            "/dashboard/admin/ews/remove-user",
            post(ews_admin::admin_remove_user_source),
        )
        .route("/dashboard/admin/sms", post(admin_update_sms))
        .route("/dashboard/admin/sms/test", post(admin_update_sms_test))
        .route("/dashboard/admin/sms/clear", post(admin_update_sms_clear))
        .route("/dashboard/admin/sms/policy", post(admin_update_sms_policy))
        .route(
            "/dashboard/admin/guest-footer",
            post(admin_update_guest_footer),
        )
        .route(
            "/dashboard/admin/webhooks/policy",
            post(admin_update_webhook_policy),
        )
        .route(
            "/dashboard/webhooks",
            get(webhooks_page).post(create_webhook),
        )
        .route("/dashboard/webhooks/{id}/update", post(update_webhook))
        .route("/dashboard/webhooks/{id}/toggle", post(toggle_webhook))
        .route("/dashboard/webhooks/{id}/delete", post(delete_webhook))
        .route("/dashboard/webhooks/{id}/test", post(test_webhook))
        .route("/dashboard/webhooks/{id}/adopt", post(adopt_webhook))
        .route("/dashboard/admin/jitsi", post(admin_update_jitsi))
        .route(
            "/dashboard/admin/meeting-webhook",
            post(admin_update_meeting_webhook),
        )
        // Axum caps request bodies at 2 MB by default, which would refuse a
        // logo just under the 2 MB it accepts once the multipart framing is
        // added. Leave room for that framing on this route only.
        .route(
            "/dashboard/admin/logo",
            post(admin_upload_logo).layer(DefaultBodyLimit::max(LOGO_MAX_BYTES + 64 * 1024)),
        )
        .route("/dashboard/admin/logo/delete", post(admin_delete_logo))
        .route(
            "/dashboard/admin/logo/dark",
            post(admin_upload_logo_dark).layer(DefaultBodyLimit::max(LOGO_MAX_BYTES + 64 * 1024)),
        )
        .route(
            "/dashboard/admin/logo/dark/delete",
            post(admin_delete_logo_dark),
        )
        .route("/dashboard/admin/favicon", post(admin_upload_favicon))
        .route(
            "/dashboard/admin/favicon/delete",
            post(admin_delete_favicon),
        )
        .route(
            "/dashboard/admin/company-link",
            post(admin_update_company_link),
        )
        .route(
            "/dashboard/admin/legal-mentions",
            post(admin_update_legal_mentions),
        )
        .route(
            "/dashboard/admin/lead-capture",
            post(admin_update_lead_capture),
        )
        .route(
            "/dashboard/admin/groups/{group_id}/members/{user_id}/weight",
            post(admin_update_member_weight),
        )
        .route("/dashboard/admin/impersonate/{id}", post(admin_impersonate))
        .route(
            "/dashboard/admin/stop-impersonate",
            post(admin_stop_impersonate),
        )
        // Group event type management
        .route(
            "/dashboard/group-event-types/new",
            get(new_group_event_type_form).post(create_group_event_type),
        )
        // Team event type management. The `team_id` is in the path so the
        // server-side WHERE clause can scope unambiguously: two teams may
        // legitimately share the same slug (e.g. "intro"), and looking up by
        // slug alone returns whichever row the DB picks first.
        .route(
            "/dashboard/group-event-types/{team_id}/{slug}/edit",
            get(edit_group_event_type_form).post(update_group_event_type),
        )
        .route(
            "/dashboard/group-event-types/{team_id}/{slug}/priority/{user_id}",
            post(update_group_event_type_member_priority),
        )
        .route(
            "/dashboard/group-event-types/{team_id}/{slug}/toggle",
            post(toggle_group_event_type),
        )
        .route(
            "/dashboard/group-event-types/{team_id}/{slug}/duplicate",
            post(duplicate_group_event_type),
        )
        .route(
            "/dashboard/group-event-types/{team_id}/{slug}/delete",
            post(delete_group_event_type),
        )
        .route(
            "/dashboard/group-event-types/{team_id}/{slug}/embed",
            get(group_embed_page),
        )
        // Serve logo and fonts
        .route("/logo", get(serve_logo))
        .route("/logo/dark", get(serve_logo_dark))
        // `/favicon.ico` too: browsers request it on their own for pages
        // without a <link rel="icon">, such as a raw image or a JSON error.
        .route("/favicon", get(serve_favicon))
        .route("/favicon.ico", get(serve_favicon))
        .route("/accent.css", get(serve_accent_css))
        .route("/brand-logo", get(serve_brand_logo))
        .route("/embed.js", get(serve_embed_js))
        .route("/fonts/inter-latin.woff2", get(serve_font_inter_latin))
        .route(
            "/fonts/inter-latin-ext.woff2",
            get(serve_font_inter_latin_ext),
        )
        .route("/fonts/archivo-latin.woff2", get(serve_font_archivo_latin))
        .route(
            "/fonts/archivo-latin-ext.woff2",
            get(serve_font_archivo_latin_ext),
        )
        .route(
            "/static/intl-tel-input/{file}",
            get(serve_intl_tel_input_asset),
        )
        // Interactive reference of the REST API, and its vendored viewer.
        .route("/api/docs", get(api_doc::api_docs_page))
        .route(
            "/static/swagger-ui/{file}",
            get(api_doc::serve_swagger_ui_asset),
        )
        // Group public routes
        .route("/team/{team_slug}", get(team_profile_page))
        .route("/team/{team_slug}/{slug}", get(show_group_slots))
        .route(
            "/team/{team_slug}/{slug}/book",
            get(show_group_book_form).post(handle_group_booking).route_layer(axum::middleware::from_fn(finish_on_disconnect)),
        )
        // Legacy /g/ redirects
        .route("/g/{team_slug}", get(redirect_g_to_team))
        .route("/g/{team_slug}/{slug}", get(redirect_g_to_team_slug))
        .route(
            "/g/{team_slug}/{slug}/book",
            get(redirect_g_to_team_slug_book),
        )
        // Legacy team link redirects → unified teams
        .route("/t/{token}", get(redirect_team_link_to_team))
        .route("/t/{token}/book", get(redirect_team_link_to_team))
        // User-scoped public booking routes
        .route(
            "/booking/claim/{booking_id}",
            get(claim_booking_form).post(claim_booking),
        )
        .route(
            "/booking/approve/{token}",
            get(approve_booking_form).post(approve_booking_by_token),
        )
        .route(
            "/booking/decline/{token}",
            get(decline_booking_form).post(decline_booking_by_token),
        )
        .route(
            "/booking/cancel/{token}",
            get(guest_cancel_form).post(guest_cancel_booking),
        )
        .route("/booking/ics/{token}", get(booking_ics))
        .route(
            "/booking/reschedule/{token}",
            get(guest_reschedule_slots).post(guest_reschedule_booking),
        )
        .route(
            "/dashboard/bookings/{id}/reschedule",
            get(host_reschedule_slots).post(host_reschedule_booking),
        )
        .route(
            "/dashboard/bookings/{id}/reschedule/resend",
            post(host_resend_reschedule),
        )
        .route("/u/{username}", get(user_profile))
        .route("/u/{username}/", get(redirect_user_profile_trailing_slash))
        .route("/u/{username}/{slug}", get(show_slots_for_user))
        .route(
            "/u/{username}/{slug}/book",
            get(show_book_form_for_user).post(handle_booking_for_user).route_layer(axum::middleware::from_fn(finish_on_disconnect)),
        )
        // Lead capture: what guests type before they submit, for hosts to
        // follow up on. Off unless the admin and the event type both opt in.
        .route("/api/lead-capture", post(lead_capture_record))
        .route("/dashboard/leads", get(dashboard_leads))
        .route("/dashboard/leads/export.csv", get(lead_export))
        .route("/dashboard/leads/badge", get(lead_badge))
        .route("/dashboard/leads/{id}/contacted", post(lead_set_contacted))
        .route("/dashboard/leads/{id}/archive", post(lead_archive))
        .route("/dashboard/leads/{id}/unarchive", post(lead_unarchive))
        .route("/dashboard/leads/{id}/delete", post(lead_delete))
        .route("/dashboard/leads/delete-all", post(lead_delete_all))
        // Legacy single-user routes (kept for backward compatibility)
        .route("/{slug}", get(show_slots))
        .route("/{slug}/book", get(show_book_form).post(handle_booking).route_layer(axum::middleware::from_fn(finish_on_disconnect)))
        // OAuth callback query strings contain authorization codes/state.
        // Record only paths, never the default full request URI.
        .layer(TraceLayer::new_for_http().make_span_with(
            |request: &axum::http::Request<axum::body::Body>| {
                tracing::info_span!("http_request", method = %request.method(), path = %request.uri().path())
            },
        ))
        .layer(axum::middleware::from_fn(csrf_cookie_middleware))
        // Keep scheduling pages and their date/query variants out of search
        // results. Do not block crawling in robots.txt: crawlers need to see
        // noindex to remove URLs that are already indexed (#327).
        .layer(SetResponseHeaderLayer::if_not_present(
            axum::http::HeaderName::from_static("x-robots-tag"),
            axum::http::HeaderValue::from_static("noindex, nofollow"),
        ))
        // Defensive HTTP headers on every response (incl. error pages).
        //
        // CSP allows `'unsafe-inline'` for scripts and styles because the
        // templates rely on inline `<script>` blocks (CSRF auto-injection,
        // theme toggle, time-zone banner) and inline `style="..."` attributes.
        // Tightening this would require nonces wired through every render
        // site or a sweep across templates to externalize inline blocks.
        //
        // The CSP itself is set by `csp_middleware`: booking form pages
        // (`…/book`) get the captcha-relaxed policy when captcha is enabled,
        // everything else always gets the strict baseline.
        .layer(SetResponseHeaderLayer::if_not_present(
            axum::http::header::X_FRAME_OPTIONS,
            axum::http::HeaderValue::from_static("SAMEORIGIN"),
        ))
        .layer(SetResponseHeaderLayer::if_not_present(
            axum::http::header::X_CONTENT_TYPE_OPTIONS,
            axum::http::HeaderValue::from_static("nosniff"),
        ))
        .layer(SetResponseHeaderLayer::if_not_present(
            axum::http::header::REFERRER_POLICY,
            axum::http::HeaderValue::from_static("strict-origin-when-cross-origin"),
        ))
        .layer(SetResponseHeaderLayer::if_not_present(
            axum::http::HeaderName::from_static("permissions-policy"),
            axum::http::HeaderValue::from_static(
                "geolocation=(), microphone=(), camera=(), payment=(), usb=()",
            ),
        ))
        .layer(axum::middleware::from_fn_with_state(
            state.clone(),
            csp_middleware,
        ))
        .layer(axum::middleware::from_fn_with_state(
            state.clone(),
            german_formal_middleware,
        ))
        .layer(axum::middleware::from_fn(peer_addr_middleware))
        .with_state(state)
}

/// Helper: create impersonation template context values (active, target_name, admin_name).
/// The dashboard's 404 page, with the sidebar, in the user's language. The
/// same answer for a page that does not exist and one the user may not see,
/// so it never tells the two apart.
pub(crate) fn dashboard_not_found(state: &AppState, auth_user: &crate::auth::AuthUser) -> Response {
    let body = match state.templates.get_template("dashboard_not_found.html") {
        Ok(tmpl) => {
            let (impersonating, impersonating_name, _) = impersonation_ctx(auth_user);
            tmpl.render(context! {
                sidebar => sidebar_context(auth_user, ""),
                lang => auth_user.lang,
                impersonating => impersonating,
                impersonating_name => impersonating_name,
            })
            .unwrap_or_else(|e| internal_error_body("template render", &e))
        }
        Err(e) => internal_error_body("template render", &e),
    };
    (axum::http::StatusCode::NOT_FOUND, Html(body)).into_response()
}

fn impersonation_ctx(auth_user: &crate::auth::AuthUser) -> (bool, String, String) {
    match &auth_user.impersonation {
        Some(info) => (true, info.target_name.clone(), info.admin_name.clone()),
        None => (false, String::new(), String::new()),
    }
}

/// Compute two-letter Matrix-style initials from a name (first letter of first + last word).
fn compute_initials(name: &str) -> String {
    let parts: Vec<&str> = name.split_whitespace().collect();
    let mut initials = String::new();
    if let Some(first) = parts.first() {
        if let Some(c) = first.chars().next() {
            initials.extend(c.to_uppercase());
        }
    }
    if parts.len() > 1 {
        if let Some(last) = parts.last() {
            if let Some(c) = last.chars().next() {
                initials.extend(c.to_uppercase());
            }
        }
    }
    if initials.is_empty() {
        "?".to_string()
    } else {
        initials
    }
}

/// Build OIDC groups context with member details for stacked avatars.
async fn build_groups_ctx(
    pool: &sqlx::SqlitePool,
    oidc_groups: &[(String, String, i64)],
    linked_set: &std::collections::HashSet<String>,
) -> Vec<minijinja::Value> {
    let mut out = Vec::new();
    for (id, name, member_count) in oidc_groups {
        let group_members: Vec<(String, String, Option<String>)> = sqlx::query_as(
            "SELECT u.id, u.name, u.avatar_path FROM users u \
             JOIN user_groups ug ON ug.user_id = u.id \
             WHERE ug.group_id = ? AND u.enabled = 1 ORDER BY u.name LIMIT 8",
        )
        .bind(id)
        .fetch_all(pool)
        .await
        .unwrap_or_default();
        let members_ctx: Vec<minijinja::Value> = group_members
            .iter()
            .map(|(uid, uname, ap)| {
                context! {
                    id => uid,
                    name => uname,
                    has_avatar => ap.is_some(),
                    initials => compute_initials(uname),
                }
            })
            .collect();
        out.push(context! {
            id => id,
            name => name,
            member_count => member_count,
            members => members_ctx,
            linked => linked_set.contains(id),
        });
    }
    out
}

/// Build sidebar context for dashboard templates.
pub(crate) fn sidebar_context(auth_user: &crate::auth::AuthUser, active: &str) -> minijinja::Value {
    let user = &auth_user.user;
    let (impersonating, _, _) = impersonation_ctx(auth_user);
    let effective_role = if impersonating {
        "admin".to_string()
    } else {
        user.role.clone()
    };
    context! {
        user_name => user.name,
        user_title => user.title.as_deref().unwrap_or(""),
        user_id => user.id,
        user_role => effective_role,
        user_timezone => user.timezone,
        has_avatar => user.avatar_path.is_some(),
        user_initials => compute_initials(&user.name),
        active => active,
        version => env!("CARGO_PKG_VERSION"),
    }
}

fn admin_sidebar_context(user: &crate::models::User, active: &str) -> minijinja::Value {
    context! {
        user_name => user.name,
        user_title => user.title.as_deref().unwrap_or(""),
        user_id => user.id,
        user_role => "admin",
        user_timezone => user.timezone,
        has_avatar => user.avatar_path.is_some(),
        user_initials => compute_initials(&user.name),
        active => active,
        version => env!("CARGO_PKG_VERSION"),
    }
}

/// Translate a message that takes exactly one string argument.
///
/// Server-rendered labels (the troubleshoot timeline, mostly) are built one at
/// a time and would otherwise each need four lines of FluentArgs plumbing.
fn tr1(lang: &str, key: &str, arg: &str, value: &str) -> String {
    let mut args = fluent_bundle::FluentArgs::new();
    args.set(arg, fluent_bundle::FluentValue::from(value));
    crate::i18n::translate(lang, key, Some(&args))
}

/// The booking error page, from Fluent message ids, in `lang`. The booking
/// POSTs and the token pages answer in the language of the page the visitor
/// came from, which is not always the browser's, so the language is always
/// passed in. The string-taking form stays for `resolve_guest_phone`, which
/// picks its own wording and hands back a pair that is already translated.
fn render_booking_action_error_keys_in(
    state: &AppState,
    lang: &str,
    title_key: &str,
    message_key: &str,
) -> axum::response::Response {
    render_booking_action_error_in(
        state,
        lang,
        &crate::i18n::translate(lang, title_key, None),
        &crate::i18n::translate(lang, message_key, None),
    )
}

/// The booking error page from already-translated strings, in `lang`.
fn render_booking_action_error_in(
    state: &AppState,
    lang: &str,
    title: &str,
    message: &str,
) -> axum::response::Response {
    render_booking_action_error_html_in(state, lang, title, message).into_response()
}

/// Same page as `render_booking_action_error_in`, for handlers whose
/// signature is `Html<String>` rather than `Response`.
fn render_booking_action_error_html_in(
    state: &AppState,
    lang: &str,
    title: &str,
    message: &str,
) -> Html<String> {
    let tmpl = match state.templates.get_template("booking_action_error.html") {
        Ok(t) => t,
        Err(e) => return internal_error_html("internal", &e),
    };
    Html(
        tmpl.render(context! {
            title => title,
            message => message,
            lang => lang,
        })
        .unwrap_or_else(|e| internal_error_body("template render", &e)),
    )
}

#[cfg(test)]
mod tests;
