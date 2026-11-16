"""Store proof for signing in (owner 2026-11-11): only a copy from Google Play or the App Store may connect an account.

Sign-in and account linking (Google, Apple) ask for a proof that the app came from a store:
  Android  a Play Integrity token bound to a nonce from proof_nonce; it must show the app recognized by Play,
           the copy licensed to the account, and a real device. Sideloaded copies fail "PLAY_RECOGNIZED".
  iOS      the StoreKit AppTransaction of the install, signed by Apple: our bundle ID, environment Production,
           and a certificate chain that ends in Apple Root CA - G3 (pinned below). A copy run from Xcode or
           sideloaded has no such Production transaction.

Enforced by default. STORE_PROOF=off turns it off for a development server only; the production server must
never run with it off. Account deletion and the game itself are not affected.

  proof_nonce    a nonce for the next Play Integrity token (Android)
  check(form)    raises GameError unless the proof is good; returns the verdict kept for moderators
"""
from __future__ import annotations

import base64
import datetime
import hashlib
import json
import os
import secrets
import time

import econ

from . import integrity

NONCE_S = 300
APPLE_BUNDLE_IDS = [a.strip() for a in os.environ.get("APPLE_BUNDLE_IDS", "resources.vrabac.eu").split(",") if a.strip()]
# the sandbox and Xcode environments are for testing only (TestFlight, a build run from Xcode)
TEST_ENVIRONMENTS = {"Sandbox", "ProductionSandbox", "Xcode"}
# Apple Root CA - G3 (https://www.apple.com/certificateauthority/AppleRootCA-G3.cer), sha-256 63:34:3A:BF:...
APPLE_ROOT_G3_PEM = """-----BEGIN CERTIFICATE-----
MIICQzCCAcmgAwIBAgIILcX8iNLFS5UwCgYIKoZIzj0EAwMwZzEbMBkGA1UEAwwS
QXBwbGUgUm9vdCBDQSAtIEczMSYwJAYDVQQLDB1BcHBsZSBDZXJ0aWZpY2F0aW9u
IEF1dGhvcml0eTETMBEGA1UECgwKQXBwbGUgSW5jLjELMAkGA1UEBhMCVVMwHhcN
MTQwNDMwMTgxOTA2WhcNMzkwNDMwMTgxOTA2WjBnMRswGQYDVQQDDBJBcHBsZSBS
b290IENBIC0gRzMxJjAkBgNVBAsMHUFwcGxlIENlcnRpZmljYXRpb24gQXV0aG9y
aXR5MRMwEQYDVQQKDApBcHBsZSBJbmMuMQswCQYDVQQGEwJVUzB2MBAGByqGSM49
AgEGBSuBBAAiA2IABJjpLz1AcqTtkyJygRMc3RCV8cWjTnHcFBbZDuWmBSp3ZHtf
TjjTuxxEtX/1H7YyYl3J6YRbTzBPEVoA/VhYDKX1DyxNB0cTddqXl5dvMVztK517
IDvYuVTZXpmkOlEKMaNCMEAwHQYDVR0OBBYEFLuw3qFYM4iapIqZ3r6966/ayySr
MA8GA1UdEwEB/wQFMAMBAf8wDgYDVR0PAQH/BAQDAgEGMAoGCCqGSM49BAMDA2gA
MGUCMQCD6cHEFl4aXTQY2e3v9GwOAEZLuN+yRhHFD/3meoyhpmvOwgPUnPWTxnS4
at+qIxUCMG1mihDK1A3UT82NQz60imOlM27jbdoXt2QfyFMm+YhidDkLF1vLUagM
6BgD56KyKA==
-----END CERTIFICATE-----
"""
APPLE_ROOT_G3_SHA256 = "63343abfb89a6a03ebb57e9b3f5fa7be7c4f5c756f3017b3a8c488c3653e9179"  # the pinned fingerprint

def enforcing() -> bool:
    return os.environ.get("STORE_PROOF", "on").strip().lower() != "off"


def android_enforced() -> bool:
    """STORE_PROOF_ANDROID=on once the Play build with the proof is out (the released 0.5.5 sends none)."""
    return enforcing() and os.environ.get("STORE_PROOF_ANDROID", "off").strip().lower() == "on"


def ios_enforced() -> bool:
    """TEMPORARY (owner 2026-11-11): iPhone connections are accepted without the App Store proof while the iOS
    screens are being tested. Set STORE_PROOF_IOS=on to enforce it; then delete this switch."""
    return enforcing() and os.environ.get("STORE_PROOF_IOS", "off").strip().lower() == "on"


def testing_allowed() -> bool:
    """Sandbox/Xcode Apple environments count (TestFlight, a build from Xcode). Only on a development server."""
    return os.environ.get("STORE_PROOF_TESTING", "0") == "1"


