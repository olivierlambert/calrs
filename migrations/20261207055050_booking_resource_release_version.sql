-- Existing bookings may have incomplete resource reservation history.
-- New bookings created by ledger-aware paths explicitly select version 1.
ALTER TABLE bookings
    ADD COLUMN resource_release_version INTEGER NOT NULL DEFAULT 0
    CHECK (resource_release_version IN (0, 1));
