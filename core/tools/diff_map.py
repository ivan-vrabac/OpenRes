"""Differential test of /api/v3/map: the real Python server (in process, copy of the SQLite data) against the SpacetimeDB world database.
  python diff_map.py <sqlite file> <base url> <how many boxes>"""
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
src, base, count = sys.argv[1], sys.argv[2], int(sys.argv[3])
tmp = tempfile.mkdtemp(prefix="diff-map-")
work = os.path.join(tmp, "game.db")
shutil.copy(src, work)
os.environ.update({"DB_PATH": work, "LOG_FILE": os.path.join(tmp, "req.log"), "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0",
                   "STORE_PROOF": "off", "SESSION_SECRET": "loadtest-only-secret", "CAP_PER_MINUTE": "100000", "MAP_CAP_PER_MINUTE": "100000"})
os.chdir(SRV)
import main  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402
import sqlite3  # noqa: E402

client = TestClient(main.app)


def py_map(hid, form):
    r = client.post("/api/v3/map", data={"sid": main.make_sid(hid), **form})
    return json.loads(zlib.decompress(r.content))


def close(a, b, path, out):
    if isinstance(a, bool) or isinstance(b, bool):
        if a != b:
            out.append((path, a, b))
    elif isinstance(a, (int, float)) and isinstance(b, (int, float)):
        if not math.isclose(a, b, rel_tol=1e-9, abs_tol=1e-7):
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
    elif a != b:
        out.append((path, a, b))


def norm(res):
    """order that SQLite does not define: hexes by id, dots as pairs, clouds as triples"""
    res = dict(res)
    if isinstance(res.get("campuses"), list):     # equal level, invested and age: the order is not defined
        res["campuses"] = sorted(res["campuses"], key=lambda c: (not c["own"], -c["level"], c["name"]))
    if isinstance(res.get("hexes"), list):
        res["hexes"] = sorted(res["hexes"], key=lambda h: (h["id"] is None, h["id"] or 0, h["lat"], h["lng"]))
    for k, n in (("dots", 2), ("clouds", 3)):
        if isinstance(res.get(k), list):
            v = res[k]
            res[k] = [x for t in sorted(tuple(v[i:i + n]) for i in range(0, len(v), n)) for x in t]
    return res


c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
camps = c.execute("SELECT hid, campus_lat, campus_lng FROM co_state WHERE campus_level>0 AND campus_lat IS NOT NULL").fetchall()
random.seed(3)
random.shuffle(camps)
diffs = 0
shown = 0
kinds = {"close": 0, "dots": 0, "cloud": 0}
with httpx.Client(timeout=60) as cl:
    for hid, la, ln in camps[:count]:
        boxes = [("close", dict(south=la - 0.002, west=ln - 0.003, north=la + 0.002, east=ln + 0.003)),
                 ("close", dict(south=la - 0.004, west=ln - 0.004, north=la + 0.004, east=ln + 0.004)),
                 ("dots", dict(south=la - 0.05, west=ln - 0.06, north=la + 0.05, east=ln + 0.06, detail=0)),
                 ("cloud", dict(south=la - 0.15, west=ln - 0.2, north=la + 0.15, east=ln + 0.2, detail=0, cloud=random.choice([0, 1, 2, 3])))]
        for kind, form in boxes:
            want = norm(py_map(hid, {k: str(v) for k, v in form.items()}))
            r = cl.post(f"{base}/api/v3/map", data={"sid": main.make_sid(hid), **{k: str(v) for k, v in form.items()}})   # through the gateway, like the app
            got = norm(json.loads(zlib.decompress(r.content)))
            out = []
            close(want, got, "", out)
            kinds[kind] += 1
            if out:
                diffs += 1
                if shown < 5:
                    shown += 1
                    print(f"DIFF {kind} {hid} {form}:")
                    for p, a, b in out[:5]:
                        print("   ", p, "python:", str(a)[:80], "| rust:", str(b)[:80])
print(f"map: {sum(kinds.values())} boxes compared {kinds}, differences: {diffs}")
