"""Sign-in, accounts, legal, contact, device, signal, report: the old server (in process) against the gateway + identity database.
Google and Apple tokens are signed with a test key that both sides trust (mock key servers on port 9100).
  python diff_identity.py <sqlite file> <gateway url> <stdb url>   (gateway: start_id_test_gw.sh; before: ./pub_one.sh openres-identity)"""
import base64
import datetime
import hashlib
import hmac
import json
import os
import shutil
import subprocess
import sys
import threading
import time
import zlib
from http.server import BaseHTTPRequestHandler, HTTPServer

import httpx

SRV = "P:/OpenRes/repo-oss/server"
sys.path.insert(0, SRV)
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
src, gw, stdb = sys.argv[1], sys.argv[2], sys.argv[3]
DB = "C:/Users/ivrabac/AppData/Local/Temp/idt.db"
for suffix in ("", "-wal", "-shm"):
    if os.path.exists(DB + suffix):
        os.remove(DB + suffix)
shutil.copy(src, DB)

import sqlite3  # noqa: E402

c0 = sqlite3.connect(DB)
rows = c0.execute("SELECT hID, company_name FROM players ORDER BY hID LIMIT 40").fetchall()
REVIEWER_HID, REVIEWER_NAME = rows[0]
BAN_HID, BAN_NAME = rows[1]
RN_HID, RN_NAME = rows[2]          # a signed-in company used for rename and report tests
TARGET_HID = rows[3][0]
sys.path.insert(0, SRV)
os.environ.update({"DB_PATH": DB, "LOG_FILE": "C:/Users/ivrabac/AppData/Local/Temp/idt.log", "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0", "SESSION_SECRET": "loadtest-only-secret",
                   "CAP_PER_MINUTE": "100000", "GOOGLE_CLIENT_IDS": "test-client", "LEGACY_LOGIN_HIDS": REVIEWER_HID, "STORE_PROOF": "on"})
import auth  # noqa: E402

c0.execute("DELETE FROM player_auth")
c0.execute("INSERT INTO player_auth(hid, pw_hash, updated_at) VALUES(?,?,?)", (REVIEWER_HID, auth.hash_password("secret123"), 1))
c0.execute("INSERT INTO player_auth(hid, pw_hash, updated_at) VALUES(?,?,?)", (rows[4][0], auth.hash_password("other-pass"), 1))
c0.commit()
os.chdir(SRV)
import main  # noqa: E402
from systems import identity as pyid  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402
from cryptography.hazmat.primitives import hashes, serialization  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding, rsa  # noqa: E402

# ---- the key both sides trust
key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
pub = key.public_key()
nums = pub.public_numbers()


def b64u(b):
    return base64.urlsafe_b64encode(b).rstrip(b"=").decode()


N, E = b64u(nums.n.to_bytes(256, "big")), b64u(nums.e.to_bytes(3, "big"))
PUB_PEM = pub.public_bytes(serialization.Encoding.PEM, serialization.PublicFormat.SubjectPublicKeyInfo).decode()
pyid._google_certs = lambda: {"k1": PUB_PEM}
pyid._apple_keys = lambda: {"k1": (N, E)}


def token(claims, kid="k1", sign=key):
    head = b64u(json.dumps({"alg": "RS256", "kid": kid, "typ": "JWT"}).encode())
    body = b64u(json.dumps(claims).encode())
    sig = sign.sign(f"{head}.{body}".encode(), padding.PKCS1v15(), hashes.SHA256())
    return f"{head}.{body}.{b64u(sig)}"


class Mock(BaseHTTPRequestHandler):
    def do_GET(self):
        out = json.dumps({"keys": [{"kty": "RSA", "kid": "k1", "n": N, "e": E, "alg": "RS256", "use": "sig"}]}).encode()
        self.send_response(200)
        self.send_header("content-type", "application/json")
        self.end_headers()
        self.wfile.write(out)

    def log_message(self, *a):
        pass


srv = HTTPServer(("0.0.0.0", 9100), Mock)
threading.Thread(target=srv.serve_forever, daemon=True).start()

# ---- load the identity database from the same file
print(subprocess.run([sys.executable, "P:/OpenRes/spike-stdb/tools/stdb_import_identity.py", DB, stdb], capture_output=True, text=True).stdout.strip())

