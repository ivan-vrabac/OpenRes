"""Store proof (Play Integrity, App Store), App Attest and the integrity gate: the old server (in process) against the gateway, with a test CA and mock Google
services (port 9100). Start the gateway with start_dev_test_gw.sh first.
  python diff_device.py <sqlite file> <gateway url> <stdb url>"""
import base64
import hashlib
import hmac
import json
import os
import shutil
import struct
import subprocess
import sys
import threading
import time
import zlib
from http.server import BaseHTTPRequestHandler, HTTPServer

import httpx

SRV = "P:/OpenRes/repo-oss/server"
CREDS = "P:/OpenRes/spike-stdb/results/creds"
sys.path.insert(0, SRV)
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
src, gw, stdb = sys.argv[1], sys.argv[2], sys.argv[3]
DB = "C:/Users/ivrabac/AppData/Local/Temp/dev.db"
for suffix in ("", "-wal", "-shm"):
    if os.path.exists(DB + suffix):
        os.remove(DB + suffix)
shutil.copy(src, DB)
import sqlite3  # noqa: E402

c0 = sqlite3.connect(DB)
rows = c0.execute("SELECT hID, company_name FROM players ORDER BY hID LIMIT 10").fetchall()
APP_ID = "TEAM123.resources.vrabac.eu"
os.environ.update({"DB_PATH": DB, "LOG_FILE": "C:/Users/ivrabac/AppData/Local/Temp/dev.log", "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0", "SESSION_SECRET": "loadtest-only-secret",
                   "CAP_PER_MINUTE": "100000", "GOOGLE_CLIENT_IDS": "test-client", "LEGACY_LOGIN_HIDS": rows[0][0], "STORE_PROOF": "on", "STORE_PROOF_IOS": "on", "STORE_PROOF_ANDROID": "on",
                   "STORE_PROOF_TESTING": "1", "APP_ATTEST_APP_ID": APP_ID, "APP_ATTEST_ENFORCE": "on", "INTEGRITY_CREDENTIALS": "x", "INTEGRITY_ENFORCE": "1"})
os.chdir(SRV)
import main  # noqa: E402
from systems import app_attest, identity as pyid, integrity as pyint, store_proof  # noqa: E402
from systems import LIMITS  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402
from cryptography import x509  # noqa: E402
from cryptography.hazmat.primitives import hashes, serialization  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import ec, padding, rsa  # noqa: E402
from cryptography.hazmat.primitives.asymmetric.utils import decode_dss_signature  # noqa: E402
from cryptography.x509.oid import NameOID, ObjectIdentifier  # noqa: E402
import datetime  # noqa: E402

LIMITS.pop("/api/v3/integrity/report", None)
ca = json.load(open(f"{CREDS}/ca.json"))
load_key = lambda p: serialization.load_pem_private_key(p.encode(), None)  # noqa: E731
root_key, inter_key = load_key(ca["root_key"]), load_key(ca["inter_key"])
root_cert, inter_cert = x509.load_pem_x509_certificate(ca["root"].encode()), x509.load_pem_x509_certificate(ca["inter"].encode())
app_attest.root_certificates = lambda: [root_cert]
store_proof.APPLE_ROOT_G3_PEM = ca["root"]
store_proof.APPLE_ROOT_G3_SHA256 = hashlib.sha256(root_cert.public_bytes(serialization.Encoding.DER)).hexdigest()

# ---- the key both sides trust for Google / Apple ID tokens
gkey = rsa.generate_private_key(public_exponent=65537, key_size=2048)
nums = gkey.public_key().public_numbers()
b64u = lambda b: base64.urlsafe_b64encode(b).rstrip(b"=").decode()  # noqa: E731
N, E = b64u(nums.n.to_bytes(256, "big")), b64u(nums.e.to_bytes(3, "big"))
pyid._google_certs = lambda: {"k1": gkey.public_key().public_bytes(serialization.Encoding.PEM, serialization.PublicFormat.SubjectPublicKeyInfo).decode()}
PAYLOADS = {}
pyint.decode = lambda token: PAYLOADS[token]


