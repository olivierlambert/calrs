# CLI Reference

Run `calrs --help` or `calrs <command> --help` for the options of your installed version. There is no `init` command; create a user through registration or `calrs user create`.

## Global options

```
--data-dir <PATH>    Custom data directory (env: CALRS_DATA_DIR)
```

## Commands

### `calrs source`

Manage calendar sources. Run these operator commands with the same data directory and key as the server. Source creation and event-type creation select the first scheduling account; use the dashboard for user-specific setup on multi-user instances.

```
calrs source add [OPTIONS]
    --url <URL>           CalDAV discovery root or EWS endpoint
    --provider <TYPE>     caldav (default) or ews
    --email <EMAIL>       EWS Autodiscover address when --url is omitted
    --username <USERNAME> CalDAV username
    --name <NAME>         Display name for this source
    --no-test             Skip the connection test
    --password-stdin      Read the password from stdin (needs --username, --name and
                          --url, or --email with --provider ews)

calrs source update <ID> [--name <NAME>] [--url <URL>] [--username <USERNAME>]
                         [--password | --password-stdin]

calrs source add-google [--name <NAME>]  Google OAuth browser flow

calrs source calendars <ID> [--discover] [--enable <CALENDAR>] [--disable <CALENDAR>]
                            [--sync-new <true|false>]
    # Repeat enable/disable as needed; match ID prefix, href or display name

calrs source list

calrs source test <ID>    Test a connection (ID prefix match)

calrs source remove <ID>  Remove a source and all its data (ID prefix match)
```

An ID prefix that matches several sources is refused: give more of the ID.

A new source lists calendars with sync off. Use `--discover` on CalDAV sources to refresh the list without fetching events, or run `calrs sync` to discover calendars for all sources. Enable the calendars you want, then run `calrs sync` to fetch their events. Use `--sync-new true` to automatically sync calendars discovered later. Existing calendars keep their settings. Managed Exchange sources always sync newly discovered folders.

Passwords are read from the terminal with echo off. Scripts (Ansible, CI) pipe them on stdin with `--password-stdin` instead, the same flag `docker login` uses; one trailing newline is dropped. Without a terminal and without the flag the command fails rather than store an empty password.

```
printf '%s' "$CALDAV_PASSWORD" | calrs source add --url https://cal.example.com/dav/ \
  --username alice --name Work --password-stdin
```

### `calrs sync`

Pull the latest events from connected calendar sources using their provider.

```
calrs sync [OPTIONS]
    --full    Full re-sync (ignore sync tokens)
```

Exits with status 1 when any source (or any calendar of a source) failed to sync, after listing the failures, so it can be used from cron or a monitoring check.

### `calrs calendar`

View synced calendar events.

```
calrs calendar show [OPTIONS]
    --from <DATE>    Start date (YYYY-MM-DD)
    --to <DATE>      End date (YYYY-MM-DD)
```

### `calrs event-type`

Manage bookable event types.

```
calrs event-type create [OPTIONS]
    --title <TITLE>              Event type title (required)
    --slug <SLUG>                URL slug (required)
    --duration <MINUTES>         Duration in minutes (required)
    --description <DESC>         Description
    --buffer-before <MINUTES>    Buffer before (default: 0)
    --buffer-after <MINUTES>     Buffer after (default: 0)
    --bookable-from <DATE>       First bookable day, YYYY-MM-DD (inclusive)
    --bookable-until <DATE>      Last bookable day, YYYY-MM-DD (inclusive)

calrs event-type list

calrs event-type slots <SLUG> [OPTIONS]
    --days <DAYS>    Number of days to show (default: 7, from the first bookable day,
                     clamped to the booking horizon and the bookable date range)
```

