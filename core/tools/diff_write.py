"""Differential test of WRITE endpoints: the real Python server (in process, time fixed) and the gateway into SpacetimeDB get the same
requests; the answers are compared, and so is the company's state afterwards (the /state, /supervisors and /achievements answers).
  python diff_write.py <sqlite file> <gateway url> <endpoint: storage|campus|supplies> <how many companies>"""
import datetime
import json
import math
import os
import random
import shutil
import sys
import tempfile
import zlib

import httpx

SRV = "P:/OpenRes/repo-oss/server"
sys.path.insert(0, SRV)
src, gw, which, count = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
tmp = tempfile.mkdtemp(prefix="diff-write-")
work = os.path.join(tmp, "game.db")
shutil.copy(src, work)
os.environ.update({"DB_PATH": work, "LOG_FILE": os.path.join(tmp, "req.log"), "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0",
                   "STORE_PROOF": "off", "SESSION_SECRET": "loadtest-only-secret", "CAP_PER_MINUTE": "100000", "MAP_CAP_PER_MINUTE": "100000"})
os.chdir(SRV)
import main  # noqa: E402
import econ  # noqa: E402
import systems.company as co  # noqa: E402
import gamedata as g  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402
import sqlite3  # noqa: E402

client = TestClient(main.app)
NOW = datetime.datetime.utcnow() + datetime.timedelta(hours=2)
co.utcnow = lambda: NOW
econ.utcnow = lambda: NOW
econ.utcnow_iso = lambda: NOW.isoformat()


def py(path, hid, form):
    r = client.post(path, data={"sid": main.make_sid(hid), **form})
    return json.loads(zlib.decompress(r.content))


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


c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
real = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level BETWEEN 1 AND 49 ORDER BY hid LIMIT 60")]
clones = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level=50 ORDER BY hid LIMIT 100")]
random.seed(9)
goods = {}
for need, (_n, gs) in g.SUPPLY_NEEDS.items():
    goods[need] = list(gs)
plan = []
if which == "storage":
    plan = [("/api/v3/storage/upgrade", h, {}) for h in clones[:count]]
elif which == "campus":
    plan = [("/api/v3/campus/upgrade", h, {}) for h in real[:count]] + [("/api/v3/campus/upgrade", h, {}) for h in clones[50:54]]
