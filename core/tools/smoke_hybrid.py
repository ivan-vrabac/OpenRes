"""Hybrid smoke test: the old server (sign-in, accounts, notifications) next to the new core, through the gateway.
  python smoke_hybrid.py"""
import hashlib, hmac, json, os, sqlite3, sys, time, zlib
import httpx

sys.path.insert(0, "P:/OpenRes/repo-oss/server")
os.chdir("P:/OpenRes/repo-oss/server")
DB = "C:/Users/ivrabac/AppData/Local/Temp/legacy.db"
os.environ.update({"DB_PATH": DB, "LOG_FILE": "C:/Users/ivrabac/AppData/Local/Temp/smoke.log", "AUTH_MODE": "secure", "STORE_PROOF": "off",
                   "SESSION_SECRET": "loadtest-only-secret", "WORLD_EVENTS_THREAD": "0"})
import main  # noqa: E402

import hashlib as _h, hmac as _m  # noqa: E402
IH = {"x-internal": _m.new(b"loadtest-only-secret", b"openres-internal", _h.sha256).hexdigest()}
GW = "http://192.168.100.254:8002"
cl = httpx.Client(timeout=60)


def post(path, hid, **form):
    r = cl.post(GW + path, data={"sid": main.make_sid(hid), **{k: str(v) for k, v in form.items()}})
    try:
        return json.loads(zlib.decompress(r.content))
    except Exception:
        return {"raw": r.text[:200], "status": r.status_code}


# a player that signed in at the old server (no company row in the core yet)
hid = "smoke" + hashlib.sha1(str(time.time()).encode()).hexdigest()[:27]
c = sqlite3.connect(DB)
c.execute("INSERT INTO players(hID, company_name, credits, created_at) VALUES(?,?,?,datetime('now'))", (hid, "SmokeCo" + hid[5:9], 0))
c.commit()
ok = True


def check(name, cond, info=""):
    global ok
    ok &= bool(cond)
    print(("PASS " if cond else "FAIL ") + name, info if not cond else "")


me = post("/api/v3/me", hid, lang="de")
check("a new player gets a company in the core on the first request", me.get("err") == 0 and me.get("name", "").startswith("SmokeCo"), me)
st = post("/api/v3/state", hid)
check("state works and the start credits are there", st.get("err") == 0 and st.get("credits", 0) > 0, str(st)[:200])
info = post("/api/v1/account/info", hid)
check("account/info (old server) shows the core's credits", info.get("err") == 0 and info.get("credits") == st.get("credits"), info)
pre = post("/api/v1/account/rename", hid, name="SmokeNew" + hid[5:9])
check("rename: first one is free, the core has the new name", pre.get("err") == 0 and post("/api/v3/me", hid).get("name") == "SmokeNew" + hid[5:9], pre)
c.execute("UPDATE players SET name_changes=1 WHERE hID=?", (hid,))
c.commit()
before = post("/api/v3/state", hid)["credits"]
r2 = post("/api/v1/account/rename", hid, name="SmokeTwo" + hid[5:9])
after = post("/api/v3/state", hid)["credits"]
check("rename: the second costs 100,000 credits, taken in the core", r2.get("err") == 0 and before - after == 100000, (r2, before, after))
board = post("/api/v1/rank/players", hid)
check("the new company is on a board", board.get("err") == 0 and any(x.get("isMe") for x in board.get("rows", [])), str(board)[:200])
# a notification that comes due in the core reaches the old server's inbox
sh = None
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
from stdb_import import fnv1a  # noqa: E402
sh = fnv1a(hid) % 16
cl.post(f"http://192.168.100.254:3000/v1/database/openres-s{sh}/route/sched_check", params={"hid": hid}, headers=IH)
time.sleep(1)
d = post("/api/v1/account/delete", hid, confirm="DELETE")
check("delete: the company is gone in the old server and in the core", d.get("err") == 0 and d.get("deleted") is True, d)
gone = post("/api/v3/me", hid)
check("the core has no company any more", gone.get("err") == 1, gone)
# a notification that comes due in the core ends up in the old server's inbox (settings, maximum, push are done there)
import datetime  # noqa: E402
clone = c.execute("SELECT hid FROM co_state WHERE campus_level=50 ORDER BY hid LIMIT 1 OFFSET 30").fetchone()[0]
sp = c.execute("SELECT id FROM co_supervisors WHERE hid=? AND edu<4 ORDER BY id LIMIT 1", (clone,)).fetchone()[0]
T0 = datetime.datetime.utcnow()
st0 = post("/api/v3/education/start", clone, sup=sp, now=T0.isoformat())
sh2 = fnv1a(clone) % 16
T1 = T0 + datetime.timedelta(hours=2)
cl.post(f"http://192.168.100.254:3000/v1/database/openres-s{sh2}/route/sched_check", params={"hid": clone, "now": T1.isoformat()}, headers=IH)
time.sleep(2.5)
rows = sqlite3.connect(DB).execute("SELECT kind, title, body FROM notif_inbox WHERE hid=?", (clone,)).fetchall()
check("a training that is done reaches the old server's notification inbox", any(r[0] == "education_done" for r in rows), (st0, rows))
print("ALL PASS" if ok else "SOME FAILED")