`list` shows the [bookable date range](./event-types.md#bookable-date-range) of each event type, marked *upcoming* or *expired* when it is not running.

`slots` consults any [shared resources](./resources.md) attached to the event type: slots where a required resource is busy are not printed, matching the web booking page.

If the event type sets a [booking horizon](./event-types.md#booking-horizon), `--days` is clamped to it, so the CLI shows the same window the booking page offers. Asking for `--days 30` on an event type with a 5-day horizon prints 6 days (today plus five).

With a bookable date range, the window starts at the range's first day instead of today and stops at its last day, so `slots` on a fair three weeks out prints the fair, not an empty week.

### `calrs booking`

Manage bookings.

```
calrs booking create <SLUG> [OPTIONS]
    --date <DATE>          Booking date (YYYY-MM-DD)
    --time <TIME>          Start time (HH:MM)
    --name <NAME>          Guest name
    --email <EMAIL>        Guest email
    --timezone <TZ>        Guest timezone (default: UTC)
    --notes <NOTES>        Optional notes

calrs booking list [OPTIONS]
    --upcoming    Show only upcoming bookings

calrs booking cancel <ID>    Cancel a booking (ID prefix match)
```

`booking create` checks the event type's minimum notice, weekly rules, booking horizon and [bookable date range](./event-types.md#bookable-date-range), like the booking page. It does not apply the page's 366-day limit, since it books on the host's behalf.

`cancel` marks the booking cancelled, sends the cancellation emails, deletes the event from the host's CalDAV write-back calendar, and releases any [shared resource](./resources.md) reservation from the resource's CalDAV calendar(s).

### `calrs config`

Configure SMTP, authentication, OIDC, and calendar OAuth clients.

```
calrs config smtp [OPTIONS]
    --host <HOST>           SMTP server hostname
    --port <PORT>           SMTP port (default: 587)
    --username <USERNAME>   SMTP username (omit for an unauthenticated relay)
    --from-email <EMAIL>    Sender email address
    --from-name <NAME>      Sender display name
    --tls-mode <MODE>       starttls (default), tls, or none

calrs config show           Display current configuration
calrs config dump [--pretty] Export non-secret configuration as JSON

calrs config general [--base-url <URL>] [--allow-private-hosts <HOSTS>]
    # Empty values clear the stored setting; environment overrides are read-only

calrs config smtp-test <EMAIL>   Send a test email

calrs config auth [OPTIONS]
    --registration <BOOL>        Enable/disable registration
    --allowed-domains <DOMAINS>  Comma-separated domains or "any"

calrs config oidc [OPTIONS]
    --issuer-url <URL>        OIDC issuer URL
    --client-id <ID>          Client ID
    --client-secret <SECRET>  Client secret
    --enabled <BOOL>          Enable/disable OIDC
    --auto-register <BOOL>    Auto-create users on first login

calrs config calendar-oauth --provider <google|microsoft>
    # Read the client credentials as JSON from standard input
```

#### How to provision calendar OAuth credentials

Register a [Google Web client](./google-calendar.md) or a
[Microsoft application](./microsoft-calendar.md) first. Import its credentials
from a protected file or pipe them directly from your secret store:

```bash
calrs config calendar-oauth --provider microsoft < /secure/microsoft-oauth.json
```

The input is one JSON object, at most 64 KiB:

```json
{
  "client_id": "YOUR_CLIENT_ID",
  "client_secret": "YOUR_CLIENT_SECRET",
  "tenant": "common"
}
```

Both client fields are required and must be non-empty. Unknown fields are
rejected. For Microsoft, `tenant` is optional: an import without it, or with an empty
value, keeps the tenant already stored (`common` on a fresh instance). A
replacement import therefore keeps authorizing against the previous tenant;
to change it, including back to `common`, give it explicitly. The supported
values are described in the Microsoft guide. For Google, omit `tenant` entirely.
This is the normalized object above, not the nested JSON downloaded from
Google Cloud Console.

The command encrypts the client secret with the instance's credential key.
Neither the command output nor `calrs config dump` includes the secret.
Keep that key when moving or restoring the database. Do not put secrets in
command-line arguments or shell history. This configures the application
client; each user must still connect their calendar and grant consent.

The command prints `Calendar OAuth credentials configured for microsoft.`
on success. Check the corresponding admin configuration card, then connect
a calendar from **Calendar sources**. A replacement client ID requires
users to authorize the new application; rotating a secret for the same
client ID does not replace their saved calendar selections.


#### Relaying through a local MTA

Leaving the username empty configures an unauthenticated relay, which is how you
send through a local MTA (Postfix, OpenSMTPD, Stalwart, Mailpit). calrs then
attaches no credentials at all, rather than authenticating with an empty
username, which such a relay rejects because it advertises no AUTH mechanism.

The TLS mode prompt accepts three values:

| Mode | Transport |
|---|---|
| `starttls` (default) | Plain connection upgraded with STARTTLS, typically port 587 |
| `tls` | Implicit TLS from the first byte, typically port 465 |
| `none` | No encryption, typically port 25 |

Use `none` only for a relay on the same machine. calrs validates certificates
against a compiled-in Mozilla root bundle rather than the system trust store, so
a relay presenting a self-signed or private-CA certificate (Debian's Postfix
default, for one) cannot be reached with `starttls` or `tls` either, and `none`
over the loopback is the way through. Mail sent this way, and any credentials
sent with it, cross the connection in the clear; calrs logs a warning if you
combine `none` with a username, or point it at a host that is not loopback.

The same applies to the `CALRS_SMTP_*` environment block, where only
`CALRS_SMTP_HOST` and `CALRS_SMTP_FROM_EMAIL` are required. A full local-relay
configuration is:

```
CALRS_SMTP_HOST=localhost
CALRS_SMTP_PORT=25
CALRS_SMTP_TLS_MODE=none
CALRS_SMTP_FROM_EMAIL=noreply@example.com
```

If the environment block sets no `CALRS_SMTP_USERNAME` while the database holds
SMTP credentials, the environment still wins and calrs relays unauthenticated.
It logs a warning once at startup when that happens, because the admin form
locks itself whenever the environment governs.

The two credential variables are not interchangeable when only one is present.
`CALRS_SMTP_PASSWORD` without `CALRS_SMTP_USERNAME` is an error: the password
can never be sent, so the configuration contradicts itself. A username without a
password is accepted and only warns, since a permissive relay may still
authenticate on the username alone, though in practice it usually means the
password never reached the process.

The equivalent from the CLI, with no prompts:

```
calrs config smtp --host localhost --port 25 --tls-mode none \
  --username '' --from-email noreply@example.com --from-name calrs
```

### `calrs resource`

Probe resource calendar URLs before adding them as [shared resources](./resources.md).

```
calrs resource probe [OPTIONS]
    --url <URL>           Resource calendar URL (ICS publish feed or CalDAV collection)
    --username <USERNAME> Username for authenticated CalDAV access (password prompted)
    --password-stdin      Read the password from stdin (needs --username)
    --write-test          Write test: PUT a temporary event, verify it exists, then delete it
```

For CalDAV URLs the probe runs the full RFC 4791 discovery fallback. The write test confirms that reservation write-back will work with the given credentials.

### `calrs user`

Manage users (admin operations).

```
calrs user create [OPTIONS]
    --email <EMAIL>    User email
    --name <NAME>      User display name
    --admin            Grant admin role
    --password-stdin   Read the password from stdin (needs --email and --name)

calrs user list

calrs user set-password <EMAIL> [--password-stdin]   # Also signs out all of its sessions
calrs user reset-mfa <EMAIL>           # Reset local MFA and revoke all sessions

calrs user promote <EMAIL>     Promote to admin

calrs user demote <EMAIL>      Demote to regular user

calrs user disable <EMAIL>     Disable user account

calrs user enable <EMAIL>      Enable user account

calrs user time-off add <EMAIL> --from <WHEN> [--to <WHEN>] [--label <NOTE>] [--timezone <TZ>]
calrs user time-off list <EMAIL>
calrs user time-off remove <EMAIL> <ID>
```

`time-off` manages a user's [time off](./event-types.md#time-off), the periods they take no bookings on any event type they host. `<WHEN>` is a date (`2026-12-21`) or a date and time (`2026-12-21T14:00`). `--to` is the last day, included, and defaults to `--from`; with a time it is the end time. Dates are read in the user's profile time zone unless `--timezone` says otherwise. `list` prints the ids `remove` takes; its end times are exclusive. Bookings already in a period are kept.

### `calrs serve`

Start the web server.

```
calrs serve [OPTIONS]
    --port <PORT>    Port to listen on (default: 3000)
    --host <IP>      Bind address (default: 127.0.0.1; use 0.0.0.0 for all IPv4 interfaces)
```