def id_token(sub):
    head = b64u(json.dumps({"alg": "RS256", "kid": "k1"}).encode())
    body = b64u(json.dumps({"iss": "https://accounts.google.com", "aud": "test-client", "sub": sub, "exp": int(time.time()) + 3600, "iat": int(time.time()) - 5}).encode())
    return f"{head}.{body}.{b64u(gkey.sign(f'{head}.{body}'.encode(), padding.PKCS1v15(), hashes.SHA256()))}"


class Mock(BaseHTTPRequestHandler):
    def _send(self, obj):
        out = json.dumps(obj).encode()
        self.send_response(200)
        self.send_header("content-type", "application/json")
        self.end_headers()
        self.wfile.write(out)

    def do_GET(self):
        self._send({"keys": [{"kty": "RSA", "kid": "k1", "n": N, "e": E, "alg": "RS256", "use": "sig"}]})

    def do_POST(self):
        body = self.rfile.read(int(self.headers.get("content-length", 0)))
        if self.path == "/token":
            return self._send({"access_token": "mock-token", "expires_in": 3600})
        tok = json.loads(body).get("integrity_token")
        if tok not in PAYLOADS or self.headers.get("authorization") != "Bearer mock-token":
            self.send_response(400)
            self.end_headers()
            return
        self._send({"tokenPayloadExternal": PAYLOADS[tok]})

    def log_message(self, *a):
        pass


srv = HTTPServer(("0.0.0.0", 9100), Mock)
threading.Thread(target=srv.serve_forever, daemon=True).start()

subprocess.run([sys.executable, "P:/OpenRes/spike-stdb/tools/stdb_import_identity.py", DB, stdb], capture_output=True)
client = TestClient(main.app)
cl = httpx.Client(timeout=60)
CHECKS = DIFFS = 0
SKIP = {"hID", "sid", "pid", "nonce", "challenge", "time", "ts"}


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


def call(side, path, form):
    return decode(client.post(path, data=form) if side == "py" else cl.post(gw + path, data=form))


def cmp(name, a, b):
    global CHECKS, DIFFS
    CHECKS += 1
    if norm(a) != norm(b):
        DIFFS += 1
        print("DIFF", name, f"\n   python: {json.dumps(norm(a), ensure_ascii=False)[:400]}\n   rust:   {json.dumps(norm(b), ensure_ascii=False)[:400]}")


def both(name, path, make_form):
    """make_form(side) -> the form for that side"""
    a, b = call("py", path, make_form("py")), call("rs", path, make_form("rs"))
    cmp(name, a, b)
    return a, b


COUNT = [0]


def fresh():
    COUNT[0] += 1
    return f"fresh-{int(time.time())}-{COUNT[0]}"


def play_payload(nonce, **kw):
    p = {"requestDetails": {"requestPackageName": "resources.vrabac.eu", "requestHash": nonce, "timestampMillis": str(int(time.time() * 1000))},
         "appIntegrity": {"appRecognitionVerdict": "PLAY_RECOGNIZED"}, "deviceIntegrity": {"deviceRecognitionVerdict": ["MEETS_DEVICE_INTEGRITY"]},
         "accountDetails": {"appLicensingVerdict": "LICENSED"}, "environmentDetails": {"playProtectVerdict": "NO_ISSUES"}}
    for k, v in kw.items():
        sect, key = k.split("__")
        p[sect][key] = v
    return p


def signin(side, extra, sub=None):
    sub = sub or fresh()
    name = "Co " + sub[-12:].replace("-", " ")
    return call(side, "/api/v1/auth/google", {"id_token": id_token(sub + side), "name": name, **extra})


# ---- Android proof
for label, extra in (("no proof no platform", {}), ("android without proof", {"proof_platform": "android"}), ("android bad nonce", {"proof_platform": "android", "proof": "t", "proof_nonce": "unknown"})):
    cmp(f"android: {label}", signin("py", extra), signin("rs", extra))
CASES = [("good", {}, True), ("unlicensed", {"accountDetails__appLicensingVerdict": "UNLICENSED"}, False), ("unrecognized", {"appIntegrity__appRecognitionVerdict": "UNRECOGNIZED_VERSION"}, False),
         ("wrong package", {"requestDetails__requestPackageName": "x.y"}, False), ("no device integrity", {"deviceIntegrity__deviceRecognitionVerdict": []}, False),
         ("old token", {"requestDetails__timestampMillis": "1000"}, False), ("high risk", {"environmentDetails__playProtectVerdict": "HIGH_RISK"}, False)]
