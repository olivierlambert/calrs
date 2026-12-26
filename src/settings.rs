//! Runtime settings that can be configured either via an environment variable
//! or persisted in the DB (`auth_config` singleton) through the admin UI /
//! `calrs config general`.
//!
//! ## Precedence
//!
//! The **environment variable wins** when it is set and non-empty. The DB value
//! is only used as a fallback. This keeps ops overrides authoritative: a value
//! forced via the environment can never be silently changed from the web UI.
//! The admin panel surfaces an "set by environment" badge in that case.
//!
//! ## Why a process-global cache
//!
//! `private_host_allowlist()` is called from deep, synchronous code paths
//! (`validate_caldav_url`, the provider factory, EWS autodiscovery) and from the
//! CLI — none of which carry a `SqlitePool`. Rather than thread the pool (or an
//! allowlist argument) through every signature, the DB-backed values are loaded
//! once into a process-global cache at startup (`load_from_db`) and refreshed
//! whenever the admin saves changes. Reads stay synchronous and allocation-light.
//!
//! `base_url()` uses the same cache so that per-email / per-link reads don't hit
//! the DB.

use sqlx::SqlitePool;
use std::sync::RwLock;

/// DB-stored `CALRS_BASE_URL` fallback. `None` until `load_from_db` runs.
static BASE_URL_DB: RwLock<Option<String>> = RwLock::new(None);
/// DB-stored `CALRS_ALLOW_PRIVATE_HOSTS` fallback (already parsed/normalised).
static ALLOW_PRIVATE_HOSTS_DB: RwLock<Option<Vec<String>>> = RwLock::new(None);

/// Read `CALRS_BASE_URL` from the environment, trimmed; `None` when unset/empty.
fn base_url_env() -> Option<String> {
    std::env::var("CALRS_BASE_URL")
        .ok()
        .map(|v| v.trim().to_string())
        .filter(|v| !v.is_empty())
}

/// Whether `CALRS_BASE_URL` is forcing the value (env precedence is in effect).
pub fn base_url_from_env() -> bool {
    base_url_env().is_some()
}

/// The effective public base URL: env var if set, else the DB-stored value.
/// `None` when neither is configured (callers fall back to their own default).
pub fn base_url() -> Option<String> {
    if let Some(env) = base_url_env() {
        return Some(env);
    }
    BASE_URL_DB.read().ok().and_then(|g| g.clone())
}

/// The DB-stored base URL, ignoring the environment override. Used by the admin
/// UI / `config show` to display what is persisted even when env wins.
pub fn base_url_db() -> Option<String> {
    BASE_URL_DB.read().ok().and_then(|g| g.clone())
}

/// Parse a comma-separated host list into normalised entries (trimmed,
/// lowercased, empties dropped).
pub fn parse_host_list(raw: &str) -> Vec<String> {
    raw.split(',')
        .map(|h| h.trim().to_ascii_lowercase())
        .filter(|h| !h.is_empty())
        .collect()
}

/// Read `CALRS_ALLOW_PRIVATE_HOSTS` from the environment, parsed; `None` when
/// the variable is unset or contains no non-empty entries.
fn allow_private_hosts_env() -> Option<Vec<String>> {
    let raw = std::env::var("CALRS_ALLOW_PRIVATE_HOSTS").ok()?;
    let list = parse_host_list(&raw);
    if list.is_empty() {
        None
    } else {
        Some(list)
    }
}

/// Whether `CALRS_ALLOW_PRIVATE_HOSTS` is forcing the value.
pub fn allow_private_hosts_from_env() -> bool {
    allow_private_hosts_env().is_some()
}

/// The effective private-host SSRF allowlist: env var if set, else the
/// DB-stored value, else empty.
pub fn private_host_allowlist() -> Vec<String> {
    if let Some(env) = allow_private_hosts_env() {
        return env;
    }
    ALLOW_PRIVATE_HOSTS_DB
        .read()
        .ok()
        .and_then(|g| g.clone())
        .unwrap_or_default()
}

/// The DB-stored allowlist, ignoring the environment override (for display).
pub fn private_host_allowlist_db() -> Vec<String> {
    ALLOW_PRIVATE_HOSTS_DB
        .read()
        .ok()
        .and_then(|g| g.clone())
        .unwrap_or_default()
}

/// Overwrite the in-memory DB-backed values. Called after `load_from_db` and
/// whenever the admin saves changes.
fn set_cache(base_url: Option<String>, allow_private_hosts: Option<Vec<String>>) {
    if let Ok(mut g) = BASE_URL_DB.write() {
        *g = base_url;
    }
    if let Ok(mut g) = ALLOW_PRIVATE_HOSTS_DB.write() {
        *g = allow_private_hosts;
    }
}

/// Tests only: reset the cached runtime settings to their defaults, so one
/// test's `load_from_db` cannot leak its values into the next test through the
/// process-wide cache (the config and admin tests write `allow_private_hosts`,
/// and a later test reading it would see the stale list). Hold `ENV_LOCK` for
/// as long as you hold this, like [`crate::test_support::EnvGuard`] does.
#[cfg(test)]
pub(crate) fn reset_cache_for_tests() {
    set_cache(None, None);
}

