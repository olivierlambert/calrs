-- Claim an immediate host SMS once per recipient and booking revision.
-- The paid gateway might accept a request without returning a receipt.
-- Do not replay ambiguous sends. No phone number or message is stored.
CREATE TABLE host_sms_claims (
    booking_id TEXT NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    event TEXT NOT NULL,
    sequence INTEGER NOT NULL,
    PRIMARY KEY (booking_id, user_id, event, sequence)
);
