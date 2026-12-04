//! Helpers for tests that touch process-global state.
//!
//! Environment variables belong to the process, and Rust runs tests in
//! parallel threads inside one process. So a test that sets `CALRS_*` races
//! every test that reads it, including tests in other modules. A lock private
//! to one module is not enough: `commands::config` had exactly that, and
//! `config_general_set_and_clear` still failed intermittently because
//! `caldav`'s allowlist test was setting the same variable from another
//! module. Everything that touches this environment now shares one lock.

/// Serialises tests that read or write the runtime-settings environment.
/// Async-aware, so a guard can be held across an `.await`.
pub(crate) static ENV_LOCK: tokio::sync::Mutex<()> = tokio::sync::Mutex::const_new(());

/// The runtime-settings variables. Anything added here is also cleared and
/// restored by [`EnvGuard`].
const VARS: [&str; 3] = [
    "CALRS_BASE_URL",
    "CALRS_ALLOW_PRIVATE_HOSTS",
    "CALRS_TRUSTED_PROXIES",
];

/// Clears the runtime-settings env vars for the duration of a test and puts
/// them back afterwards, so one test cannot leak an override into the next.
/// It also resets the process-wide trusted proxy cache and the runtime
/// settings cache (base URL, private-host allowlist) to the default on both
/// ends, since a test saving that setting fills it for every test.
/// Hold [`ENV_LOCK`] for as long as you hold this.
pub(crate) struct EnvGuard {
    old: Vec<(&'static str, Option<String>)>,
}

impl EnvGuard {
    pub(crate) fn new() -> Self {
        let old = VARS
            .iter()
            .map(|n| (*n, std::env::var(n).ok()))
            .collect::<Vec<_>>();
        for n in VARS {
            std::env::remove_var(n);
        }
        crate::trusted_proxies::set_from_db(None);
        crate::settings::reset_cache_for_tests();
        Self { old }
    }
}

impl Drop for EnvGuard {
    fn drop(&mut self) {
        crate::trusted_proxies::set_from_db(None);
        crate::settings::reset_cache_for_tests();
        for (n, v) in &self.old {
            match v {
                Some(v) => std::env::set_var(n, v),
                None => std::env::remove_var(n),
            }
        }
    }
}

/// A server that answers every request with a `307` to a second server on
/// the same loopback address, and that second server's hit counter. A client
/// that follows redirects re-sends its request (and body) there.
pub(crate) async fn redirect_trap() -> (String, std::sync::Arc<std::sync::atomic::AtomicUsize>) {
    use std::sync::atomic::{AtomicUsize, Ordering};
    use tokio::io::{AsyncReadExt, AsyncWriteExt};
    let hits = std::sync::Arc::new(AtomicUsize::new(0));
    let target = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let target_port = target.local_addr().unwrap().port();
    let seen = hits.clone();
    tokio::spawn(async move {
        while let Ok((mut sock, _)) = target.accept().await {
            seen.fetch_add(1, Ordering::SeqCst);
            tokio::spawn(async move {
                let mut buf = [0u8; 4096];
                let _ = sock.read(&mut buf).await;
                let _ = sock
                    .write_all(b"HTTP/1.1 200 OK\r\ncontent-type: application/json\r\ncontent-length: 46\r\nconnection: close\r\n\r\n{\"success\":true,\"url\":\"https://meet.test/x\"}  ")
                    .await;
            });
        }
    });
    let front = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
    let front_port = front.local_addr().unwrap().port();
    tokio::spawn(async move {
        while let Ok((mut sock, _)) = front.accept().await {
            tokio::spawn(async move {
                let mut buf = [0u8; 4096];
                let _ = sock.read(&mut buf).await;
                let reply = format!(
                    "HTTP/1.1 307 Temporary Redirect\r\nlocation: http://127.0.0.1:{target_port}/elsewhere\r\ncontent-length: 0\r\nconnection: close\r\n\r\n"
                );
                let _ = sock.write_all(reply.as_bytes()).await;
            });
        }
    });
    (format!("http://127.0.0.1:{front_port}/"), hits)
}

/// Named points a handler reports reaching, for concurrency tests that must
/// act at a precise moment of a request (e.g. after its first read, before
/// it waits for the booking lock). A handler calls [`checkpoint`] under
/// `#[cfg(test)]`; a test [`arm`]s the name first and awaits the returned
/// `Notify`. Unarmed names cost one map lookup.
static CHECKPOINTS: std::sync::LazyLock<
    std::sync::Mutex<std::collections::HashMap<String, std::sync::Arc<tokio::sync::Notify>>>,
> = std::sync::LazyLock::new(Default::default);

/// Reports that the current request reached `name`.
pub(crate) fn checkpoint(name: &str) {
    let notify = CHECKPOINTS.lock().unwrap().get(name).cloned();
    if let Some(notify) = notify {
        notify.notify_one();
    }
}

/// Arms `name` until the guard drops; `notified()` on the guard's `Notify`
/// resolves once a request reaches it (a reach before the wait is kept).
pub(crate) fn arm(name: &str) -> Checkpoint {
    let notify = std::sync::Arc::new(tokio::sync::Notify::new());
    CHECKPOINTS
        .lock()
        .unwrap()
        .insert(name.to_string(), notify.clone());
    Checkpoint {
        name: name.to_string(),
        notify,
    }
}

pub(crate) struct Checkpoint {
    name: String,
    pub(crate) notify: std::sync::Arc<tokio::sync::Notify>,
}

impl Drop for Checkpoint {
    fn drop(&mut self) {
        CHECKPOINTS.lock().unwrap().remove(&self.name);
    }
}