from systems import LIMITS  # noqa: E402
LIMITS.pop("/api/v1/account/rename", None)
client = TestClient(main.app)
cl = httpx.Client(timeout=60)
IH = {"x-internal": hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()}
NOW = int(time.time())
ok = True
DIFFS = 0
CHECKS = 0
SKIP = {"hID", "sid", "pid", "logID", "time", "ts"}


def norm(v):
    if isinstance(v, dict):
        return {k: ("<x>" if k in SKIP and x else norm(x)) for k, x in v.items()}
    if isinstance(v, list):
        return [norm(x) for x in v]
    return v


def decode(r):
    try:
        return json.loads(zlib.decompress(r.content))
    except Exception:
        try:
            return {"__status": r.status_code, **r.json()}
        except Exception:
            return {"__status": r.status_code, "__text": r.text[:200]}


def both(name, path, form, sid_py=None, sid_rs=None, method="post"):
    global DIFFS, CHECKS
    fp = dict(form)
    fr = dict(form)
    if sid_py is not None:
        fp["sid"] = sid_py
        fr["sid"] = sid_rs
    p = decode(client.post(path, data=fp)) if method == "post" else decode(client.get(path))
    r = decode(cl.post(gw + path, data=fr)) if method == "post" else decode(cl.get(gw + path))
    CHECKS += 1
    if norm(p) != norm(r):
        DIFFS += 1
        print("DIFF", name, f"\n   python: {json.dumps(norm(p), ensure_ascii=False)[:420]}\n   rust:   {json.dumps(norm(r), ensure_ascii=False)[:420]}")
    return p, r


def claims(sub, aud="test-client", iss="https://accounts.google.com", exp=NOW + 3600, iat=NOW - 10, email=None, verified=True):
    d = {"iss": iss, "aud": aud, "sub": sub, "exp": exp, "iat": iat}
    if email:
        d.update(email=email, email_verified=verified)
    return d


def apple(sub, **kw):
    d = {"iss": "https://appleid.apple.com", "aud": "resources.vrabac.eu", "sub": sub, "exp": NOW + 3600, "iat": NOW - 10}
    d.update(kw)
    return d


# ---- no sign-in needed
both("legal", "/api/v1/legal", {})
both("config", "/api/v1/auth/config", {})
for msg in ("short", "x" * 6000, "a proper message"):
    both(f"contact {len(msg)}", "/api/v1/contact", {"topic": "t", "message": msg, "reply_to": "a@b.c"})
both("contact robot", "/api/v1/contact", {"website": "spam", "message": "a proper message"})

# ---- password session (store reviewers only)
both("session unknown", "/api/v1/auth/session", {"name": "Nobody Home", "password": "x"})
both("session bad name", "/api/v1/auth/session", {"name": "", "password": "x"})
both("session long name", "/api/v1/auth/session", {"name": "x" * 40, "password": "x"})
both("session not reviewer", "/api/v1/auth/session", {"name": rows[4][1], "password": "other-pass"})
both("session wrong", "/api/v1/auth/session", {"name": REVIEWER_NAME, "password": "nope"})
both("session register", "/api/v1/auth/session", {"name": REVIEWER_NAME, "password": "secret123", "mode": "register"})
p, r = both("session ok", "/api/v1/auth/session", {"name": REVIEWER_NAME.upper(), "password": "secret123"})
for i in range(11):
    p, r = both(f"session spam {i}", "/api/v1/auth/session", {"name": REVIEWER_NAME, "password": "wrong"})
both("session blocked", "/api/v1/auth/session", {"name": REVIEWER_NAME, "password": "secret123"})

