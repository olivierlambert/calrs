# Event Types

Event types are bookable meeting templates. Each one defines the duration, availability schedule, and booking rules.

## Meeting types overview

calrs supports seven distinct booking scenarios:

| Type | Who books? | How? | Assigned to | Use case |
|---|---|---|---|---|
| **Personal (public)** | Anyone | Listed on your profile | You | Freelancer's "30min intro call" |
| **Personal (internal)** | Invited guests | Any colleague generates a link | You | Senior engineer: teammates share a "Code Review" link with external contributors |
| **Personal (private)** | Invited guests | You send an invite link | You | Executive coaching for selected clients |
| **Team (public)** | Anyone | Listed on team page | Round-robin or collective | Public support call page |
| **Team (internal)** | Invited guests | Any employee generates a link | Round-robin or collective | Cross-team: Sales shares Support links with customers |
| **Team (private)** | Invited guests | Owner or team admin sends invite links | Round-robin or collective | Demo team sends links to qualified leads |
| **Dynamic group** | Anyone with the URL | Ad-hoc link: `/u/alice+bob/slug` | Event type owner | One-off sales call needing engineering support |

**Personal vs team:** Personal event types book time on your calendar only. Team event types can assign one available member by priority and workload (round-robin), or require all eligible members to attend (collective).