for label, kw, good in CASES:
    res = {}
    for side in ("py", "rs"):
        nonce = call(side, "/api/v1/auth/proof_nonce", {})["nonce"]
        tok = f"play-{label}-{side}-{fresh()}"
        PAYLOADS[tok] = play_payload(nonce, **kw)
        res[side] = signin(side, {"proof_platform": "android", "proof": tok, "proof_nonce": nonce})
    cmp(f"android: {label}", res["py"], res["rs"])
# the nonce is used once
nonce_p = call("py", "/api/v1/auth/proof_nonce", {})["nonce"]
nonce_r = call("rs", "/api/v1/auth/proof_nonce", {})["nonce"]
PAYLOADS["t-py"], PAYLOADS["t-rs"] = play_payload(nonce_p), play_payload(nonce_r)
signin("py", {"proof_platform": "android", "proof": "t-py", "proof_nonce": nonce_p})
signin("rs", {"proof_platform": "android", "proof": "t-rs", "proof_nonce": nonce_r})
cmp("android: nonce reused", signin("py", {"proof_platform": "android", "proof": "t-py", "proof_nonce": nonce_p}), signin("rs", {"proof_platform": "android", "proof": "t-rs", "proof_nonce": nonce_r}))


# ---- iOS proof (AppTransaction signed with a chain to the test root)
def apple_jws(claims, chain=None, alg="ES256", tamper=False):
    leaf_key = ec.generate_private_key(ec.SECP256R1())
    leaf = (x509.CertificateBuilder().subject_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "Leaf")])).issuer_name(inter_cert.subject).public_key(leaf_key.public_key())
            .serial_number(x509.random_serial_number()).not_valid_before(datetime.datetime.now(datetime.timezone.utc) - datetime.timedelta(days=1))
            .not_valid_after(datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(days=5)).sign(inter_key, hashes.SHA256()))
    x5c = [base64.b64encode(leaf.public_bytes(serialization.Encoding.DER)).decode(), base64.b64encode(inter_cert.public_bytes(serialization.Encoding.DER)).decode()]
    if chain == "short":
        x5c = x5c[:1]
    head = b64u(json.dumps({"alg": alg, "x5c": x5c}).encode())
    body = b64u(json.dumps(claims).encode())
    r, s = decode_dss_signature(leaf_key.sign(f"{head}.{body}".encode(), ec.ECDSA(hashes.SHA256())))
    sig = r.to_bytes(32, "big") + s.to_bytes(32, "big")
    if tamper:
        body = b64u(json.dumps({**claims, "bundleId": "x"}).encode())
    return f"{head}.{body}.{b64u(sig)}"


for label, jws in (("good", apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Production"})), ("sandbox allowed in tests", apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Sandbox"})),
                   ("receiptType", apple_jws({"bundleId": "resources.vrabac.eu", "receiptType": "Production"})), ("bad bundle", apple_jws({"bundleId": "evil", "environment": "Production"})),
                   ("bad environment", apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Weird"})), ("chain too short", apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Production"}, chain="short")),
                   ("tampered", apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Production"}, tamper=True)), ("garbage", "a.b.c"), ("alg none", apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Production"}, alg="none"))):
    sub = fresh()
    a = call("py", "/api/v1/auth/google", {"id_token": id_token(sub + "py"), "name": "Ios " + sub[-9:].replace("-", " "), "proof_platform": "ios", "proof": jws})
    b = call("rs", "/api/v1/auth/google", {"id_token": id_token(sub + "rs"), "name": "Ios " + sub[-9:].replace("-", " "), "proof_platform": "ios", "proof": jws})
    cmp(f"ios: {label}", a, b)
cmp("ios: no proof", signin("py", {"proof_platform": "ios"}), signin("rs", {"proof_platform": "ios"}))
# a good proof on both sides, then the same signed company for the next tests
sub = fresh()
good_jws = apple_jws({"bundleId": "resources.vrabac.eu", "environment": "Production"})
sess = {}
for side in ("py", "rs"):
    r = call(side, "/api/v1/auth/google", {"id_token": id_token(sub + side), "name": "Device Test Co", "proof_platform": "ios", "proof": good_jws})
    sess[side] = r["sid"]

