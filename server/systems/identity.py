"""Sign in with Google only (owner 2026-10-25).

The app (and the website's account-deletion page) send the ID token Google gave them; we check it
(signature, audience = one of GOOGLE_CLIENT_IDS, issuer, expiry). Then:
- a known Google account signs in;
- a new one either names a new company (`name`), or links an existing company once with its old
  company name + password (`link_name`, `link_password`); the password is then removed, so the
  company signs in with Google from then on.

GOOGLE_CLIENT_IDS (environment, comma separated): the OAuth client IDs tokens may be issued for (the
Web client ID the app and the website ask Google for). Without it Google sign-in is off and the old
password sign-in stays as it was.

Play Games gives the app a one-time code instead; with GOOGLE_CLIENT_SECRET (of the game server client,
one of GOOGLE_CLIENT_IDS) we swap it for an ID token of the same Google account, and the app signs in
with that as above, so a company keeps working whichever way its player comes in.
"""
from __future__ import annotations

import base64
import os
import time

import econ
from . import app_attest, store_proof

CERTS_URL = "https://www.googleapis.com/oauth2/v1/certs"
TOKEN_URL = "https://oauth2.googleapis.com/token"
ISSUERS = ("accounts.google.com", "https://accounts.google.com")

_certs = {"at": 0.0, "certs": {}}


def google_client_ids() -> list:
    return [x.strip() for x in os.environ.get("GOOGLE_CLIENT_IDS", "").split(",") if x.strip()]


def google_only() -> bool:
    """With Google set up, new companies can only be made through Google."""
    return bool(google_client_ids())


def _google_certs() -> dict:
    if time.time() - _certs["at"] > 3600 or not _certs["certs"]:
        import httpx
        _certs["certs"] = httpx.get(CERTS_URL, timeout=10).json()
        _certs["at"] = time.time()
    return _certs["certs"]


def verify_google(token: str) -> dict:
    """The verified claims of a Google ID token, or GameError."""
    ids = google_client_ids()
    if not ids:
        raise econ.GameError("disabled", "Google sign-in is not set up on this server", key="google_sign_in_is_not_set_up_on_this_server")
    from google.auth import jwt
    try:
        # clock skew allowed (owner 2026-10-25: sign-in failed 2-3 times before working: our clock was
        # ~3 s behind Google's, so a fresh token looked "used too early")
        claims = jwt.decode(token, certs=_google_certs(), audience=ids, clock_skew_in_seconds=300)
    except Exception as e:
        print(f"google token rejected: {e}", flush=True)
        raise econ.GameError("bad_token", "Google sign-in failed. Please try again.", key="google_sign_in_failed_please_try_again")
    if claims.get("iss") not in ISSUERS or not claims.get("sub"):
        raise econ.GameError("bad_token", "Google sign-in failed. Please try again.", key="google_sign_in_failed_please_try_again")
    return claims


def play_games_token(code: str, client_id: str) -> str:
    """The ID token for a Play Games one-time code, or GameError (also when the player kept back the
    openid scope: then the app just offers the Google button)."""
    secret = os.environ.get("GOOGLE_CLIENT_SECRET", "")
    if not secret or client_id not in google_client_ids():
        raise econ.GameError("disabled", "Play Games sign-in is not set up on this server", key="play_games_sign_in_is_not_set_up_on_this_server")
    import httpx
    try:
        r = httpx.post(TOKEN_URL, timeout=10, data={"code": code, "client_id": client_id, "client_secret": secret,
                                                    "grant_type": "authorization_code", "redirect_uri": ""})
        token = r.json().get("id_token") if r.status_code == 200 else None
    except Exception as e:
        print(f"play games code exchange failed: {type(e).__name__}", flush=True)
        token = None
    if not token:
        raise econ.GameError("bad_token", "Play Games sign-in failed. Please try again.", key="play_games_sign_in_failed_please_try_again")
    return token


