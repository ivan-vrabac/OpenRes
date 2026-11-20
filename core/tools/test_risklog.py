"""The flag log and the janitor: an impossible jump is flagged (it was lost after the switch), the flag keeps the company's last activity lines, the moderators
can list and open it, the 7 day clean-up removes old log rows.
  python test_risklog.py <gateway url> <stdb url>   (gateway: start_id_test_gw.sh, MOD_PASSWORD=modpw)"""
import hashlib
import hmac
import json
import sqlite3
import sys
import time
import zlib

import httpx

sys.path.insert(0, "P:/OpenRes/repo-oss/server")
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
import auth  # noqa: E402
from stdb_import import fnv1a  # noqa: E402

gw, stdb = sys.argv[1], sys.argv[2]
auth._secret = b"loadtest-only-secret"
KEY = hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()
IH = {"x-internal": KEY}
cl = httpx.Client(timeout=60)
c = sqlite3.connect("file:P:/OpenRes/loadtest/seeded_write.db?mode=ro", uri=True)
hid, CLAT, CLNG = c.execute("SELECT s.hid, s.campus_lat, s.campus_lng FROM co_state s WHERE s.campus_lat IS NOT NULL AND s.campus_level > 0 AND s.hid IN (SELECT hid FROM proto_log) ORDER BY s.hid LIMIT 1").fetchone()
sid = auth.make_session(hid)
ok = True


def check(name, cond, info=""):
    global ok
    ok &= bool(cond)
    print(("PASS " if cond else "FAIL ") + name, "" if cond else info)


def call(path, **f):
    r = cl.post(gw + path, data={"sid": sid, **{k: str(v) for k, v in f.items()}})
    try:
        return json.loads(zlib.decompress(r.content))
    except Exception:
        return {"raw": r.text[:200]}


def mod(path, **f):
    r = cl.post(gw + path, data={"mod_password": "modpw", **{k: str(v) for k, v in f.items()}})
    return json.loads(zlib.decompress(r.content))


# 1. the position is remembered, then a jump of thousands of km in no time is refused and flagged
a = call("/api/v3/campus/visit", lat=CLAT, lng=CLNG)
b = call("/api/v3/campus/visit", lat=-33.9, lng=151.2)
check("the jump is refused as teleport", b.get("code") == "teleport", str(b)[:160])
check("the app does not see the internal flag field", "_signal" not in json.dumps(b), str(b)[:160])
time.sleep(1.5)
flags = mod("/api/v1/mod/flags", kind="teleport", days=30)
mine = [f for f in flags.get("flags", []) if f["kind"] == "teleport"]
check("the flag is in the moderators' list", len(mine) >= 1, str(flags)[:200])
if mine:
    f = mine[0]
    check("the flag says how far and how fast", "km in" in f["detail"] and "km/h" in f["detail"], f["detail"])
    check("the flag has its context", f["hasContext"] is True, str(f))
    ctx = mod("/api/v1/mod/context", id=f["id"])
    log = (ctx.get("context") or {}).get("log") or []
    check("the context holds the company's last log lines", len(log) > 0 and "type" in log[0], str(ctx)[:200])
    co = mod("/api/v1/mod/company", pid=call("/api/v1/social/profile")["profile"]["pid"])
    check("the company picture lists the flag with its context", any(s["hasContext"] for s in co.get("signals", [])), str(co.get("signals"))[:200])
    n_all, n_open, n_rev = (mod("/api/v1/mod/flags", state=x, days=30)["total"] for x in ("", "open", "reviewed"))
    check("the state filter splits the flags", n_open >= 1 and n_open + n_rev == n_all, f"{n_all} {n_open} {n_rev}")

# 2. the janitor: the log rows older than 7 days go (a day 30 days ahead makes every row old)
shard = f"openres-s{fnv1a(hid) % 16}"
before = len(cl.post(f"{stdb}/v1/database/{shard}/sql", headers={"Authorization": "Bearer " + open("P:/OpenRes/spike-stdb/stdb_token.txt").read().strip()},
                     content=f"SELECT log_id FROM proto_log WHERE hid = '{hid}'").json()[0]["rows"])
future = time.strftime("%Y-%m-%dT%H:%M:%S", time.gmtime(time.time() + 40 * 86400))
total = 0
for _ in range(50):
    r = cl.post(f"{stdb}/v1/database/{shard}/route/prune_old", params={"limit": 2000, "now": future}, headers=IH).json()
    total += r["gone"]
    if not r.get("more"):
        break
after = len(cl.post(f"{stdb}/v1/database/{shard}/sql", headers={"Authorization": "Bearer " + open("P:/OpenRes/spike-stdb/stdb_token.txt").read().strip()},
                    content=f"SELECT log_id FROM proto_log WHERE hid = '{hid}'").json()[0]["rows"])
check("the janitor removes old rows", total > 0 and before > 0 and after == 0, f"gone {total}, log rows {before} -> {after}")
print("ALL PASS" if ok else "SOME FAILED")