def init_schema(conn) -> None:
    conn.executescript("""
        CREATE TABLE IF NOT EXISTS store_nonces (
            nonce       TEXT PRIMARY KEY,
            until       REAL NOT NULL
        );
        CREATE TABLE IF NOT EXISTS store_proofs (
            hid         TEXT NOT NULL,                  -- the company the proof was used for
            platform    TEXT NOT NULL,                  -- android | ios
            verdict     TEXT NOT NULL,                  -- JSON of what the store said
            checked_at  TEXT NOT NULL,
            PRIMARY KEY(hid, platform)
        );
    """)


def new_nonce(conn) -> str:
    nonce = secrets.token_urlsafe(32)
    now = time.time()
    with econ.tx(conn):
        conn.execute("DELETE FROM store_nonces WHERE until < ?", (now,))
        conn.execute("INSERT INTO store_nonces(nonce, until) VALUES(?,?)", (nonce, now + NONCE_S))
    return nonce


def _take_nonce(conn, nonce: str) -> bool:
    """One use: True when the nonce was issued and is still fresh."""
    with econ.tx(conn):
        cur = conn.execute("DELETE FROM store_nonces WHERE nonce=? AND until >= ?", (nonce, time.time()))
        return cur.rowcount == 1


def _b64u(text: str) -> bytes:
    return base64.urlsafe_b64decode(text + "=" * (-len(text) % 4))


_REFUSAL_KEYS = {
    "Sign-in needs the OpenRes app from Google Play on a real device.": "sign_in_needs_play_device",
    "Sign-in needs the OpenRes app from the App Store.": "sign_in_needs_app_store",
    "Sign-in needs the OpenRes app from Google Play or the App Store.": "sign_in_needs_play_or_app_store",
}


def _refuse(text: str) -> econ.GameError:
    return econ.GameError("not_store_app", text, key=_REFUSAL_KEYS.get(text, "not_store_app"))


def check_play(conn, token: str, nonce: str) -> dict:
    if not _take_nonce(conn, nonce):
        raise econ.GameError("bad_nonce", "Try again", key="try_again")
    if not integrity.configured():
        raise econ.GameError("store_unavailable", "Sign-in with Google is not available right now.", key="sign_in_with_google_is_not_available_right_now")
    try:
        payload = integrity.decode(token)
    except Exception:
        raise econ.GameError("store_unavailable", "Could not check the app with Google Play. Try again later.", key="could_not_check_the_app_with_google_play_try_again_later")
    problems, verdict = integrity.evaluate(payload, nonce, time.time() * 1000)
    if problems:
        print(f"store proof (android) refused: {', '.join(problems)}", flush=True)
        raise _refuse("Sign-in needs the OpenRes app from Google Play on a real device.")
    return verdict


def _der():
    from cryptography.hazmat.primitives.serialization import Encoding
    return Encoding.DER


def _verify_chain(x5c: list) -> object:
    """The leaf certificate of an Apple-signed JWS, after checking it chains to the pinned Apple root."""
    from cryptography import x509
    from cryptography.hazmat.primitives import hashes
    from cryptography.hazmat.primitives.asymmetric import ec
    chain = [x509.load_der_x509_certificate(base64.b64decode(c)) for c in x5c]
    root = x509.load_pem_x509_certificate(APPLE_ROOT_G3_PEM.encode())
    if hashlib.sha256(root.public_bytes(_der())).hexdigest() != APPLE_ROOT_G3_SHA256:
        raise RuntimeError("pinned root changed")
    if chain and chain[-1].public_bytes(_der()) == root.public_bytes(_der()):
        chain = chain[:-1]
    chain.append(root)
    now = datetime.datetime.now(datetime.timezone.utc)
    for child, parent in zip(chain, chain[1:]):
        if not (child.not_valid_before_utc <= now <= child.not_valid_after_utc):
            raise RuntimeError("certificate not valid now")
        parent.public_key().verify(child.signature, child.tbs_certificate_bytes,
                                   ec.ECDSA(child.signature_hash_algorithm))
    return chain[0]


def verify_app_transaction(jws: str) -> dict:
    """The signed AppTransaction claims (bundle, environment), or raises ValueError."""
    from cryptography.hazmat.primitives import hashes
    from cryptography.hazmat.primitives.asymmetric import ec
    from cryptography.hazmat.primitives.asymmetric.utils import encode_dss_signature
    head_b, body_b, sig_b = jws.split(".")
    header = json.loads(_b64u(head_b))
    if header.get("alg") != "ES256" or not header.get("x5c"):
        raise ValueError("header")
    leaf = _verify_chain(header["x5c"])
    raw = _b64u(sig_b)
    if len(raw) != 64:
        raise ValueError("signature size")
    der = encode_dss_signature(int.from_bytes(raw[:32], "big"), int.from_bytes(raw[32:], "big"))
    leaf.public_key().verify(der, (head_b + "." + body_b).encode(), ec.ECDSA(hashes.SHA256()))
    return json.loads(_b64u(body_b))


