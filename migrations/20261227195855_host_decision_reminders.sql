-- The original halfway reminder counts as the first claim, including on upgrade.
ALTER TABLE bookings ADD COLUMN pending_final_reminder_sent_at TEXT;

-- A move can open another decision window without changing status or setting
-- pending_since. Reset both claims in the same transaction as the move.
CREATE TRIGGER booking_reset_decision_reminders
AFTER UPDATE OF status, start_at, pending_received_at ON bookings
WHEN NEW.status = 'pending' AND (OLD.status != 'pending'
    OR NEW.start_at IS NOT OLD.start_at
    OR NEW.pending_received_at IS NOT OLD.pending_received_at)
BEGIN
    UPDATE bookings SET pending_reminder_sent_at = NULL, pending_final_reminder_sent_at = NULL
    WHERE id = NEW.id;
END;
