"""The moderator endpoints: the old server (in process) against the gateway. The reports, bans, devices, signals and contact messages are put into the SQLite
file before the identity database is loaded from it, so both sides start equal.
  python diff_mod.py <sqlite file> <gateway url> <stdb url>   (before: reload_all.sh, ./pub_one.sh openres-identity, start_id_test_gw.sh with MOD_PASSWORD=modpw)"""
import datetime
import json
import os
import re
import shutil
import subprocess
import sys
import zlib

import httpx

SRV = "P:/OpenRes/repo-oss/server"
sys.path.insert(0, SRV)
src, gw, stdb = sys.argv[1], sys.argv[2], sys.argv[3]
DB = "C:/Users/ivrabac/AppData/Local/Temp/mod.db"
for suffix in ("", "-wal", "-shm"):
    if os.path.exists(DB + suffix):
        os.remove(DB + suffix)
shutil.copy(src, DB)
os.environ.update({"DB_PATH": DB, "LOG_FILE": "C:/Users/ivrabac/AppData/Local/Temp/mod.log", "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0", "SESSION_SECRET": "loadtest-only-secret",
                   "CAP_PER_MINUTE": "100000", "MOD_PASSWORD": "modpw"})
os.chdir(SRV)
import main  # noqa: E402  (creates the moderation tables)
import sqlite3  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402

c = sqlite3.connect(DB)
pp = c.execute("SELECT p.hID, p.company_name, u.pid FROM players p JOIN player_public u ON u.hid=p.hID ORDER BY p.hID LIMIT 24").fetchall()
H = [r[0] for r in pp]
P = {r[0]: r[2] for r in pp}
NAME = {r[0]: r[1] for r in pp}
now = datetime.datetime.utcnow()
iso = lambda d: (now + datetime.timedelta(hours=d)).isoformat()  # noqa: E731
for t in ("reports", "contact_messages", "mod_log", "cheat_signals"):
    c.execute(f"DELETE FROM {t}")
c.execute("DELETE FROM sqlite_sequence WHERE name IN ('reports', 'contact_messages', 'mod_log', 'cheat_signals')")
for i, (rep, tgt, reason, status) in enumerate([(H[0], H[1], "insult", "open"), (H[2], H[1], "spam", "open"), (H[3], H[4], "cheating", "open"), (H[5], H[4], "hate", "dismissed"), (H[6], H[7], "other", "actioned")]):
    c.execute("INSERT INTO reports(ts, reporter_hid, target_hid, kind, reason, note, status, action) VALUES(?,?,?,?,?,?,?,?)", (iso(-10 - i), rep, tgt, "player", reason, f"note {i}", status, "ban" if status == "actioned" else None))
for hid, kind, until, reason in [(H[8], "full", iso(48), "cheating"), (H[9], "full", None, "rude name"), (H[10], "full", iso(-5), "old one")]:
    c.execute("INSERT OR REPLACE INTO player_bans(hid, kind, until, reason, ts) VALUES(?,?,?,?,?)", (hid, kind, until, reason, iso(-20)))
for hid, dev, seen in [(H[0], "a" * 64, -3), (H[1], "a" * 64, -2), (H[2], "a" * 64, -1), (H[3], "b" * 64, -4), (H[4], "b" * 64, -6), (H[5], "c" * 64, -1)]:
    c.execute("INSERT OR REPLACE INTO player_devices(hid, device, first_seen, last_seen) VALUES(?,?,?,?)", (hid, dev, iso(seen - 5), iso(seen)))
for i, (hid, kind, rev) in enumerate([(H[11], "teleport", 0), (H[11], "teleport", 0), (H[11], "mock_gps", 0), (H[12], "integrity", 0), (H[13], "mock_gps", 0), (H[13], "teleport", 1), (H[14], "teleport", 1)]):
    c.execute("INSERT INTO cheat_signals(ts, hid, kind, detail, lat, lng, reviewed) VALUES(?,?,?,?,?,?,?)", (iso(-i), hid, kind, f"detail {i}", 10.5 + i, 20.5, rev))
for i in range(4):
    c.execute("INSERT INTO contact_messages(ts, topic, reply_to, company, message, handled) VALUES(?,?,?,?,?,?)", (iso(-i), "topic", "a@b.c", "Co", f"message number {i}", 1 if i == 3 else 0))
c.execute("INSERT OR REPLACE INTO mod_settings(key, value) VALUES('retention.reports', '90')")
for i in range(5):
    c.execute("INSERT INTO mod_log(ts, action, target, detail) VALUES(?,?,?,?)", (iso(-i), "ban", f"Target {i}", f"detail {i}"))
c.execute("DELETE FROM co_integrity")
for hid, ok in [(H[11], 0), (H[12], 1)]:
    c.execute("INSERT INTO co_integrity(hid, ok, problems, verdict, checked_at, locked) VALUES(?,?,?,?,?,?)", (hid, ok, "[]" if ok else '["device_integrity"]', "{}", iso(-1), 0))
c.commit()
c.close()
print(subprocess.run([sys.executable, "P:/OpenRes/spike-stdb/tools/stdb_import_identity.py", DB, stdb], capture_output=True, text=True).stdout.strip())

client = TestClient(main.app)
cl = httpx.Client(timeout=60)
CHECKS = DIFFS = 0
SKIP = {"pid", "targetPid", "sid", "hasContext"}


