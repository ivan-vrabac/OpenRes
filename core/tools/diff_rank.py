"""Differential test of the LEADERBOARDS, company profile, campuses/top and achievements of other players [scaffold of diff_quests.py]. Old doc: QUESTS and DELIVERIES (open list, claim, deliver) [scaffold of diff_mktw.py]. Old doc: MARKET write endpoints (system trades, buy orders place/edit/cancel/take, sell) [scaffold of diff_campus.py]. Old doc: Campus endpoints: place, visit, move, move/cancel, and a move finishing in a later collect (SAME SCAFFOLD as diff_hex.py). Old doc: hex/info, survey, survey/map, hex/build, hex/switch, hex/renew, hex/cancel, tutorial.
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


NOW = datetime.datetime.utcnow()                  # the boards use the clock: both sides the same moment
set_now(NOW)
c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
random.seed(51)
from systems import rankings  # noqa: E402
import gamedata as g  # noqa: E402
TICK = [0]
OK = [0, 0]


def norm_rows(x):
    """ties have no defined order: rows compared as a set, without their rank numbers; rank, gap and total of a tied player are not defined either"""
    x = json.loads(json.dumps(x))
    if isinstance(x.get("rows"), list):
        rows = [{k: v for k, v in r.items() if k != "rank"} for r in x["rows"]]
        # the last rows may be a part of a tie that the board cuts: dropped (which members are cut is not defined)
        for key in ("score", "hexes", "mg", "perHour"):
            if rows and key in rows[0]:
                last = [r for r in rows if not r.get("isMe")][-1][key] if [r for r in rows if not r.get("isMe")] else None
                rows = [r for r in rows if r.get(key) != last or r.get("isMe")]
                break
        x["rows"] = sorted(rows, key=lambda r: json.dumps(r, sort_keys=True))
    return x


def strip_pids(x):
    if isinstance(x, dict):
        return {k: strip_pids(v) for k, v in x.items() if k not in ("pid", "logID")}
    if isinstance(x, list):
        return [strip_pids(v) for v in x]
    return x


IGNORE = [set()]


def step(path, hid, form, ranked=False, rform=None):
    form = {k: str(v) for k, v in form.items()}
    rform = {k: str(v) for k, v in (rform or form).items()}
    set_now(NOW)
    want = py(path, hid, form)
    got = rs(path, hid, rform, NOW)
    OK[0 if want.get("err") == 0 else 1] += 1
    cw, cg = (norm_rows(want), norm_rows(untranslate(got))) if ranked else (want, untranslate(got))
    cw, cg = strip_pids(cw), strip_pids(cg)
    if IGNORE[0]:                                           # ranks inside a tie are not defined (the Python server leaves them to the database)
        def drop(x):
            if isinstance(x, dict):
                return {k: drop(v) for k, v in x.items() if k not in IGNORE[0]}
            return [drop(v) for v in x] if isinstance(x, list) else x
        cw, cg = drop(cw), drop(cg)       # public ids of players that had none are made by each side
    compare("answer " + path.split("/")[-1], cw, cg, hid, form)
    return want


# who to look at: the best of the overall board (distinct scores, so ranks are defined), some in the middle, some at the bottom
board = rankings.overall_rows(sqlite3.connect(work))
top = [r[2] for r in board[:20]]
mid = [r[2] for r in board[300:306]]
low = [r[2] for r in board[-3:]]
viewers = top + mid + low
for n_v, hid in enumerate(viewers):
    IGNORE[0] = set() if n_v < 20 else {"myRank", "gap", "rankPoints", "rankHexes", "rankTantalum"}
    for ep in ("players", "campus", "hexes", "countries", "tantalum"):
        for cf in ("", "1"):
            step("/api/v1/rank/" + ep, hid, {"country": cf} if cf else {}, ranked=True)
    step("/api/v1/rank/resource", hid, {"kind": "all"}, ranked=True)
    for kind, item in (("raw", "iron_ore"), ("raw", "wheat"), ("product", "steel"), ("product", "bread")):
        step("/api/v1/rank/resource", hid, {"kind": kind, "item": item}, ranked=True)
    step("/api/v1/rank/resource", hid, {"kind": "nonsense"})
    step("/api/v1/rank/resource", hid, {"kind": "raw", "item": "nonsense"})
    step("/api/v3/campuses/top", hid, {})
    prof = step("/api/v1/social/profile", hid, {})
    other = random.choice(viewers)
    pid = py("/api/v1/social/profile", other, {})["profile"]["pid"]
    rpid = rs("/api/v1/social/profile", other, {}, NOW)["profile"]["pid"]
    IGNORE[0] = {"myRank", "gap", "rankPoints", "rankHexes", "rankTantalum"}
    step("/api/v1/social/profile", hid, {"pid": pid}, rform={"pid": rpid})
    step("/api/v1/social/profile", hid, {"pid": "nonsense"})
    step("/api/v1/achievements", hid, {"pid": pid, "ach": 2}, rform={"pid": rpid, "ach": 2})
    step("/api/v1/achievements", hid, {"pid": "nonsense"})
IGNORE[0] = set()
for hid in mid[:3]:                                      # what a player has looked at: a hidden achievement may follow
    for what in ("credits", "credits", "terms", "privacy", "lang:de", "lang:xx", "nonsense", ""):
        step("/api/v3/achievements/seen", hid, {"what": what})
    step("/api/v1/achievements", hid, {"ach": 2})
for hid in viewers[:6]:                                   # small reads
    step("/api/v3/campus/levels", hid, {})
    hx = c.execute("SELECT id FROM co_hexes WHERE hid=? AND op!='campus' LIMIT 2", (hid,)).fetchall()
    for (i,) in hx:
        step("/api/v3/hex/detail", hid, {"id": i})
    step("/api/v3/hex/detail", hid, {"id": 999999999})
    step("/api/v3/hex/detail", hid, {"id": "x"})
    for action in ("system_sell", "system_buy", "buy_order", "nonsense"):
        step("/api/v1/market/quote", hid, {"action": action, "item": "phones", "qty": 10, "price": 12.5})
    step("/api/v1/market/quote", hid, {"action": "system_sell", "item": "nonsense", "qty": 10})
    step("/api/v1/market/history", hid, {})
    step("/api/game/log", hid, {})
    step("/api/game/log", hid, {"offset": 5, "type": "survey"})
print(f"requests done {OK[0]}, refused {OK[1]}")
print(f"ranks: {len(viewers)} viewers, {total} comparisons, differences: {diffs}")
