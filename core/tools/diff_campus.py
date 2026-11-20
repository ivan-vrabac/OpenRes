"""Differential test of the Campus endpoints: place, visit, move, move/cancel, and a move finishing in a later collect (SAME SCAFFOLD as diff_hex.py). Old doc: hex/info, survey, survey/map, hex/build, hex/switch, hex/renew, hex/cancel, tutorial.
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


def to_rust_ids(v):
    return ",".join(str(fwd.get(int(x), int(x))) for x in str(v).split(",") if x.strip().isdigit())


def py(path, hid, form):
    r = client.post(path, data={"sid": main.make_sid(hid), **form})
    return json.loads(zlib.decompress(r.content))


def rs(path, hid, form, now=None):
    f = dict(form)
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
                print("   ", p, "python:", str(x)[:90], "| rust:", str(y)[:90])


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


c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
nocamp = [r[0] for r in c.execute("SELECT s.hid FROM co_state s JOIN players p ON p.hID=s.hid WHERE s.campus_level=0 OR s.campus_lat IS NULL ORDER BY s.hid")]
clones = [r for r in c.execute("SELECT hid, campus_lat, campus_lng FROM co_state WHERE campus_level=50 AND campus_lat IS NOT NULL ORDER BY hid LIMIT 400")]
random.seed(21)
random.shuffle(clones)
TICK = [0]


def step(path, hid, form):
    form = {k: str(v) for k, v in form.items()}
    TICK[0] += 1
    t = NOW + datetime.timedelta(seconds=TICK[0] * 0.5)
    set_now(t)
    want = py(path, hid, form)
    got = rs(path, hid, form, t)
    compare("answer " + path, want, untranslate(got), hid, form)
    return want


def at_time(t, hid):
    set_now(t)
    out = []
    for ep in ("state", "supervisors", "hex/list", "ach"):
        ep_path = "/api/v1/achievements" if ep == "ach" else f"/api/v3/{ep}"
        w2 = py(ep_path, hid, {})
        g2 = rs(ep_path, hid, {}, t)
        compare("after " + ep, norm_sups(w2), norm_sups(untranslate(g2)), hid)
    set_now(NOW)


touched = []
placed = 0
for hid in nocamp[:count]:
    ref = random.choice(clones)
    spot = (ref[1] + random.choice([0.0, 0.02, -0.02]) , ref[2] + random.choice([0.0, 0.03, -0.03]))     # 0.0: on top of another Campus
    near = {"lat": spot[0], "lng": spot[1], "plat": spot[0], "plng": spot[1]}
    r = step("/api/v3/campus/place", hid, near)
    step("/api/v3/campus/place", hid, near)                                            # has a Campus (or taken)
    if r.get("err") != 0:
        continue
    placed += 1
    touched.append((hid, spot[0], spot[1]))
    step("/api/v3/campus/visit", hid, {"lat": spot[0], "lng": spot[1]})
    step("/api/v3/campus/visit", hid, {"lat": spot[0], "lng": spot[1]})              # too soon
    step("/api/v3/campus/visit", hid, {"lat": spot[0] + 0.01, "lng": spot[1]})       # too far
    s2 = (spot[0] + 0.0008, spot[1] + 0.0008)
    mv = {"lat": s2[0], "lng": s2[1], "plat": s2[0], "plng": s2[1]}
    step("/api/v3/campus/move", hid, mv)
    step("/api/v3/campus/move", hid, mv)                                               # already moving
    step("/api/v3/campus/move/cancel", hid, {})
    step("/api/v3/campus/move/cancel", hid, {})                                        # not moving
    step("/api/v3/campus/move", hid, {**mv, "lat": spot[0], "lng": spot[1]})           # the same place
    step("/api/v3/campus/move", hid, mv)
    at_time(NOW + datetime.timedelta(hours=26), hid)                                  # the move finishes in this collect
    touched.append((hid, s2[0], s2[1]))
    step("/api/v3/campus/move", hid, {**mv, "lat": s2[0] + 0.0004, "lng": s2[1], "plat": s2[0] + 0.0004})   # too soon after a move
    compare("activity log", py_log(hid), rust_log(hid), hid)
# companies that have a Campus: move it, let it arrive
for hid, clat, clng in clones[:count]:
    s2 = (clat + 0.003, clng + 0.003)
    mv = {"lat": s2[0], "lng": s2[1], "plat": s2[0], "plng": s2[1]}
    r = step("/api/v3/campus/move", hid, mv)
    step("/api/v3/campus/visit", hid, {"lat": clat, "lng": clng})
    at_time(NOW + datetime.timedelta(hours=30), hid)
    touched.append((hid, clat, clng))
    touched.append((hid, s2[0], s2[1]))
    compare("activity log", py_log(hid), rust_log(hid), hid)
print("campuses placed:", placed)
# 7. the map, after the relay has copied the changes to the world databases
for _ in range(120):
    lag = cl.get(f"{gw}/_w/lag").json()["lag"]
    if lag == 0:
        break
    time.sleep(0.5)
time.sleep(1)
print("relay lag at the end:", cl.get(f"{gw}/_w/lag").json()["lag"])
boxes = 0
for hid, clat, clng in touched:
    for kind, form in (("close", dict(south=clat - 0.004, west=clng - 0.004, north=clat + 0.004, east=clng + 0.004)),
                       ("close", dict(south=clat - 0.0015, west=clng - 0.0015, north=clat + 0.0035, east=clng + 0.0045)),
                       ("dots", dict(south=clat - 0.05, west=clng - 0.06, north=clat + 0.05, east=clng + 0.06, detail=0)),
                       ("cloud", dict(south=clat - 0.15, west=clng - 0.2, north=clat + 0.15, east=clng + 0.2, detail=0, cloud=1))):
        f = {k: str(v) for k, v in form.items()}
        want = norm_map(py("/api/v3/map", hid, f))
        r = cl.post(f"{gw}/api/v3/map", data={"sid": main.make_sid(hid), "now": NOW.isoformat(), **f})
        got = norm_map(untranslate(json.loads(zlib.decompress(r.content))))
        compare("map " + kind, want, got, hid, form)
        if os.environ.get("DEBUG_MAP") and kind == "close" and want.get("hexes") != got.get("hexes"):
            pw = {(h["lat"], h["lng"], h["op"], h["own"]) for h in want["hexes"]}
            rr = {(h["lat"], h["lng"], h["op"], h["own"]) for h in got["hexes"]}
            print("   only python:", sorted(pw - rr)[:6], " only rust:", sorted(rr - pw)[:6])
        boxes += 1
print(f"campus: {len(touched)} spots, {total} comparisons ({boxes} map boxes), differences: {diffs}")