def init_schema(conn) -> None:
    conn.executescript("""
        CREATE TABLE IF NOT EXISTS auth_identities (
            provider   TEXT NOT NULL,
            subject    TEXT NOT NULL,
            hid        TEXT NOT NULL,
            email      TEXT,
            created_at TEXT NOT NULL,
            PRIMARY KEY (provider, subject)
        );
        CREATE INDEX IF NOT EXISTS idx_identities_hid ON auth_identities(hid);
    """)


def install(api) -> None:
    h = api.h
    install_apple(api)
    with h.get_db() as conn:
        init_schema(conn)
        conn.commit()

    @api.endpoint("/api/v1/auth/config", auth=False)
    def config(conn, hid, form):
        """What the login screen offers."""
        return {"err": 0, "google": bool(google_client_ids()), "googleOnly": google_only()}

    @api.endpoint("/api/v1/auth/google", auth=False)
    def google(conn, hid, form):
        """id_token, and for a Google account we don't know yet either `name` (new company) or
        `link_name` + `link_password` (an existing company, once). Returns {sid, hID, created, name}
        or the code need_name."""
        platform, verdict = store_proof.check(conn, form)      # only a copy from the store connects an account
        claims = verify_google((form.get("id_token") or "").strip())
        sub = str(claims["sub"])
        email = (claims.get("email") or "").lower() if claims.get("email_verified") else None
        with econ.tx(conn):
            row = conn.execute("SELECT hid FROM auth_identities WHERE provider='google' AND subject=?", (sub,)).fetchone()
            hid2, created = (row[0] if row else None), False
            if not hid2:
                link_name = (form.get("link_name") or "").strip()
                name = (form.get("name") or "").strip()
                if link_name:
                    hid2 = h.check_password_login(conn, link_name, form.get("link_password") or "")
                    if conn.execute("SELECT 1 FROM auth_identities WHERE hid=?", (hid2,)).fetchone():
                        raise econ.GameError("already_linked", "This company already signs in with another Google account", key="this_company_already_signs_in_with_another_google_account")
                    h.remove_password(conn, hid2)          # Google only from now on
                elif name:
                    hid2 = h.create_company(conn, name)
                    created = True
                else:
                    raise econ.GameError("need_name", "Choose a name for your company", key="choose_a_name_for_your_company")
                conn.execute("INSERT INTO auth_identities(provider, subject, hid, email, created_at) "
                             "VALUES('google',?,?,?,?)", (sub, hid2, email, econ.utcnow_iso()))
            ban = h.is_banned(hid2)
            if ban:
                from . import moderation
                raise econ.GameError("banned", moderation.ban_text(ban), **moderation.ban_fields(ban))
            conn.execute("UPDATE players SET delete_at=NULL WHERE hID=?", (hid2,))
            p = conn.execute("SELECT company_name FROM players WHERE hID=?", (hid2,)).fetchone()
        store_proof.keep(conn, hid2, platform, verdict)
        return {"err": 0, "hID": hid2, "sid": h.make_sid(hid2), "created": created, "name": p[0] if p else ""}

    @api.endpoint("/api/v1/auth/play_games", auth=False)
    def play_games(conn, hid, form):
        """code + client_id from Play Games: returns the id_token for /api/v1/auth/google."""
        return {"err": 0, "id_token": play_games_token((form.get("code") or "").strip(),
                                                       (form.get("client_id") or "").strip())}

    @api.endpoint("/api/v1/auth/status")
    def status(conn, hid, form):
        """How this company signs in (Settings › Account). With id_token (Play Games): `match`, whether
        that is the Google account of this company."""
        row = conn.execute("SELECT email, subject FROM auth_identities WHERE hid=? AND provider='google'", (hid,)).fetchone()
        pw = conn.execute("SELECT 1 FROM player_auth WHERE hid=?", (hid,)).fetchone() is not None
        apple = conn.execute("SELECT email FROM auth_identities WHERE hid=? AND provider='apple'", (hid,)).fetchone()
        out = {"err": 0, "google": row is not None, "email": (row[0] or "") if row else "", "password": pw,
               "googleAvailable": bool(google_client_ids()), "apple": apple is not None,
               "appleEmail": (apple[0] or "") if apple else ""}
        token = (form.get("id_token") or "").strip()
        if token:
            out["match"] = row is not None and str(verify_google(token)["sub"]) == row[1]
        return out

    @api.endpoint("/api/v1/auth/google/link")
    def google_link(conn, hid, form):
        """A signed-in password company links its Google account (owner 2026-10-25): id_token plus the
        current password; the password is then removed and the company signs in with Google."""
        platform, verdict = store_proof.check(conn, form)
        claims = verify_google((form.get("id_token") or "").strip())
        sub = str(claims["sub"])
        email = (claims.get("email") or "").lower() if claims.get("email_verified") else None
        name = conn.execute("SELECT company_name FROM players WHERE hID=?", (hid,)).fetchone()
        with econ.tx(conn):
            if conn.execute("SELECT 1 FROM auth_identities WHERE provider='google' AND subject=?", (sub,)).fetchone()                     and not conn.execute("SELECT 1 FROM auth_identities WHERE provider='google' AND subject=? AND hid=?",
                                         (sub, hid)).fetchone():
                raise econ.GameError("google_taken", "This Google account already has a company", key="this_google_account_already_has_a_company")
            if not _has_method(conn, hid):                # the first link: the password is checked, then removed
                if h.check_password_login(conn, name[0] if name else "", form.get("password") or "") != hid:
                    raise econ.GameError("wrong_password", "Wrong password.", key="wrong_password")
                h.remove_password(conn, hid)              # Google only from now on
            # a company that already has a Google account changes to the new one (e.g. a new address)
            conn.execute("DELETE FROM auth_identities WHERE provider='google' AND hid=?", (hid,))
            conn.execute("INSERT INTO auth_identities(provider, subject, hid, email, created_at) "
                         "VALUES('google',?,?,?,?)", (sub, hid, email, econ.utcnow_iso()))
        store_proof.keep(conn, hid, platform, verdict)
        return {"err": 0, "google": True, "email": email or ""}

    @api.endpoint("/api/v1/auth/google/delete", auth=False)
    def google_delete(conn, hid, form):
        """The website's account-deletion page: Google sign-in, then the same deletion as in the app."""
        claims = verify_google((form.get("id_token") or "").strip())
        row = conn.execute("SELECT hid FROM auth_identities WHERE provider='google' AND subject=?",
                           (str(claims["sub"]),)).fetchone()
        if not row:
            raise econ.GameError("no_account", "No OpenRes company uses this Google account", key="no_openres_company_uses_this_google_account")
        return h.delete_account(conn, row[0])


