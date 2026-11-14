"""App Attest checks, with a made-up Apple-shaped chain (the real root is checked in production)."""
import base64
import datetime
import hashlib
import struct

import pytest
from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.x509.oid import NameOID

from systems import app_attest as aa

APP = "ABCDE12345.com.example.openres"


def _cbor_bytes(b):
    n = len(b)
    if n < 24:
        head = bytes([0x40 | n])
    elif n < 256:
        head = bytes([0x58, n])
    else:
        head = bytes([0x59]) + n.to_bytes(2, "big")
    return head + b


def _cbor_text(s):
    b = s.encode()
    return bytes([0x60 | len(b)]) + b


def _cbor_map(items):
    out = bytes([0xA0 | len(items)])
    for k, v in items:
        out += k + v
    return out


def _cert(subject, key, issuer_name, issuer_key, extensions=()):
    now = datetime.datetime(2026, 1, 1, tzinfo=datetime.timezone.utc)
    b = (x509.CertificateBuilder().subject_name(subject).issuer_name(issuer_name)
         .public_key(key.public_key()).serial_number(x509.random_serial_number())
         .not_valid_before(now).not_valid_after(now + datetime.timedelta(days=3650)))
    for ext in extensions:
        b = b.add_extension(ext, critical=False)
    return b.sign(issuer_key, hashes.SHA256())


def _chain(root_key=None):
    root_key = root_key or ec.generate_private_key(ec.SECP384R1())
    root_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "fake app attest root")])
    inter_key = ec.generate_private_key(ec.SECP256R1())
    inter_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "fake intermediate")])
    inter = _cert(inter_name, inter_key, root_name, root_key)
    leaf_key = ec.generate_private_key(ec.SECP256R1())
    leaf = _cert(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "fake leaf")]), leaf_key, inter_name, inter_key)
    return root_key, inter, inter_key, leaf_key, leaf


def _attestation(challenge, *, app=APP, counter=0, aaguid=aa.AAGUID_PROD, bad_chain=False, nonce_over=None):
    root_key, inter, inter_key, leaf_key, _ = _chain()
    point = leaf_key.public_key().public_bytes(serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
    key_id = hashlib.sha256(point).digest()
    key_id_b64 = base64.urlsafe_b64encode(key_id).decode().rstrip("=")
    auth = (hashlib.sha256(app.encode()).digest() + b"\x00" + struct.pack(">I", counter) + aaguid
            + struct.pack(">H", len(key_id)) + key_id)
    client_hash = hashlib.sha256(challenge).digest()
    nonce = hashlib.sha256(auth + client_hash).digest() if nonce_over is None else nonce_over
    nonce_ext = x509.UnrecognizedExtension(aa.NONCE_OID, b"\x30\x24\xa1\x22\x04\x20" + nonce)
    name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "fake leaf")])
    inter_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "fake intermediate")])
    if bad_chain:
        other = ec.generate_private_key(ec.SECP256R1())
        leaf = _cert(name, leaf_key, inter_name, other, [nonce_ext])
    else:
        leaf = _cert(name, leaf_key, inter_name, inter_key, [nonce_ext])
    stmt = _cbor_map([(_cbor_text("x5c"), bytes([0x82]) + _cbor_bytes(leaf.public_bytes(serialization.Encoding.DER))
                                       + _cbor_bytes(inter.public_bytes(serialization.Encoding.DER)))])
    doc = _cbor_map([(_cbor_text("fmt"), _cbor_text("apple-appattest")),
                     (_cbor_text("attStmt"), stmt),
                     (_cbor_text("authData"), _cbor_bytes(auth))])
    roots = [x509.load_pem_x509_certificate(aa.ROOT_PEM_TEXT.encode())]
    return doc, key_id_b64, point, root_key, roots


def _fake_roots(root_key):
    root_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "fake app attest root")])
    now = datetime.datetime(2026, 1, 1, tzinfo=datetime.timezone.utc)
    root = (x509.CertificateBuilder().subject_name(root_name).issuer_name(root_name)
            .public_key(root_key.public_key()).serial_number(1).not_valid_before(now)
            .not_valid_after(now + datetime.timedelta(days=3650)).sign(root_key, hashes.SHA256()))
    return [root]


def test_nonce_mismatch_is_refused():
    challenge = aa.new_challenge()
    doc, key_id, point, root_key, _ = _attestation(challenge, nonce_over=b"\x00" * 32)
    with pytest.raises(aa.AttestError):
        aa.verify_attestation(doc, challenge, key_id, APP, production=True, roots=_fake_roots(root_key))


def test_full_chain_accepted_with_test_root():
    challenge = aa.new_challenge()
    doc, key_id, point, root_key, _ = _attestation(challenge)
    got = aa.verify_attestation(doc, challenge, key_id, APP, production=True, roots=_fake_roots(root_key))
    assert got == point


@pytest.mark.parametrize("kwargs,reason", [
    ({"app": "XXXX.com.other"}, "app id"),
    ({"counter": 1}, "counter"),
    ({"aaguid": aa.AAGUID_DEV}, "environment"),
    ({"bad_chain": True}, "chain"),
])
def test_other_failures_are_refused(kwargs, reason):
    challenge = aa.new_challenge()
    doc, key_id, point, root_key, _ = _attestation(challenge, **kwargs)
    with pytest.raises(aa.AttestError) as e:
        aa.verify_attestation(doc, challenge, key_id, APP, production=True, roots=_fake_roots(root_key))
    assert str(e.value) == reason


def test_wrong_challenge_is_refused():
    doc, key_id, point, root_key, _ = _attestation(b"original")
    with pytest.raises(aa.AttestError):
        aa.verify_attestation(doc, b"other", key_id, APP, production=True, roots=_fake_roots(root_key))


