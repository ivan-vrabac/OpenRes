"""Store proof (owner 2026-11-11): a copy not from Google Play or the App Store cannot connect an account."""
import base64
import datetime
import hashlib
import json
import time

import pytest
from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.x509.oid import NameOID

import econ
from helpers import call, new_player
from systems import identity as idt
from systems import store_proof as sp
from test_identity_apple import _token, _use_test_keys


@pytest.fixture
def enforced(monkeypatch):
    monkeypatch.setenv("STORE_PROOF", "on")
    monkeypatch.setenv("STORE_PROOF_IOS", "on")
    monkeypatch.setenv("STORE_PROOF_ANDROID", "on")
    monkeypatch.delenv("STORE_PROOF_TESTING", raising=False)


def _nonce():
    return call("/api/v1/auth/proof_nonce", "")["nonce"]


def _good_play_payload(nonce):
    return {"requestDetails": {"requestPackageName": "resources.vrabac.eu", "requestHash": nonce,
                               "timestampMillis": str(int(time.time() * 1000))},
            "appIntegrity": {"appRecognitionVerdict": "PLAY_RECOGNIZED"},
            "deviceIntegrity": {"deviceRecognitionVerdict": ["MEETS_DEVICE_INTEGRITY"]},
            "accountDetails": {"appLicensingVerdict": "LICENSED"}, "environmentDetails": {}}


def test_android_sign_in_needs_a_play_token_for_a_fresh_nonce(enforced, monkeypatch):
    _use_test_keys(monkeypatch)
    monkeypatch.setattr(sp.integrity, "configured", lambda: True)
    nonce = _nonce()
    monkeypatch.setattr(sp.integrity, "decode", lambda tok: _good_play_payload(nonce))
    # Android signs in with Google (the Apple endpoints are iPhone only, owner 2026-11-14)
    monkeypatch.setattr(idt, "verify_google", lambda tok: {"sub": "store-a1", "email": None})
    r = call("/api/v1/auth/google", "", id_token="google-token", name="Store Co A",
             proof_platform="android", proof="tok", proof_nonce=nonce)
    assert r["err"] == 0 and r["sid"]
    # the same nonce is used up
    again = call("/api/v1/auth/google", "", id_token="google-token",
                 proof_platform="android", proof="tok", proof_nonce=nonce)
    assert again["code"] == "bad_nonce"


def test_android_sideloaded_copy_is_refused(enforced, monkeypatch):
    _use_test_keys(monkeypatch)
    monkeypatch.setattr(sp.integrity, "configured", lambda: True)
    nonce = _nonce()
    payload = _good_play_payload(nonce)
    payload["appIntegrity"]["appRecognitionVerdict"] = "UNRECOGNIZED_VERSION"
    monkeypatch.setattr(sp.integrity, "decode", lambda tok: payload)
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="store-side-1"), name="Side Co",
             proof_platform="android", proof="tok", proof_nonce=nonce)
    assert r["code"] == "not_store_app"


def test_no_proof_is_refused_when_enforced(enforced, monkeypatch):
    _use_test_keys(monkeypatch)
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="store-none-1"), name="No Proof Co")
    assert r["code"] == "not_store_app"


def test_ios_is_accepted_without_proof_until_enforced(monkeypatch):
    _use_test_keys(monkeypatch)
    monkeypatch.setenv("STORE_PROOF", "on")
    monkeypatch.setenv("STORE_PROOF_IOS", "off")       # temporary (owner 2026-11-11): iOS UI testing
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="store-ios-open-1"), name="Open iOS Co",
             proof_platform="ios")
    assert r["err"] == 0 and r["sid"]


def _apple_like_chain(bundle="resources.vrabac.eu", env="Production"):
    """A test root, a leaf and a JWS signed the way StoreKit signs an AppTransaction."""
    def key():
        return ec.generate_private_key(ec.SECP256R1())
    now = datetime.datetime.now(datetime.timezone.utc)
    root_key, leaf_key = key(), key()
    root_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "Test Root")])
    root = (x509.CertificateBuilder().subject_name(root_name).issuer_name(root_name)
            .public_key(root_key.public_key()).serial_number(1).not_valid_before(now - datetime.timedelta(days=1))
            .not_valid_after(now + datetime.timedelta(days=30)).sign(root_key, hashes.SHA256()))
    leaf = (x509.CertificateBuilder().subject_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "Leaf")]))
            .issuer_name(root_name).public_key(leaf_key.public_key()).serial_number(2)
            .not_valid_before(now - datetime.timedelta(days=1)).not_valid_after(now + datetime.timedelta(days=30))
            .sign(root_key, hashes.SHA256()))
    b64 = lambda data: base64.urlsafe_b64encode(data).rstrip(b"=").decode()
    head = b64(json.dumps({"alg": "ES256", "x5c": [base64.b64encode(leaf.public_bytes(serialization.Encoding.DER)).decode()]}).encode())
    body = b64(json.dumps({"bundleId": bundle, "environment": env, "appVersion": "1"}).encode())
    from cryptography.hazmat.primitives.asymmetric.utils import decode_dss_signature
    der = leaf_key.sign((head + "." + body).encode(), ec.ECDSA(hashes.SHA256()))
    r, s = decode_dss_signature(der)
    jws = f"{head}.{body}.{b64(r.to_bytes(32, 'big') + s.to_bytes(32, 'big'))}"
    root_der = root.public_bytes(serialization.Encoding.DER)
    pem = root.public_bytes(serialization.Encoding.PEM).decode()
    return jws, pem, hashlib.sha256(root_der).hexdigest()