# ── Sign in with Apple (owner 2026-11-11) ───────────────────────────────────────────────────────
# The app sends the identity token Apple gave it. Apple signs it with RS256; its public keys are published as
# JWKs. We check the signature with the same pure-Python RSA code Google's login uses (no new dependency), then
# the issuer, the audience (our bundle ID), and the expiry. Same flow as Google: a known Apple account signs in;
# a new one names a company or links an existing one once.
APPLE_KEYS_URL = "https://appleid.apple.com/auth/keys"
APPLE_ISS = "https://appleid.apple.com"
APPLE_AUDIENCES = [a.strip() for a in os.environ.get("APPLE_BUNDLE_IDS", "resources.vrabac.eu").split(",") if a.strip()]
_apple_cache = {"at": 0.0, "keys": {}}


def _apple_keys() -> dict:
    """kid -> (n, e) of Apple's current signing keys (cached an hour)."""
    if time.time() - _apple_cache["at"] > 3600 or not _apple_cache["keys"]:
        import httpx
        data = httpx.get(APPLE_KEYS_URL, timeout=10).json()
        _apple_cache["keys"] = {k["kid"]: (k["n"], k["e"]) for k in data.get("keys", []) if k.get("kty") == "RSA"}
        _apple_cache["at"] = time.time()
    return _apple_cache["keys"]


def _b64u(text: str) -> bytes:
    import base64
    return base64.urlsafe_b64decode(text + "=" * (-len(text) % 4))


