# OAuth connection consent
oauth-title = Connect an application
oauth-intro = Allow this application to access calrs as { $email }? The application name is supplied by its developer. Check the callback address before approving.
oauth-events = Read event types you can access
oauth-blocks = Read your calendar busy times
oauth-invites = Create booking invite links with your permissions
oauth-allow = Allow access
oauth-deny = Deny

# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Booking pending
confirmed-page-title-booked = Booking confirmed

confirmed-heading-reschedule-requested = Reschedule requested
confirmed-heading-rescheduled = Rescheduled!
confirmed-heading-pending = Pending confirmation
confirmed-heading-booked = You're booked!

confirmed-subtitle-reschedule-requested = Your reschedule request has been sent to { $host }. You'll receive an email at { $email } once it's approved.
confirmed-subtitle-rescheduled = Your booking has been rescheduled. A confirmation email has been sent to { $email }.
confirmed-subtitle-pending = Your booking request has been sent to { $host }. You'll receive an email at { $email } once it's confirmed.
confirmed-subtitle-booked = A confirmation email has been sent to { $email }.

confirmed-detail-event = Event:
confirmed-detail-date = Date:
confirmed-detail-time = Time:
confirmed-detail-with = With:
confirmed-detail-location = Location:
confirmed-detail-notes = Notes:
confirmed-detail-additional-guests = Additional guests:

confirmed-book-another = Book another time

confirmed-add-to-calendar = Add to calendar

# Slot picker (templates/slots.html)

slots-location-video = Video call
slots-location-phone = Phone call
slots-location-google-meet = Google Meet

slots-tz-label = Your timezone
slots-tz-fixed = Times are shown in { $tz }
slots-time-format-label = Time format
tz-group-common = Common timezones
tz-region-africa = Africa
tz-region-america = Americas
tz-region-antarctica = Antarctica
tz-region-arctic = Arctic
tz-region-asia = Asia
tz-region-atlantic = Atlantic Ocean
tz-region-australia = Australia
tz-region-europe = Europe
tz-region-indian = Indian Ocean
tz-region-pacific = Pacific Ocean
slots-offset-note-day = Times on %1 are %2 (clocks change on %3).
slots-offset-note-range = Clocks change on %1: from then on, times are %2.

slots-view-month = Month view
slots-view-week = Week view
slots-view-column = Column view

slots-weekday-mon = Mon
slots-weekday-tue = Tue
slots-weekday-wed = Wed
slots-weekday-thu = Thu
slots-weekday-fri = Fri
slots-weekday-sat = Sat
slots-weekday-sun = Sun

slots-weekday-mon-short = M
slots-weekday-tue-short = T
slots-weekday-wed-short = W
slots-weekday-thu-short = T
slots-weekday-fri-short = F
slots-weekday-sat-short = S
slots-weekday-sun-short = S

slots-select-date = Select a date
slots-loading-availability = Loading availability...
slots-click-highlighted = Click a highlighted date to see available times
slots-bookable-range-both = Bookable from { $from } to { $until }
slots-bookable-range-from = Bookable from { $from }
slots-bookable-range-until = Bookable until { $until }
slots-no-longer-bookable = This event is no longer bookable.
slots-no-times-month = No available times this month
slots-no-times-day = No available times this day
slots-no-availability-participants = No availability found for all participants this month
slots-week-more = more

# Booking form (templates/book.html)

