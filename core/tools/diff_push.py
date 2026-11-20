"""Push notifications: the FCM messages the gateway sends (to a mock Firebase) equal main.fcm_message of the old server, the OAuth step
works, phone tokens are kept, the settings endpoints and the poll answer like the old server.
  python diff_push.py <sqlite file> <gateway url> <stdb url>   (the gateway must be started with start_push_test_gw.sh)"""
import datetime
import hashlib
import hmac
import json
import os
import shutil
import sys
import threading
import time
import zlib
from http.server import BaseHTTPRequestHandler, HTTPServer

import httpx

SRV = "P:/OpenRes/repo-oss/server"
sys.path.insert(0, SRV)
src, gw, stdb = sys.argv[1], sys.argv[2], sys.argv[3]
DB = "C:/Users/ivrabac/AppData/Local/Temp/push.db"
os.environ.update({"DB_PATH": DB, "LOG_FILE": "C:/Users/ivrabac/AppData/Local/Temp/push.log", "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0",
                   "STORE_PROOF": "off", "SESSION_SECRET": "loadtest-only-secret", "CAP_PER_MINUTE": "100000", "ANDROID_PUSH_TEXT": "on", "IOS_PUSH_TEXT": "on"})
for suffix in ("", "-wal", "-shm"):
    if os.path.exists(DB + suffix):
        os.remove(DB + suffix)
shutil.copy(src, DB)
os.chdir(SRV)
import main  # noqa: E402
import sqlite3  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402

sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
from stdb_import import fnv1a  # noqa: E402

client = TestClient(main.app)
IH = {"x-internal": hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()}
GOT = []


class Mock(BaseHTTPRequestHandler):
    def do_POST(self):
        body = self.rfile.read(int(self.headers.get("content-length", 0)))
        if self.path == "/token":
            out = json.dumps({"access_token": "mock-token", "expires_in": 3600}).encode()
        else:
            GOT.append((self.path, self.headers.get("authorization"), json.loads(body)))
            out = b"{}"
        self.send_response(200)
        self.send_header("content-type", "application/json")
        self.end_headers()
        self.wfile.write(out)

    def log_message(self, *a):
        pass


srv = HTTPServer(("0.0.0.0", 9100), Mock)
threading.Thread(target=srv.serve_forever, daemon=True).start()

c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
hid = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level=50 ORDER BY hid LIMIT 1 OFFSET 40")][0]
sid = main.make_sid(hid)
cl = httpx.Client(timeout=60)
ok = True


def check(name, cond, info=""):
    global ok
    ok &= bool(cond)
    print(("PASS " if cond else "FAIL ") + name, "" if cond else info)


def rs(path, **f):
    r = cl.post(gw + path, data={"sid": sid, **{k: str(v) for k, v in f.items()}})
    return json.loads(zlib.decompress(r.content))


def py(path, **f):
    r = client.post(path, data={"sid": sid, **{k: str(v) for k, v in f.items()}})
    return json.loads(zlib.decompress(r.content))


def same(name, a, b):
    check(name, a == b, f"\n   python: {json.dumps(a)[:300]}\n   rust:   {json.dumps(b)[:300]}")


same("prefs (defaults)", py("/api/v1/notify/prefs"), rs("/api/v1/notify/prefs"))
for form in ({"kind": "lease_ending", "enabled": 0}, {"kind": "order_filled", "maxPerDay": 5}, {"kind": "storage_full", "enabled": "true", "maxPerDay": 0},
             {"kind": "nonsense"}, {"kind": "campus_arrived", "maxPerDay": 7}, {"kind": "campus_arrived", "maxPerDay": "x"}, {"kind": "campus_arrived", "maxPerDay": 2000}):
    same(f"set {form}", py("/api/v1/notify/set", **form), rs("/api/v1/notify/set", **form))
for pct in (60, 75, 55, 51, 100, "x"):
    same(f"storage_high {pct}", py("/api/v1/notify/storage_high", percent=pct), rs("/api/v1/notify/storage_high", percent=pct))
same("storage_high without a value", py("/api/v1/notify/storage_high"), rs("/api/v1/notify/storage_high"))
same("prefs (changed)", py("/api/v1/notify/prefs"), rs("/api/v1/notify/prefs"))

a = client.post("/api/v1/notify/poll", data={"sid": sid, "after": -1}).json()
b = cl.post(gw + "/api/v1/notify/poll", data={"sid": sid, "after": -1}).json()
same("poll (empty inbox)", {k: v for k, v in a.items() if k != "next"}, {k: v for k, v in b.items() if k != "next"})
same("poll (bad input)", client.post("/api/v1/notify/poll", data={"sid": sid, "after": "x"}).json(), cl.post(gw + "/api/v1/notify/poll", data={"sid": sid, "after": "x"}).json())

for tok, platform, text in (("tok-android", "android", 1), ("tok-ios", "ios", 0), ("tok-other", "android", 0)):
    r = cl.post(gw + "/api/game/push/register", data={"sid": sid, "token": tok, "platform": platform, "text": text})
    check(f"register {tok} answers OK", r.text == "OK", r.text)
cl.post(gw + "/api/game/push/register", data={"sid": sid, "token": "tok-diag", "platform": "android-diag"})

c2 = sqlite3.connect(DB)
sp = c2.execute("SELECT id FROM co_supervisors WHERE hid=? AND edu<4 ORDER BY id LIMIT 1", (hid,)).fetchone()[0]
T0 = datetime.datetime.utcnow()
cl.post(gw + "/api/v3/education/start", data={"sid": sid, "sup": sp, "now": T0.isoformat()})
sh = fnv1a(hid) % 16
cl.post(f"{stdb}/v1/database/openres-s{sh}/route/sched_check", params={"hid": hid, "now": (T0 + datetime.timedelta(hours=14)).isoformat()}, headers=IH)
time.sleep(3)
sent = {m[2]["message"]["token"]: m[2] for m in GOT}
check("the push went to the three phones (not to the diagnostic one)", set(sent) == {"tok-android", "tok-ios", "tok-other"}, list(sent))
check("OAuth token used", bool(GOT) and all(m[1] == "Bearer mock-token" for m in GOT), [m[1] for m in GOT])
check("project in the URL", bool(GOT) and all(m[0] == "/v1/projects/testproj/messages:send" for m in GOT), [m[0] for m in GOT])
inbox = cl.get(f"{stdb}/v1/database/openres-s{sh}/route/inbox_since", params={"hid": hid, "after": 0}, headers=IH).json()
item = inbox["items"][0]
for tok, platform, text in (("tok-android", "android", True), ("tok-ios", "ios", False), ("tok-other", "android", False)):
    want = main.fcm_message(tok, platform, item["title"], item["body"], text=text)
    same(f"FCM message of {tok} equals the old server's", want, sent.get(tok))
poll = cl.post(gw + "/api/v1/notify/poll", data={"sid": sid, "after": 0}).json()
check("poll hands out the stored notification", len(poll["items"]) == 1 and poll["items"][0]["title"] == item["title"] and poll["androidText"] is True, poll)
print("ALL PASS" if ok else "SOME FAILED")