# ---- App Attest
def cbor(v):
    if isinstance(v, bytes):
        return cbor_head(2, len(v)) + v
    if isinstance(v, str):
        b = v.encode()
        return cbor_head(3, len(b)) + b
    if isinstance(v, int):
        return cbor_head(0, v)
    if isinstance(v, list):
        return cbor_head(4, len(v)) + b"".join(cbor(x) for x in v)
    if isinstance(v, dict):
        return cbor_head(5, len(v)) + b"".join(cbor(k) + cbor(x) for k, x in v.items())
    raise TypeError(v)


def cbor_head(major, n):
    if n < 24:
        return bytes([major << 5 | n])
    if n < 256:
        return bytes([major << 5 | 24, n])
    if n < 65536:
        return bytes([major << 5 | 25]) + struct.pack(">H", n)
    return bytes([major << 5 | 26]) + struct.pack(">I", n)


dev_key = ec.generate_private_key(ec.SECP256R1())
point = dev_key.public_key().public_bytes(serialization.Encoding.X962, serialization.PublicFormat.UncompressedPoint)
key_id = b64u(hashlib.sha256(point).digest())


def attestation(challenge_b64, app_id=APP_ID, counter=0, aaguid=b"appattest" + b"\x00" * 7, tamper_nonce=False):
    challenge = base64.urlsafe_b64decode(challenge_b64 + "=" * (-len(challenge_b64) % 4))
    kid = hashlib.sha256(point).digest()
    auth = hashlib.sha256(app_id.encode()).digest() + b"\x40" + struct.pack(">I", counter) + aaguid + struct.pack(">H", len(kid)) + kid
    nonce = hashlib.sha256(auth + hashlib.sha256(challenge).digest()).digest()
    if tamper_nonce:
        nonce = b"\x00" * 32
    ext = x509.UnrecognizedExtension(ObjectIdentifier("1.2.840.113635.100.8.2"), b"\x30\x24\x04\x20" + nonce)
    leaf = (x509.CertificateBuilder().subject_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "Attest Leaf")])).issuer_name(inter_cert.subject).public_key(dev_key.public_key())
            .serial_number(x509.random_serial_number()).not_valid_before(datetime.datetime.now(datetime.timezone.utc) - datetime.timedelta(days=1))
            .not_valid_after(datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(days=5)).add_extension(ext, critical=False).sign(inter_key, hashes.SHA256()))
    doc = {"fmt": "apple-appattest", "attStmt": {"x5c": [leaf.public_bytes(serialization.Encoding.DER), inter_cert.public_bytes(serialization.Encoding.DER)], "receipt": b"r"}, "authData": auth}
    return base64.b64encode(cbor(doc)).decode()


def attest_both(name, **kw):
    res = {}
    for side in ("py", "rs"):
        ch = call(side, "/api/v1/appattest/challenge", {})["challenge"]
        res[side] = call(side, "/api/v1/appattest/attest", {"sid": sess[side], "challenge": ch, "key_id": key_id, "attestation": attestation(ch, **kw)})
    cmp(f"attest: {name}", res["py"], res["rs"])


# signed requests are refused until the company has a key ... it has none yet, so the unsigned request goes through
both("no key yet", "/api/v1/account/info", lambda s: {"sid": sess[s]})
for label, kw in (("wrong app id", {"app_id": "OTHER.app"}), ("bad counter", {"counter": 5}), ("dev environment", {"aaguid": b"appattestdevelop"}), ("bad nonce", {"tamper_nonce": True})):
    attest_both(label, **kw)
cmp("attest: unknown challenge", call("py", "/api/v1/appattest/attest", {"sid": sess["py"], "challenge": "zzzz", "key_id": key_id, "attestation": "AA=="}),
    call("rs", "/api/v1/appattest/attest", {"sid": sess["rs"], "challenge": "zzzz", "key_id": key_id, "attestation": "AA=="}))
attest_both("good")
time.sleep(0.2)
counter = [0]


