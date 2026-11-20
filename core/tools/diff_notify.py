"""Differential test of NOTIFICATIONS: what is due when (education done, Campus arrived, leases ending, storage high/full) [scaffold of diff_quests.py]. Old doc: QUESTS and DELIVERIES (open list, claim, deliver) [scaffold of diff_mktw.py]. Old doc: MARKET write endpoints (system trades, buy orders place/edit/cancel/take, sell) [scaffold of diff_campus.py]. Old doc: Campus endpoints: place, visit, move, move/cancel, and a move finishing in a later collect (SAME SCAFFOLD as diff_hex.py). Old doc: hex/info, survey, survey/map, hex/build, hex/switch, hex/renew, hex/cancel, tutorial.
The real Python server (in process, time fixed, copy of the SQLite data) and the gateway get the same requests; the answers, the
company's state afterwards (state, hex list, supervisors, activity log) and the map (after the relay has copied the changes to the
world databases) are compared. Ids of hexes built during the test differ by design (the Python server counts one table, the world
shards make their own): they are paired and translated.
  python diff_hex.py <sqlite file> <gateway url> <stdb url> <how many companies>"""
import datetime
import json
import math
import os
import random
import shutil
import sys
import tempfile
import time
import zlib

import httpx
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")

SRV = "P:/OpenRes/repo-oss/server"
sys.path.insert(0, SRV)
src, gw, stdb, count = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
TOKEN = open("P:/OpenRes/spike-stdb/stdb_token.txt").read().strip()
tmp = tempfile.mkdtemp(prefix="diff-hex-")
work = os.path.join(tmp, "game.db")
shutil.copy(src, work)
os.environ.update({"DB_PATH": work, "LOG_FILE": os.path.join(tmp, "req.log"), "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0",
                   "STORE_PROOF": "off", "SESSION_SECRET": "loadtest-only-secret", "CAP_PER_MINUTE": "100000", "MAP_CAP_PER_MINUTE": "100000"})
os.chdir(SRV)
import main  # noqa: E402
import econ  # noqa: E402
import systems.company as co  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402
import sqlite3  # noqa: E402

client = TestClient(main.app)
NOW = datetime.datetime.utcnow() + datetime.timedelta(hours=2)


def set_now(t):
    co.utcnow = lambda: t
    econ.utcnow = lambda: t
    econ.utcnow_iso = lambda: t.isoformat()


set_now(NOW)
cl = httpx.Client(timeout=300)
fwd = {}            # python hex id -> rust hex id
rev = {}            # rust hex id -> python hex id


qid_f = {}      # python quest id -> rust quest id
oid_f = {}      # python order id -> rust order id
oid_r = {}


def to_rust_ids(v):
    return ",".join(str(fwd.get(int(x), int(x))) for x in str(v).split(",") if x.strip().isdigit())


def py(path, hid, form):
    r = client.post(path, data={"sid": main.make_sid(hid), **form})
    return json.loads(zlib.decompress(r.content))


def rs(path, hid, form, now=None):
    f = dict(form)
    if path in ("/api/v1/quests/claim", "/api/v1/quests/deliver") and "id" in f:
        f["id"] = qid_f.get(str(f["id"]), f["id"])
    if "orderID" in f:
        f["orderID"] = oid_f.get(f["orderID"], f["orderID"])
    for k in ("ids", "id"):
        if k in f and path in ("/api/v3/hex/renew", "/api/v3/hex/cancel", "/api/v3/hex/switch", "/api/v3/hex/owner"):
            f[k] = to_rust_ids(f[k])
    r = cl.post(f"{gw}{path}", data={"sid": main.make_sid(hid), "now": (now or NOW).isoformat(), **{k: str(v) for k, v in f.items()}})
    return json.loads(zlib.decompress(r.content))


def untranslate(x):
    """a rust answer with its new hex ids replaced by the python ones"""
    if isinstance(x, dict):
        return {k: untranslate(v) for k, v in x.items()}
    if isinstance(x, list):
        return [untranslate(v) for v in x]
    if isinstance(x, int) and not isinstance(x, bool) and x in rev:
        return rev[x]
    if isinstance(x, str) and x in oid_r:
        return oid_r[x]
    return x