def check_apple(conn, jws: str) -> dict:
    try:
        claims = verify_app_transaction(jws)
    except Exception as ex:
        print(f"store proof (ios) rejected: {type(ex).__name__}", flush=True)
        raise _refuse("Sign-in needs the OpenRes app from the App Store.")
    # Apple names the install's environment "environment" in some transactions and "receiptType" in others
    # (a TestFlight install reports ProductionSandbox); the value is read from whichever is there
    env = claims.get("environment") or claims.get("receiptType")
    if claims.get("bundleId") not in APPLE_BUNDLE_IDS:
        print(f"store proof (ios) bundle {claims.get('bundleId')!r} refused", flush=True)
        raise _refuse("Sign-in needs the OpenRes app from the App Store.")
    if env != "Production" and not (env in TEST_ENVIRONMENTS and testing_allowed()):
        print(f"store proof (ios) environment {env!r} refused; version {claims.get('applicationVersion')!r}, "
              f"first version {claims.get('originalApplicationVersion')!r}; claims: {sorted(claims)}", flush=True)
        raise _refuse("Sign-in needs the OpenRes app from the App Store.")
    print(f"store proof (ios) accepted: environment {env!r}, version {claims.get('applicationVersion')!r}", flush=True)
    return {"environment": env, "bundleId": claims.get("bundleId"), "appVersion": claims.get("applicationVersion")}


def check(conn, form, ios_only: bool = False) -> tuple[str, dict]:
    """(platform, verdict) of the proof sent with a sign-in, or GameError. Raises when the proof is missing.
    ios_only: the Sign in with Apple endpoints (iPhone only). With the iOS check on, a request without an
    iOS proof is refused there, so a phone whose StoreKit call failed cannot skip the check (owner 2026-11-14)."""
    platform = (form.get("proof_platform") or "").strip()
    proof = (form.get("proof") or "").strip()
    if ios_only and ios_enforced() and platform != "ios":
        print(f"store proof (ios) refused: Apple sign-in without an iPhone proof (platform {platform!r})", flush=True)
        raise _refuse("Sign-in needs the OpenRes app from the App Store.")
    if platform == "android":
        if not android_enforced():
            return platform, {"verified": False, "note": "Android proof not enforced yet"}
        if not proof:
            raise _refuse("Sign-in needs the OpenRes app from Google Play on a real device.")
        return platform, check_play(conn, proof, (form.get("proof_nonce") or "").strip())
    if platform == "ios":
        if not ios_enforced():
            return platform, {"verified": False, "note": "iOS proof not enforced yet"}
        if not proof:
            why = (form.get("proof_error") or "").strip()[:300]     # newer iPhone builds say why (owner 2026-11-16)
            print(f"store proof (ios) refused: the app sent no proof (its StoreKit call failed or gave nothing); "
                  f"reason from the app: {why!r}", flush=True)
            raise _refuse("Sign-in needs the OpenRes app from the App Store.")
        return platform, check_apple(conn, proof)
    # no proof at all (the released Android build, which sends none): refused only once Android is enforced.
    # An iPhone build always sends proof_platform=ios, so the iOS switch never needs to refuse here (owner 2026-11-12:
    # with STORE_PROOF_IOS on, every Android sign-in without a proof was refused with the store message).
    if android_enforced():
        print("store proof refused: the app sent no proof and no platform", flush=True)
        raise _refuse("Sign-in needs the OpenRes app from Google Play or the App Store.")
    return "off", {}


def keep(conn, hid: str, platform: str, verdict: dict) -> None:
    """What the store said, for the moderators (per company and platform)."""
    if platform not in ("android", "ios"):
        return
    with econ.tx(conn):
        conn.execute("INSERT INTO store_proofs(hid, platform, verdict, checked_at) VALUES(?,?,?,?) "
                     "ON CONFLICT(hid, platform) DO UPDATE SET verdict=excluded.verdict, checked_at=excluded.checked_at",
                     (hid, platform, json.dumps(verdict), econ.utcnow_iso()))


def install(api) -> None:
    with api.h.get_db() as conn:
        init_schema(conn)
        conn.commit()

    @api.endpoint("/api/v1/auth/proof_nonce", auth=False)
    def proof_nonce(conn, hid, form):
        """A nonce for the Play Integrity token the app sends with its next sign-in."""
        return {"err": 0, "nonce": new_nonce(conn)}