elif which == "supplies":
    for h in (clones[60:60 + count // 2] + real[40:40 + count // 2]):
        need = random.choice(list(goods))
        plan.append(("/api/v3/supplies/give", h, {"need": need, "item": random.choice(goods[need]), "qty": random.choice([1, 50, 100000])}))
        plan.append(("/api/v3/supplies/give", h, {"need": need, "item": goods[need][0], "qty": 5}))      # a second feeding of the same bar
    plan.append(("/api/v3/supplies/give", real[45], {"need": "nonsense", "item": "meals", "qty": 5}))
elif which in ("supervisors", "education"):
    for h in clones[:count]:
        hx = [r[0] for r in c.execute("SELECT id FROM co_hexes WHERE hid=? AND op!='campus' ORDER BY id LIMIT 4", (h,))]
        sp = [r[0] for r in c.execute("SELECT id FROM co_supervisors WHERE hid=? ORDER BY id LIMIT 4", (h,))]
        if which == "supervisors" and len(hx) >= 2 and sp:
            plan += [("/api/v3/supervisors/assign", h, {"hex": hx[0]}),
                     ("/api/v3/supervisors/assign", h, {"hex": hx[1], "sup": sp[1]}),
                     ("/api/v3/supervisors/assign", h, {"hex": hx[0], "sup": sp[1]}),
                     ("/api/v3/supervisors/assign", h, {"hex": 99999999999}),
                     ("/api/v3/supervisors/unassign", h, {"hex": hx[0]}),
                     ("/api/v3/supervisors/unassign", h, {"hex": hx[0]})]
        elif which == "education" and sp:
            plan += [("/api/v3/education/start", h, {"sup": sp[0]}),
                     ("/api/v3/education/start", h, {"sup": sp[0]}),
                     ("/api/v3/education/start", h, {"sup": sp[1]}),
                     ("/api/v3/education/start", h, {"sup": sp[2]}),
                     ("/api/v3/education/cancel", h, {"sup": sp[0]}),
                     ("/api/v3/education/cancel", h, {"sup": sp[1]}),
                     ("/api/v3/education/cancel", h, {"sup": sp[3]})]
elif which == "misc":
    for h in clones[:count]:
        sp = [r[0] for r in c.execute("SELECT id FROM co_supervisors WHERE hid=? ORDER BY id LIMIT 6", (h,))]
        if len(sp) >= 4:
            plan += [("/api/v3/education/start", h, {"sup": sp[0]}), ("/api/v3/education/start", h, {"sup": sp[1]}), ("/api/v3/education/start", h, {"sup": sp[2]}),
                     ("/api/v3/education/order", h, {"sups": f"{sp[2]},{sp[1]}"}), ("/api/v3/education/order", h, {"sups": f"{sp[1]}"}),
                     ("/api/v3/education/order", h, {"sups": f"{sp[1]},{sp[1]}"}), ("/api/v3/education/order", h, {"sups": ""})]
        plan += [("/api/v3/darkmatter", h, {}), ("/api/v3/darkmatter/invest", h, {}), ("/api/v3/darkmatter/invest", h, {}), ("/api/v3/luxury", h, {})]
elif which == "streak":
    for h in clones[:count // 2] + real[:count // 2]:
        plan += [("/api/v3/streak/claim", h, {}), ("/api/v3/streak/claim", h, {})]
elif which == "plants":
    keys = list(g.FACTORIES)
    for h in clones[:count // 2] + real[:count // 2]:
        k1, k2 = random.sample(keys, 2)
        n1 = len(g.FACTORIES[k1][3])
        plan += [("/api/v3/plants/build", h, {"key": k1}), ("/api/v3/plants/build", h, {"key": k1}),
                 ("/api/v3/plants/upgrade", h, {"key": k1}), ("/api/v3/plants/upgrade", h, {"key": k2}),
                 ("/api/v3/plants/recipe", h, {"key": k1, "recipe": random.randint(0, n1 - 1)}),
                 ("/api/v3/plants/recipe", h, {"key": k1, "recipe": 99}),
                 ("/api/v3/plants/mix", h, {"key": k1, "recipes": ",".join(str(i) for i in range(min(n1, 3)))}),
                 ("/api/v3/plants/mix", h, {"key": k1, "recipes": "0,0"}),
                 ("/api/v3/plants/mix", h, {"key": k1, "recipes": "x"}),
                 ("/api/v3/plants/run", h, {"key": k1, "on": 0}), ("/api/v3/plants/run", h, {"key": k1, "on": 1}),
                 ("/api/v3/plants/run", h, {"key": k1, "on": 5}), ("/api/v3/plants/build", h, {"key": "nonsense"})]
diffs = shown = 0
n = 0
ok = fail = 0
with httpx.Client(timeout=120) as cl:
    for path, hid, form in plan:
        want = py(path, hid, form)
        r = cl.post(f"{gw}{path}", data={"sid": main.make_sid(hid), "now": NOW.isoformat(), **{k: str(v) for k, v in form.items()}})
        got = json.loads(zlib.decompress(r.content))
        ok += want.get("err") == 0
        fail += want.get("err") != 0
        checks = [("answer", want, got)]
        # the state afterwards, a minute later (so a collect happens in both)
        later = (NOW + datetime.timedelta(seconds=60))
        co.utcnow = lambda: later
        econ.utcnow = lambda: later
        for ep in (("state", "plants") if which == "plants" else ("state", "streak") if which == "streak" else ("state", "supervisors", "luxury", "darkmatter") if which == "misc" else ("state", "supervisors")):
            w2 = py(f"/api/v3/{ep}", hid, {})
            g2 = json.loads(zlib.decompress(cl.post(f"{gw}/api/v3/{ep}", data={"sid": main.make_sid(hid), "now": later.isoformat()}).content))
            checks.append((ep, w2, g2))
        co.utcnow = lambda: NOW
        econ.utcnow = lambda: NOW
        def norm(x):
            """supervisor ids are opaque (the Python server counts them in one table, a shard makes its own): compare by rank"""
            if isinstance(x, dict) and isinstance(x.get("supervisors"), list) and x["supervisors"] and isinstance(x["supervisors"][0], dict) and "id" in x["supervisors"][0]:
                ids = sorted(s_["id"] for s_ in x["supervisors"])
                rank = {v: i for i, v in enumerate(ids)}
                x = dict(x)
                x["supervisors"] = [dict(s_, id=rank[s_["id"]]) for s_ in x["supervisors"]]
                x["queue"] = [dict(q, sup=rank.get(q["sup"], q["sup"])) for q in x.get("queue", [])]
            return x
        checks = [(nm, norm(a_), norm(b_)) for nm, a_, b_ in checks]
        for name, a, b in checks:
            out = []
            close(a, b, "", out)
            n += 1
            if out:
                diffs += 1
                if shown < 6:
                    shown += 1
                    print(f"DIFF {path} {form} {hid} [{name}]:")
                    if name == "answer":
                        print("    python:", json.dumps(a)[:300]); print("    rust:  ", json.dumps(b)[:300])
                    for p, x, y in out[:5]:
                        print("   ", p, "python:", str(x)[:80], "| rust:", str(y)[:80])
print(f"{which}: {len(plan)} requests ({ok} done, {fail} refused), {n} comparisons, differences: {diffs}")