def close(a, b, path, out):
    if isinstance(a, bool) or isinstance(b, bool):
        if a != b:
            out.append((path, a, b))
    elif isinstance(a, (int, float)) and isinstance(b, (int, float)):
        if not math.isclose(a, b, rel_tol=1e-9, abs_tol=1e-6):
            out.append((path, a, b))
    elif isinstance(a, dict) and isinstance(b, dict):
        for k in set(a) | set(b):
            if k not in a or k not in b:
                out.append((path + "." + k, a.get(k, "<missing>"), b.get(k, "<missing>")))
            else:
                close(a[k], b[k], path + "." + k, out)
    elif isinstance(a, list) and isinstance(b, list):
        if len(a) != len(b):
            out.append((path + " (length)", len(a), len(b)))
        else:
            for i, (x, y) in enumerate(zip(a, b)):
                close(x, y, f"{path}[{i}]", out)
    elif isinstance(a, str) and isinstance(b, str) and a != b:
        try:
            if abs((datetime.datetime.fromisoformat(a.rstrip("Z")) - datetime.datetime.fromisoformat(b.rstrip("Z"))).total_seconds()) > 5e-6:
                out.append((path, a, b))
        except ValueError:
            out.append((path, a, b))
    elif a != b:
        out.append((path, a, b))


def norm_sups(x):
    if isinstance(x, dict) and isinstance(x.get("supervisors"), list) and x["supervisors"] and isinstance(x["supervisors"][0], dict) and "id" in x["supervisors"][0]:
        ids = sorted(s_["id"] for s_ in x["supervisors"])
        rank = {v: i for i, v in enumerate(ids)}
        x = dict(x)
        x["supervisors"] = [dict(s_, id=rank[s_["id"]]) for s_ in x["supervisors"]]
        x["queue"] = [dict(q, sup=rank.get(q["sup"], q["sup"])) for q in x.get("queue", [])]
    return x


def norm_map(res):
    res = dict(res)
    res.pop("sig", None)                              # versions are counted per world database in the new system
    if isinstance(res.get("campuses"), list):
        res["campuses"] = sorted(res["campuses"], key=lambda c: (not c["own"], -c["level"], c["name"]))
    if isinstance(res.get("hexes"), list):
        res["hexes"] = [dict(h, id=0) if h.get("op") == "campus" else h for h in res["hexes"]]          # new Campus hex ids differ by design
        res["hexes"] = sorted(res["hexes"], key=lambda h: (h["id"] is None, h["id"] or 0, h["lat"], h["lng"]))
    for k, n in (("dots", 2), ("clouds", 3)):
        if isinstance(res.get(k), list):
            v = res[k]
            res[k] = [x for t in sorted(tuple(v[i:i + n]) for i in range(0, len(v), n)) for x in t]
    return res


diffs = shown = total = 0


def compare(label, a, b, hid, form=None):
    global diffs, shown, total
    total += 1
    out = []
    close(a, b, "", out)
    if out:
        diffs += 1
        if shown < 8:
            shown += 1
            print(f"DIFF {label} {form} {hid}:")
            if label.startswith("answer"):
                print("    python:", json.dumps(a)[:300])
                print("    rust:  ", json.dumps(b)[:300])
            for p, x, y in out[:5]:
                print("   ", p, "python:", str(x)[:300], "| rust:", str(y)[:300])


def rust_log(hid):
    shard = None
    sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
    from stdb_import import fnv1a  # noqa: E402
    shard = fnv1a(hid) % 16
    r = cl.post(f"{stdb}/v1/database/openres-s{shard}/sql", headers={"Authorization": "Bearer " + TOKEN},
                content=f"SELECT log_type, data_json FROM proto_log WHERE hid = '{hid}'")
    rows = r.json()[0]["rows"]
    return [(t, json.loads(d)) for t, d in sorted(rows, key=lambda x: 0)]