def signed(path, form, side, tamper=False, counter_value=None):
    f = {"sid": sess[side], **form}
    if counter_value is None:
        counter[0] += 1
        counter_value = counter[0]
    auth = hashlib.sha256(APP_ID.encode()).digest() + b"\x00" + struct.pack(">I", counter_value)
    data = app_attest.request_data(path, f)
    nonce = hashlib.sha256(auth + hashlib.sha256(data + (b"x" if tamper else b"")).digest()).digest()
    sig = dev_key.sign(nonce, ec.ECDSA(hashes.SHA256()))
    return {**f, "assertion": base64.b64encode(cbor({"signature": sig, "authenticatorData": auth})).decode(), "assertion_key": key_id}


for i in range(3):
    both(f"signed {i}", "/api/v1/account/info", lambda s: signed("/api/v1/account/info", {}, s, counter_value=100 + i))
both("replayed counter", "/api/v1/account/info", lambda s: signed("/api/v1/account/info", {}, s, counter_value=101))
both("tampered signature", "/api/v1/account/info", lambda s: signed("/api/v1/account/info", {}, s, tamper=True))
both("too old counter", "/api/v1/account/info", lambda s: signed("/api/v1/account/info", {}, s, counter_value=1))
both("out of order but fresh", "/api/v1/account/info", lambda s: signed("/api/v1/account/info", {}, s, counter_value=99))
both("unsigned with a key", "/api/v1/account/info", lambda s: {"sid": sess[s]})
both("unsigned on an open path", "/api/v1/legal", lambda s: {"sid": sess[s]})
both("signed game request", "/api/v3/state", lambda s: signed("/api/v3/state", {}, s))
both("unsigned game request", "/api/v3/state", lambda s: {"sid": sess[s]})

# ---- the integrity endpoints and the gate: company A (with attest keys: every call is signed) gets a good verdict, company B (no keys) a failing one
sess_b = {}
subb = fresh()
for side in ("py", "rs"):
    sess_b[side] = call(side, "/api/v1/auth/google", {"id_token": id_token(subb + side), "name": "Lock Test Co", "proof_platform": "ios", "proof": good_jws})["sid"]


def sg(path, form, side):
    return signed(path, form, side)


def plain(path, form, side):
    return {"sid": sess_b[side], **form}


def integ_flow(name, kw, make):
    res = {}
    for side in ("py", "rs"):
        ch = call(side, "/api/v3/integrity/challenge", make("/api/v3/integrity/challenge", {}, side))
        n = ch.get("nonce", "")
        tok = f"integ-{name}-{side}-{fresh()}"
        PAYLOADS[tok] = play_payload(n, **kw)
        res[side] = (ch, call(side, "/api/v3/integrity/report", make("/api/v3/integrity/report", {"token": tok, "nonce": n}, side)))
    cmp(f"integrity challenge ({name})", res["py"][0], res["rs"][0])
    cmp(f"integrity report ({name})", res["py"][1], res["rs"][1])


both("A guarded without a verdict", "/api/v1/market/system", lambda s: sg("/api/v1/market/system", {}, s))
integ_flow("good", {}, sg)
both("A challenge again (not due)", "/api/v3/integrity/challenge", lambda s: sg("/api/v3/integrity/challenge", {}, s))
both("A report without a nonce", "/api/v3/integrity/report", lambda s: sg("/api/v3/integrity/report", {"token": "x", "nonce": "n"}, s))
time.sleep(16)                                   # the gate is cached for 15 seconds
both("A guarded with a verdict", "/api/v1/market/system", lambda s: sg("/api/v1/market/system", {}, s))
integ_flow("failed", {"accountDetails__appLicensingVerdict": "UNLICENSED"}, plain)
time.sleep(16)
both("B locked: game request", "/api/v3/state", lambda s: plain("/api/v3/state", {}, s))
both("B locked: account stays open", "/api/v1/account/info", lambda s: plain("/api/v1/account/info", {}, s))
both("B locked: legal stays open", "/api/v1/legal/accept", lambda s: plain("/api/v1/legal/accept", {"version": "x"}, s))
print(f"device: {CHECKS} comparisons, differences: {DIFFS}")