**Dynamic group links:** Ad-hoc collective meetings without creating a team — see [Dynamic group links](#dynamic-group-links) below.

**Multi-timezone teams:** Set the event's timezone and working window, and each member's personal hours in their own timezone. calrs combines those hours with calendar conflicts according to the scheduling mode; see [Teams > Multi-timezone teams](./teams.md#multi-timezone-teams) for details.

## Creating an event type

### From the dashboard

Go to **Dashboard > Event types > + New** and fill in:

- **Title** — display name (e.g., "30-minute intro call")
- **Slug** — URL path (e.g., `intro` gives `/u/yourname/intro`)
- **Duration** — meeting length in minutes, up to 1,440 in the form. The meeting must fit within a single availability window. For one slot from 08:00 to 19:00, set the duration to 660 minutes and use those hours for availability.
- **Slot interval** — how often slots start (optional; leave blank to match duration — see [Slot interval](#slot-interval) below)
- **Buffer before/after** — time to keep free around each meeting, in five-minute steps. Each buffer can be up to 527,040 minutes (366 days). Slot searches include conflicts on adjacent days. If an older client saved a longer buffer, edit the event type to bring it within this range before offering slots.
- **Minimum notice** — how far in advance guests must book (in minutes)
- **Requires confirmation** — if checked, bookings start as "pending" and you approve from the dashboard or the email. Two more settings appear: **Pending requests block the time slot** (on by default) and **Request expiry** (how long a request may wait before it is declined automatically). See [Confirmation mode](booking-flow.md#confirmation-mode).
- **Additional guests** — allow guests to invite additional attendees (0, 1, 3, 5, or 10 max)
- **Location** — video link, phone number, in-person address, or custom text
- **Availability schedule** — which days and hours you're available

Description fields support Markdown formatting (bold, italic, links) with a toolbar and live preview.

To share an agenda, enter it in **Description** and check **Include event type description in calendar invitations**. This option is off by default for both personal and team event types. Everyone invited, including additional guests, can read the agenda in the calendar event. It also appears in downloaded ICS files and Google Calendar events created for Google Meet.

Calendar descriptions use plain text and keep line breaks, paragraphs and link addresses. The agenda appears before guest notes. The setting does not change who can see phone numbers or answers to booking questions. Changing the description or the checkbox does not resend invitations. Future downloads, calendar writes and rescheduled invitations use the current setting and text.

![Event type edit form](images/event-type-form.png)

### From the CLI

```bash
calrs event-type create \
  --title "30min intro call" \
  --slug intro \
  --duration 30 \
  --buffer-before 5 \
  --buffer-after 5
```

## Calendar selection

When you have multiple connected calendars, you can choose **which calendars block availability** for each event type. For example, a "Work meeting" event type can check only the work calendar, while a "Personal chat" checks only the personal calendar.

From the dashboard form, select the calendars under the **Calendars** section. Every synced calendar of your sources appears there: a calendar turned off under **Calendars** on its source is never read, so it cannot block an event type. If none of the calendars an event type selected is synced any more, the event type checks every busy calendar again.

**Default behavior:** If no calendars are selected, every busy calendar is checked, as before. That leaves out calendars colleagues shared with you, which start outside the busy calendars: to check one, select every calendar that should block, shared ones included.

A Microsoft 365 calendar a colleague shared with you starts outside the busy calendars, and calrs has no setting that adds it: it counts only for the event types that select it (see [Microsoft Calendar](./microsoft-calendar.md#calendars-shared-by-colleagues)).

The other direction, **which calendar receives the confirmed bookings**, can also be chosen per event type: **"Write confirmed bookings to"** in the same section. See [CalDAV write-back](./caldav.md#per-event-type-write-confirmed-bookings-to); for a team event type, each member chooses on the Calendar sources page.

## Required resources

Event types can require [shared resources](./resources.md) (a demo lab, a meeting room). A busy resource blocks booking slots, and confirmed bookings can reserve the resource in its own CalDAV calendar.

Whether a busy resource blocks a slot depends on the resource scheduling mode: in **all** mode every attached resource must be free, while in **round-robin** mode the slot survives as long as at least one attached resource is free.

The **Required resources** section of the event type form is visible to global admins, and to team admins on team event types when their team is allowlisted for a resource. See [Shared Resources](./resources.md) for the full behavior, including the "all" vs "round-robin" scheduling modes.

## Booking questions and notes

The **Booking form** section configures short text, long text, single choice, multiple choice and checkbox questions, including consent boxes with policy links. Set required answers, reorder questions and decide which answers may be written to host calendars. The ordinary notes field can be optional, required or hidden. See [Booking Questions](./booking-questions.md) for limits, answer snapshots and privacy behavior.

## Booking reminders

Under **Access & notifications**, choose no reminder, 1 hour, 4 hours, 1 day or 2 days before the meeting. calrs emails the host and guest before confirmed bookings; [SMS reminders](./sms.md) use the same lead time when enabled. Calendar invitations also include a reminder for calendar clients that support it.

## SMS notifications

This setting applies to guests. Hosts can independently enable [alerts on their own phone](./sms.md#host-notifications).

Each event type decides whether the booking form asks the guest for a phone number, and whether it insists:

| Mode | Booking form | Effect |
|---|---|---|
| **Off** (default) | No phone field | No guest SMS |
| **Optional** | Field shown, may be left empty | Guests who leave a number are texted when the booking is confirmed, moved, cancelled, or about to start |
| **Required** | Field shown and enforced | The booking cannot be submitted without a number |

The setting only appears when an SMS gateway is configured for the instance and you are permitted to change it: by default that means global admins only. See [SMS Notifications](./sms.md).

## Guest email footer

An event type can add a short footer to every email its guests receive: confirmation, reminder, cancellation, a request awaiting approval, a decline, an expired request, "pick a new time", a reschedule, and the copies sent to additional attendees. Invite emails for the event type carry it too. Emails to you, the host, never do, and neither do the copies sent to a team member who claimed the booking.

Write it in **Access & notifications**, in the **Email footer** field. It takes the same minimal editor as the description (bold, italic, links) and at most 500 characters. Anything else you type, including HTML, is shown as plain text, and a link must start with `http://`, `https://`, `mailto:` or `tel:`; any other link is shown as text. The same text is used whatever language the guest booked in. In the plain-text part of the email, bold and italic markers are dropped and a link is written as `label (url)`.

An event type with no footer uses the instance default set by an admin in the [admin panel](./admin.md#guest-email-footer). A footer on the event type replaces that default rather than adding to it.

By default only admins see the field. An admin can let every user write footers on their own event types. Until then a member's save leaves an admin's footer untouched, and a copy a member makes with **Duplicate** starts without one.

## Availability schedule

Each event type has its own availability rules and IANA timezone. A new event type in the dashboard starts from your default availability; with no personal defaults, the initial schedule is Monday–Friday, 09:00–17:00. Editing your defaults later does not rewrite existing event types.

From the dashboard form, you can set:

- Which days of the week are available (checkboxes)
- One or more start/end windows per day (for example, 09:00–12:00 and 14:00–17:00)
- The timezone in which those hours are interpreted

The availability engine intersects these rules with synced calendar events, bookings, time off and resources. Team and dynamic-group meetings also respect participant working hours. Changing the server timezone does not redefine these schedules. See [Slot computation](#slot-computation).

### First day of the week

Choose **First day of the week** in an event type's Availability section to
set the display order in its availability editor and booking calendars. Any
weekday can be first. The same setting applies to team booking pages, embeds,
and the guest's rescheduling calendar.

By default an event type follows its owner's preference under
**Settings → Default availability**. A user can follow the site default, set
by an administrator in **Admin → System settings**. The initial site default
is Monday. Team event types follow the owner of their scheduling account,
regardless of which team administrator edits them.

This changes display order only: saved availability hours and weekly booking
frequency limits stay the same. Internally, availability rules consistently
use `0 = Sunday` through `6 = Saturday`; the new preferences use named keys
such as `mon` and `sun`.

## Booking limits

Control how slots are displayed and how often the event type can be booked.

### One slot per day

Enable **"One slot per day"** to show only the earliest available time each day. The guest sees the earliest remaining slot instead of all available windows. This is a display setting: after that slot is booked, a later slot may become the earliest available. Set a daily frequency limit of 1 if you want at most one booking per day.

### Frequency limits

Enable **"Limit booking frequency"** to cap how many bookings can be made per time period. You can combine multiple limits, for example at most 2 per day and 8 per week. Available periods: day, week, month, year. When a limit is reached, matching slots disappear from the picker and submissions are checked again. On round-robin event types, **Per team member** applies a limit to each assigned member instead of pooling the whole team.

Both settings are configured via toggle switches in the **Booking limits** card of the event type form.

## Booking horizon

**Booking horizon** caps how far into the future a guest may book, as a rolling window of days. A "Sales intro" might stay bookable 14 days ahead while an "Annual review" stays open indefinitely.

The field lives in the **Buffers & notice** card of the event type form:

| Value | Meaning |
|---|---|
| *(empty)* | No limit — guests can book arbitrarily far ahead. This is the default and the existing behaviour. |
| `0` | Today only. |
| `14` | Today plus the next 14 days, inclusive. |

The window is measured in the event type's own timezone, so hosts either side of the date line get the day they expect. The month arrow on the booking page disappears once the next month starts past the horizon, and `calrs event-type slots` clamps its `--days` window to match.

The limit is enforced when the booking is submitted, not just when slots are drawn, so a crafted request cannot book past it. Minimum notice and the horizon are independent: if minimum notice pushes the earliest bookable slot past the horizon, the event type simply has no bookable slots and the page shows its normal empty state.

## Bookable date range

**Bookable date range** limits an event type to fixed calendar days: a trade fair, a conference, an open-house week. Outside the range there are no slots; inside it, everything works as usual (weekly rules, overrides, buffers, minimum notice, horizon, booking limits).

The two date fields live in the **Buffers & notice** card, under the booking horizon. Both are optional and both bounds are inclusive:

| From | Until | Meaning |
|---|---|---|
| *(empty)* | *(empty)* | No limit. The default and the existing behaviour. |
| `2026-11-10` | *(empty)* | No slots before 10 November. |
| *(empty)* | `2026-11-12` | No slots after 12 November. |
| `2026-11-10` | `2026-11-12` | Only 10, 11 and 12 November. |

The range limits the date of the **appointment**, not the day the booking is made: guests can book a November fair slot today. When guests may book is still governed by minimum notice and the booking horizon, and when both a horizon and a range are set, the stricter one wins on each side. Dates are interpreted in the event type's timezone, like the weekly rules.

### Example: a trade fair

The host is at the booth in Berlin from 10 to 12 November 2026, 09:00–18:00, and only until 14:00 on the last day.

| Setting | Value |
|---|---|
| Event type | "Meet us at the fair", 30 min, in person, "Hall 4, Booth B12" |
| Timezone | `Europe/Berlin` |
| Availability | Mon–Sun 09:00–18:00 |
| Bookable date range | from 2026-11-10 until 2026-11-12 |
| [Availability override](#availability-overrides) | 2026-11-12 → 10:00–14:00 |

Guests see slots only on those three days. The booking page opens directly on November and shows "Bookable from November 10, 2026 to November 12, 2026" under the event details; the month and week arrows stay within the range.

### After the range ends

Once the end date has passed, the event type is **expired**: it disappears from your public profile and team page, its direct link (including embeds and invite links) shows "This event is no longer bookable", and the dashboard marks it with an *expired* badge. It is **not** disabled, so moving the end date forward makes it bookable and listed again.

Changing the range never cancels or moves existing bookings. If confirmed or pending bookings fall outside the new range, the form says how many after saving, with a link to your bookings. It also warns when the range has already ended, and when the booking horizon ends before the range starts (with the day booking opens).

The range is enforced when the booking or reschedule is submitted, not just when slots are drawn, so a crafted request cannot book outside it, and by `calrs booking create`. Asking a guest to pick a new time is refused while the event type has no bookable day left, since the page they would land on would have nothing to offer: extend the range first.

## Calendar views

The guest slot picker supports three views, switchable via icons in the calendar header:

| View | Description |
|---|---|
| **Month** (default) | Month calendar grid with a slot list panel on the right |
| **Week** | 7-day columns with time slots listed under each day |
| **Column** | Days listed as rows with all time slot pills inline |

The guest's chosen view is remembered in their browser. Hosts can set which view guests see by default from the **Booking options** card in the event type form.

## Slot interval

By default, slot start times are spaced by the event's **duration** — a 20-minute event produces slots at 9:00, 9:20, 9:40, and so on. The **Slot interval** field decouples start-time spacing from meeting length.

| Duration | Slot interval | Slot start times |
|---|---|---|
| 20 min | *(blank — default)* | 9:00, 9:20, 9:40, 10:00, … |
| 20 min | `30` | 9:00, 9:30, 10:00, 10:30, … *(10-minute gap between meetings)* |
| 45 min | `60` | 9:00, 10:00, 11:00, … *(rounded hourly starts)* |
| 60 min | `30` | 9:00, 9:30, 10:00, 10:30, … *(overlap-allowed cadence — slots still honour busy times and buffers)* |

Set this when you want "every half hour on the dot" or similar rounded start times regardless of meeting length. Leave blank to preserve the legacy back-to-back behaviour. Buffers and minimum notice still apply on top.

## Buffers

A booking reserves its own event type's **buffer before** ahead of its start and its **buffer after** past its end. A new booking is refused, and its slot is not offered, when its own buffered time overlaps a calendar event or another booking's buffered time. This holds across all your event types: a meeting on a type with a 30-minute buffer after keeps the next 30 minutes free, even for a type that has no buffer of its own.

Each side's buffer belongs to that side, so honouring both never counts one twice. With a 30-minute buffer before on every type, a 10:00 to 10:30 meeting and an 11:00 one fit together; a 10:30 one does not, since its buffer would start at 10:00.

Pending requests that hold their slot keep their buffers the same way. Shared resources have no buffers of their own.

Approval rechecks the pending booking's buffers too, including requests configured not to hold their slot. Buffers are elapsed minutes: a two-hour buffer still reserves two real hours when the clocks change for daylight saving.

## Slot computation

Available slots are computed by:

1. Generating candidate slots from availability rules (day of week + time range)
2. Filtering out slots that overlap with busy events from connected calendars, including recurring occurrences
3. Filtering out conflicts with confirmed bookings, slot-holding pending requests and time off, and checking participant hours
4. Filtering out slots blocked by required [shared resources](./resources.md) (all mode: any busy resource blocks; round-robin mode: blocked only when every resource is busy)
5. Applying buffer times (before and after each slot, and each existing booking's own, see [Buffers](#buffers))
6. Removing slots that violate minimum notice (too close to now)
7. Removing days past the booking horizon (too far ahead), days outside the bookable date range and slots at a frequency limit
8. If "one slot per day" is enabled, keeping only the earliest slot per day

```bash
# View available slots for the next 7 days
calrs event-type slots intro

# View slots for the next 14 days
calrs event-type slots intro --days 14
```

## Location

Event types support these location types:

| Type | Description |
|---|---|
| `link` | Static video meeting URL (Zoom, a standing Meet room, etc.) |
| `jitsi_auto` | Fresh Jitsi room URL per confirmed booking (pattern configured in Admin) |
| `webhook_auto` | calrs POSTs the booking to an admin-configured URL and uses the returned `{ "url": "..." }` |
| `google_meet` | Fresh Google Meet conference owned by the host, attached to their Google Calendar event. Requires Google Calendar OAuth2 with write-back. See [Google Calendar](./google-calendar.md#google-meet-auto-links). |
| `phone` | Phone number |
| `in_person` | Physical address |
| `custom` | Free-text description |

The location is displayed on the public booking page, in confirmation emails, and in `.ics` calendar invites.

Auto providers (`jitsi_auto`, `webhook_auto`, `google_meet`) mint the URL only when the booking is **confirmed**. Pending bookings do not get a link (so a declined request never creates a Meet or hits the webhook). The same Meet URL is kept on reschedule.

Saving an event type as `google_meet` is rejected unless every scheduling-relevant host already has Google Calendar connected with a write-back calendar selected (you, for a personal event type; every eligible team member for a team event type).

## Sections and order on your page

**Section** (optional, in the form under the description) groups meetings on your public page: meetings with the same section sit in one card titled with it, exactly as you wrote it (the field suggests the sections you already use). Meetings without a section come last, under "Other meetings"; with no section at all, the page shows a single "Meetings" card. **Change the order**, next to the field, opens `/dashboard/event-types/order`, where up and down buttons move a section or a meeting within its section. A team event type's section and order belong to the team's admins, at `/dashboard/teams/{id}/order`, and show on the team page. Visitors see the public, enabled meetings; members of a team, signed in, also see its internal and private ones on the team page. The arrange page lists them all, so each keeps its place for when it shows.

Your page also shows, beside your name (under it on a phone), your usual hours as a small timetable, one row per schedule, with a **My time** button that shows them in the visitor's timezone when it differs, and, when set in **Profile & Settings**, where you are based and the languages you speak, on one line. The hours are an approximation: for each day, from the earliest start to the latest end among the weekly hours of the meetings the page lists, so a lunch break or a meeting offered only in the morning does not show. They are left out when those meetings use different timezones. On a team page they come from the team's meetings only, not from the members' own working hours.

## Enabling/disabling

Event types can be toggled on/off from the dashboard without deleting them. Disabled event types don't show up on your public profile and return 404 on their booking page.

## Duplicating

**Duplicate** in an event type's `⋯` menu creates a copy with every setting: duration, buffers, notice, location, confirmation and visibility, weekly availability and date overrides, calendar selection, booking limits, resources, and for team event types the member priorities and watchers. The copy is titled "*Title* (copy)" under the slug `<slug>-copy` (or `-copy-2`, `-copy-3`, ... when taken) and opens in the edit form so you can change what differs. It starts **disabled**, so nobody can book it until you are done: the edit form shows a banner with an **Enable** button, and the action row on the list has one too. The original is untouched; bookings and invite links are not copied. The copy is credited to you, and if you are not allowed to turn on SMS notifications, it starts with them off even when the original has them on.

## Booking directory and favorites

Open **Shared Links → Booking directory** to find a colleague's or team's
meeting link. Search by name, username, team name or meeting title; multiple
words narrow the results (for example, `Andy TAM` or `Sales demo`). A team
meeting matches its team's name and the people who take its bookings, so
searching `Andy` also finds the round-robin demo Andy hosts; the result then
says "With Andy". Members set to weight 0 for a meeting, and suspended
accounts, do not count. Members of a private team are only searchable by other
members of that team. The directory includes enabled public and internal
meeting types that have not expired. Results are listed 50 to a page, by
owner and then title, with **Previous** and **Next** links once there are
more; the search and the **Favorites only** filter carry over between pages.

Click the star beside a meeting to add it to your personal favorites. Each
meeting type is saved separately, so you can favorite someone's consulting
meeting independently of their TAM meeting. Favorites appear on your dashboard
and in the directory's **Favorites only** view, across browsers and devices.
The dashboard shows the first 12; past that its card links to **All
favorites** in the directory.

- **Copy link** copies a public meeting's reusable booking URL.
- **Generate invite link** creates a fresh single-use invite for an internal
  meeting, valid for 7 days. If clipboard access is unavailable, the page shows
  the link for manual copying.

Favorites follow changes to meeting titles, usernames and URLs. Disabled,
expired or newly private meetings disappear from the directory and dashboard;
their favorites return if they become available again. Deleting a meeting or
user removes the corresponding favorites automatically.

Private meeting types remain in their owners' management pages. Public meetings
on private teams are omitted because their bare URLs require a separate team
invitation. Internal meetings remain shareable by authenticated colleagues,
including those hosted by private teams. Favoriting a meeting does not grant
additional booking or management permissions.

## Visibility

Event types have three visibility levels, set from the **Visibility** dropdown in the event type form:

| Level | Available for | Listed publicly? | Who can create invite links? | Badge |
|---|---|---|---|---|
| **Public** | Personal + Team | Yes | N/A (no invite needed) | *(none)* |
| **Internal** | Personal + Team | No | Any authenticated user | blue "internal" |
| **Private** | Personal + Team | No | Event type owner only | indigo "private" |

### Internal event types

Internal visibility is designed for **cross-team and cross-person booking within an organization**. It is available for both personal and team event types.

**Typical use case (team):** A Support team creates an internal "Support Call" event type. When a Sales rep needs to put a customer in touch with Support, they go to the **Invite Links** page, click **"Get link"** next to "Support Call", and paste the generated URL in a Slack message or email to the customer. The customer clicks the link, picks a slot, and books — the link expires after 7 days and can't be reused.

**Typical use case (personal):** A senior engineer creates an internal "Code Review" event type. Any teammate can generate a one-time link from the Invite Links page and share it with an external contributor who needs a review session.

The **Invite Links** page (`/dashboard/invite-links`) lists all internal event types across the organization, both personal and team. Each event type has:

- **Get link** — generates a single-use invite link (expires in 7 days) and copies it to clipboard
- **Invites** — opens the full invite management page for custom expiry, multi-use links, and guest pre-fill

> **Internal vs private:** Internal lets **any colleague** generate links on the fly — ideal for cross-org services like support, IT help desk, or personal event types that colleagues need to share on your behalf. Private restricts link distribution to the **event type owner only** — better when you want controlled access. See [Teams > Private teams vs internal vs private event types](./teams.md#private-teams-vs-internal-vs-private-event-types) for a detailed comparison.

### Private event types

Private event types are hidden from public pages and only accessible via invite links sent by the event type owner or team admin.

**Typical use case:** A demo team creates a private team event type. Sales reps send personalized invites to qualified leads. The demo is automatically assigned to the least-busy team member via round-robin.

### Invite links

Both internal and private event types use **booking invites** to grant access:

1. Go to **Dashboard > Event Types** (or **Invite Links**) and click **Invite**
2. Fill in the guest's name, email, and an optional personal message
3. Choose an expiration (7, 14, or 30 days, or never) and whether to allow multiple bookings
4. Click **Send invite** — the guest receives an email with a personalized booking link

The invite link takes the guest directly to the slot picker with the invite token embedded. Their name and email are pre-filled on the booking form. The token is validated at every step (expired, used-up, or invalid tokens are rejected).

To invite several people, use **Bulk invites** and enter one email address per line, up to 100 recipients. Each recipient gets a separate single-use link. The result reports sent, skipped and failed recipients so you can correct an address or retry a delivery.

### Invite management

The invite management page (`/dashboard/invites/{event_type_id}`) shows:

- A **"Get link"** button at the top for one-click link generation — generates a single-use invite URL and copies it to your clipboard. No email form needed
- A form to send invites via email (with guest name, email, message, expiry, and usage options)
- A list of sent invites with status badges:
  - **Active** — invite is valid and unused (or has remaining uses)
  - **Expired** — past the expiration date
  - **Used** — all uses consumed (for single-use invites)
- Copy button to reuse the URL of a sent invite
- Delete button to revoke an invite

## Availability overrides

Block specific dates or set custom hours per event type — perfect for holidays, conferences, or one-off schedule changes.

Go to **Dashboard > Event Types > Overrides** and add:

- **Block entire day** — no slots available on that date (e.g., company holiday)
- **Custom hours** — replace the weekly rules with specific time windows for that date (e.g., 08:00–12:00 only)

Multiple custom hour windows can be added for the same date (e.g., morning + afternoon with a lunch break). Overrides are visible in the **Troubleshoot** view with a banner showing when they're active.

To block the same dates on every event type at once, use time off instead.

## Time off

**Dashboard > Time off** holds the periods when you take no bookings at all: holidays, a conference, an afternoon at the dentist. Every event type you host follows them, without touching each one's overrides:

- your personal event types lose the slots in the period;
- on a **round-robin** team event type you are skipped and your teammates still take the bookings. Round robin ranks members by their bookings in the last 30 days, so when you are back you take more bookings than your teammates until you have caught up;
- on a **collective** team event type the slot is gone, since everyone has to be there;
- a guest's reschedule onto the period and the approval of a request that falls in it are refused, as for a conflicting calendar event.

A period is a start date and an end date, both included, with optional times to block part of a day (from 14:00, or until 12:00). Times are in your profile time zone; a period keeps the zone it was entered in, and the list says so if you change your profile zone later. An optional note is shown only to you, on the Time off page and in **Troubleshoot**, where the period appears as "Time off". Guests only ever see that the times are not available. The admins of your teams see that you are away, the dates and times without the note, in a read-only Time off section of the team settings page; other teammates see nothing. The Time off page says so under the note field. An admin viewing your dashboard as you sees your periods read-only, without the notes.

Bookings already made inside a new period are **kept**: adding time off cancels nothing. Cancel or reschedule them from **Bookings** if you need to. A request still waiting for your approval inside a period can no longer be approved (the host is busy at that time): decline it, or delete the time off first. Ended periods drop off the list and are deleted 30 days after they end. On the overview, time off closes the hours it covers in the week strip.

If your calendar already has an "Out of office" event on a calendar marked busy, it blocks every event type too; time off is for when it does not, or when you would rather not put it in your calendar.

From the CLI: `calrs user time-off add <EMAIL> --from 2026-12-21 --to 2026-12-24 --label "Ski"` (see the [CLI reference](./cli-reference.md#calrs-user)).

## Public URLs

![Public profile page](images/profile.png)

- **Profile:** `/u/yourname` — lists all enabled, non-private event types
- **Slot picker:** `/u/yourname/slug` — shows available time slots
- **Booking form:** `/u/yourname/slug/book?date=...&time=...` — booking form for a specific slot
- **Invite booking:** same URLs with `?invite={token}` — for private event types accessed via invite links
- **Dynamic group:** `/u/alice+bob+carol/slug` — collective availability across multiple users (see below)

## Dynamic group links

Dynamic group links let you create ad-hoc collective meetings by combining usernames in the URL — no team setup required.

### How it works

Take any public event type URL and add other usernames with `+`:

```
/u/alice/intro                → individual booking (Alice only)
/u/alice+bob/intro            → collective booking (Alice & Bob)
/u/alice+bob+carol/intro      → collective booking (Alice, Bob & Carol)
```

The first username owns the event type. Their event type settings (duration, buffer, availability rules) define the meeting. All participants' calendars are checked — only slots where **everyone** is free are shown.

![Dynamic group slot picker](images/dynamic-group-slots.png)

### Building a dynamic group link

From the event type edit page, public personal event types show a **Dynamic Group Link** card at the bottom. Type a username to search — only users who have opted in are shown. Click to add them, and the URL is built live with a copy button.

![Dynamic group link builder](images/dynamic-group-card.png)

### Opt-out

Users can disable being included in dynamic group links from **Profile & Settings**. The checkbox "Allow others to include me in dynamic group links" is enabled by default. When disabled, the user won't appear in the search dropdown and any URL containing their username will show an error.

### CalDAV write-back

When a dynamic group booking is confirmed:

- The event is written to the **first user's** (event type owner's) CalDAV calendar
- Other participants are added as `ATTENDEE` in the ICS event
- CalDAV servers that support scheduling (Nextcloud, SOGo, etc.) automatically propagate the invite to participants' calendars

### Constraints

- Only works with **public** event types (not internal or private)
- Requires at least **two usernames** in the URL
- All users must have `allow_dynamic_group` enabled

## Embedding a booking page

See [Embedding Booking Pages](./embedding.md) for complete inline, floating-button and click-trigger examples.

**Embed** on an event type (personal or team) opens a snippet generator for your own website: an inline calendar (`Calrs.inline`), a floating button (`Calrs.floatingButton`), or any element with a `data-calrs-link` attribute. The generator writes the `config` object for you:

| Option | Values | Effect |
|---|---|---|
| `layout` | `month`, `week`, `column` | Calendar view the embed opens on |
| `theme` | `auto`, `light`, `dark` | Color scheme |
| `brand` | hex color | Accent color |
| `timeFormat` | `"24"`, `"12"` | Fixes the time format and hides the 12h/24h switch |
| `fixedTimezone` | `true` | Shows and books times in the event type's timezone (else its owner's), ignores the visitor's browser zone, and replaces the timezone picker with a line naming the zone. Useful for in-person appointments |

`timeFormat` and `fixedTimezone` are off by default, so existing snippets behave as before. They apply inside the embed only (the page must be loaded with `embed=1`). The timezone is resolved on the server at each visit, so an embed follows the event type if you change its timezone later. A guest who reschedules from their email link uses the regular reschedule page, with its timezone picker.