def py_log(hid):
    c = sqlite3.connect(work)
    rows = c.execute("SELECT log_type, data_json FROM proto_log WHERE hid=? ORDER BY created_at, rowid", (hid,)).fetchall()
    return [(t, json.loads(d)) for t, d in rows]


TICK = [0]
OK = [0, 0]


def step(path, hid, form, label=None):
    form = {k: str(v) for k, v in form.items()}
    TICK[0] += 1
    t = NOW + datetime.timedelta(seconds=TICK[0] * 0.5)          # every request a moment later: no ties in "lease" and "built"
    set_now(t)
    want = py(path, hid, form)
    got = rs(path, hid, form, t)
    if path == "/api/v3/hex/build" and want.get("err") == 0 and got.get("err") == 0:
        fwd[want["id"]] = got["id"]
        rev[got["id"]] = want["id"]
    compare("answer " + path, want, untranslate(got), hid, form)
    if os.environ.get("DEBUG_HID") == hid:
        cc = sqlite3.connect(work)
        pst = cc.execute("SELECT qty FROM co_stock WHERE hid=? AND item='potatoes'", (hid,)).fetchall()
        pca = cc.execute("SELECT frac FROM co_carry WHERE hid=? AND item='potatoes'", (hid,)).fetchall()
        plc = cc.execute("SELECT last_collect FROM co_state WHERE hid=?", (hid,)).fetchone()
        from stdb_import import fnv1a as _f
        sh = _f(hid) % 16
        def q(sql):
            return cl.post(f"{stdb}/v1/database/openres-s{sh}/sql", headers={"Authorization": "Bearer " + TOKEN}, content=sql).json()[0]["rows"]
        print(f"  [{TICK[0]}] {path} {form} -> py err={want.get('err')} stock={pst} carry={pca} lc={plc} | rust err={got.get('err')} stock={q(f'SELECT qty FROM co_stock WHERE hid={chr(39)}{hid}{chr(39)} AND item={chr(39)}potatoes{chr(39)}')} carry={q(f'SELECT frac FROM co_carry WHERE hid={chr(39)}{hid}{chr(39)} AND item={chr(39)}potatoes{chr(39)}')} lc={q(f'SELECT last_collect FROM co_state WHERE hid={chr(39)}{hid}{chr(39)}')}")
    return want


import threading  # noqa: E402
import gamedata as g  # noqa: E402
from systems import notify as pyn, notify_text  # noqa: E402

TICK = [0]
OK = [0, 0]
c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
random.seed(61)
S = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level=50 ORDER BY hid LIMIT 100")][:count]


def token(key, params=None):
    return key + ("|" + json.dumps(params, sort_keys=True) if params else "")




def step(path, hid, form):
    form = {k: str(v) for k, v in form.items()}
    TICK[0] += 1
    t = NOW + datetime.timedelta(seconds=TICK[0] * 0.5)
    set_now(t)
    want = py(path, hid, form)
    got = rs(path, hid, form, t)
    compare("answer " + path, want, untranslate(got), hid, form)
    OK[0 if want.get("err") == 0 else 1] += 1
    return want


import hashlib, hmac  # noqa: E402
IH = {"x-internal": hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()}


LAST = {}


def rust_notices(hid, t):
    from stdb_import import fnv1a
    sh = fnv1a(hid) % 16
    base = f"{stdb}/v1/database/openres-s{sh}/route"
    cl.post(f"{base}/sched_check", params={"hid": hid, "now": t.isoformat()}, headers=IH)
    got = cl.get(f"{base}/inbox_since", params={"hid": hid, "after": LAST.get(hid, 0)}, headers=IH).json()
    if got["items"]:
        LAST[hid] = got["next"]
    return {(i["kind"], i["title"], i["body"]) for i in got["items"]}