/// Load the DB-backed runtime settings from `auth_config` into the cache. Safe
/// to call multiple times (startup, after admin save, before CLI validation).
/// Silently leaves the cache untouched on error — the env fallback still works.
pub async fn load_from_db(pool: &SqlitePool) {
    let row: Option<(Option<String>, Option<String>, Option<String>)> = match sqlx::query_as(
        "SELECT base_url, allow_private_hosts, trusted_proxies FROM auth_config WHERE id = 'singleton'",
    )
    .fetch_optional(pool)
    .await
    {
        Ok(row) => row,
        Err(e) => {
            // A transient read error must NOT wipe previously cached values —
            // keep what we have and let the env fallback continue to work.
            tracing::warn!(error = %e, "failed to load runtime settings from DB; keeping cached values");
            return;
        }
    };

    // Ok(None) genuinely means no singleton row → reset to defaults.
    let (base_url, allow_raw, trusted_proxies) = row.unwrap_or((None, None, None));
    crate::trusted_proxies::set_from_db(trusted_proxies.as_deref());

    let base_url = base_url
        .map(|v| v.trim().to_string())
        .filter(|v| !v.is_empty());
    let allow_private_hosts = allow_raw
        .map(|raw| parse_host_list(&raw))
        .filter(|list| !list.is_empty());

    set_cache(base_url, allow_private_hosts);
}

/// Upper bound for `CALRS_SYNC_MIN_AGE`, in seconds. A failing source is only
/// retried once its last attempt is this old, and its owner is emailed after
/// three failures, so a longer value would delay that alert by days. (The
/// daily full resync does not depend on it: a source due one is picked
/// whatever its age.)
pub const SYNC_MIN_AGE_MAX_SECS: u64 = 86_400;

/// `CALRS_SYNC_MIN_AGE` (#310): how old, in seconds, a source's last sync
/// attempt must be before the background loop syncs it again. Unset or empty
/// means 0, the historic behaviour (the stalest source on every tick). Booking
/// pages keep syncing a host's sources on demand once they are 5 minutes old,
/// so availability stays fresh with a longer interval. `Err` names an unusable
/// value; values above [`SYNC_MIN_AGE_MAX_SECS`] are returned as given, for
/// the caller to clamp and say so.
pub fn sync_min_age_secs() -> Result<u64, String> {
    match std::env::var("CALRS_SYNC_MIN_AGE") {
        Ok(raw) => parse_sync_min_age(&raw),
        Err(_) => Ok(0),
    }
}

fn parse_sync_min_age(raw: &str) -> Result<u64, String> {
    let raw = raw.trim();
    if raw.is_empty() {
        return Ok(0);
    }
    raw.parse()
        .map_err(|_| format!("CALRS_SYNC_MIN_AGE={raw:?} is not a whole number of seconds"))
}

/// `CALRS_SYNC_CONCURRENCY` (#388): how many calendar sources the background
/// sync may sync at once, never more than one per server. `Ok(None)` when
/// unset or empty (the default applies); `Err` names an unusable value,
/// including 0. Values above the cap are returned as given, for the caller to
/// clamp and say so.
pub fn sync_concurrency() -> Result<Option<usize>, String> {
    match std::env::var("CALRS_SYNC_CONCURRENCY") {
        Ok(raw) => parse_sync_concurrency(&raw),
        Err(_) => Ok(None),
    }
}

fn parse_sync_concurrency(raw: &str) -> Result<Option<usize>, String> {
    let raw = raw.trim();
    if raw.is_empty() {
        return Ok(None);
    }
    match raw.parse::<usize>() {
        Ok(0) | Err(_) => Err(format!(
            "CALRS_SYNC_CONCURRENCY={raw:?} is not a whole number of at least 1"
        )),
        Ok(n) => Ok(Some(n)),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parse_host_list_trims_lowercases_and_drops_empties() {
        assert_eq!(
            parse_host_list(" 127.0.0.1 , Radicale ,, "),
            vec!["127.0.0.1", "radicale"]
        );
        assert!(parse_host_list("").is_empty());
        assert!(parse_host_list("  ,  ").is_empty());
    }

    #[test]
    fn sync_min_age_parses_seconds_and_defaults_to_zero() {
        assert_eq!(parse_sync_min_age(""), Ok(0));
        assert_eq!(parse_sync_min_age("  "), Ok(0));
        assert_eq!(parse_sync_min_age("900"), Ok(900));
        assert_eq!(parse_sync_min_age(" 900 "), Ok(900));
        assert_eq!(parse_sync_min_age("0"), Ok(0));
        assert_eq!(parse_sync_min_age("100000"), Ok(100_000));
        assert!(parse_sync_min_age("15m").is_err());
        assert!(parse_sync_min_age("-60").is_err());
    }

    #[test]
    fn sync_concurrency_parses_a_positive_count() {
        assert_eq!(parse_sync_concurrency(""), Ok(None));
        assert_eq!(parse_sync_concurrency(" "), Ok(None));
        assert_eq!(parse_sync_concurrency("1"), Ok(Some(1)));
        assert_eq!(parse_sync_concurrency(" 8 "), Ok(Some(8)));
        assert_eq!(parse_sync_concurrency("500"), Ok(Some(500)));
        assert!(parse_sync_concurrency("0").is_err());
        assert!(parse_sync_concurrency("-2").is_err());
        assert!(parse_sync_concurrency("four").is_err());
    }
}