def verify_apple(token: str) -> dict:
    """The verified claims of an Apple identity token, or GameError."""
    import json
    import rsa
    bad = econ.GameError("bad_token", "Sign in with Apple failed. Please try again.", key="sign_in_with_apple_failed_please_try_again")
    try:
        head_b, body_b, sig_b = token.split(".")
        header = json.loads(_b64u(head_b))
        claims = json.loads(_b64u(body_b))
        if header.get("alg") != "RS256":
            raise bad
        n, e = _apple_keys()[header["kid"]]
        pub = rsa.PublicKey(int.from_bytes(_b64u(n), "big"), int.from_bytes(_b64u(e), "big"))
        rsa.verify((head_b + "." + body_b).encode(), _b64u(sig_b), pub)
    except Exception as ex:
        print(f"apple token rejected: {type(ex).__name__}", flush=True)
        raise bad
    now = time.time()
    if claims.get("iss") != APPLE_ISS or claims.get("aud") not in APPLE_AUDIENCES or not claims.get("sub"):
        raise bad
    if float(claims.get("exp", 0)) < now - 300 or float(claims.get("iat", now + 3600)) > now + 300:
        raise bad
    return claims


def _has_method(conn, hid) -> bool:
    """Does this company already sign in with a linked account (so a password is no longer needed)?"""
    return conn.execute("SELECT 1 FROM auth_identities WHERE hid=?", (hid,)).fetchone() is not None