def py_notices(hids, t):
    """what the Python server sends at time t: the timed ones from its sweep, the storage ones as a collection reaches them"""
    set_now(t)
    cc = sqlite3.connect(work)
    last = cc.execute("SELECT COALESCE(MAX(id), 0) FROM notif_inbox").fetchone()[0]
    cc.close()
    with main.get_db() as conn:
        pyn_h = main.SYSTEM_HELPERS
        pyn_h.game_sweep(conn, now=t, timed_only=True)
        for hid in hids:
            with econ.tx(conn):
                co.collect(conn, hid, played=False)
    time.sleep(1.2)                                                        # the sends run on threads
    cc = sqlite3.connect(work)
    rows = cc.execute("SELECT hid, kind, title, body FROM notif_inbox WHERE id>? ORDER BY id", (last,)).fetchall()
    cc.close()
    out = {h: set() for h in hids}
    for hid, kind, title, body in rows:
        if hid in out:
            out[hid].add((kind, title, body))
    return out


# 1. things that end: trainings, a Campus move, and storages filled up to the warning level / full
for hid in S:
    sp = [r[0] for r in c.execute("SELECT id FROM co_supervisors WHERE hid=? ORDER BY id LIMIT 3", (hid,))]
    if len(sp) >= 2:
        step("/api/v3/education/start", hid, {"sup": sp[0]})
        step("/api/v3/education/start", hid, {"sup": sp[1]})
    row = c.execute("SELECT campus_lat, campus_lng FROM co_state WHERE hid=?", (hid,)).fetchone()
    s2 = (row[0] + 0.002, row[1] + 0.002)
    step("/api/v3/campus/move", hid, {"lat": s2[0], "lng": s2[1], "plat": s2[0], "plng": s2[1]})
    if random.random() < 0.6:
        step("/api/v1/market/system", hid, {"side": "buy", "item": "furniture", "qty": 10 ** 9, "fit": 1})      # fills the storage
checks = 0
LANGS = ["de", "hr", "ja", "ru", "pt-BR", "sr-Cyrl", "zh-Hans", "hi"]
for k, hid in enumerate(S):
    if k % 2:
        lang = LANGS[k % len(LANGS)]
        with main.get_db() as conn:
            notify_text.set_lang(conn, hid, lang)
            conn.commit()
        rs("/api/v3/me", hid, {"lang": lang}, NOW)
for label, hours in (("1 h later: a training is done, the storage is full", 1), ("25 h later: the Campus has arrived", 25)):
    t = NOW + datetime.timedelta(hours=hours)
    want = py_notices(S, t)
    for hid in S:
        got = rust_notices(hid, t)
        compare("notifications " + label, sorted(want[hid]), sorted(got), hid)
        checks += 1
# 2. a lease about to end (3 days before): each company at its own moment
for hid in S[:max(1, count // 2)]:
    lease = c.execute("SELECT MIN(lease_until) FROM co_hexes WHERE hid=? AND op!='campus' AND lease_until>?", (hid, NOW.isoformat())).fetchone()[0]
    if not lease:
        continue
    t = datetime.datetime.fromisoformat(lease) - datetime.timedelta(days=2)
    py_notices([hid], t)               # one sweep covers every company that is in its window: what it sent to this one is in the inbox
    cc = sqlite3.connect(work)
    want = {hid: {(k, ti, bo) for k, ti, bo in cc.execute("SELECT kind, title, body FROM notif_inbox WHERE hid=? AND kind='lease_ending'", (hid,))}}
    cc.close()
    if os.environ.get("DEBUG_N"):
        with main.get_db() as conn:
            print("   python due at", t, [d for d in pyn.due(conn, t, True) if d[1] == hid], "once:", [r for r in conn.execute("select * from notif_once where key like ?", ("%" + hid + "%",))][:3],
                  "sent:", [r[:3] for r in conn.execute("select hid, kind, day from notif_sent where hid=?", (hid,))])
    got = rust_notices(hid, t)
    compare("notifications lease ending", sorted(want[hid]), sorted(got), hid)
    checks += 1
print(f"requests done {OK[0]}, refused {OK[1]}, sweeps compared {checks}")
print(f"notifications: {total} comparisons, differences: {diffs}")
