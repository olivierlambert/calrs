# Authentication

calrs supports two authentication methods: local accounts and OIDC (OpenID Connect) SSO.

![Login page](images/login.png)

## Local accounts

### Registration

- The first user to register becomes **admin**
- Registration can be enabled/disabled from the admin dashboard or CLI
- Registration can be restricted to specific email domains

```bash
# Disable open registration
calrs config auth --registration false

# Restrict to a domain
calrs config auth --allowed-domains company.com

# Allow any domain
calrs config auth --allowed-domains any
```

### Password hashing

Passwords are hashed with **Argon2** (via the `argon2` crate with `password-hash`). Plain-text passwords are never stored.

### Sessions

- Server-side sessions stored in SQLite
- 30-day TTL
- Session ID in an **HttpOnly** cookie (not accessible to JavaScript)
- Sessions are invalidated on logout

### Two-factor authentication (TOTP)

Local accounts can enable two-factor authentication in **Profile & Settings >
Manage two-factor authentication**. Confirm your password, scan the QR code with
an authenticator app (or enter the displayed key manually), then enter its
six-digit code. Setup expires after 10 minutes. The authenticator uses SHA-1,
six digits, and a 30-second interval; keep the server and phone clocks in sync.

Save the ten recovery codes displayed after setup. Each code can replace an
authenticator code once, and the codes are not displayed again. You can generate
a replacement set in the same settings page using your password and a valid
authenticator or recovery code. This invalidates all previous recovery codes.

Once enabled, local login requires your password followed by an authenticator
or recovery code. A used authenticator code cannot be used again, including for
a settings change; wait for the app's next code.

After ten wrong codes in a row, the account has to wait 15 minutes before each
further try, and the wait doubles after every further ten wrong codes, up to a
day. A correct code starts the count over. The limit is per account, so starting
a new login or changing networks does not reset it. Recovery codes are never
held back by it, so if someone who knows your password keeps entering wrong
codes, you can still sign in with a recovery code; then change your password.
Every wrong code is logged with the account and the client address, so an
administrator can see a guessing attempt in the server log.

Enabling MFA, disabling it, or replacing recovery codes signs out your other
sessions. Ordinary profile, authentication, SMTP, and password saves preserve
MFA configuration. Administrators cannot change another user's MFA while
impersonating them.

#### Requiring MFA

In **Admin > Two-factor authentication**, set the local account policy to
**Required**. Local administrators must enroll first and confirm policy changes
with their password and a code. OIDC administrators authenticate through their
identity provider instead, and change the policy without signing in again, so
their account's protection at the identity provider is what guards it.

Requiring MFA invalidates existing local sessions that have not passed MFA.
Local users without MFA must enroll at their next login, including newly
registered users, before they can access the dashboard. Users cannot disable
MFA while it is required. Switching the policy back to **Optional** preserves
users' existing MFA settings. OIDC logins are unaffected: enforce MFA at the
identity provider for SSO accounts.

Required enrollment happens at login, so the first person to log in with an
account's password sets up its authenticator. Require MFA before handing out
passwords, or have each user enroll while the policy is still optional.

An account that has set up local MFA is not linked to single sign-on
automatically when an identity provider asserts the same email address, since
that would replace its local MFA with the provider's. Run `calrs user reset-mfa`
first if the account should move to SSO.

#### Lost authenticator and recovery codes

A server operator can reset a local user's MFA:

```bash
calrs user reset-mfa alice@example.com
```

Use the same data directory as the server (`--data-dir` or `CALRS_DATA_DIR`).
This removes the user's authenticator and recovery codes and revokes their
sessions and pending login challenges. It does not change their password or the
instance policy. If MFA is required, the user must enroll again at next login.
Back up the instance's `secret.key` together with the database: TOTP secrets use
the same encryption key as other stored credentials.

### User management (CLI)

```bash
calrs user create --email alice@example.com --name "Alice" --admin
calrs user list
calrs user set-password alice@example.com
calrs user promote alice@example.com    # → admin
calrs user demote alice@example.com     # → user
calrs user disable alice@example.com
calrs user enable alice@example.com
```

## OIDC / SSO