# ---- Google sign-in
both("google missing", "/api/v1/auth/google", {"id_token": ""})
both("google garbage", "/api/v1/auth/google", {"id_token": "a.b.c"})
both("google bad aud", "/api/v1/auth/google", {"id_token": token(claims("g-1", aud="other"))})
both("google bad iss", "/api/v1/auth/google", {"id_token": token(claims("g-1", iss="https://evil.example"))})
both("google expired", "/api/v1/auth/google", {"id_token": token(claims("g-1", exp=NOW - 1000))})
both("google future", "/api/v1/auth/google", {"id_token": token(claims("g-1", iat=NOW + 1000))})
both("google unknown kid", "/api/v1/auth/google", {"id_token": token(claims("g-1"), kid="zz")})
other = rsa.generate_private_key(public_exponent=65537, key_size=2048)
both("google forged", "/api/v1/auth/google", {"id_token": token(claims("g-1"), sign=other)})
both("google need name", "/api/v1/auth/google", {"id_token": token(claims("g-new", email="New@Example.com"))})
both("google bad name", "/api/v1/auth/google", {"id_token": token(claims("g-new")), "name": "fuck"})
both("google short name", "/api/v1/auth/google", {"id_token": token(claims("g-new")), "name": "ab"})
both("google name taken", "/api/v1/auth/google", {"id_token": token(claims("g-new")), "name": RN_NAME.upper()})
pg, rg = both("google create", "/api/v1/auth/google", {"id_token": token(claims("g-new", email="New@Example.com")), "name": "Fresh Start Ltd"})
both("google create again", "/api/v1/auth/google", {"id_token": token(claims("g-new"))})
both("google link wrong password", "/api/v1/auth/google", {"id_token": token(claims("g-link")), "link_name": rows[4][1], "link_password": "bad"})
both("google link unknown", "/api/v1/auth/google", {"id_token": token(claims("g-link")), "link_name": "Nobody Here", "link_password": "bad"})
pl, rl = both("google link ok", "/api/v1/auth/google", {"id_token": token(claims("g-link", email="l@x.y", verified=False)), "link_name": rows[4][1], "link_password": "other-pass"})
both("google linked company again", "/api/v1/auth/google", {"id_token": token(claims("g-link2")), "link_name": rows[4][1], "link_password": "other-pass"})
sid_py, sid_rs = pg.get("sid"), rg.get("sid")

# ---- Apple sign-in
both("apple garbage", "/api/v1/auth/apple", {"id_token": "a.b.c"})
both("apple bad aud", "/api/v1/auth/apple", {"id_token": token(apple("a-1", aud="x.y"))})
both("apple expired", "/api/v1/auth/apple", {"id_token": token(apple("a-1", exp=NOW - 1000))})
both("apple need name", "/api/v1/auth/apple", {"id_token": token(apple("a-new", email="A@B.com"))})
pa, ra = both("apple create", "/api/v1/auth/apple", {"id_token": token(apple("a-new", email="A@B.com")), "name": "Apple Company"})
both("apple again", "/api/v1/auth/apple", {"id_token": token(apple("a-new"))})
sid_a_py, sid_a_rs = pa.get("sid"), ra.get("sid")

# ---- the signed-in company: status, link, unlink, account
both("status", "/api/v1/auth/status", {}, sid_py, sid_rs)
both("status match", "/api/v1/auth/status", {"id_token": token(claims("g-new"))}, sid_py, sid_rs)
both("status no match", "/api/v1/auth/status", {"id_token": token(claims("g-other"))}, sid_py, sid_rs)
both("status apple company", "/api/v1/auth/status", {}, sid_a_py, sid_a_rs)
both("unlink only way", "/api/v1/auth/unlink", {"provider": "google"}, sid_py, sid_rs)
both("unlink bad", "/api/v1/auth/unlink", {"provider": "x"}, sid_py, sid_rs)
both("unlink not linked", "/api/v1/auth/unlink", {"provider": "apple"}, sid_py, sid_rs)
both("apple link taken", "/api/v1/auth/apple/link", {"id_token": token(apple("a-new"))}, sid_py, sid_rs)
both("apple link", "/api/v1/auth/apple/link", {"id_token": token(apple("a-2", email="x@y.z"))}, sid_py, sid_rs)
both("status both", "/api/v1/auth/status", {}, sid_py, sid_rs)
both("unlink google", "/api/v1/auth/unlink", {"provider": "google"}, sid_py, sid_rs)
both("google link back", "/api/v1/auth/google/link", {"id_token": token(claims("g-new2", email="n2@x.y"))}, sid_py, sid_rs)
both("google link taken", "/api/v1/auth/google/link", {"id_token": token(claims("g-link"))}, sid_py, sid_rs)
both("password change", "/api/v1/auth/password", {}, sid_py, sid_rs)
both("password no sid", "/api/v1/auth/password", {"sid": "x"})
both("no sid", "/api/v1/account/info", {}, "bad", "bad")

