# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/), and this project adheres to [Semantic Versioning](https://semver.org/).

## Features at a glance

| Feature | Version | Description |
|---|---|---|
| CalDAV sync | 0.1.0 | Connect Nextcloud, BlueMind, Fastmail, iCloud, Google, etc. |
| Availability engine | 0.1.0 | Free/busy computation from availability rules + calendar events |
| Event types | 0.1.0 | Bookable meeting templates with duration, buffers, minimum notice |
| SQLite storage | 0.1.0 | Single-file WAL-mode database, zero ops |
| CLI | 0.1.0 | Full command set: init, source, sync, calendar, event-type, booking |
| Booking with conflict detection | 0.1.2 | Validates against both calendar events and existing bookings |
| Email notifications | 0.1.3 | SMTP emails with `.ics` calendar invites (REQUEST/CANCEL) |
| SMTP configuration | 0.1.3 | `calrs config smtp` — stored in SQLite, optional |
| Web booking page | 0.2.0 | Axum server with slot picker, booking form, confirmation page |
| Server-side slot computation | 0.2.0 | Same availability engine as CLI, exposed via HTTP |
| Local authentication | 0.3.0 | Email/password with Argon2, server-side sessions, HttpOnly cookies |
| User roles | 0.3.0 | Admin/user with extractors, first user becomes admin |
| User management CLI | 0.3.0 | `calrs user create/list/promote/demote/set-password` |
| Registration controls | 0.3.0 | Enable/disable registration, restrict by email domain |
| User-scoped URLs | 0.3.0 | Public pages at `/u/{username}` and `/u/{username}/{slug}` |
| Booking cancellation | 0.3.0 | Cancel from dashboard with optional reason + email notification |
| Pending bookings | 0.3.0 | `requires_confirmation` — host approves/declines from dashboard |
| Web dashboard | 0.3.0 | Event types, pending approvals, upcoming bookings |
| OIDC authentication | 0.3.1 | SSO via Keycloak (authorization code + PKCE, auto-discovery) |
| Admin dashboard | 0.3.1 | User management, auth settings, OIDC config, SMTP status |
| Event type management UI | 0.3.1 | Create/edit from dashboard with availability, location, confirmation |
| Location support | 0.3.1 | Video link, phone, in-person, or custom — in pages, emails, `.ics` |
| OIDC group sync | 0.3.2 | Groups synced from Keycloak `groups` JWT claim on SSO login |
| Group event types | 0.4.0 | Combined availability (any member free) + round-robin assignment |
| Public group pages | 0.4.0 | `/g/{group-slug}` and `/g/{group-slug}/{slug}` |
| Timezone support | 0.4.0 | Guest timezone picker, browser auto-detection, tz-aware booking |
| Calendar source management UI | 0.5.0 | Add/test/sync/remove CalDAV sources from the web dashboard |
| Provider presets | 0.5.0 | BlueMind, Nextcloud, Fastmail, iCloud, Google, etc. with auto-fill |
| Docker image | 0.5.1 | Multi-stage Dockerfile, docker-compose example |
| systemd service | 0.5.1 | Production-ready unit file with security hardening |
| CalDAV write-back | 0.6.0 | Push confirmed bookings to host's calendar, delete on cancel |
| Login rate limiting | 0.6.1 | Per-IP rate limiting on login attempts |
| Secure cookies | 0.6.1 | HttpOnly + Secure flag on all session cookies |
| ICS sanitization | 0.6.1 | Prevents injection in calendar invites |
| RRULE expansion | 0.7.0 | Recurring events block availability (DAILY/WEEKLY/MONTHLY, EXDATE) |
| Availability troubleshoot | 0.7.0 | Visual timeline showing why slots are blocked |
| Duplicate email fix | 0.7.0 | Guest emails use METHOD:PUBLISH to avoid mail server re-invites |
| RECURRENCE-ID handling | 0.7.1 | Modified recurring event instances no longer cause phantom occurrences |
| Admin impersonation | 0.8.0 | Admins can impersonate any user for troubleshooting |
| HTML emails | 0.8.3 | Clean, responsive HTML email notifications with plain text fallback |
| Multi-VEVENT sync | 0.8.4 | Recurring events with modified instances properly synced from CalDAV |
| Email approve/decline | 0.8.5 | Approve or decline pending bookings directly from the notification email |
| Timezone-aware CalDAV events | 0.9.0 | Event times converted from their calendar timezone to host timezone for accurate availability |
| Credential encryption | 0.10.0 | AES-256-GCM encryption for stored CalDAV/SMTP passwords |
| Per-event-type calendar selection | 0.11.0 | Choose which calendars block availability per event type |
| Guest self-cancellation | 0.12.0 | Guests can cancel their own bookings via a link in the confirmation email |
| Booking reminders | 0.13.0 | Automated email reminders before meetings (configurable per event type) |
| User settings | 0.16.0 | Display name editing and booking email override |
| Event type deletion | 0.16.0 | Delete event types from dashboard (blocked when active bookings exist) |
| Smart onboarding | 0.16.0 | Calendars sorted by event count on write-back setup |
| Ad-hoc team links | 0.17.0 | Shareable booking links across hand-picked users, all-must-be-free scheduling |
| Sidebar navigation | 0.17.0 | Persistent left sidebar with organized nav sections, mobile hamburger menu |
| User profile | 0.17.0 | Avatar upload, title, bio — shown in sidebar and public booking pages |
| Dashboard pages | 0.17.0 | Split monolithic dashboard into focused Event Types, Bookings, Sources, Team Links pages |
| Human-friendly dates | 0.17.2 | Booking dates shown as "Tomorrow at 2:30 PM" instead of raw timestamps |
| Mobile improvements | 0.17.2 | Responsive booking rows, event type listings, form grids on small screens |
| Host identity on bookings | 0.17.1 | Avatar, name, and title shown on slot picker for individual bookings |
| Team link search UX | 0.17.1 | Search + pill selection for team members with avatar previews |
| Matrix-style initials | 0.17.1 | Two-letter avatar fallback (first+last name initials) across all pages |
| Multiple availability windows | 0.18.0 | Define morning + afternoon slots with lunch breaks (multiple time windows per event type) |
| Calendar reminders (VALARM) | 0.18.1 | ICS events include native calendar reminders (popup/notification) based on event type settings |
| ICS timezone fix | 0.18.2 | ICS events use UTC times with Z suffix instead of floating times |
| Version in sidebar | 0.18.2 | calrs version displayed in the dashboard sidebar |
| CSRF protection | 0.19.0 | Double-submit cookie pattern on all 31 POST handlers |
| Booking rate limiting | 0.19.0 | Per-IP rate limiting on all booking endpoints (10 req / 5 min) |
| Input validation | 0.19.0 | Server-side validation on all user-submitted data |
| Double-booking prevention | 0.19.0 | SQLite unique index + transactions prevent race conditions |
| Crash-proof handlers | 0.19.0 | All web handler `.unwrap()` replaced with proper error handling |
| Graceful shutdown | 0.19.0 | SIGINT/SIGTERM handling with in-flight request draining |
| Structured logging | 0.19.0 | 50 tracing points across auth, bookings, CalDAV, admin, email |
| Regression tests | 0.19.0 | 28 new tests (191 → 219) covering ICS, validation, CSRF |
| ICS attendee names | 0.19.0 | Calendar events show "{title} — {guest} & {host}" with guest notes in description |
| Host confirmation email | 0.19.0 | Host receives booking confirmed email (without ICS) after approving pending bookings |
| UX polish | 0.20.0 | Clickable dashboard cards, hover animations, status badges, gradient profile header, admin search/filter |
| ICS time fix | 0.19.0 | Correct UTC times in ICS when confirming/cancelling bookings from the database |
| Private event types | 0.21.0 | Hide event types from public profile, accessible only via invite links |
| Booking invites | 0.21.0 | Send tokenized invite links with pre-filled guest info, expiration, and usage limits |
| Cal.com-style slot picker | 0.21.0 | Month calendar with 3-panel layout, meeting info sidebar |
| Reusable team links | 0.21.0 | Team links are reusable by default, with opt-in one-time use |
| Team link editing | 0.21.0 | Edit existing team links (title, duration, members, settings) |
| Dark/light theme toggle | 0.21.0 | Manual theme switching on public pages and in dashboard settings |
| Additional attendees | 0.21.0 | Guests can invite additional people to bookings (configurable per event type) |
| Stale event cleanup | 0.21.0 | Cancelled and deleted CalDAV events removed from local cache |
| Theme engine | 0.21.1 | 7 preset themes (Default, Nord, Dracula, Gruvbox, Solarized, Tokyo Night, Vates) + custom colors |
| Improved slot picker UX | 0.21.1 | Dynamic TZ offsets, filled calendar grid, sidebar controls, clickable prev/next month days |
| Reschedule | 0.22.0 | Guests and hosts can reschedule bookings — new slot picker, CalDAV update in place, token regeneration |
| Host reschedule UX | 0.23.0 | Host-initiated reschedule confirmed without re-approval, reschedule from pending bookings |
| Availability overrides | 0.24.0 | Block specific dates or set custom hours per event type |
| Three-level visibility | 0.24.0 | Public / internal (any team member generates invite links) / private (owner-only invites) |
| Organization dashboard | 0.24.0 | Internal event types listed for all team members with one-click invite link generation |
| CalDAV sync-token (RFC 6578) | 0.25.0 | Delta sync with ctag comparison — O(changes) instead of O(total events) |
| Admin group management | 0.25.0 | Admins can create/edit/delete group event types without being a group member |
| Background calendar sync | 0.25.0 | Automatic source cycling in the reminder loop, one source per tick |
| External cancellation detection | 0.25.0 | Bookings auto-cancelled when their CalDAV event is deleted externally |
| Self-hosted fonts | 0.25.3 | Inter font bundled in binary — no external requests to Google, fully GDPR-compliant |
| Markdown bio | 0.26.0 | Links, bold, italic in user bio via Markdown syntax |
| Company link | 0.26.1 | Logo on public pages links to configurable company URL |
| Unified Teams | 1.0.0 | Groups + team links merged into a single Teams concept |
| Personal Internal visibility | 1.0.0 | Any colleague can generate invite links for personal event types |
| Markdown everywhere | 1.0.0 | Toolbar + rendering on all description fields (bio, event type, team) |
| UX overhaul | 1.0.0 | Onboarding, unified event types page, badge system, AJAX navigation |
| Calendar view toggle | 1.1.0 | Month, week, and column views on the slot picker (Cal.com-style) |
| Default calendar view | 1.1.0 | Per-event-type default view setting (month/week/column) |
| Booking frequency limits | 1.1.0 | Cap bookings per day/week/month/year per event type |
| One slot per day | 1.1.0 | Show only the earliest available time each day |
| Event type form redesign | 1.1.0 | Reorganized into focused cards: Booking Options, Access, Notifications |
| Dynamic group links | 1.2.0 | Ad-hoc collective meetings via `/u/alice+bob/slug` — no team setup needed |
| OIDC team member roles | 1.2.0 | Set admin/member role on OIDC-synced team members without permission sync |
| SOGo CalDAV compatibility | 1.2.0 | Handle arbitrary XML namespace prefixes in CalDAV parser |
| Default availability | 1.3.0 | Per-user working hours used by dynamic group links to constrain participants |
| Deferred slot loading | 1.3.0 | Instant page render with async slot computation for dynamic group links |
| Force full resync | 1.3.0 | Dashboard button + automatic 24h periodic full resync to catch deleted events |
| Booking watchers | 1.4.0 | Designate team members as watchers on event types — they're notified of new bookings and can claim them |
| Event type form redesign | 1.4.0 | Collapsible sections with progressive disclosure, dynamic recaps, pre-filled availability defaults |
| Collective member exclusion | 1.4.0 | Opt specific members out of collective team event types while keeping them on the team |
| Security review hardening | 1.4.0 | 7 findings from third-party security review addressed |
| Configurable slot interval | 1.5.0 | Slot start-time spacing decoupled from event duration (e.g., 20-min meetings on 30-min boundaries) |
| Security audit round 2 | 1.6.0 | 3 findings from @marcotama's third-party audit addressed (OIDC email-based account linking, stored XSS in onclick handlers, CSRF Secure flag) |
| Explicit event-type timezone | 1.7.0 | Availability rules now pinned to a chosen IANA timezone per event type (previously derived from the creator's profile) |
| Cross-timezone team availability | 1.7.0 | Team slot grid respects each member's personal working hours converted from their own timezone into the event's host timezone |
| Multi-language UI | 1.8.0 | Public booking flow + 3 highest-volume guest emails translated, six locales shipped (English, French, Spanish, Polish, German, Italian) with Fluent + Hosted Weblate |
| Per-user language preference | 1.8.0 | Logged-in users can pick a UI language in Profile & Settings; guests get browser detection (RFC 7231 with q-weights) |
| Locale-aware date formatting | 1.8.0 | Month and weekday names + per-locale date format patterns rendered server-side, no more chrono `%B %A` English-only formats |
| Bulk private invites | 1.9.0 | Paste a list of emails (one per line, max 100) on the invite page; each row becomes its own single-use invite token with a shared optional message |
| Copy-link button on invites | 1.9.0 | Each active sent invite has a "Copy link" button next to Delete to retrieve the URL after the fact, useful when SMTP delivery fails or you need to re-share |
| Security audit round 3 | 1.10.0 | One High and seven Mediums from @marcotama's third-party audit addressed (login timing oracle, OIDC client_secret encryption, X-Forwarded-For trust, company_link XSS, error sanitization, atomic first-admin, OsRng for sessions, constant-time CSRF) |
| Guest cancel/reschedule notice window | 1.10.0 | Per-event-type minimum lead time before a guest can self-cancel or self-reschedule via the tokenized email links; host actions from the dashboard are unaffected |
| Estonian locale | 1.10.0 | First community-language slot added beyond the original four (English, French, Spanish, Polish, German, Italian) |
| Admin user deletion | 1.10.0 | Admins can permanently delete users from the admin panel with cascade rules and confirmation |
| Capped slots hidden in picker | 1.11.0 | When a frequency limit has been hit for the day/week/month/year, the slot picker skips those times instead of letting a guest pick a doomed slot |
| Per-member booking frequency limits | 1.11.0 | Opt-in "Per team member" flag on each frequency-limit row so caps apply to individual round-robin members (e.g. 1 demo/day per person) instead of pooled team-wide |
| Edit CalDAV sources | 1.12.0 | Fix a typo'd URL, change a username, or rotate the password from `/dashboard/sources/{id}/edit` or `calrs source update <id-prefix>`. Empty password preserves the existing one; URL changes still pass the SSRF validator |
| SMTP via environment variables | 1.12.0 | Configure SMTP via `CALRS_SMTP_*` env vars instead of the database, useful for container deployments. Env vars take priority over the DB; partial config errors loudly |
| SMTP implicit TLS (port 465) | 1.12.0 | New `tls_mode` column (`starttls`/`tls`) supports port 465 without the prior STARTTLS hang. Applies to both env-var and DB-configured SMTP |
| Team event type permission cleanup | 1.12.0 | Personal event-type mutation routes can't be reached via team URLs and vice versa; centralised through `can_manage_event_type` / `find_manageable_event_type_by_slug` with 8 new regression tests covering the manageability matrix |
| Microsoft Exchange (EWS) backend | 1.13.0 | On-prem Exchange 2013/2016/2019 via a minimal SOAP client behind the new `CalendarProvider` trait, with autodiscover and protocol-filtered presets |
| Google Calendar (OAuth2) sources | 1.13.0 | Connect Google Calendar without an app password: admin-configured OAuth2 client, tokens encrypted at rest, proactive refresh |
| Auto-generated meeting links | 1.13.0 | Jitsi room URLs built from pattern tokens per confirmed booking, or a webhook location type for bring-your-own providers |
| Booking captcha | 1.13.0 | Opt-in self-hosted proof-of-work captcha (Cap) on booking pages, no third-party tracking, CSP rebuilt at runtime |
| Embed system | 1.13.0 | `embed.js` with inline auto-sizing iframe, floating button, and element-click bindings; layout/theme/brand params |
| `calrs config dump` | 1.13.0 | Full instance configuration as JSON (18 sections), secrets excluded by construction |
| Private-host allowlist | 1.13.0 | `CALRS_ALLOW_PRIVATE_HOSTS` lets listed CalDAV/EWS hosts resolve to private IPs while the SSRF guard stays on for everything else |
| Runtime SMTP configuration | 1.14.0 | Configure and test SMTP from the admin panel; env vars keep precedence, password encrypted at rest |
| Runtime base URL + allowlist | 1.14.0 | Public base URL and private-host allowlist editable from the admin panel instead of env-only |
| Shared bookable resources | 1.15.0 | Instance-level resources (demo lab, meeting rooms) backed by an ICS feed: busy resources block slots, reservations written back over CalDAV |
| Per-resource team allowlists | 1.15.0 | Team admins attach allowlisted resources to their own team event types, enforced server-side |
| SMS notifications | 1.16.0 | Opt-in guest text messages on confirm/cancel/reschedule/reminder, provider-agnostic across Twilio, GatewayAPI, seven.io and any webhook gateway, with a daily spend cap |
| Guest phone country picker | 1.16.0 | Flag picker, format-as-you-type and libphonenumber validation on the booking form, vendored and served same-origin so the page makes no third-party request |
| Rolling booking horizon | 1.16.0 | Per-event-type limit on how many days ahead a guest may book (NULL = unlimited) |
| Guest "Add to calendar" | 1.16.0 | The confirmation page serves the booking as `.ics`, so a guest can add it even on an instance with no SMTP |
| Brazilian Portuguese locale | 1.16.0 | Eighth shipped language, contributed by @RafaelGrochoska |
| Unauthenticated SMTP relays | 1.16.0 | Leave the username empty to relay through a local MTA; new `none` TLS mode for a relay with no STARTTLS or a private-CA certificate |
| Localized dashboard | 1.17.0 | The host side — dashboard, settings, every form, admin panel, sign-in — renders through Fluent, so an operator can run calrs in their own language |
| Eight complete locales | 1.17.0 | English, French, German, Spanish, Italian, Polish, Brazilian Portuguese and Estonian at 100%, held there by a test |
| Google Meet auto-links | 1.18.0 | Host-owned Google Meet conference per confirmed booking, using existing Google Calendar OAuth2 tokens (#45 phase 3) |
| UTC booking storage | 1.18.0 | New bookings are stored in UTC, so reminders, cancellations and the dashboard no longer depend on the server's OS timezone |
| Pending requests hold their slot | 1.19.0 | A request awaiting approval blocks its time like a confirmed booking, and can expire (declined, never accepted) with a host nudge halfway (#234) |
| Every email in its reader's language | 1.19.0 | Host, member and watcher emails follow each recipient's saved language; guest emails, pages and SMS follow the language the guest booked in (#209) |
| Guest emails from the host | 1.19.0 | "Host via Instance" sender name and Reply-To the host, on the instance address so SPF/DKIM/DMARC still align (#221) |
| Write-back verified and retried | 1.19.0 | Events are read back after writing; failures are retried with backoff, flagged on the dashboard and emailed to the host; failing sources alert their owner (#162) |
| Dutch locale | 1.19.0 | Ninth shipped language, contributed by @mdbraber |
| `ARCHITECTURE.md` | 1.19.0 | Map of the code for contributors after `src/web` and `src/email` were split into feature modules |
| Every timezone in every picker | 1.20.0 | All IANA zones grouped by region, with the common ones first, and a slot-page note when the clocks change before the day shown (#265) |
| Attendees follow the booking | 1.20.0 | Additional attendees get updates when a reschedule is confirmed and cancellations when a booking ends; invites carry a SEQUENCE and fold long lines (#267) |
| Custom favicon | 1.21.0 | Admin-uploaded favicon for every page, with the calrs crab as the default (#295, by @fucx) |
| Every page in nine languages | 1.21.0 | The embed generator, host reschedule page, admin notices and Google connection errors now render through Fluent too (#260, by @Ivann136) |
| Two-factor authentication | 1.22.0 | Optional TOTP for local accounts with recovery codes, and an admin policy to require it; SSO keeps the identity provider's MFA (#214) |
| Bookable date range | 1.22.0 | Limit an event type to fixed dates (trade fairs, conferences); expired event types leave public listings (#238, by @davidwuest) |
| German "Sie" | 1.22.0 | A formal German locale, and an admin setting to address German-speaking visitors as "Sie" (#314, #315, by @jteimann) |
| Duplicate an event type | 1.22.0 | Copy an event type with its availability, calendars, limits and team settings (#311, by @jspiro) |
| Booking directory and favorites | 1.23.0 | Find and share colleagues' meetings, search by person or team, star the ones you use (#337) |
| Calendar selection per source | 1.23.0 | Pick which calendars of a source are synced; the others are never fetched and never block (#324) |
| First day of the week | 1.23.0 | Site, user and event type setting used by every calendar view and availability editor (#330) |
| Dashboard redesign | 2.0.0-beta.1 | Week view on the overview, admin panel as a work dashboard, a visual identity of its own |
| Timestamped migrations | 2.0.0-beta.2 | Migrations are named by UTC timestamp and embedded by `build.rs`, so parallel branches no longer collide (#333, idea by @kpalang) |
| Embeds with a fixed format and zone | 2.0.0-beta.2 | An embed can fix the 12h/24h format and show and book times in the event's own timezone (#347, by @optimistic5) |
| Scripted CLI setup | 2.0.0-beta.2 | `--password-stdin` on the user and source commands, for Ansible and CI (#345, by @ilia-ae) |
| Microsoft 365 and Outlook.com | 2.0.0-beta.3 | Native Microsoft Graph calendars: busy times, write-back, calendar selection (#229, #290, by @adeg) |
| Organization-wide Exchange | 2.0.0-beta.3 | One EWS service account with impersonation gives every user a managed busy-time source (#138, by @huntervcx) |
| Google out of office | 2.0.0-beta.3 | Out-of-office events in a Google calendar block slots, and Meet works for guests without Google mail (#240, #237, by @chetan) |
| MCP over HTTP with OAuth | 2.0.0-beta.3 | AI assistants connect to calrs over Streamable HTTP with OAuth (#273, by @chetan) |
| REST API | 2.0.0-beta.3 | JSON API under `/api/v1` with personal tokens and OAuth, an OpenAPI 3.1 document and a built-in reference at `/api/docs` (#169) |
| Booking webhooks | 2.0.0-beta.3 | Signed JSON POSTs on every booking change, per event type or for all of a user's event types, queued and retried off the request path (#168) |
| Booking questions | 2.0.0-beta.3 | Custom questions on the booking form, consent checkboxes included, with answers in emails, the calendar, webhooks and the API (#210) |
| Host notes and time off | 2.0.0-beta.3 | Private notes on a booking for its hosts (#173), and time off that blocks every event type (#46) |
| Write calendar per event type | 2.0.0-beta.3 | Send an event type's confirmed bookings to a calendar of its own (#47) |
| A warmer dashboard | 2.0.0-beta.4 | A greeting, your next meeting first, faces for every guest, and one sentence about your day (#403) |
| Landing pages | 2.0.0-beta.4 | Host and team pages set like a business card with the host's usual hours, place and languages, meetings in cards by section with their length, how you meet and whether the host confirms (#406, #416) |
| Dashboard in cards | 2.0.0-beta.4 | Every dashboard and admin page laid out in cards, with each list's search in its card (#414, #417) |
| Long lists paged | 2.0.0-beta.4 | Bookings, event types, invite links, teams and the admin lists are paged and searched on the server, for instances with thousands of rows (#415) |
| Dark theme logo | 2.0.0-beta.4 | A second company logo for the dark theme (#404, by @optimistic5) |
| Booking answers through the API | 2.0.0-beta.4 | `POST /api/v1/bookings` carries answers to booking questions, with consents recorded as attested (#398) |
| Russian | 2.0.0-rc.1 | The whole application in Russian, guest side and host side (#419, by @ilia-ae) |

## [Unreleased]

## [2.1.1] - 2027-01-02

### Fixed

- **Group availability.** Paging into another month in week view now loads shared times for dynamic group links such as `/u/alice+bob/review`. A slow response for the first month can no longer clear the new month's slots.
- **Embedded booking.** Guests can pick a time and open the booking form even when their browser blocks local storage. Display preferences then apply only to the current page.
- **Time format.** Switching between 12-hour and 24-hour time updates the visible slots immediately in week and column views.

### Upgrading from 2.1.0

Install the matching binary and templates together or replace the container image. This patch requires no database migration or configuration change.

## [2.1.0] - 2026-12-27

Hosts can now see how long they have to answer a booking request, receive a text when one arrives and move a meeting directly from the dashboard.

### Added

- **Six read-only MCP tools for AI agents**. With explicit OAuth consent, agents can verify the connected account, count requests you can still decide, read hosted bookings and look up available slots or public booking links. Request `profile:read bookings:read` for the approval queue and identity check. Slot lookup requires `slots:read`. Existing grants retain their permissions.
- **Calendar selection before the first sync** (#448, by @bonzani). When you connect CalDAV, Google Calendar, personal Exchange or Microsoft 365, choose which calendars to sync before calrs fetches their events. Existing calendars keep their settings. Calendars discovered later start unchecked unless you opt in to automatic sync. Admin-managed Exchange keeps syncing new folders automatically.
- **Calendar discovery from the CLI** (#448). Use `calrs source calendars <source> --discover` to list CalDAV calendars without fetching events. Use `--sync-new true` or `--sync-new false` to control automatic sync for calendars discovered later.
- **Host rescheduling** (#479, by @yak14). On Bookings, choose a new time yourself or send the guest a link. Moving a pending request confirms it. A stale form cannot move the same booking twice.
- **Agenda in calendar invitations** (#474). Enable the option on a personal or team event type to share its description with everyone invited. The option starts off. Existing invitations are not resent.
- **Host alerts** (#496). Choose email and SMS separately for requests, automatic confirmations, decision reminders, cancellations and reschedules. Verify your own number under Profile & Settings. SMS starts off, uses the instance spending cap and leaves guest details out of texts.
- **Unanswered requests** (#497). Hosts can receive up to two reminders before the decision deadline, even without an explicit timeout. Nearby reminders are combined. SMS reminders respect quiet hours from 21:00 to 08:00 in each host’s time zone.
- **Decision timers** (#498). The dashboard shows when a request arrived and counts down to the meeting or its earlier approval deadline. Requests with two hours or less left are marked urgent and expired requests leave the list even in an open tab.
- **Arabic and right-to-left layouts** (#489, #487 and #488, by @mohannad-mamo). Arabic is available for booking pages, the dashboard and emails. Native-speaker review is welcome.

### Fixed

- A host or guest who closes the tab while a new meeting time is being saved no longer interrupts calendar updates and emails after the change commits.
- The calendar picker asks you to reload if another tab changed the account or its calendar selection. Saving an outdated form leaves the current selection and cached events intact.
- Microsoft 365 sync rechecks calendar selection after discovery so it respects changes made while discovery was running.
- A cancellation from the CLI now uses the assigned team member’s email preferences and address.

### Upgrading from 2.0.x

Stop calrs and back up the entire data directory, including the database, uploads and key. Back up any externally supplied key separately. Deploy the matching binary and templates together or replace the image. No configuration change is required.

Six migrations run automatically from 2.0.4. Existing calendar selections stay in place. The reminder worker may email hosts about open requests after startup, including requests without a timeout. A previous halfway reminder counts toward the limit of two. Older requests without a recorded reschedule time show their original booking date.

On 2.0.0 through 2.0.3 the earlier expiry migration also runs. To roll back, restore the backup and matching application version together. See the [upgrade guide](https://cal.rs/docs/upgrading.html).

## [2.0.4] - 2026-12-27

This patch closes unanswered booking requests when the meeting starts, even on older event types that previously allowed requests to wait indefinitely.

### Fixed

- **Request expiry** (#493). Without a timeout, requests stay open until the meeting starts. Earlier deadlines still apply. The normal expiry notification invites the guest to book another time when a public link is available.
- **Late decisions** (#494). The dashboard and email links stop accepting decisions at the deadline, including while a calendar refresh is in progress. A stale reschedule link cannot reopen an expired request.
- **History and reporting** (#495). Expired requests leave the decision queue and appear as **Expired — No response** in booking history and statistics. The API continues to return `declined` for compatibility. Previously recorded declines keep their existing status.

### Upgrading from 2.0.x

Stop calrs and back up the entire data directory, including the database, uploaded files and key. Back up any externally supplied key separately. Install the matching binary and templates together or replace the container image. No configuration change is required.

One automatic migration silently archives pending requests whose meeting has already started. This cleanup sends no email, SMS or webhook. For a past reschedule of a previously confirmed meeting, this also means no calendar cancellation is sent for the original invitation. Future requests keep any earlier deadline. To roll back, restore the pre-upgrade backup and the matching application version together.

## [2.0.3] - 2026-12-27

This maintenance update fixes calendar source settings and background sync scheduling.

**Upgrading from 2.0.2** requires no database migrations or configuration changes. Keep your data directory and key. Replace the container image or install the binary and templates together.

### Fixed

- **Exchange connections.** Editing a personal Exchange source shows the stored EWS protocol and checks the connection with Exchange, including when you keep the existing password. The protocol is fixed when you create the source.
- **Calendar source settings.** The dashboard reports failed saves and removals. A source that could not be saved no longer starts a sync. Changes to synced calendars and per-event booking destinations on the Sources page are each saved as a single operation. If one change fails, the previous selection stays in place.
- **Exchange mailbox changes.** Changing mailboxes and clearing the old calendars, busy events and write destination now succeed or fail together. If a calendar reset fails during a global Exchange domain or server change, the previous settings remain in effect and the administrator can retry the same change. A sync that started on the previous server can no longer restore its calendars after a switch.
- **Forced refresh.** Requesting a full sync while another sync is busy leaves its progress markers intact until the refresh can start.
- **Background sync** (#440). On instances with several calendar servers, a faster server could repeatedly take the last sync of the minute and delay older sources on another server. The scheduler now preserves their priority while keeping the same concurrency limits.

## [2.0.2] - 2026-12-27

This update fixes two problems with booking notifications. It requires no new database migrations or configuration changes when upgrading from 2.0.1. Keep the existing data directory and key.

### Fixed

- **Interrupted bookings** (#480). Once calrs starts committing a new booking, closing the page or losing the HTTP connection no longer stops calendar writes or notifications. If the booking is cancelled during the calendar write, calrs skips the original confirmation. A failed calendar write still enters the normal retry flow. API clients can replay the completed response with the same idempotency key.
- **Guest receipts before approval** (#473). The pending email for a new request or a reschedule omits the submitted name, notes and answers. Automatic expiry emails also omit the name from the greeting and recipient header. The host still receives the full request. The guest still receives the invitation after approval.

The disconnect fix applies to new requests while the server is running. It does not repair previously interrupted bookings or recover unfinished work after a server crash.

## [2.0.1] - 2026-12-26

This patch fixes booking page navigation, long meetings and calendar connections. It also adds a Kerio Connect preset.

**Upgrading from 2.0.0** requires no database migrations or configuration changes. Replace the container image or update the binary and templates together. Keep the existing data directory and key. If you are coming from 1.x, follow the [upgrade guide](https://cal.rs/docs/upgrading.html) first.

Docker images are available as `ghcr.io/olivierlambert/calrs:2.0.1`, `:2.0` and `:latest`. The `:next` tag follows prereleases.

### Added

- **Kerio Connect** is available as a CalDAV preset with setup instructions in the source form (#452, by @threema-danilo).

### Fixed

- **Booking pages** dismiss the availability overlay when the browser restores a page after Back or Forward (#475, #477).
- **Event types** accept durations up to 1,440 minutes in the dashboard (#472). Buffers now allow up to 527,040 minutes (366 days) on each side, and slot searches include conflicts on adjacent days (#484, thanks @Frankkkkk).
- **Google Calendar** reports an error if it cannot save credentials when connecting or reconnecting a source. The first sync waits for a successful save (#481).
- **Favicons** update in the admin preview and browser tab after an upload. The admin page confirms the upload and shows a larger preview (#482).
- **Calendar sources** show how to update a password when a CalDAV server rejects the saved credentials (#485).

## [2.0.0] - 2026-11-20

**calrs 2.0 is final.** It is rc.4 plus one fix, after four betas and four release candidates tested on real instances.

What 2.0 brings over 1.23, each described in the prerelease sections below:

- **A new look**: a redesigned dashboard and admin panel in cards, an overview that starts with your next meeting, and host and team landing pages set like a business card (beta.1, beta.4).
- **More calendars**: Microsoft 365 and Outlook.com through Microsoft Graph, organization-wide Exchange with one service account, Google out of office, and a write calendar per event type (beta.3).
- **Integrations**: a REST API with an OpenAPI document and a built-in reference, signed booking webhooks, and MCP over HTTP with OAuth for AI assistants (beta.3, beta.4).
- **Booking**: custom booking questions with consent checkboxes, host-only notes, time off across every event type, and a month view that books a neighbouring month's day in one click (beta.3, rc.4).
- **Scale and correctness**: every long list paged and searched on the server, a real XML parser for CalDAV and Exchange replies, recurrence rules that fail closed, timezone data at IANA 2026f, and the booking checks reviewed twice (beta.3 to rc.2).
- **Russian**, the tenth language, on the guest and host sides (rc.1).

**Upgrading from 1.x**: read [Upgrading to v2](https://cal.rs/docs/upgrading.html) first. 2.0 applies 33 migrations at its first start and there is no downgrade path, so **back up the whole data directory before upgrading**. **Upgrading from rc.4**: no migrations, nothing to do.

Docker: this version is published as `:2.0.0`, `:2.0` and **`:latest`**, which leaves the 1.23 line. An installation that follows `:latest` moves to 2.0 at its next pull; pin `:1.23` to stay on 1.x for now. `:next` follows prereleases only and stays on rc.4: an instance that followed it during the candidates should move to `:latest` or an exact tag.

Thank you to everyone who wrote code, translated, reported and tested during the 2.0 cycle: @optimistic5, @ilia-ae, @chetan, @adeg, @threema-danilo, @huntervcx, @kpalang, @gounthar, @baptistebca, @alexture, @WEBDIENSTE, @Martin-Hausleitner, @Frankkkkk, @ManUtopiK, @Edo78, @Codrax, @AymericFerreira and @davidwuest.

### Fixed

- **A calendar without delta sync is no longer asked for one on every sync** (#468, reported by @davidwuest). Nextcloud lists each Deck board as a calendar, and those answer `415 Unsupported Media Type` to the `sync-collection` request calrs tries before a full fetch. The sync then read the calendar in full, as it should, but tried the delta again on the next sync, about once a minute per board: a refused request and a line in the Nextcloud log each time. A calendar that answers 415 or 501 is now remembered for a day and goes straight to the full fetch, with one log line when it is first found. Nothing changes for calendars that support delta sync.

## [2.0.0-rc.4] - 2026-11-20

Fourth release candidate of 2.0, with fixes from RC feedback. **Upgrade from rc.3** if you sync a Google calendar (an event deleted in Google kept blocking availability until the daily full resync), or if hosts read their booking emails in Gmail (the calendar card showed "Unable to load event"). **No migrations since rc.3.**

Docker: this version is published as `:2.0.0-rc.4` and `:next`. `:latest` stays on the 1.23 line (1.23.4) until 2.0 is final.

### Changed

- **Month view: larger arrows, and next month's days can be booked in one click** (#463) - The previous and next arrows of the slot picker are larger, drawn as chevrons, with a visible keyboard focus. The days of the neighbouring months that fill the first and last week now show their availability: a bookable one opens its times directly instead of only jumping to its month, and is drawn quieter than this month's days, with the month's short name above its first day, so the grid still shows where the month ends. Days that do something can be reached and activated from the keyboard and are announced with their full date, and a day whose times a booking frequency limit removed no longer reads as bookable. Thanks @Frankkkkk.

### Fixed

- **Google Calendar deletions now reach calrs between full resyncs (#460).** Google writes the `@` of its event names as `%40` in the paths it reports for deleted events, and calrs compared that path with the stored UID unchanged, so no Google deletion matched: the deleted event kept blocking availability until the daily full resync. The name is now percent-decoded, and the name as written is still matched for a server that puts a literal `%` in a path (when both match a cached event, neither is deleted and the next full resync sorts them out). Reported and fixed by @Edo78 (#461). Events left behind before the upgrade are removed by the next full resync, or by `calrs sync --full`, as long as the calendar still has an event in the window it fetches; for a calendar with none left, turn its sync off and back on (on its source's calendars page) to clear them.
- **The host's booking email no longer shows "Unable to load event" in Gmail (#462).** The "New booking" email attached the guest's invitation (`METHOD:REQUEST`), which asks its recipient to answer as an attendee; the host organizes the event, so Gmail could not show it. The host now gets an informational copy (`METHOD:PUBLISH`, `booking.ics`) under the same UID, which still imports into a calendar, and the host's cancellation email attaches the cancelled event the same way instead of a `CANCEL` addressed to its organizer. Neither copy lists attendees, as a `PUBLISH` must not. Guest invitations and cancellations are unchanged. Reported by @ManUtopiK.

## [2.0.0-rc.3] - 2026-11-15

Third release candidate of 2.0, with fixes from RC feedback. **Upgrade from rc.2** if you use private team invite links (the team page showed an error since beta.4), or if calendar events written by Thunderbird or Outlook can end in another timezone than they start (they could block nothing). **No migrations since rc.2.**

Docker: this version is published as `:2.0.0-rc.3` and `:next`. `:latest` stays on the 1.23 line (1.23.4) until 2.0 is final.

### Changed

- **Troubleshoot timeline colours** (#453) - Available time is green and calendar events are red, where both were low-contrast greys. Thanks @threema-danilo.

### Fixed

- **An event whose end is written in another timezone than its start blocked the wrong time** (#455) - calrs stores one timezone per event, the start's, and read the end in it as written. Thunderbird can save an event from 13:30 in Zurich to 13:30 UTC: one hour, which calrs read as zero minutes, so it blocked nothing. The end is now converted to the start's timezone when a calendar or a resource feed is synced, including an end timezone that only its `VTIMEZONE` defines (Outlook's "Customized Time Zone"). An end that lands in the hour a fall-back change repeats is never read earlier than it is. Calendar events already synced are read again by the daily full resync, or at once with `calrs sync --full`; a resource feed is read whole at each refresh, so its events are corrected the next time it is used. Thanks @threema-danilo for the report and the regression tests.
- **A private team's page opened with its invite link showed an error** (#449) - Since 2.0.0-beta.4 the team page writes its invite into its meeting links with minijinja's `urlencode` filter, which needs a feature calrs did not enable: `/team/{slug}?invite=...` answered the internal error page instead of the team. Fixed by @Frankkkkk; a test now opens that page with an invite.
- **A past booking from before UTC times is no longer checked as if upcoming** (#447) - When a booking's event leaves the synced calendar window, calrs leaves a meeting that is already over alone, so a host clearing old events never sends a guest a cancellation. Bookings made before booking times were stored in UTC keep a wall-clock time, which that check could not read: every sync took each such past booking for an upcoming one whose event had vanished, asked the calendar server whether it still existed, and logged "skipping booking cancellation". Had the host deleted the old event, calrs would have cancelled a meeting held months before and emailed the guest. The check now reads those times in their event's timezone. Reported from the Vates production logs.

### Documentation

- **"Suggest an edit" opens the right page** (#444) - Every docs page linked its edit button to a path that does not exist since the site moved to mdbook 0.5. Fixed by @AymericFerreira; the published site already has it.

## [2.0.0-rc.2] - 2026-11-13

Second release candidate of 2.0, with one change: the bundled timezone data. calrs carried IANA tzdata 2026b, and four releases since then move zones to permanent offsets, most of them already in effect, so times in Alberta, the Northwest Territories, Manitoba, Morocco and Cuba were an hour off. **Upgrade from rc.1** if you, your guests or your calendar events use one of those zones. Synced calendar events are read correctly again as soon as you upgrade; bookings and time off saved while the data was stale keep the instant they were saved with, so check those made in these zones since the change. CI now fails while the bundled data is older than IANA's latest, so this cannot go stale silently again. The same data ships for the 1.23 line as 1.23.4. **No migrations since rc.1.**

Docker: this version is published as `:2.0.0-rc.2` and `:next`. `:latest` stays on the 1.23 line (now 1.23.4) until 2.0 is final.

### Fixed

- **Timezone data updated to IANA 2026f** (#285) - calrs bundled tzdata 2026b, and four releases since then move zones to permanent offsets, most already in effect: Morocco +00 from 2026-09-20, Manitoba (`America/Winnipeg`) -05 from 2026-10-31, Alberta (`America/Edmonton`) and the Northwest Territories -06 from 2026-11-01, and Cuba staying on -04 until 2027-11-07. For hosts, guests or calendar events in those zones, every time (slots, busy times, emails, invites) was an hour off. Tests pin each change. Bookings and time off saved while the data was stale keep the instant they were saved with.

### Internal

- **CI fails when the bundled tz data is stale** (#285) - `scripts/check-tzdata.sh` compares `vendor/chrono-tz/tz` with IANA's latest release. CI runs it on every push and pull request, and a daily workflow opens an issue when IANA publishes, so a new release is noticed before a zone's clocks change.
- **A cross-check of the bundled tz data against IANA's tools** (#285) - `vendor/chrono-tz/crosscheck.py` and the opt-in test `tzdata_matches_zdump` compare what calrs reads with `zic`/`zdump` for every zone, at each transition from 1800 and monthly to 2040. It caught two regressions in the new data before release, where the parser calrs builds with ignores a time suffix (Alaska's 1867 changeover, Dublin's 1925 return to GMT); the vendored copy writes both in wall time.

## [2.0.0-rc.1] - 2026-11-12

First release candidate of 2.0. Nothing new since beta.4 but a language: this candidate is about correctness. A review of beta.4 found four bugs in the booking checks: calendar events stored in another timezone than the host's could be missed by round robin and approvals (#420), a guest reschedule waiting behind another booking could bring a cancelled booking back (#421), a booking's buffers did not hold against later bookings, at approval or across a clock change (#422), and `calrs booking create` ignored date overrides (#423). From the beta testers: an SSO login refused on purpose now says why instead of failing with a 500, and an identity provider that keeps its ID token minimal can now sign users in (#264). calrs now speaks Russian (#419), and the deployment guide lists which paths a reverse proxy can keep private. **No migrations since beta.4**, so upgrading from it changes no data. Coming from 1.23 or an earlier beta, read the upgrade notes of each 2.0 pre-release below, and back up your database first.

Docker: this version is published as `:2.0.0-rc.1` and `:next`. `:latest` stays on the 1.23 line until 2.0 is final.

Thanks to @ilia-ae for the Russian translation, to @huntervcx, @optimistic5 and @chetan for testing beta.4 on their own setups, and to @Codrax for working through the OIDC issue with us. Unless testing turns up something serious, this is what 2.0 will be.

### Added

- **Russian** (#419, by @ilia-ae) - A complete Russian translation of the guest side and the host side, emails and SMS included. It addresses the reader with the formal «вы», as the French translation uses "vous", carries the three plural forms Russian needs (1 минута, 2 минуты, 5 минут), and writes the month in the genitive inside a date («10 апреля 2026») while calendar headers keep its name («апрель 2026»). Browsers that ask for Russian get it, and users can pick «Русский» in Profile & Settings. Native-speaker review is welcome, as for every machine-assisted locale.

### Fixed

- **Round-robin and approvals see calendar events in other timezones** (#420) - A calendar event stored in another timezone than the host's (a UTC event, an invitation from Tokyo) was dropped before its time was converted when it did not overlap the slot in its own wall clock, so round robin could assign a busy member, an approval could accept a conflicting request, and the booking check could let it through. Events are now read with two days of margin and compared once converted, on the booking pages and checks, shared resource feeds, the troubleshoot view, the overview and `calrs event-type slots`.
- **A reschedule can no longer revive a cancelled booking** (#421) - A guest reschedule that was waiting behind another booking while the booking was cancelled, declined, expired or rescheduled is now refused instead of putting it back to confirmed or pending with a new time.
- **A booking's buffers are kept against later bookings** (#422) - Only the slot being booked was padded by its buffers, so a meeting with a 30-minute buffer after let the next one start right at its end. Every booking now keeps its own event type's buffer before and after, on the slot pages, at submit, in the troubleshoot view and on the CLI, across all of a host's event types.
- **Approval and daylight-saving buffers** (#422) - Approving a pending request now checks its own before/after buffers against the hosts' current commitments. Buffers are added to timestamps before converting to local time, so the spring clock change cannot shorten a buffer and the autumn change cannot lengthen it. Slot display, booking checks, round-robin assignment, the CLI and the booking troubleshoot timeline use the same elapsed-minute calculation.
- **Old bookings at a skipped hour stay in place** (#433) - A booking stored before 1.18's UTC timestamps, at a time the spring clock change skips, was read as UTC once buffers apply to it, which moved its busy time by the zone's offset. It is now read as the first minute after the gap, as time off is.
- **The troubleshoot view shades buffers on the side the slots use** (#433) - Around a calendar event or a time off period, the view drew the event type's buffer before on the side its buffer after applies, and the other way round, so a type with a 30-minute buffer after showed a buffer after a meeting where the booking page offers a slot, and none before it where the page offers nothing. Bookings were already right (#422).
- **`calrs booking create` respects date overrides** (#423) - The command now refuses a date marked unavailable and a time outside the custom hours set for that date, as the booking page does, instead of checking only the weekly rules.
- **OIDC login reads the email from UserInfo when the ID token lacks it** (#264) - calrs took the email, name, `email_verified`, groups and title from the ID token only, so a provider that keeps its ID token minimal (as OpenID Connect allows with the code flow, the scope claims being those of the UserInfo endpoint) failed every login with "no email in token". When the ID token carries no email, calrs now asks the UserInfo endpoint with the access token and reads those claims from its answer, which must name the same user as the ID token. The `email_verified` rules are unchanged. If the UserInfo request itself fails, the login ends as a sign-in failure, with the reason in the log.
- **A refused SSO login says why** (#431) - An SSO login calrs refuses on purpose (an address the identity provider has not verified, an address already linked to another SSO identity, an existing account with two-factor authentication, no account while auto-registration is off, an email domain that is not allowed, or no email address at all) ended on a generic "Authentication failed" page with HTTP 500, the reason only in the server log. The sign-in page now shows the reason in the reader's language, with HTTP 403, and keeps the SSO button. When the identity provider has not verified the address, the page always says so, whether an account exists or not, so it cannot be used to find out which addresses have accounts. Reported by @huntervcx while testing beta.4.
- **Removed from every group, removed from every team** (#435) - When the identity provider sent an empty `groups` claim, calrs read it as no claim at all, so a user taken out of every group kept their old OIDC groups and the team memberships that came with them until an admin removed them. An empty list now clears them at the next sign-in. A list calrs cannot read still changes nothing.
- **Old bookings read in their own timezone everywhere** (#435) - A booking stored before 1.18's UTC timestamps is a wall clock in its own meeting type's zone. The booking pages read it that way, but `calrs event-type slots`, `calrs booking create` and the troubleshoot view read it in the host's zone, so a 09:00 New York booking showed a Paris host busy at 09:00 instead of 15:00.
- **Troubleshoot shows a slot blocked by the next morning's first event** (#439) - An event just after midnight, or just before it, whose buffer reaches into the day blocks a slot on the booking page; the troubleshoot view dropped it and showed that slot as available.
- **Troubleshoot works for hours running past 23:00** (#439) - An event type whose hours ended after 23:00 got an empty timeline.

### Documentation

- **Which paths a reverse proxy can keep private** (#432) - The deployment guide lists every group of paths calrs serves and who needs it: guest pages and email links, the files they load, sign-in and dashboard, the REST API, MCP and OAuth. It gives an nginx example that serves guest pages to everyone and the rest to one network only, and covers what to settle before exposing anything: the first account becomes the admin, open registration lets anyone sign up, and calrs's own port must not be reachable around the proxy. Asked for by @optimistic5 while testing beta.4.
- **The documentation covers v2** (#438) - A feature map, new chapters for the dashboard and profile, website embeds, on-premises Exchange and upgrading to v2, and the existing guides brought up to date with the v2 behaviour: calendar providers, availability, bookings, sign-in, the admin panel, deployment and backups (the credential key and uploads, not only the database) and the CLI. Screenshots are retaken in dark mode with fictional demo profiles. The website follows with the release.

## [2.0.0-beta.4] - 2026-11-09

Fourth pre-release of 2.0, and the last planned before a release candidate: every item agreed for 2.0 is now in. The dashboard is warmer (#403) and laid out in cards on every page (#414, #417), long lists are paged and searched on the server (#415), and the public landing pages are redesigned (#406, #416): the host's usual hours, place and languages under their name, meetings grouped in sections the host orders, and lengths of time written in the reader's language on pages and in emails. Also new: booking answers through the REST API (#398), a dark theme logo (#404), background sync that scales to thousands of sources (#388), and a long list of correctness fixes: recurring events far from their start, BYSETPOS, YEARLY and RDATE rules (#376), clock changes (#377), invite limits, claimed bookings and collective exclusions (#373, #374, #375), team event types losing their settings on create (#400), and the Exchange client moved onto the shared XML parser (#369). Security: outbound calendar requests now connect only to addresses they checked (#363), `X-Forwarded-For` is believed only from trusted proxies, and the remaining items of the 2026 audit are closed (#85), with the HTTP client moved to reqwest 0.12. Eight migrations, one of which does nothing. **Read the upgrade notes below**, and back up your database before upgrading, as for any pre-release.

Docker: this version is published as `:2.0.0-beta.4` and `:next`. `:latest` stays on the 1.23 line until 2.0 is final.

Thanks to @optimistic5 for the dark theme logo, and to everyone testing the betas. Please try this one on a copy of your database and tell us what breaks.

### Added

- **Booking question answers through the REST API** (#169, #210) - `POST /api/v1/bookings` takes an optional `answers` object keyed by each question's stable `key`: a string for a text question, an option id for a single choice, an array of option ids for several choices, `true` or `false` for a checkbox. The answers go through the booking page's own parsing and limits and are stored the same way, as the guest would have read the questions, so the host emails, the host's calendar event (except questions kept out of it), the guest's confirmation email and booking webhooks show them as for a booking from the page. When `answers` is sent, every required question must be answered and a required consent must be `true`; an unknown key, a key given twice, an option the question does not offer, an answer of the wrong type or over its length is refused with `invalid_request` naming the key, and a question left out stores nothing. A consent sent as `true` is recorded on the answer row as attested by the caller (user, and personal access token id or OAuth client id; `attested_by` in reads and webhooks): hosts read "Agreed, recorded by" that host, the guest's emails say it was recorded on their behalf, never "You agreed". Migration `20261108175740_booking_answer_attestation`. Without `answers`, nothing changes: no question is asked, as before. `notes` keeps its behaviour either way. `GET /api/v1/event-types/{id}` now lists the event type's `questions` (key, kind, options and their ids) to the hosts who may book it, `null` for read-only viewers. The body limit of `POST /api/v1/bookings` is raised to 1.5 MiB so the longest answers fit, even JSON-escaped; other requests keep 16 KiB. The `Idempotency-Key` covers the answers like every other field.
- **Dark theme company logo** (#356, by @optimistic5) - The Branding tab of the admin panel takes a second, optional logo for the dark theme. Public booking pages carry both images and the `html.dark` class, set before first paint, picks one, so the theme toggle swaps the logo with no flash. A light logo alone still shows in both themes, so existing instances see no change; a dark logo alone shows in the dark theme only, since a mark made for a dark background may not read on a light page. `/logo` is the light logo and the new `/logo/dark` the dark one, falling back to the light one. Pages render an image only for a logo that exists, and the hidden one is lazy, so a page without a logo asks for none and the theme not shown is not fetched. The dark logo follows the light one's rules (PNG, JPEG, GIF or WebP, 2 MB, checked by its bytes, no SVG). The admin previews each logo on the page background of the instance theme, light and dark. A linked logo is now named after the site it opens, and a logo that fails to load hides its block.

### Changed

- **Exchange (EWS) replies are read with the shared XML parser** (#369) - The EWS client read Exchange's SOAP answers with its own string search. It now uses the namespace-aware parser the CalDAV client got in #325, so the prefixes a server or a proxy writes (`s:`, `soap:`, `m:`, `t:`, default namespaces) no longer matter, and entities and CDATA are decoded (an event title written `R&amp;D` now reads `R&D`). SOAP faults are recognised in a 200 as well as a 500, in SOAP 1.1 and 1.2, with Exchange's language-independent code first (`ErrorImpersonateUserDenied: ...`), and every message of a batch is checked, not only the first (an item deleted between the listing and its fetch is still dropped from a GetItem batch). A `Warning` carrying `NoError` reads as a success everywhere. A reply calrs cannot read is now an error instead of an empty answer: malformed or truncated XML, an HTML page, a FindItem without its `RootFolder` or `Items`, an item or folder without its id, a paging flag that is not a boolean, or an item whose start or end is not a date-time. An item whose UID holds control characters (the organizer chooses it, and a line break there could add a second event marked free to the iCalendar calrs makes from it) is kept as busy time under a derived UID, `ews-` and a SHA-256 of the original. Before, several of these read as a calendar with no events, which shows the host as free. Answers from Exchange 2016 and 2019 read as before. Replies are parsed off the threads serving pages, and Autodiscover reads its answer, capped at 1 MB, with the same parser. The shared parser now reads attributes, so an XML attribute with broken syntax makes any document malformed, CalDAV answers included; no server calrs is used with writes one.
- **Background calendar sync scales to thousands of sources** (#388) - The background loop synced one source per minute, the stalest, so with one managed Exchange source per user (#138) each source came round every N minutes for N sources, and past about 1,440 the daily full resync could no longer run daily. Calendar sync now has a task of its own, so reminders, request expiry and write-back retries never wait on a slow calendar server. Each minute it syncs enough sources for every one to come round about once an hour (one per minute up to 60 sources, as before), sources due their daily full resync first, which also gives busy hosts, whose booking pages keep their sources fresh, the full resync the old order never reached. Up to `CALRS_SYNC_CONCURRENCY` sources sync at once (default 4, capped at 8), never two against the same server (managed Exchange sources all count against the global endpoint's server, since they share its service account; Microsoft 365 and Google sources, throttled per user, each count on their own). A slow server holds one slot only while the others carry on, and a sync still running after 10 minutes is stopped and counts as a failure. A source already being synced, by a booking page, the **Sync** button or the background sync, is never synced twice at once: a booking page never waits for another sync and shows the cached times, an approval waits for it (within its 10 second refresh limit), and the **Sync** button waits up to 20 seconds, then says the source is still being synced. The background sync restarts if it ever crashes. `CALRS_SYNC_MIN_AGE` keeps its meaning, and a failing source is retried exactly as before. Migration `20261108144516_background_full_attempt`.
- **The SMS daily limit counts billed segments, not messages** (#399) - Gateways charge per segment (a message of up to 160 characters is one, or up to 70 once the text holds a character outside the GSM alphabet; longer messages are billed one per 153 characters, or 67), and a calrs message can run to two, so a limit of N messages could bill about 2N segments. The admin card now labels the limit in segments per UTC day and shows today's segments next to today's messages. A message is sent only if its estimated segments fit what is left of the day. The estimate counts UTF-16 code units for text outside the GSM alphabet, as gateways bill it, so an emoji in an event title counts twice. Twilio and seven.io report the segments they billed, and the ledger row is corrected to that count; GatewayAPI and the webhook report none, so their rows keep the estimate.
- **Dashboard overview** (#403) - The overview opens with you: your face, a greeting by the time of day in your language and timezone ("Good evening, Olivier"), today's date and week, and one plain sentence about what is coming ("Tomorrow you meet Nina Rossi at 15:30. One request is waiting for your answer."). **Up next** shows the next meeting as the one large block: the time, a countdown in words ("tomorrow afternoon", "in 25 minutes", "Now, until 16:00"), the date, the place (the video service or the location), the guest and the Join button. Guests appear as **faces**: their initials on a warm colour that stays the same for the same person, mixed into the theme's own surface so it reads on every theme, on Up next, the requests waiting for your answer, the agenda and the week. The timezone notice, the default-hours note and the getting-started step fold into one quiet "N things to set up" line, each still actionable and dismissible. The week becomes a strip of seven days whose bars carry the guest's initials, open hours as a light dotted texture; a day with a confirmed booking opens that day on the bookings page. The four 30-day figures become **one sentence** ("8 meetings in the last 30 days, 4 h with guests"), with a comparison only when the 30 days before had meetings, above the 12-week bars; the day ruler is gone. Booking links become chips, your public page first. The sidebar and a few places where an icon carries meaning (Join, copy, set-up, time and place) get **Phosphor icons** (Phosphor Icons 2.1.1, MIT licence, vendored inline in `assets/phosphor/`, no CDN). The **default palette is warmer** (a slightly warm paper and greys, a warm charcoal in dark mode), on every page; preset and custom themes keep their own colours. No migration.
- **Dashboard overview in cards** (#414, #417) - The overview's blocks are now cards instead of sections under horizontal rules: each is a sheet on the page background with a hairline border and a softly tinted head band holding its title, count and link, and rows inside keep only faint hairlines. Up next keeps an accent tint. The page reads as three rows of two cards: Up next beside the requests waiting for your answer, Coming up beside This week, your booking links and favourite meetings beside the last 30 days and the meeting types; one column on narrow screens. The card is a shared component in `dashboard_base.html` (`.card`, `.card-head`, `.card-body`, `.card-part`, `.card.is-now`), and the event types list, event type form, overrides and embed pages, calendar sources, booking directory, time off, profile and settings, webhooks, API tokens, connected apps, troubleshoot, API docs and host notes now use it too: each section is a card with its title (or the list's search) in the band, forms are grouped into cards by topic with the save bar outside them, and the event type form's collapsible sections are cards whose band opens and closes them. The bookings page (one card, each section a part of it, under a band holding the one search for every section), the Invite Links page and each event type's invites page, the teams list (which gains a search by name or link), the team form and team settings (its members' time off included), every tab of the admin panel (the overview's blocks, the users and groups lists with their search and filters in the band, and each settings form) and the two-factor settings page, which moves into the dashboard, follow it too, and a test fails when a page of cards draws a ruled section again. Pressing / focuses the first search on screen, so on the admin panel it finds the open tab's. A card's content now sits centred in it: one space above the body, between the band and the body, and below it, and a list that opens or closes a card drops its outer row padding (before, a one-line card had about twice as much room below its content as above). A list row's buttons centre on its text (a tall record such as a booking, a webhook or a token keeps them on its first line), and a page's buttons sit on the line of its title instead of under its description. No migration.
- **Logo caching** (#356) - Pages link the logos with a version (`/logo?v=...`) that changes with each upload, so a new logo shows at once, and `/logo` and `/logo/dark` are cached for five minutes then revalidated with an `ETag` instead of cached for an hour. Uploads are written to a temporary file of their own, flushed to disk and renamed into place.
- **Public landing pages redesigned** (#406, #416) - The user page (`/u/{username}`) and the team page (`/team/{slug}`) drop the gradient banner, the striped cards and the arrows, and help guests choose a meeting by its purpose. The host is set like a business card on a tint of the brand accent, in one band: the photo, then the name, title and bio (a team shows its members as faces with their first names), and beside them, on wide screens, a compact block with only what is set: the host's usual hours as a small timetable under a heading that names the timezone once ("Usually available, Paris time", then one row per schedule, "Mon to Thu 09:00 to 17:30", "Fri 09:00 to 16:00", from the weekly hours of the meetings listed; more than four schedules say the hours vary by day; shown only when the meetings listed share one timezone), a "My time" button that shows the same rows in the visitor's timezone when it differs (the rows follow the visitor's 12- or 24-hour setting), and on one line where the host is based and the languages they speak (two new optional fields in Profile & Settings, the languages named in the visitor's language). The page is wider on large screens and the tenant logo larger (still on the left); on narrow ones the block goes under the bio. The meetings sit in cards, the title in a tinted band: one "Meetings" card with the count, or, when the host gives meetings a **section** (a new optional field of the event type form, with suggestions from the host's existing sections), one card per section and the others last under "Other meetings". The host sets the order of the sections and of the meetings with up and down buttons on a new page, `/dashboard/event-types/order` (linked from the section field), and team admins the order of their team page at `/dashboard/teams/{id}/order`. Each meeting shows its length drawn as small stopwatch faces (one per hour, the last one tinted in proportion) in a colour that follows the length, how the guest meets (video, phone or in person) and "Host confirms" when each request is confirmed by hand, each an icon and a label, and for team meetings who the guest meets ("with one of" or "with everyone" and their faces). A line above the cards says how booking works when there is more than one meeting. Migration `20261109074443_landing_sections_and_profile_facts`. The slot page's broken emoji icons (duration, location, timezone, time format) and the footer crab are now drawn as images, so they show on systems without an emoji font.
- **Lengths of time are written in the reader's language** (#416) - One formatter writes every length calrs shows on pages and in emails: the length of a meeting on the landing pages, the slot page, the booking form, the event types and invite links pages, the booking directory, the dashboard and the troubleshoot view ("45 min", "1 h 30", "2 Std."), and the notice periods in sentences, with the language's plurals and whole days as days ("at least 1 day of notice" instead of "at least 1440 minutes notice").
- **Long lists are paged on the server** (#415) - Lists that grow with an instance now show one page at a time, 50 rows by default, with **Previous** and **Next** and "1 to 50 of N" under them, instead of rendering everything or stopping at a hidden limit. The bookings page pages each of its five sections on its own (`pp`, `cp`, `bp`, `rp` and `xp` in the URL, each link keeping the other sections' pages and scrolling back to its section): **Upcoming** and **Available to claim** used to stop silently at 50, **Waiting for your decision** had no limit, and **Last 30 days** (30) and **Cancelled and declined** (50) could not be paged; their counts and the page's summary are now totals. Cancelled and declined now reads from 30 days ago onwards, so far-future cancellations sit on its last pages. A day link of the overview's week opens the page of Upcoming that shows the day. The search boxes of the bookings page, the event types page and the Invite Links page now search every page on the server (press Enter; typing still narrows the rows shown at once), and the page links keep the search. Cancelling, approving or asking a guest to reschedule from a page of the bookings list returns to that page and search, and changing a group member's weight returns to that group on its page of the admin Groups list; the page to return to must be a dashboard path of this site. Also paged: the invites of an event type, the Invite Links page, the teams list, the event types page (your own event types first, then the team ones, counted and paged as one list), and the members of a team's settings page (the save still keeps every member, and leaving the page with unsaved changes asks first). The admin panel's Users list is always searched, filtered, sorted and paged on the server (it did so past 100 users only), and its Groups list moves to the server too: search by name, 25 groups a page, ten members a group with their own pages; the two lists keep each other's place. Public team pages and team slot pages load and show a capped set of faces (12 on the team, 8 per meeting, 6 on the slot page) and "+N" for the rest, and screen readers hear "and N more" instead of every name. A user in two teams watching the same event type now sees each claimable booking once. The REST API and MCP keep their cursors. No migration.

### Fixed

- **Long-running recurring events block their current occurrences** (#376) - Recurring events were expanded from their first occurrence with a cap of 2000 steps, so a series started years ago (a daily stand-up since 2021, a weekday meeting since 2019) ran out before today and its current occurrences stopped blocking slots, on the booking pages, at the booking check, for shared resource feeds, in the troubleshoot view, the CLI and MCP busy times. The expansion now starts at the requested window however old the series is, with a cap per window, and `calrs booking create` checks recurring events too. Rules that read as free before are now expanded: yearly series (birthdays, "last Sunday of March"), `BYMONTHDAY` (the 1st and 15th, the last day of the month), `DAILY` with `BYDAY` (which blocked every day before), `WKST`, `BYSETPOS` ("the last weekday of the month", as Thunderbird and Apple write it, whose `COUNT` used to run out early), a bare monthly `BYDAY=MO` (every Monday), positions such as `-2MO`, and rules written in lower case. A `COUNT` keeps counting cancelled occurrences, as RFC 5545 says (a daily series with an `EXDATE` used to end one day late), weekly days are walked in calendar order whatever order `BYDAY` lists them in, a UTC `UNTIL` is read in the event's own zone (east of UTC the last occurrence was dropped), a series in another zone than the host's is read in the host's day, and DTSTART always blocks as the series' first instance, even when the rule itself would skip it. Extra dates a series adds with `RDATE` (in any form: date, date and time in UTC, under a timezone or floating, period) now block too, with or without an `RRULE`, and do not use up its `COUNT`; an `EXDATE` or a moved occurrence takes them out as usual (migration `20261108175519_event_rdate` flags the series already cached; on Exchange impersonation sources their dates arrive with the next sync). A rule calrs cannot expand now blocks instead of reading as free: for `BYYEARDAY`, `BYWEEKNO`, `RSCALE`, `SKIP` or any other part calrs does not implement, the event's own time every day from its start; for an hourly rule or `BYHOUR`, all the time from its start; in both cases within its `UNTIL` (or `COUNT` when known). The troubleshoot view labels it, sync logs it once, and the overview's week marks its time apart (the busy band with a dashed outline) with a tooltip saying why and a link to the troubleshoot view of that day.
- **Bookings at a clock change block only their own time** (#377) - Around a backward clock change, a booking's busy time was widened by the length of the change on both sides, so a booking that merely spanned the change also blocked the hour before it and the hour after it. Its busy time is now the exact range of wall-clock times it covers, as for time off (#366): an end moves out only when it falls inside the repeated hour, so both occurrences of that hour stay blocked when the booking is in it, and nothing outside it is.
- **SMS limit could be overshot by concurrent bookings** (#399) - The limit was read before each send and the message recorded after it, so bookings arriving together all passed the check. Each message now reserves its segments in the usage ledger in one atomic statement before calrs calls the gateway, and gives them back if the gateway refuses it. A send that may have reached the gateway without a usable answer (a timeout once the request was sent, a dropped connection, a 5xx, an unreadable answer, including a seven.io HTTP 200 whose body cannot be read), which the gateway may have delivered and billed anyway, keeps its reservation and is shown on the admin card as having no answer from the gateway: the limit errs toward over-counting. A request that never left calrs (connection refused, a DNS or TLS failure, or the Twilio trial-mode account check failing) gives it back. A ledger that cannot be written sends nothing. Migration `20261108200223_sms_usage_status`.
- **SMS test messages were not counted** (#399) - **Test gateway** with a phone number sent a message that appeared nowhere in today's count or cost and ignored the daily limit. Test messages are now recorded (event `test`), counted in today's figures and against the limit, and refused once it is reached, with a message saying so. The free credential check (empty recipient) records nothing.
- **Twilio trial mode on a full account texted guests the template name** (#399) - With `CALRS_SMS_TWILIO_TRIAL` left set after the Twilio account was upgraded, only the admin's credential check noticed; every guest was texted the literal `sms_appointment_reminders` at full price. calrs now reads the account type before the first trial-mode send (again every hour, or when the configuration changes) and refuses to send to a full account, logging an error, and checks it once when `calrs serve` starts. Bookings and emails are unaffected.
- **Creating a team event type keeps its scheduling mode** (#400) - A team event type created as collective was stored as round robin, from the event types form with a team picked and from the team form alike; only saving it again from its edit page made it collective. The team form also dropped the visibility, the reminder, the additional guest limit and the member priorities or exclusions it showed, and offered no member card, while the event types form offered no watcher teams. Both create forms now store every setting their edit page stores, a test holds them to it, a scheduling mode or visibility outside the known values is stored as the default instead of as posted, and the watcher teams saved are only those the form offers its user (every team for a global admin, otherwise the teams they belong to); a watcher team already attached that the editor is not in is shown as a read-only row on the edit form (named "A private team" when it is private) and kept whatever the form posts, where toggling any other team used to drop it. Member weights and watchers are now saved in the same transaction as the event type, created weights are kept to the 0 to 3 the priority buttons give, and a personal event type stays round robin on edit too. Present since team event types gained the collective mode.
- **Rate limits no longer put every client in one bucket without a reverse proxy** (#85) - With no `X-Forwarded-For` header, every client was counted as "unknown", so on an instance exposed directly one person mistyping a password ten times locked everyone out of signing in for 15 minutes, and the same went for two-factor codes, bookings and OAuth. calrs now counts each connection's own address, unless it comes from a trusted proxy (see Security).
- **A limited invite link can no longer be used more times than allowed** (#373) - A booking through an invite link checked the remaining uses and counted its own use in two separate steps, so guests submitting at the same moment on a single-use link could all get a booking. The use is now counted in the booking's own database write, only while one is left: the extra submissions are refused (as used, or as expired or invalid when the link expired or was deleted meanwhile), and a booking that fails does not spend a use.
- **A booking you claimed as a watcher now makes you busy** (#374) - After claiming a booking on another member's event type, you were still offered as free at that time on your own event types (unless the copy written to your calendar had been synced back). Confirmed bookings you claimed now block your slots, the booking-time checks, reschedules and approvals, and the availability troubleshooter shows them as "(claimed booking)". Moving or approving a booking you claimed also checks that you are free at the new time, since your claim stays on it.
- **Members excluded from a collective event type are no longer made busy by its bookings** (#375) - A member set to weight 0 on a collective event type is not one of its hosts, yet each of its bookings still blocked that member's other event types. Excluded members are now free during those bookings; they already did not gate its availability. The event type's creator is busy for them only while a member of the team and not excluded, and the dashboard overview counts them the same way.

### Security

- **HTTP client upgraded to reqwest 0.12** (#85, FINDING-19). reqwest 0.11 is end of life. calrs now uses 0.12 (still rustls, no OpenSSL), the version the OpenID Connect client already used, so the build carries one HTTP client stack instead of two. Behaviour is unchanged: HTTP/2 is still offered and response text is still decoded by its charset, redirects are followed the same number of times, and the outbound URL guard (#363) keeps checking and pinning every address. reqwest 0.12 accepts a proxy setting of any scheme, so calrs now checks itself that `HTTP_PROXY`, `HTTPS_PROXY` and `ALL_PROXY` name an `http://` or `https://` proxy and ignores the rest (SOCKS), as 0.11 did. A proxy written without a scheme (`localhost:3128`) is now recognised as the proxy's host, so the resolver exempts it and URLs naming it are refused, as with `http://localhost:3128`. The clients outside the private-host policy (Google, Microsoft and Graph, SMS gateway, captcha, meeting webhook, OIDC) now read proxies the same way, where 0.12 on its own would have sent their plain-HTTP requests to a SOCKS proxy as if it were an HTTP one. The Google token, userinfo and Meet clients no longer follow redirects (Google answers them directly, and 0.12's default would have followed one more than before). Reading one CalDAV event (Google Meet updates) is now capped like every other CalDAV response.
- **`calrs resource probe` refuses private addresses before its feed request** (#363) - Its ICS feed request went to a private or reserved IP literal, or to an outbound proxy's own host, without the check the server's feed fetch applies. It now refuses those unless they are on the private-host allowlist, like its CalDAV discovery already did.
- **Outbound calendar requests connect only to addresses they checked** (#363) - The private-host check on CalDAV, EWS, resource feed and webhook URLs looked the host up once, and the request then looked it up again, so the two answers could differ. These requests now go through one shared client (`src/net_guard.rs`) that resolves the host at each connection, refuses it when any address is private or reserved unless the host is on the private-host allowlist, and connects only to the addresses it checked. It covers CalDAV and EWS sources (including the organization-wide Exchange endpoint and Autodiscover), resource feeds and resource calendars, booking webhooks and `calrs resource probe`, and also the hosts a server names on its own: a CalDAV href on another host and a redirect go through the same check. Private IP literals, which need no lookup, are checked against the allowlist at every request, the saved URL included. A refused request stores a generic error (no address) on the sources page and in the owner's alert email, and logs the address at warn level; the save-time check no longer shows the address a host name resolved to either. Allowlist entries that are IP addresses now match any spelling of the address (`fd00:0::1` and `fd00::1`). The meeting webhook and the captcha verification no longer follow redirects, which could re-send the signed body or the captcha secret to another host (the SMS client already did not). Calendar requests still honour `HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY` and `NO_PROXY`; a request that goes through a proxy cannot be pinned (the proxy resolves the name), so for those, filtering private addresses is the proxy's job, which calrs logs when it starts (any command) along with any proxy setting it could not use (SOCKS: those requests go direct and are checked); hosts in `NO_PROXY` get the full pinning, and a URL, server href or redirect that names a proxy's own host is refused unless that host is allowlisted. Booking webhooks still use no proxy. The fixed Google and Microsoft endpoints are unchanged, as are the admin-configured captcha server, meeting webhook, SMS gateway and OIDC issuer, which were never under the private-host policy.
- **`X-Forwarded-For` is believed only from a trusted proxy** (#85) - The rate limits took the client's address from `X-Forwarded-For` whoever sent it, so a client talking to calrs directly could send a new made-up address with every sign-in attempt, two-factor code, booking or OAuth request and never be limited. The header is now read only when the connection comes from a trusted proxy, every line of it in order, right to left past the trusted hops, with ports dropped; otherwise the connection's address is the client. A hop that is not an address puts the request in a bucket of its own, never the proxy's. `X-Real-IP` and `Forwarded` are ignored. The list is `CALRS_TRUSTED_PROXIES` (addresses and CIDR ranges, or `none`), else the new **Trusted proxies** field in the admin System settings, else loopback, private, unique local and link-local ranges; a range trusting everyone (`0.0.0.0/0`, `::/0`) is refused, and System settings check every field before saving any, so a refused list saves nothing else from the form either. IPv6 clients now count by their /64. **Upgrade note:** Caddy or Nginx on the same host or Docker network keeps working unchanged. A proxy on a public address (load balancer, CDN) must be listed, or every client counts as the proxy. An instance exposed directly on a LAN trusts LAN peers by default: set `CALRS_TRUSTED_PROXIES=none` there; behind a proxy with LAN users, list only the proxy's address. Behind Docker's userland proxy (IPv6 published ports, hairpin), every client looks like the bridge gateway and shares one bucket; see the security docs. Migration `20261108203003_trusted_proxies`.
- **Availability overrides are addressed by event type id** (#85, FINDING-15) - The overrides pages looked an event type up by its slug alone, so when two users both had an `intro` event type an administrator could view or add overrides on the wrong one, and a team admin could do the same with two teams sharing a slug. The pages now live at `/dashboard/event-types/{id}/overrides` and every link uses that. An old slug URL still works when the slug names exactly one event type you may manage; otherwise it answers "Not found" instead of guessing.
- **The booking rate limit survives a restart** (#85, FINDING-10) - The per-address limit on booking submissions (10 per 5 minutes) was kept in memory only, so restarting calrs gave every address a fresh budget. Its counts are now also kept in the database and read back at startup; only accepted submissions write, so a flood of refused ones never reaches the database, and a failed write keeps the decision made in memory. The MCP invite-link limit gets a bucket of its own. Migration `20261108230754_rate_limit_counters`.
- **The secret key and decrypted credentials are wiped from memory** (#85, FINDING-14) - The encryption key (from `CALRS_SECRET_KEY` or `secret.key`) and its long-lived copies, the plaintext of every decryption, the CalDAV, EWS, SMTP and SMS credentials in calrs's own structures, OAuth access tokens, and the captcha, meeting webhook and EWS service-account secrets the server keeps in memory are now cleared when released (`zeroize`), as is the AES key schedule. Copies made inside libraries (HTTP and SMTP clients, the OpenID Connect client) and the process environment are outside its reach.

### Upgrade notes

**Back up your database before upgrading.** Behaviour changes to know about:

- **Calendar sources on a private address are checked at every request** (#363) - 2.0.0-beta.3 and 1.23.1 said existing CalDAV sources keep syncing after the IPv6 range fix, because their URLs were only checked when saved. That is no longer true: a CalDAV or EWS source, the organization-wide Exchange endpoint or a resource calendar whose URL names a private or reserved IP literal (for instance `http://[fd12::1]/`, accepted before the fix), or whose host name now resolves to one, stops syncing until it is on the private-host allowlist (`CALRS_ALLOW_PRIVATE_HOSTS` or Admin panel, System). List an IP literal as the address itself, without brackets: `CALRS_ALLOW_PRIVATE_HOSTS=fd12::1,10.0.0.5`. Behind an outbound proxy, make sure the proxy refuses internal destinations, or list internal calendar hosts in `NO_PROXY` so calrs checks them itself. The CLI now reads the allowlist (and base URL) stored in the database for every command, not only `serve`.
- **Availability overrides are addressed by event type id** (#85) - The pages moved to `/dashboard/event-types/{id}/overrides`. A bookmarked slug URL redirects there when the slug names exactly one event type you may manage, and answers "Not found" otherwise.
- **Team event type create forms save every field** (#400) - Both create forms now store the scheduling mode, visibility, reminder, additional guest limit, member priorities and watchers they show, so a collective team event type is created collective. A scheduling mode or visibility outside the known values is stored as the default (round robin, public) instead of as posted.
- **Watcher teams are limited to the editor's own teams** (#400) - An editor can add as watchers only the teams they belong to; a global admin, any team. A watcher team already attached that the editor is not in stays, shown read-only on the edit form, a private one without its name.
- **Recurrence rules calrs cannot expand now block time** (#376) - They used to read as free. A series with an hourly rule or `BYHOUR` now blocks all the time from its start, one with `BYYEARDAY`, `BYWEEKNO`, `RSCALE`, `SKIP` or another part calrs does not implement its own time every day, both within its `UNTIL` (or `COUNT`). Hosts with such events lose that availability; the troubleshoot view names the event and the overview marks the time.
- **An unreadable Exchange reply is a sync failure** (#369) - Malformed or truncated XML, an HTML page, or an answer missing its items used to read as a calendar with no events. It now fails the source's sync (the cached busy times stay in use), so an owner whose Exchange server or proxy answers that way can get the source-failure email.
- **An existing SMS daily limit now counts segments** (#399) - A limit of 100 used to allow 100 messages; it now allows 100 segments, which is 100 short messages but only 50 that run to two segments (often the case in languages with accented letters, where one character outside the GSM alphabet halves the segment size). Raise the limit if you sized it in messages. `CALRS_SMS_DAILY_CAP` changes meaning the same way. Test messages, and sends whose outcome is unknown, also count against it now. One migration (`20261108200223_sms_usage_status`).
- **Rate limits trust `X-Forwarded-For` only from trusted proxies** (#85) - Caddy or Nginx on the same host or Docker network needs nothing. A proxy on a public address must be listed in `CALRS_TRUSTED_PROXIES` or the admin System settings; an instance reached directly on a LAN should set `none`. See Security above and the security docs.

## [2.0.0-beta.3] - 2026-11-08

The 2.0 features that waited in pull requests land: native Microsoft 365 and Outlook.com calendars through Microsoft Graph (#229, PR #290; thanks to @adeg, who wrote it and offered to maintain the provider), organization-wide Exchange calendars through impersonation (#138), Google out of office (#240), MCP over HTTP with OAuth (#273), a REST API with an OpenAPI reference (#169), booking webhooks (#168), booking questions (#210), host notes (#173), time off (#46), a write calendar per event type (#47) and a guest email footer (#223). Bookings are now checked one after the other under a lock, and an availability check that fails refuses the booking instead of treating the host as free. Twenty-three migrations, and a few changes of behaviour: read the upgrade notes below. **Back up your database before upgrading**, as for any pre-release.

Docker: this version is published as `:2.0.0-beta.3` and `:next`. `:latest` stays on the 1.23 line until 2.0 is final.

Thanks to @adeg, @chetan, @huntervcx and @optimistic5 for the pull requests, and to @threema-danilo, @gounthar, @baptistebca, @alexture, @WEBDIENSTE and @Martin-Hausleitner for the requests and examples. Please field-test on a copy of your database and tell us what breaks.

### Added

- **Booking questions** (#210, #170) - An event type can ask guests more than their name and email: a **Booking form** section in the event type form adds questions of five kinds (short text, long text, one choice, several choices, checkbox), each required or optional, with a help text, in the order you set (Move up, Move down). A checkbox can record a consent (a privacy policy, a recording, a newsletter) with a policy link; an unticked optional box is kept as "no", and a consent box is never ticked in advance. The notes field gets its own setting: optional (as before), required or hidden. Answers are stored with the booking along with the question as the guest read it, so editing or deleting a question never rewrites a past booking. They are shown on the bookings page and the booking's notes page, returned by the REST API as `answers`, in the host emails that show the notes (new booking, approval request and reminder, booking confirmed, host reminder, reschedule request), on the guest's confirmation page and in their confirmation and pending emails, in booking webhooks (`booking.answers`, keyed by a stable `key`), and in the event calrs writes to the host's calendar, except questions marked to stay out of it (for sensitive answers delegates should not read). Never in email subjects, the emailed `.ics`, additional attendees' emails, shared resource calendars, SMS or logs. Limits: 20 questions, 30 choices per question. Duplicate copies the questions. Whoever may edit the event type edits its questions. Thanks @WEBDIENSTE for the detailed examples, @alexture for the consent checkboxes, @Martin-Hausleitner (#170) and @optimistic5 (#232); please field-test it. One migration (`20261108101918_booking_questions`).
- **Microsoft 365 / Outlook through Microsoft Graph** (#229) - Delegated OAuth with PKCE, calendar discovery and selection, busy-time synchronization, and booking creation, rescheduling, and cancellation. Recurring occurrences and moved exceptions synchronize with their original recurrence identity, which Graph omits unless explicitly requested. Personal Microsoft and organizational accounts use the same native provider. Microsoft Exchange on-premises (EWS) remains a separate backend. A calendar a colleague shared, which Exchange Online lists and serves as one of the user's own once accepted in Outlook, does not block the user's availability unless an event type selects it (the event type form now lists every synced calendar), and read-only calendars are not offered for write-back; one already selected stays selected, flagged on the sources page, and its writes fail until another is chosen. The calendar selection per source (#324) works for Microsoft sources too. The overview's calendar link opens Outlook on the web. Until a Microsoft source completes its first sync of the calendars that matter (the write calendar and those that count for availability), and past 730 days after its last complete sync, the host counts as busy rather than free, which the sources page, the troubleshoot view and a refused approval say; a calendar that counts for availability but can no longer be read, or a write calendar Microsoft no longer lists, fails the source's sync so the owner hears of it; a booking whose Outlook event vanished from the calendar it was written to is cancelled only once Graph finds it in none of the account's calendars, shared ones included (an event moved to another calendar keeps it, and any doubt cancels nothing, reported as a sync failure once it lasts a day). A suspended user's Microsoft sources are neither synced nor have their access refreshed until they are re-enabled. An administrator registers the application under **Admin > Sign-in and security**; see the Microsoft calendar guide. Thanks @adeg.
- **Calendar OAuth provisioning CLI** - `calrs config calendar-oauth --provider google|microsoft` reads credential JSON from standard input, encrypts the secret, and keeps it out of configuration dumps. Thanks @adeg.
- **Google out-of-office blocks availability** (#240) - An "Out of office" event in a connected Google calendar now blocks booking slots. calrs reads them through the Google Calendar API, the documented interface for them, with the existing OAuth connection (no new scope, no reconnect), on every sync of the primary calendar, from 90 days back to 366 days ahead, with recurring absences expanded by Google, and whole-day ones blocking their days in the calendar's timezone. They follow the calendar's busy toggle, the "sync this calendar" switch and per-event-type calendar selection like any other event, and show only as busy time. If the API call fails, the absences cached by the last good sync keep blocking for up to 7 days, and the source shows as failing so its owner is told. Needs the Google Calendar API enabled in the Google Cloud project, as for Meet. Migration `20261108065837_google_out_of_office`. Thanks @chetan.
- **Outgoing webhooks for booking events** (#168) - Event types → Webhooks (`/dashboard/webhooks`) adds a URL that calrs POSTs a versioned JSON message to (`"version": 1`) when a booking is created, requested, confirmed, declined, expires, is cancelled (with who cancelled) or rescheduled (with the old times). A webhook covers one event type (managed by whoever may manage it: the owner, the team's admins) or all of a user's personal event types. Every request is signed with the endpoint's secret, HMAC-SHA256 of the raw body in `X-Calrs-Signature` like the meeting webhook, and the body carries a per-attempt `timestamp` and an idempotency `id`, so receivers can refuse replays and duplicates; the secret is encrypted at rest and kept when the edit field is left empty. Deliveries are queued after the booking commits and sent by a background task: a webhook never slows down or fails a booking. Failures are retried after 1, 5, 15 and 60 minutes, 4 and 12 hours, and the last result, error and queue are shown per webhook, with a "Send test" button. URLs must be https (http only for a host on the private-host allowlist), carry no credentials and resolve to public addresses, checked again at every delivery with the checked addresses pinned for the connection; redirects are not followed and at most 200 characters of an error body are kept. Each webhook picks its events (all by default). A webhook on an event type outlives the user who added it. "Send test" is limited to 10 per user per 10 minutes. Admin-only by default: **Admin panel → Email and SMS → Booking webhooks** lets every user add them. Payload and verification examples: [docs/src/webhooks.md](docs/src/webhooks.md). One migration.
- **Write confirmed bookings to a calendar per event type** (#47) - Until now every confirmed booking went to the write calendar of each of the host's sources. An event type can now send its bookings to a calendar of its own, for instance coaching into a personal calendar and team calls into a shared work calendar: "Write confirmed bookings to" in the event type form, and a "Bookings by event type" section on the Calendar sources page that lists every event type you host. On a team event type each member chooses their own calendar, since the booking lands in the assigned member's (or each collective member's) calendar. Only your own calendars can be chosen. Without a choice nothing changes. A booking follows a changed choice at its next write (reschedule, approval, retry, claim), written there before the earlier copy is removed, and is deleted from wherever it was written; a disabled or removed source, or a chosen calendar that refuses the booking for good (deleted or read-only), falls back to the source setting. Google Meet events are created on the chosen calendar when it is a Google one and never move afterwards. Thanks @gounthar and @baptistebca for the request.
- **Host notes on a booking** (#173) - The hosts of a booking can keep notes about it (what was said on a call, what to prepare), separate from the guest's own notes: the booking's title on the bookings page or the overview opens `/dashboard/bookings/{id}/notes`; a row shows an **Edit note** button (or, on the overview agenda, a quiet "Host note" marker) only once a note exists. Readable and editable by the event type owner, the member a round-robin booking is assigned to, every member of a collective booking (except excluded members) and the watcher who claimed it, following the team's current members; anyone else gets the dashboard's 404 page. A save made while an admin impersonates a host records the admin, "as" that host. Shown on the dashboard and in the host emails sent afterwards (reminder, approval reminder, booking confirmed, cancellation, reschedule request), and returned by the REST API as `host_notes` to the hosts who may read them, never to the guest: not on any guest page, in guest emails, SMS, `.ics` files, webhooks or the calendar event calrs writes. A save made from a stale page is refused instead of overwriting another host's edit (a version counter), and shows the version saved meanwhile. Multi-line notes keep their line breaks in HTML emails. Notes survive reschedules and cancellations, and the bookings page lists the bookings due in the last 30 days (held, cancelled or declined) so hosts can add notes after the call. Each host email includes the notes only if its recipient may still read them. Migration `20261108032313_booking_host_notes`.
- **Members' time off on the team settings page** (#46) - Team admins see a read-only **Time off** section on `/dashboard/teams/{id}/settings` listing the upcoming time off of the team's members: the member's name and the dates and times in the admin's own time zone, never the note the member gave the period. Members of the team and other users do not see it, and it is absent when no member has time off planned. The Time off page tells users so, under the note field.
- **Cancelled bookings on the bookings page** (#173) - A **Cancelled and declined** section lists the bookings you host that were cancelled or declined, future ones and those due in the last 30 days, each title opening the booking's host notes, so the notes of a meeting cancelled for a later date stay reachable. It follows the host-notes rule: a booking you do not host never appears. **Last 30 days** now lists the meetings held, so a cancelled one is listed once. Absent when there is nothing to list.
- **Time off** (#46) - A **Time off** page in the dashboard (and `calrs user time-off` in the CLI) holds the periods you take no bookings: whole days, or part of a day with a start or end time, in your profile time zone, with an optional note only you see. Every event type you host follows them: personal ones lose the slots, round robin skips you and your teammates still take the bookings, collective loses the slot. The booking check, reschedules and approvals refuse the period too, the troubleshoot view shows it as "Time off" with your note, and the overview no longer counts it as open hours. Guests only see that the times are not available. Bookings already in a new period are kept, not cancelled. Ended periods are deleted after 30 days. New migrations `20261107214059_user_time_off` and `20261108005717_booking_participants`: a dynamic group booking (`/u/alice+bob/...`) now remembers its co-hosts, so rescheduling or approving it checks that every one of them is free, not only the first.
- **Guest email footer** (#223, #350) - Admins can set a short footer (bold, italic and links, 500 characters at most, one text for all languages) added to every email a guest or an additional attendee receives: confirmation, reminder, cancellation, pending notice, decline, expiry, "pick a new time", reschedule and invite. An event type can replace it with its own. Host, watcher and claimant emails never carry it. Only admins write footers, unless an admin turns on "Let all users set a footer on their own event types" (separate from the SMS policy). Two migrations (`20261107192406_guest_email_footer`, `20261107212745_claimant_attendee`). Thanks @optimistic5.
- **REST API** (#169) - A small JSON API under `/api/v1` for integrations: list the event types you manage (and the internal ones the directory offers you, read-only), read their bookable times over up to 31 days in any timezone, read the bookings you host, book an event type you manage for a guest, cancel a booking and ask the guest for a new time. Slots come from the booking page's own engine, and writes go through the booking form's and the dashboard's own code, refactored into shared functions with the web pages unchanged: a booking made through the API is validated, re-checked under the booking lock, made pending or confirmed, emailed, written to calendars and texted like one made on the booking page, with two differences, since it is the host booking for the guest: it asks none of the event type's booking questions (required consents included), and it keeps the guest's notes even when the event type hides the notes field. A guest phone stored before the event type stopped asking for one is returned as `null`, as every other channel hides it. Authentication is a Bearer token, never a cookie: OAuth applications get tokens for the new resource `<base>/api/v1` from the server MCP uses (scopes `event-types:read`, `slots:read`, `bookings:read`, `bookings:write`, shown on the consent page and on Connected apps), and **Profile & Settings → API tokens** creates personal access tokens for scripts (shown once, stored hashed, chosen permissions, optional expiry, revocable). Only admins can use the API (personal tokens or OAuth grants for it) unless the admin turns on "Let all users use the REST API"; MCP is unaffected. API bookings and cancellations queue the same webhooks as the web. Bookings through the API are capped at 50 per user per day and 10 additional attendees each, since each one sends email. A second "pick a new time" request is refused while the guest has not answered the first (see the upgrade notes). Tokens follow the session rules: MFA policy, deleted on suspension, password or MFA changes, and by the admin's "Revoke connected apps". Errors have one shape (`{"error": {"code", "message"}}`), lists are cursor-paged, requests are rate limited per token and writes per user, and `POST /api/v1/bookings` accepts an `Idempotency-Key`. No endpoint returns credentials, booking tokens or calendar data. See the new "REST API" chapter of the docs. Migration `20261108093146_api_tokens`.
- **OpenAPI document and interactive reference for the REST API** (#169) - `GET /api/v1/openapi.json` serves an OpenAPI 3.1 description of the API, generated from the handlers themselves with `utoipa` (every operation, its parameters, request bodies, the answer of each status with the error codes it can carry, the `Idempotency-Key` and `Retry-After` headers, pagination, both Bearer schemes with the scope each operation needs), with the server and OAuth URLs of the instance. It is public, since it describes the API and holds no data. Tests fail when a route and the document disagree, when an operation documents another scope than its handler checks, or when an answer does not match its schema. **`/api/docs`** renders it for signed-in users with Swagger UI 5.34.1, vendored in the binary (Apache-2.0, about 1.9 MB, no CDN, no external font or request, under the usual Content-Security-Policy): "Try it out" works with a personal access token pasted under Authorize and never sends the session cookie. Linked from the API tokens page.
- **Organization-wide Exchange calendars through impersonation** (#138) - An admin configures one Exchange (EWS) endpoint and one service account holding the `ApplicationImpersonation` role (Admin, Sign-in and security tab, Exchange card), and every user gets a managed calendar source that reads their own mailbox, with no credentials to enter. Optional: auto-provisioning, a lock on user-added sources, and a domain override for an AD whose login domain is not the mail domain. Hardened before release:
  - Only a trusted address gets a mailbox: an account created with `calrs user create`, an SSO account whose email the identity provider marks verified (checked again at every login, and a login that is not verified removes the managed source), or an account an admin confirmed, on the card or with the new `calrs user trust-email <email>`. Self-registered accounts never get one on their own, and accounts that exist before the upgrade start unconfirmed.
  - Registration now refuses an address that differs from an existing one only in letter case, and addresses are compared without regard to case when provisioning.
  - The domain override rewrites only addresses in the users' domain you name, an address without exactly one `@` is never provisioned, and one mailbox serves at most one user (a conflict is shown in the status table).
  - Managed sources keep busy times only: no title, description, location or iCal text is stored for events from a managed mailbox, so admins cannot read mailbox content through calrs.
  - Suspended users, and every managed source while the feature is off, are neither synced nor written to, without counting as failures. "Remove managed sources and clear the service password" takes the feature out of service; bookings already written into mailboxes stay there.
  - The write calendar of a source must be one of its own calendars.
  - The global endpoint must be https, and saving a new endpoint or service account without retyping the password clears the stored one, so it is never sent to a server it was not typed for.
  - Addresses are compared as ASCII (a non-ASCII address names no mailbox), registration stores the address it checked, SSO linking by email ignores case, and an owner verified by the identity provider takes a mailbox over from an account that is only admin-confirmed.
  - A sync that started on a mailbox the source no longer reads stores nothing, calendars the mailbox no longer lists are dropped, and calendar folder names are replaced by neutral ones.
  - An admin can remove one user's managed source from the status table.
  - The status table shows 50 sources a page, failing ones first, with a search by user or mailbox once a list runs over one page; the addresses waiting for confirmation are paged too, so a large organization does not load every user on each visit to the admin panel.
  - An EWS calendar folder is only dropped after two listings in a row miss it, never on an empty or malformed answer (an HTTP 500 or a proxy's sign-in page now fails the sync); this also protects users' own EWS sources.
  - With an identity provider that does not send `email_verified` (ADFS, Entra ID by default), an admin's confirmation of an unchanged address survives SSO logins.
  - A confirmation covers exactly the address and mailbox the admin saw, and is refused if either changed since.
  - A new domain override that re-maps an admin-confirmed address asks for a new confirmation; only a new server, not a rewritten URL, resets the managed sources, and the card counts the event types that lost a calendar selection.

  Thanks @huntervcx. See "EWS Impersonation (Exchange)" in the docs.
- **MCP over Streamable HTTP, with OAuth** (#273) - calrs serves a [Model Context Protocol](https://modelcontextprotocol.io/) endpoint at `/mcp`, so an AI client (Claude, Cursor and the like) can list the event types you can distribute, read your own busy times and create single-use invite links, as you. The client registers itself and the user approves it on a consent page after signing in as usual (password, two-factor code, or SSO): no API token to copy, nothing to enable. It is a small first-party OAuth server: public clients, S256 PKCE only, exactly registered callbacks (loopback port relaxed per RFC 8252), single-use two-minute codes, hashed tokens, one-hour access tokens and rotating refresh tokens whose replay revokes the grant, and revocation. The busy-time tool returns merged anonymous intervals only, never event titles, and no tool books, cancels or emails anyone. Grants follow the session rules of local MFA (#213): the approval needs a fully signed-in session, a grant made without MFA stops working when the admin requires it, and suspending a user, resetting their password or their MFA, or changing their MFA deletes their grants along with their sessions. A **Connected apps** page in Profile & Settings lists the applications a user approved (permissions, approval day, last use) with a Revoke button, and the admin panel's user menu can revoke all of a user's connected apps. The OAuth endpoints are rate limited per IP. See the new "MCP integration" chapter of the docs. Two migrations. Thanks @chetan, and please field-test it with your MCP clients.

### Changed

- **CalDAV responses are read with a real XML parser** (#325) - The CalDAV client read server answers with a hand-written string search, which kept needing server-specific fixes (Kerio Connect's namespaces on `<response>` in #312, prefixes in #296, SOGo's in #15). It now parses them with `quick-xml` and matches elements by namespace URI, so any prefix, a default namespace, or a namespace declared on the element itself all read the same; `calendar` and `calendar-data` are recognised in any namespace, as some servers write them in the WebDAV one. Properties come only from a `<propstat>` whose status is 2xx. PHP warnings a Baikal or Nextcloud install appends after the answer are ignored. Answers from the servers calrs is used with (BlueMind, Nextcloud, Baikal, Radicale, SOGo, Kerio Connect, Zimbra, iCloud, Google, Fastmail) read as before. What changes: the PROPFIND and REPORT answers a sync acts on must now be a 207 (or a 200 carrying a multistatus) with a well-formed WebDAV multistatus body. Any other status, an empty body, malformed XML, or an HTML error page fails that calendar's sync with an error. Before, an empty 5xx body or a proxy's error page read as a calendar with no events: the cache survived, but the calendar's new ctag was stored, so its changes were missed until the next daily full resync. A rejected time-range or sync-token query still falls back as before. A sync-collection the server cuts short (a 507) is now continued on the next sync instead of the calendar being skipped as unchanged. Error messages give the status only, no longer the start of the server's answer, which on a shared calendar can quote other people's events. Bodies are read with a 64 MB cap as they arrive and parsed off the threads serving pages; the XML is limited to 128 levels of nesting, a million elements and 256 namespace declarations in scope, and entities are never expanded beyond the predefined ones. Thanks @threema-danilo for the report and the push to do it properly.
- **Booking directory scales to large instances** (#340) - The directory's visibility rules, search and favorites filter now run in SQL, 50 meetings to a page with Previous and Next links once there are more, and the host search only reads the members of the meetings on the page. Search stays literal, case blind in every alphabet, and multi-word. The dashboard shows the first 12 favorites and links to the rest. Searches drop control characters and use at most 8 distinct words. A favorite still never grants access: every query applies the same checks. A directory that fits on one page looks exactly as before.
- **Admin Users tab and overview on large instances** (#343) - Past 100 users, the Users tab searches, filters, sorts and pages on the server (25 rows per page, state in the URL), so 2,000 users no longer mean megabytes of HTML; promote, disable and delete return to the same page. The overview's booking figures (totals, weekly chart, rankings) are kept for a minute on instances with more than 20,000 bookings, with a note saying how old they are; user counts, calendar health and the attention list stay live. Smaller instances behave as before.

### Fixed

- **A calendar Microsoft no longer lists is removed** - A deleted calendar, or one whose share was removed, would stay in the cache and its events kept blocking slots. The next sync drops it with its events, except the source's write calendar. A calendar you turned off in the calendar selection is kept, with its setting, as long as Microsoft still lists it, and an empty listing removes nothing. EWS sources keep their own rule (#362). Thanks @adeg.
- **Microsoft snapshot reconciliation** - Only events starting inside the fetched window are compared, as instants rather than date prefixes, and a vanished event cancels its booking only on the calendar it was written to. On Microsoft, an empty snapshot removes the events deleted since the last sync, and one unreadable item does not stop the rest of its calendar from syncing: the readable ones are cached and nothing is removed until a clean snapshot, and the source reports the sync as failing meanwhile: the sources page shows the error at once, and the owner is emailed once the source has failed at least three times over more than an hour, if SMTP is configured. EWS keeps its own sync path. EWS timestamps with fractional seconds (`20230207T170000.000Z`) now parse. Thanks @adeg.
- **Cancelling removes every host copy** - With no destination chosen for its event type, a booking is written to the write calendar of each of the host's sources, but cancelling or rescheduling deleted only the one its stored calendar named, leaving the others in the host's calendars. Each copy is deleted now; copies recorded at a chosen destination (#47) are deleted where they were written, as before. A booking cancelled because its event was deleted from a calendar loses its other copies too (a claimant's, those at a destination, the host's other write calendars), as on any host cancellation.
- **The event type's calendar help** said an empty selection checks every calendar; it checks the busy ones, which leaves out calendars colleagues shared. Corrected in every language.
- **No more duplicate invitations from Google Calendar** (#237) - A booking written to a Google calendar reached the guest twice, calrs's invitation and Google's own, because Google's CalDAV ignores the `SCHEDULE-AGENT=CLIENT` marker other servers honour. On Google, the event is now written without attendees over CalDAV, and the guest and additional attendees are added through the Google Calendar API with `sendUpdates=none`, which Google documents as sending no notification. The guests stay on the event, so Google Meet lets them in without the "ask to join" lobby. Reschedules, Meet time changes and cancellations go the same silent way. Only one Google copy per booking lists the guests (the Google Meet owner's, else the host's), since Google adds the event to each attendee's own Google Calendar: the other members' copies of a collective booking and a claimant's copy carry none. Without the Calendar API enabled, a new event is written without attendees; when the API fails for a moment (rate limit, server error, no answer within 30 seconds) nothing is written and the write-back retries, as it does when the guests cannot be added back after a write. Other CalDAV servers are unchanged. Thanks @chetan.
- **Google Meet creation failures stop at once** (#237) - calrs read the conference status from a field Google does not send, so a failed Meet creation was retried five times before giving up; it now reads `conferenceData.createRequest.status.statusCode` and stops on `failure`. Calendar API errors no longer carry Google's response body into the logs, and a refused Google token request is reported with its HTTP status and OAuth error code only. Thanks @chetan.
- **Bookings under concurrent load** - Several booking requests arriving together could wait on each other for database connections for up to 30 seconds, and an availability check that failed was then treated as a free calendar. A booking now opens its database transaction only for its writes, after its checks, and every booking, guest reschedule and approval runs its checks and its write under one process-wide lock, so concurrent requests are checked one after the other and each sees the bookings made before it, on any event type of the host. Nothing under that lock waits on the network: resource feeds are refreshed before it, and read from the cache under it. An availability read that fails at booking time (calendar events, bookings, time off, working hours, Microsoft coverage, shared resources, date overrides and slot settings, the booking's hosts) now refuses the booking, reschedule or approval with the "try again" error page (a 500 through the API) rather than treating the host as free; slot pages keep showing what they can read and log the error, except that an unreadable list of required resources now hides the slots, as an unreadable resource calendar does.
- **Overview of team members** - A round-robin booking with no assigned member (the member's account was deleted, or an old row) was listed on the overview of every member of the team, as if it were collective. It is now listed for the event type's owner only; collective bookings are unchanged.

### Security

- **The private-address check missed most IPv6 private ranges** (SSRF). It only matched `fc00::/16` and `fd00::/16`, so a unique local address such as `fd12:3456::1` passed as public, and only `fe80::/16` of the link-local range. It now covers `fc00::/7`, `fe80::/10`, site-local `fec0::/10`, IPv6 multicast, IPv4 multicast, broadcast and `240.0.0.0/4`, `0.0.0.0/8` and `198.18.0.0/15`, and judges IPv4-mapped (`::ffff:a.b.c.d`), IPv4-translated (SIIT, `::ffff:0:a.b.c.d`), IPv4-compatible (`::a.b.c.d`), NAT64 (`64:ff9b::/96`) and 6to4 (`2002::/16`) addresses by the IPv4 address they carry. **Upgrade note:** some addresses that used to pass now need the host on the private-host allowlist (`CALRS_ALLOW_PRIVATE_HOSTS` or Admin panel, System), notably `64:ff9b:1::/48` (RFC 8215 local-use NAT64) and `198.18.0.0/15`, which is also the default fake-IP range of Clash and sing-box: a host resolving there through such a proxy is refused. Resource feeds re-check their address on every fetch, so an affected feed stops syncing until its host is allowlisted; CalDAV source URLs are checked when they are saved (added or edited), so existing sources keep syncing. Booking webhooks re-check before every delivery.
- **SSO linking no longer takes over an account through a recycled address** - An SSO login with a verified address belonging to a calrs account already linked to another identity (an address the identity provider reassigned to a newcomer) linked the newcomer to that account, handing them the previous holder's calrs account. Linking by address now only applies to an account no identity is linked to yet; otherwise the login is refused and an administrator decides.
- **New users always get a scheduling account of their own** - Under certain conditions, a new user (registration, single sign-on auto-registration or `calrs user create`) could be attached to an existing user's scheduling account, with its event types, bookings and calendars. A new user now always gets a new account. At startup, an account left without a user is only linked to a user with the same address who has no account yet, and gets no new user when its address matches an existing user's except for letter case or spaces; otherwise it stays unlinked and a warning names it in the log for the administrator to review. A single sign-on login that changes a user's address now also updates the copy kept on their account. Registration also stores the email address without surrounding spaces.

### Upgrade notes

**Back up your database before upgrading.** Behaviour changes to know about:

- **Bookings take a lock and fail closed.** Every booking, guest reschedule and approval runs its checks and its write under one process-wide lock, so concurrent requests are checked one after the other. An availability read that fails at booking time now refuses the booking (the "try again" page, a 500 through the API) instead of treating the host as free.
- **Admin-only by default:** booking webhooks (Admin, Email and SMS, "Booking webhooks"), the REST API ("Let all users use the REST API") and the guest email footer on event types ("Let all users set a footer on their own event types"). An admin turns each on for every user. MCP needs no switch.
- **A second "pick a new time" request is refused** while the guest has not answered the first one, on the dashboard and through the API. The first request can be resent, with the same link, at most once an hour.
- **Accounts that exist before the upgrade start unconfirmed for Exchange impersonation** (#138): none gets a managed source until an admin confirms its address, or a verified SSO login vouches for it.
- **Some private IPv6 and IPv4 ranges now need the private-host allowlist** (see Security below).
- **A CalDAV answer that is not a well-formed multistatus now fails the calendar's sync** (#325) where an empty 5xx body or a proxy's error page used to read as a calendar with no events, so owners may get sync failure emails they did not get before.

Migrations, in the order they run:

- `20261107192406_guest_email_footer`: adds the guest email footer to `event_types` and `auth_config`, and `auth_config.guest_footer_allow_all_users` (off).
- `20261107212745_claimant_attendee`: adds `booking_attendees.added_by_claim` and `claimant_user_id`, and marks the attendee rows earlier claims added.
- `20261107214059_user_time_off`: creates `user_time_off`.
- `20261108005717_booking_participants`: creates `booking_participants`, the co-hosts of a dynamic group booking.
- `20261108032313_booking_host_notes`: adds `bookings.host_notes` with its version, time and author columns.
- `20261108033131_event_type_write_targets`: creates `event_type_write_targets` and `booking_write_copies`.
- `20261108033132_write_target_refusals`: adds the refusal columns to `event_type_write_targets`, `bookings.caldav_source_id`, delete retries on `booking_write_copies`, and a trigger that forgets a removed source's write-back location.
- `20261108044050_oauth_server`: creates the OAuth server tables (`oauth_clients`, `oauth_requests`, `oauth_grants`, `oauth_credentials`).
- `20261108044051_oauth_credential_scope`: adds `oauth_credentials.scope`.
- `20261108044300_ews_global_config`: adds the global Exchange settings to `auth_config`.
- `20261108044301_caldav_sources_managed`: adds `caldav_sources.managed` and `impersonate_email`.
- `20261108044302_ews_impersonation_domain`: adds `auth_config.ews_impersonation_domain`.
- `20261108044303_managed_ews_unique`: one managed Exchange source per account (unique index).
- `20261108044304_ews_email_trust`: adds `users.email_trusted` (every existing account starts unconfirmed) and `auth_config.ews_impersonation_from_domain`, and one mailbox per managed source (unique index).
- `20261108044305_ews_idp_verified`: adds `users.email_verified_by_idp`.
- `20261108044306_ews_calendar_misses_takeover`: adds `calendars.ews_missing_count` and the takeover columns of `caldav_sources`.
- `20261108044519_booking_webhooks`: creates `webhooks` and `webhook_deliveries`, and adds `auth_config.webhooks_allow_all_users` (off).
- `20261108065837_google_out_of_office`: adds `events.google_out_of_office`.
- `20261108093146_api_tokens`: creates `api_tokens`, `api_idempotency` and `api_booking_log`, and adds `auth_config.api_tokens_allow_all_users` (off) and `bookings.reschedule_requested_at`.
- `20261108100216_microsoft_oauth`: adds the Microsoft application settings to `auth_config`, `caldav_sources.microsoft_user_id` and the `microsoft_oauth_states` table.
- `20261108100217_calendar_read_only`: adds `calendars.read_only`.
- `20261108100218_orphan_check_inconclusive`: adds `caldav_sources.orphan_check_inconclusive_since`.
- `20261108101918_booking_questions`: creates `event_type_questions` and `booking_answers`, and adds `event_types.notes_mode` (optional, as before).

## [2.0.0-beta.2] - 2026-11-07

Second pre-release of 2.0. Its main change is for contributors: **migrations are now named by UTC timestamp** (#333), so the 2.0 features waiting in pull requests (Microsoft Graph, MCP over HTTP, Google out of office, EWS impersonation) can rebase without fighting over migration numbers, and land in the next betas. For users: **a security fix for Markdown links** on the public pages (#346) and in the dashboard preview, embeds that can fix the time format and the timezone (#347), and `--password-stdin` for scripted CLI setups (#345). No new migration. **Back up your database before upgrading**, as for any pre-release.

Docker: this version is published as `:2.0.0-beta.2` and `:next`. `:latest` stays on 1.23.0 until 2.0 is final.

Thanks to @kpalang for the migration naming idea, @ilia-ae and @optimistic5.

### Added

- **`--password-stdin` for scripted setups** (#345) - `calrs user create`, `user set-password`, `source add` and `source update` read the password from stdin with `--password-stdin`, like `docker login`, so Ansible or a CI job can create the admin and connect a calendar without a terminal. One trailing newline is dropped. The other values must then come from flags, since stdin holds the password. Thanks @ilia-ae.
- **Embeds can fix the time format and the timezone** (#347) - Two options in the embed generator, off by default: `timeFormat` ("24" or "12") hides the 12h/24h switch and forces that format, and `fixedTimezone` shows and books times in the event type's own timezone instead of the visitor's, with a line naming the zone in place of the picker. Meant for local businesses taking in-person appointments. See "Embedding a booking page" in the event types guide. Thanks @optimistic5.

### Changed

- **Migration file names** (#333) - New migrations are named `YYYYMMDDHHMMSS_description.sql` (UTC) instead of the next free number, so two branches no longer claim the same number (idea by @kpalang). `scripts/new-migration.sh` creates one, and `build.rs` embeds every `.sql` file of `migrations/`, so there is nothing to register in `src/db.rs`. A CI check (`scripts/check-migrations.sh`) keeps merge order and timestamp order the same. The existing `001` to `081` keep their names: databases already migrated see no change.
- **CLI exit status** (#345) - `calrs source remove`, `source update` and `source test` with an unknown source, and `calrs user set-password` with an unknown email, now fail (exit status 1) instead of printing an error and exiting 0. A script that removes a source "if present" must check `calrs source list` first.

### Fixed

- **Markdown links are limited to safe destinations** (#346) - In event type descriptions, team descriptions and profile bios, a Markdown link now stays a link only when it points to http, https, mailto or a relative path. Any other scheme (`javascript:`, `data:`, `vbscript:` and so on, in any letter case or entity-encoded) keeps its text and loses the link, since those would run in the visitor's browser on the public booking pages. Thanks @ilia-ae.
- **IDs are matched safely in the CLI** - `calrs source remove`, `source update`, `source test` and `booking cancel` acted on whichever row matched a short ID prefix first, and the ID was read as a SQL pattern, so `source remove %` removed a source and `booking cancel %` cancelled a booking and emailed its guest. The ID is now a literal prefix (any letter case), and a prefix matching several rows is refused, as it already was for `source calendars`.
- **No more empty CalDAV passwords without a terminal** (#345) - `calrs source add` run without a terminal (from a script, over `ssh host cmd`) stored an empty password without a word, because the failed terminal read was turned into an empty string; with `--no-test` nothing noticed until the first sync. Reading a password from a missing terminal is now an error that points to `--password-stdin`, in `source add`, `source update`, `user create`, `user set-password` and `resource probe` (which also takes `--password-stdin`). `source add` also refuses an empty password, such as an unset variable piped with `--password-stdin`. Thanks @ilia-ae.
- **Dashboard markdown preview** (#353) - The preview in the description, bio and team description editors turned `[text](javascript:...)` into a live link and let a quote break out into an attribute, so previewing text someone else wrote (a team description, for instance) could run their script in your session. It now follows the same link rule as the public pages.
- **Times in 12h format on the booking page** (#347) - A visitor who had chosen the 12h format could see no times at all: the page called the 12h formatter before defining it. Thanks @optimistic5.

### Known limitations

- A guest who booked through an embed with `fixedTimezone` reschedules on the regular reschedule page, which uses their browser's timezone. The booked instant is always right; only the zone shown and stored for the new time can differ.

## [2.0.0-beta.1] - 2026-11-07

First pre-release of 2.0. **The dashboard and the admin panel are redesigned**: a visual week view on the overview, an admin panel that reads as a work dashboard, and a visual identity of its own. Nothing else changes: bookings, sync, emails and the public booking pages behave exactly as in 1.23.0. The 2.0 features (Microsoft Graph, MCP, Google out of office, EWS impersonation, a new XML parser) will land in the next betas. Two migrations (080 and 081). **Back up your database before upgrading**, and keep that backup if you may go back to 1.23.

Docker: this version is published as `:2.0.0-beta.1` and `:next`. `:latest` stays on 1.23.0 until 2.0 is final. Fixes for 1.23 users ship from the `1.23.x` branch.

Please report what looks wrong, reads badly in your language, or is slow on your instance.

### Changed

- **Dashboard redesign** - Every logged-in page follows one identity, "the timetable": ruled sections instead of cards, status shown by its mark (solid confirmed, hatched pending, thin tick cancelled), square chart bars, tabular figures, and the Archivo font, served by calrs itself so no page makes a third-party request. Colors come from the theme accent, so every preset and custom theme follows. A guard test keeps decorative stripes, pills and rounded data marks out.
- **Overview** - Leads with this week as a real week view: the hours you are open for bookings shaded, bookings as blocks (pending ones hatched) linking to the booking, time taken in your synced calendars as anonymous "unavailable" blocks, and a line for now. Hover or focus a block for its time, guest and status. Below it: requests waiting for a decision (soonest deadline first), the next bookings, the last 30 days as four figures against the 30 days before, a 12-week chart and your meeting types. A quiet account only sees what has content, and a new one sees the setup checklist.
- **Admin panel** - A work dashboard: one line with users, bookings and what needs attention, a "needs attention" list (failing calendar sources, write-back failures, missing configuration) only when there is something, key figures and inventory, a weekly bookings chart, service and calendar health, the busiest meeting types and members, and each user's last sign-in in the users list.
- **Sidebar** - Shows live hints: requests waiting for you and failing calendar sources.
- **Small things** - Ctrl+S (Cmd+S) saves the form you are in. Times read as relative ("in 2 hours") with the exact time on hover. Booking links have a copy button. Page titles end in ", calrs", so browser tabs are easy to tell apart.
- **Speed** - Migration 081 adds indexes, and the dashboard queries were rewritten to use them. On a generated instance with 2,000 users and 300,000 bookings, the overview went from 8.6 s to 0.15 s, the bookings page from 1.2 s to 0.03 s, and the admin panel from 0.95 s to 0.21 s. The bookings page gain also applies to instances that were already slow on 1.23. The admin users list on very large instances is tracked in #343.

### Upgrade notes

- Migration 080 adds `users.last_login_at`, filled from the sessions each user still has, then stamped at each completed sign-in (after the MFA code when MFA applies).
- Migration 081 only adds and replaces indexes. On a large database it takes a few seconds at the first start.

## [1.23.4] - 2026-11-13

Timezone data release for the 1.23 line. **Upgrade now** if you, your guests or your calendar events use Alberta, the Northwest Territories, Manitoba, Morocco or Cuba time: the bundled data dated from 2026b, and those zones changed their rules since, most of them already in effect. No migrations, nothing else changes.

### Fixed

- **Timezone data updated to IANA 2026f** (#285, #441) - Four tz releases since 2026b move zones to permanent offsets: Morocco +00 from 2026-09-20, Manitoba (`America/Winnipeg`) -05 from 2026-10-31, Alberta (`America/Edmonton`) and the Northwest Territories -06 from 2026-11-01, and Cuba staying on -04 until 2027-11-07. calrs put every time in those zones an hour off (slots, busy times, emails, invites). Synced calendar events are read correctly again as soon as you upgrade, since they keep their own timezone. Bookings and time off saved while the data was stale keep the instant they were saved with: if hosts or guests in these zones booked since the change, check those bookings' times.

### Internal

- **CI fails when the bundled tz data is stale** (#285) - `scripts/check-tzdata.sh` compares `vendor/chrono-tz/tz` with IANA's latest release on every push and pull request.

## [1.23.3] - 2026-11-09

Security release for the 1.23 line. It backports three fixes from the 2.0 work; please upgrade. No migrations. Read the two upgrade notes below before upgrading.

**Upgrade notes:**

- **`CALRS_TRUSTED_PROXIES`** (new). The rate limits now believe `X-Forwarded-For` only from a trusted proxy. By default calrs trusts loopback, private (RFC 1918), unique local and link-local addresses, so Caddy or Nginx on the same host or Docker network keeps working unchanged. If nothing sits in front of calrs, set `CALRS_TRUSTED_PROXIES=none`, otherwise clients on the LAN are trusted as proxies. Behind a proxy on a public address (load balancer, CDN), list its addresses or ranges, or every client is counted as the proxy. Behind a proxy with users on the LAN, list only the proxy's own address (`CALRS_TRUSTED_PROXIES=127.0.0.1`, or its Docker address). A range trusting everyone (`0.0.0.0/0`, `::/0`) is refused. `calrs serve` logs the list in force when it starts.
- **Calendar sources on a private IP literal need the allowlist.** CalDAV and EWS sources, resource feeds and resource calendars are now checked at every request, not only when saved. This supersedes the 1.23.1 upgrade note, which said CalDAV and EWS sources were only checked when saved and so kept syncing: that is no longer true. One whose URL names a private or reserved IP address (for instance `http://10.0.0.5/` or `http://[fd12::1]/`), or whose host name now resolves to one, stops syncing until it is on the private-host allowlist (`CALRS_ALLOW_PRIVATE_HOSTS` or Admin panel, System settings). List an address as the address itself, without brackets: `CALRS_ALLOW_PRIVATE_HOSTS=fd12::1,10.0.0.5`. Behind an outbound proxy (`HTTPS_PROXY`), make sure the proxy refuses internal destinations, or list internal calendar hosts in `NO_PROXY` so calrs checks them itself. The CLI now reads the allowlist and base URL stored in the database for every command, not only `serve`.

### Security

- **Rate limits trust `X-Forwarded-For` only from trusted proxies** - The per-address limits on sign-in, two-factor codes and bookings took the client's address from `X-Forwarded-For` without checking who sent the header. The address now comes from the connection; the header is read only when the connection comes from a trusted proxy, every line of it in order, right to left past the trusted hops, with ports dropped. A hop that is not an address puts the request in a bucket of its own, never the proxy's. `X-Real-IP` and `Forwarded` are still ignored. IPv6 clients now count by their /64.
- **Outbound calendar requests connect only to addresses they checked** (#363) - The private-address check on CalDAV, EWS and resource feed URLs and the request that followed it could see different addresses. These requests (CalDAV and EWS sources, Autodiscover, resource feeds and resource calendars, `calrs resource probe`) now resolve the host at each connection, refuse it when any address is private or reserved unless the host is on the private-host allowlist, and connect only to the addresses they checked. Hosts a server names on its own, a CalDAV href on another host or a redirect, go through the same check, and private IP literals are checked against the allowlist at every request. A refused request stores a generic error on the sources page and in the owner's alert email and logs the address at warn level; the check when a URL is saved no longer shows the address a host name resolved to either. Allowlist entries that are IP addresses now match any spelling of the address (`fd00:0::1` and `fd00::1`). Calendar requests still honour `HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY` and `NO_PROXY`; a request through a proxy is resolved by the proxy, so filtering private addresses for it is the proxy's job, which calrs logs at startup, and a URL naming the proxy's own host is refused unless allowlisted.
- **The captcha verification and the meeting webhook no longer follow redirects** - so the captcha secret and the signed webhook body only ever go to the configured host. The SMS gateways already followed none.

## [1.23.2] - 2026-11-08

Patch release for the 1.23 line. No migrations, no configuration change.

### Fixed

- **A booking is refused when its availability cannot be read** (#390) - Under heavy load an availability read could fail, and the booking was then accepted as if the host were free. It is now refused with a try-again page and nothing is created. This covers the calendar, existing bookings, working hours, team members, date overrides, the booking window and required resources, for new bookings on every page (personal, team round robin and collective, group links, legacy links), guest reschedules, and approvals from the dashboard or the email link. `calrs booking create` also stops with an error when a required resource cannot be checked. Slot pages keep showing times as before.

## [1.23.1] - 2026-11-08

Security release for the 1.23 line. It fixes three issues found while reviewing the 2.0 work; please upgrade. No migrations, no configuration change, except the note below for instances that reach calendars or resource feeds on private IPv6 or benchmark addresses.

**Upgrade note:** the private-address check now also treats `64:ff9b:1::/48` (local NAT64) and `198.18.0.0/15` as private, along with every IPv6 private and link-local range. Resource feeds are re-checked on every fetch, so a feed on such an address stops until its host is on the private-host allowlist; CalDAV and EWS sources are only checked when saved.

### Security

- **New users always get a scheduling account of their own** (#371) - Under certain conditions, a new user (registration, single sign-on auto-registration or `calrs user create`) could be attached to an existing user's scheduling account, with its event types, bookings and calendars. A new user now always gets a new account. At startup, an account left without a user is only linked to a user with the same address who has no account yet, and gets no new user when its address matches an existing user's except for letter case or spaces; otherwise it stays unlinked and a warning names it in the log for the administrator to review. A single sign-on login that changes a user's address now also updates the copy kept on their account. Registration also stores the email address without surrounding spaces.
- **The private-address check missed most IPv6 private ranges** - It only matched `fc00::/16` and `fd00::/16`, so a unique local address such as `fd12:3456::1` passed as public, and only `fe80::/16` of the link-local range. It now covers `fc00::/7`, `fe80::/10`, site-local `fec0::/10`, IPv6 multicast, IPv4 multicast, broadcast and `240.0.0.0/4`, `0.0.0.0/8` and `198.18.0.0/15`, and judges IPv4-mapped (`::ffff:a.b.c.d`), IPv4-translated (SIIT, `::ffff:0:a.b.c.d`), IPv4-compatible (`::a.b.c.d`), NAT64 (`64:ff9b::/96`) and 6to4 (`2002::/16`) addresses by the IPv4 address they carry. **Upgrade note:** some addresses that used to pass now need the host on the private-host allowlist (`CALRS_ALLOW_PRIVATE_HOSTS` or Admin panel, System settings), notably `64:ff9b:1::/48` (RFC 8215 local-use NAT64) and `198.18.0.0/15`, which is also the default fake-IP range of Clash and sing-box: a host resolving there through such a proxy is refused. Resource feeds re-check their address on every fetch, so an affected feed stops syncing until its host is allowlisted; calendar source URLs are checked when they are saved (added or edited), so existing sources keep syncing.
- **SSO linking no longer takes over an account through a recycled address** - An SSO login with a verified address belonging to a calrs account already linked to another identity (an address the identity provider reassigned to a newcomer) linked the newcomer to that account, handing them the previous holder's calrs account. Linking by address now only applies to an account no identity is linked to yet; otherwise the login is refused and an administrator decides.

## [1.23.0] - 2026-11-07

Minor release. **Colleagues can find each other's meetings** in a booking directory, and star the ones they share often (#337). **Each calendar source can sync only the calendars you pick** (#324), which matters on servers like Kerio Connect that return every subscribed calendar. **The first day of the week is configurable** per site, user and event type (#330). Baikal gets a preset (#329), pages carry a noindex directive (#327), and the test suite passes on builders without network (discussion #274). Three migrations (077 to 079). **Back up your database before upgrading.**

Thanks to @kpalang, @threema-danilo, @optimistic5, @dennisameling and @wallon-ines.

### Added

- **First day of the week** (#330) - Choose any weekday in site settings, user availability settings, or an event type. Event types inherit from their owner, then the site default (Monday). Availability editors, month and week calendars, embeds, team pages, and rescheduling use the same order without changing saved availability rules. Migration 077 adds the preferences. Requested by @kpalang.
- **Booking directory and favorite meetings** - **Shared Links > Booking directory** lists the meetings colleagues can share: enabled public and internal event types that have not expired, personal and team. Search by person, username, team or meeting title; several words narrow the results. Team meetings also match the members who take their bookings ("With Andy"), except members of a private team, whom only fellow members can search by. Public meetings copy their link, internal ones generate a fresh single-use invite valid for 7 days. Star a meeting to keep it on your dashboard, per meeting type and per user, across devices. Favorites follow renames, disappear while a meeting is disabled, expired or private, and come back when it is available again. Public meetings on private teams are left out, since their bare URL needs the team invite. Migration 078 adds the favorites table.
- **Choose which calendars a source syncs** (#324) - A **Calendars** button on each calendar source lists the calendars the server returned, with a checkbox each and "Select all / none". Unchecked calendars are never fetched, their cached events are dropped at once, and they no longer block slots, so subscribing to colleagues' calendars (Kerio Connect returns them all) neither slows the sync nor blocks your availability. Discovery keeps listing them, and newly found calendars are synced until unchecked. A calendar can still receive bookings through write-back without being synced. CLI: `calrs source calendars <source> [--enable <calendar>] [--disable <calendar>]`. Migration 079 adds the setting, synced by default. If none of the conflict calendars an event type picked is synced any more, it falls back to every synced calendar, so turning calendars off never leaves it without busy time. Requested by @threema-danilo.
- **Baikal preset** (#329) - The calendar source form offers Baikal, with the `dav.php` DAV root pre-filled and a help note. Thanks to @optimistic5.

### Changed

- **Quick invite links for internal event types** are refused (404) to colleagues when the meeting is disabled, its date range has ended or its owner is disabled, since the link could not be booked. Whoever manages the event type can still prepare links for it while it is disabled, as for private ones.

### Fixed

- **Search engine indexing** (#327) - All app responses now send `X-Robots-Tag: noindex, nofollow`, and HTML pages include the matching robots meta tag, to keep booking pages and their date variants out of search results. Requested by @dennisameling. Crawling remains allowed so search engines can read the directive and remove previously indexed URLs on recrawl.
- **Centered auth and status pages** (#331) - Login, registration and the other short pages built on `base.html` are now centered vertically. Thanks to @kpalang.
- **Tests pass without network access** (discussion #274) - Two calendar source tests resolved `example.com` in DNS, so they failed on builders with no network such as Fedora COPR. They now use an address that needs no lookup. Reported by @wallon-ines.

## [1.22.0] - 2026-10-31

Minor release. **Local accounts can use two-factor authentication**, and the admin can require it (#214). **Event types can be limited to fixed dates** for a trade fair or a conference (#238). **German can address visitors as "Sie"** (#314, #315). **Event types can be duplicated** (#311), and **email dates are written out in the reader's language** (#318). **Kerio Connect works now**: calendars are discovered (#312), and their events block slots (#322). Four migrations (073 to 076), one optional environment variable (`CALRS_SYNC_MIN_AGE`). **Back up your database before upgrading.**

Thanks to @stephdl, @davidwuest, @jteimann, @jspiro, @Piergeek, @threema-danilo, @bonzani, @tobeana and @Frankkkkk.

### Added

- **Two-factor authentication for local accounts** (#214, #213) - Local users can turn on TOTP in **Profile & Settings > Manage two-factor authentication**. They scan a QR code (generated on the server, nothing sent anywhere), confirm with a code, and get ten single-use recovery codes. In **Admin > Two-factor authentication**, the policy can be set to **Required**: local users without MFA then set it up at their next login, registrations included, and local sessions that have not passed MFA are signed out. SSO accounts keep using their identity provider's MFA.
  - **Lost authenticator.** `calrs user reset-mfa <email>` resets an account's MFA and signs it out everywhere.
  - **Wrong codes.** After ten in a row, each further try waits 15 minutes, doubling up to a day. A correct code starts the count over. Recovery codes are never held back, so someone who knows the password cannot lock the owner out. Every refused code is logged with the account and the client address.
  - **SSO linking.** An account with local MFA is not linked to SSO automatically by email. `calrs user set-password` now also signs out the account's sessions.

  TOTP secrets are encrypted with the instance key, so back up `secret.key` together with the database. Requested by @stephdl.
- **Bookable date range per event type** (#238) - Optional first and last dates, both inclusive, in the event type's timezone, for one-off occasions such as a trade fair. Outside the range there are no slots; inside it, weekly rules, overrides, buffers, notice, the horizon and limits work as before.
  - **On the booking page.** It opens on the month of the first slots, in the guest's own timezone. It shows the range under the event details and keeps the arrows inside it.
  - **Where it is enforced.** At submit and reschedule, in the troubleshoot view, and in `calrs event-type slots` and `calrs booking create`.
  - **When it ends.** Once the end date has passed, the event type leaves the profile and team pages, its link says it is no longer bookable, and the dashboard marks it *expired*. It stays enabled, so moving the end date brings it back.
  - **Existing bookings.** Changing the range never touches them; the form says how many fall outside it. Asking a guest to pick a new time is refused while nothing is bookable.
  - **CLI.** `calrs event-type create --bookable-from/--bookable-until`.

  Thanks @davidwuest.
- **German in the formal register** (#314, #315) - A second German, "Deutsch (Sie)", can be picked in Profile & Settings. It addresses the reader as "Sie" and reads every other string from the existing German. In System settings, the admin can make every page that would pick German from the browser use "Sie", for B2B deployments; saved user languages are never rewritten. Thanks @jteimann.
- **Duplicate an event type** (#311, #235) - A "Duplicate" action on the event types page copies an event type with its availability, overrides, calendars, limits and team settings. The copy gets a free slug and starts disabled, so it can be adjusted before going live. SMS stays off unless the copier is allowed to turn it on. Thanks @jspiro, and @Piergeek for the request.
- **`CALRS_SYNC_MIN_AGE`** (#317, #310) - Sets, in seconds, how long a calendar source must have been left alone before the background loop syncs it again. With an unset or 0 value, nothing changes. Values above a day are capped at 86400, since the same loop runs the daily full resync. On-demand syncs from booking pages and reminders are unaffected. Requested by @tobeana.

### Changed

- **Email dates are written out in the reader's language** (#318) - Subjects and bodies said `2026-10-27`; they now say "Tuesday, October 27, 2026" or "Dienstag, 27. Oktober 2026", like the confirmation page. This covers guest, host and watcher emails, approval and invite deadlines, and Polish months in the genitive ("27 października"). Watcher and claim emails now show times in the recipient's own timezone. Calendar invites, CalDAV and webhooks are unchanged. Thanks @jteimann.

### Fixed

- **Kerio Connect: calendars were not found** (#312) - Kerio adds a namespace declaration to the response tag of every calendar entry, so the discovery parser merged each calendar into the mail folder listed before it and synced the folder instead. Thanks @threema-danilo.
- **Kerio Connect: events never blocked a slot** (#322) - Kerio ends iCalendar lines with a bare CR, so every event read as one line and none of its fields were found. Line endings are now normalized wherever iCal enters calrs: CalDAV responses, shared-resource feeds and `calrs resource probe`. Thanks @bonzani.
- **Team event type slugs are unique per team** (#316, #313) - Two members could create event types with the same slug in one team, making `/team/{team}/{slug}` ambiguous. Saves that failed in the database redirected as if they had worked. An event type form sent back with an error also dropped its team, calendar and watcher settings, so fixing the error and resubmitting changed the event type.
- **The team edit form showed the SMS phone mode as "off"** (#320) - A saved "optional" or "required" mode now shows as saved. Thanks @Frankkkkk.
- **Refused avatar uploads now say why** (#321, #307) - Profile and team avatars redirected back with no message whatever went wrong. A refusal now shows the accepted formats and size, and an avatar just under 2 MB is no longer refused by the request size limit. A failed upload no longer deletes the current avatar.
- **Last bookable day for hosts east of UTC** (#238) - The slot page offered it, and submitting it was refused for part of each day.
- **Tests on macOS** (#319) - Two test helpers raced with background email sends. They failed only on macOS. Reported by @jspiro.

### Upgrade notes

- **Back up the database before upgrading.** Migrations 073 to 076 add columns, tables and an index; an older binary does not know them, so to roll back, restore the pre-upgrade backup along with the old binary.
- **Duplicate team slugs.** Migration 074 renames any slug used more than once within a team before adding the unique index. The oldest event type keeps the URL; the others get the start of their id appended (`intro-3f2a9c1e`).
- **Kerio users.** Events already synced from Kerio stay unreadable until they are fetched again. The daily full resync does that within a day, or run `calrs sync --full`.
- **Back up `secret.key` with the database.** TOTP secrets use the same key as other stored credentials.

## [1.21.0] - 2026-10-25

Every page now renders in the reader's language, and admins can upload their own favicon. No migrations, no configuration change. Behind nginx, see the note under Fixed about `client_max_body_size`.

### Added

- **Custom favicon** (#295) - Admins can upload a favicon in the admin panel (PNG, JPEG, GIF or WebP, up to 512 KB). It is served at `/favicon` and `/favicon.ico` for every page; without one, the calrs crab is shown as before. Thanks @fucx.

### Changed

- **The last English strings now go through Fluent** (#260) - The embed snippet generator, the host reschedule page, the impersonation banner, admin panel notices (shared resources, SMTP and SMS settings, SMS tests, base URL and company link), the Google Calendar connection errors and a few form titles and hints were still English whatever the user's language. 82 keys were added in all nine locales. Thanks @Ivann136, who also reworded the Dutch impersonation strings.

### Fixed

- **Refused logo and favicon uploads now say why** (#304, #306) - The logo help recommended SVG, which calrs refuses on purpose, and a refused upload redirected back with no message. The help now lists the accepted formats, a refused upload shows them under its card, an oversized file is refused in the browser before uploading, and a logo just under the advertised 2 MB is no longer refused by the request size limit. `/logo` is served with its real type, and an SVG logo stored before uploads refused SVG keeps displaying but is sandboxed when opened directly. Reported by @fucx.
- **nginx example** - The deployment docs and README now set `client_max_body_size 3m`. nginx's default of 1 MB answered 413 to any logo or avatar over 1 MB; existing nginx setups need the same line.
- `/favicon.ico` is kept out of the embed mode's routes, like `/favicon` (#303).

## [1.20.7] - 2026-10-25

Bug fix release for booking watchers. No migrations, no configuration change.

### Fixed

- **A claimed booking's copy in the claimant's calendar now follows the booking** (#269, #302) - Claiming a booking put a copy in the claimant's own calendar, and nothing touched it again: a cancellation left it in place and a reschedule left it at the old time. The copy is now moved on every reschedule and approval, and deleted on every cancel, decline or expiry, on a reschedule awaiting approval (even when the host has no write calendar), and when a sync finds the host's event deleted. It is not written when the claimant is a host of the booking, owns its Google Meet event, or would write to a calendar a host already writes to.
- **A claim no longer overwrites the host's calendar location** (#302) - The claimant's push recorded the claimant's calendar as the booking's write-back location, so the host's own deletes afterwards only found their event through the delete-by-UID fallback.
- **Only a confirmed, unclaimed booking can be claimed** (#302) - A claim link used after the booking was cancelled, or racing a cancellation, could still claim it and leave a calendar copy behind. The claim is now a guarded update and shows the "no longer valid" page when it loses.

Known limitation, same as on the host side: if a claimant changes their write calendar after claiming, a copy left in the old calendar stays there.

## [1.20.6] - 2026-10-25

Security patch release: a crafted link to the Google Calendar connection page could run script in the browser of a logged-in user. Upgrading is recommended for every instance. No migrations, no configuration change.

### Security

- **Reflected XSS in the Google Calendar OAuth callback** (#299) - The callback page echoed the provider's `error` parameter into the page without escaping it, and it is read before the OAuth state is checked, so anyone could put markup in a link to `/dashboard/sources/google/callback`. A logged-in user who followed such a link ran the attacker's script with their session, which against an admin could act in the admin panel. The parameter is now escaped, and so are the two other messages that page echoes from Google's responses. Found while reviewing #260.

## [1.20.5] - 2026-10-25

Patch release for iCloud users: every booking written to an iCloud calendar was reported as a failed write-back, rewritten eight times and alerted to the host, although the event was on the calendar from the start. No migrations, no configuration change.

Thanks to @fucx, who found and fixed it on a real iCloud calendar, and for the German wording below.

### Fixed

- **Every write-back to iCloud was reported as failed** (#293) - Since 1.20.0, calrs checks that each event it writes to a calendar is really there. iCloud answers that check (`HEAD`) with `400 Bad Request` even for an event it has just stored, so every booking on an iCloud write calendar was recorded as a failed write-back: calrs wrote it again eight times over about 16 hours and emailed the host after the third attempt. calrs now asks again with `PROPFIND`, as it already did for servers that refuse `HEAD` with 405 or 501. That answer is now read properly too: the server's overall `207` only says it replied, and the event's own status inside it says whether the event is there. This also lets the deleted-event check work on iCloud. Reported and fixed by @fucx.
- **A response written with an unusual XML prefix could read a missing property as a deleted event** (#296) - When reading a server's answer, calrs set aside property-level statuses so they would not be taken for the event's own, but only for the usual `d:`, `D:` or unprefixed forms. With any other prefix, a server that did not return an event's ETag could make the event look deleted: a false write-back failure, or a booking cancelled by the deleted-event check. Found while reviewing #293.

### Changed

- **German: "Powered by" now reads "Läuft mit"** (#294) - The footer of public pages said "Angetrieben von calrs", a word-for-word translation of the engine metaphor. It now reads "Läuft mit calrs", as German sites usually put it. By @fucx.

## [1.20.4] - 2026-10-25

Patch release for Exchange (EWS) users: the sync could cancel confirmed bookings without telling anyone, and a busy Exchange calendar could lose its later events. Also, deleting a past meeting from any calendar no longer emails a cancellation. No migrations, no configuration change.

Thanks to @adeg, who found the two Exchange bugs while working on native Microsoft 365 support (#290).

### Fixed

- **Exchange (EWS) could cancel confirmed bookings without telling anyone** (#291) - When an event vanished from an EWS calendar between two syncs, calrs marked every confirmed booking with that UID as cancelled, straight in the database: no check with Exchange that the event was really gone, no check that the booking belonged to this calendar's host, and no email to the guest or the host, so the guest still expected the meeting. EWS now goes through the same path as CalDAV: the booking must have been written to this source's calendar for this host, Exchange must confirm the event is gone (an inconclusive lookup cancels nothing and is checked again on the next sync), and both sides get the cancellation email. Found by @adeg while working on #290.
- **A busy Exchange calendar could lose its later events** (#291) - The EWS sync fetched two years of events in one request, which Exchange cuts off at 1000 entries without an error. A calendar past that (recurring meetings count once per occurrence) lost its latest events from the cache, so they stopped blocking slots, and any calrs booking among them was cancelled by the bug above. The sync now notices an incomplete answer and fetches the window again in smaller pieces; a window that still cannot be read in full fails the sync for that calendar and leaves its cached events in place. Found by @adeg while working on #290.
- **Deleting a past meeting from a calendar emailed a cancellation** (#291) - When a host cleared a meeting that had already taken place from their calendar, the next sync cancelled the booking and sent the guest and the host a "cancelled" email. A booking whose end has passed is now left as it is (CalDAV and EWS).

## [1.20.3] - 2026-10-24

Patch release. The main fix is for calendars that give an event's length as a `DURATION` instead of an end time, as Fastmail does: those events blocked nothing, so their slots were offered to guests. No migrations, no configuration change.

**After upgrading, run a full sync** (`calrs sync --full`, or wait for the daily full resync) so events already in the cache get their end time.

Thanks to @AudunBeck, @frenchcharly and @chetan for their pull requests, and to @Codrax for spotting the doubled scope.

### Fixed

- **Events with a `DURATION` instead of a `DTEND` blocked nothing** (#282) - Fastmail, among others, writes `DURATION:PT1H` rather than an end time, which RFC 5545 allows. calrs stored an empty end, so the event showed no end in `calrs calendar show` and, worse, the busy-time checks skipped it and its slot stayed bookable. The end is now derived from the start and the duration, in the event's own timezone (days keep the wall time across a clock change, hours count elapsed time), for calendar sources and shared resource feeds alike. An all-day event with neither lasts one day, as RFC 5545 says, and now blocks that day where it used to block nothing. Reported and fixed by @AudunBeck.
- **OIDC token endpoint refusals are now readable in the logs** (#264, #278) - When a provider's token endpoint answers with something other than JSON, the `oidc auth failure: token response did not parse` line now carries the HTTP status and, for a short plain-text refusal, its text. A 200 body is still never echoed.
- **`client_secret_post` providers** (#264, #278) - When the discovery document lists `client_secret_post` but not `client_secret_basic`, calrs now sends the client credentials in the token request body instead of an HTTP Basic header.
- **`openid` was sent twice in the scope** (#264, #278) - Spotted by @Codrax.
- **Calendar sources page on phones** (#281) - Source details and actions now stack on small screens, with larger buttons, a full-width sync error, and long URLs that wrap. By @chetan.
- **French email subjects** (#288) - "Annulée :", "Confirmée :" and "Expirée :" read as agreeing with the event's name, which is usually masculine; they are now "Annulation :", "Confirmation :" and "Expiration :". By @frenchcharly.

### Internal

- Two booking tests booked three days out, which lands on a weekend on Wednesdays and Thursdays; they now book on the next Monday.

## [1.20.2] - 2026-10-24

Patch release. **Upgrade before 2026-11-01** if you or your guests use the British Columbia timezone (`America/Vancouver`): the bundled timezone data dated from 2024, and British Columbia stays on UTC-7 from that night instead of falling back. The rest are fixes to how synced calendar events are placed in time, starting with Outlook and DavMail calendars whose events were shown at the wrong hour. No migrations, no configuration change.

**After upgrading, run a full sync** (`calrs sync --full`, or wait for the daily full resync) so events already in the cache are read again with the fixes below.

Thanks to @jludwig for the report and the first fix.

### Fixed

- **Timezone data updated to IANA 2026b** (#285, #286) - calrs bundled tzdata 2024a, and no `chrono-tz` release carries newer data yet. British Columbia moves to permanent UTC-7 on 2026-11-01, so from that night every Vancouver time (slots, busy times, emails, invites) would have been an hour off. calrs now builds with a vendored `chrono-tz` carrying 2026b, which also brings Paraguay, Chile's Aysén Region and Moldova up to date. Longer-term options are discussed in #285.
- **Events with a quoted timezone landed in the host's timezone** (#279, #280) - Outlook and DavMail write `TZID="America/New_York"` with quotes, which RFC 5545 allows. The quotes were kept, the timezone was not recognised, and the event was read as the host's local time, so it blocked the wrong hours and left its real slot open. Reported and fixed by @jludwig.
- **More timezone forms are recognised** (#283, #284) - Synced events are now placed correctly when their timezone is:
  - written alongside `VALUE=DATE-TIME`, which was mistaken for an all-day event;
  - quoted and containing `:` or `;`, such as `"(UTC-05:00) Eastern Time"`, which cut the line short and could also break the date itself, exception dates and modified occurrences of recurring events;
  - a Windows name such as `Eastern Standard Time` (Outlook, Exchange), mapped through the CLDR table;
  - an IANA name behind a vendor prefix, such as `/mozilla.org/20050126_1/Europe/Paris` (older Thunderbird, Evolution);
  - a Windows display name such as `(UTC+01:00) Amsterdam, Berlin, ...`;
  - a custom name such as `Customized Time Zone`, matched at sync against the event's own `VTIMEZONE`.

  Windows names, vendor prefixes and display names are also recognised on events already synced; the other cases need the full sync above.
- **Cancelled occurrences of recurring events could still block time** (#283, #284) - An exception date or modified occurrence written in UTC or in another timezone than the event (`EXDATE:20260308T233000Z` on a weekly 00:30 Paris meeting) was compared without conversion, so the cancelled occurrence stayed busy. It is now converted to the event's timezone first.

### Internal

- One quote-aware iCal line parser (`parse_content_line`) now backs every property reader, and `src/tzid.rs` owns timezone resolution.
- `vendor/chrono-tz/CALRS.md` lists the changes to the vendored crate and how to refresh its data.

## [1.20.1] - 2026-10-20

Patch release with two fixes reported after 1.20.0. No migrations, no configuration change.

Thanks to @cephbo and @Codrax for the reports.

### Fixed

- **"Back to times" lost the invite on private event types** (#275) - On an internal or private event type opened from an invite link, the booking form's back link dropped the invite token, so going back to the time slots showed a "forbidden" page. The link now keeps it, embedded pages included. Reported by @cephbo.
- **"Reset to my default" kept the event type's timezone** (#265) - The button on the event type form loaded your profile's default hours but left the timezone selector alone, so those hours were read in another timezone. It now selects your profile timezone too. Reported by @Codrax.

## [1.20.0] - 2026-10-17

Minor release. **Every timezone is now offered in every picker**, and slot pages say when the clocks change between today and the day shown, so a guest in Bucharest no longer has to pick a city that merely shares today's offset (#265). **Additional attendees now follow the booking**: their calendar copy moves when a reschedule is confirmed and is removed when the booking ends, and calendar invites carry a `SEQUENCE` so clients apply updates and cancellations in order (#267). The guest's phone and notes now survive every path that rebuilds a booking (#261, #266), and OIDC sign-in failures log why the provider's response did not parse, without logging tokens or personal data (#264). Two migrations (071 and 072), no configuration change. **Back up your database before upgrading.**

Thanks to @Codrax and @Piergeek for the reports.

### Added

- **Every timezone in every picker** (#265) - Profile & Settings, the event type form, the booking page's timezone picker and the reschedule page offered 21 zones, plus the guest's detected one only when it happened to be passed along, so `Europe/Bucharest` appeared on one load and not the next. Every picker now lists the common zones first, then every IANA zone grouped by region, labelled by city ("Bucharest (UTC+3)", "Buenos Aires, Argentina (UTC-3)"). Old alias names (`Europe/Kiev`, `US/Eastern`) are hidden, but a saved or detected value is always offered, so it is never lost. It is still a native dropdown: typing a city name jumps to it. Reported by @Codrax.
- **Clock-change note on slot pages** (#265) - The offset in the timezone label is today's, which looked wrong on dates past a daylight saving change. When the day shown uses a different offset, the slot page now says so, in the page language: "Times on Mon 26 are UTC+2 (clocks change on 25 October)" in the month view, "Clocks change on 25 October: from then on, times are UTC+2" in the week and column views.
- **Additional attendees follow reschedules and cancellations** (#267) - A guest's additional attendees got the invite when the booking was confirmed and nothing after that: a reschedule left their copy at the old time, and a cancellation left it in their calendar for good. They now get an update moving their copy when a reschedule is confirmed (straight away, or when the host approves it), and a cancellation removing it whenever a confirmed booking ends (guest or host cancel, decline, expiry, `calrs booking cancel`, or a sync that finds the host's event deleted). Attendees of a request that was never confirmed hear nothing, as before. Attendee emails never show the guest's phone, resource names or the cancellation reason, and a watcher who claimed the booking reads them in their own language.
- **OIDC token response diagnostics** (#264) - When the provider's token response fails to parse, the error log now says where and why, plus its shape: keys and value types, the ID token's segment count, its header algorithm and key id, and its claim names and types. Values are never logged: quoted values in the parser's message are masked, and the line is capped. Other OIDC failures, discovery included, now log their full cause instead of "Failed to parse server response". Reported by @Codrax.

### Changed

- **Calendar invites carry a `SEQUENCE`** (#267) - calrs never sent one, so calendar clients could not tell an update from an older copy. Every invite now carries the booking's sequence, raised by each guest reschedule and by ending a confirmed booking, so a cancellation always supersedes the copy a client holds.
- **Calendar invites fold long lines** (#267) - Lines longer than 75 octets are folded as RFC 5545 requires, which strict parsers expect now that descriptions carry the guest's phone and notes. Everything calrs reads back unfolds them, including folded lines other servers already sent.
- **Approving a reschedule says so** (#267) - Approving a guest's reschedule of a booking that was already confirmed sends the guest "the new time of your booking is confirmed" with the updated invite, and texts "moved" instead of "confirmed". Watchers are no longer offered the booking for claiming again.
- **A declined or expired reschedule says the original booking is cancelled too** (#267) - The booking really is declined, and the guest's email now says so and removes their old copy from the calendar.

### Upgrade notes

- **Back up the database before upgrading.** Migrations 071 and 072 add columns and triggers; an older binary does not know them, so to roll back restore the pre-upgrade backup along with the old binary.
- Migration 071 records when each booking was first confirmed, so attendees get the "you've been added" email exactly once. Confirmed bookings, and pending ones with a trace of an earlier confirmation (a meeting link, a watcher claim, a write-back record), are backfilled. A booking awaiting approval of a reschedule at upgrade time with none of those traces is treated as a new request: its attendees get the "added" email once more on approval, and the guest is texted "confirmed".
- Migration 072 adds the invite sequence. Existing bookings start at 0, which is what clients assume for the invites they already hold.

### Fixed

- **Guest phone and notes lost after approval** (#261) - The "Booking confirmed" email sent after a host approved a request dropped the guest's phone and notes, which the dashboard and the approval email showed. Approval, reschedule, Google Meet copies and claims now keep them, and additional attendees are kept through approval and reschedule. Reported by @Piergeek.
- **More paths that dropped the phone and notes** (#266) - A calendar write-back that succeeded on retry wrote the event without the guest's phone; a reschedule needing approval sent the host a request with neither phone nor notes, and the guest a pending notice without their notes; and the guest's own reschedule invite dropped the attendee list and notes. All now carry them, through shared helpers instead of hand-written copies that had drifted.
- **Attendees were emailed on every approval** (#266) - Since #261, additional attendees got a fresh "you've been added" email each time a booking was approved, including the approval of a reschedule. They now get it once.
- **Backslashes broke calendar descriptions** (#266) - A backslash in the guest's notes (`C:\new folder`) was not escaped in the invite, so clients read part of it as a line break.
- **Phone label in the wrong language** (#266) - A claimed or collective booking labelled the phone in each calendar copy in one host's language; each copy now uses its owner's.
- **Settings could replace a saved timezone with Pacific/Midway** (#265) - A timezone saved from the dashboard banner but missing from the short list was not preselected in Profile & Settings, so the next save stored the first option. A timezone field you do not touch is now kept as stored, and editing an event type without its own timezone keeps it following your profile instead of pinning it.
- **The host's name was not escaped in the cancellation email** - A host cancelling a booking put their display name into the guest email's HTML unescaped.
- **Concurrent cancellations** - `calrs booking cancel` and the guest cancel link now only cancel a booking still in the state they read, so a cancellation racing another action no longer emails everyone twice.

## [1.19.0] - 2026-10-11

Minor release, mostly about reliability and language. **Pending requests now hold their slot** and can expire, so two guests can no longer request the same time (#234). **Calendar write-back is verified**: an event that never reached the host's calendar is retried, flagged on the dashboard and emailed to the host, and a calendar source that keeps failing alerts its owner (#162). **Every email is written in its reader's language**, and guest emails come from the host's name with a Reply-To to them (#209, #221). Dutch joins as the ninth locale. A red-team pass closed a booking-form bypass (a request sent straight to the booking URL could book a day the host had blocked), the last-admin lockout and missing server-side validation on event types, alongside some twenty other fixes. Six migrations (065 to 070), no required configuration change. **Back up your database before upgrading** and read the upgrade notes: `/u/` pages now follow the visitor's language by default, and log targets are more specific.

Thanks to everyone who reported, tested and contributed to this one: @mdbraber, @Morthor, @Piergeek, @Nosochek, @hugo-fasone, @mkspflug, @joelgombin, @aburg, @gitwittidbit, @kosssi, @Fr0zenSide, @k00b0ld and @jptrmn.

### Added

- **Pending requests hold their slot and expire** (#234) - On event types that require confirmation, a pending request used to leave its time free: a second guest was offered the same slot, filled in the form and was only turned away at submit, and an overlapping slot on another of the host's event types could be requested too. A pending request now blocks its host's (or assigned member's) time across all event types, exactly like a confirmed booking. Requests that wait too long are declined on their own, never accepted: the guest gets an email (and an SMS when the event type collects phones) asking them to pick another time, with a link back to the booking page, and the host gets a short notice. Halfway to the deadline the host gets one reminder with the Approve/Decline buttons. Both settings sit under "Requires confirmation" in the event type form: "Pending requests block the time slot" (on by default) and "Request expiry" (never, 4, 24, 48 or 72 hours, 24 for new event types). The deadline never runs past the last moment another guest could still book the slot (start minus the minimum notice), except for a request made inside that window, which keeps its expiry up to the meeting start instead of lapsing within minutes; a guest reschedule that puts a booking back to pending restarts it. Reported by @Piergeek.
- **Approval re-checks the host's calendar** (#234) - Approving a request, from the dashboard or from the email link, now refuses when the host (or the assigned member, or any member of a collective booking) has since become busy at that time, through a calendar event or another booking, instead of double-booking them.

- **Public booking page language** - A new Profile & Settings choice decides the language of your public pages under `/u/{username}` and on the legacy `/{slug}` routes (profile, slots, booking form) and therefore of the emails and SMS your guests receive: "Each visitor's language" (the default: the visitor's browser language, as on team pages; never a logged-in user's saved preference, so an admin impersonating a user or staff signed in to calrs do not stamp their saved language on a guest's booking) or "Always my language" (the language you picked in the same settings, the behaviour introduced in #76).

- **Self-hosted captcha WASM** (#164) - The captcha card in the admin panel has a new optional "Widget WASM URL". Even with a self-hosted Cap server and widget script, the widget fetched its proof-of-work solver from cdn.jsdelivr.net; pointing this field at the WASM file your Cap server serves keeps booking pages free of third-party requests. The URL's origin is added to the booking form's `connect-src`.

- **Dutch translation** (#224) - calrs now ships in Dutch, the ninth locale. Thanks @mdbraber!
- **Booking form pre-filled for signed-in users** (#226) - When a signed-in user opens a booking form on a `/u/` page, their name and email are filled in. A personalised invite's guest details still take precedence. Thanks @Morthor!

### Changed

- **Every email is now translated** (#209) - Host, team member and watcher emails (new booking, approval request and its reminder with the Approve/Decline buttons, confirmation, reminder, cancellation, reschedule request, expired request, Google Calendar sync failure, claim offer and claim confirmation) were still English. Each is now written in the recipient's saved language from Profile & Settings, English when none is set; a collective booking emails every member in their own. The guest emails that were still English follow the language the guest booked in: the host-initiated "pick a new time" email, the reschedule notification, the copy sent to additional attendees, and the reason given when a host deletes the booking from their calendar. Invite emails follow the inviter's language. The "Sent by calrs" footer is translated everywhere. Host email subjects now separate the event and the guest with a comma instead of a dash, and detail labels carry the same colons as the guest emails. The admin SMTP test email stays English. Thanks to @kosssi for opening #209 and to @Piergeek for the precise report of what was left. Guest emails always use the language the booking form was shown in, so the page, the emails and the SMS agree; a guest cancelling or rescheduling from a browser in another language sees those pages, and gets the emails, in the language they booked in. Error pages from a booking use the booking page's language too. The host's approve and decline pages use the host's saved language, and claim pages the watcher's, like the emails that link to them.
- **Guest emails come from the host** (#221) - Emails sent to guests (confirmation and the copies to additional attendees, pending, reminder, cancellation, decline, expired request, pick a new time, reschedule, invite) now show the host's name as the sender, followed by the configured sender name and joined in the email's language (`Bob Smith via Acme Scheduling`, or just `Bob Smith` when no sender name is set), and carry a `Reply-To` pointing at the host's booking email (the account email for invites, since their recipients are chosen by the sender). The sending address is unchanged, so SPF, DKIM and DMARC keep aligning with the instance domain. Round-robin bookings name the assigned member and collective bookings the whole roster, with replies going to the ICS organizer; this also fixes guest emails that named the event type owner or a single member instead: on round-robin bookings the cancellation a guest triggers and the decline sent from the email link, on collective ones the reminder and the expired-request email. Host-facing emails are unchanged. Thanks to @gitwittidbit for the suggestion.
- **Dutch: "Embed" instead of "Insluiten"** (#227) - The embed button on the event types page keeps the English word, as Dutch web usage does. Thanks @mdbraber!
- **Source split into modules (contributors only)** - `src/web/mod.rs` (39k lines) and `src/email.rs` (8k lines) are now `src/web/` and `src/email/`, one file per feature area, with their tests under `src/web/tests/` and `src/email/tests/`. A pure move: no behaviour change and the same tests. If you have an open pull request touching either file, rebase it; `ARCHITECTURE.md` (new) says which file now owns what.

### Upgrade notes

- **Back up the database before upgrading.** Migrations 065 to 070 add columns and settings; none rewrites existing data, but an older binary does not know them, so to roll back restore the pre-upgrade backup along with the old binary.
- **`/u/{username}` pages now follow the visitor's language by default.** Since #76 they used the host's saved language. Migration 066 starts everyone, existing users included, on the visitor's language; hosts who want the previous behaviour can pick "Always my language" under "Public booking page language" in Profile & Settings.
- Migration 065 adds the new settings. Existing event types get the slot hold on and **no expiry**, so requests that are already waiting are never declined by the upgrade; pick an expiry in the event type form to opt in.
- Migration 067 adds the optional captcha WASM URL. Nothing changes until it is set.
- Migrations 068 and 069 add write-back failure tracking to bookings and sync failure tracking to calendar sources (#162). No configuration change.
- Migration 070 adds the stored organizer to bookings (#161). Only new collective team and dynamic group bookings fill it; existing bookings are not backfilled and keep resolving their organizer from the current roster, as before. No configuration change.
- **Log targets are more specific.** With `src/web/mod.rs` and `src/email.rs` split into modules, log lines now carry the module that wrote them, e.g. `calrs::web::booking`, `calrs::web::booking_actions`, `calrs::web::admin`, `calrs::email::transport` instead of `calrs::web` / `calrs::email`. `RUST_LOG` filters such as `calrs::web=debug` still match (they match by prefix), but tooling that matches the exact target text (a fail2ban filter on `calrs::web: rate limited`, a log alert) needs updating.

### Fixed

- **Collective bookings could change organizer when the team changed** (#161) - A collective team booking has no assigned member, so its calendar organizer (the first eligible member by name) and the name and `Reply-To` on the guest's emails were recomputed from the team's current roster every time. Adding, removing, disabling or renaming a member, or changing a per-event-type weight, could make someone else the organizer of an existing event: the next approval or reschedule then pushed an event with a different `ORGANIZER`, which Google CalDAV refuses with `403 Forbidden`, and the guest's later emails replied to a different person than the confirmation. Collective and dynamic group (`/u/alice+bob/...`) bookings now store the organizer they were created with, and every later push (approval, reschedule, claim, write-back retry, Google Meet) and guest email uses it, even if that member has since left. Dynamic group bookings also keep every host's name in the organizer and on the guest's later emails, which used to drop back to the first host alone. The guest's cancellation, decline and "pick a new time" emails sent when a host acts from the dashboard (or `calrs booking cancel`, or a sync that finds the event deleted) used to name whoever acted, so their cancellation invite carried a different `ORGANIZER` than the original, which calendar clients can ignore, leaving the event in the guest's calendar. They now name the booking's organizer too; the host's own copy is unchanged. Thanks to @hugo-fasone for the report and the analysis.
- **A rejected settings save could still change the username** (#208) - In Profile & Settings, a new username was written before the booking email was checked, so a save refused for a malformed booking email still changed the username (and with it the public `/u/` links). The username is now saved together with every other field, or not at all.
- **EWS cancel and reschedule could leave the event in Exchange** (#179) - Some Exchange versions refuse to search a calendar by `calendar:UID` and answer `ErrorUnsupportedPathForQuery`, so calrs could not find the booking's item to delete it. On that refusal calrs now scans the calendar over a window from 30 days back to 400 days ahead and matches the UID itself. Thanks to @mkspflug for the report and the workaround this builds on.
- **Google Calendar setup named the wrong API** (#194) - The setup guide and the admin panel hint said to enable the "Google Calendar API", but CalDAV access needs Google's separate "CalDAV API". Both now list the two APIs: the CalDAV API for busy times and write-back, the Google Calendar API for Google Meet links.
- **Calendar write-back failures are no longer silent** (#162) - A booking was confirmed to the guest even when the event never reached the host's calendar (a refused PUT, or a server that answered 2xx and kept nothing), and only a log line said so. calrs now reads each written event back by UID and treats a write it cannot read back as failed. The booking stays confirmed (the slot is already blocked by calrs and the guest has the invitation), but the failure is recorded: the bookings dashboard shows a "not in your calendar" badge with the error, the background task retries it with backoff (5 min up to 8 h, seven retries, confirmed future bookings only, never duplicating the event), and after three failed attempts the host gets one email in their language asking them to add the event by hand.
- **Failing calendar sources are no longer silent** (#162) - When a source could not be synced, availability kept being served from the stale cache with no signal, and `calrs sync` printed "Sync complete." after a failure. Slots are still served from the last good sync, but the calendar sources page now shows the error and since when, the owner is emailed once (in their language) when a source has failed at least 3 times over more than an hour, and again only after it recovered and failed again. `calrs sync` lists the failed sources and exits with status 1, a calendar that fails to fetch fails its source's sync instead of being skipped quietly, slot pages retry a failing source at most every five minutes, and one failing source no longer starves the others in the background sync. Thanks to @Nosochek for the report and the detailed analysis, including a working local fix and the Yandex repro.
- **Event-type cards broke when a description contained a link** (#239) - On public profile and team pages, a Markdown link in an event type description nested one link inside another, which browsers split apart, breaking the card. The card and the description link are now separate. Thanks @Fr0zenSide for the report.
- **Not every available day showed on the first slot page load** (#228) - The month view fetched slots for a window that could stop before the end of the visible month, so days near the end stayed empty until the visitor changed month. The week view also skipped or repeated weeks when navigating across a month boundary, and its forward arrow ignored the booking horizon. Thanks @k00b0ld for the report.
- **An unreachable SMTP server could hang a booking** (#236) - Emails were sent inline, so a booking request waited for SMTP and could time out at the proxy (504) while the booking was already stored, and send failures were barely logged. Emails are now sent in the background with connect and send timeouts, drained on shutdown, and every failure is logged once with the recipient and server. Thanks @jptrmn for the report.
- **The guest's note and phone were missing from the dashboard** (#230, #231) - The note was only in the notification email, and the phone was hidden until the booking was confirmed. Both now show on the bookings page and on pending requests. Thanks @Piergeek for both reports.
- **Approving from the dashboard skipped the SMS and watchers** - A booking approved from the dashboard did not text the guest or notify watching teams, unlike the email approval link. Both paths now behave the same.
- **Concurrent approve, decline and cancel actions** - Two people acting on the same booking at once could email the guest twice, or decline a booking that had just been approved. Every status change now only applies to the status it read.
- **The background calendar sync almost never ran** - The 60-second loop skipped its sync step whenever no reminder was due. It now runs every time.
- **Calendar names from Fastmail showed `<![CDATA[...]]>`** (#225) - CalDAV property values are now unwrapped from CDATA and their XML entities decoded, so "Sales &amp; Marketing" reads "Sales & Marketing". Sync tokens containing `&` are escaped again when sent back. Thanks @mdbraber!
- **The EWS UID scan could miss an item on a busy calendar** (#179) - Exchange cuts a CalendarView off at 1000 entries without saying so, so on a calendar that busy the fallback scan could miss the booking's item and report it as gone, leaving a cancelled booking's event in place. A window that comes back at the cap is now split in half and both halves scanned again, down to one day; a one-day window still at the cap is reported as an error instead of "not found".
- **Saving the captcha settings could wipe stored values** - While the captcha was not fully configured (for example before the secret was entered), the admin form showed the instance URL, site key, widget URL and WASM URL empty, so the next save cleared them. The form now shows what is stored, whether or not it adds up to a working configuration. The captcha fields are also labelled for screen readers now.
- **A guest cancelling a round-robin booking notified the wrong host** - The "booking cancelled" notice went to the event type's owner instead of the team member the booking was assigned to, in the owner's language, and the cancel page named the owner as the host. It now goes to the assigned member, in their language, and the page names them. On a collective booking it goes to every member hosting it, each in their own language, as the new-booking notice does. Personal bookings still notify the owner.
- **A booking could be made on a day the host had blocked** - The slot page applied date overrides (a day off, or custom hours for one day), the weekly hours, the slot grid and "first slot only", but the booking form submission only checked busy times, minimum notice and the horizon. A request sent straight to the booking URL could therefore book a blocked day, a time outside a day's custom hours or the weekly hours, or a time off the slot grid, and it was confirmed. Every booking route (`/u/`, legacy `/{slug}`, team round robin and collective, dynamic group links, invite links) and the guest reschedule now recompute the slots the page would show, with the same code, and refuse a time that is not one of them.
- **The only admin could demote or disable themselves** - In the admin panel, the last admin could take away their own admin role, or disable their own account, leaving the instance with no one able to reach the admin panel. Demoting, disabling and deleting now refuse to remove the last enabled admin (a disabled admin does not count, since it cannot sign in), with a message in the admin's language. The check is part of the database update itself, so two admins demoting each other at the same moment cannot both succeed. `calrs user demote` and `calrs user disable` apply the same rule.
- **Event types could be saved with an empty title or a negative duration** - The event type form only checked its fields in the browser, so a request sent directly could create or edit an event type with an empty title, a duration of -5 minutes, or negative buffers, notice or reminder. A negative booking horizon was quietly stored as "no limit", and on edit a slug was saved with whatever characters it was given. Personal and team event types are now checked on the server when created or edited: a title is required (255 characters at most), the duration must be 1 minute to 24 hours, buffers, notice, reminder and additional guests must be 0 or more, and the horizon 0 days or more. The slug is still lowercased with spaces turned into dashes, and derived from the title when left blank, but any other character outside letters, digits and dashes is now refused with a message instead of being silently dropped on create and kept on edit, as for team slugs. The form comes back with the error and what was typed.
- **Some names could not be emailed** - A host or guest whose display name contained `@`, a comma, quotes or angle brackets ("Alice @ Acme", "Dr. A, PhD") got no email at all, because the recipient was built as text and that text did not parse as an address. Names are now passed to the mail library as names, which quotes them as needed.

## [1.18.0] - 2026-09-23

Minor release. The headline is a **timezone fix for bookings**: on a server whose OS timezone differed from the event type's, reminders could arrive at the start time or after the meeting had ended, and cancellation notices showed the wrong time. New bookings are now stored in UTC. It also adds **Google Meet auto-generated links**, contributed by @gsmachado, and fixes three smaller issues on the settings and profile pages. One migration (064), no configuration change. **Back up your database before upgrading**: see the upgrade notes below.

### Added

- **Google Meet auto-generated links** (issue #45 phase 3) - Event types can use location `google_meet`. On confirmation, calrs attaches a Meet conference to the host's Google Calendar event via Calendar API `conferenceData` (same OAuth tokens as Google CalDAV, no extra scope). The Meet URL flows through emails, ICS, and other calendar write-backs. Team event types require every eligible member to have Google Calendar connected with write-back before the location can be saved. Round-robin assigns Meet to `assigned_user_id`; collective uses the same host as ORGANIZER. Contributed by @gsmachado (PR #182).

### Changed

- **No translation platform** (#200, PR #203) - The Hosted Weblate project advertised since 1.8.0 was never approved and its links had been returning 404, including a broken badge at the top of the README's Localization section. calrs no longer references a translation platform: every community translation has always arrived as a pull request against the `i18n` branch, and the README now documents that flow, how to add a locale, and what to double-check when an LLM seeds one. Thanks to @typovrak for reporting it.

### Upgrade notes

- **Back up the database before upgrading.** Migration 064 marks how each booking's time is stored. New bookings are written in UTC; existing rows are left exactly as they were and keep being read the old way, so historical bookings that were already shifted are not repaired. Once this version has created a booking, an older binary misreads it: to roll back, restore the pre-upgrade backup along with the old binary.

### Fixed

- **Booking times drifted with the server timezone** (#212, #215) - Bookings were stored as naive local times and read back under whatever timezone the process happened to run in, so on a host whose OS timezone differed from the event type's, reminders fired at the start time or after the meeting had ended, cancellation notices showed a time two hours off, and the dashboard could disagree with the confirmation. New bookings are now stored in UTC and converted at the edges, including across DST transitions. `TZ=UTC` is no longer needed as a workaround. Field-tested by @tobeana on Europe/Paris event types with a Europe/Berlin host: dashboard, reminder lead time, cancellation and reschedule all correct.
- **Google Meet reschedule left the host on the old time** - The Calendar API time patch is the host's only copy of a Meet booking, and one transient failure used to leave their calendar on the old time with nothing but a log line to say so. It is now retried three times, and if it still fails the host is emailed to move the event by hand.
- **Approval-path meeting host** - Dashboard and email-token approval now pass `COALESCE(assigned_user_id, owner)` into meeting URL generation, so a team admin approving a round-robin booking no longer stamps their own username into a Jitsi room (or owns the Google Meet) instead of the assigned member.
- **Google token refresh could hang a booking** (PR #182) - Confirming a Google Meet booking refreshes the host's access token first, and that request had no timeout, so a stalled Google token endpoint held the guest's booking request open indefinitely. It is now bounded.
- **Personal booking pages 404ed with a trailing slash** (#211, PR #216) - `/u/{username}/` now redirects (308) to `/u/{username}`, keeping the query string, so a link pasted with a trailing slash reaches the profile. Thanks to @k00b0ld for the report.
- **A language change was confirmed in the old language** (#204, PR #205) - Saving a new language on Profile & Settings answered "Settings saved" in the previous one until the next page load. The confirmation now renders in the language just saved. Contributed by @typovrak.
- **A settings validation error discarded the rest of the form** (#206, PR #207) - One rejected field reverted every other edit on Profile & Settings to the stored values, and after a bad booking email the page even showed the old username although the new one had already been saved. Every field now comes back as submitted, and the avatar initials follow the name being shown.

## [1.17.1] - 2026-08-30

Patch release. 1.17.0 said the booking flow's bare error responses were localized. Most were; the page they actually render was not. A guest who mistyped an email address, followed an expired cancellation link, or opened an already-approved booking got English regardless of the language they had been booking in. This finishes that, and fixes five paths that answered with no page at all. No migrations, no configuration change.

### Fixed

- **The booking error page spoke English to every guest** - Two mechanisms fed it: twenty-one call sites passing an English sentence, and eight handlers rendering the template inline with their own hard-coded pair. Both are gone; every one now names a message id resolved against the guest's `Accept-Language`. The same applies to the form validators, which returned a sentence and now return an id. Forty-three keys, translated across all eight locales, which stand at 1043.
- **Five booking paths answered a date too far out with an unstyled fragment** - The date check returned its message as a bare `Html`, so instead of the error page a guest got a wall of unformatted text with no header, no theme and no way back. They render the real page now, in the guest's language.
- **A dynamic-group booking announced a member conflict in English** - `/u/alice+bob/intro` reported "This slot is no longer available (alice has a conflict)" as a raw string. Its own neighbours in the same handler had been translating the equivalent message since 1.17.0; this one had been missed. It also covers the guest-count cap, which now carries a plural selector, so Polish reads correctly at two and at five where a single form cannot.

### Internal

- Three guard tests, each mutation-checked, and two of them only because the check found them broken first. The plural test passed with a locale's selector deliberately flattened, because comparing the two renderings is satisfied by the interpolated numeral alone; normalising the digit away catches it. The key guard could not see ids that reach Fluent through a variable rather than inline, which is exactly the shape this release introduces, so a typo would have rendered the raw id to a guest with nothing failing. The third asserts no call site hands the error page a bare English sentence.
- One definition of how calrs renders an integer. Rust call sites built their own arguments with the library default, which groups thousands; the template path had always switched grouping off. Both go through `i18n::number()` now, on values too small for the difference to have shown.
- An end-to-end test posts a booking with a bad email under `Accept-Language: fr` and asserts the French is on the page, the English is not, and the raw id is not. The static guards cannot see through the three steps between a validator and a rendered page.
- 913 tests, all green.

## [1.17.0] - 2026-08-30

Minor release. The headline is that **calrs speaks your language on both sides of the booking link**: the host-facing interface is localized, and all eight shipped locales are complete rather than partial. No migrations, no configuration change, and no visible difference for English users.

### Added

- **The host-facing interface is localized** (closes #195, PR #196, reported by @typovrak) - The dashboard, settings, every form, the availability troubleshooter, date overrides, invite management, the admin panel and the sign-in and registration pages now render through Fluent. Before this, someone could offer guests a booking page in their own language but had to administer it in English. The language resolves once in the `AuthUser` / `AdminUser` / `OptionalAuthUser` extractors, where the user row and the request headers are both already in hand — saved preference first, then `Accept-Language` — so the language dropdown that shipped in #59 as "foundation for the dashboard translation pass" finally does something. Validation errors and the bare responses the booking flow returns without page chrome are localized too, including the ones the guest side had never covered despite #195 assuming otherwise.
- **All eight locales complete** (PR #197) - German, Spanish, Italian, Polish and Brazilian Portuguese each gained 821 keys, Estonian all 987 from an empty file, and every locale now carries 1003. Each follows the register its earliest translations chose — du, tu, tú, ty, você, sa — rather than a formal one, and matches the English voice on the details that usually drift: the same ellipsis character per string, the same softening on validation errors, and one rendering per English sentence where the same sentence appears under two keys. Polish carries the three plural categories its grammar needs rather than English's two, so "2 członkowie" and "5 członków" are both right. Native review is still welcome on Weblate, Estonian most of all.

### Fixed

- **A host could inject markup into a guest-facing page through their own booking address** - The "booking can no longer be cancelled" page put the host's email into a `mailto:` href and into the link text through a filter that turns off escaping, so an address containing quotes and angle brackets reached the guest's browser as markup. Found by a structural test added while localizing: in any translated sentence that carries markup, every value spliced in must be escaped, and the rule now fails the build rather than relying on review.
- **French phone hint agreed with the wrong gender** - `{ $country } est supposé` cannot agree with an interpolated country name — *la France est supposée*, *le Portugal est supposé*. Rephrased to avoid agreeing with the placeholder, as the other six locales already did.

### Internal

- Six guard tests, each mutation-checked: every `t()` key referenced from a template or from Rust exists in English; every template still loads; every locale covers every English key; plural messages carry the categories their language needs; every host-facing page passes a `lang` into its render context; and no value is spliced into a markup-bearing translation without escaping. The last two exist because both failures shipped inside the branch and neither made anything look broken — a page in the wrong language still renders, and an unescaped value still displays.
- `t()` hands integers to Fluent as numbers rather than strings, so plural selectors select. A stringified `1` never matches the `one` variant and falls through to `other`, which is how "1 members" reaches a page. Grouping is off, so an integer still renders as it always did — 1440, not 1,440.
- A test race is fixed (PR #198). `config_general_set_and_clear` failed intermittently because `caldav`'s allowlist test set `CALRS_ALLOW_PRIVATE_HOSTS` process-wide from a module that `commands::config`'s own lock could not reach. The lock and its restore guard moved to `crate::test_support` so every module shares them; measured at 5 failures in 12 runs before and 0 in 12 after.
- 910 tests, all green.

## [1.16.0] - 2026-08-21

Minor release. The headline is **SMS notifications** — opt-in, off by default twice over, and provider-agnostic — alongside a rolling booking horizon, a Brazilian Portuguese locale, and a batch of field-reported fixes. Two migrations (`062`, `063`), both additive; existing deployments upgrade in place with no configuration change.

### Added

- **SMS notifications** (closes #130, PR #184) - Optional text messages to the guest on four events: confirmed (or approved, for event types that require confirmation), cancelled, rescheduled, and the reminder. `SmsProvider` mirrors the `CalendarProvider` trait, with four adapters shipping — Twilio, GatewayAPI, seven.io, and a generic HMAC-signed webhook so a gateway with no adapter is a small script away. Each adapter parses its own vendor's failures onto a shared error type, because "the credentials are wrong" is an HTTP 401 on Twilio, a 401 with a body code on GatewayAPI, and an HTTP **200** carrying `{"success": "900"}` on seven.io. One admin card drives all of them from a spec registry, and "Test gateway" verifies credentials for free where the vendor has a check endpoint. Bodies are composed from Fluent keys in the booking's own language, with a test asserting every shipped body in every shipped language stays inside two GSM-7 segments. Off by default: with no `sms_config` row and every event type at `sms_phone_mode = off`, nothing in `src/sms/` ever runs. Idea and field testing by @Chr1s16 (#180).
- **Spend controls on SMS** - A public booking form that spends real money on a recipient the guest chooses is the SMS pumping (AIT) attack, so three layers guard it: `sms_allow_all_users` (off by default) keeps enabling SMS an admin decision, `sms_config.daily_cap` stops sending past a segment budget while email carries on regardless, and the admin card warns when SMS is configured and the captcha is not — that combination being the actual open relay. `sms_usage` records segments and cost and deliberately stores no recipient number.
- **Country picker on the guest phone field** (PR #188) - intl-tel-input 25.3.1, vendored and served from `/static/`, so a booking page makes no third-party request; the 265 KB libphonenumber bundle is lazy-loaded rather than linked on every page. The country is **seeded, not guessed**: only an explicit BCP-47 region subtag counts, otherwise the SMS default country code. A bare language tag is ignored on purpose, because a language is not a country — `sv` reads as El Salvador, `pt` would send Brazilian guests to Portugal. With JavaScript off the field still posts and is still normalised server-side.
- **Per-event-type rolling booking horizon** (PR #186, contributed by @iamthew4lrus789) - Cap how many days into the future a guest may book. Empty means unlimited, which is the existing behaviour, so no event type changes on upgrade.
- **Guest "Add to calendar"** - `GET /booking/ics/{cancel_token}` serves the booking as `text/calendar` and the confirmation page links it. The confirmation email already attached one, but the guest is looking at the page at the moment they want to add it — and an instance with no SMTP never sends that email at all.
- **Copy button on event types** (PR #183, contributed by @gsmachado) - One click copies a bookable link from the dashboard listing, with a fallback for browsers without the Clipboard API. Shown only where a public URL actually resolves; a private event type still points at "Send invites".
- **Brazilian Portuguese** (PR #176, contributed by @RafaelGrochoska) - Eighth shipped language, complete.
- **Authentik OIDC setup guide** (PR #145, contributed by @arthur-perrot) - Full walkthrough plus the `email_verified` claim change in Authentik 2025.10 that otherwise blocks every login with a generic failure.

### Fixed

- **SMTP relays that advertise no AUTH** (closes #190, PR #191, reported by @ManUtopiK) - `send_email()` attached credentials unconditionally, so a configured-but-empty username still put lettre into the authenticating path; it gates on presence, not emptiness. A local MTA relaying anonymously from the loopback advertises no mechanism, and every send aborted client-side before the envelope reached the server. Configurable through both the CLI and the admin form, and it simply could never send. Credentials are now attached only when the username is non-empty. Two adjacent gaps closed with it, since neither left a working path for that deployment: the `CALRS_SMTP_*` block no longer requires `USERNAME`/`PASSWORD`, and a new `tls_mode` of `none` reaches a relay with no STARTTLS or a private-CA certificate — calrs validates against the compiled-in Mozilla roots, not the system trust store, so those were unreachable in every prior mode.
- **Guest names with a semicolon no longer break CalDAV write-back** (closes #163, PR #192) - `CN=` carried a value escaped as if it were a TEXT value, so a semicolon came out as `\;`. A parameter takes no backslash escapes (RFC 5545 §3.1), the raw `;` stayed in place, and a strict server — Yandex 360 in the report — answered `400 Bad Request` to the whole VEVENT. Because a failed write-back is only logged, the guest saw "You're booked!" while nothing reached the calendar. Parameters are now quoted, with RFC 6868 caret escapes for what a quoted-string cannot hold. The cancellation ICS had the same bug, so an affected guest could not have been un-booked either.
- **OAuth2 CalDAV sources are editable again** (closes #121, PR #143, contributed by @bboles) - Clicking Edit on a Google source rendered an empty basic-auth form whose submit crashed in `decrypt_password` on the NULL password. OAuth2 sources now show **Reconnect**, which re-runs the consent flow, and both handlers early-return for `auth_type = 'oauth2'` so the crash is unreachable by direct URL too. The PR also fixed an adjacent bug it uncovered: reconnecting an already-linked account refreshes the existing source's tokens instead of creating a duplicate source.
- **OIDC ID tokens with additional audiences** (PR #144, contributed by @flokflok1) - Providers that mint a token whose `aud` carries more than the client ID were rejected at login.
- **Team reschedule availability** (closes #166, PR #167, contributed by @hugo-fasone) - A reschedule checked availability against the event type owner rather than the booking's actual host, so a round-robin booking could be moved to a time the assigned member was not free. Completes the fix started in #160.
- **Real dark palettes for custom themes** (PR #178) - A custom accent colour produced a dark mode derived from the light palette, which came out washed out or illegible depending on the colour.
- **Slot picker edge cases** (PR #187) - The back arrow rendered the month before the first bookable one as the literal string "none", and a negative booking horizon failed open (every slot bookable) instead of closed.
- **Runtime settings the environment is forcing** (closes #142, PR #192) - The admin panel skipped writing an env-forced field; the CLI wrote it anyway and printed a note. Nothing broke at the time, because the env keeps precedence — the footgun is later, when removing the variable silently activates a value stored for another machine. For the private-host allowlist that is a change to the SSRF posture with no action at that moment. The CLI now refuses the write and says so.

### Internal

- CI runs on pull requests targeting the `i18n` branch (PR #189). CLAUDE.md tells contributors to branch off `i18n` for anything touching UI text, which had made those exactly the PRs with no automated checks.
- The `cargo-tarpaulin` guard on the tracing-capture tests is keyed to `cfg!(tarpaulin)` rather than an env var name that moves between releases (closes #110).
- 900 tests, all green.

## [1.15.1] - 2026-08-02

Patch release with three field-reported fixes on top of 1.15.0. No schema changes, no new features, no config changes.

### Fixed

- **Team reschedules reach the calendar again** (closes #159, PR #160, contributed by @hugo-fasone) - Rescheduling a booking on a team event type updated the database but pushed an ICS whose `ORGANIZER` was the event type owner, while the event had been created with the assigned member as organizer. Google CalDAV rejects an organizer change on an existing event with `403 Forbidden`, so the calendar silently kept the old time while guest and host were told the reschedule succeeded. The new `booking_host_identity` helper resolves the organizer from the booking itself (assigned member for round-robin, full roster for collective, owner for personal event types) and is applied to the guest reschedule, token approval, and dashboard approval paths. Follow-up on the availability side tracked in #166.
- **No more black frame around themed embeds** (PR #165, contributed by @pycanis) - An inline embed pinned to `?theme=light` showed its light content inside a black frame for visitors whose OS is in dark mode (and vice versa): the `color-scheme` meta always advertised `light dark`, so the iframe canvas followed the OS instead of the pinned theme. The meta now follows the `?theme=` embed param; auto-themed embeds and regular pages are unchanged.
- **Neutral subjects on guest emails carrying a calendar invite** (closes #157, PR #158) - Exchange iMIP processing titles the guest's calendar appointment after the email Subject rather than the ICS SUMMARY, so prefixes like "Confirmed:" leaked into the event title and bounced back in accept/decline replies. The three guest-facing emails that attach a `METHOD:REQUEST` ICS now use a plain "event, date" subject in all six locales; the confirmed/rescheduled wording stays in the email body.

### Internal

- 797 tests, all green (new regression test covering organizer resolution for assigned, collective, and personal bookings)

## [1.15.0] - 2026-07-25

The shared-resources release: attach instance-level bookable resources (a demo lab, meeting rooms) to your event types. A busy resource blocks the slot, confirmed bookings are reserved in the resource's own CalDAV calendar, and team admins manage attachments through per-resource allowlists. Plus a round of team booking fixes reported from the field.

### Added

- **Shared bookable resources** (#149, #152) - Resources are backed by a read-only ICS publish feed (BlueMind, Nextcloud, any iCalendar URL) and managed from the admin panel: feed validation, "Sync now", "Test write", sync-failure indicator. Two modes per event type: **all** (every resource must be free) and **round-robin** (least-loaded free resource is picked and shown on the booking). Reservation write-back into the resource's CalDAV collection prevents cross-event-type double-booking; reservations are released on cancel and reschedule
- **Per-resource team allowlists** (#153) - Team admins attach allowlisted resources to their own team event types, enforced server-side
- **CLI parity for resources** (#150) - `calrs event-type slots` consults resources, `calrs booking cancel` releases reservations and cleans the host calendar
- New docs page: [Shared Resources](https://olivierlambert.github.io/calrs/docs/resources.html)

### Fixed

- **Write-back targets the right calendar** (#147) - Team bookings land on the assigned member's calendar, not the event type owner's. Collective mode is now fully implemented at booking time: it verifies every member, pushes to every member's calendar, and notifies every member. Reminders and the sync orphan sweep follow the same resolution
- **Per-member slot capacity** (#146) - The double-booking guard is keyed per assigned member, so a round-robin team can take as many parallel bookings per slot as it has free members
- **No more duplicate Fastmail invites** (#141, PR #155) - CalDAV write-back marks attendees `SCHEDULE-AGENT=CLIENT` (RFC 6638), so scheduling-aware servers no longer send their own UTC invitation on top of the calrs email

### Internal

- Migrations 058-061 (`resources`, `resource_sync_error`, `resource_teams`, `booking_unique_per_member`), applied automatically on startup
- Thanks to Michael (3dreams-medienagentur) and Matthijs (@MatthijsZw) for the detailed reports and reproducible setups

## [1.14.0] - 2026-06-22

Configuration that used to require environment variables and a restart moves into the admin UI and the database. Environment variables still take precedence when set, so existing deployments are unaffected.

### Added

- **Editable SMTP config from the admin UI** (#139) - Configure and test your SMTP server from the panel, with explicit env/DB precedence. The password is encrypted at rest (AES-256-GCM) and uses the keep-current pattern on save
- **Configurable base URL and private-host allowlist** (#140) - Set the public base URL and the private-host allowlist at runtime via DB/UI. Env vars still win when present, and the SSRF guard stays on by default (allowlist empty unless explicitly configured by an admin)

### Fixed

- Same-day calendar events are now detected in the busy-time check (#134)
- Radicale calendars advertised with a spaced self-closing tag are now discovered (#135)

### Internal

- Migration 057 (`runtime_settings`), applied automatically on startup
- 766 tests, all green

## [1.13.0] - 2026-06-06

The provider-expansion release: connecting a calendar no longer means CalDAV with basic auth. Microsoft Exchange (EWS) joins as a second backend behind a new provider trait, Google Calendar connects via OAuth2 with encrypted token storage, confirmed bookings can auto-generate video meeting links (Jitsi pattern or bring-your-own webhook), booking pages gain an opt-in self-hosted proof-of-work captcha, and an embed system lets you put your booking page on any website. Two headline features are community contributions.

### Added

- **Microsoft Exchange (EWS) backend** (PR #103) - On-prem Exchange 2013/2016/2019 support via a minimal SOAP client in `src/ews/` (autodiscover, GetFolder/FindItem/CreateItem/DeleteItem, iCal to EWS field mapping). A new provider factory in `src/providers/` abstracts CalDAV vs EWS behind a single `CalendarProvider` trait; the CalDAV path is unchanged. Source-add form gains a Backend dropdown with protocol-filtered presets
- **Google Calendar (OAuth2) sources** (PR #99) - Admin configures the OAuth2 client ID/secret in the admin panel; users connect via "Add Google Calendar" on the sources page or `calrs source add-google`. Access and refresh tokens are stored AES-256-GCM encrypted and refreshed proactively five minutes before expiry
- **Auto-generated video meeting links** (PR #128, phases 1+2 of #45) - New `Jitsi (auto-generated room)` location type: every confirmed booking gets a fresh URL built from pattern tokens (`{username}`, `{event}`, `{date}`, `{random}`; default `{event}-{random}`), configurable org-wide and overridable per event type. Plus a `Webhook (custom provider)` location type for bring-your-own providers: calrs POSTs booking details and uses the returned URL
- **Booking captcha** (PR #122, contributed by @florian-SV) - Opt-in [Cap](https://trycap.dev) integration: self-hosted proof-of-work captcha on booking pages, no third-party tracking. Without configuration the booking flow is byte-for-byte unchanged. The Cap secret is encrypted at rest, and the CSP is rebuilt in memory on every admin save, scoped to booking form pages only
- **Embed code generator** (PR #125) - Cal.com-style embed system: a self-contained `embed.js` exposes `Calrs.inline` (auto-sizing iframe), `Calrs.floatingButton` (corner pill + modal), and `Calrs.elementClick` (data-attribute binding). `?embed=1` strips navigation chrome, autosizes via `calrs:resize` postMessages, accepts layout/theme/brand params, and switches the CSRF cookie to `SameSite=None; Secure` so cross-origin iframes work
- **`calrs config dump`** (PR #112, contributed by @mvalois) - Dumps the full instance configuration as JSON (`--pretty` supported): 18 sections plus a top-level `schema_version`. Secrets and operational sync state are excluded by construction, with tests asserting they never appear
- **`CALRS_ALLOW_PRIVATE_HOSTS`** (PR #124, closes #123) - Opt-in, comma-separated, exact-match allowlist letting specific CalDAV/EWS hosts resolve to private/reserved IPs (docker-compose stacks, self-hosted Exchange behind private addressing). The SSRF guard stays active for every non-listed host. Reported and verified by @aburg

### Fixed

- **Google sync silently truncating the forward window** (PR #99) - An unfiltered `calendar-query` REPORT left future events out of the local cache, making booked days look available. The full-fetch path now sends an RFC 4791 `time-range` filter with a 90-day lookback, falling back to the unfiltered REPORT for servers that reject it; orphan cleanup is scoped to the same window so pre-window history is preserved
- **CalDAV write-back no longer gated on SMTP** (PR #99) - All four guest booking handlers previously wrapped the CalDAV push inside an SMTP-config check, so bookings on instances without SMTP never reached the host's calendar. Confirmed bookings now push unconditionally; only email sends remain gated on SMTP. A dashboard warning surfaces when sources are enabled but none have a write target
- **EWS: timed UTC events, all-day date offset, recurring series** (PR #127) - Follow-up correctness pass on the EWS backend
- **Friendly email validation on booking forms** (PR #129) - Incomplete addresses like `user@domain` (no TLD) pass HTML5 validation but failed server-side with a bare error page; guests now get a proper inline error

### Internal

- Migrations 053-056 (`oauth2_caldav`, `captcha`, `provider_type`, `meeting_links`)
- Translation updates from Weblate (PR #131)
- 758 tests, all green (up from 677 in 1.12.1)

## [1.12.1] - 2026-05-26

Patch release fixing wall-clock display in host-targeted emails. A Paris organizer reading a cancellation email for a Los Angeles guest's 07:00 booking would see "07:00" with no timezone label and naturally read it as Paris time (the correct Paris-local time is 16:00). No schema changes, no behaviour changes outside the email rendering surface.

### Fixed

- **Host emails display the host's wall-clock with a TZ label** (closes #119, PR #120) — `send_host_notification`, `send_host_booking_confirmed`, `send_host_reminder`, `send_host_cancellation`, `send_host_approval_request`, and `send_host_reschedule_request` now convert times into the host timezone (event-type tz via `get_host_tz`, falling back to `users.timezone`) and append a `(TZ)` suffix, e.g. `16:00 – 16:30 (Europe/Paris)`. Guest cancellation and decline emails gained the TZ label they were missing (confirmation and pending notices already had it). New `convert_time_between_tz` helper handles date rollover (e.g. LA 22:00 → Paris 07:00 next day) and DST gaps.
- **Reminder loop and reschedule "Previous" times stopped double-converting** (PR #120) — `run_reminder_loop` and `guest_reschedule_booking`'s `old_*_time` extraction pulled `start_at` raw from the DB (event-type-tz wall-clock since #101) but labeled it with `guest_timezone`. With the new host-tz conversion path, this would have shifted the displayed time twice — a 16:00 Paris booking would render as "01:00 next day" in the host reminder. Both paths now run through `booking_strings_in_guest_tz` first, matching the contract used by the cancel/confirm/decline handlers. As a bonus this also fixes a pre-existing latent bug where the guest reminder was showing host-tz wall-clock under a guest-tz label.
- **`host_reschedule_booking` switched to `get_host_tz`** (PR #120) — was using `user.timezone` directly, inconsistent with the other 15 call sites. SELECT now includes `et.id`; resolved host timezone derives from the event type.

### Internal

- 677 tests total (up from 671 in 1.12.0), all green on pre-commit
- New helpers in `src/email.rs`: `convert_time_between_tz`, `host_time_display` (both unit-tested across DST, date-rollover, invalid-zone, and same-tz cases)
- `BookingDetails`, `CancellationDetails`, `RescheduleDetails` gain a `host_timezone: String` field

## [1.12.0] - 2026-05-24

A modernization pass on operator-facing surfaces: source connection details are now editable instead of delete-and-readd; SMTP gains env-var configuration and proper port-465 support; the From: mailbox stops mangling addresses without display names; and team event-type management permissions are tightened so management routes can't be reached via the read-only availability surface.

### Added

- **Edit CalDAV sources** (closes #72, PR #73) — `GET /dashboard/sources/{id}/edit` (form pre-filled, password field reads "Leave blank to keep existing") and `POST /dashboard/sources/{id}/edit` (apply), both scoped by `user_id`. CLI mirror: `calrs source update <id-prefix> [--name ...] [--url ...] [--username ...] [--password]`. `--password` is a flag that prompts via `rpassword` for scripted rotation. Empty password on either surface preserves the stored encrypted blob untouched. URL changes pass `validate_caldav_url` for SSRF parity between web and CLI
- **SMTP via environment variables with TLS mode support** (PR #56) — `CALRS_SMTP_HOST`, `CALRS_SMTP_USERNAME`, `CALRS_SMTP_PASSWORD`, `CALRS_SMTP_FROM_EMAIL` required; `CALRS_SMTP_PORT` (default 587), `CALRS_SMTP_TLS_MODE` (`starttls`/`tls`), `CALRS_SMTP_FROM_NAME` optional. Env vars take priority over the DB; partial config errors loudly. New `SmtpTlsMode` enum branches `send_email` on `relay()` (implicit TLS) vs `starttls_relay()` to fix the port-465 hang. Applies to DB-configured SMTP too via new `tls_mode` column (migration 052, defaults to `'starttls'`); `calrs config smtp` prompt asks for the mode. Admin panel surfaces env-sourced status. `SmtpConfig`'s `Debug` impl now redacts the password so it can't leak through tracing or test output

### Fixed

- **From: mailbox handles missing display name and special characters** (PR #104) — `calrs config smtp-test` produced `Error: Invalid input` whenever `from_name` was `None`: the old fallback yielded a string like `you@example.com <you@example.com>` whose two `@`'s failed RFC 5322 parsing. All 17 send sites now build From through a new `SmtpConfig::mailbox_from()` helper using `Mailbox::new(Option<String>, Address)`, which also handles display names containing commas and other characters that need quoting. Unit test locks in both the `None` case and the `Some("Name, With Comma")` case
- **Team event type management gated through a single capability check** (PR #55) — personal `/dashboard/event-types/{slug}/*` mutation routes now require `et.team_id IS NULL`; team-event mutation requires team admin; slug-collision resolution made deterministic via subquery + `ORDER BY (team_id IS NULL) DESC`. **Behaviour change worth noting:** `delete_invite` now strictly requires `can_manage_event_type`, so a non-admin team member who created an internal-event invite via the "any authenticated user" path can no longer delete that invite (let it expire or hit max-uses; owners, team admins, and global admins are unaffected). New `OptionalAuthUser` extractor with shared `resolve_session_user` lets public surfaces selectively widen access for logged-in viewers. Team members and global admins can now bypass the team-level invite token on public events of private teams; `team_profile_page` lists private/internal event-type titles + slugs for logged-in team members (booking stays invite-gated). 8 new regression tests cover the full manageability matrix

### Internal

- 671 tests total (up from 650 in 1.11.0), all green on pre-commit
- Migration 052 (`smtp_config.tls_mode`)

## [1.11.0] - 2026-05-22

Two themes: closing the 1.10.2 sync-robustness hotfix loop (the three follow-ups filed against #105 / #106 / #107) and turning the booking-frequency-limits surface from a half-wired feature into a real one — first by hiding capped slots in the picker, then by adding per-team-member caps.

### Added

- **Hide booking slots when a frequency cap is reached** (closes #115, PR #116) — `compute_slots` now runs `apply_frequency_limit_filter` after slot generation: for each configured `(max, period)` it counts existing confirmed+pending bookings per containing host-local period, then drops slots that fall in any capped period. The submit-time check (`would_exceed_frequency_limit`) stays as a race-condition backstop, but the picker no longer shows times the submit-time check would reject. Limit-reached page also got proper styling (template render instead of bare `Html("...")`)
- **Per-member booking frequency limits** (closes #117, PR #118) — new `booking_frequency_limits.per_member` flag (migration 051) so a host can express "1 demo/day per team member" instead of "1 demo/day team-wide". Threaded through three sites: `would_exceed_frequency_limit` takes `Option<&str> assigned_user_id` and scopes the count by assignee; `pick_group_member` excludes candidates already at their per-member cap so the picker doesn't route to a doomed user; `apply_frequency_limit_filter` hides a slot only when every eligible team member is at cap. UI gets a "Per team member" checkbox on each limit row, hidden on personal event types

### Fixed

- **CalDAV resource is HEAD-checked before cancelling a booking** (closes #105, PR #108) — sync-collection's "deleted" entries are now treated as a hint, not a verdict: before cancelling a confirmed booking we HEAD the resource href and only act if the server confirms 404. Two new regression tests (one for the BlueMind phantom-deletion case, one for the legitimate deletion case)
- **`cancel_orphaned_booking` is scoped to its own source/account** (closes #106, PR #111) — previously did a global UID-only lookup against the bookings table, so a sync running on source A could cancel a booking whose CalDAV event lived under source B (different calendar, different account). Now joins through `event_types → accounts → caldav_sources` and only acts on rows whose source matches the one currently syncing
- **Property-level 404s inside `<d:propstat>` are ignored** (closes #107, PR #109) — the sync-collection parser previously treated *any* 404 status code inside a `<d:response>` as a deletion, including the per-property 404 some servers emit when one of the requested DAV properties is absent on an otherwise-live resource. Parser now distinguishes resource-level status from propstat-level status and only routes resource-level 404s into the deletion handler
- **Team event type frequency limits actually persist** (PR #114) — `edit_group_event_type_form` never queried `booking_frequency_limits`, and `create_group_event_type` / `update_group_event_type` never wrote to it. Toggling the cap on a team event type was a silent no-op. Three-way fix mirrors the working personal-event-type flow

### Internal

- 650 tests total (up from 634 in 1.10.2), all green on pre-commit
- Migration 051 (`booking_frequency_limits.per_member`)
- `render_claim_error` renamed to `render_booking_action_error` since the template (`booking_action_error.html`) isn't claim-specific
- Coverage CI: `under_tarpaulin()` now uses `cfg!(tarpaulin)` (the previous `CARGO_TARPAULIN_VERSION` env-var check never fired, so the racy tracing-capture tests were leaking through the supposed-to-skip guard); `Cargo.toml` registers `cfg(tarpaulin)` via the `unexpected_cfgs` lint config

## [1.10.2] - 2026-05-14

Hotfix for a production incident in which CalDAV sync was wrongly cancelling live customer bookings. No schema changes, no behaviour changes outside the orphan-cancellation surface.

### Fixed

- **Stop cancelling bookings on phantom sync-collection "deletions"** — `delete_events_by_href` (src/commands/sync.rs:443) cancelled any booking whose UID matched an href the server reported as deleted, regardless of whether the local `events` table had a matching row. In production, BlueMind's sync-collection emitted a "deleted" entry for an href whose local event lived on a different calendar (the booking's write calendar); `cancel_orphaned_booking`'s global UID-only lookup still found the confirmed booking and cancelled it + emailed host and guest "the event was deleted by the host." The cancellation is now gated on `rows_affected > 0` — if we never had a local event for that calendar/href, that's a server-side false positive and we log a warning instead. Two regression tests added: one captures the exact prod failure mode, the other guards the legitimate deletion case from regressing

### Internal

- 634 tests total (up from 632 in 1.10.1), all green on pre-commit
- Three follow-ups tracked separately for the next release: confirm-before-cancel via HEAD on the resource href (#105), source/account scoping in `cancel_orphaned_booking` (#106), propstat-aware sync-collection XML parser (#107)

## [1.10.1] - 2026-05-12

Patch release fixing booking-time timezone display across the dashboard, the post-booking emails, and the ICS attachments they carry. No schema changes, no behaviour changes outside the timezone-display surface.

### Fixed

- **Dashboard booking times now render in the host's profile timezone** (closes #100) — listings previously used the raw naive datetime stored against the event-type tz plus the server's local clock for the "Today"/"Tomorrow" label, with no tz suffix. With an event type configured in `America/New_York` and a host in `Europe/Paris`, the dashboard showed `10:00` with no qualifier and let the host believe the meeting was at 10:00 Paris time. The dashboard now reads `et.timezone` (with fallback to `users.timezone`) as the stored tz, converts to the host's profile tz, and appends a tz abbreviation. When the guest's selected tz differs, a muted secondary line shows the guest's view too so the host can see both
- **Confirmation, decline, and cancellation emails (and their ICS attachments) now use the guest's timezone** (closes #101) — five post-booking action handlers (dashboard "Approve", email-link "Approve", dashboard "Cancel"/"Decline", email-link "Decline", guest self-cancel link) fed the event-type-local stored datetime straight into `BookingDetails`/`CancellationDetails`. Because `email::generate_ics`/`generate_cancel_ics` both call `convert_to_utc(date, start_time, end_time, guest_timezone)`, the email body, the rendered post-action page, *and* the ICS UTC came out wrong: a booking made at 16:00 Paris on a New York event type arrived in the guest's inbox as 10:00, and the CalDAV write-back landed at a different absolute time than the host saw on the dashboard. New `booking_strings_in_guest_tz()` helper converts stored times through the event-type tz to the guest tz before populating either struct. Regression tests cover both the approve and the cancel surface

### Internal

- 632 tests total (up from 624 in 1.10.0), all green on pre-commit

## [1.10.0] - 2026-05-04

Security audit round 3 (one High, seven Mediums) plus a guest-side cancel/reschedule notice window. Also bundles two months of translation work merged from the long-lived `i18n` branch and a few self-hoster fixes that landed since 1.9.0.

### Security

All eight items below were originally reported by @marcotama in a third-party audit; the High was fixed by the audit author themselves, the seven Mediums were addressed in this release.

- **High — Login timing oracle leaked user existence** (#77, fixed by @marcotama) — `login_handler` short-circuited to "Invalid email or password" before running Argon2 if the email wasn't registered, leaking a ~10ms vs ~microseconds gap that was usable to enumerate registered emails over the network. Fixed by always running Argon2 against a static `DUMMY_HASH` (Argon2id with `Argon2::default()` parameters) when the user is missing or has no password set, so all three branches (user found + correct, user found + wrong, user not found) take the same time
- **Medium — OIDC client_secret stored in plaintext** (#94) — CalDAV and SMTP credentials were already AES-256-GCM encrypted, but the OIDC client secret in `auth_config` sat alongside them as plaintext. New `crypto::encrypt_value` / `decrypt_value` API with an `enc:v1:` sentinel prefix unambiguously distinguishes encrypted values from plaintext at migration time (the existing base64 envelope can collide with plaintext OIDC secrets that happen to look like base64). Existing plaintext values are transparently re-encrypted on next startup; the migration is idempotent and uses try-decrypt as a belt-and-suspenders against the prefix-collision edge case
- **Medium — Rate limiter trusted leftmost X-Forwarded-For** (#90) — all six rate-limited handlers extracted the *leftmost* XFF value, which is exactly the attacker-controlled one (each proxy in the chain *appends* to the right). Rotating the header per request bypassed per-IP rate limits entirely. Consolidated the six copy-pasted extractions into `client_ip_for_rate_limit()` and switched to the rightmost value (the trusted proxy's view of its peer). `X-Real-IP` is intentionally not honoured because neither default Caddy nor default Nginx overwrite a client-supplied value, so trusting it would have been a worse footgun
- **Medium — Stored XSS via `company_link` `javascript:` scheme** (#93) — the admin-controlled company link is rendered as a clickable anchor on every public booking page; an admin (or attacker who took over an admin account) could set `javascript:alert(1)` and land arbitrary script on every visitor. New `is_safe_company_link()` allowlists `http(s)://` only and is enforced on both write (admin handler returns the user to `/dashboard/admin?error=...`) and read (silently drops bad values as defense in depth)
- **Medium — Internal errors leaked to clients** (#91) — template render, database, and OIDC errors were `format!`'d straight into HTTP response bodies, leaking template paths, schema hints, IdP URLs, and occasionally token contents. ~144 sites in `src/auth.rs` and `src/web/mod.rs` now route through one of `internal_error_response` / `internal_error_html` / `internal_error_body`, all of which log the underlying detail via `tracing::error!` and return a generic message. OIDC has its own `oidc_error_response` with auth-flow-specific text. Operator-facing CalDAV source-test/sync feedback is intentionally preserved, since the only viewer is the admin debugging their own configuration
- **Medium — TOCTOU race in first-admin role assignment** (#89) — three sites (registration handler, OIDC auto-register, CLI `user create`) computed the first-user-is-admin role with a separate `has_any_users()` SELECT before the INSERT, letting two concurrent registrations both observe an empty users table and both claim admin on a fresh DB. All three sites now compute the role atomically inside the INSERT via `CASE WHEN NOT EXISTS (SELECT 1 FROM users) THEN 'admin' ELSE 'user' END`. Extracted `auth::create_local_user` so the web and CLI paths share one helper and the test exercises the production code path
- **Medium — Session tokens used userspace `thread_rng`** (#86) — `generate_session_token` used `rand::thread_rng()` (a userspace ChaCha12 PRNG) for 30-day session secrets while `crypto.rs` already uses `OsRng` (kernel CSPRNG via `getrandom`) for AES-GCM keys/nonces. Switched to `OsRng.fill_bytes`, matching the existing pattern. Output shape unchanged (32 bytes hex-encoded → 64 chars)
- **Medium — CSRF token comparison was not constant-time** (#87) — `verify_csrf_token` used `String == String`, which short-circuits on the first differing byte. Replaced with `subtle::ConstantTimeEq::ct_eq` on the underlying byte slices. Risk in practice was low (network jitter dwarfs the leaked timing and CSRF tokens are UUID v4) but the fix is one extra direct dependency on a crate that was already transitively pulled in via `argon2`

The remaining Lows and Informationals from the same audit are tracked in issue #85 as a punch list.

### Added

- **Minimum notice for guest cancel and reschedule** (closes #95) — two new optional `event_types` columns (`cancel_notice_min`, `reschedule_notice_min`); `NULL` or `0` keeps the previous behaviour of allowing cancel/reschedule at any time. Within the configured window, the four guest token endpoints (`/booking/cancel/{token}` and `/booking/reschedule/{token}`, GET + POST) render a friendly `booking_action_blocked` page showing the host's contact email instead of mutating booking state. Host- and admin-initiated cancellations from the dashboard are unaffected, since hosts often need to act on real-world emergencies on behalf of a guest. Policy is also surfaced inline on the confirmed page and in the localized confirmation email body so guests aren't surprised at click time. Form fields use a numeric input + minutes/hours/days unit selector
- **Admin user deletion** (#70) — admins can permanently delete users from the admin panel with cascade rules and a confirmation prompt. Self-delete and last-admin delete are blocked; users with future bookings as host are blocked unless they are deleted via the dashboard with explicit acknowledgement
- **Estonian locale (`et`)** — first community-language slot beyond the original four. Stub file is empty (runtime falls back to English on missing keys); new keys are added to `i18n/en/main.ftl` only and Weblate picks them up at the next sync

### Changed

- **Clippy on tests in CI** (#75) — `cargo clippy --all-targets -- -D warnings` now also covers test code, catching a class of regressions the previous `clippy` step missed

### Fixed

- **Event-type availability defaults respect the user's profile** (closes #68, #69) — newly-created event types now seed their availability rules from the creator's per-user default working hours rather than a blanket Mon-Fri 9-17 fallback when the form is submitted without explicit windows
- **CalDAV connection check falls back to PROPFIND when OPTIONS doesn't advertise `calendar-access`** (#71) — some CalDAV servers (notably some SOGo deployments) don't advertise `calendar-access` in the `DAV:` OPTIONS response header even though they support the protocol; calrs now retries with a PROPFIND probe before giving up, fixing connection-test failures for those backends
- Various i18n context-plumbing fixes in `user_profile`, public profile, settings, footer, and booking pages (translations rolled in via the `i18n → main` merge)

### Internal

- 624 tests total (up from 575 in 1.9.0), all green on pre-commit
- `crypto::encrypt_value` / `decrypt_value` introduced for fields where stored values can ambiguously look like plaintext; future credential additions should use these instead of `encrypt_password` directly when migration disambiguation matters
- New `client_ip_for_rate_limit()`, `internal_error_response()` (+ `_html` / `_body`), `oidc_error_response()`, `is_safe_company_link()`, `auth::create_local_user()`, `check_notice_window()` helpers consolidate copy-pasted handler code
- Two months of community translation work merged from the long-lived `i18n` branch (the standard `i18n → main` direction; `main → i18n` remains an explicit anti-pattern)

## [1.9.0] - 2026-04-28

Workflow improvements on the invite page and a self-hoster bug fix that affected anyone running calrs without SMTP configured.

### Added

- **Bulk private invites** (closes #58) — the per-recipient invite form is replaced with a paste textarea (one email per line, capped at 100). Each row becomes its own single-use invite token, with a shared optional message and the existing expires/single-use settings. The result page summarizes counts of sent, invalid, duplicate, and failed rows
- **Copy-link button on each active sent invite** — surfaces the invite URL through the UI so it can be re-shared via Slack, a separate email client, or any out-of-band channel. URL is pre-computed server-side using `CALRS_BASE_URL` and the existing team/user route patterns. Hidden on expired and used invites since the link is no longer actionable

### Fixed

- **Auto-confirm bookings now write back to CalDAV regardless of SMTP availability** (closes #65) — across the four booking-creation handlers (`handle_booking_for_user`, `handle_group_booking`, `handle_dynamic_group_booking`, `handle_booking`), `caldav_push_booking()` was nested inside the `if let Ok(Some(smtp_config)) = ...` block. When SMTP was not configured the entire block was skipped, taking the CalDAV write-back down with it. The host-approval path was already correct, which is why **require-confirmation** bookings showed in CalDAV but **auto-confirm** bookings silently didn't. Affected anyone who deployed calrs and tried it before configuring SMTP, which is most first-time self-hosters. `BookingDetails` construction (and the host-info lookup it depends on) is now hoisted out of the SMTP gate, with `caldav_push_booking` and `notify_watchers` running as siblings of the SMTP block instead of children. `notify_watchers` already self-gated on SMTP for its email part, so its behaviour is unchanged

### Internal

- 575 tests total (up from 569 in 1.8.0), all green on pre-commit

## [1.8.0] - 2026-04-26

Internationalization release: the public booking flow and the highest-volume guest emails (confirmation, reminder, cancellation) are translated. Six locales ship out of the box, with English as the source, French human-translated by maintainers, and Spanish / Polish / German / Italian AI-seeded as starting points for native-speaker refinement on Hosted Weblate.

### Added

- **Six-language UI** — public booking flow (slot picker, booking form, confirmation, cancel/decline/approve/claim/reschedule pages, theme-toggle chrome) renders in English, French, Spanish, Polish, German, or Italian. Translations are stored in [Fluent](https://projectfluent.org/) `.ftl` files under `i18n/{lang}/main.ftl`, embedded into the binary at compile time via `include_str!`. The single-binary deploy story is preserved
- **Automatic language detection** — guests get their browser's `Accept-Language` (RFC 7231 with q-weights honoured); logged-in users can override via a Language dropdown in **Profile & Settings** (migration `047_user_language` adds `users.language TEXT`)
- **Translated guest emails** — confirmation, reminder, and cancellation emails render in the language captured at booking time. Migration `048_booking_language` adds `bookings.language TEXT`, populated from the booking POST handler. Reminder background task pulls the column at send time so reminders fired days later still use the right language
- **Server-side date localization** — `format_month_year` and `format_long_date` helpers render dates using locale-specific patterns: English `Tuesday, March 12, 2026`, French `mardi 12 mars 2026`, Spanish `martes, 12 de marzo de 2026`, German `Montag, 12. März 2026`, Italian `lunedì 12 marzo 2026`. Format pattern itself is a Fluent message, so word order is a translation choice
- **Title-cased month header** — calendar header CSS-capitalizes the first letter (`avril 2026` → `Avril 2026` visually) without touching the underlying lowercase Fluent values that mid-sentence date labels need
- **Hosted Weblate integration** — translators contribute via [hosted.weblate.org/projects/calrs](https://hosted.weblate.org/projects/calrs/) without git or Rust knowledge; commits flow back to the long-lived `i18n` branch automatically via the Weblate GitHub App
- **Translation-quality table in README** — explicitly distinguishes human-translated French from AI-seeded locales and points readers at Weblate as the contribution path

### Fixed

- **Docker image build broken since 1.8.0 i18n scaffolding was introduced** — the multi-stage Dockerfile didn't `COPY i18n/`, so `include_str!` on the embedded `.ftl` files failed at release-image build time even though local `cargo build` worked (it reads source directly). One-line fix added in time for this release

### Internal

- Migrations `047_user_language` and `048_booking_language` (test count assertion bumped to 48)
- New `src/i18n.rs`: concurrent `FluentBundle` per locale in `OnceLock`, `Accept-Language` parser with q-weight sort, minijinja `t(key, **kwargs)` global, `is_supported`/`resolve`/`supported_with_labels` helpers, and the date-formatter pair
- 30 templates and ~25 web handlers wired through, each handler computes `lang` once via `crate::i18n::detect_from_headers` and threads it into render contexts
- `BookingDetails` and `CancellationDetails` gain `guest_language` and `host_language` fields; both derive `Default` so existing call sites use `..Default::default()`. `EmailRow.label` widened from `&'static str` to `String` so labels can be translated
- 569 tests total (up from 545 in 1.7.0), including 11 new unit tests for `Accept-Language` parsing, 6 for date-formatter output across locales, and full-locale-coverage tests for Spanish, Polish, German, Italian
- Long-lived `i18n` branch documented in `CLAUDE.md` as the working branch for translator commits and new translatable-string features. Branch is permanent, never deleted on merge

### Known limitations

- Host-side emails (notification, reminder, cancellation, approval-request, decline) remain English. The infrastructure (`host_language` field, reminder bg task already loading it from `users.language`) is in place; translation pass scheduled for a follow-up
- The pending-notice, decline-notice, and reschedule guest emails are not yet translated. Same pattern, same follow-up
- `decline_booking_by_token` and dashboard-host-cancel paths don't yet load `bookings.language`; guest cancellation emails sent from those paths fall back to English
- Polish month names are nominative, so date contexts read informally (`27 kwiecień 2026` instead of grammatical `27 kwietnia 2026`). Native-speaker refinement on Weblate is welcome; could be addressed via a separate genitive-form key set
- Dashboard, admin panel, and CLI command output remain English

## [1.7.0] - 2026-04-24

Correctness and resilience release: fixes an OOM-triggering infinite loop in slot computation, adds explicit per-event-type timezones, makes team slot grids honour each member's personal working hours, and parallelizes per-member CalDAV syncs with per-source deduplication.

### Added

- **Explicit timezone on event types** (issue #50) — each event type now carries its own IANA `timezone` column; availability rules are interpreted in that timezone rather than silently inheriting the creator's profile timezone. Surfaces a timezone picker inside the Availability section of the event-type form. Migration `046_event_type_timezone` backfills every existing row with the current account owner's timezone, so upgrades preserve behaviour
- **Per-member working hours on team events** — team slot grids now intersect each member's personal `user_availability_rules` (in the member's own timezone) with the event-type's rules. Members without explicit personal hours stay unconstrained (no auto-seeded 9–17 default is planted). Prevents the scenario from issue #50 where a team event in Paris would offer bookings at 09:00 Paris to a US-based member whose real working hours are 09:00 Chicago
- **Member timezone shown on event-type priority list** — the Member Priority / Required Members section now displays each member's timezone under their name, making mis-configured user timezones immediately visible to admins

### Fixed

- **Infinite slot loop → OOM when availability window ends near midnight** — `compute_slots_from_rules` walked its inner cursor as a `NaiveTime`, and `NaiveTime + Duration` wraps at 24h. On a rule ending at 23:00 with a 60-minute slot duration, `cursor + slot_duration` wrapped to 00:00 (still ≤ 23:00 as a time-of-day), producing an infinite loop that allocated SlotTimes until the kernel OOM-killed the process. Production manifested as a ~4-minute CPU spike, ~9 GB RAM growth, ~240 GB of SQLite re-reads under memory pressure, and an OOM kill. Cursor now walks as `NaiveDateTime` so midnight rolls into the next day cleanly. Regression test pins the exact failing config (09:00–23:00, 60-min slot, 60-min interval)
- **Dashboard Decline button no-op on pending bookings** (#51) — `cancel_booking` filtered on `status = 'confirmed'`, so clicking Decline on a pending booking matched zero rows and silently redirected. Broadened to include `pending` and branches on current status: confirmed bookings are cancelled (CalDAV delete + emails), pending bookings are declined (no CalDAV delete, guest decline notice only). Mirrors the email-token decline flow

### Performance

- **Parallel per-member CalDAV sync on team/dynamic-group slot pages** — team slot pages used to sync each member's CalDAV sources sequentially, so latency was Σ(per-member sync) and a single slow server stalled the whole request. Now fans out via `tokio::task::JoinSet`, guarded by a per-source async mutex inside `sync_if_stale`: same-source concurrent calls serialize and the loser skips after re-checking staleness, so at most one CalDAV fetch per source is in flight at any time across the whole process. Memory ceiling stays bounded even under burst traffic

### Internal

- Migration `046_event_type_timezone` with backfill from the account owner's timezone
- New helper `normalize_event_type_tz` validates IANA names submitted via the form with a safe fallback
- Regression tests: `get_host_tz_prefers_explicit_event_type_timezone`, `compute_slots_terminates_with_window_ending_at_23_00`, `chicago_member_is_busy_at_paris_morning`, `member_without_personal_rules_is_unconstrained`, `source_lock_identity`, `sync_if_stale_serializes_on_per_source_lock`
- 545 tests total (up from 537 in 1.6.0), all green on pre-commit
- Verified end-to-end against a copy of a production DB: the previously-OOMing team booking URL now responds in under a second with flat RSS

## [1.6.0] - 2026-04-23

Security audit follow-ups, CalDAV compatibility with non-standard ports, ICS RFC-5545 compliance, and a reschedule-flow correctness fix.

### Security

- **OIDC account takeover via email-based linking** (audit from #43) — `find_or_create_oidc_user` fell through to matching by email without checking the ID token's `email_verified` claim, so any IdP that allows unverified registrations (Keycloak's default) let an attacker attach their `oidc_subject` to any existing local account by registering at the IdP with the target's email. Now gated on `email_verified=true` for both the email-link and auto-register branches; the `oidc_subject` match path (step 1) is unchanged so returning users keep working. Missing claim treated as `false` (conservative default)
- **Stored XSS via backslash injection in inline onclick handlers** (#43) — three dashboard templates (event types, sources, team settings) embedded user-controlled strings inside `onclick="… '\\'{{ var }}\\'…"`. MiniJinja doesn't HTML-escape backslashes, so a crafted payload (e.g. `\\'));alert(1);//`) could break out of the JS string and execute arbitrary script. Severity was HIGH because team event types and team-settings pages are multi-viewer. Fix moves the value into a `data-confirm` attribute read via `this.dataset.confirm`, eliminating the JS parsing context entirely. Thanks @marcotama for the report
- **CSRF cookie missing Secure flag** (audit from #43) — `csrf_cookie_value` lacked `Secure`, so the token would travel over plaintext HTTP on a misconfigured deployment. `HttpOnly` intentionally stays off — the double-submit pattern needs the client JS in `base.html` to read the cookie

### Fixed

- **CalDAV sync fails with non-standard port** (#42) — origin-building stripped the port, so Nextcloud-style relative hrefs like `/remote.php/dav/principals/users/alice/` got resolved against port 443 instead of the configured port (e.g. 8080). Connection-test succeeded because it hits `base_url` directly with the port intact; the sync path only broke at the second PROPFIND. BlueMind users were unaffected because it returns absolute URLs that bypass the origin resolver
- **Missing DTSTAMP in generated ICS** (#49) — required by RFC 5545 §3.6.1 for VEVENT. Strict clients (RustiCal) rejected invites; permissive ones (Gmail, Outlook) silently accepted, which is why this went undetected. Added to both `generate_ics` and `generate_cancel_ics` as the current UTC time in RFC 5545 §3.3.5 form-#2 format. Thanks @Handfish for the report and fix
- **Pending bookings auto-cancelled on reschedule approval** (#44) — sync treated the original booking slot as free after reschedule and cancelled the new booking

### Internal

- Regression tests for: DTSTAMP presence + format, onclick template interpolation across the three previously-vulnerable templates, OIDC `email_verified` gate (6 tests covering attack scenario, legitimate flow, squatting variant, returning-user bypass), lettre CRLF rejection in `Mailbox::from_str` + RFC 2047 encoding of CRLF in `.subject(…)`, CSRF cookie security flags, CalDAV URL resolution with/without port
- Empirically verified that the email-header-injection concern flagged in @marcotama's audit is a false positive — lettre's typed builder rejects or encodes all tested CRLF payloads. Pinned with regression tests rather than adding a redundant sanitizer
- 537 tests total (up from 521 in 1.5.0), all green on pre-commit

## [1.5.0] - 2026-04-22

Configurable slot interval — start-time spacing is now independent from event duration.

### Added

- **Slot interval** (#38) — new optional field on the event type form. By default, slot start times are spaced by duration (existing behaviour). Set explicitly to control the cadence: a 20-minute event with a 30-minute interval produces slots at 9:00, 9:30, 10:00, … Buffers and minimum notice still apply on top. Stored as nullable `slot_interval_min` on `event_types`; NULL inherits duration — fully backward-compatible

### Internal

- Migration `045_slot_interval.sql`
- 6 unit tests covering default, custom, and edge-case intervals (null, zero, interval > duration, buffer overlap)

## [1.4.1] - 2026-04-20

Calendar invite compatibility fixes for Gmail.

### Fixed

- **ICS invite not parsed by Gmail** (#36) — trailing whitespace in the generated `method_line`, attendee lines, and `VALARM` block leaked into the output, so `BEGIN:VEVENT` and other property lines started with spaces. Per RFC 5545 §3.1 a line starting with whitespace is a folded continuation of the previous line, so Gmail saw the whole attachment as one folded `METHOD` line and never detected a VEVENT
- **METHOD:PUBLISH on guest invites** (#36) — confirmation and reschedule emails sent the ICS with `METHOD:PUBLISH`, which clients treat as read-only informational feeds. Gmail and most clients only show the "Add to calendar" / RSVP banner for `METHOD:REQUEST`. The ICS already carried `ORGANIZER` + `ATTENDEE;RSVP=TRUE`, so REQUEST is what the content already expressed. Host notifications (already REQUEST) and cancellations (CANCEL) are unchanged

### Changed

- Guests may now see an RSVP prompt (Accept / Decline / Maybe) on booking confirmation and reschedule emails, where some clients previously showed only an informational entry

### Internal

- Regression test asserting no ICS line starts with whitespace
- Flaky-on-Monday test pattern fixed across 23 booking/slot tests: `next_monday` now starts from tomorrow so it's always strictly in the future

## [1.4.0] - 2026-04-17

Booking watchers, event type form redesign, security hardening, and a critical timezone fix for cross-zone bookings.

### Added

- **Booking watchers** (#31) — designate team members as watchers on team event types. Watchers receive booking notifications and can claim any unclaimed booking via email link, with a dashboard view of claimable bookings. Introduces `event_type_watchers` and `booking_claim_tokens` tables
- **Collective member exclusion** — opt specific members out of collective team event types from the team settings UI, without removing them from the team. Per-event-type `excluded_member_user_ids` stored alongside member weights
- **Event type form — progressive disclosure** — sections collapsed by default (only Basics stays open), with smooth open/close animations and dynamic hint recaps summarising each section's contents
- **Pre-filled availability from user defaults** — new event types start with the user's configured default working hours
- **Invite Links shortcuts** — "+ New internal event" header button and direct link to create internal event types from the Invite Links page
- **CalDAV observability** — tracing for PROPFIND and write-back requests to aid debugging

### Fixed

- **Booking flow timezone mix-up** (#33) — slot pages displayed guest-local times correctly, but the `/book` URL carried the host's local time. The booking form re-rendered that host-local time to the guest, and the ICS generator then re-interpreted it as guest-local before converting to UTC — so the confirmed meeting ended up offset by the guest↔host timezone delta. The URL now carries guest-local date/time end-to-end; the backend converts to host-local for storage and conflict checks via a `guest_to_host_local` helper
- **First-slot-only persistence** — `first_slot_only` was silently dropped on group event type update due to a missing SQL bind
- **Security review findings** — 7 issues identified during security review resolved
- **TRANSP:TRANSPARENT events** no longer consume availability (events marked as free in CalDAV)
- **Timezone picker** — defaults to Midway for unlisted IANA zones instead of crashing; mismatch banner no longer shown for equivalent timezones (e.g. `Europe/Paris` ↔ `CET`)
- **CalDAV write-back and delete** — operate on all configured sources per user, not just the first; ICS omits `METHOD` property so servers don't double-invite
- **Nextcloud CalDAV discovery** — DAV headers recognized on OPTIONS connection test
- **SoGo compatibility** — unprefixed `<calendar>` element in namespace-less CalDAV responses is correctly detected

### Changed

- **Invite Links URL** — `/dashboard/organization` renamed to `/dashboard/invite-links`
- **Event type form layout** — duration moved into the Basics card; "Scheduling" section renamed to "Availability"; location moved into Basics and made required

### Internal

- Docker builds cache Rust dependencies between layers, shaving cold-cache rebuilds
- Regression test for group event type update persistence
- Regression tests for the guest↔host timezone conversion helper

## [1.3.0] - 2026-03-25

Per-user default availability, instant page loads for dynamic group links, and sync reliability improvements.

### Added

- **Per-user default availability** — set your working hours in Profile & Settings. Used by dynamic group links to constrain participants' availability (e.g., no slots outside your 9-17 window). Auto-seeded to Mon-Fri 9:00-17:00 on first use. Timezone-aware: a New York participant's 9-17 correctly maps to 15-23 in Paris
- **Dashboard onboarding banner** — one-time notice about default availability with a direct link to Settings#availability. Dismissable
- **Deferred slot loading** — dynamic group link pages render instantly with a spinner, then fetch availability asynchronously. Prevents 10s+ waits when multiple users' CalDAV calendars need syncing
- **Force full resync button** — "Full resync" on the dashboard sources page clears sync tokens and re-fetches all events from the server, detecting deletions that delta sync missed
- **Automatic full resync every 24h** — the background sync loop forces a full resync per source once per day, catching orphaned events automatically (e.g., events deleted in BlueMind that sync-collection didn't report)

### Fixed

- Dynamic group slot page: avatars stacked vertically above names to prevent layout overflow with many participants
- Dynamic group deferred loading: `clearSlotPanel()` was destroying the slot panel title element, causing `selectDay()` to crash on the deferred callback
- Dynamic group month navigation: prev/next month fetched without `&deferred=1`, returning empty slots instead of computed data
- Deferred slot loading: show "No availability found for all participants" instead of misleading "Click a highlighted date" when no mutual slots exist
- Event type form: empty numeric fields (buffer, duration, etc.) no longer crash with "cannot parse integer from empty string"
- Participant availability timezone conversion: rules are now interpreted in each participant's timezone and converted to the host's timezone for slot computation
- Orphan detection logging: remote vs local event counts per calendar, individual UIDs being removed

## [1.2.0] - 2026-03-25

Ad-hoc collective scheduling and team permission improvements.

### Added

- **Dynamic group links** — combine usernames in a URL (`/u/alice+bob/intro`) to create instant collective meetings. The first user's event type defines settings (duration, buffers, availability rules); all participants' calendars are intersected to show only mutually available slots
  - **Opt-out setting** — users can disable being included in dynamic group links from Profile & Settings (enabled by default)
  - **Stacked avatars** — dynamic group slots page shows overlapping avatar circles for all participants
  - **Autocomplete user picker** — event type edit page has a search-as-you-type dropdown to build dynamic group URLs, filtered to users who opted in
  - **CalDAV write-back with attendees** — confirmed bookings are pushed to the owner's calendar with co-participants as ATTENDEE in the ICS; CalDAV servers propagate the invite
- **OIDC team member role management** — team admins can now set admin/member roles on OIDC group-synced members directly from the team settings UI. Locally-set roles are preserved across OIDC login sync

### Fixed

- Team role dropdown now uses a `<select>` element instead of a toggle button for clearer UX
- CalDAV XML parser handles arbitrary namespace prefixes (e.g. SOGo's non-standard prefixes) instead of requiring specific ones

## [1.1.0] - 2026-03-20

New guest-facing calendar views and host-side booking controls.

### Added

- **Calendar view toggle** — guests can switch between month grid, week columns, and column (list) views on the slot picker. Preference persisted in `localStorage`. SVG toggle icons in the calendar header, Cal.com-inspired layouts
- **Default calendar view** — hosts can set which view guests see first (month/week/column) per event type. Guest's explicit choice still takes priority
- **Booking frequency limits** — cap how many times an event type can be booked per day, week, month, or year. Multiple limits can be combined (e.g., max 2/day AND 8/week). Toggle-based UI with dynamic rows
- **One slot per day** — toggle to show only the earliest available time slot each day. Useful for daily standups or check-ins
- **Event type form reorganized** — the old "Notifications & Access" card split into focused sections:
  - **Booking limits** — one slot per day + frequency limits (toggle switches)
  - **Booking options** — requires confirmation, additional guests, default calendar view
  - **Access** — visibility (public/internal/private)
  - **Notifications** — reminder settings

### Fixed

- Calendar view toggle buttons disappearing when switching views (moved to shared header)
- Today indicator in week view breaking column layout (now uses accent dot instead of circle)
- Week view showing year only instead of month name in header
- Column (list) view prev/next arrows not working after month navigation
- Frequency limit toggle enabled by default on new event types
- Private team avatars returning 404
- Booking invite token rejected on private/internal team events
- `scheduling_mode` not saved when updating event types
- Any team member can now edit/toggle/delete team event types

## [1.0.0] - 2026-03-19

The first stable release. Major UX overhaul and unified teams architecture.

### Breaking changes

- **Unified Teams** — Groups (OIDC scheduling units) and team links (ad-hoc booking links) have been replaced by a single **Teams** concept. Migration 034 automatically converts existing data. **Back up your database before upgrading** — migration 035 drops legacy tables.
- **Personal profile pages** no longer show team event types — they belong on the team profile page (`/team/{slug}`).
- **Sidebar renamed**: "Organization" → "Shared Links", "Internal Bookings" → "Invite Links".

### Added

- **Unified Teams** — create teams from OIDC groups, individual users, or both. Public/private visibility, team avatars, stacked member avatars on booking pages
- **Personal Internal visibility** — "Internal" is no longer restricted to team event types. Any colleague can generate invite links from the Invite Links page
- **Quick link button** on invite management page — one-click link generation + clipboard copy, no email required
- **Onboarding checklist** on dashboard overview (connect calendar → create event type → share link)
- **Dashboard reordered** — pending bookings first (most urgent), stats tiles second, action cards last
- **Unified event types page** — personal and team event types merged into one list with team name badges and slug preview
- **Markdown toolbar** on all description fields (bio, event type, team) with Bold/Italic/Strikethrough/Code/Link + Preview toggle
- **Inline markdown rendering** on all public-facing descriptions
- **Badge system** — `.badge-success/warning/info/muted/error` classes replacing inline styles across all templates
- **AJAX navigation** — troubleshoot page swaps content without reload; slots page rebuilds calendar in place on month change
- **Focus indicators** (`:focus-visible`) for keyboard accessibility on all interactive elements
- **Text contrast** bumped to WCAG AA compliance
- **Mobile calendar** responsive at <400px (compact cells, single-letter day labels)
- **Action dropdown** ("⋯") on event types listing for secondary actions
- **Admin panel** — user actions visible on hover, group members collapse after 5
- **Empty states** with actionable CTAs on all pages
- **Public booking URL** with copy button on Settings page
- **Scheduling mode help text** on event type form
- **Per-event-type member priority** card shown during creation (not just editing)
- **Excluded members** (weight=0) hidden from booking page avatars
- **Global admins** can remove themselves from teams (IT admin use case)
- **Description truncation** (2-line clamp) on profile/team listing pages
- **Theme-aware gradients** — profile/team headers use CSS variables instead of hardcoded colors
- **Source form** preserves user-entered URL on error re-render
- **BlueMind help** — note that username is your email address
- **Confirmation page CTAs** — "Book another time" / "You can close this page"
- **Shared `calrsFormat12h()`** — deduplicated 12h time format across 4 templates

### Fixed

- Saving event type no longer silently converts internal → private
- "View public page" hidden for private event types
- Internal preset from dashboard auto-selects team and shows visibility option
- Troubleshoot AJAX navigation no longer targets wrong form element
- Slots month navigation no longer gets stuck on "Checking availability" loader
- Migration handles slug collisions (team links with duplicate titles)
- Migration handles NULL `created_by_user_id` (deleted creators)
- Member priorities validated against actual team members on creation

## [0.26.1] - 2026-03-18

### Added

- **Company link** — admins can set a company URL in the admin panel (next to logo upload). When set, the company logo on all public booking pages becomes a clickable link opening in a new tab. Cached in memory for zero-query reads. ([#24](https://github.com/olivierlambert/calrs/pull/24))

## [0.26.0] - 2026-03-18

### Added

- **Markdown bio** — user bio on public profile pages now supports Markdown inline elements: `[text](url)` links, **bold**, *italic*, ~~strikethrough~~, and `inline code`. Block elements (headings, images, lists, raw HTML) are stripped for safety. Links open in new tabs. Settings form shows syntax hint. ([#21](https://github.com/olivierlambert/calrs/pull/21))

## [0.25.3] - 2026-03-18

### Added

- **Self-hosted Inter font** — Inter WOFF2 font files are now bundled in the binary and served from `/fonts/`, eliminating all external requests to Google Fonts. Fully self-hosted, no third-party CDN dependencies, GDPR-compliant ([#19](https://github.com/olivierlambert/calrs/issues/19)).

## [0.25.2] - 2026-03-17

### Added

- **Favicon** — crab emoji (🦀) favicon on all pages via inline SVG (#16)

### Fixed

- **Date overrides responsive layout** — header, radio buttons, and override list items now wrap properly on mobile instead of overflowing (#17)

## [0.25.1] - 2026-03-17

### Added

- **Cancellation email on external deletion** — when a CalDAV event is deleted externally (e.g. in BlueMind) and the booking is cancelled, both guest and host now receive a cancellation email with `.ics` CANCEL attachment

### Fixed

- **BlueMind empty sync-collection** — if ctag changed but sync-collection returns an empty delta (BlueMind doesn't report deletions via sync-token), calrs now falls back to full sync to catch the changes
- **Orphaned booking sweep** — after every sync, calrs checks for active bookings whose CalDAV event no longer exists and cancels them. This catches bookings orphaned before the cancellation detection was deployed

## [0.25.0] - 2026-03-17

### Added

- **CalDAV sync-token (RFC 6578)** — efficient delta sync replaces full-fetch. ctag comparison skips unchanged calendars entirely. sync-collection REPORT fetches only additions, modifications, and deletions since the last token. Automatic fallback to full fetch for servers that don't support RFC 6578. Makes sync O(changes) instead of O(total events), critical for scaling to hundreds of users
- **Admin group management** — admins can now create, edit, toggle, and delete event types for any group, even if they are not a member. Lets IT teams configure group meetings on behalf of other teams without joining every group
- **Background calendar sync** — the reminder loop (every 60s) now also syncs the stalest CalDAV source each tick. With ctag + sync-token, this is near-instant for unchanged calendars but catches deletions even when nobody visits the slot page
- **External cancellation detection** — when sync detects a CalDAV event was deleted on the server side (e.g. deleted in BlueMind), the corresponding calrs booking is automatically marked as cancelled
- **`calrs sync --full` flag** — forces a full re-sync by clearing stored sync-tokens and ctags

### Changed

- **Unified web/CLI sync** — the web dashboard sync handler now delegates to the shared `sync_source()` function instead of duplicating ~100 lines of sync logic
- **On-demand sync uses sync-token** — `sync_if_stale()` now uses the same ctag + sync-token path instead of time-range filtering, making it both faster and able to detect deletions

### Database

- Migration 027: `sync_token TEXT` column added to `calendars` table

## [0.24.0] - 2026-03-14

### Added

- **Availability overrides** — block specific dates (day off) or set custom hours per event type from `/dashboard/event-types/{slug}/overrides`. Overrides replace weekly rules for that day. Multiple custom hour windows supported. Visible in troubleshoot view
- **Three-level visibility** — event types can be public (listed on profile), internal (group only — any team member generates invite links), or private (owner sends invite links). Replaces the binary `is_private` flag
- **Organization dashboard** — `/dashboard/organization` lists all internal event types across the org. "Get link" button generates a single-use invite URL (7-day expiry) and copies to clipboard. "Invites" link for full invite management
- **Quick invite link generation** — `POST /dashboard/invites/{id}/quick-link` creates a single-use invite and returns JSON with the URL for clipboard copy
- **Animated theme toggle** — pill-shaped dark/light slider with SVG sun/moon icons, fixed top-right on all public pages
- **Integration test harness** — `setup_test_app()` with in-memory SQLite, session auth, and `tower::ServiceExt::oneshot` for HTTP handler testing

### Fixed

- **Register link** — hidden on login page when registration is disabled
- **Reschedule confirmation** — host-initiated reschedules show "Rescheduled!" instead of misleading pending message
- **Reschedule from pending** — hosts can reschedule bookings before approving them

### Tests

- **247 → 496 tests** covering web handlers (GET + POST), CLI commands, auth lifecycle, email HTML/ICS builders, config commands, booking validation, CSRF, rate limiting, admin actions, token-based approve/decline/cancel, reschedule flow, overrides CRUD, double-booking prevention, and more
- Fixed test DB pool deadlock (`max_connections: 1` → `2`)

### Documentation

- Five distinct meeting types documented with use cases (README + mdBook)
- Multi-timezone group setup guide (wide availability window approach)
- Visibility levels, availability overrides, Organization dashboard

## [0.23.0] - 2026-03-14

### Added

- **Reschedule pending bookings** — hosts can now reschedule a booking that is still pending approval, suggesting a different time instead of declining outright

### Fixed

- **Reschedule confirmation page** — host-initiated reschedules now show "Rescheduled!" (confirmed) instead of the misleading "Reschedule requested" (pending) message
- **Reschedule UX** — awaiting reschedule badge, correct approval logic for host vs guest reschedule flows
- **Slot picker layout** — reschedule banner no longer breaks the slot picker
- **Meeting location** — hidden until booking is confirmed
- **Register link** — hidden on login page when registration is disabled

### Added (tests)

- Functional test suite with seeded data
- Template rendering regression tests for slot links

## [0.22.1] - 2026-03-14

### Fixed

- **Slot picker links broken** — clicking a time slot navigated to `/{username}/{` instead of the booking form. Caused by `{{ reschedule_base | default(value='') }}` in the template: minijinja interpreted the `value=''` named argument as creating an object `{"value": ""}` instead of an empty string default. Fixed by using `default('')`.

## [0.22.0] - 2026-03-14

### Added

- **Reschedule flow** — guests and hosts can reschedule bookings without cancelling and rebooking
  - Guest reschedule via tokenized link in confirmation/pending emails — picks a new slot, booking goes to pending for host approval
  - Host reschedule from the dashboard — picks a new slot, booking stays confirmed, no approval needed
  - Slot picker shows an amber banner ("Rescheduling: {title}") with current booking info and the booking's own slot freed for re-selection
  - Reschedule confirmation page with strikethrough old time, green new time, 12h format support
  - All tokens regenerated after each reschedule (reschedule, cancel, confirm) — invalidates old email links
  - CalDAV events updated in place (same UID) for host reschedule; deleted and re-pushed on approval for guest reschedule
  - `reminder_sent_at` cleared so reminders fire for the updated time
  - New email templates: guest reschedule notification (orange accent, updated ICS), host reschedule approval request (approve/decline buttons)
  - Existing confirmation and pending emails now include a "Reschedule" button alongside "Cancel"
  - `fetch_busy_times_for_user_ex()` supports `exclude_booking_id` to prevent self-conflict during reschedule
  - 4 new routes: `GET/POST /booking/reschedule/{token}`, `GET/POST /dashboard/bookings/{id}/reschedule`
  - New template: `booking_reschedule_confirm.html`
  - 18 new tests (225 → 243): token lookup, status filtering, token regeneration, self-conflict exclusion, host stays confirmed, reminder reset

### Improved

- **Dashboard bookings UX** — Reschedule button per booking; both action buttons hide when cancel form expands; cancel confirm button says "Confirm cancel"
- **Reschedule banner dark mode** — amber banner uses theme-aware colors instead of hardcoded light-only
- **Confirmed page** — guest reschedule shows "Reschedule requested" with dedicated icon instead of generic pending message

### Updated

- README: reschedule feature, test count (243+), roadmap checked off, new screenshots
- Documentation: reschedule section in booking-flow.md with guest/host flows, token regeneration, edge cases
- All screenshots refreshed with seeded data

## [0.21.1] - 2026-03-13

### Added

- **Theme engine** — full color theming from the admin dashboard
  - 7 preset themes: Default (blue), Nord (arctic frost), Dracula (dark purple), Gruvbox (retro warm), Solarized (classic), Tokyo Night (neon cityscape), Vates (Rouge & Bleu Spatial from official brand guidelines)
  - Custom theme: pick your own accent, accent hover, background, surface, and text colors via color pickers
  - Themes override all CSS custom properties (background, surface, text, accent, borders, success, error) for both light and dark modes
  - Served via `/accent.css` endpoint with 60s cache, cached in memory with `RwLock`
  - New migration: `theme`, `custom_accent`, `custom_accent_hover`, `custom_bg`, `custom_surface`, `custom_text` columns on `auth_config`
- **Dynamic timezone labels** — timezone picker shows UTC offsets computed at request time (DST-aware), e.g. "Paris, Brussels (UTC+1)"
- **Filled calendar grid** — previous and next month days fill empty calendar cells, clickable to navigate
- **Slot picker sidebar controls** — timezone selector and 12/24h toggle moved to left sidebar with "Your timezone" label
- **Floating theme toggle** — dark/light toggle as a floating button on the booking card

### Changed

- Replaced accent-only color swatches in admin with full theme card picker UI
- Removed redundant green availability dots from calendar days and slot pills

## [0.21.0] - 2026-03-13

### Added

- **Private event types** — mark any event type as "private" to hide it from your public profile and group pages. Private event types are only accessible via invite links.
- **Booking invites** — send personalized invite links for private event types
  - Invite management page at `/dashboard/invites/{event_type_id}` with sent invite list and status badges (active/expired/used)
  - Send invites with guest name, email, optional personal message, expiration (7/14/30 days or never), and single-use or multi-use toggle
  - Invite email sent via SMTP with indigo accent color, event details, and "Choose a time" CTA button
  - Tokenized URLs preserve the invite token through the full booking flow (slot picker → booking form → confirmation)
  - Guest name and email auto-filled from the invite data on the booking form
  - Token validated at every step: expired, used-up, or invalid tokens are rejected with a clear error
  - `used_count` incremented on successful booking
  - Works with both personal and group event types (round-robin assignment preserved)
  - Any user with dashboard access can create invites for private event types they can see (enables sales reps to invite guests to demo team event types)
  - New migration: `is_private` column on `event_types`, `booking_invites` table with token, expiration, usage tracking
- **Cal.com-style slot picker** — redesigned booking page with a 3-panel layout
  - Left sidebar with meeting info (host avatar, name, title, event details, duration, location)
  - Month calendar navigation (replaces week-by-week arrows)
  - Slot pills on the right, compact height for less scrolling
  - Responsive: stacks vertically on mobile
- **Reusable team links** — team links are now reusable by default (can be booked multiple times). Opt-in "one-time use" checkbox auto-deletes the link after a single booking. Existing one-time links are preserved via migration default.
- **Team link editing** — edit existing team links from the dashboard (title, duration, buffers, minimum notice, availability window, team members, one-time use toggle)
- **Dark/light theme toggle** — manual System/Light/Dark theme switcher
  - Public pages: sun/moon toggle in the footer, persisted in `localStorage`
  - Dashboard: appearance picker in Profile & Settings
  - Flash-free: inline `<head>` script applies theme before CSS loads
  - Defaults to system preference (`prefers-color-scheme`)
- **Additional attendees** — guests can invite additional people to bookings
  - Configurable per event type: 0, 1, 3, 5, or 10 max additional guests
  - Dynamic email input rows with add/remove on the booking form
  - Additional attendees stored in `booking_attendees` table
  - ICS calendar invites include ATTENDEE lines for all guests
  - Confirmation emails sent to each additional attendee with ICS attachment
  - Shown on the confirmation page
  - New migration: `max_additional_guests` on event types, `booking_attendees` table

### Fixed

- **Stale cancelled events** — cancelling a booking in calrs now also removes the cached event from the local database, so it no longer blocks availability in troubleshoot or slot computation
- **Stale deleted events on sync** — full sync (`calrs sync --full`) now compares local events against the server and deletes orphans that were removed remotely
- **Hidden meeting details before booking** — video call links and phone numbers are no longer visible on the public slot picker page (only shown after booking)
- **24h time selects** — availability time inputs in event type and team link forms now use 24h select dropdowns instead of free-text input
- **XSS in team link form** — replaced `innerHTML` with DOM methods for user-supplied data in the member search UI

## [0.20.4] - 2026-03-13

### Fixed

- **Shared event visibility** — recurring events synced by multiple users (attendees of the same meeting) were invisible to some users' availability. The unique constraint on events was global instead of per-calendar, causing `ON CONFLICT` upserts to overwrite the `calendar_id` to whichever user synced last. Now each user's calendar gets its own copy of the event.

### Added

- **12/24h time format toggle** — slot pages show a 24h/12h toggle (default: 24h), persisted in `localStorage`. Applies to slot picker, booking form, and confirmation page.
- **Minimum notice unit selector** — event type and team link forms now show a number + unit dropdown (minutes/hours/days) instead of raw minutes. Auto-detects the best unit when editing.
- **Group event type management** — Edit, Disable/Enable, and Delete buttons for group event types ([#11](https://github.com/olivierlambert/calrs/issues/11)).

## [0.20.3] - 2026-03-13

### Added

- **Group event type management** — Edit, Disable/Enable, and Delete buttons for group event types on the dashboard ([#11](https://github.com/olivierlambert/calrs/issues/11)). Previously group event types could only be viewed, not managed after creation.

## [0.20.2] - 2026-03-13

### Fixed

- **Slot ordering** — available time slots are now sorted by time within each day ([#10](https://github.com/olivierlambert/calrs/issues/10)). Previously, slots could appear out of order (e.g. afternoon before morning) when multiple availability windows were defined. Fixed in both web UI and CLI.

## [0.20.1] - 2026-03-13

### Changed

- **Sidebar redesign** — calrs logo + two-tone brand name ("cal" blue, "rs" orange) at top linking to dashboard; user profile moved to bottom in a compact row with inline sign-out icon; clicking name/avatar goes to settings
- **Inter font** — loaded from Google Fonts for consistent typography across platforms
- **Admin pagination** — users and groups lists paginated (5 per page) with prev/next navigation
- **Admin search fields** — pill-shaped rounded inputs with accent focus ring
- **Stat card watermark icons** — faint centered emoji backgrounds (4% opacity) for visual personality
- **Welcome card accent** — 2px blue top border on the dashboard welcome card
- **Button gradient** — primary buttons use a subtle diagonal gradient instead of flat color
- **Pressed states** — buttons scale down (0.97×) on click for tactile feedback
- **Brand logo route** — `/brand-logo` serves the calrs logo (compiled into the binary)

### Fixed

- **Page flash removed** — removed the fade-in animation that caused a white flash on navigation
- **Footer overlap** — "Powered by calrs" no longer renders under the sidebar on dashboard pages; hidden on authenticated pages, shown only on public pages
- **Footer link** — "Powered by calrs" now links to cal.rs website instead of GitHub repo

## [0.20.0] - 2026-03-13

### Added

- **Clickable dashboard cards** — stat tiles (Event Types, Upcoming Bookings, Pending Approval, Calendar Sources) are now links to their respective dashboard pages
- **Public page link opens in new tab** — the `/u/{username}` link on the dashboard overview now opens in a new tab
- **Admin search/filter** — users list has a live filter by name or email; groups list has a live filter by name
- **Status badges** — "disabled" and "requires confirmation" on event types are now colored pill badges (red/amber) instead of plain text; pending bookings show an amber "pending" badge
- **Card hover lift** — interactive cards (stat tiles, profile event types, group event types) lift with a shadow on hover
- **Page fade-in animation** — subtle 0.3s fade-in + slide-up on every page load
- **Slot button hover scale** — time slot buttons scale up slightly (1.03×) on hover for a tactile feel
- **Colored left border** — event type cards on public profile and group pages have a 3px accent-colored left border
- **Profile gradient banner** — public profile page has a blue-to-purple gradient header behind the avatar
- **Animated checkmark** — confirmation page checkmark bounces in with a scale animation
- **Better empty states** — empty listings (bookings, event types, slots) show a larger icon + descriptive text instead of a plain line
- **Rust crab branding** — "Powered by calrs" footer now includes the 🦀 emoji on all pages

## [0.19.1] - 2026-03-13

### Changed

- **Version link in sidebar** — calrs version in the dashboard sidebar now links to the GitHub release page for that version

## [0.19.0] - 2026-03-13

### Added

- **CSRF protection** — double-submit cookie pattern on all 31 POST handlers via middleware
- **Booking rate limiting** — per-IP rate limiting (10 req / 5 min) on all booking endpoints using `X-Forwarded-For`
- **Input validation** — server-side validation on all booking forms (name 1–255, email format, notes max 5000, date max 365 days)
- **Double-booking prevention** — partial unique index on `(event_type_id, start_at)` + `BEGIN IMMEDIATE` transactions
- **Crash-proof handlers** — all `.unwrap()` in web handlers replaced with proper error responses
- **Graceful shutdown** — SIGINT/SIGTERM handling with `with_graceful_shutdown()` to drain in-flight requests
- **Structured logging** — 50 `tracing` log points across auth, bookings, CalDAV, admin, email, DB migrations. Configurable via `RUST_LOG` (default: `calrs=info,tower_http=info`)
- **HTTP request tracing** — `tower-http` TraceLayer logs every request with method, path, status, and latency
- **ICS attendee names** — calendar event SUMMARY now shows "{title} — {guest_first} & {host_first}" (e.g. "30min call — John & Olivier") instead of just the event type title
- **ICS guest notes** — guest notes included as DESCRIPTION field in ICS calendar events
- **Host confirmation email** — host receives a "Booking confirmed" email (without ICS attachment) after approving a pending booking. Previously only the guest was notified.
- **32 new tests** (191 → 223) covering ICS generation, input validation, CSRF functions, time extraction

### Fixed

- **ICS times at midnight on confirm/cancel** — `format_time_from_dt()` returned 12-hour display format ("2:00 PM") but `convert_to_utc()` expected 24-hour "HH:MM", causing all ICS events generated from database bookings (confirm, approve, cancel, decline, reminders) to have midnight times with zero duration. Added `extract_time_24h()` helper.
- **Missing host email on booking approval** — both `confirm_booking` (dashboard) and `approve_booking_by_token` (email link) only sent the guest a confirmation email, never notifying the host.
- **Silent email failures** — `send_host_notification` errors were discarded via `let _ =`. Now logged at error level with the target email address.

## [0.18.2] - 2026-03-12

### Fixed

- **ICS location field corruption** — LOCATION line in `.ics` calendar invites had trailing whitespace after CRLF, causing the ORGANIZER field to be interpreted as a continuation of LOCATION per RFC 5545 line folding rules. BlueMind and other strict CalDAV servers displayed the organizer info inside the location field.
- **ICS floating times** — DTSTART/DTEND in `.ics` invites used floating times (no timezone) instead of UTC. Events appeared at the wrong time for guests in different timezones. Now converts to UTC with `Z` suffix via `convert_to_utc()`.
- **Hardcoded UTC guest timezone** — `confirm_booking` and `approve_booking_by_token` handlers passed `"UTC"` as guest timezone instead of the actual stored timezone, causing ICS times in approval emails to be wrong.
- **Broken "Add source" link on dashboard overview** — pointed to `/dashboard/sources/add` instead of `/dashboard/sources/new`

### Added

- **Version display in sidebar** — calrs version shown at the bottom of the dashboard sidebar

## [0.18.1] - 2026-03-11

### Added

- **Calendar reminders via VALARM** — booking ICS events now include a native calendar reminder (DISPLAY alarm) when the event type has `reminder_minutes` configured. The calendar app shows a popup notification before the meeting, working offline without SMTP. Applies to both email .ics attachments and CalDAV write-back. Closes #4.

## [0.18.0] - 2026-03-11

### Added

- **Multiple availability windows per event type** — define separate time blocks (e.g. 09:00–12:00 + 13:00–17:00) to create lunch breaks or custom schedules. Dynamic "Add time window" UI with add/remove buttons. Backward-compatible with existing single-window event types. Closes #5.

### Fixed

- **Post-action redirects go to correct dashboard page** — creating/deleting team links, event types, bookings, and sources now redirect to their respective page instead of the overview

## [0.17.6] - 2026-03-11

### Fixed

- **Post-action redirects go to correct dashboard page** — creating/deleting team links now redirects to `/dashboard/team-links` instead of the overview; same fix applied to event types (`/dashboard/event-types`), bookings (`/dashboard/bookings`), and sources (`/dashboard/sources`)

## [0.17.5] - 2026-03-11

### Improved

- **Test coverage** — added 35 tests for date formatting helpers, email HTML rendering, ICS generation (including injection prevention), and timezone parsing. Total: 147 → 182 tests.

## [0.17.4] - 2026-03-11

### Fixed

- **Team link creation "duplicate field" error** — switched to `axum_extra::extract::Form` (serde_html_form) for team link handler, since HTML checkboxes with the same name produce repeated keys that `serde_urlencoded` rejects

## [0.17.3] - 2026-03-11

### Fixed

- **Raw dates on token-based booking pages** — approve, decline, cancel confirmation and form pages now show human-friendly dates (e.g. "Saturday, March 15, 2026") instead of raw ISO8601 strings
- **Raw dates in reminder and cancellation emails** — time formatting now correctly parses both `T` and space datetime separators from the database

## [0.17.2] - 2026-03-11

### Fixed

- **Team link creation fails with single day selected** — form deserialization now handles HTML checkboxes sending a single string instead of a sequence when only one checkbox is checked
- **Mobile responsiveness** — booking rows, event type listings, and form grids now stack vertically on small screens; reduced padding on mobile; cancel form input uses responsive width

### Improved

- **Human-friendly booking dates** — dashboard bookings now show "Today at 2:30 PM — 3:00 PM", "Tomorrow at 10:00 AM — 10:30 AM", "Wednesday at 3:00 PM", etc. instead of raw ISO8601 timestamps

## [0.17.1] - 2026-03-11

### Improved

- **Host identity on booking pages** — slots page now shows host avatar, name, and title above the event type card (individual bookings only; group/team links show host name in the meta line)
- **Team link member search** — replaced checkbox list with a search bar + pill selection UX; type to filter users by name or email, click to add as a pill, remove with X; avatars shown in search results
- **Matrix-style initials** — avatar fallback now uses two-letter initials (first letter of first name + first letter of last name, e.g. "OL" for Olivier Lambert) across sidebar, settings, public profile, and booking pages
- **Onboarding hero block** — dashboard overview shows a prominent CTA card when no calendar sources exist, guiding users to add their first source

### Fixed

- Team link form validation errors now re-fetch the user list instead of showing an empty form

## [0.17.0] - 2026-03-11

### Added

- **Sidebar navigation** — persistent left sidebar on all authenticated pages
  - Organized nav sections: Scheduling (Overview, Event Types, Bookings, Team Links), Calendars (Sources), Personal (Profile & Settings, Troubleshoot), Admin (admin-only)
  - Active page highlighting with accent color
  - User avatar (with initials fallback), name, and title in sidebar header
  - Mobile responsive: hamburger menu with overlay at <768px
  - Sign out button at sidebar bottom

- **User profile** — avatar, title, and bio fields
  - Avatar upload (max 2MB, stored in `{data_dir}/avatars/`), served via `/avatar/{user_id}`
  - Title and bio fields on the settings page
  - Avatar, title, and bio displayed on public profile pages (`/u/{username}`)
  - OIDC title sync: `title` JWT claim extracted and synced on SSO login
  - New migration: `title`, `bio`, `avatar_path` columns on `users` table

- **Split dashboard** — monolithic dashboard replaced with focused pages
  - `/dashboard` — Overview with quick stats (event types, upcoming bookings, pending, sources)
  - `/dashboard/event-types` — Personal and group event types with create/edit/toggle/delete
  - `/dashboard/bookings` — Pending approval and upcoming bookings
  - `/dashboard/sources` — Calendar sources with sync/test/remove/write-back
  - `/dashboard/team-links` — Team links with copy link/view/delete
  - All sub-pages (event type form, source form, troubleshoot, admin, etc.) now render with sidebar

- **Ad-hoc team links** — create shareable booking links across hand-picked calrs users, without needing admin-managed groups
  - Pick any combination of calrs users as team members from the dashboard
  - Slot availability requires ALL selected members to be free simultaneously
  - Configurable duration, buffer times, minimum notice, and availability window (days + hours)
  - Public booking URL at `/t/{token}` — no authentication required for guests
  - CalDAV write-back to every member's calendar on booking
  - Email notifications sent to all members and the guest
  - One-time use: link auto-deleted after a successful booking
  - Team links section on the dashboard with copy link, view, and delete actions
  - `BusySource::Team` variant in the availability engine (ALL must be free, vs Group's ANY)
  - `fetch_busy_times_for_user` updated to include team link bookings
  - New migration: `team_links`, `team_link_members`, `team_link_bookings` tables
  - 2 new tests for Team intersection semantics

## [0.13.0] - 2026-03-11

### Added

- **Booking reminders** — automated email reminders sent to both guest and host before upcoming meetings
  - Configurable per event type: no reminder, 1 hour, 4 hours, 1 day, or 2 days before
  - Default for new event types: 1 day before
  - Background task runs every 60 seconds inside `calrs serve`, no external cron needed
  - Guest reminder includes a "Cancel booking" button (if `CALRS_BASE_URL` is set)
  - Host reminder includes guest name and meeting details
  - `reminder_sent_at` tracked on each booking to prevent duplicate sends
  - Catches up on missed reminders after server restart
  - Blue accent color (#3b82f6) to distinguish from confirmation (green) and cancellation (red) emails

## [0.12.0] - 2026-03-11

### Added

- **Guest self-cancellation** — guests can cancel their own bookings via a token-based link, without logging in
  - New `GET/POST /booking/cancel/{cancel_token}` public endpoints (same pattern as approve/decline)
  - Cancel form shows booking details and an optional reason textarea
  - On cancellation: booking status set to `cancelled`, CalDAV event deleted, both guest and host notified by email
  - Confirmation and pending emails now include a "Cancel booking" button linking to the cancel page
  - Requires `CALRS_BASE_URL` environment variable to generate cancel URLs
  - Graceful handling of already-cancelled, declined, or invalid tokens

### Fixed

- **Cancellation email attribution** — when the host cancels a booking from the dashboard, the host notification email no longer incorrectly says the guest cancelled; emails now correctly attribute who initiated the cancellation

## [0.11.0] - 2026-03-10

### Added

- **Per-event-type calendar selection** — choose which calendars block availability for each event type
  - New "Calendars" section on the event type form with checkboxes for all `is_busy=1` calendars
  - Junction table `event_type_calendars` links event types to selected calendars
  - If no calendars are selected, all busy calendars are checked (fully backward-compatible)
  - Filter applied across all availability paths: web slot picker, booking validation, group scheduling, troubleshoot page, and CLI commands
  - Cascade delete: removing a calendar source automatically cleans up junction rows

## [0.10.0] - 2026-03-10

### Added

- **AES-256-GCM encryption for stored credentials** — CalDAV and SMTP passwords encrypted at rest
  - Secret key auto-generated at `$DATA_DIR/secret.key` or provided via `CALRS_SECRET_KEY` env var
  - Legacy hex-encoded passwords auto-migrated on startup
  - Hidden password input via `rpassword`

## [0.9.0] - 2026-03-10

### Added

- **Timezone-aware CalDAV event handling** — CalDAV events now carry their original timezone through sync, storage, and availability computation
  - New `extract_vevent_tzid()` extracts TZID from iCal DTSTART/DTEND lines (e.g., `DTSTART;TZID=Europe/Paris:...` → `Europe/Paris`, trailing `Z` → `UTC`, no TZID → floating/local)
  - New `convert_event_to_tz()` converts event times from their stored timezone to the host's timezone before busy-time overlap checks
  - `events.timezone` column (already existed but was never populated) is now set during both CLI and web sync
  - All availability computations (slot picker, booking conflict checks, group scheduling, troubleshoot timeline) convert event times to the host's timezone
  - Pre-existing events with `timezone = NULL` are treated as floating (host-local) — fully backward-compatible
  - Invalid or unrecognized TZID strings gracefully degrade to floating (no conversion)
  - All-day events pass through unchanged (no timezone applies)
  - RRULE expansion still happens in the event's own timezone, conversion applied after — correct across DST transitions

### Fixed

- **Cross-timezone availability miscalculation** — an event at 10:00 America/New_York now correctly blocks 16:00 for a Europe/Paris host, instead of incorrectly blocking 10:00

## [0.8.5] - 2026-03-09

### Added

- **Email approve/decline for pending bookings** — host notification emails now include "Approve" and "Decline" buttons that work without logging in
  - Token-based authentication via `confirm_token` on each booking
  - Approve: confirms the booking, pushes to CalDAV, sends guest confirmation email
  - Decline: shows a form for an optional reason, notifies the guest by email
  - Requires `CALRS_BASE_URL` environment variable to generate action URLs
  - Graceful handling of already-processed bookings (already approved, declined, or cancelled)

## [0.8.4] - 2026-03-09

### Fixed

- **Multi-VEVENT CalDAV sync** — recurring events with modified instances (RECURRENCE-ID) are now split and stored as separate rows during sync, so modified occurrences correctly block or free availability
  - BlueMind bundles the parent VEVENT (with RRULE) and modified instances in a single CalDAV resource; the sync now splits them using `split_vevents()`
  - New unique index `(uid, COALESCE(recurrence_id, ''))` allows parent and modified instances to coexist
  - Fixed both CLI sync and **web dashboard sync** (which was still using the old single-VEVENT logic)
  - Migration 009 was not registered in `db.rs` — now properly included

## [0.8.3] - 2026-03-09

### Changed

- **HTML email notifications** — all booking emails now use a clean, responsive HTML design with a plain text fallback
  - Color-coded accent bar: green (confirmed), amber (pending/approval), red (cancelled)
  - Structured detail table with event, date, time, guest/host info
  - Proper HTML escaping for all user-supplied values
  - `MultiPart::alternative` ensures clients without HTML support get the plain text version

## [0.8.1] - 2026-03-09

### Fixed

- **User-scoped availability on public pages** — public booking pages (`/u/{username}/{slug}` and legacy `/:slug`) incorrectly used global busy times (all users' events) instead of the host user's events only, causing other users' calendar events to block the host's available slots
- **Group slot fallback** — the group event type slot page fallback also used global busy times; now correctly scoped to the event type owner
- **Removed dead code** — `fetch_busy_times_global()` removed since all paths now use `fetch_busy_times_for_user()`



### Added

- **Admin impersonation** — admins can impersonate any user from the admin dashboard to troubleshoot their configuration (Closes #7)
  - "Impersonate" button on each user row in the admin dashboard
  - Amber banner at the top of all pages while impersonating, showing who is being impersonated
  - "Stop impersonating" button to return to the admin's own session
  - Cookie-based implementation (`calrs_impersonate`), 24-hour expiry, HttpOnly + Secure
  - Admin pages remain accessible while impersonating (uses real session, not impersonated user)
  - Dashboard shows the impersonated user's event types, bookings, and calendar sources

## [0.7.2] - 2026-03-09

### Changed

- **Internal refactoring** — extracted shared busy-time helpers (`fetch_busy_times_global`, `fetch_busy_times_for_user`, `has_conflict`, `BusySource`) eliminating ~300 lines of duplicated availability queries across booking handlers, slot computation, and group scheduling
- **Unified slot computation** — `compute_slots` now serves both individual and group event types via a `BusySource` enum, replacing the separate `compute_group_slots` function
- **Extracted `prompt()` utility** — consolidated 4 duplicate CLI prompt functions into `src/utils.rs`

## [0.7.1] - 2026-03-09

### Fixed

- **RECURRENCE-ID handling** — modified instances of recurring events (e.g., a single occurrence moved to a different time) are now properly excluded from RRULE expansion, preventing phantom duplicate occurrences in availability checks
- **Daily COUNT bug** — `FREQ=DAILY` events with `COUNT` now correctly count all occurrences from the event start, not just those within the query window; previously a COUNT-limited daily event could produce more total occurrences than intended
- **Cancelled events ignored** — events with `STATUS:CANCELLED` in the CalDAV calendar are now excluded from all availability checks (previously they still blocked time slots)
- **RECURRENCE-ID stored during sync** — the `recurrence_id` field is now extracted from iCal data and stored in the events table (migration 008)

## [0.7.0] - 2026-03-09

### Added

- **RRULE expansion** — recurring calendar events now correctly block booking availability
  - Supports FREQ=DAILY, FREQ=WEEKLY (with BYDAY), FREQ=MONTHLY (with Nth weekday BYDAY like 2MO, -1FR)
  - Handles INTERVAL, UNTIL, COUNT, and EXDATE
  - Integrated across all availability checks: public slot picker, CLI slots, booking creation validation, troubleshoot page, and group member availability
- **Availability troubleshoot page** — visual timeline at `/dashboard/troubleshoot` showing why slots are available or blocked
  - Color-coded blocks: green (available), red (calendar event), orange (booking), gray (outside hours), striped (buffer/min notice)
  - Blocked slots breakdown with event names and calendar sources
  - Event type and date selector with prev/next day navigation

### Fixed

- **Recurring events with compact date format** — events stored in iCal compact format (`YYYYMMDDTHHMMSS`) were not found by queries comparing against ISO format (`YYYY-MM-DDTHH:MM:SS`) due to string comparison; now queries compare against both formats
- **Duplicate guest emails** — guest confirmation emails used `METHOD:REQUEST` in the `.ics` attachment, causing mail servers like BlueMind to send an additional calendar invitation; changed to `METHOD:PUBLISH` (Closes #6)
- **Missing availability rules message** — troubleshoot page now shows "No availability rules for this day" instead of the misleading "All times are bookable" when no rules exist for the selected weekday

## [0.6.1] - 2026-03-09

### Security

- **Login rate limiting** — 10 attempts per IP per 15-minute window, using `X-Forwarded-For` from reverse proxy
- **Secure cookie flag** — all session and OIDC cookies now include `Secure` (HTTPS-only)
- **ICS injection protection** — user-supplied values in `.ics` invites are sanitized (CR/LF stripped, special chars escaped per RFC 5545)
- **Security documentation** — new `docs/src/security.md` covering all security measures and known limitations

## [0.6.0] - 2026-03-09

### Added

- **CalDAV write-back** — confirmed bookings are automatically pushed to the host's CalDAV calendar via PUT, and deleted on cancellation via DELETE
  - New `put_event()` and `delete_event()` methods on the CalDAV client
  - Per-source "Write bookings to" calendar selector on the dashboard
  - Bookings track which calendar they were pushed to (`caldav_calendar_href`) for accurate deletion
  - Works for individual bookings, group round-robin bookings, and pending-then-confirmed bookings
  - No configuration needed if you don't want write-back — skipped silently when no write calendar is set

## [0.5.1] - 2026-03-09

### Added

- **Dockerfile** — multi-stage build (rust:bookworm builder, debian:bookworm-slim runtime), runs as unprivileged `calrs` user
- **`.dockerignore`** — keeps build context clean
- **systemd service file** (`calrs.service`) — production-ready unit with `ProtectSystem=strict`, `NoNewPrivileges`, and other hardening directives
- **Install section in README** — Docker, Docker Compose, binary + systemd, and from-source instructions

## [0.5.0] - 2026-03-09

### Added

- **Calendar source management from the web dashboard** — add, test, sync, and remove CalDAV sources without the CLI
  - Provider selector with presets: BlueMind, Nextcloud, Fastmail, iCloud, Google, Zimbra, SOGo, Radicale
  - Auto-fills CalDAV URL and display name when selecting a provider
  - Contextual help per provider (app passwords, skip-test tips, URL patterns)
  - Connection test before saving (with "skip test" option for tricky servers)
  - One-click sync from the dashboard (full CalDAV discovery + event fetch)
  - Connection test button to verify credentials
  - Remove with confirmation dialog (cascade-deletes calendars and events)
- **Dashboard "Calendar sources" card** — lists all connected sources with URL, username, last sync time, and action buttons

## [0.4.0] - 2026-03-09

### Added

- **Group event types** — create event types owned by a group (synced from Keycloak)
  - Combined availability: slot picker shows times where any group member is free
  - Round-robin assignment: bookings assigned to the least-busy available member
  - Public group pages at `/g/{group-slug}` and `/g/{group-slug}/{slug}`
  - Group selector when creating event types from the dashboard
- **Timezone support** — guest timezone picker on slot pages
  - Browser timezone auto-detected via `Intl.DateTimeFormat`
  - Times displayed and booked in the guest's selected timezone
  - Timezone preserved across navigation (week picker, booking form)
- Project logo

## [0.3.2] - 2026-03-09

### Added

- **OIDC group sync** — groups synced from Keycloak `groups` JWT claim on each SSO login
- **Groups in admin dashboard** — group names, member counts, and per-user group badges
- Leading `/` stripped from Keycloak group paths for cleaner display

## [0.3.1] - 2026-03-09

### Added

- **OIDC authentication** — OpenID Connect SSO via Keycloak (authorization code flow with PKCE, auto-discovery, user linking by email, auto-registration)
- **Admin dashboard** at `/dashboard/admin` — user management (promote/demote, enable/disable), auth settings (registration, domain restrictions), OIDC config, SMTP status
- **Event type management UI** — create/edit event types from the web dashboard with availability schedule, location, and confirmation toggle
- **Location support** — video link, phone, in-person, or custom location on event types; displayed on public pages, emails, and `.ics` invites
- **OIDC CLI configuration** — `calrs config oidc` with interactive and flag-based modes

### Fixed

- Multiple `Set-Cookie` headers in OIDC flow (using `HeaderMap::append` instead of array tuples)

## [0.3.0] - 2026-03-09

### Added

- **Local authentication** — email/password login with Argon2 hashing, server-side sessions (30-day TTL, HttpOnly cookies)
- **User roles** — admin/user with extractors (`AuthUser`, `AdminUser`)
- **User management CLI** — `calrs user create/list/promote/demote/set-password`
- **Registration controls** — `calrs config auth` to enable/disable registration and restrict by email domain
- **User-scoped URLs** — public booking pages at `/u/{username}/{slug}`, profile pages at `/u/{username}`
- **Booking cancellation** — cancel from dashboard with optional reason, email notifications with `.ics` METHOD:CANCEL
- **Pending bookings** — event types with `requires_confirmation`; host approves/declines from dashboard
- **Web dashboard** — event types, pending approvals, upcoming bookings

## [0.2.0] - 2026-03-09

### Added

- **Web booking page** — `calrs serve` starts an Axum HTTP server with a full booking flow:
  - `GET /:slug` — public page showing available time slots for an event type
  - `GET /:slug/book?date=&time=` — booking form with name, email, and notes
  - `POST /:slug/book` — submits the booking with conflict detection, min-notice validation, and email notifications
  - Confirmation page with booking summary
- **`calrs serve [--port 3000]`** — new CLI command to start the web server
- **Minijinja templates** — clean, responsive HTML templates (base, slots, book, confirmed) with no JavaScript dependencies
- **Server-side slot computation** — reuses the same availability engine as the CLI (availability rules, buffer times, busy events, confirmed bookings)

## [0.1.3] - 2026-03-09

### Added

- **Email notifications on booking** — when a booking is created, both the guest and the host receive an email with a `.ics` calendar invite attached (METHOD:REQUEST)
- **SMTP configuration** (`calrs config smtp`) — configure SMTP server, credentials, and sender identity. Stored in SQLite
- **`calrs config show`** — display current SMTP configuration
- **`calrs config smtp-test <email>`** — send a test email to verify SMTP setup
- **`smtp_config` table** — new migration table for SMTP settings (one per account)

### Notes

- If no SMTP is configured, bookings still work — emails are simply skipped
- Tested with Scaleway Transactional Email (SWG) on port 2525 with STARTTLS

## [0.1.2] - 2026-03-09

### Added

- **`calrs booking create <slug>`** — book a slot with full validation: minimum notice, availability rules, conflict detection against both calendar events and existing bookings
- **Booking conflict detection in slots** — `calrs event-type slots` now excludes times blocked by confirmed bookings (not just calendar events)
- **README: "Connecting your calendar" section** — CalDAV URL reference table for Nextcloud, BlueMind, Fastmail, iCloud, Google, Zimbra, SOGo, Radicale with examples

### Fixed

- **Availability engine date comparison** — properly parse iCal compact dates (`YYYYMMDDTHHMMSS`) and ISO dates (`YYYY-MM-DDTHH:MM:SS`) into `NaiveDateTime` for accurate conflict detection, instead of broken string comparison across formats

## [0.1.1] - 2026-03-09

### Fixed

- **CalDAV discovery** — proper two-step discovery: principal URL → calendar-home-set → calendar listing. Previously grabbed the first `<d:href>` instead of the one inside `<d:current-user-principal>`
- **Calendar filtering** — only sync actual `<cal:calendar/>` collections, skip inbox, outbox, notifications, freebusy, and task lists
- **URL resolution** — absolute paths from the server (e.g. `/dav/calendars/...`) are now resolved against the server origin, not appended to the base URL (which caused doubled paths like `/dav/dav`)
- **iCal date parsing** — extract DTSTART/DTEND from the VEVENT block only, ignoring VTIMEZONE entries that produced incorrect 1970 dates
- **Date format handling** — calendar show now handles both `YYYYMMDD` (iCal all-day) and `YYYY-MM-DDTHH:MM:SS` formats, with proper display formatting
- **XML tag parsing** — handle tags with attributes (e.g. `<aic:calendar-color symbolic-color="custom">`) and BlueMind-specific namespace prefixes (`aic:`, `cso:`)

### Added

- **`--no-test` flag** on `calrs source add` to skip the OPTIONS connection test (needed for servers like BlueMind that don't respond to OPTIONS)
- **10-second HTTP timeout** on all CalDAV requests (60s for event fetches) to prevent infinite hangs
- **calendar-home-set discovery** step in CalDAV client (`discover_calendar_home()`)

### Tested

- Successfully syncs with **BlueMind** CalDAV (4332 events, all-day and timed)

## [0.1.0] - 2026-03-09

Initial development release. CLI-only, no web interface yet.

### Added

- **Account setup** (`calrs init`) — interactive first-time configuration with name, email, and timezone
- **CalDAV source management** (`calrs source add/list/remove/test`) — connect CalDAV servers (Nextcloud, Fastmail, iCloud, etc.), test connections, hex-encoded credential storage
- **Calendar sync** (`calrs sync`) — pull events from all CalDAV sources via PROPFIND/REPORT, upsert into local SQLite
- **Calendar viewer** (`calrs calendar show`) — display synced events in a table with date range filtering
- **Event types** (`calrs event-type create/list/slots`) — define bookable meeting templates with duration, buffers, and minimum notice. Default Mon–Fri 09:00–17:00 availability rules
- **Availability engine** — compute free slots by intersecting availability rules with synced busy events
- **Booking management** (`calrs booking list/cancel`) — view and cancel bookings
- **SQLite storage** — WAL mode, foreign keys with CASCADE, indexed queries
- **CalDAV client** — minimal RFC 4791 implementation: OPTIONS check, principal discovery, calendar listing, VEVENT fetch
