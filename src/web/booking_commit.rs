//! Keep a booking POST alive if the client leaves during or after COMMIT (#480).
//! The request owns the transaction, webhook reservation, calendar writes and
//! notifications. On the API it also owns the idempotency lease and response.
//! Resume that same future on disconnect, without repeating any of its work.

use super::notify::{TrackedTask, BOOKING_TASKS};
use axum::{extract::Request, middleware::Next, response::Response};
use std::future::Future;
use std::pin::Pin;
use std::sync::{Arc, OnceLock};

#[derive(Clone, Default)]
pub(super) struct BookingCommit(Arc<OnceLock<TrackedTask>>);

impl BookingCommit {
    pub(super) async fn run(
        self,
        tx: sqlx::Transaction<'static, sqlx::Sqlite>,
    ) -> Result<(), sqlx::Error> {
        // SQLite can finish a queued COMMIT even if the caller stops awaiting
        // it. Arm the continuation before handing the transaction to SQLx.
        // Start tracking here, before Axum can report the connection closed
        // to graceful shutdown. The same guard follows a detached request.
        self.0.get_or_init(|| BOOKING_TASKS.track());
        tx.commit().await
    }
}

struct PendingBooking {
    commit: BookingCommit,
    request: Option<Pin<Box<dyn Future<Output = Response> + Send>>>,
}

impl Drop for PendingBooking {
    fn drop(&mut self) {
        // Before COMMIT, ordinary cancellation rolls the transaction back.
        // Never poll a future again after a panic or a completed response.
        if self.commit.0.get().is_some() && !std::thread::panicking() {
            if let Some(request) = self.request.take() {
                let guard = self.commit.clone();
                tokio::spawn(async move {
                    let _guard = guard;
                    let _ = request.await;
                });
            }
        }
    }
}

pub(super) async fn finish_on_disconnect(mut request: Request, next: Next) -> Response {
    if request.method() != axum::http::Method::POST {
        return next.run(request).await;
    }
    let commit = BookingCommit::default();
    request.extensions_mut().insert(commit.clone());
    let mut pending = PendingBooking {
        commit,
        request: Some(Box::pin(next.run(request))),
    };
    let response = pending.request.as_mut().unwrap().await;
    pending.request = None;
    response
}

#[cfg(test)]
mod tests {
    use super::*;
    use axum::{body::Body, routing::post, Router};
    use tower::ServiceExt;

    #[tokio::test]
    async fn disconnect_before_commit_still_cancels_the_request() {
        let (sender, mut receiver) = tokio::sync::mpsc::channel::<()>(1);
        let app = Router::new().route(
            "/",
            post(move |axum::Extension(_): axum::Extension<BookingCommit>| {
                let sender = sender.clone();
                async move {
                    sender.send(()).await.unwrap();
                    std::future::pending::<()>().await;
                }
            })
            .route_layer(axum::middleware::from_fn(finish_on_disconnect)),
        );
        // Drop the HTTP future after the handler has started but before
        // COMMIT. It must release its sender instead of running forever.
        tokio::select! {
            result = app.oneshot(Request::post("/").body(Body::empty()).unwrap()) => panic!("{result:?}"),
            started = receiver.recv() => assert_eq!(started, Some(())),
        }
        assert!(receiver.is_closed());
    }
}
