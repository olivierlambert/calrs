-- Record a new request on reschedule even without a configured timeout.
-- pending_since also opts into the halfway reminder, so leave it alone.
-- Initial requests and older rows fall back to pending_since or created_at.
ALTER TABLE bookings ADD COLUMN pending_received_at TEXT;