book-page-title = Book { $title }
book-back-to-times = Back to times
book-name-label = Your name
book-name-placeholder = Jane Doe
book-email-label = Email
book-email-placeholder = jane@example.com
book-email-invalid = Please enter a complete email address, including the domain (e.g. jane@example.com).
book-notes-label = Notes
book-notes-optional = (optional)
book-notes-placeholder = Anything you'd like to discuss?
book-additional-guests-label = Additional guests
book-additional-guests-hint = (optional, up to { $max })
book-add-guest-btn = + Add guest email
book-guest-email-placeholder = colleague@example.com
book-phone-label = Phone number
book-phone-placeholder = 06 12 34 56 78
book-phone-help = Local numbers are fine; { $country } is assumed unless you start with +.
book-phone-optional-consequence = Leave it empty if you would rather not get text messages about this booking.
book-phone-required = A phone number is required for this booking.
book-phone-invalid-title = Invalid phone number
book-phone-invalid = Please enter a phone number we can text, or leave the field empty.
book-phone-country-search = Search
book-phone-country-label = Select country
book-phone-country-none = No country selected
book-phone-country-no-results = No countries match that search
captcha-label = Security verification
captcha-initial-state = Verify you're human
captcha-verifying = Verifying...
captcha-solved = You're human
captcha-error = Error
captcha-troubleshooting = Troubleshooting
captcha-wasm-disabled = Enable WASM for significantly faster solving
captcha-verify-aria = Click to verify you're a human
captcha-verifying-aria = Verifying, please wait
captcha-verified-aria = Verified
captcha-required = Please verify you're human
captcha-error-aria = An error occurred, please try again
book-confirm-button = Confirm booking

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Booking confirmed: { $event }, { $date } at { $time } ({ $tz }).
sms-cancelled = Booking cancelled: { $event }, { $date } at { $time } ({ $tz }).
sms-rescheduled = Booking moved: { $event } is now { $date } at { $time } ({ $tz }).
sms-reminder = Reminder: { $event } starts { $date } at { $time } ({ $tz }).

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Guest:
common-detail-reason = Reason:
common-reason-optional = (optional)
common-close-page = You can close this page.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Cancel booking
cancel-heading = Cancel booking
cancel-subtitle = You are about to cancel your booking.
cancel-reason-label = Reason
cancel-reason-placeholder-host = Let the host know why...
cancel-button = Cancel booking
cancelled-heading = Booking cancelled
cancelled-subtitle = Your booking has been cancelled and the host has been notified.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Decline booking
decline-heading = Decline booking
decline-subtitle = You are about to decline this booking request.
decline-reason-placeholder-guest = Let the guest know why...
decline-button = Decline booking
declined-heading = Booking declined
declined-subtitle = The booking has been declined and the guest has been notified.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Approve booking
approve-heading = Approve booking
approve-subtitle = You are about to approve this booking request.
approve-button = Approve booking
approved-heading = Booking approved
approved-subtitle = The booking has been confirmed and a confirmation email has been sent to { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Claim booking
claim-heading = Claim booking
claim-subtitle = You are about to claim this booking. You will be added as an attendee.
claim-assigned-to = Assigned to:
claim-button = Claim this booking
claimed-page-title = Booking claimed
claimed-heading = Booking claimed
claimed-subtitle = You have claimed this booking. A calendar invite has been sent to your email.
already-claimed-page-title = Already claimed
already-claimed-heading = Already claimed
already-claimed-subtitle = This booking has already been claimed by { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Booking action error

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Reschedule booking — calrs
host-resched-heading = Reschedule booking
host-resched-subtitle = This will send { $guest } an email asking them to pick a new time.
host-resched-currently = Currently:
host-resched-button = Send reschedule request
host-resched-cancel-link = Cancel

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Confirm reschedule
resched-confirm-heading = Confirm reschedule
resched-confirm-subtitle = You are about to move your booking to a new time.
resched-was = Was:
resched-new = New:
resched-button = Confirm reschedule
resched-back-to-picker = Back to time picker

# Base layout chrome (templates/base.html)

base-loader-checking = Checking availability
base-loader-please-wait = Please wait, loading the latest calendar data...
base-stop-impersonating = Stop impersonating
base-theme-toggle = Toggle theme
base-powered-by = Powered by

# Profile (templates/profile.html)

profile-pick-event-type-invite = Pick an event type to book a time.
profile-no-event-type = No event types available yet.

# Lengths of time (i18n::format_duration and format_duration_long, the
# templates' duration_label() and duration_words()): the short form labels a
# meeting ("45 min", "1 h 30"), the long one is read in sentences and by
# screen readers, with the language's plurals.
duration-short-m = { $minutes } min
duration-short-h = { $hours } h
duration-short-hm = { $hours } h { $minutes } min
duration-long-m =
    { $minutes ->
        [one] { $minutes } minute
       *[other] { $minutes } minutes
    }
duration-long-h =
    { $hours ->
        [one] { $hours } hour
       *[other] { $hours } hours
    }
duration-long-hm =
    { $hours ->
        [one] { $hours } hour
       *[other] { $hours } hours
    } { $minutes ->
        [one] { $minutes } minute
       *[other] { $minutes } minutes
    }
duration-long-d =
    { $days ->
        [one] { $days } day
       *[other] { $days } days
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = with one of
faces-and-more = and { $count } more
landing-with-everyone = with everyone
# The usual hours beside the host's name: landing-hours-heading over a
# timetable, one row per schedule: the days with the short weekday names
# (landing-days-span for a run, landing-days-every-short for the whole week,
# else a list joined with list-and; the row starts capitalised), the hours
# with landing-time-range (%1 and %2 the times). The "My time" button
# (landing-hours-toggle) rewrites the rows in the visitor's timezone, with
# landing-time-range-next when they end the next day, and the heading as
# landing-hours-heading-yours. With too many schedules, landing-hours-vary
# alone; its $days is landing-days-range, landing-days-every or a list.
# landing-host-confirms labels a meeting whose requests the host confirms by
# hand (landing-on-request-hint explains it).
landing-days-range = { $first } to { $last }
landing-days-every = every day
landing-on-request-hint = Each request is confirmed by hand before it is booked.
landing-how-it-works = Pick a topic, choose a time that suits you, and you'll get a confirmation by email.
landing-based-in = Based in { $place }
landing-speaks = Speaks { $languages }
landing-meetings = Meetings
landing-hours-vary = Usually available { $days } ({ $zone } time), hours vary by day
landing-time-range = %1 to %2
landing-time-range-next = %1 to %2 the next day
landing-other-meetings = Other meetings
landing-hours-heading = Usually available, { $zone } time
landing-hours-heading-yours = Usually available, your time
landing-hours-toggle = My time
landing-hours-toggle-hint = Show these hours in your timezone
landing-days-every-short = Every day
landing-days-span = { $first } to { $last }
landing-host-confirms = Host confirms
list-and = { $first } and { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = January
common-month-2 = February
common-month-3 = March
common-month-4 = April
common-month-5 = May
common-month-6 = June
common-month-7 = July
common-month-8 = August
common-month-9 = September
common-month-10 = October
common-month-11 = November
common-month-12 = December
common-month-short-1 = Jan
common-month-short-2 = Feb
common-month-short-3 = Mar
common-month-short-4 = Apr
common-month-short-5 = May
common-month-short-6 = Jun
common-month-short-7 = Jul
common-month-short-8 = Aug
common-month-short-9 = Sep
common-month-short-10 = Oct
common-month-short-11 = Nov
common-month-short-12 = Dec

common-weekday-long-mon = Monday
common-weekday-long-tue = Tuesday
common-weekday-long-wed = Wednesday
common-weekday-long-thu = Thursday
common-weekday-long-fri = Friday
common-weekday-long-sat = Saturday
common-weekday-long-sun = Sunday

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday }, { $month } { $day }, { $year }
common-format-date = { $month } { $day }, { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = Reschedule
email-action-cancel-booking = Cancel booking

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Hi { $name },
email-confirm-headline = Your booking has been confirmed!
email-confirm-ics-attached-plain = A calendar invite is attached.
email-confirm-ics-attached-html = A calendar invite is attached to this email.
email-confirm-need-to-cancel = Need to cancel? { $url }

# Email: guest reminder

email-reminder-subject = Reminder: { $event } at { $time }
email-reminder-headline = Your meeting is coming up.

# Email: guest cancellation

email-cancel-subject = Cancelled: { $event } — { $date }
email-cancel-headline-by-host = Your booking has been cancelled by { $host }.
email-cancel-headline-by-guest = Your booking has been cancelled.
email-cancel-ics-attached-plain = A calendar cancellation is attached.
email-cancel-ics-attached-html = A calendar cancellation is attached to this email.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Note: cancellation requires at least { $duration } notice.
email-confirm-reschedule-notice = Note: rescheduling requires at least { $duration } notice.

# Event type form: Google Meet location + cancel/reschedule minimum notice
# (templates/event_type_form.html, src/google_meet.rs)

event-type-form-location-google-meet = Google Meet (auto-generated link)
event-type-form-location-google-meet-hint = A unique Google Meet link is created on confirmation, owned by the assigned host. Every host (you, or every eligible team member) must have Google Calendar connected with a write-back calendar selected.

google-meet-prereq-no-host = Google Meet requires a host with Google Calendar connected.
google-meet-prereq-no-eligible = Google Meet requires at least one eligible team member with Google Calendar connected.
google-meet-prereq-missing = Google Meet requires every host to have Google Calendar connected with a write-back calendar selected. Still missing: { $names }. Connect them at Dashboard → Calendar sources.
google-meet-unavailable-title = Google Meet is not available
google-meet-dynamic-group-unavailable = The host needs Google Calendar connected with a write-back calendar selected.

event-type-form-cancel-notice-label = Minimum notice to cancel
event-type-form-reschedule-notice-label = Minimum notice to reschedule
event-type-form-notice-help = Leave empty for no restriction.
event-type-form-resources-label = Required resources
event-type-form-resources-hint = Slots are offered only when the selected resources are available, according to the mode below.
event-type-form-resources-mode-all = All selected resources must be free
event-type-form-resources-mode-round-robin = Any one free resource is enough (it gets assigned to the booking)
event-type-form-notice-unit-minutes = minutes
event-type-form-notice-unit-hours = hours
event-type-form-notice-unit-days = days
event-type-form-booking-horizon-label = Booking horizon
event-type-form-booking-horizon-help = How many days ahead guests can book. Leave empty for no limit, 0 for today only.
event-type-form-bookable-range-label = Bookable date range
event-type-form-bookable-from = from
event-type-form-bookable-until = until
event-type-form-bookable-range-help = Only these days can be booked. Leave empty for no limit. Use overrides for different hours on single days.
event-type-form-bookable-range-past-warning = This date range has already ended. The event type is no longer listed publicly.
event-type-form-bookable-range-too-far-warning = This date range starts more than a year ahead. Guests can book at most one year in advance, so booking opens on { $date }.
event-type-form-bookable-range-horizon-warning = The booking horizon ends before this date range starts. Guests can book from { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 existing booking falls outside the bookable date range.
       *[other] { $count } existing bookings fall outside the bookable date range.
    }
event-type-form-bookable-range-bookings-link = View bookings
event-type-form-saved = Saved.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = Cancellation requires at least { $duration } notice before the meeting.
confirmed-reschedule-notice-info = Rescheduling requires at least { $duration } notice before the meeting.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = This booking can no longer be cancelled online
booking-blocked-title-reschedule = This booking can no longer be rescheduled online
booking-blocked-body = The host requires at least { $duration } of notice. If you cannot attend, please email <a href="mailto:{ $host_email }">{ $host_email }</a> directly.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Copy
dashboard-event-types-copied = Copied!
dashboard-event-types-copy-title = Copy booking link
dashboard-event-types-copy-failed = Copy failed

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Scheduling
nav-overview = Overview
nav-event-types = Event types
nav-bookings = Bookings
nav-teams = Teams
nav-section-shared-links = Shared links
nav-invite-links = Invite links
nav-section-calendars = Calendars
nav-sources = Sources
nav-section-personal = Personal
nav-settings = Profile and settings
nav-troubleshoot = Troubleshoot
nav-section-admin = Admin
nav-admin-panel = Admin panel
nav-sign-out = Sign out
nav-release-notes = View release notes
dash-skip-to-content = Skip to content
dash-open-menu = Open menu
dash-shortcuts-title = Keyboard shortcuts
dash-shortcut-search = Search this page
dash-shortcut-new = Create new
dash-shortcut-save = Save the form
dash-shortcut-close = Close menus and dialogs
dash-shortcut-help = Show this help
dash-shortcut-go = Go to { $page }
dash-shortcut-then = then
dash-close = Close
dash-copied = Link copied to clipboard
dash-copy-manual = Copy this link:
dash-confirm-again = Click again to confirm
dash-unsaved = Unsaved changes
dash-no-matches = Nothing matches your search.
dash-more-actions = More actions

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = Your browser timezone is { $detected } but your booking timezone is set to { $current }.
tz-banner-update = Update
tz-banner-dismiss = Dismiss

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Enter URL:
editor-link-default-label = link text
editor-placeholder-text = text
editor-nothing-to-preview = Nothing to preview

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Overview
overview-avail-banner-body = Your default working hours have been set to Mon–Fri, 9:00–17:00. These are used when others include you in dynamic group meetings.
overview-avail-banner-cta = Review your availability
overview-dismiss = Dismiss
overview-step-connect-calendar = Connect a calendar
overview-step-first-event-type = Create your first event type
overview-pending-approval = Waiting for your decision
overview-confirm = Approve
overview-decline = Decline
overview-copy-link = Copy booking link
overview-chart-title = Meetings per week
overview-chart-this-week = This week
overview-chart-week-of = Week of { $date }
overview-series-confirmed = Confirmed
overview-series-pending = Pending
overview-series-cancelled = Cancelled or declined
overview-view-data = View as table
overview-table-week = Week
overview-types-title = By meeting type
overview-types-other = Other types
overview-agenda-title = Coming up
overview-agenda-today = Today
overview-agenda-tomorrow = Tomorrow
overview-agenda-join = Join
overview-agenda-empty = No meetings in the next 14 days. Share your booking link to get some.
overview-agenda-all = All bookings
nav-main-label = Main
dash-shortcuts-short = Shortcuts
dash-hint-to-decide = { $count } to decide
dash-hint-failing = { $count } failing
common-format-day-date = { $weekday }, { $month } { $day }
common-format-short-date = { $month } { $day }
bookings-summary = Upcoming: { $upcoming }. Waiting for your decision: { $pending }. Times in { $tz }.
sources-state-failing = Failing
troubleshoot-previous-day = Previous day
troubleshoot-next-day = Next day
overview-new-meeting-type = New event type
overview-step-connect = Connect
overview-step-create = Create
overview-links-title = Your booking links
overview-open-calendar = Open your calendar
overview-week-title = This week
overview-week-closed = closed
overview-week-total = { $booked } booked
overview-week-short = W{ $week }
overview-time-range = { $from } to { $to }
overview-until = to { $time }
overview-expires = Expires { $when }
overview-guest-and-more = { $name }, { $count } more
overview-greeting-night = Hello, { $name }
overview-greeting-morning = Good morning, { $name }
overview-greeting-afternoon = Good afternoon, { $name }
overview-greeting-evening = Good evening, { $name }
overview-mast-date = { $date }, week { $week }
overview-sum-now = You are meeting { $guest } until { $time }.
overview-sum-today = Today you meet { $guest } at { $time }.
overview-sum-tomorrow = Tomorrow you meet { $guest } at { $time }.
overview-sum-later = Your next meeting is with { $guest } on { $day } at { $time }.
overview-sum-more-today = { $count ->
    [one] One more meeting follows later today.
   *[other] { $count } more meetings follow later today.
}
overview-sum-none = Nothing is booked in the next 14 days.
overview-sum-pending = { $count ->
    [one] One request is waiting for your answer.
   *[other] { $count } requests are waiting for your answer.
}
overview-sum-guests = { $count ->
    [one] { $name } and one other
   *[other] { $name } and { $count } others
}
overview-hero-title = Up next
overview-when-now = Now, until { $time }
overview-when-minutes = { $count ->
    [one] in 1 minute
   *[other] in { $count } minutes
}
overview-when-hours = { $count ->
    [one] in 1 hour
   *[other] in { $count } hours
}
overview-when-today-night = later tonight
overview-when-today-morning = this morning
overview-when-today-afternoon = this afternoon
overview-when-today-evening = this evening
overview-when-tomorrow-night = early tomorrow
overview-when-tomorrow-morning = tomorrow morning
overview-when-tomorrow-afternoon = tomorrow afternoon
overview-when-tomorrow-evening = tomorrow evening
overview-when-weekday-night = early { $day } morning
overview-when-weekday-morning = { $day } morning
overview-when-weekday-afternoon = { $day } afternoon
overview-when-weekday-evening = { $day } evening
overview-when-days = { $count ->
    [one] in 1 day
   *[other] in { $count } days
}
overview-pulse-held = { $count ->
    [one] One meeting in the last 30 days, { $time } with guests.
   *[other] { $count } meetings in the last 30 days, { $time } with guests.
}
overview-pulse-held-vs = { $count ->
    [one] One meeting in the last 30 days, { $time } with guests, against { $prev } the 30 days before.
   *[other] { $count } meetings in the last 30 days, { $time } with guests, against { $prev } the 30 days before.
}
overview-pulse-booked = { $count ->
    [one] One new booking came in over the same period.
   *[other] { $count } new bookings came in over the same period.
}
overview-pulse-booked-only = { $count ->
    [one] One new booking came in over the last 30 days.
   *[other] { $count } new bookings came in over the last 30 days.
}
overview-links-page = Your page
overview-agenda-nothing-else = Nothing else in the next 14 days.
overview-setup-count = { $count ->
    [one] 1 thing to set up
   *[other] { $count } things to set up
}
overview-ruler-booked = Booked
overview-ruler-pending = Waiting for a decision
overview-ruler-unavailable = Unavailable (your calendar)
overview-key-open = Open for bookings
overview-ruler-unreadable = Repeating event calrs cannot read
overview-ruler-unreadable-tip = Counted as busy to be safe. The troubleshoot view shows which event it is.
overview-figures-title = Last 30 days

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Bookings
bookings-pending-approval = Waiting for your decision
bookings-available-to-claim = Available to claim
bookings-upcoming = Upcoming bookings
bookings-guest-booked = Guest booked:
bookings-resource = Resource:
bookings-confirm = Approve
bookings-reschedule = Reschedule
bookings-decline = Decline
bookings-claim = Claim
bookings-badge-awaiting-reschedule = awaiting reschedule
bookings-badge-writeback-failed = not in your calendar
bookings-writeback-failed-detail = Calendar write-back failed: { $error }
bookings-cancel = Cancel
bookings-reason-placeholder = Reason (optional)
bookings-confirm-cancel = Confirm cancel
bookings-back = Back
bookings-empty = No upcoming bookings yet.<br>Share your { $link } so people can book time with you.
bookings-empty-link-label = event type links
bookings-search-placeholder = Search guests, emails or meetings
bookings-recent = Last 30 days
bookings-cancelled = Cancelled and declined

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Host notes
host-notes-hint = Seen by the hosts of this booking, a team member who claimed it, and an admin while acting as one of its hosts. Never shown to the guest, and never added to the invite or the calendar event.
host-notes-placeholder = For example: what was said on a call, what to prepare.
host-notes-save = Save notes
host-notes-saved = Notes saved.
host-notes-too-long = Host notes can be at most { $max } characters long.
host-notes-conflict = These notes were changed after this page was opened. The saved version is shown below; saving again replaces it with the text in the field.
host-notes-current = Saved version:
host-notes-last-edit = Last edited by { $name }, { $when }
host-notes-last-edit-anon = Last edited { $when }
host-notes-edit = Edit note
host-notes-marker = Host note
host-notes-cleared = (cleared)
host-notes-last-edit-as = Last edited by { $name } (admin, as { $host }), { $when }
dash-not-found-title = Not found
dash-not-found-body = This page does not exist, or this account cannot see it.
host-notes-from-guest = From the guest:
bookings-host-notes = Host notes:
email-detail-host-notes = Host notes:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Teams
teams-heading = Teams
teams-new = New
teams-badge-public = public
teams-badge-private = private
teams-settings = Settings
teams-view = View
teams-empty = No teams yet.
teams-empty-admin = { $link } to collaborate with your team.
teams-empty-admin-link-label = Create one
teams-empty-member = Teams are created by administrators. Ask your admin to create one and add you as a member.
teams-subtitle = People who share meetings, booked round robin or all together.
teams-search-placeholder = Filter by name or link

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Invite Links
invite-links-heading = Invite Links
invite-links-new = New internal event
invite-links-help = Generate single-use booking links for internal event types. Any authenticated colleague can create and share links here.
invite-links-hosted-by = Hosted by { $host }
invite-links-get-link = Get link
invite-links-invites = Invites
invite-links-empty = No internal event types yet.<br>{ $link } with "Internal" visibility to let any colleague generate booking links.
invite-links-empty-link-label = Create an event type
invite-links-js-generating = Generating...
invite-links-js-copied = Copied!
invite-links-js-error = Error

teams-member-count =
    { $count ->
        [one] { $count } member
       *[other] { $count } members
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Calendar Sources
sources-heading = Calendar sources
sources-add = Add
sources-last-sync = Last sync:
sources-sync-failing = Sync failing since { $since } UTC: { $error }
sources-sync-check-password = The calendar server rejected your credentials. Choose { $edit }, check your username and save your current password.
sources-sync = Sync
sources-full-resync = Full resync
sources-full-resync-title = Clear cache and re-fetch all events from server
sources-test = Test
sources-reconnect = Reconnect
sources-reconnect-title = Re-run the Google consent flow
sources-edit = Edit
sources-remove = Remove
sources-remove-confirm = Remove source '{ $name }'? This will delete all synced events from this source.
sources-no-write-calendar = No write calendar selected. Confirmed bookings stay in calrs and are not pushed to this calendar. Pick one below to enable write-back.
sources-write-calendar-read-only = The calendar bookings are written to is now read-only, so they cannot reach it. Pick one you can write to below.
sources-write-calendar-refused = That calendar cannot receive bookings: it is not one of this source's calendars, or the account cannot write to it. Pick another one.
sources-microsoft-not-ready = calrs has not finished reading this calendar yet. Until it has, you show no free time on your booking pages. This takes up to about a minute after connecting; if it lasts longer, the sync error above says why.
sources-write-bookings-to = Write bookings to:
sources-write-none = None (don't write)
sources-empty = No calendar sources connected. { $link } to check availability.
sources-empty-link-label = Add one
sources-subtitle = Calendars calrs reads to know when you are busy, and where it writes new bookings.
sources-never-synced = Never synced
sources-calendars = Calendars
sources-calendars-synced = Calendars synced: { $synced } of { $total }
source-calendars-page-title = Calendars to sync
source-calendars-heading = Calendars to sync
source-calendars-back = Back to calendar sources
source-calendars-help = Pick the calendars of { $name } that calrs syncs. Unchecked calendars are never fetched and do not block your availability.
source-calendars-select-all = Select all
source-calendars-select-none = Select none
source-calendars-write-badge = Bookings written here
source-calendars-write-hint = Confirmed bookings are written to this calendar whether or not it is synced.
source-calendars-save = Save
source-calendars-saved = Saved. Newly checked calendars are fetched at the next sync; use Sync on the sources page to fetch them now.
source-calendars-empty = No calendars found for this source yet. Run a sync to discover them.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Event Types
event-types-heading = Event types
event-types-new = New
event-types-badge-disabled = disabled
event-types-badge-internal = internal
event-types-badge-private = private
event-types-badge-resources = resources
event-types-badge-active = active
event-types-badge-expired = expired
event-types-badge-range-from = from { $date }
event-types-badge-range-until = until { $date }
event-types-send-invites = Send invites
event-types-mode-collective = collective
event-types-mode-round-robin = round robin
event-types-edit = Edit
event-types-disable = Disable
event-types-enable = Enable
event-types-embed = Embed
event-types-overrides = Overrides
event-types-team-settings = Team settings
event-types-invites = Invites
event-types-view-public = View public page
event-types-view-page = View page
event-types-delete = Delete
event-types-delete-confirm = Delete event type '{ $title }'? This cannot be undone.
event-types-duplicate = Duplicate
event-types-duplicate-title = { $title } (copy)
event-types-empty = No event types yet. { $link } to start accepting bookings.
event-types-empty-link-label = Create one
event-types-subtitle = The meetings people can book with you. Copy a link, or embed it on your site.
event-types-search-placeholder = Filter by title or link
event-types-switch-label = Accepting bookings

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Bold (Ctrl+B)
editor-italic = Italic (Ctrl+I)
editor-strikethrough = Strikethrough
editor-code = Inline code
editor-link = Insert link (Ctrl+K)
editor-toggle-preview = Toggle preview
editor-preview = Preview

# Profile and settings (templates/settings.html)

settings-page-title = Settings
settings-heading = Profile and settings
settings-subtitle = Your public profile, language, timezone and default working hours.
settings-public-page-label = Your public booking page
settings-copy = Copy
settings-copied = Copied!
settings-open = Open
settings-avatar = Avatar
settings-upload = Upload
settings-remove = Remove
settings-display-name = Display name
settings-display-name-placeholder = Your name
settings-username = Username
settings-username-hint = (used in your booking URL)
settings-username-pattern-title = Lowercase letters, numbers, and dashes only
settings-username-help = Your public booking page:
settings-title = Title
settings-title-placeholder = e.g. Software Engineer, Product Manager
settings-title-help = Shown on your public profile and in the sidebar.
settings-bio = Bio
settings-bio-placeholder = Tell people a bit about yourself...
settings-bio-help = Shown on your public booking page. Supports **bold**, *italic*, ~~strikethrough~~, `code`, and [links](url).
settings-booking-email = Booking email
settings-booking-email-help = This email will appear on your public booking pages and in email notifications. Leave empty to use your login email.
settings-booking-email-warning = Make sure this email exists on your mail provider. If it doesn't, notifications won't be delivered.
settings-timezone = Timezone
settings-timezone-help = Your availability rules and booking times are computed in this timezone.
settings-language = Language
settings-language-auto = Auto (browser default)
settings-language-help = Pick a UI language, or leave on Auto to follow your browser's setting.
settings-public-page-language = Public booking page language
settings-public-page-language-visitor = Each visitor's language
settings-public-page-language-host = Always my language
settings-public-page-language-help = Language of your public profile and booking pages, and of the emails your guests receive. "Always my language" uses the language chosen above.
settings-error-public-page-language = Pick a valid public booking page language.
settings-dynamic-group = Allow others to include me in dynamic group links
settings-dynamic-group-help = When enabled, other users can create ad-hoc collective meeting URLs that include you (e.g. { $example }).
settings-lend-resource = Lend my calendar access for resource reservations
settings-lend-resource-help = When a booking needs to reserve a shared resource (demo lab, meeting room) that your calendar account can write to, allow calrs to use your stored calendar credentials for that write.
settings-default-availability = Default availability
settings-default-availability-help = Your default working hours. Used for dynamic group links when others include you in a meeting.
settings-copy-to-all = Copy to all days
settings-copy-to-all-title = Copy the first enabled day's windows to all other enabled days
settings-add-window = Add time window
settings-remove-window = Remove window
settings-save = Save settings
settings-appearance = Appearance
settings-card-profile = Profile
settings-card-languages = Languages
settings-theme-system = System
settings-theme-light = Light
settings-theme-dark = Dark

# Sign in (templates/auth/login.html)

login-page-title = Sign in
login-heading = Sign in
login-subtitle = Sign in to your calrs account
login-sso = Sign in with SSO
login-or = or
login-email = Email
login-password = Password
login-submit = Sign in with email
login-no-account = Don't have an account? { $link }
login-register-link = Register

# Registration (templates/auth/register.html)

register-page-title = Register
register-heading = Create account
register-subtitle = Register for a new calrs account
register-domains-limited = Registration is limited to: { $domains }
register-name = Name
register-name-placeholder = Your name
register-email = Email
register-password = Password
register-password-hint = (min. 12 characters)
register-submit = Create account
register-have-account = Already have an account? { $link }
register-signin-link = Sign in

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Too many login attempts. Please try again later.
auth-error-invalid-credentials = Invalid email or password
auth-error-internal = Internal error
auth-error-registration-disabled = Registration is disabled.
auth-error-name-length = Name must be between 1 and 255 characters
auth-error-email-length = Email must be between 1 and 255 characters
auth-error-email-invalid = Please enter a valid email address
auth-error-email-domain = Email domain not allowed
auth-error-password-length = Password must be at least 12 characters
auth-error-email-taken = Email already registered
auth-sso-linked-elsewhere = An account with this email address is already linked to another SSO identity. Contact an administrator.
auth-sso-local-mfa = An account with this email address already exists and uses two-factor authentication, so it cannot be linked to SSO automatically. Contact an administrator.
auth-sso-no-account = There is no account for this email address, and new accounts are not created automatically. Contact an administrator.
auth-sso-unverified = Your identity provider has not verified your email address. Ask an administrator to verify it at the provider, then try again.
auth-sso-no-email = Your identity provider did not send an email address. Ask an administrator to share it with calrs, then try again.
auth-error-create-failed = Failed to create account

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Calendar source
source-test-sync-heading = Sync: { $name }
source-test-heading = Connection test
source-write-page-title = Set up calendar write-back
source-write-back = Back to dashboard
source-write-heading = Where should bookings go?
source-write-help = When someone books a meeting with you, calrs can automatically create the event in your calendar. Pick which calendar to write bookings to for { $name }.
source-write-save = Save
source-write-skip = Skip for now
source-write-sync-results = Sync results

source-write-event-count =
    { $count ->
        [one] { $count } event
       *[other] { $count } events
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Date overrides
overrides-heading = Date overrides
overrides-back-teams = Back to teams
overrides-back-event-types = Back to event types
overrides-intro = Add date-specific exceptions for { $title }
overrides-add-heading = Add new override
overrides-date = Date
overrides-type = Override type
overrides-type-blocked = Block entire day
overrides-type-custom = Custom hours
overrides-start-time = Start time
overrides-end-time = End time
overrides-add-submit = Add override
overrides-existing = Existing overrides
overrides-badge-blocked = blocked
overrides-badge-custom = custom hours
overrides-delete = Delete
overrides-delete-confirm = Delete this override?
overrides-empty = No date overrides yet.<br>Use the form above to block specific dates (holidays, days off) or set custom hours.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Pick an event type to book a time.
team-profile-empty = No event types available yet.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Troubleshoot
troubleshoot-empty = No event types found. { $link } to start troubleshooting availability.
troubleshoot-empty-link-label = Create one
troubleshoot-subtitle = See why time slots are available or blocked for { $title }
troubleshoot-buffer-before = { $duration } buffer before
troubleshoot-buffer-after = { $duration } buffer after
troubleshoot-min-notice = { $duration } notice
troubleshoot-blocked-override = Blocked by date override (day off)
troubleshoot-custom-hours-active = Custom hours override active (replaces weekly rules)
troubleshoot-microsoft-not-ready = Your Microsoft calendar has not finished its first sync: every time shows as busy until it has. See Calendar sources.
troubleshoot-legend-available = Available
troubleshoot-legend-calendar-event = Calendar event
troubleshoot-legend-booking = Booking
troubleshoot-legend-resource = Resource busy
troubleshoot-legend-outside = Outside hours
troubleshoot-legend-buffer = Buffer / Min. notice
troubleshoot-blocked-slots = Blocked slots
troubleshoot-none-date-blocked = This date is blocked by an availability override (day off). No slots available.
troubleshoot-none-custom-hours = Custom hours override active but no matching windows. Check your override settings.
troubleshoot-none-no-rules = No availability rules for this day of the week. This event type is not bookable on { $date }.
troubleshoot-none-all-bookable = No blocked slots during availability hours. All times are bookable.
troubleshoot-label-outside = Outside availability
troubleshoot-label-available = Available
troubleshoot-label-min-notice = Min. notice ({ $duration })
troubleshoot-label-beyond-horizon = Beyond booking horizon ({ $days } days)
troubleshoot-label-outside-date-range = Outside the bookable date range
troubleshoot-label-buffer = Buffer ({ $duration })
troubleshoot-label-resource-busy = Resource busy: { $names }
troubleshoot-detail-around = Around: { $label }
troubleshoot-detail-around-booking = Around: { $guest } booking
troubleshoot-reason-calendar-event = Calendar event: { $label }
troubleshoot-reason-booking = Booking: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Invites
invites-back-teams = Back to teams
invites-back-event-types = Back to event types
invites-intro = Send invite links for { $title }
invites-capped = <strong>Input was capped at { $max } recipients per submission.</strong> Submit the rest in another batch.
invites-failed-hint = Check the server logs for details.
invites-quick-link = Quick link
invites-quick-link-help = Generate a single-use link and copy it to your clipboard.
invites-get-link = Get link
invites-or-email = Or send via email
invites-recipients = Recipients
invites-recipients-hint = (one email per line, max { $max })
invites-message = Personal message
invites-message-hint = (optional, sent to every recipient)
invites-message-placeholder = Looking forward to showing you a demo...
invites-expires-in = Expires in
invites-expires-days = { $days } days
invites-expires-never = Never
invites-allow-multiple = Allow multiple bookings per recipient
invites-send = Send invites
invites-sent-heading = Sent invites
invites-badge-expired = expired
invites-badge-used = used
invites-badge-active = active
invites-sent-by = Sent by { $name }
invites-uses = { $used }/{ $max } uses
invites-expires-at = Expires { $date }
invites-copy-link = Copy link
invites-delete = Delete
invites-delete-confirm = Delete this invite?
invites-empty = No invites sent yet. Use the form above to send a booking link to someone.
invites-js-generating = Generating...
invites-js-copied = Copied!
invites-js-error = Error

invites-sent-count =
    { $count ->
        [one] Sent { $count } invite.
       *[other] Sent { $count } invites.
    }

invites-skipped-invalid =
    { $count ->
        [one] Skipped { $count } invalid row:
       *[other] Skipped { $count } invalid rows:
    }

invites-skipped-duplicate =
    { $count ->
        [one] Skipped { $count } duplicate row:
       *[other] Skipped { $count } duplicate rows:
    }

invites-failed =
    { $count ->
        [one] { $count } invite failed (DB or SMTP):
       *[other] { $count } invites failed (DB or SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Edit calendar source
source-form-title-add = Add calendar
source-form-heading-edit = Edit calendar source
source-form-heading-add = Connect a calendar
source-form-subtitle-edit = Update the connection. Leave the password blank to keep the existing one. After changing the URL or username, run a sync to refresh the discovered calendar list.
source-form-subtitle-add = Connect a CalDAV server or Microsoft Exchange (EWS) so calrs can check availability when guests book meetings.
source-form-server-title = CalDAV or Exchange server
source-form-backend = Backend
source-form-preset = Preset
source-form-connect-google = Connect with Google
source-form-google-unavailable = Google Calendar is not available. Contact your administrator.
source-form-name = Display name
source-form-name-placeholder = My Calendar
source-form-url-caldav = CalDAV URL
source-form-url-ews = EWS endpoint URL
source-form-username = Username
source-form-password = Password
source-form-password-keep = Leave blank to keep existing
source-form-password-placeholder = App password or account password
source-form-skip-test = Skip connection test
source-form-skip-test-help = Use this if the test hangs (common with some BlueMind/Zimbra setups). You can test the connection later.
source-form-save = Save changes
source-form-add = Add calendar source
source-form-help-google-configured = Click the button below to authorize calrs to access your Google Calendar.
source-form-help-google-unconfigured = Google Calendar integration is not configured yet. Ask your administrator to set up Google OAuth2 credentials in the admin panel.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Use the DAV endpoint of your BlueMind server.<br> Typically: <code>https://mail.yourcompany.com/dav/</code><br> Username is your <strong>email address</strong> (e.g. <code>alice@yourcompany.com</code>), not just the login name.<br> If the connection test hangs, check "Skip connection test" and try syncing directly.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Use the WebDAV root, not a specific calendar URL.<br> Typically: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Use your full email in the URL path.<br> Example: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Use an app-specific password (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Use <code>https://caldav.icloud.com/</code><br> You need an app-specific password from <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Security &rarr; App-Specific Passwords).
source-form-help-zimbra = <strong>Zimbra</strong> — Use the DAV endpoint of your Zimbra server.<br> Typically: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Use the SOGo DAV endpoint.<br> Typically: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Use the server root URL.<br> Typically: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: Use the DAV endpoint of your Baikal server.<br> Typically: <code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: Use the CalDAV endpoint of your Kerio Connect server.<br> Typically: <code>https://mail.example.com/caldav/</code><br> Kerio lists every calendar you subscribe to. After adding the source, pick the ones to sync with the <em>Calendars</em> button.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Use the SOAP endpoint:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> Username is the mailbox email; password must accept HTTP Basic over TLS (enable on a service mailbox if your tenant disabled Basic).<br> Make sure to also pick <strong>Microsoft Exchange (EWS)</strong> in the Backend dropdown above.
source-form-help-google = <strong>Google Calendar</strong>: Connect via OAuth2. No password needed.<br>
source-form-help-other = Enter your CalDAV server's <strong>DAV root URL</strong> — not a specific calendar or public link.<br> calrs will auto-discover your calendars via PROPFIND (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Bold
editor-italic-short = Italic
editor-link-short = Insert link

# Team creation (templates/team_form.html)

team-form-heading = New team
team-form-name = Team name
team-form-name-placeholder = Engineering
team-form-slug = Slug
team-form-slug-hint = (URL-friendly identifier)
team-form-slug-pattern-title = Lowercase letters, numbers, and dashes only
team-form-description = Description
team-form-optional = (optional)
team-form-description-placeholder = What this team is about...
team-form-description-help = Shown on the team page. Supports **bold**, *italic*, and [links](url).
team-form-visibility = Visibility
team-form-public = Public
team-form-private = Private
team-form-visibility-help = Private teams get an invite token for sharing. Public teams are visible on the team profile page.
team-form-members = Members
team-form-members-help = You will be added as team admin automatically. Add individual users or link OIDC groups.
team-form-search-placeholder = Search users or groups...
team-form-search-users = Users
team-form-search-groups = OIDC Groups
team-form-you = (you)
team-form-submit = Create team

# Team settings (templates/team_settings.html)

team-settings-page-title = Settings
team-settings-subtitle = Team settings: team admins can edit these.
team-settings-public-url = Public URL
team-settings-public-url-help = Anyone can book via this link.
team-settings-invite-link = Invite link
team-settings-invite-link-help = Share this link to give people access to this private team's booking page.
team-settings-avatar = Team avatar
team-settings-profile = Profile
team-settings-description-placeholder = Tell people about this team...
team-settings-description-help = Shown on the team's public booking page. Supports **bold**, *italic*, and [links](url).
team-settings-visibility-help = Public teams are listed on the team profile page. Private teams require an invite link to access.
team-settings-members-help = Manage who belongs to this team. Add individual users or link OIDC groups for automatic sync.
team-settings-time-off-help = Members' planned time off, shown in your time zone, { $timezone }. Their notes stay private.
team-settings-role-member = Member
team-settings-role-admin = Admin
team-settings-oidc-group = OIDC group
team-settings-remove = Remove
team-settings-save = Save changes
team-settings-danger-zone = Danger zone
team-settings-danger-help = Permanently delete this team. Event types will be unlinked (not deleted). This cannot be undone.
team-settings-delete = Delete this team
team-settings-delete-confirm = Delete team '{ $name }'? This cannot be undone.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Edit event type
etf-heading-new = New event type
etf-disabled-banner = This event type is disabled, so nobody can book it yet.
etf-team = Team
etf-team-hint = (optional — leave empty for personal event type)
etf-team-personal = Personal
etf-scheduling-mode = Scheduling mode
etf-mode-round-robin = Round Robin — assign to one available member
etf-mode-collective = Collective — all members must be available
etf-scheduling-mode-help = Round Robin assigns to one available member (least busy first). Collective requires all members to be free at the same time.
etf-title = Title
etf-title-placeholder = 30min intro call
etf-slug = Slug
etf-slug-placeholder = auto-generated from title
etf-description-placeholder = A quick introductory call to discuss...
etf-description-help = Shown on the booking page. Supports **bold**, *italic*, and [links](url).
etf-location = Location
etf-location-link = Video call (static URL)
etf-location-jitsi = Jitsi (auto-generated room)
etf-location-webhook = Webhook (custom provider)
etf-location-phone = Phone
etf-location-in-person = In person
etf-location-custom = Custom
etf-location-details = Details
etf-location-details-placeholder = https://meet.example.com/my-room
etf-pattern-placeholder = Leave empty to use the org default pattern
etf-duration = Duration (minutes)
etf-slot-interval = Slot interval (minutes)
etf-slot-interval-placeholder = Same as duration
etf-slot-interval-help = How often slots start. Leave blank to match duration.
etf-required-members = Required members
etf-required-members-help = All checked members must be free for a slot to be offered. Uncheck members you want to exclude (their availability will be ignored).
etf-member-priority = Member Priority
etf-member-priority-help = Higher priority members are assigned bookings first when available. Same priority = balanced by recent booking count.
etf-member-timezone-title = Member's timezone. Their personal working hours are interpreted in this TZ.
etf-priority-high = High
etf-priority-medium = Medium
etf-priority-low = Low
etf-section-availability = Availability
etf-timezone-help = The hours below are interpreted in this timezone. For team event types, pick the team's working timezone (not necessarily the creator's).
etf-reset-default = Reset to my default
etf-reset-default-title = Replace these hours with your profile-default availability
etf-availability-prefilled = Pre-filled from your { $link }. You can override it here for this event type.
etf-availability-prefilled-link = default availability
etf-section-buffers = Buffers & notice
etf-buffer-before = Buffer before (min)
etf-buffer-after = Buffer after (min)
etf-min-notice = Minimum notice
etf-min-notice-help = How far in advance someone must book.
etf-section-limits = Booking limits
etf-first-slot-only = One slot per day
etf-first-slot-only-help = Only show the earliest available time each day.
etf-freq-limit = Limit booking frequency
etf-freq-limit-help = Limit how many times this event can be booked per period.
etf-add-limit = Add limit
etf-section-options = Booking options
etf-requires-confirmation = Requires confirmation
etf-requires-confirmation-help = Bookings will be pending until you approve them from the dashboard.
etf-sms = SMS notifications
etf-sms-off = Off, no phone number asked
etf-sms-optional = Optional, guests may leave a number
etf-sms-required = Required, guests must leave a number
etf-sms-help = Texts the guest when their booking is confirmed, moved, cancelled, or about to start, in addition to email. Guests who leave the field empty simply get no SMS. Requires an SMS gateway in the { $link }.
etf-admin-panel-link = admin panel
etf-additional-guests = Additional guests
etf-guests-none = Guests cannot add others
etf-additional-guests-help = Allow the person booking to invite additional attendees who will receive the calendar invite.
etf-default-view = Default calendar view
etf-view-month = Month — calendar grid with slot list
etf-view-week = Week — 7-day columns with time slots
etf-view-column = Column — days listed with inline slots
etf-view-week-short = week
etf-view-column-short = column
etf-default-view-help = The view guests see by default. They can switch views anytime.
etf-conflict-calendars = Conflict calendars
etf-conflict-calendars-help = Select which calendars to check for conflicts. If none is selected, your busy calendars are checked, which leaves out calendars colleagues shared with you: select every calendar that should block, shared ones included.
etf-no-resources = No shared resources configured yet. Add one (demo lab, meeting room) in the { $link } to require it here.
etf-section-access = Access & notifications
etf-visibility-public = Public — visible on your profile
etf-visibility-internal = Internal — any colleague can generate invite links
etf-visibility-private = Private — invite link only
etf-visibility-help = Controls who can see and book this event type.
etf-vis-internal = Internal
etf-reminder = Booking reminder
etf-reminder-none = No reminder
etf-reminder-help = Send a reminder email to both you and your guest before the meeting.
etf-guest-footer = Email footer
etf-guest-footer-placeholder = e.g. Questions? Phone: +1 555 0100
etf-guest-footer-help = Added at the end of every email the guest receives about this booking, in every language. Replaces the default footer set by the admin. Bold, italic and links only.
etf-dynamic-group = Dynamic Group Link
etf-dynamic-group-help = Create an ad-hoc meeting link that checks availability for you and other users.
etf-dynamic-group-search = Search for a user to add...
etf-dynamic-group-note = Only users who allow dynamic group links are shown.
etf-dynamic-group-url = Group link URL
etf-watcher-teams = Watcher teams
etf-watcher-teams-help = Selected teams will be notified when bookings are made. Members can claim bookings to join as an attendee.
etf-watcher-team-locked = Not one of your teams, so it stays attached
etf-watcher-team-private = A private team
etf-save = Save changes
etf-create = Create event type
etf-js-loading = Loading...
etf-js-no-default = No default set
etf-js-reset-done = Reset!
etf-js-error = Error
etf-js-remove-limit = Remove limit
etf-period-day = Per day
etf-period-week = Per week
etf-period-month = Per month
etf-period-year = Per year

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = No days set
etf-hint-every-day = Every day
etf-fmt-day-one = %1 day
etf-fmt-day-other = %1 days
etf-fmt-hours = %1h
etf-fmt-minutes = %1min
etf-hint-buffer-both = %1min before, %2min after
etf-hint-buffer-before = %1min buffer before
etf-hint-buffer-after = %1min buffer after
etf-hint-notice = %1 notice
etf-hint-no-buffers = No buffers, book anytime
etf-hint-max = Max %1
etf-hint-period-day = /day
etf-hint-period-week = /week
etf-hint-period-month = /month
etf-hint-period-year = /year
etf-hint-no-limits = No limits
etf-hint-confirmation-required = Confirmation required
etf-hint-auto-confirmed = Auto-confirmed
etf-hint-extra-guests-one = up to %1 extra guest
etf-hint-extra-guests-other = up to %1 extra guests
etf-hint-view = %1 view
etf-hint-reminder = reminder %1 before
etf-hint-no-reminder = no reminder

etf-guests-up-to =
    { $count ->
        [one] Up to { $count } additional guest
       *[other] Up to { $count } additional guests
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } hour before
       *[other] { $count } hours before
    }

etf-reminder-days =
    { $count ->
        [one] { $count } day before
       *[other] { $count } days before
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Creating a <strong>public</strong> event type &mdash; anyone with the link can book.
etf-preset-private = Creating a <strong>private</strong> event type &mdash; only people you invite can book.
etf-preset-internal = Creating an <strong>internal</strong> event type &mdash; any colleague can share the booking link.
etf-preset-team = Creating a <strong>team</strong> event type &mdash; bookings are distributed across team members.
etf-pattern-hint = Optional pattern override. Tokens: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Leave empty to use the organisation default configured by an admin.
etf-pattern-random-warning = This pattern has no <code>{"{"}random{"}"}</code> token. Two bookings of this event type on the same day will share the same room and the second guest can walk into the first guest's meeting. Use stable rooms only if that's what you want.
etf-webhook-hint = Per-booking meeting URL is fetched from the webhook configured by an admin under Admin &rarr; Meeting webhook. No URL needed here.

# Admin panel (templates/admin.html)

admin-page-title = Admin
admin-action-refused = Action refused:
admin-error-last-admin = This is the last enabled admin. Promote or enable another admin first.
admin-logo = Company logo
admin-logo-help = Displayed on public booking pages. PNG, JPEG, GIF or WebP, max 2 MB.
admin-logo-light = Light theme
admin-logo-dark = Dark theme
admin-logo-dark-help = Optional. Shown when the visitor uses the dark theme; without it the light logo is used in both themes.
admin-logo-refused = The logo was not saved. Upload a PNG, JPEG, GIF or WebP image of at most 2 MB.
admin-favicon = Favicon
admin-favicon-help = Shown in browser tabs and bookmarks. Recommended: a square PNG of at least 32×32 pixels, max 512 KB. Without one, the calrs crab is shown.
admin-favicon-saved = Favicon saved.
admin-favicon-refused = The favicon was not saved. Upload a PNG, JPEG, GIF or WebP image of at most 512 KB.
admin-upload-save-failed = The file could not be written to the server's data directory. The server log has the details.

# User and team avatar uploads (#307)
avatar-upload-refused = The picture was not saved. Upload a PNG, JPEG, GIF or WebP image of at most 2 MB.
avatar-upload-save-failed = The picture could not be saved on the server. Try again later, or ask your administrator to check the server log.
admin-company-link = Company link
admin-company-link-help = Logo links to this URL on public booking pages. Leave empty for no link.
admin-theme = Theme
admin-theme-help = Choose a color theme for all pages. The dark/light toggle is separate; themes adapt to both modes.
admin-theme-default = Default
admin-theme-default-desc = Clean blue
admin-theme-nord-desc = Arctic frost
admin-theme-dracula-desc = Dark purple
admin-theme-gruvbox-desc = Retro warm
admin-theme-solarized-desc = Ethan's classic
admin-theme-tokyo-desc = Neon cityscape
admin-theme-custom = Custom
admin-theme-custom-desc = Your colors
admin-custom-colors = Custom colors
admin-color-accent = Accent
admin-color-accent-hover = Accent hover
admin-color-bg = Background
admin-color-surface = Surface
admin-color-text = Text
admin-save-theme = Save theme
admin-users = Users
admin-user-filter = Filter by name or email…
admin-badge-admin = admin
admin-badge-disabled = disabled
admin-impersonate = Impersonate
admin-demote = Demote
admin-promote = Promote
admin-disable = Disable
admin-enable = Enable
admin-delete = Delete
admin-no-users-match = No users match your filter.
admin-no-users = No users yet.
admin-groups = Groups
admin-group-filter = Filter by group name…
admin-group-name = Group name
admin-weight = weight:
admin-no-groups-match = No groups match your filter.
admin-no-groups = No groups synced yet. Groups are automatically synced from your OIDC provider.
admin-auth-settings = Auth settings
admin-registration-enabled = Registration enabled
admin-allowed-domains = Allowed email domains
admin-allowed-domains-hint = (comma-separated, leave empty for any)
admin-save-auth = Save auth settings
admin-system-settings = System settings
admin-base-url = Base URL
admin-base-url-help = Public URL of this instance. Used for OIDC redirects and links in emails (approve/decline, cancel, reminders).
admin-private-hosts = Private-host allowlist
admin-private-hosts-help = Comma-separated hostnames allowed to resolve to private/reserved IPs for CalDAV/EWS sources (SSRF guard opt-out). Only add hosts you control (e.g. a calendar server on the same Docker network). Leave empty to keep the guard active for all hosts.
admin-trusted-proxies = Trusted proxies
admin-trusted-proxies-help = Addresses or CIDR ranges of the reverse proxies whose X-Forwarded-For header is believed when telling clients apart for the rate limits. Leave empty for the default (loopback, private, unique local and link-local ranges: a proxy on the same host or Docker network). Enter none when calrs is reached directly, so a client cannot claim another address.
admin-trusted-proxies-everyone = Trusted proxies: “{ $entry }” would trust every address, so any client could claim to be anyone. List your proxy’s address or range instead.
admin-trusted-proxies-invalid = Trusted proxies: “{ $entry }” is not an IP address or CIDR range.
admin-german-formal = German form of address
admin-german-formal-du = Informal (du)
admin-german-formal-sie = Formal (Sie)
admin-german-formal-help = How pages and emails address visitors whose browser asks for German. Users who picked a language in Profile & Settings keep theirs.
admin-unset-env = Unset the environment variable to edit this from here.
admin-save-system = Save system settings
admin-status = Status:
admin-status-enabled = enabled
admin-status-disabled = disabled
admin-status-disabled-paren = (disabled)
admin-status-configured = configured
admin-status-not-configured = not configured
admin-via-environment = (via environment)
admin-issuer = Issuer:
admin-client-id = Client ID:
admin-instance = Instance:
admin-oidc-settings = OIDC settings
admin-oidc-enabled = OIDC enabled
admin-issuer-url = Issuer URL
admin-client-id-label = Client ID
admin-client-secret = Client secret
admin-keep-current-hint = (leave empty to keep current)
admin-keep-current-set-hint = (leave empty to keep current, currently set)
admin-keep-unchanged = Leave empty to keep unchanged
admin-oidc-auto-register = Auto-register new users from OIDC
admin-save-oidc = Save OIDC settings
admin-google = Google Calendar (OAuth2)
admin-save-google = Save Google OAuth2 settings
admin-captcha = Captcha
admin-instance-url = Instance URL
admin-site-key = Site key
admin-secret = Secret
admin-widget-url = Widget script URL
admin-widget-url-help = Override if the CDN is blocked. Changes take effect immediately after saving.
admin-wasm-url = Widget WASM URL
admin-wasm-url-help = Where the widget loads its solver from. Set it to the WASM file your Cap server serves to keep booking pages from contacting cdn.jsdelivr.net. Leave empty for the default.
admin-captcha-wasm-url-invalid = The widget WASM URL must be an absolute http(s) URL.
admin-captcha-disable-help = Leave instance URL, site key and secret empty to disable captcha on booking pages.
admin-save-captcha = Save captcha settings
admin-resources = Resources
admin-resources-help = Shared bookable resources (demo lab, meeting rooms) backed by a calendar feed. Attached to event types, a busy resource blocks bookings.
admin-resource-stats = Events cached: { $events } &middot; Attached to { $attached } event type(s)
admin-never = never
admin-resource-sync-failed = (last attempt failed: { $error })
admin-writeback-enabled = Write-back: enabled ({ $via })
admin-writeback-readonly = Write-back: read-only
admin-teams-allowed = Teams allowed:
admin-teams-allowed-none = none (global admins only)
admin-sync-now = Sync now
admin-test-write = Test write
admin-delete-resource-confirm = Delete this resource? Event types using it will stop checking it.
admin-name = Name
admin-name-help = Leave empty to fetch the name from the feed.
admin-feed-url = ICS feed URL (publish address)
admin-feed-url-help = BlueMind: the resource calendar's public or private calendar address.
admin-caldav-url = CalDAV collection URL (for write-back)
admin-caldav-url-help = Optional. For BlueMind it is derived automatically from the feed URL.
admin-caldav-username = CalDAV username
admin-caldav-password = CalDAV password
admin-resource-teams = Teams allowed to use this resource
admin-resource-teams-help = Team admins of these teams can attach this resource to their team event types. Empty: global admins only.
admin-no-teams = No teams yet.
admin-save-resource = Save resource
admin-add-resource = Add resource
admin-jitsi = Jitsi (auto-generated meeting links)
admin-jitsi-help = When an event type's location is set to "Jitsi (auto-generated room)", calrs builds a fresh room URL per booking by appending the pattern below to your Jitsi base URL. No external API call is needed.
admin-display-name = Display name
admin-jitsi-display-name-placeholder = e.g. Meet DYB
admin-jitsi-display-name-help = Shown to guests on the slot picker and booking form. Defaults to "Video call" if empty.
admin-room-pattern = Room name pattern
admin-jitsi-disable-help = Leave the base URL empty to disable Jitsi auto-generation.
admin-save-jitsi = Save Jitsi settings
admin-meeting-webhook = Meeting webhook (bring-your-own provider)
admin-webhook-url = Webhook URL
admin-webhook-display-name-placeholder = e.g. Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Shown to guests instead of the generic "Video call" badge.
admin-authentication = Authentication
admin-auth-none = None
admin-auth-hmac = HMAC-SHA256 (X-Calrs-Signature header)
admin-shared-secret = Shared secret
admin-webhook-disable-help = Leave the URL empty to disable the meeting webhook.
admin-save-webhook = Save webhook settings
admin-smtp = SMTP settings
admin-smtp-test-sent = Test email sent.
admin-smtp-test-failed = Test email could not be sent. Check the server logs and your SMTP settings.
admin-smtp-env-error = SMTP environment configuration error:
admin-smtp-host = Host:
admin-smtp-from = From:
admin-smtp-enabled = SMTP enabled
admin-host = Host
admin-port = Port
admin-tls-mode = TLS mode
admin-tls-starttls = STARTTLS (port 587)
admin-tls-implicit = Implicit TLS (port 465)
admin-tls-none = None, unencrypted (local MTA only)
admin-smtp-username-hint = (leave empty for an unauthenticated relay)
admin-from-email = From email
admin-from-name = From name
admin-save-smtp = Save SMTP settings
admin-send-test-email = Send a test email to
admin-send-test-email-hint = (defaults to your account email)
admin-send-test-email-btn = Send test email
admin-smtp-clear-confirm = Delete the database SMTP configuration?
admin-clear-db-config = Clear database config
admin-sms = SMS settings
admin-sms-help = Optional. SMS is only sent for bookings on event types where "SMS notifications" is turned on, and only when the guest left a phone number.
admin-sms-test-sent = Test message sent.
admin-sms-test-checked = Credentials accepted.
admin-sms-test-error = The SMS gateway refused the request.
admin-sms-captcha-warning = The booking form is public and the recipient number comes from the guest, so SMS without a captcha is an open relay someone else can bill you for. Configure the captcha above, and restrict destination countries in your gateway's own settings.
admin-sms-sent-today = Sent today:
admin-sms-segments-today = Billed segments today:
admin-sms-unknown-today = No answer from the gateway, counted against the limit:
admin-sms-of-cap = of { $cap }
admin-sms-config-error = SMS configuration error:
admin-sms-gateway = Gateway:
admin-sms-account = Account:
admin-sms-sender = Sender:
admin-sms-enabled = SMS enabled
admin-sms-gateway-label = Gateway
admin-required-on-switch = Required when switching gateway
admin-sms-docs = { $provider } API documentation
admin-sms-country = Default country code
admin-sms-country-hint = (used when guests enter a local phone number)
admin-sms-daily-cap = Daily limit
admin-sms-daily-cap-hint = (billed SMS segments per UTC day for the whole instance, 0 for no limit)
admin-sms-daily-cap-help = A message of up to 160 characters is one segment, or up to 70 when it holds a character outside the GSM alphabet; a longer message is billed one segment per 153 characters (67), and test messages count too. Past the limit calrs stops texting and keeps sending email, so bookings never fail because the SMS budget ran out.
admin-save-sms = Save SMS settings
admin-send-test-sms = Send a test message to
admin-send-test-sms-hint-check = (leave empty to only check the credentials)
admin-send-test-sms-hint-e164 = (E.164 format)
admin-test-gateway = Test gateway
admin-sms-clear-confirm = Delete the database SMS configuration?
admin-sms-allow-all = Let any user enable SMS on their event types
admin-sms-allow-all-help = Off by default: SMS spends credit on the account configured here, so only admins may switch an event type into an SMS mode.
admin-save-policy = Save policy
admin-guest-footer = Guest email footer
admin-guest-footer-help = A short text added at the end of every email sent to guests and attendees: confirmations, reminders, cancellations and so on. Emails to the host, and to a team member who claimed the booking, are not changed.
admin-guest-footer-default = Default footer
admin-guest-footer-default-help = Used when an event type has no footer of its own. The same text is sent in every language. Bold, italic and links only.
admin-guest-footer-allow-all = Let all users set a footer on their own event types
admin-guest-footer-allow-all-help = Off by default: the footer goes out under this instance's name, so only admins may write one. A footer set on an event type replaces the default above.
admin-save-guest-footer = Save footer

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Copy
admin-copied = Copied
admin-sections = Admin sections
admin-tab-overview = Overview
admin-tab-users = Users
admin-tab-access = Sign-in and security
admin-tab-notifications = Email and SMS
admin-tab-meetings = Meeting links
admin-tab-resources = Resources
admin-tab-branding = Branding
admin-tab-system = System
admin-att-title = Needs attention
admin-mast-users = { $count ->
    [one] { $count } user
   *[other] { $count } users
}
admin-mast-bookings = { $count ->
    [one] { $count } booking
   *[other] { $count } bookings
}
admin-mast-attention = { $count ->
    [one] { $count } thing needs attention.
   *[other] { $count } things need attention.
}
admin-mast-clear = Nothing needs attention.
admin-sev-failing = Failing
admin-sev-missing = Missing
admin-sev-off = Off
admin-sev-exposed = Exposed
admin-sev-expiring = Expiring
admin-sev-stale = Stale
admin-fig-title = Key figures
admin-chart-week-short = W{ $week }
admin-chart-now = now
admin-chart-ended-key = Cancelled or declined, counted under each week
admin-pct = { $value }%
admin-att-review = Review
admin-att-smtp-error = The SMTP configuration from the environment is invalid: no email is sent.
admin-att-smtp-missing = Email is not configured: guests and hosts get no confirmation, reminder or cancellation emails.
admin-att-smtp-disabled = Email sending is turned off.
admin-att-sources-failing = Calendar sources failing to sync
admin-att-writeback = Upcoming bookings missing from the host's calendar
admin-att-sms-captcha = SMS is configured without a captcha: the public booking form can be used to send paid messages.
admin-att-resources-failing = Resource feeds failing to sync
admin-att-pending-expiring = Pending requests expiring within 24 hours
admin-att-sources-stale = Calendar sources not synced for over 24 hours
admin-att-base-url = The public base URL is not set: links in emails and single sign-on redirects may not work.
admin-kpi-bookings = Bookings, last 30 days
admin-kpi-prev = Previous 30 days: { $count }
admin-kpi-upcoming = Upcoming meetings
admin-kpi-upcoming-week = Next 7 days: { $count }
admin-kpi-pending = Pending requests
admin-kpi-pending-expiring = Expiring within 24 hours: { $count }
admin-kpi-pending-none = Nothing awaits approval
admin-kpi-pending-ok = None expires within 24 hours
admin-kpi-active = Active users
admin-kpi-active-sub = Signed in within 30 days, out of all enabled accounts
admin-chart-weekly = Bookings per week
admin-chart-weekly-help = Bookings made each week over the last 12 weeks, by their current status.
admin-series-confirmed = Confirmed
admin-series-pending = Pending
admin-series-ended = Cancelled or declined
admin-chart-bar-label = Week of { $week }: { $confirmed } confirmed, { $pending } pending, { $ended } cancelled or declined
admin-chart-table = Show as a table
admin-chart-week = Week of
admin-chart-total = Total
admin-chart-empty = No booking in the last 12 weeks.
admin-status-title = Bookings by status
admin-status-empty = No booking yet.
admin-st-cancelled = Cancelled
admin-st-declined = Declined
admin-svc-title = Services
admin-svc-email = Email (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Single sign-on (OIDC)
admin-svc-google = Google Calendar
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Self-registration
admin-svc-jitsi = Jitsi meeting links
admin-svc-webhook = Meeting webhook
admin-svc-base-url = Public base URL
admin-state-error = error
admin-top-event-types = Most booked event types
admin-top-hosts = Busiest hosts
admin-top-help = Confirmed bookings made in the last 90 days.
admin-top-empty = No confirmed booking in the last 90 days.
admin-top-team = team
admin-health-title = Calendar health
admin-health-help = Sync state of every calendar source, and bookings that could not be written to a host's calendar.
admin-health-healthy = Healthy
admin-health-failing = Failing
admin-health-stale = Not synced for 24 h
admin-health-disabled = Turned off
admin-health-writeback-count = Write-back failures
admin-health-no-sources = No calendar source is connected yet.
admin-health-failing-title = Sources failing to sync
admin-health-col-source = Source
admin-health-col-owner = Owner
admin-health-col-error = Last error
admin-health-col-since = Failing since
admin-health-attempts = Failed attempts: { $count }
admin-health-owner-hint = Availability keeps being computed from the last good sync. The owner sees the error on their Calendar sources page and is emailed when it persists.
admin-health-writeback-title = Bookings missing from the host's calendar
admin-health-col-booking = Booking
admin-health-col-host = Host
admin-health-col-retry = Retry
admin-health-retrying = retrying
admin-health-retry-exhausted = retries exhausted
admin-health-resources-title = Resource feeds failing to sync
admin-inv-title = Inventory
admin-inv-users = User accounts
admin-inv-users-sub = Admins: { $admins }, disabled: { $disabled }
admin-inv-signin-sub = Password: { $local }, SSO: { $sso }
admin-inv-new-users = New accounts, 30 days
admin-inv-mfa-sub = Local accounts with two-factor enrolled
admin-inv-teams = Teams
admin-inv-groups-sub = OIDC groups: { $count }
admin-inv-event-types = Event types
admin-inv-event-types-sub = Enabled: { $enabled }, team: { $team }
admin-inv-bookings = Bookings
admin-inv-bookings-sub = Confirmed: { $count }
admin-inv-sources = Calendar sources
admin-inv-sources-sub = Enabled: { $count }
admin-inv-resources-failing = Failing feeds: { $count }
admin-inv-sms = SMS, last 30 days
admin-inv-sms-today = today: { $count }
admin-users-filter-label = Filter users
admin-filter-all = All
admin-filter-admins = Admins
admin-filter-disabled = Disabled
admin-filter-never = Never signed in
admin-provider-local = Password
admin-provider-oidc = SSO
admin-col-user = User
admin-col-role = Role
admin-col-signin = Sign-in
admin-col-last = Last sign-in
admin-col-created = Joined
admin-col-actions = Actions
admin-user-actions = Actions for { $name }
admin-role-user = member
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Delete permanently
admin-users-shown = %1 of %2 users

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = Permanently delete user { $email }?{"\u000A"}{"\u000A"}This removes their user record, scheduling account, calendar sources, event types, and all data uniquely owned by them. Past bookings will be deleted with their event types.{"\u000A"}{"\u000A"}For OIDC/SSO users: if auto-register is enabled, this person will be re-created on their next login.{"\u000A"}{"\u000A"}This cannot be undone.
admin-system-settings-help = Public URL and network-security settings. These can also be set with the environment variables <code>CALRS_BASE_URL</code> and <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. When an environment variable is set it <strong>takes precedence</strong> over the value below.
admin-set-by-env = set by environment ({ $var }), overriding the stored value
admin-google-help = To enable Google Calendar integration, create OAuth2 credentials at <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. Enable the <strong>CalDAV API</strong> (reading busy times and write-back) and the <strong>Google Calendar API</strong> (Google Meet links), then add { $redirect_uri } as an authorized redirect URI.
admin-room-pattern-help = Available tokens: <code>{"{"}username{"}"}</code> (host), <code>{"{"}event{"}"}</code> (event type slug), <code>{"{"}date{"}"}</code> (YYYYMMDD), <code>{"{"}random{"}"}</code> (8 chars). Default: { $default }.
admin-room-pattern-warning = Without <code>{"{"}random{"}"}</code> the room name is predictable: two guests booking the same event type on the same day end up sharing a room and can see each other's meeting. Stable rooms are allowed (e.g. one personal room per host), but only enable this if you understand the trade-off.
admin-meeting-webhook-help = When an event type's location is set to "Webhook (custom provider)", calrs POSTs the booking payload to this URL on confirmation and expects a JSON body <code>{"{"}"url": "https://..."{"}"}</code> back.
admin-auth-hmac-help = With HMAC, calrs sends <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> over the raw request body.
admin-tls-none-warning = Pick <strong>None</strong> only for a relay on this machine that offers no STARTTLS, or whose certificate is self-signed. Mail, and any credentials, cross the wire in the clear.
admin-smtp-env-error-help = Fix the <code>CALRS_SMTP_*</code> environment variables, or unset them to manage SMTP from the database here.
admin-smtp-env-managed = Managed via <strong>environment variables</strong> (overrides the database). Edit the <code>CALRS_SMTP_*</code> variables to change it, or unset them to manage SMTP from here.
admin-smtp-env-help = Alternatively, configure via environment variables (which override this): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> or <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Only <code>CALRS_SMTP_HOST</code> and <code>CALRS_SMTP_FROM_EMAIL</code> are required; omit the username and password to relay through a local MTA without authentication.
admin-sms-env-error-help = Fix the <code>CALRS_SMS_*</code> environment variables, or unset them to manage SMS from the database here.
admin-sms-env-managed = Managed via <strong>environment variables</strong> (overrides the database). Edit the <code>CALRS_SMS_*</code> variables to change it, or unset them to manage SMS from here.
admin-sms-env-help = Alternatively, configure via environment variables (which override this): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>Twilio trial mode is on</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Guests receive Twilio's predefined <code>sms_appointment_reminders</code> template, not the real message, and only numbers verified in your Twilio console will be reached. This is a testing aid for trial accounts. Unset the variable before taking bookings.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Pick the protocol your server speaks. EWS targets on-prem Exchange 2019/2016/2013.

admin-sms-going-live = <strong>Before going live:</strong> restrict destination countries in your gateway (Twilio calls this Geo Permissions), keep the account prepaid without auto-recharge, and leave the captcha on. Those three between them bound what an SMS pumping attempt can cost you.

troubleshoot-heading = Troubleshoot availability

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = Name and slug are required.
form-error-team-name-length = Name must be at most 255 characters.
form-error-team-description-length = Description must be at most 5000 characters.
form-error-slug-charset = Slug must contain only lowercase letters, numbers, and dashes.
form-error-slug-reserved = This slug is reserved. Please choose a different one.
form-error-team-slug-taken = A team with this slug already exists.
form-error-title-required = Title is required to generate a slug.
form-error-event-type-slug-taken = An event type with this slug already exists.
form-error-event-type-slug-taken-team = An event type with this slug already exists in this team.
form-error-event-type-title-required = A title is required.
form-error-event-type-title-length = The title must be at most 255 characters.
form-error-event-type-duration = The duration must be a whole number of minutes, from 1 to 1440 (24 hours).
form-error-event-type-number = Buffers, minimum notice, reminder and additional guests must be whole numbers, 0 or more.
form-error-event-type-horizon = The booking horizon must be a whole number of days, 0 or more. Leave it empty for no limit.
form-error-location-required = Location details are required (e.g. a video call link, phone number, or address).
form-error-bookable-range-order = The end date must be on or after the start date.
form-error-bookable-range-invalid = Enter dates as YYYY-MM-DD.
form-error-not-team-admin = You are not a team admin of this team.
form-error-no-account = No scheduling account found. Please contact an administrator.
form-error-all-fields-required = All fields are required.
form-error-encryption = Encryption error.
form-error-connection-failed = Connection failed: { $error }. Check the URL and credentials, or check "Skip connection test" to save anyway.

# Settings page flash (src/web/mod.rs)

settings-saved = Settings saved.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = Name must be between 1 and 255 characters.
settings-error-username-length = Username must be at least 2 characters.
settings-error-username-taken = This username is already taken.
settings-error-booking-email = Please enter a valid booking email address.
settings-error-save-failed = Failed to save settings.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = Team not found or you are not a team admin.
error-team-not-found = Team not found.
error-event-type-not-found = Event type not found.
error-decrypt-failed = Failed to decrypt stored credentials.
error-source-not-found = Source not found.
error-source-no-password = Source has no stored password.
error-oauth-invalid-state = Invalid state parameter. Please try again.
error-oauth-no-code = No authorization code received.
error-oauth-not-configured = Google OAuth2 not configured.
error-no-scheduling-account = No scheduling account found.
error-private-event-type-not-found = Private event type not found.
error-access-denied = Access denied.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = This slot is no longer available.
error-slot-too-soon = This slot is no longer available (too soon).
error-slot-beyond-horizon = This slot is beyond the booking window.
error-slot-not-yet-bookable = This slot is not open for booking yet.
error-invite-required = This event type requires an invite link.
error-invite-invalid = Invalid invite link.
error-invite-expired = This invite link has expired.
error-invite-used = This invite link has already been used.
error-invalid-date = Invalid date.
error-invalid-time = Invalid time.
error-invalid-date-format = Invalid date format.
error-invalid-time-format = Invalid time format.
error-too-many-bookings = Too many booking attempts. Please try again in a few minutes.
error-too-many-requests = Too many requests. Please try again later.
error-no-members-available = No team members are available for this slot.
error-dynamic-group-public-only = Dynamic group links are only available for public event types.
error-user-not-found = User not found.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Captcha verification failed
bae-title-invalid-booking = Invalid booking details
bae-title-unavailable = Not available right now
bae-title-cannot-approve = Cannot approve this booking
bae-title-invalid-link = Invalid link
bae-title-invalid-or-expired = Invalid or expired link
bae-title-booking-not-found = Booking not found
bae-title-already-approved = Already approved
bae-title-already-declined = Already declined
bae-title-already-cancelled = Already cancelled
bae-title-booking-cancelled = Booking cancelled
bae-title-booking-declined = Booking declined

# Booking action error page: bodies

bae-body-go-back = Please go back and try again.
bae-body-unavailable = The host isn't accepting more bookings for this date. Please pick a different date, or check back later.
bae-body-resource-gone = A required resource is no longer available for this time. Ask the guest to pick another slot.
bae-body-no-claim-token = No claim token provided.
bae-body-claim-invalid = This claim link is no longer valid.
bae-body-booking-gone = This booking no longer exists.
bae-body-decline-link-invalid = This decline link is invalid, has expired, or the booking has already been processed.
bae-body-cancel-link-invalid = This cancellation link is invalid, has expired, or the booking has already been cancelled.
bae-body-cancel-link-invalid-short = This cancellation link is invalid or has expired.
bae-body-reschedule-link-invalid = This reschedule link is invalid, has expired, or the booking has already been processed.
bae-body-approval-link-invalid = This approval link is invalid or has expired.
bae-body-already-approved = This booking has already been approved.
bae-body-already-declined = This booking has already been declined.
bae-body-already-cancelled = This booking has already been cancelled.
bae-body-was-cancelled = This booking was cancelled.
bae-body-declined-by-host = This booking has been declined by the host.

# Booking form validation (src/web/mod.rs)

validate-name-length = Name must be between 1 and 255 characters.
validate-email-length = Email must be between 1 and 255 characters.
validate-email-invalid = Please enter a valid email address.
validate-notes-length = Notes must be 5000 characters or less.
validate-date-too-far = Cannot book more than one year in advance.
validate-guest-footer-too-long = The email footer must be 500 characters or less.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = Additional guests are not allowed for this event type.
guests-too-many =
    { $max ->
        [one] You can add at most one additional guest.
       *[other] You can add at most { $max } additional guests.
    }
guests-invalid-email = Invalid additional guest email: { $email }
dynamic-group-min-usernames = Dynamic group links require at least two usernames.
dynamic-group-user-not-found = User "{ $username }" not found.
dynamic-group-user-opted-out = User "{ $username }" has not enabled dynamic group links.

error-slot-unavailable-member = This slot is no longer available ({ $username } has a conflict).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Request expired: { $event }, { $date } at { $time } ({ $tz }). The host did not reply, please book another time.
email-pending-expired-status = Request expired
email-pending-expired-headline = Your booking request has expired: the host did not respond in time. Please pick another time.
email-pending-expired-action = Pick another time
bae-body-host-busy = The host (or a required team member) is no longer free at this time. Ask the guest to pick another slot.
bae-body-host-not-synced = A host's Microsoft calendar has not finished its first sync, so calrs cannot tell whether this time is free. Try again in a minute, or check the source's sync error under Calendar sources.
bookings-error-generic = Something went wrong.
bookings-error-no-bookable-dates = This event type has no bookable dates left, so the guest could not pick a new time. Extend its date range first.
bookings-error-reschedule-pending = The guest was already asked to pick a new time and has not answered yet.
bookings-error-reschedule-resend-too-soon = The request was emailed to the guest less than an hour ago. Try again later.
bookings-resend-reschedule = Resend request
bookings-resend-reschedule-hint = Email the guest the same link again (once an hour at most)
troubleshoot-detail-pending-request = { $title } (pending request)
troubleshoot-detail-claimed-booking = { $title } (claimed booking)
troubleshoot-detail-unsupported-recurrence = { $calendar } (a repeat rule calrs cannot read, counted as busy from its start)
etf-pending-blocks-slot = Pending requests block the time slot
etf-pending-blocks-slot-help = While a request waits for your answer, nobody else can book that time, on this event type or any of your others.
etf-pending-expiry = Request expiry
etf-pending-expiry-help = A request you have not answered by then is declined automatically and the guest is asked to pick another time. It comes sooner when the meeting gets too close for anyone else to book the slot. You get one reminder halfway.
etf-pending-expiry-never = Never

etf-pending-expiry-hours =
    { $hours ->
        [one] After { $hours } hour
       *[other] After { $hours } hours
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Sent by
# Sender display name of guest emails: the host, then the instance name (#221).
email-sender-via = { $host } via { $instance }
email-date-at-time = { $date } at { $time }
email-detail-phone = Phone:
email-detail-expires = Expires:
email-detail-new-date = New date:
email-detail-new-time = New time:
email-detail-previous = Previous:
email-detail-requested = Requested:
email-detail-originally = Originally:
email-detail-organizer = Organizer:
email-detail-booked-by = Booked by:
email-detail-invited-by = Invited by:
email-detail-message = Message:
email-action-approve = Approve
email-action-decline = Decline
email-action-pick-new-time = Pick a new time
email-host-approve-line = Approve: { $url }
email-host-decline-line = Decline: { $url }
email-host-approval-dashboard = Log in to your dashboard to confirm or decline this booking.
email-host-new-subject = New booking: { $event }, { $guest } ({ $date })
email-host-new-heading = New booking!
email-host-new-message = { $guest } booked a slot with you.
email-host-confirmed-subject = Confirmed: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Booking confirmed
email-host-confirmed-message = You approved the booking with { $guest }.
email-host-confirmed-footer = The event has been added to your calendar.
email-host-sync-failure-subject = Action needed: calendar not updated for { $event } ({ $date })
email-host-sync-failure-heading = Your calendar was not updated
email-host-sync-failure-intro = This booking moved, but calrs could not update the event on your Google Calendar. The guest has the new time; your calendar still shows the old one.
email-host-sync-failure-action = Open the event in Google Calendar and move it to the time above. Move the existing event rather than recreating it, or the Google Meet link the guest already has stops working.
email-writeback-failure-subject = Action needed: { $event } ({ $date }) is not on your calendar
email-writeback-failure-heading = A booking is missing from your calendar
email-writeback-failure-intro = calrs could not add this booking to your calendar, even after several attempts. The booking is confirmed and the guest has the invitation.
email-writeback-failure-action = Add the event to your calendar yourself so you do not miss it, and check the calendar source in calrs. calrs keeps retrying for a few more hours; you will not get this email again for this booking.
email-detail-error = Error:
email-source-failure-subject = Action needed: calendar source "{ $source }" is not syncing
email-source-failure-heading = A calendar source stopped syncing
email-source-failure-intro = calrs has not been able to sync this calendar source for over an hour. Your booking pages still offer slots, but they are based on the last successful sync, so events added or moved since then are not taken into account.
email-source-failure-action = Check the source on the Calendar sources page: an expired password or revoked access is the usual cause. You will only hear about this source again if it recovers and then fails again.
email-detail-source = Calendar source:
email-detail-failing-since = Failing since:
email-host-reminder-subject = Reminder: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Upcoming booking
email-host-reminder-message = Reminder: you have a booking with { $guest } coming up.
email-host-cancel-subject = Cancelled: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = You cancelled this booking.
email-host-cancel-message-by-guest = { $guest } cancelled their booking.
email-host-approval-subject = Action required: { $event }, { $guest } ({ $date })
email-host-approval-heading = Action required
email-host-approval-message = { $guest } wants to book a slot with you.
email-host-approval-reminder-subject = Reminder: { $guest } is waiting for your answer ({ $event }, { $date })
email-host-approval-reminder-heading = Reminder: action required
email-host-approval-reminder-message = { $guest } is still waiting for your answer. If you do not respond, the request will be declined automatically on { $deadline }.
email-host-approval-footer = You can also manage this from your dashboard.
email-host-expired-subject = Expired: { $event } with { $guest } ({ $date })
email-host-expired-heading = Booking request expired
email-host-expired-message = Nobody answered the request from { $guest } before its deadline, so it was declined automatically and the guest was told to pick another time.
email-host-expired-footer = You can change how long requests wait in the event type settings.
email-host-reschedule-request-subject = Reschedule request: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } wants to reschedule their booking.
email-watcher-claim-subject = Claim available: { $event }, { $guest } ({ $date })
email-watcher-claim-message = A new booking is available to claim. Click below to join as an attendee.
email-watcher-claim-link = Claim this booking: { $url }
email-watcher-claim-footer = You can also claim from your dashboard.
email-claim-confirmed-subject = Booking claimed: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = You will be added as an attendee on this meeting.
email-attendee-greeting = Hi,
email-attendee-message = You've been added as an attendee to a booking.
email-attendee-rescheduled-message = A booking you attend has moved to a new time.
email-attendee-cancelled-message = A booking you attend has been cancelled.
email-attendee-cancelled-subject = Cancelled: { $event }
email-original-booking-cancelled = Your original booking is cancelled as well.
email-pick-new-time-subject = Reschedule: { $event }, please pick a new time
email-pick-new-time-message = { $host } needs to reschedule your booking. Please pick a new time.
email-pick-new-time-link = Pick a new time: { $url }
email-rescheduled-message = Your booking has been rescheduled by { $host }.
email-reschedule-approved-message = { $host } has confirmed the new time of your booking.
email-rescheduled-ics-attached-plain = An updated calendar invite is attached.
email-rescheduled-ics-attached-html = An updated calendar invite is attached to this email.
email-need-to-reschedule = Need to reschedule? { $url }
email-invite-subject = { $host } invited you to book: { $event }
email-invite-message = { $host } has invited you to book: { $event }
email-invite-link = Click the link below to choose a time:
email-invite-action = Choose a time
email-cancel-reason-calendar-deleted = The calendar event was deleted by the host.

# Embed snippet generator (templates/embed.html)
embed-page-title = Embed — { $title }
embed-heading = Embed: { $title }
embed-subtitle = Generate a snippet to embed this event type on your own website.
embed-warn-internal = Heads up: this event type is <strong>internal</strong>. Embedded visitors will need a valid invite link to book — the generated snippet won't carry one. Consider switching visibility to public for direct embedding.
embed-warn-private = Heads up: this event type is <strong>private</strong>. Embedded visitors will need a valid invite link to book — the generated snippet won't carry one. Consider switching visibility to public for direct embedding.
embed-warn-private-team = Heads up: this team is <strong>private</strong>. Embedded visitors can't book without the team invite link — the generated snippet won't carry one. Consider switching the team to public for direct embedding.
embed-need-username = You need to set a <strong>username</strong> before you can embed this event type — the embed link is { $path }. { $link } and come back.
embed-need-username-link = Set a username in settings
embed-username-placeholder = username
embed-tab-inline = Inline
embed-tab-floating = Floating button
embed-tab-element = Element click
embed-layout = Layout
embed-theme = Theme
embed-theme-auto = Auto (follow visitor)
embed-brand-color = Brand color
embed-use-org-color = Use organization color
embed-fix-time-format = Fixed time format (hides the 12h/24h switch)
embed-fixed-tz = Show times in the event's timezone (hides the timezone picker)
embed-fixed-tz-hint = Best for in-person appointments. Visitors see the event's local time, with the timezone named.
embed-button-text = Button text
embed-button-default = Book a meeting
embed-button-position = Button position
embed-pos-bottom-right = Bottom right
embed-pos-bottom-left = Bottom left
embed-pos-top-right = Top right
embed-pos-top-left = Top left
embed-button-colors = Button colors
embed-button-fg-placeholder = text
embed-button-colors-hint = Background / text
embed-show-icon = Show calendar icon
embed-element-help = Drop the snippet into your site once, then add the data attributes shown to any clickable element (button, link, div) you want to trigger the modal.
embed-snippet = Snippet
embed-loading = Loading…
embed-preview = Live preview
embed-preview-back = back to preview
embed-preview-floating-hint = Click the button to simulate the modal
embed-preview-element-hint = Demo triggers — on your site, add the data attributes from the snippet to any element. Click either one to try the modal:
embed-preview-text-link = or click this text link
embed-snippet-attr-comment = Add these attributes to any clickable element on your page:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date } at { $start } – { $end }
base-impersonating = You are impersonating { $name }
slots-rescheduling-banner = Rescheduling: { $title } (currently { $date } at { $time })
slots-invite-required-title = Booking requires an invite link
team-settings-slug-url = Used in the team URL: { $url }
team-event-type-no-teams = No teams exist yet.
team-event-type-not-team-admin = You are not a team admin of any teams.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = Google Calendar integration is not configured. Ask your administrator to set up Google OAuth2 credentials in the admin panel.
google-error-no-base-url = The public base URL is not configured. Set it via the CALRS_BASE_URL environment variable or in the admin panel under System settings before using OAuth2 flows.
google-error-authorization = Google authorization failed: { $error }
google-error-token-exchange = Token exchange failed: { $error }
google-error-account-email = Failed to fetch Google account email: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = Invalid feed URL: { $error }
admin-resource-feed-check-failed = Feed check failed: { $error }
admin-resource-caldav-invalid = Invalid CalDAV URL: { $error }
admin-resource-credentials-failed = Could not store credentials: { $error }
admin-resource-added = Resource "{ $name }" added. Cached events: { $count }.
admin-resource-updated = Resource updated. Cached events: { $count }.
admin-resource-deleted = Resource deleted.
admin-resource-not-found = Resource not found.
admin-resource-synced = Feed synced. Cached events: { $count }.
admin-resource-sync-error = Sync failed: { $error }
admin-resource-no-caldav-url = No CalDAV URL configured and none could be derived from the feed URL.
admin-resource-no-write-credentials = No write credentials available (no service account, and no opted-in member has a matching calendar source).
admin-resource-write-passed = Write test passed with { $user } (created: { $created }, cleaned up: { $cleaned }).
admin-resource-write-verified = verified
admin-resource-write-unverified = unverified
admin-resource-write-check-calendar = check the resource calendar
admin-resource-write-failed = Write test failed. Last error: { $error }
admin-base-url-invalid = Base URL must be an absolute http(s) URL, e.g. https://cal.example.com
admin-company-link-invalid = Company link must start with http:// or https://
admin-smtp-host-required = SMTP host is required.
admin-smtp-from-invalid = Please enter a valid "from" email address.
admin-smtp-port-invalid = SMTP port must be a number between 1 and 65535.
admin-smtp-tls-invalid = TLS mode must be "starttls", "tls" or "none".
admin-smtp-password-required = A password is required when configuring SMTP for the first time.
admin-sms-switch-needs-secret = Switching SMS gateway requires entering that gateway's credential.
admin-sms-settings-invalid = SMS settings: { $error }.
admin-sms-sender-format = A numeric SMS sender must be in international format, e.g. +15551234567.
admin-sms-not-configured = SMS is not configured.
admin-sms-load-failed = Could not load the SMS configuration.
admin-sms-check-accepted = Credentials accepted by the gateway.
admin-sms-bad-number = That is not a usable phone number.
admin-sms-test-body = calrs test message. Your SMS gateway works.
admin-sms-test-accepted = Test message accepted by the gateway.
admin-sms-test-over-cap = Today's SMS limit is reached, so the test message was not sent. Test messages count against the daily limit like any other.
admin-sms-test-ledger-failed = The SMS usage could not be recorded, so the test message was not sent.

## Local multi-factor authentication

mfa-title = Two-factor authentication
mfa-invalid = Verification failed. Check your password or code. Codes can only be used once; wait for a new code if needed. After too many attempts, wait 15 minutes. If setup expired, start again.
mfa-restart = Back to login
mfa-manage = Manage two-factor authentication
mfa-recovery-help = Save these recovery codes somewhere safe. They are shown only once. Each code replaces an authenticator code for one use. New recovery codes replace all previous codes.
mfa-continue = Continue to dashboard
mfa-continue-consent = Continue to the approval page
mfa-enabled = Two-factor authentication is enabled.
mfa-disabled = Two-factor authentication is disabled.
mfa-required-help = Your administrator requires two-factor authentication for local accounts. You cannot disable it.
mfa-code = Authenticator code or recovery code
mfa-regenerate = Generate new recovery codes
mfa-disable = Disable two-factor authentication
mfa-enable = Set up two-factor authentication
mfa-changes-help = Changes require your password. Disabling two-factor authentication or replacing recovery codes also requires a code and signs out your other sessions.
mfa-back = Back to settings
mfa-setup-help = Scan this QR code with your authenticator app, or enter the key below manually. Enter a six-digit code to finish setup. Setup expires after 10 minutes.
mfa-qr-alt = Authenticator setup QR code
mfa-login-help = Enter a code from your authenticator app, or use one of your saved recovery codes. This login expires after 10 minutes.
mfa-totp-code = Six-digit authenticator code
mfa-verify = Verify
mfa-policy-help = This policy applies to local accounts. SSO uses the identity provider’s MFA. Local admins must set up MFA before changing this policy. Requiring MFA signs out local sessions that have not passed MFA and requires enrollment at the next login.
mfa-policy = Local account MFA policy
mfa-optional = Optional
mfa-required = Required
mfa-save-policy = Save MFA policy

# First day of the week (#330)
week-start-label = First day of the week
week-start-inherit-site = Use site default
week-start-inherit-owner = Use owner’s default

## Booking directory and personal favorites

directory-title = Booking directory
directory-help = Find a colleague’s or team’s meeting link. Star the meetings you share often to keep them on your dashboard.
directory-search = Search by person, team or meeting title
directory-find = Search
directory-favorites-only = Favorites only
directory-favorites = Favorite meetings
directory-browse = Browse directory
directory-generate = Generate invite link
directory-invite-help = Single-use invite, valid for 7 days.
directory-add = Add { $title } to favorites
directory-remove = Remove { $title } from favorites
directory-added = Added to favorites.
directory-removed = Removed from favorites.
directory-error = This action could not be completed. Refresh the page and try again.
directory-manual-copy = Copy this link manually:
directory-empty = No meetings found. Try another search.
directory-favorites-empty = No favorites found. Star meetings in the directory to see them here.
directory-with-hosts = With { $names }

## Microsoft Graph calendar connection (independent of SSO)
microsoft-calendar-title = Microsoft 365 / Outlook.com calendar
microsoft-calendar-help = Connect your Microsoft calendar with delegated consent. Your Microsoft account can differ from your calrs sign-in account. For on-premises Exchange, use the EWS backend below.
microsoft-calendar-connect = Connect a Microsoft calendar
microsoft-calendar-unconfigured = An administrator must configure the Microsoft application before calendars can be connected.
microsoft-admin-help = Register a Web application with this exact redirect URI. Request delegated Calendars.ReadWrite, User.Read and offline_access permissions (not application permissions). Each user connects their own account. No implicit grant or public-client flow is needed.
microsoft-tenant-label = Microsoft tenant
microsoft-tenant-help = common deliberately permits work/school and personal accounts if the app registration supports both. Use organizations for work/school only, consumers for personal only, or a tenant UUID / verified domain to restrict access.
microsoft-admin-save = Save Microsoft settings
microsoft-error-impersonation = A Microsoft calendar cannot be connected while impersonating another user.
microsoft-error-start = Unable to start Microsoft authorization. Check the app configuration and HTTPS public base URL, and ensure this source belongs to your account.
microsoft-error-state = Invalid, expired or already-used Microsoft authorization state, or your session changed. Start the connection again.
microsoft-error-consent = Microsoft authorization was not completed. Start again and consent to calendar read/write, profile and offline access.
microsoft-error-connect = The Microsoft calendar could not be connected. Verify the app settings and permissions. To reconnect, choose the original Microsoft account; to use another account, add a new source.
microsoft-error-sync = Microsoft was connected, but calendar sync failed. Check that the account has an Exchange Online or Outlook.com calendar. Return to calendar sources to sync again or reconnect.
microsoft-error-selection = Microsoft was connected, but the calendar selection could not be loaded. Return to calendar sources.
microsoft-error-settings = Microsoft settings were not saved. Check the client UUID, tenant and database access. A blank secret retains the existing secret.
microsoft-error-heading = Microsoft calendar not connected
microsoft-error-settings-heading = Microsoft settings not saved
microsoft-error-back-admin = Back to the admin panel
source-test-microsoft-ok = Microsoft calendar connection OK.
source-test-microsoft-failed = Microsoft calendar connection failed. Check calendar access or reconnect.
source-test-microsoft-credentials = Microsoft calendar credentials could not be loaded. Reconnect your account.
microsoft-callback-needs-https = Set the public base URL to an HTTPS origin, with no path, to see the callback URL to register.
source-form-backend-ews = Microsoft Exchange on-premises (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Admin-managed
sources-admin-managed-title = Provisioned by the administrator
sources-locked-notice = Your administrator manages Exchange centrally. Adding additional calendar sources is disabled.
sources-locked-by-admin = Adding personal calendar sources is disabled by the administrator. Your Exchange calendar is managed centrally.
sources-managed-no-edit = This calendar source is provisioned by the administrator and cannot be edited.
sources-managed-no-remove = This calendar source is provisioned by the administrator and cannot be removed.
sources-managed-global-disabled = This source is admin-managed, but global Exchange is disabled.
admin-ews-title = Exchange (EWS): global impersonation
admin-ews-help = Configure a single Exchange Web Services endpoint and a service account holding the <code>ApplicationImpersonation</code> RBAC role. Each user's calendar is then read through impersonation, so they enter no credentials. PowerShell on Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@yourdomain</code>.
admin-ews-endpoint = Endpoint
admin-ews-managed-count = Managed sources:
admin-ews-enable = Enable global Exchange via impersonation
admin-ews-url = EWS endpoint URL
admin-ews-username = Service account username
admin-ews-password = Service account password
admin-ews-password-keep = (leave empty to keep current)
admin-ews-password-unchanged = (unchanged)
admin-ews-password-placeholder = service-account password
admin-ews-domain = Mailbox domain
admin-ews-optional = (optional)
admin-ews-domain-help = Fill in both when the addresses calrs knows (AD UPN, OIDC email) are on another domain than the Exchange mailboxes. Only an address in exactly the users' domain is rewritten, keeping its local part: <code>alice@example.local</code> → <code>alice@example.com</code>. Addresses in any other domain are used as they are. Leave both empty to impersonate each user's calrs address as it is.
admin-ews-auto = Auto-provision for all users (existing + future)
admin-ews-auto-help = When checked, every enabled user whose address is trusted gets a managed Exchange source: accounts created with calrs user create, SSO accounts whose email the identity provider verified, and addresses confirmed below. Saving here runs the batch immediately.
admin-ews-lock = Prevent regular users from adding their own calendar sources
admin-ews-lock-help = Admins bypass this lock. Existing user-added sources stay until you delete them.
admin-ews-disable-note = While the feature is off, managed sources are kept but not synced, and no booking is written to them. Switching it on again resumes them.
admin-ews-remove = Remove managed sources and clear the service password
admin-ews-remove-confirm = Delete every managed Exchange source, with the calendars and busy times calrs cached from it, and the stored service password? Global Exchange is switched off. Bookings already written into the mailboxes stay there.
admin-ews-notice-removed = Managed sources removed: { $count }. The service password is cleared and global Exchange is off. Bookings already written into the mailboxes stay there.
admin-ews-notice-https-required = The EWS endpoint must use https://: the service account password is sent with every request. Nothing was saved.
admin-ews-notice-password-cleared = Settings saved. The endpoint or the service account changed, so the stored password was cleared: it must be entered again before global Exchange works.
admin-ews-notice-source-removed = Managed source removed, with its cached calendars and busy times.
admin-ews-row-remove = Remove
admin-ews-row-remove-confirm = Remove the managed Exchange source of { $email }, with its cached calendars and busy times? Auto-provisioning creates it again at the next save, confirmation or SSO login; suspending the account keeps it off.
admin-ews-trust-no-mailbox = none (the address names no mailbox)
admin-ews-notice-selections-reset = The mailbox some managed sources read changed, so their calendars are rediscovered. Event types whose calendar selection was reset: { $count } (listed in the server log).
admin-ews-notice-reconfirm = The domain override now maps some confirmed addresses to another mailbox. Addresses to confirm again: { $count } (see the list below).
admin-ews-row-taken-over = Taken over from { $user } on { $when }
admin-ews-notice-trust-changed = Nothing confirmed: this account's address, or the mailbox it opens, changed since the page was shown. Review the list again.
sources-managed-user-untrusted = This source is admin-managed, but the account's address is not confirmed yet, so it is not synced.
sources-managed-user-suspended = This source is admin-managed, but the account is disabled, so it is not synced.
admin-ews-save = Save EWS settings
admin-ews-save-provision = Save &amp; provision all users now
admin-ews-status-title = Per-user sync status
admin-ews-status-summary = { $ok } of { $total } managed mailboxes syncing. A user with no Exchange mailbox (e.g. a local admin account) will always show an error. That is expected.
admin-ews-col-user = User
admin-ews-col-mailbox = Mailbox
admin-ews-col-last-sync = Last sync
admin-ews-col-status = Status
admin-ews-row-disabled = disabled
admin-ews-row-synced = Synced
admin-ews-row-never = Never synced
admin-ews-row-no-mailbox = No Exchange mailbox
admin-ews-notice-saved = Exchange settings saved.
admin-ews-notice-provisioned = Exchange settings saved. Managed sources created: { $count }.
admin-ews-notice-invalid-url = The EWS endpoint URL is not valid (http(s) only, no private address unless allowlisted). Nothing was saved.
admin-ews-notice-incomplete = To switch global Exchange on, fill in the endpoint URL, the service account and its password. Nothing was saved.
admin-ews-notice-provision-failed = Settings saved, but provisioning the managed sources failed. See the server log.
admin-ews-registration-warning = Self-registration is open. Accounts created that way never get a managed Exchange source, not even with "provision all users now": nothing proves they own their address. To give one of them a mailbox, confirm the address below, or run calrs user trust-email, once you know it belongs to that person.
admin-ews-from-domain = Users' domain
admin-ews-notice-override-domains = The mailbox domain override needs both domains, each a plain domain such as example.com: the domain your users sign in with and the domain of their mailboxes. Nothing was saved.
admin-ews-notice-trusted = Address confirmed. While global Exchange is on, the user's managed source is created now: see the status table.
admin-ews-row-suspended = Account disabled: not synced
admin-ews-row-untrusted = Address not confirmed: not synced
admin-ews-row-conflict = Not provisioned: another user's source already reads this mailbox
admin-ews-trust-title = Addresses to confirm
admin-ews-trust-help = These enabled accounts in the allowed email domains have an address nobody vouched for (self-registered, or created before this check existed), so they get no managed Exchange source. Confirm one only when you know the address belongs to that person: confirming lets calrs read that mailbox's calendar for them.
admin-ews-trust-confirm = Confirm
admin-ews-search = Search by user or mailbox
admin-ews-no-match = No managed mailbox or address to confirm matches this search.
admin-ews-conflicts-more = Mailbox already used by another user: showing { $shown } of { $total }.
admin-ews-http-warning = The endpoint uses http://: the service account password is sent unencrypted. Prefer https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Time off
time-off-page-title = Time off
time-off-heading = Time off
time-off-subtitle = Periods when you take no bookings. Every event type you host follows them, personal and team. Guests only see that those times are not available.
time-off-upcoming = Planned
time-off-empty = No time off planned.
time-off-kept-notice = Bookings already made in a period are kept: adding time off cancels nothing. Cancel or reschedule them from Bookings if you need to.
time-off-pending-notice = Requests waiting for your approval inside a period can no longer be approved: decline them, or delete the time off first.
time-off-in-progress = In progress
time-off-entered-in = Entered in { $timezone }
time-off-delete = Delete
time-off-delete-confirm = Delete this time off? Its times become bookable again.
time-off-add-heading = Add time off
time-off-from = From
time-off-to = To
time-off-time-optional = Time (optional)
time-off-times-help = Leave the times empty to block whole days, both dates included. Times are in your time zone, { $timezone }.
time-off-label = Note (optional)
time-off-label-help = Only you see it, here and in Troubleshoot. Guests and teammates never do.
time-off-team-admins-notice = The admins of your teams and the instance admins see the dates and times of your time off, never the note.
time-off-add-submit = Add time off
time-off-added = Time off added.
time-off-deleted = Time off deleted.
time-off-range = { $start } to { $end }
time-off-at = { $date }, { $time }
time-off-same-day = { $date }, { $start } to { $end }
time-off-from-time = { $date }, from { $time }
time-off-until-time = { $date }, until { $time }
time-off-impersonating = You are viewing this page as { $name }. Time off is read-only for you here, and the notes are hidden.
time-off-error-date = Enter the dates as YYYY-MM-DD and the times as HH:MM.
time-off-error-order = The end must be after the start.
time-off-error-too-long = A period can be at most a year long.
time-off-error-past = This period has already ended.
time-off-error-label = The note can be at most 200 characters.
time-off-error-too-many = You already have 100 periods planned. Delete some before adding more.
time-off-hint = To block dates on every event type at once, use { $link }.
troubleshoot-label-time-off = Time off
troubleshoot-legend-time-off = Time off

directory-all-favorites = All favorites
pager-label = Pages
pager-range = { $from } to { $to } of { $total }
pager-previous = Previous
pager-next = Next
admin-users-search = Search
admin-figures-cached = Booking figures computed { $seconds } s ago.

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = Connected apps
apps-heading = Connected apps
apps-subtitle = Applications you allowed to act as you, such as AI assistants connected over MCP. Revoking one ends its access at once.
apps-approved = Approved on { $date }
apps-last-used = Last used on { $date }
apps-never-used = Not used yet
apps-revoke = Revoke
apps-revoke-confirm = Revoke access for { $name }? The application has to be approved again to reconnect.
apps-revoked = Access revoked.
apps-empty = No application is connected. An MCP client asks for your approval the first time it connects.
oauth-slots = Read the bookable times of event types you manage
oauth-bookings-read = Read the bookings you host, with guest details
oauth-bookings-write = Book, cancel and reschedule bookings on event types you manage, emailing the guests
oauth-api-closed = This application asks to use the REST API, which only administrators can use on this instance. It cannot be approved.
api-tokens-page-title = API tokens
api-tokens-heading = API tokens
api-tokens-subtitle = Tokens your own scripts use to call the calrs REST API as you. A token works until it expires or you revoke it.
api-tokens-not-allowed = Only administrators can create API tokens on this instance.
api-tokens-new = New token
api-tokens-name = Name
api-tokens-name-hint = What it is for, such as CRM sync
api-tokens-scopes = Permissions
api-tokens-expiry = Expires
api-tokens-expiry-7 = In 7 days
api-tokens-expiry-30 = In 30 days
api-tokens-expiry-90 = In 90 days
api-tokens-expiry-365 = In a year
api-tokens-expiry-never = Never
api-tokens-create = Create token
api-tokens-created = Copy this token now: it is shown only once.
api-tokens-created-on = Created on { $date }
api-tokens-expires-on = Expires on { $date }
api-tokens-never-expires = Never expires
api-tokens-revoke-confirm = Revoke { $name }? Scripts using it stop working at once.
api-tokens-revoked = Token revoked.
api-tokens-empty = No API token yet.
api-tokens-error-name = Give the token a name of at most 100 characters.
api-tokens-error-scope = Choose at least one permission.
api-tokens-error-limit = You already have 20 tokens. Revoke one first.
api-tokens-docs = How to use a token is described in the REST API chapter of the calrs documentation.
api-docs-title = API reference
api-docs-subtitle = Every endpoint of the calrs REST API, described by this instance itself.
api-docs-closed = On this instance only administrators can use the REST API.
api-docs-try = To try a request, choose Authorize and paste a personal access token. This page never sends your session to the API.
api-docs-tokens = API tokens
api-docs-spec = OpenAPI document (JSON)
api-docs-guide = REST API guide
api-docs-noscript = The interactive reference needs JavaScript. The OpenAPI document describes the same API.
admin-api-tokens = API tokens
admin-api-tokens-allow-all = Let all users use the REST API
admin-api-tokens-allow-all-help = Off by default: only administrators can create personal access tokens or connect applications to the REST API through OAuth, since both read guest data. Turning this off stops the tokens and API applications of other users until it is turned on again. MCP clients are not affected.
admin-revoke-apps = Revoke connected apps ({ $count })

# Write destination per event type (#47)
etf-write-destination = Write confirmed bookings to
etf-write-destination-default = Default (source setting)
etf-write-destination-help = For this event type only. The default writes them to the write calendar of each of your sources. On a team event type, this covers only the bookings you host.
etf-write-destination-team = Each member chooses where the bookings they host are written, under { $link }.
sources-destinations-heading = Bookings by event type
sources-destinations-help = Choose the calendar each event type's confirmed bookings are written to. On a team event type this covers the bookings you host; the other members choose their own. Bookings already written move at their next write: a reschedule, an approval, a retry or a claim.
sources-destinations-saved = Saved. New bookings go to the calendars chosen here.
write-destination-not-yours = Nothing was saved: choose one of your own calendars, for an event type you host.
write-destination-unavailable = { $name } (unavailable)
write-destination-refused = This calendar refused the last booking ({ $error }), which went to the source setting instead. The next booking tries it again.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Webhooks
webhooks-back = Back to event types
webhooks-subtitle = calrs sends a signed JSON message to these addresses when a booking is made, requested, approved, declined, expires, is cancelled or moves.
webhooks-not-allowed = Webhooks are limited to administrators on this instance.
webhooks-endpoints = Endpoints
webhooks-empty = No webhooks yet. Add one below to have calrs notify another system of your bookings.
webhooks-scope = Send events for
webhooks-scope-personal = All my personal event types
webhooks-scope-event-type = Event type: { $title }
webhooks-scope-team-event-type = Event type: { $title } ({ $team })
webhooks-added-by = Added by { $name }
webhooks-state-off = Switched off
webhooks-never-sent = Nothing sent yet
webhooks-state-ok = Last delivery succeeded
webhooks-state-failing = Last delivery failed
webhooks-queued =
    { $count ->
        [one] 1 delivery waiting for a retry
       *[other] { $count } deliveries waiting for a retry
    }
webhooks-gave-up =
    { $count ->
        [one] 1 delivery given up after every retry
       *[other] { $count } deliveries given up after every retry
    }
webhooks-send-test = Send test
webhooks-enable = Switch on
webhooks-disable = Switch off
webhooks-delete = Remove
webhooks-delete-confirm = Remove this webhook? Deliveries still waiting for it are dropped.
webhooks-edit = Edit
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Signing secret
webhooks-secret-hint = (at least { $min } characters, signs every request, never shown again)
webhooks-save = Save
webhooks-add = Add a webhook
webhooks-add-submit = Add webhook
webhooks-privacy-note = Each message contains the guest's name, email, phone number and notes. Only send it to a system you trust with that data.
webhooks-notice-created = Webhook added. Use "Send test" to check that it arrives.
webhooks-notice-updated = Webhook saved.
webhooks-notice-deleted = Webhook removed.
webhooks-notice-enabled = Webhook switched on.
webhooks-notice-disabled = Webhook switched off. Deliveries still waiting for it were dropped.
webhooks-notice-test-ok = Test delivered: the endpoint answered with a 2xx status.
webhooks-error-url = Enter a full URL, such as https://hooks.example.com/calrs.
webhooks-error-https = The URL must start with https://. Plain http only works for a host on the private-host allowlist.
webhooks-error-credentials = Remove the user name and password from the URL: the signing secret authenticates calrs.
webhooks-error-secret = The signing secret must be 16 to 256 characters long.
webhooks-error-scope = You cannot add a webhook to that event type.
webhooks-error-limit = This scope already has the maximum of 10 webhooks.
webhooks-error-test = The test was not delivered. The reason is shown with the webhook.
admin-webhooks = Booking webhooks
admin-webhooks-help =
    { $count ->
        [one] 1 webhook is configured on this instance.
       *[other] { $count } webhooks are configured on this instance.
    }
admin-webhooks-allow-all = Let any user add webhooks
admin-webhooks-allow-all-help = Off by default: a webhook sends guest names, emails and phone numbers to an address of the user's choosing, so only admins may add one. Turning this off stops the webhooks other users added.
admin-webhooks-manage = Manage your webhooks
webhooks-events = Events
webhooks-events-all = All events
webhooks-event-created = Booked (confirmed)
webhooks-event-requested = Requested (waiting for approval)
webhooks-event-confirmed = Approved
webhooks-event-declined = Declined
webhooks-event-expired = Expired unanswered
webhooks-event-cancelled = Cancelled
webhooks-event-rescheduled = Rescheduled
webhooks-error-events = Pick at least one event.
webhooks-error-test-limit = Too many tests in a short time. Wait a few minutes and try again.
webhooks-added-by-former = Added by a former member
webhooks-signature-help = Each request is signed: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> is an HMAC-SHA256 of the raw body, keyed with the signing secret. The body and the checks a receiver should make are described on the Webhooks page of the calrs documentation.
webhooks-state-suspended = Suspended: the person who added it can no longer manage this event type. Take it over to resume it.
webhooks-adopt = Take over
webhooks-notice-adopted = Webhook taken over and resumed.
webhooks-event-claimed = Claimed by a watcher
webhooks-error-address = This address cannot be used: calrs only sends to public internet addresses, unless the host is on the private-host allowlist.
webhooks-adopt-help = Taking it over makes it yours and resumes it. Confirm the address it sends to and set a new signing secret: the previous one may be known to the person who added it. Deliveries still waiting are dropped.
webhooks-error-not-suspended = Only a suspended webhook can be taken over.
webhooks-error-new-secret = The URL now points to another host: enter a new signing secret too.
webhooks-url-masked-hint = (only the person who added it sees the full URL: enter it again to save)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Choose one
book-question-pick-one = Tick at least one box.
book-question-read-policy = Read the policy
book-question-new-tab = (opens in a new tab)
answer-yes = Yes
answer-no = No
answer-agreed = Agreed
answer-not-agreed = Not agreed
answer-you-agreed = You agreed
answer-you-did-not-agree = You did not agree
answer-agreed-recorded-by = Agreed, recorded by { $name }
answer-recorded-for-you-by = Recorded on your behalf by { $name }
bookings-answers = Answers
validate-notes-required = Please add a note for the host.
validate-question-required = Please answer "{ $question }".
validate-question-too-long = The answer to "{ $question }" is too long.
validate-question-unknown-option = The answer to "{ $question }" is not one of the choices offered.
validate-questions-invalid = The booking questions could not be read. Reload the page and try again.
validate-questions-too-many = An event type can ask at most { $max } booking questions.
validate-question-kind = Question { $position }: this kind of question is not available.
validate-question-kind-change = Question { $position }: a saved question keeps its kind. Remove it and add a new one instead.
validate-question-label-empty = Question { $position }: the question is empty.
validate-question-label-too-long = Question { $position }: the question is too long (200 characters, 1000 for a checkbox).
validate-question-help-too-long = Question { $position }: the help text is too long (500 characters at most).
validate-question-options-few = Question { $position }: give at least two choices.
validate-question-options-many = Question { $position }: 30 choices at most.
validate-question-option-empty = Question { $position }: a choice is empty.
validate-question-option-too-long = Question { $position }: a choice is too long (200 characters at most).
validate-question-option-duplicate = Question { $position }: two choices have the same text.
validate-question-link = Question { $position }: the policy link must be a full address starting with https:// or http://.
etf-section-booking-form = Booking form
etf-booking-form-help = Guests always give their name and email. Add the questions this event type needs: guests answer them when they book, and the answers reach you with the booking.
etf-notes-mode = Notes field
etf-notes-mode-off = Hidden
etf-notes-mode-optional = Optional
etf-notes-mode-required = Required
etf-q-empty = No questions yet.
etf-q-add = Add a question
etf-q-kind = Kind
etf-q-kind-short-text = Short text
etf-q-kind-long-text = Long text
etf-q-kind-single-choice = One choice
etf-q-kind-multiple-choice = Several choices
etf-q-kind-checkbox = Checkbox
etf-q-label = Question
etf-q-help = Help text
etf-q-required = Required
etf-q-options = Choices
etf-q-option = Choice %1
etf-q-add-option = Add a choice
etf-q-remove-option = Remove this choice
etf-q-consent = This box records consent (a privacy policy, a recording)
etf-q-link = Policy link
etf-q-link-help = Optional. Shown under the box, opens in a new tab.
etf-q-in-calendar = Write the answer into the calendar event
etf-q-in-calendar-help = Turn off for sensitive answers: whoever can read your calendar would see them.
etf-q-not-in-calendar = Not in the calendar event
etf-q-consent-word = Consent
etf-q-edit = Edit
etf-q-done = Done
etf-q-move-up = Move up
etf-q-move-down = Move down
etf-q-remove = Remove
etf-q-untitled = Untitled question
etf-q-kind-locked = A saved question keeps its kind.
etf-q-limit = At most %1 questions.
etf-q-preview = Preview the booking page
etf-q-key = Key for webhooks: %1
etf-hint-questions-one = 1 question
etf-hint-questions-other = %1 questions
etf-hint-no-questions = No questions

# Language names, for the languages a host speaks (landing.rs).
language-name-en = English
language-name-fr = French
language-name-de = German
language-name-es = Spanish
language-name-it = Italian
language-name-pt = Portuguese
language-name-nl = Dutch
language-name-pl = Polish
language-name-et = Estonian
language-name-ar = Arabic
language-name-zh = Chinese
language-name-ja = Japanese
language-name-ko = Korean
language-name-ru = Russian
language-name-uk = Ukrainian
language-name-sv = Swedish
language-name-da = Danish
language-name-nb = Norwegian
language-name-fi = Finnish
language-name-cs = Czech
language-name-ro = Romanian
language-name-el = Greek
language-name-tr = Turkish
language-name-hi = Hindi
language-name-he = Hebrew
language-name-hu = Hungarian

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Section
etf-section-placeholder = Getting started
etf-section-help = Meetings with the same section are grouped under it on the public page, shown as written.
etf-section-order-link = Change the order
settings-based-in = Based in
settings-based-in-placeholder = Paris, France
settings-based-in-help = A city or region, shown under your name on your public page.
settings-speaks = Languages you speak
settings-speaks-help = Shown under your name on your public page, in each visitor's language.
page-order-heading = Order of your page
page-order-team-heading = Order of the { $team } page
page-order-subtitle = Sections and meetings appear on the public page in this order. A meeting's section is set in its settings.
page-order-back = Back
page-order-empty = No meetings yet.
page-order-up = Move up
page-order-down = Move down
page-order-section-up = Move { $section } up
page-order-section-down = Move { $section } down
page-order-type-up = Move { $title } up
page-order-type-down = Move { $title } down
page-order-not-listed = Not on the public page (disabled, internal or private)
# Lead capture: host dashboard (templates/dashboard_leads.html)

nav-leads = Leads
leads-title = Leads
leads-heading = Leads
leads-purge-note = Auto-purged after { $days } days
leads-intro = Guests who started typing into a booking form but didn't complete the booking. Capture must be turned on globally and per event type for new rows to appear.
leads-disabled = Lead capture is currently disabled by your administrator.
leads-disabled-admin = Enable it from the <a href="/dashboard/admin" style="color: var(--accent);">admin panel</a>.
leads-stat-started = Started
leads-stat-completed = Completed
leads-stat-open = Open leads
leads-stat-conversion = Conversion
leads-col-when = When
leads-col-event = Event type
leads-col-name = Name
leads-col-email = Email
leads-col-phone = Phone
leads-col-slot = Slot
leads-col-source = Source
leads-contacted = Contacted
leads-uncontact = Undo contacted
leads-mark-contacted = Mark as contacted
leads-mark-not-contacted = Mark as not contacted
leads-archive = Archive
leads-empty = No abandoned bookings recorded.

# Lead capture: slot picker gate (templates/slots.html)

slots-lead-gate-title = Before you pick a time
slots-lead-gate-subtitle = Let { $host } know how to reach you. Your details are saved so they can follow up even if you don't finish booking.
slots-lead-gate-button = Continue to times

# Lead capture: event type form (templates/event_type_form.html)

event-type-form-lead-capture-heading = Lead capture
event-type-form-lead-capture-intro = Record what guests type into the booking form before they submit, so you can follow up if they don't finish.
event-type-form-lead-capture-admin-disabled = Lead capture is currently disabled globally by your administrator.
event-type-form-lead-capture-toggle = Capture partial bookings for this event type
event-type-form-lead-capture-help = Captured details are kept for { $days } days, then automatically deleted.
event-type-form-lead-capture-ack-label = I confirm I inform bookers their details are recorded before they submit
event-type-form-lead-capture-acknowledged = You confirmed on { $date } that guests are informed.
event-type-form-lead-capture-ack-required = Confirm that bookers are informed before turning lead capture on.
event-type-form-lead-capture-save-failed = The lead capture setting could not be saved. Nothing was changed.

# Lead capture: admin card and legal notice (templates/admin.html)

admin-legal-heading = Legal notice
admin-legal-intro = Link to your legal notice / privacy policy. It is shown to guests where their personal data is collected.
admin-legal-url-label = Legal notice URL
admin-legal-url-help = Public URL of your legal notice or privacy policy page.
admin-legal-save = Save legal notice
admin-legal-mentions-invalid = The legal notice URL must start with http:// or https://.
admin-lead-heading = Lead capture
admin-lead-intro = Globally enable capturing what guests type into booking forms before they submit. Each event type must also opt in.
admin-lead-enable = Enable lead capture globally
admin-lead-retention-label = Retention
admin-lead-retention-hint = (days before captured leads are deleted)
admin-lead-rgpd-strong = GDPR:
admin-lead-rgpd-body = You are responsible for informing bookers that their data is recorded and for providing a legal notice. Captured data is auto-deleted after the retention window.
admin-lead-save = Save lead capture settings
admin-lead-save-failed = The lead capture settings could not be saved.

# Lead capture: public booking pages footer (templates/base.html)

lead-footer-legal = Your details may be recorded — privacy notice
lead-notice-summary = Your details may be recorded
book-lead-capture-notice = What you type on this page may be saved by the host so they can follow up with you, even if you don't finish booking. It is kept for { $days } days, then deleted.
lead-notice-more = Learn more

# Lead capture: abandoned booking email (src/email/leads.rs)

email-lead-abandoned-subject = Abandoned booking: { $event }
email-lead-abandoned-heading = Abandoned booking
email-lead-abandoned-message = A guest started filling out one of your booking forms but didn't complete it. Their details are below so you can follow up.
email-lead-detail-name = Name:
email-lead-detail-email = Email:
email-lead-action-view = View leads

# Lead capture: views, search and deletion (templates/dashboard_leads.html)

leads-tab-open = Open
leads-tab-completed = Booked
leads-tab-archived = Archived
leads-search-placeholder = Name, email or phone
leads-search-button = Search
leads-unarchive = Restore
leads-delete = Delete
leads-delete-confirm = Delete this lead for good? The captured details cannot be recovered.
leads-empty-search = No lead matches that search.
leads-empty-archived = No archived leads.
leads-empty-completed = No lead has turned into a booking yet.
leads-delete-all = Delete all of these
leads-delete-all-confirm = Delete every lead in this list for good, including those beyond the first screen? The captured details cannot be recovered.

# Lead capture: export, paging, digest and anonymise settings

admin-lead-anonymize = When a guest books, blank their name, email, phone, notes and IP in the lead (the count stays for the statistics)
admin-lead-alert-after-label = Alert the host after
admin-lead-alert-after-hint = (minutes without typing, 5 to 1440)
admin-lead-digest-label = Group the alerts
admin-lead-digest-hint = (minutes between two emails per person, 0 to 1440; 0 sends one email per lead)
leads-export = Export CSV
leads-page = Page { $page } of { $pages }
leads-prev = Previous
leads-next = Next
leads-anonymised = anonymised
leads-badge-title = Leads to follow up
email-lead-digest-subject = Abandoned bookings: { $count }
email-lead-digest-message = Guests who started booking and did not finish since your last email: { $count }. Their details are below so you can follow up.
email-lead-digest-more = Others on the leads page:
