"""Every company of a SQLite copy calls the main read endpoints through the gateway: nothing may fail (the rehearsal check after an import).
  python smoke_all.py <sqlite file> <gateway url>"""
import os
import sqlite3
import sys
import zlib
import json

import httpx

os.environ.setdefault("SESSION_SECRET", "loadtest-only-secret")
sys.path.insert(0, "P:/OpenRes/repo-oss/server")
import auth  # noqa: E402

auth._secret = os.environ["SESSION_SECRET"].encode()
src, gw = sys.argv[1], sys.argv[2]
hids = [r[0] for r in sqlite3.connect(f"file:{src}?mode=ro", uri=True).execute("SELECT hID FROM players")]
cl = httpx.Client(timeout=60)
EPS = ["/api/v3/me", "/api/v3/state", "/api/v3/plants", "/api/v3/supervisors", "/api/v3/streak", "/api/v3/hex/list", "/api/v1/achievements", "/api/v1/quests",
       "/api/v1/market/mine", "/api/v1/account/info", "/api/v1/notify/prefs", "/api/v1/social/profile", "/api/v1/rank/players", "/api/v3/catalog"]
bad = 0
n = 0
for h in hids:
    sid = auth.make_session(h)
    for ep in EPS:
        r = cl.post(gw + ep, data={"sid": sid})
        try:
            d = json.loads(zlib.decompress(r.content))
        except Exception:
            d = {"err": 1, "code": "undecodable", "status": r.status_code}
        n += 1
        if d.get("err"):
            bad += 1
            print("FAIL", h[:8], ep, str(d)[:140])
print(f"smoke: {len(hids)} companies, {n} calls, {bad} failed")
