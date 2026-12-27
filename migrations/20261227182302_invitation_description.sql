-- The booking-page description can be shared with everyone invited (#474).
ALTER TABLE event_types ADD COLUMN include_description_in_calendar INTEGER NOT NULL
    DEFAULT 0 CHECK (include_description_in_calendar IN (0, 1));
