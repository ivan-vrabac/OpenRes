"""Apple App Attest (iPhone): proves that a sign-in comes from a genuine copy of the app on a real iPhone.

Attestation (once per device key): the app creates a key with DCAppAttestService, the server gives a challenge,
the app attests the key over SHA-256(challenge). The check here: the certificate chain leads to Apple's App
Attestation root, the nonce in the leaf certificate matches the authenticator data and the challenge, the key ID is
the hash of the leaf's public key, the app ID (Team ID + bundle ID) and the environment match, and the counter is 0.

The CBOR parsing covers only what the attestation object uses (maps, arrays, byte and text strings, integers).
"""
from __future__ import annotations

import hashlib
import os
import sqlite3
import struct

from cryptography import x509
from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.x509.oid import ObjectIdentifier

NONCE_OID = ObjectIdentifier("1.2.840.113635.100.8.2")
# Apple's App Attestation root certificate (public; https://www.apple.com/certificateauthority/Apple_App_Attestation_Root_CA.pem)
ROOT_PEM_TEXT = """-----BEGIN CERTIFICATE-----
MIICITCCAaegAwIBAgIQC/O+DvHN0uD7jG5yH2IXmDAKBggqhkjOPQQDAzBSMSYw
JAYDVQQDDB1BcHBsZSBBcHAgQXR0ZXN0YXRpb24gUm9vdCBDQTETMBEGA1UECgwK
QXBwbGUgSW5jLjETMBEGA1UECAwKQ2FsaWZvcm5pYTAeFw0yMDAzMTgxODMyNTNa
Fw00NTAzMTUwMDAwMDBaMFIxJjAkBgNVBAMMHUFwcGxlIEFwcCBBdHRlc3RhdGlv
biBSb290IENBMRMwEQYDVQQKDApBcHBsZSBJbmMuMRMwEQYDVQQIDApDYWxpZm9y
bmlhMHYwEAYHKoZIzj0CAQYFK4EEACIDYgAERTHhmLW07ATaFQIEVwTtT4dyctdh
NbJhFs/Ii2FdCgAHGbpphY3+d8qjuDngIN3WVhQUBHAoMeQ/cLiP1sOUtgjqK9au
Yen1mMEvRq9Sk3Jm5X8U62H+xTD3FE9TgS41o0IwQDAPBgNVHRMBAf8EBTADAQH/
MB0GA1UdDgQWBBSskRBTM72+aEH/pwyp5frq5eWKoTAOBgNVHQ8BAf8EBAMCAQYw
CgYIKoZIzj0EAwMDaAAwZQIwQgFGnByvsiVbpTKwSga0kP0e8EeDS4+sQmTvb7vn
53O5+FRXgeLhpJ06ysC5PrOyAjEAp5U4xDgEgllF7En3VcE3iexZZtKeYnpqtijV
oyFraWVIyd/dganmrduC1bmTBGwD
-----END CERTIFICATE-----
"""
AAGUID_PROD = b"appattest" + b"\x00" * 7
AAGUID_DEV = b"appattestdevelop"


class AttestError(Exception):
    pass


# ── minimal CBOR ────────────────────────────────────────────────────────────────────────────

def _cbor(data: bytes, pos: int = 0):
    if pos >= len(data):
        raise AttestError("cbor: short")
    first = data[pos]
    major, info = first >> 5, first & 0x1F
    pos += 1
    if info < 24:
        n = info
    elif info in (24, 25, 26, 27):
        size = {24: 1, 25: 2, 26: 4, 27: 8}[info]
        n = int.from_bytes(data[pos:pos + size], "big")
        pos += size
    else:
        raise AttestError("cbor: unsupported length")
    if major == 0:                       # unsigned int
        return n, pos
    if major == 1:                       # negative int
        return -1 - n, pos
    if major in (2, 3):                  # byte / text string
        raw = data[pos:pos + n]
        if len(raw) != n:
            raise AttestError("cbor: short string")
        return (raw if major == 2 else raw.decode("utf-8")), pos + n
    if major == 4:                       # array
        out = []
        for _ in range(n):
            v, pos = _cbor(data, pos)
            out.append(v)
        return out, pos
    if major == 5:                      # map
        out = {}
        for _ in range(n):
            k, pos = _cbor(data, pos)
            v, pos = _cbor(data, pos)
            out[k] = v
        return out, pos
    raise AttestError("cbor: unsupported type")