def test_apple_transaction_must_chain_to_the_pinned_root_and_be_production(monkeypatch):
    jws, pem, fp = _apple_like_chain()
    monkeypatch.setattr(sp, "APPLE_ROOT_G3_PEM", pem)
    monkeypatch.setattr(sp, "APPLE_ROOT_G3_SHA256", fp)
    assert sp.verify_app_transaction(jws)["bundleId"] == "resources.vrabac.eu"
    # a different pinned root refuses the same JWS
    monkeypatch.setattr(sp, "APPLE_ROOT_G3_SHA256", "00" * 32)
    with pytest.raises(RuntimeError):
        sp.verify_app_transaction(jws)


def test_apple_environment_and_bundle_are_checked(monkeypatch, enforced):
    for kwargs, ok in [({}, True), ({"env": "Xcode"}, False), ({"bundle": "other.app"}, False)]:
        jws, pem, fp = _apple_like_chain(**kwargs)
        monkeypatch.setattr(sp, "APPLE_ROOT_G3_PEM", pem)
        monkeypatch.setattr(sp, "APPLE_ROOT_G3_SHA256", fp)
        if ok:
            assert sp.check_apple(None, jws)["environment"] == "Production"
        else:
            with pytest.raises(econ.GameError) as e:
                sp.check_apple(None, jws)
            assert e.value.code == "not_store_app"


def test_deleting_the_account_removes_its_sign_in_links(monkeypatch):
    _use_test_keys(monkeypatch)
    monkeypatch.setenv("STORE_PROOF", "off")
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="store-del-1"), name="Delete Me Co")
    assert r["err"] == 0
    st = call("/api/v1/auth/status", r["sid"])
    assert st["apple"] is True
    gone = call("/api/v1/account/delete", r["sid"], confirm="DELETE")
    assert gone["err"] == 0
    # the Apple account is free again: signing in with it makes a new company
    again = call("/api/v1/auth/apple", "", id_token=_token(sub="store-del-1"), name="Fresh Co")
    assert again["created"] is True and again["hID"] != r["hID"]


def test_a_company_can_hold_two_sign_ins_and_unlink_keeps_one(monkeypatch):
    _use_test_keys(monkeypatch)
    monkeypatch.setenv("STORE_PROOF", "off")
    monkeypatch.setattr(idt, "verify_google", lambda tok: {"sub": tok, "email": "g@example.com", "email_verified": True})
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="two-a1"), name="Two Methods Co")
    assert r.get("sid"), r   # shows the server reply if sign-in is refused
    sid = r["sid"]
    assert call("/api/v1/auth/google/link", sid, id_token="g-two-1")["err"] == 0
    # two methods: Apple can go
    assert call("/api/v1/auth/unlink", sid, provider="apple")["unlinked"] == "apple"
    # Google is the only one left: it stays
    assert call("/api/v1/auth/unlink", sid, provider="google")["code"] == "last_method"
    # Apple can be linked again afterwards
    assert call("/api/v1/auth/apple/link", sid, id_token=_token(sub="two-a1"))["err"] == 0


def test_the_only_method_cannot_be_unlinked_without_a_password(monkeypatch):
    _use_test_keys(monkeypatch)
    monkeypatch.setenv("STORE_PROOF", "off")
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="only-a1"), name="Only Method Co")
    assert r.get("sid"), r
    assert call("/api/v1/auth/unlink", r["sid"], provider="apple")["code"] == "last_method"
    assert call("/api/v1/auth/unlink", r["sid"], provider="google")["code"] == "not_linked"


def test_apple_sign_in_without_an_ios_proof_is_refused_when_ios_is_enforced(enforced, monkeypatch):
    """owner 2026-11-14: a phone whose StoreKit call failed sent no proof_platform and was let in unchecked.
    The Apple endpoints are iPhone only, so a request without an iOS proof is refused there."""
    _use_test_keys(monkeypatch)
    for extra in ({}, {"proof_platform": "android", "proof": "tok", "proof_nonce": "x"}, {"proof_platform": "ios"}):
        r = call("/api/v1/auth/apple", "", id_token=_token(sub="no-proof-1"), name="No Proof Co", **extra)
        assert r["err"] == 1 and r["code"] == "not_store_app", extra
    assert call("/api/v1/auth/apple", "", id_token=_token(sub="no-proof-1"), name="No Proof Co")["err"] == 1


def test_an_iphone_without_a_proof_is_refused_and_its_reason_is_logged(enforced, monkeypatch, capsys):
    """owner 2026-11-16: 0.7.2 from the App Store sent no proof and nothing said why. Newer builds send the
    StoreKit error as proof_error; the refusal stays, and the log line carries the reason (cut to 300 characters)."""
    _use_test_keys(monkeypatch)
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="why-1"), name="Why Co",
             proof_platform="ios", proof_error="no_app_transaction: shared: boom " + "x" * 500)
    assert r["err"] == 1 and r["code"] == "not_store_app", r
    out = capsys.readouterr().out
    assert "the app sent no proof" in out and "no_app_transaction: shared: boom" in out
    assert "x" * 301 not in out
    # an old build (no reason) is refused the same way
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="why-1"), name="Why Co", proof_platform="ios")
    assert r["err"] == 1 and r["code"] == "not_store_app", r
    assert "reason from the app: ''" in capsys.readouterr().out