def install_apple(api) -> None:
    h = api.h

    @api.endpoint("/api/v1/auth/apple", auth=False)
    def apple(conn, hid, form):
        """id_token from Sign in with Apple; for an unknown Apple account either `name` (new company) or
        `link_name` + `link_password` (an existing password company, once). Same answers as /auth/google."""
        platform, verdict = store_proof.check(conn, form, ios_only=True)
        claims = verify_apple((form.get("id_token") or "").strip())
        sub = str(claims["sub"])
        email = (claims.get("email") or "").lower() or None
        with econ.tx(conn):
            row = conn.execute("SELECT hid FROM auth_identities WHERE provider='apple' AND subject=?", (sub,)).fetchone()
            hid2, created = (row[0] if row else None), False
            if not hid2:
                link_name = (form.get("link_name") or "").strip()
                name = (form.get("name") or "").strip()
                if link_name:
                    hid2 = h.check_password_login(conn, link_name, form.get("link_password") or "")
                    if conn.execute("SELECT 1 FROM auth_identities WHERE hid=?", (hid2,)).fetchone():
                        raise econ.GameError("already_linked", "This company already signs in with another account", key="this_company_already_signs_in_with_another_account")
                    h.remove_password(conn, hid2)
                elif name:
                    hid2 = h.create_company(conn, name)
                    created = True
                else:
                    raise econ.GameError("need_name", "Choose a name for your company", key="choose_a_name_for_your_company")
                conn.execute("INSERT INTO auth_identities(provider, subject, hid, email, created_at) "
                             "VALUES('apple',?,?,?,?)", (sub, hid2, email, econ.utcnow_iso()))
            ban = h.is_banned(hid2)
            if ban:
                from . import moderation
                raise econ.GameError("banned", moderation.ban_text(ban), **moderation.ban_fields(ban))
            conn.execute("UPDATE players SET delete_at=NULL WHERE hID=?", (hid2,))
            p = conn.execute("SELECT company_name FROM players WHERE hID=?", (hid2,)).fetchone()
        store_proof.keep(conn, hid2, platform, verdict)
        return {"err": 0, "hID": hid2, "sid": h.make_sid(hid2), "created": created, "name": p[0] if p else ""}

    @api.endpoint("/api/v1/appattest/challenge", auth=False)
    def appattest_challenge(conn, hid, form):
        """A challenge for App Attest (iPhone): used once, valid 5 minutes (owner 2026-11-14)."""
        return {"err": 0, "challenge": app_attest.issue_challenge(conn, time.time())}

    @api.endpoint("/api/v1/appattest/attest")
    def appattest_attest(conn, hid, form):
        """The app's attestation of its device key, for the signed-in company. The key is kept for the checks
        that follow (assertions)."""
        app_id = os.environ.get("APP_ATTEST_APP_ID", "").strip()
        if not app_id:
            raise econ.GameError("app_attest_off", "App Attest is not set up on this server.", key="app_attest_off")
        challenge = app_attest.take_challenge(conn, (form.get("challenge") or "").strip(), time.time())
        if challenge is None:
            raise econ.GameError("bad_challenge", "Try again", key="try_again")
        key_id = (form.get("key_id") or "").strip()
        try:
            att = base64.b64decode((form.get("attestation") or "").strip())
            production = os.environ.get("APP_ATTEST_PRODUCTION", "on").strip().lower() != "off"
            point = app_attest.verify_attestation(att, challenge, key_id, app_id, production)
        except Exception:
            raise econ.GameError("attest_failed", "This copy of the app could not be verified.",
                                 key="app_attest_failed")
        with econ.tx(conn):
            app_attest.store_key(conn, hid, key_id, point, econ.utcnow_iso())
        return {"err": 0}

    @api.endpoint("/api/v1/auth/unlink")
    def unlink(conn, hid, form):
        """Removes one linked sign-in (google | apple). Only while another way to sign in remains: another
        linked account, or a password (owner 2026-11-11). Relinking afterwards is allowed."""
        provider = (form.get("provider") or "").strip()
        if provider not in ("google", "apple"):
            raise econ.GameError("bad_input", "Unknown sign-in method", key="unknown_sign_in_method")
        with econ.tx(conn):
            rows = conn.execute("SELECT provider FROM auth_identities WHERE hid=?", (hid,)).fetchall()
            if provider not in [r[0] for r in rows]:
                raise econ.GameError("not_linked", "This sign-in is not linked to your company", key="this_sign_in_is_not_linked_to_your_company")
            has_password = conn.execute("SELECT 1 FROM player_auth WHERE hid=?", (hid,)).fetchone() is not None
            if len(rows) - 1 + (1 if has_password else 0) < 1:
                raise econ.GameError("last_method", "Link another sign-in first; this is the only way in to your company.", key="link_another_sign_in_first_this_is_the_only_way_in_to_your_c")
            conn.execute("DELETE FROM auth_identities WHERE hid=? AND provider=?", (hid, provider))
        return {"err": 0, "unlinked": provider}

    @api.endpoint("/api/v1/auth/apple/link")
    def apple_link(conn, hid, form):
        """A signed-in password company links its Apple account (same rule as Google: the password goes)."""
        platform, verdict = store_proof.check(conn, form, ios_only=True)
        claims = verify_apple((form.get("id_token") or "").strip())
        sub = str(claims["sub"])
        name = conn.execute("SELECT company_name FROM players WHERE hID=?", (hid,)).fetchone()
        with econ.tx(conn):
            if conn.execute("SELECT 1 FROM auth_identities WHERE provider='apple' AND subject=?", (sub,)).fetchone()                     and not conn.execute("SELECT 1 FROM auth_identities WHERE provider='apple' AND subject=? AND hid=?",
                                         (sub, hid)).fetchone():
                raise econ.GameError("apple_taken", "This Apple account already has a company", key="this_apple_account_already_has_a_company")
            if not _has_method(conn, hid):                # the first link: the password is checked, then removed
                if h.check_password_login(conn, name[0] if name else "", form.get("password") or "") != hid:
                    raise econ.GameError("wrong_password", "Wrong password.", key="wrong_password")
                h.remove_password(conn, hid)
            # a company that already has an Apple account changes to the new one
            conn.execute("DELETE FROM auth_identities WHERE provider='apple' AND hid=?", (hid,))
            conn.execute("INSERT INTO auth_identities(provider, subject, hid, email, created_at) "
                         "VALUES('apple',?,?,?,?)", (sub, hid, (claims.get("email") or "").lower() or None, econ.utcnow_iso()))
        store_proof.keep(conn, hid, platform, verdict)
        return {"err": 0, "apple": True}
