"""Sign in with Apple: the token is checked (signature, issuer, audience, expiry), then the same flow as Google."""
import base64
import json
import time

import rsa

import econ
import main
from helpers import _PW, call, new_player
from systems import identity as idt

PRIV = None


def _b64(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode()


def _keys():
    global PRIV
    if PRIV is None:
        PRIV = rsa.newkeys(1024)
    return PRIV


def _token(sub="apple-sub-1", aud="resources.vrabac.eu", iss=idt.APPLE_ISS, exp_in=600, key=None):
    pub, priv = key or _keys()
    head = _b64(json.dumps({"alg": "RS256", "kid": "k1"}).encode())
    now = int(time.time())
    body = _b64(json.dumps({"iss": iss, "aud": aud, "sub": sub, "iat": now, "exp": now + exp_in,
                            "email": "someone@example.com"}).encode())
    sig = rsa.sign((head + "." + body).encode(), priv, "SHA-256")
    return f"{head}.{body}.{_b64(sig)}"


def _use_test_keys(monkeypatch):
    pub, _ = _keys()
    n = _b64(pub.n.to_bytes((pub.n.bit_length() + 7) // 8, "big"))
    e = _b64(pub.e.to_bytes((pub.e.bit_length() + 7) // 8, "big"))
    monkeypatch.setattr(idt, "_apple_keys", lambda: {"k1": (n, e)})


def test_a_valid_token_creates_a_company_and_signs_in_again(monkeypatch):
    _use_test_keys(monkeypatch)
    r = call("/api/v1/auth/apple", "", id_token=_token(sub="apple-new-1"), name="Apple Test Co")
    assert r["err"] == 0 and r["created"] is True and r["sid"]
    again = call("/api/v1/auth/apple", "", id_token=_token(sub="apple-new-1"))
    assert again["hID"] == r["hID"] and again["created"] is False


def test_bad_tokens_are_refused(monkeypatch):
    _use_test_keys(monkeypatch)
    assert call("/api/v1/auth/apple", "", id_token=_token(aud="someone.else"), name="X")["code"] == "bad_token"
    assert call("/api/v1/auth/apple", "", id_token=_token(iss="https://evil.example"), name="X")["code"] == "bad_token"
    assert call("/api/v1/auth/apple", "", id_token=_token(exp_in=-3600), name="X")["code"] == "bad_token"
    other = rsa.newkeys(1024)                              # signed by a key Apple does not publish
    assert call("/api/v1/auth/apple", "", id_token=_token(key=other), name="X")["code"] == "bad_token"
    assert call("/api/v1/auth/apple", "", id_token="garbage", name="X")["code"] == "bad_token"


def test_a_known_company_links_apple_once_and_the_password_goes(monkeypatch):
    _use_test_keys(monkeypatch)
    hid, sid, name = new_player("applink")
    r = call("/api/v1/auth/apple/link", sid, id_token=_token(sub="apple-link-1"), password=_PW)
    assert r.get("err") == 0 and r.get("apple") is True
    # a new Apple account replaces the old one (owner 2026-11-12)
    assert call("/api/v1/auth/apple/link", sid, id_token=_token(sub="apple-link-2"))["err"] == 0
    with main.get_db() as conn:
        assert conn.execute("SELECT 1 FROM player_auth WHERE hid=?", (hid,)).fetchone() is None
