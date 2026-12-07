-- A cancelled booking must remain available as a UID exclusion until every
-- writable resource calendar has acknowledged removal of its reservation.
-- NULL means a write may have reached the remote calendar; a timestamp is
-- evidence that DELETE (including an already-gone response) succeeded.
CREATE TABLE booking_resource_releases (
    booking_uid TEXT NOT NULL REFERENCES bookings(uid) ON DELETE CASCADE,
    resource_id TEXT NOT NULL REFERENCES resources(id) ON DELETE CASCADE,
    released_at TEXT,
    PRIMARY KEY (booking_uid, resource_id)
);
