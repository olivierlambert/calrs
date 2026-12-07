-- Keep the actual collection of each possible resource reservation.
-- A resource can be reconfigured and a later push can reach another collection
-- before the old reservation has been removed.
-- Older rows had no collection identity. Preserve the configuration visible
-- at migration time as a best-effort historical target; it cannot reconstruct
-- a collection changed before this migration.
CREATE TABLE booking_resource_releases_by_collection (
    booking_uid TEXT NOT NULL REFERENCES bookings(uid) ON DELETE CASCADE,
    resource_id TEXT NOT NULL REFERENCES resources(id) ON DELETE CASCADE,
    collection_url TEXT NOT NULL DEFAULT '',
    legacy_feed_url TEXT,
    released_at TEXT,
    PRIMARY KEY (booking_uid, resource_id, collection_url)
);

INSERT INTO booking_resource_releases_by_collection
    (booking_uid, resource_id, collection_url, legacy_feed_url, released_at)
SELECT br.booking_uid, br.resource_id, COALESCE(NULLIF(r.caldav_url, ''), ''),
       CASE WHEN NULLIF(r.caldav_url, '') IS NULL THEN r.feed_url END,
       br.released_at
FROM booking_resource_releases br JOIN resources r ON r.id = br.resource_id;

DROP TABLE booking_resource_releases;
ALTER TABLE booking_resource_releases_by_collection RENAME TO booking_resource_releases;
