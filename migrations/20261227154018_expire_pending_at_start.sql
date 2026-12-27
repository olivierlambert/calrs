-- Keep the existing status vocabulary for integrations. Only automatic
-- expirations have this marker. Older declines have no reliable reason.
ALTER TABLE bookings ADD COLUMN pending_expired_at TEXT;

-- Before any worker starts, cap outstanding requests at their meeting start.
-- Preserve earlier timeouts and do not opt anyone into halfway reminders.
UPDATE bookings SET pending_expires_at = start_at
 WHERE status = 'pending' AND time_version = 1
   AND (pending_expires_at IS NULL OR pending_expires_at > start_at);

-- Quietly archive the historical backlog. Future meetings whose configured
-- timeout just elapsed still go through the normal notification path.
UPDATE bookings SET status = 'declined', pending_expired_at = pending_expires_at
 WHERE status = 'pending' AND time_version = 1 AND datetime(start_at) <= datetime('now');

-- db.rs handles legacy local start times in this same migration transaction.