def test_challenge_is_single_use_and_expires():
    import sqlite3
    c = sqlite3.connect(":memory:")
    now = 1_000_000.0
    token = aa.issue_challenge(c, now)
    assert aa.take_challenge(c, token, now + 1) is not None
    assert aa.take_challenge(c, token, now + 2) is None            # used once
    old = aa.issue_challenge(c, now)
    assert aa.take_challenge(c, old, now + aa.CHALLENGE_SECONDS + 1) is None   # expired


def _assertion(app=APP, counter=5, key=None, client_data=b"request", sign_with=None):
    key = key or ec.generate_private_key(ec.SECP256R1())
    auth = hashlib.sha256(app.encode()).digest() + b"\x01" + struct.pack(">I", counter)
    signer = sign_with or key
    nonce = hashlib.sha256(auth + hashlib.sha256(client_data).digest()).digest()
    sig = signer.sign(nonce, ec.ECDSA(hashes.SHA256()))
    doc = _cbor_map([(_cbor_text("signature"), _cbor_bytes(sig)), (_cbor_text("authenticatorData"), _cbor_bytes(auth))])
    point = key.public_key().public_bytes(serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
    return doc, point


def test_good_assertion_is_accepted_and_counts_up():
    doc, point = _assertion(counter=5)
    assert aa.verify_assertion(doc, b"request", point, APP, last_counter=4) == 5



def test_changed_request_is_refused():
    doc, point = _assertion(counter=6, client_data=b"original")
    with pytest.raises(aa.AttestError) as e:
        aa.verify_assertion(doc, b"tampered", point, APP, last_counter=0)
    assert str(e.value) == "signature"


def test_assertion_from_another_key_is_refused():
    other = ec.generate_private_key(ec.SECP256R1())
    doc, point = _assertion(counter=7, sign_with=other)
    with pytest.raises(aa.AttestError) as e:
        aa.verify_assertion(doc, b"request", point, APP, last_counter=0)
    assert str(e.value) == "signature"


def test_signed_request_is_checked_and_counted():
    import sqlite3
    conn = sqlite3.connect(":memory:")
    key = ec.generate_private_key(ec.SECP256R1())
    point = key.public_key().public_bytes(serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
    key_id = "KEYID"
    aa.store_key(conn, "h1", key_id, point, "2026-11-14")
    form = {"sid": "s", "item": "wheat"}
    data = aa.request_data("/api/v1/market/order", form)
    auth = hashlib.sha256(APP.encode()).digest() + b"\x01" + struct.pack(">I", 1)
    nonce = hashlib.sha256(auth + hashlib.sha256(data).digest()).digest()
    sig = key.sign(nonce, ec.ECDSA(hashes.SHA256()))
    doc = _cbor_map([(_cbor_text("signature"), _cbor_bytes(sig)), (_cbor_text("authenticatorData"), _cbor_bytes(auth))])
    signed = dict(form, assertion=base64.b64encode(doc).decode(), assertion_key=key_id)
    assert aa.check_request(conn, "h1", "/api/v1/market/order", signed, APP) is True
    assert aa.check_request(conn, "h1", "/api/v1/market/order", signed, APP) is False      # the same counter again
    tampered = dict(signed, item="gold")
    assert aa.check_request(conn, "h1", "/api/v1/market/order", tampered, APP) is False
    assert aa.check_request(conn, "h2", "/api/v1/market/order", signed, APP) is False      # another company


def test_unsigned_request_is_refused_only_for_a_company_with_a_device_key():
    import sqlite3
    conn = sqlite3.connect(":memory:")
    key = ec.generate_private_key(ec.SECP256R1())
    point = key.public_key().public_bytes(serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
    aa.store_key(conn, "with-key", "K", point, "2026-11-14")
    assert aa.unsigned_refused(conn, "with-key", "/api/v3/map", {"sid": "s"}) is True
    assert aa.unsigned_refused(conn, "with-key", "/api/v3/map", {"sid": "s", "assertion": "x"}) is False
    assert aa.unsigned_refused(conn, "no-key", "/api/v3/map", {"sid": "s"}) is False       # Android, or a new phone
    assert aa.unsigned_refused(conn, "with-key", "/api/v1/auth/apple", {"sid": "s"}) is False
    assert aa.unsigned_refused(conn, "with-key", "/api/v1/appattest/attest", {"sid": "s"}) is False


def test_out_of_order_requests_are_accepted_but_replays_refused():
    import sqlite3
    conn = sqlite3.connect(":memory:")
    key = ec.generate_private_key(ec.SECP256R1())
    point = key.public_key().public_bytes(serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
    aa.store_key(conn, "h1", "K2", point, "2026-11-14")
    def signed(counter, path="/api/v3/map"):
        form = {"sid": "s", "n": str(counter)}
        data = aa.request_data(path, form)
        auth = hashlib.sha256(APP.encode()).digest() + b"\x01" + struct.pack(">I", counter)
        nonce = hashlib.sha256(auth + hashlib.sha256(data).digest()).digest()
        sig = key.sign(nonce, ec.ECDSA(hashes.SHA256()))
        doc = _cbor_map([(_cbor_text("signature"), _cbor_bytes(sig)), (_cbor_text("authenticatorData"), _cbor_bytes(auth))])
        return dict(form, assertion=base64.b64encode(doc).decode(), assertion_key="K2")
    assert aa.check_request(conn, "h1", "/api/v3/map", signed(7), APP) is True
    assert aa.check_request(conn, "h1", "/api/v3/map", signed(5), APP) is True        # arrived later, still fine
    assert aa.check_request(conn, "h1", "/api/v3/map", signed(5), APP) is False       # the same one again
    assert aa.check_request(conn, "h1", "/api/v3/map", signed(7), APP) is False       # a replay
