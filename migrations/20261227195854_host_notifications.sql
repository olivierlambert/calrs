-- #496. No row means the original email defaults and no text messages.
CREATE TABLE host_notification_preferences (
    user_id           TEXT PRIMARY KEY NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    phone_enc         TEXT,
    verified_at       TEXT,
    -- Scope edits to the exact number shown, even if it changes twice in a second.
    sms_revision      TEXT NOT NULL DEFAULT (lower(hex(randomblob(16)))),
    email_request     INTEGER NOT NULL DEFAULT 1,
    email_confirmed   INTEGER NOT NULL DEFAULT 1,
    email_reminder    INTEGER NOT NULL DEFAULT 1,
    email_cancelled   INTEGER NOT NULL DEFAULT 1,
    email_rescheduled INTEGER NOT NULL DEFAULT 1,
    sms_request       INTEGER NOT NULL DEFAULT 0,
    sms_confirmed     INTEGER NOT NULL DEFAULT 0,
    sms_reminder      INTEGER NOT NULL DEFAULT 0,
    sms_cancelled     INTEGER NOT NULL DEFAULT 0,
    sms_rescheduled   INTEGER NOT NULL DEFAULT 0,
    CHECK ((phone_enc IS NULL) = (verified_at IS NULL))
);

-- A pending number must never be selected as a notification destination.
CREATE TABLE host_sms_verifications (
    user_id    TEXT PRIMARY KEY NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    phone_enc  TEXT NOT NULL,
    code_mac   BLOB NOT NULL,
    sms_revision TEXT NOT NULL DEFAULT (lower(hex(randomblob(16)))),
    expires_at TEXT NOT NULL,
    delivered  INTEGER NOT NULL DEFAULT 0,
    attempts   INTEGER NOT NULL DEFAULT 0
);

-- A rolling hour of reservations. Removing a number does not reset a limit,
-- and changing accounts does not bypass the limit for the same recipient.
CREATE TABLE host_sms_requests (
    user_id      TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    phone_mac    BLOB NOT NULL,
    requested_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX host_sms_requests_time ON host_sms_requests(requested_at);
CREATE INDEX host_sms_requests_user ON host_sms_requests(user_id, requested_at);
CREATE INDEX host_sms_requests_phone ON host_sms_requests(phone_mac, requested_at);