calrs supports OpenID Connect for single sign-on and has been tested with Keycloak.

> Using **Authentik**? See the dedicated [Authentik (OIDC SSO)](./authentik.md) page — it covers the full setup plus the `email_verified` claim gotcha introduced in Authentik 2025.10 that otherwise blocks every login.

### Features

- **Authorization code flow with PKCE** — no client secret stored in the browser
- **Auto-discovery** — reads `.well-known/openid-configuration` from the issuer URL
- **Claims from the ID token or UserInfo** — calrs reads the email and its verification status from the ID token. It requests UserInfo only when the token lacks an email address
- **User linking by email** — first-time linking requires the provider to assert a verified email. An account already linked to another OIDC subject cannot be claimed through that email, and an account with local MFA is not automatically linked
- **Auto-registration** — new users with a verified email are created on first OIDC login when enabled; returning users are identified by their stored OIDC subject
- **Group sync** — groups from the `groups` JWT claim are synced on each login and can be linked to teams

### Configuration

```bash
calrs config oidc \
  --issuer-url https://keycloak.example.com/realms/your-realm \
  --client-id calrs \
  --client-secret YOUR_CLIENT_SECRET \
  --enabled true \
  --auto-register true
```

Or from the **Admin dashboard > OIDC** section.

### When the provider omits `email_verified`

If you see “Your identity provider has not verified your email address” on
first sign-in, check the claims issued **to calrs**. If a broker sits between
calrs and your directory, verification in the directory alone is insufficient.
The broker must send `email_verified: true` with the verified email address
in the ID token, or in UserInfo when the token omits the address.

Creating a local account first does not bypass the check. Both linking
and automatic registration require verification. An already linked user
can still sign in with the same OIDC subject if the claim is absent.

For a new installation, you can use the upstream provider directly for
OIDC if it supplies the claim.

> **Changing issuers on an existing installation requires an account
> migration.** A [subject identifier (`sub`)](https://openid.net/specs/openid-connect-core-1_0.html#ClaimStability)
> is unique only within its issuer. calrs matches returning users by
> `sub` alone. A new issuer can assign the same value to a different
> person, giving them access to the wrong account. A changed `sub` also
> prevents automatic relinking by email.
>
> Before switching issuers, verify that you can sign in as a local
> administrator. Disable SSO and gracefully stop calrs. Wait for shutdown
> to finish so that sign-ins already in progress cannot change the mappings
> during migration. Keep SSO disabled until you have migrated and verified
> every account mapping.

### Keycloak setup

1. Create a new **OpenID Connect** client:
   - **Client ID:** `calrs`
   - **Client authentication:** ON (confidential)
   - **Valid redirect URIs:** `https://your-calrs-host/auth/oidc/callback`
   - **Web origins:** `https://your-calrs-host`
2. Copy the **Client secret** from the Credentials tab
3. Set `CALRS_BASE_URL` to your public URL before starting the server

The login page will show a **"Sign in with SSO"** button when OIDC is enabled.

## User roles

| Role | Capabilities |
|---|---|
| `user` | Manage own event types, calendar sources, bookings |
| `team admin` | Everything above + manage team event types and team members |
| `admin` | Everything above + user management, auth settings, OIDC config, SMTP config |

The first registered user is automatically promoted to admin.

## Connected applications

Calendar OAuth credentials connect [Google](./google-calendar.md) and [Microsoft](./microsoft-calendar.md) calendars; they are separate from OIDC sign-in. calrs also acts as an OAuth authorization server for [MCP](./mcp.md) and the [REST API](./api.md). Review and revoke those grants under **Connected apps**. Personal API tokens have their own settings page and scopes.

## Email notifications (SMTP)

SMTP configuration is required for booking confirmation emails. Without it, bookings still work but no emails are sent.

```bash
calrs config smtp \
  --host smtp.example.com \
  --port 587 \
  --username calrs@example.com \
  --from-email calrs@example.com \
  --from-name "calrs"

# Test the configuration
calrs config smtp-test you@example.com

# View current config
calrs config show
```

Or configure from **Admin > Email and SMS > SMTP**. Environment variables override stored SMTP settings; see [SMTP configuration](./admin.md#smtp-configuration).
