-- A finished calendar write can still have left an event in its collection.
-- Keep the target independently of the optional write-destination copy ledger.
-- Never discard an in-flight intent on account of elapsed time alone.
CREATE TABLE booking_calendar_write_intents (
    id TEXT PRIMARY KEY NOT NULL,
    booking_uid TEXT NOT NULL REFERENCES bookings(uid) ON DELETE CASCADE,
    user_id TEXT NOT NULL,
    source_id TEXT NOT NULL,
    source_url TEXT NOT NULL,
    source_username TEXT NOT NULL,
    provider_type TEXT NOT NULL,
    calendar_href TEXT NOT NULL,
    in_flight INTEGER NOT NULL DEFAULT 1 CHECK (in_flight IN (0, 1)),
    created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX idx_booking_calendar_write_intents_uid
    ON booking_calendar_write_intents(booking_uid, in_flight);

-- Set by cancellation/decline workflows in the status-changing UPDATE.
-- Cleared only when the workflow no longer needs the booking row.
ALTER TABLE bookings ADD COLUMN cancellation_in_progress INTEGER NOT NULL DEFAULT 0
    CHECK (cancellation_in_progress IN (0, 1));
