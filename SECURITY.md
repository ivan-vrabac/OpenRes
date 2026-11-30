# Security policy

## Reporting a vulnerability

Please do not open a public issue. Use GitHub's private vulnerability reporting
(Security → Report a vulnerability) on this repository. You should get a reply
within 7 days.

## How the live game is secured (`core/`, version 1.0.3)

The live game runs on the Rust gateway (`core/gateway`) in front of SpacetimeDB (`core/module`).
The gateway is the only public entry point.

- **Sign-in**: Google (Android), Apple and Game Center (iPhone). The gateway checks the
  provider's signed token itself (Google's and Apple's public keys). A company name and
  password sign-in exists only for the store reviewer accounts; for everyone else it answers
  "Sign in with Google, Apple or Game Center".
- **Session**: a token `base64(json {hID, iat, sig})` with `sig` = HMAC-SHA256 under
  `SESSION_SECRET` over `<hID>.<iat>`. Every request checks the signature and the age
  (90 days). Knowing another player's hID is not enough to act as them. Changing
  `SESSION_SECRET` signs everyone out.
- **Device checks**: Google Play Integrity on Android and Apple App Attest on iPhone
  (`core/gateway/src/integrity_ep.rs`, `attest.rs`) tell the server that a request comes from
  the real app from the store.
- **Limits**: every player has per-endpoint rate limits and volume caps (`envelope.rs`);
  failed password attempts block the company name for a while.
- **Bans and reports**: banned players are signed out on their next request (`moderation.rs`).
- **Between gateway and database**: the SpacetimeDB port (3000) is never published. Internal
  routes need the `x-internal` header, an HMAC of `SESSION_SECRET`. Only the gateway
  sends it.
- **Stored data**: see the in-app privacy policy (`server/legal/privacy.md`). Backups of the
  databases are kept for at most 7 days (core/deploy/RUNBOOK.md).

## Known weaknesses

| Issue | Impact | Status |
|---|---|---|
| Sessions cannot be revoked one by one | A stolen token works until it expires or the player is banned | Rotate `SESSION_SECRET` to sign everyone out |
| Plain HTTP in development | Tokens sent in clear text | Always use HTTPS in production (`deploy/Caddyfile.example`) |
| `FORWARDED_ALLOW_IPS` (Python server) | If `*` while port 8000 is publicly reachable, clients can spoof their IP and dodge the limiter | Defaults to `127.0.0.1` |

## The old Python server (`server/`, self-hosting only)

The live game no longer runs on it, but it still works for a private self-hosted game.
Its sign-in is the same: Google, Apple or Game Center, password sign-in only for reviewer
accounts. Passwords are hashed with scrypt (N=2^14, r=8, p=1, 16-byte salt) in the
`player_auth` table. 10 failed sign-ins within 15 minutes block that company name and that
client IP for the rest of the window. `/docs` is hidden.

`AUTH_MODE` selects how strict it is (`secure` is the default). `mixed` is for upgrading a
live server: it keeps the name-only endpoints and unsigned sessions working for old clients
until every player has set a password. `legacy` turns off passwords and signed sessions
(name-only login); use it only on a private server for trusted players running old clients.
Rate limiting covers sign-in only, so put a rate-limiting reverse proxy in front.

## Secrets handling

- Never commit `.env`, `key.properties`, `*.jks`/`*.keystore`, `google-services.json`,
  `GoogleService-Info.plist`, Firebase service-account JSON, Apple `.p8` keys, or any `*.db`
  file. `.gitignore` covers them and `python tools/check_repo.py` fails if one is staged.
- Server secrets come from environment variables / Docker secrets (`deploy/.env.example`,
  `core/deploy`).
- Android release signing reads `android/key.properties` or `RELEASE_*` env vars.
  iPhone builds are signed on the Mac that builds them; the App Store Connect key stays there.