both("account info", "/api/v1/account/info", {}, sid_py, sid_rs)
both("rename same", "/api/v1/account/rename", {"name": "Fresh Start Ltd"}, sid_py, sid_rs)
both("rename rude", "/api/v1/account/rename", {"name": "Hitler Corp"}, sid_py, sid_rs)
both("rename taken", "/api/v1/account/rename", {"name": RN_NAME}, sid_py, sid_rs)
both("rename capitals", "/api/v1/account/rename", {"name": "FRESH start ltd"}, sid_py, sid_rs)
both("rename first", "/api/v1/account/rename", {"name": "Second Name"}, sid_py, sid_rs)
both("rename info", "/api/v1/account/info", {}, sid_py, sid_rs)
both("rename paid", "/api/v1/account/rename", {"name": "Third Name"}, sid_py, sid_rs)
both("rename too dear", "/api/v1/account/rename", {"name": "Fourth Name"}, sid_py, sid_rs)
both("rename info 2", "/api/v1/account/info", {}, sid_py, sid_rs)

# ---- device, signal, legal accept, report
both("device bad", "/api/v1/device", {"device": "xyz"}, sid_py, sid_rs)
both("device", "/api/v1/device", {"device": "a" * 64}, sid_py, sid_rs)
both("device again", "/api/v1/device", {"device": "A" * 64}, sid_py, sid_rs)
both("signal bad", "/api/v1/signal", {"kind": "teleport"}, sid_py, sid_rs)
both("signal", "/api/v1/signal", {"kind": "mock_gps", "lat": "10.5", "lng": "20.5", "detail": "fake"}, sid_py, sid_rs)
both("signal nonsense pos", "/api/v1/signal", {"kind": "mock_gps", "lat": "nan", "lng": "5"}, sid_py, sid_rs)
both("legal accept bad", "/api/v1/legal/accept", {"version": "old"}, sid_py, sid_rs)
both("legal accept", "/api/v1/legal/accept", {"version": "2026-11-16"}, sid_py, sid_rs)


def pid_pair():
    p = decode(client.post("/api/v1/rank/players", data={"sid": sid_py}))
    r = decode(cl.post(gw + "/api/v1/rank/players", data={"sid": sid_rs}))
    return p, r


pp, rr = pid_pair()
rows_p = pp.get("rows") or pp.get("entries") or pp.get("top") or []
rows_r = rr.get("rows") or rr.get("entries") or rr.get("top") or []
pid_p = next((x["pid"] for x in rows_p if x.get("pid")), "")
pid_r = next((x["pid"] for x in rows_r if x.get("pid")), "")
if not pid_p or not pid_r:
    print("no pid found in the rankings:", list(pp)[:6], list(rr)[:6])
else:
    for name, form in (("report bad kind", {"kind": "chat", "pid": "x", "reason": "spam"}), ("report bad reason", {"kind": "player", "reason": "boring"}),
                       ("report not found", {"kind": "player", "pid": "nope", "reason": "spam"})):
        both(name, "/api/v1/report", form, sid_py, sid_rs)
    fp = {"kind": "player", "pid": pid_p, "reason": "spam", "note": "n" * 600, "sid": sid_py}
    fr = {"kind": "player", "pid": pid_r, "reason": "spam", "note": "n" * 600, "sid": sid_rs}
    a, b = decode(client.post("/api/v1/report", data=fp)), decode(cl.post(gw + "/api/v1/report", data=fr))
    CHECKS += 1
    if a != b:
        DIFFS += 1
        print("DIFF report", a, b)
    a, b = decode(client.post("/api/v1/report", data=fp)), decode(cl.post(gw + "/api/v1/report", data=fr))
    CHECKS += 1
    if a != b:
        DIFFS += 1
        print("DIFF report again", a, b)

# ---- delete: a young account goes at once, and signing in again starts a new company
both("delete no confirm", "/api/v1/account/delete", {"confirm": "no"}, sid_py, sid_rs)
both("cancel delete", "/api/v1/account/cancel_delete", {}, sid_py, sid_rs)
both("delete", "/api/v1/account/delete", {"confirm": "DELETE"}, sid_py, sid_rs)
both("sign in after delete", "/api/v1/auth/google", {"id_token": token(claims("g-new2"))})
both("google delete page", "/api/v1/auth/google/delete", {"id_token": token(apple("zzz", aud="test-client", iss="https://accounts.google.com"))})
both("health", "/api/v1/health", {}, method="get") if False else None
print(f"identity: {CHECKS} comparisons, differences: {DIFFS}")