def norm(v):
    if isinstance(v, dict):
        return {k: ("<x>" if k in SKIP and x else norm(x)) for k, x in v.items() if k != "hasContext"}
    if isinstance(v, list):
        return [norm(x) for x in v]
    if isinstance(v, str):
        v = re.sub(r"(\d\d:\d\d):\d\d(\.\d+)?", r"", v)
        return re.sub(r"\d+ rows of game data removed", "N rows of game data removed", v)
    return v


def decode(r):
    try:
        return json.loads(zlib.decompress(r.content))
    except Exception:
        return {"__status": r.status_code, "__text": r.text[:200]}


def both(name, path, form, pw="modpw"):
    global CHECKS, DIFFS
    f = {**form, "mod_password": pw}
    a, b = decode(client.post(path, data=f)), decode(cl.post(gw + path, data=f))
    CHECKS += 1
    if norm(a) != norm(b):
        DIFFS += 1
        print("DIFF", name)
        if isinstance(a, dict) and isinstance(b, dict):
            for k in sorted(set(a) | set(b)):
                if norm(a.get(k)) != norm(b.get(k)):
                    print(f"   [{k}] python: {json.dumps(norm(a.get(k)), ensure_ascii=False)[:380]}\n   [{k}] rust:   {json.dumps(norm(b.get(k)), ensure_ascii=False)[:380]}")
    return a, b


both("wrong password", "/api/v1/mod/reports", {}, pw="nope")
both("list", "/api/v1/mod/reports", {})
both("list dismissed", "/api/v1/mod/reports", {"status": "dismissed"})
both("list actioned", "/api/v1/mod/reports", {"status": "actioned"})
both("search", "/api/v1/mod/reports", {"q": NAME[H[3]][:3]})
both("company through reports", "/api/v1/mod/reports", {"company": P[H[11]]})
for i in (0, 1, 4, 8, 11, 12, 13, 20):
    both(f"company {i}", "/api/v1/mod/company", {"pid": P[H[i]]})
both("company unknown", "/api/v1/mod/company", {"pid": "nope"})
# actions
both("ban 2h", "/api/v1/mod/act", {"action": "ban", "pid": P[H[15]], "hours": "2", "reason": "test ban"})
both("ban forever", "/api/v1/mod/act", {"action": "ban", "pid": P[H[16]], "reason": "forever"})
both("ban without target", "/api/v1/mod/act", {"action": "ban"})
both("list after bans", "/api/v1/mod/reports", {})
both("unban", "/api/v1/mod/act", {"action": "unban", "pid": P[H[15]]})
both("dismiss report", "/api/v1/mod/act", {"action": "dismiss", "report": "1"})
both("ban from report", "/api/v1/mod/act", {"action": "ban", "report": "3", "hours": "24"})
both("reopen report", "/api/v1/mod/act", {"action": "report_reopen", "report": "1"})
both("reopen without report", "/api/v1/mod/act", {"action": "report_reopen"})
both("rename rude", "/api/v1/mod/act", {"action": "rename", "pid": P[H[17]], "name": "Hitler Inc"})
both("rename taken", "/api/v1/mod/act", {"action": "rename", "pid": P[H[17]], "name": NAME[H[18]]})
both("rename ok", "/api/v1/mod/act", {"action": "rename", "pid": P[H[17]], "name": "Brand New Name"})
both("contact done", "/api/v1/mod/act", {"action": "contact_done", "contact": "1"})
both("contact reopen", "/api/v1/mod/act", {"action": "contact_reopen", "contact": "4"})
both("signals done", "/api/v1/mod/act", {"action": "signals_done", "pid": P[H[11]]})
both("signals reopen", "/api/v1/mod/act", {"action": "signals_reopen", "pid": P[H[13]]})
both("retention bad key", "/api/v1/mod/act", {"action": "retention", "key": "nope", "days": "60"})
both("retention too small", "/api/v1/mod/act", {"action": "retention", "key": "mod_log", "days": "5"})
both("retention too big", "/api/v1/mod/act", {"action": "retention", "key": "mod_log", "days": "999"})
both("retention ok", "/api/v1/mod/act", {"action": "retention", "key": "mod_log", "days": "60"})
both("unknown action", "/api/v1/mod/act", {"action": "explode", "pid": P[H[1]]})
both("unknown pid", "/api/v1/mod/act", {"action": "ban", "pid": "nope"})
both("wipe wrong confirm", "/api/v1/mod/act", {"action": "wipe", "pid": P[H[19]], "confirm": "wrong"})
both("wipe", "/api/v1/mod/act", {"action": "wipe", "pid": P[H[19]], "confirm": NAME[H[19]], "reason": "cheating"})
both("company after wipe", "/api/v1/mod/company", {"pid": P[H[19]]})
both("list at the end", "/api/v1/mod/reports", {})
a = decode(cl.post(gw + "/api/v1/mod/reports", data={"mod_password": "modpw", "stats": "1", "days": "2"}))
CHECKS += 1
if a.get("err") != 0 or not isinstance(a.get("stats"), list):
    DIFFS += 1
    print("DIFF stats", str(a)[:200])
for i in range(12):
    both(f"rate limit {i}", "/api/v1/mod/reports", {}, pw="bad")
print(f"moderation: {CHECKS} comparisons, differences: {DIFFS}")