def cbor_loads(data: bytes):
    value, end = _cbor(data, 0)
    if end != len(data):
        raise AttestError("cbor: trailing bytes")
    return value


# ── the checks ──────────────────────────────────────────────────────────────────────────────

def _chain_ok(leaf: x509.Certificate, intermediate: x509.Certificate, roots: list[x509.Certificate]) -> bool:
    """leaf signed by intermediate, intermediate signed by one of the roots (ECDSA, P-256 or P-384)."""
    def signed_by(cert, issuer):
        try:
            issuer.public_key().verify(cert.signature, cert.tbs_certificate_bytes, ec.ECDSA(cert.signature_hash_algorithm))
            return True
        except Exception:
            return False
    if not signed_by(leaf, intermediate):
        return False
    return any(signed_by(intermediate, root) for root in roots)


def _nonce_in(leaf: x509.Certificate) -> bytes:
    raw = leaf.extensions.get_extension_for_oid(NONCE_OID).value.value
    if len(raw) < 32:
        raise AttestError("nonce extension too short")
    return raw[-32:]


def root_certificates() -> list[x509.Certificate]:
    return [x509.load_pem_x509_certificate(ROOT_PEM_TEXT.encode())]


def verify_attestation(att_obj: bytes, challenge: bytes, key_id: str, app_id: str, production: bool,
                       roots: list[x509.Certificate] | None = None) -> bytes:
    """Checks one attestation. Returns the device key's public point (the stored key for later assertions).
    Raises AttestError with a short reason when a check fails."""
    doc = cbor_loads(att_obj)
    if not isinstance(doc, dict) or doc.get("fmt") != "apple-appattest":
        raise AttestError("format")
    stmt, auth = doc.get("attStmt") or {}, doc.get("authData")
    chain = stmt.get("x5c") or []
    if not isinstance(auth, bytes) or len(chain) != 2:
        raise AttestError("statement")
    leaf = x509.load_der_x509_certificate(chain[0])
    inter = x509.load_der_x509_certificate(chain[1])
    if not _chain_ok(leaf, inter, roots if roots is not None else root_certificates()):
        raise AttestError("chain")
    client_hash = hashlib.sha256(challenge).digest()
    if _nonce_in(leaf) != hashlib.sha256(auth + client_hash).digest():
        raise AttestError("nonce")
    point = leaf.public_key().public_bytes(
        serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
    if hashlib.sha256(point).digest() != _b64url_to_bytes(key_id):
        raise AttestError("key id")
    if auth[:32] != hashlib.sha256(app_id.encode()).digest():
        raise AttestError("app id")
    if struct.unpack(">I", auth[33:37])[0] != 0:
        raise AttestError("counter")
    aaguid = auth[37:53]
    if aaguid != (AAGUID_PROD if production else AAGUID_DEV):
        raise AttestError("environment")
    cred_len = struct.unpack(">H", auth[53:55])[0]
    if auth[55:55 + cred_len] != _b64url_to_bytes(key_id):
        raise AttestError("credential")
    return point


def verify_assertion(assertion: bytes, client_data: bytes, point: bytes, app_id: str, last_counter: int) -> int:
    """Checks one assertion from a request (the device key signs the request's data). Returns the new counter.
    The counter must go up, so a copied request can't be sent again. Raises AttestError on any failure."""
    doc = cbor_loads(assertion)
    if not isinstance(doc, dict):
        raise AttestError("assertion")
    sig, auth = doc.get("signature"), doc.get("authenticatorData")
    if not isinstance(sig, bytes) or not isinstance(auth, bytes) or len(auth) < 37:
        raise AttestError("assertion")
    if auth[:32] != hashlib.sha256(app_id.encode()).digest():
        raise AttestError("app id")
    counter = struct.unpack(">I", auth[33:37])[0]
    key = ec.EllipticCurvePublicKey.from_encoded_point(ec.SECP256R1(), point)
    try:
        # Apple signs the nonce: SHA-256 of authenticatorData and the client data hash (found by the probe, 2026-11-14)
        nonce = hashlib.sha256(auth + hashlib.sha256(client_data).digest()).digest()
        key.verify(sig, nonce, ec.ECDSA(hashes.SHA256()))
    except Exception:
        raise AttestError("signature")
    return counter


def _b64url_to_bytes(s: str) -> bytes:
    import base64
    s = s.strip()
    return base64.urlsafe_b64decode(s + "=" * (-len(s) % 4))


def new_challenge() -> bytes:
    return os.urandom(32)


# ── storage and the two calls ───────────────────────────────────────────────────────────────

CHALLENGE_SECONDS = 300

SCHEMA = """
CREATE TABLE IF NOT EXISTS app_attest_challenges (
    challenge TEXT PRIMARY KEY,
    expires   REAL NOT NULL
);
CREATE TABLE IF NOT EXISTS app_attest_keys (
    key_id  TEXT PRIMARY KEY,
    hid     TEXT NOT NULL,
    point   BLOB NOT NULL,
    created TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS app_attest_keys_hid ON app_attest_keys(hid);
"""


def _ensure_counter(conn) -> None:
    cols = {r[1] for r in conn.execute("PRAGMA table_info(app_attest_keys)")}
    if "counter" not in cols:
        conn.execute("ALTER TABLE app_attest_keys ADD COLUMN counter INTEGER NOT NULL DEFAULT 0")


def keys_for_checks(conn, hid: str) -> list:
    """(key_id, point, counter) of every device key of the company."""
    ensure_schema(conn)
    _ensure_counter(conn)
    return conn.execute("SELECT key_id, point, counter FROM app_attest_keys WHERE hid=?", (hid,)).fetchall()


def set_counter(conn, key_id: str, counter: int) -> None:
    conn.execute("UPDATE app_attest_keys SET counter=? WHERE key_id=?", (counter, key_id))


def ensure_schema(conn) -> None:
    conn.executescript(SCHEMA)


def issue_challenge(conn, now: float) -> str:
    """A fresh single-use challenge (base64url). Old ones are dropped."""
    import base64
    ensure_schema(conn)
    conn.execute("DELETE FROM app_attest_challenges WHERE expires < ?", (now,))
    c = base64.urlsafe_b64encode(new_challenge()).decode().rstrip("=")
    conn.execute("INSERT INTO app_attest_challenges(challenge, expires) VALUES(?, ?)", (c, now + CHALLENGE_SECONDS))
    conn.commit()
    return c


def take_challenge(conn, c: str, now: float) -> bytes | None:
    """Uses the challenge once. Returns its bytes, or None when unknown or expired."""
    import base64
    ensure_schema(conn)
    row = conn.execute("SELECT expires FROM app_attest_challenges WHERE challenge=?", (c,)).fetchone()
    conn.execute("DELETE FROM app_attest_challenges WHERE challenge=?", (c,))
    conn.commit()
    if not row or row[0] < now:
        return None
    return base64.urlsafe_b64decode(c + "=" * (-len(c) % 4))


def store_key(conn, hid: str, key_id: str, point: bytes, created: str) -> None:
    ensure_schema(conn)
    conn.execute("INSERT OR REPLACE INTO app_attest_keys(key_id, hid, point, created) VALUES(?,?,?,?)",
                 (key_id, hid, point, created))


def keys_of(conn, hid: str) -> list:
    ensure_schema(conn)
    return conn.execute("SELECT key_id FROM app_attest_keys WHERE hid=?", (hid,)).fetchall()


# ── a signed request ────────────────────────────────────────────────────────────────────────

def request_data(path: str, form: dict) -> bytes:
    """What the phone signs for a request: the path and the request's fields, in a fixed order (the same on both
    sides). The signature fields themselves are not part of it."""
    keys = sorted(k for k in form if k not in ("assertion", "assertion_key", "assertion_digest"))
    return (path + "\n" + "&".join(f"{k}={form[k]}" for k in keys)).encode()


def check_request(conn, hid: str, path: str, form: dict, app_id: str) -> bool:
    """True when the request carries a valid signature of one of the company's device keys (and its counter goes up).
    Returns False when the signature is missing or wrong; the caller decides whether that refuses the request."""
    import logging
    log = logging.getLogger("appattest")
    key_id = form.get("assertion_key", "")
    keys = {k: (point, counter) for k, point, counter in keys_for_checks(conn, hid)}
    if key_id not in keys:
        log.warning("no such device key for this company (keys: %d)", len(keys))
        return False
    point, counter = keys[key_id]
    digest = form.get("assertion_digest", "")
    if digest and digest != hashlib.sha256(request_data(path, form)).hexdigest():
        log.warning("signed text differs: the phone signed other text than the server reads (%s)", path)
    try:
        import base64
        assertion = base64.b64decode(form.get("assertion", ""))
        new_counter = verify_assertion(assertion, request_data(path, form), point, app_id, 0)
    except (AttestError, ValueError, TypeError) as e:
        fingerprint = "none" if not digest else ("same" if digest == hashlib.sha256(request_data(path, form)).hexdigest() else "different")
        log.warning("refused: %s (counter %s, fingerprint %s) %s", e, counter, fingerprint, path)
        return False
    return _accept_counter(conn, key_id, new_counter)



# ── the session tie (owner 2026-11-14) ──────────────────────────────────────────────────────

OPEN_PATHS = ("/api/v1/auth/", "/api/v1/appattest/", "/api/v1/legal", "/api/v1/contact")


def unsigned_refused(conn, hid: str, path: str, form: dict) -> bool:
    """True when a company with an attested iPhone key sends a game request without a signature: its session
    alone is not enough. The sign-in, attestation, legal and contact paths stay open."""
    if any(path.startswith(p) for p in OPEN_PATHS):
        return False
    if "assertion" in form:
        return False
    try:
        import econ
        row = conn.execute("SELECT company_name FROM players WHERE hID=?", (hid,)).fetchone()
        if row and row[0] in econ.REVIEW_ACCOUNTS:      # the stores' reviewers are never locked out (owner 2026-11-14)
            return False
    except Exception:
        pass
    return bool(keys_for_checks(conn, hid))


# ── counters: requests can arrive out of order (the game sends several at once) ─────────────

WINDOW = 100          # a counter this far behind the newest one is too old


def _accept_counter(conn, key_id: str, counter: int) -> bool:
    """A counter is accepted once, and only when it is recent (within WINDOW of the newest). Requests may arrive
    in any order; a repeated counter (a copied request) is refused."""
    conn.execute("CREATE TABLE IF NOT EXISTS app_attest_seen (key_id TEXT NOT NULL, counter INTEGER NOT NULL, "
                 "PRIMARY KEY (key_id, counter))")
    row = conn.execute("SELECT counter FROM app_attest_keys WHERE key_id=?", (key_id,)).fetchone()
    newest = row[0] if row else 0
    if counter <= newest - WINDOW:
        return False
    try:
        conn.execute("INSERT INTO app_attest_seen(key_id, counter) VALUES(?, ?)", (key_id, counter))
    except sqlite3.IntegrityError:
        return False                                  # already used: a replay
    if counter > newest:
        set_counter(conn, key_id, counter)
    conn.execute("DELETE FROM app_attest_seen WHERE key_id=? AND counter <= ?", (key_id, max(newest, counter) - WINDOW))
    return True
