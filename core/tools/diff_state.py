"""Differential test of /api/v3/state: the REAL Python server (in process, on a copy of the SQLite data, time fixed) against the
SpacetimeDB module (same data, same `now`). Three rounds per company: a collecting call, a call 60 s later (collects again) and
one 5 s after that (the "fresh" path that writes nothing).
  python diff_state.py <sqlite file> <base url> <shards> <how many companies>"""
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

import hashlib as _h, hmac as _m
IH = {"x-internal": _m.new(b"loadtest-only-secret", b"openres-internal", _h.sha256).hexdigest()}

SRV = "P:/OpenRes/repo-oss/server"
sys.path.insert(0, SRV)
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
from stdb_import import shard_of  # noqa: E402

src, base, shards, count = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
EP = sys.argv[5] if len(sys.argv) > 5 else "state"
EXTRA = json.loads(sys.argv[6]) if len(sys.argv) > 6 else {}
PYPATH = {"hex_list": "/api/v3/hex/list", "achievements": "/api/v1/achievements"}.get(EP, f"/api/v3/{EP}")
tmp = tempfile.mkdtemp(prefix="diff-state-")
work = os.path.join(tmp, "game.db")
shutil.copy(src, work)
os.environ.update({"DB_PATH": work, "LOG_FILE": os.path.join(tmp, "req.log"), "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0",
                   "STORE_PROOF": "off", "SESSION_SECRET": "diff-test-secret", "CAP_PER_MINUTE": "100000", "MAP_CAP_PER_MINUTE": "100000"})
os.chdir(SRV)
import main  # noqa: E402
import systems.company as co  # noqa: E402
from fastapi.testclient import TestClient  # noqa: E402

client = TestClient(main.app)
FIXED = [None]
co.utcnow = lambda: FIXED[0]
import econ  # noqa: E402
econ.utcnow = lambda: FIXED[0]
econ.utcnow_iso = lambda: FIXED[0].isoformat()


def iso(t):
    return t.isoformat()


def py_state(hid):
    r = client.post(PYPATH, data={"sid": main.make_sid(hid), **EXTRA})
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
            ta = datetime.datetime.fromisoformat(a.rstrip("Z"))
            tb = datetime.datetime.fromisoformat(b.rstrip("Z"))
            if abs((ta - tb).total_seconds()) > 5e-6:
                out.append((path, a, b))
        except ValueError:
            out.append((path, a, b))
    elif a != b:
        out.append((path, a, b))


def main_run():
    import sqlite3
    c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
    moving = {r[0] for r in c.execute("SELECT hid FROM co_moves")}
    hids = [r[0] for r in c.execute(
        "SELECT s.hid FROM co_state s WHERE s.campus_level>0 AND (SELECT COUNT(*) FROM co_hexes h WHERE h.hid=s.hid)>=3")]
    hids = [h for h in hids if h not in moving]
    random.seed(11)
    random.shuffle(hids)
    hids = hids[:count]
    t0 = datetime.datetime.utcnow() + datetime.timedelta(hours=2)
    rounds = [t0, t0 + datetime.timedelta(seconds=60), t0 + datetime.timedelta(seconds=65)]
    diffs = 0
    shown = 0
    with httpx.Client(timeout=60, headers=IH) as cl:
        for rnd, now in enumerate(rounds):
            FIXED[0] = now
            for hid in hids:
                want = py_state(hid)
                r = cl.get(f"{base}/v1/database/openres-s{shard_of(hid, shards)}/route/{EP}", params={"hid": hid, "now": iso(now), **EXTRA})
                got = r.json()
                if EP == "hex_list":                      # ties in the order are not defined: compare the same hexes
                    for x in (want, got):
                        x["hexes"] = sorted(x.get("hexes", []), key=lambda h: h["id"])
                out = []
                close(want, got, "", out)
                if out:
                    diffs += 1
                    if shown < 6:
                        shown += 1
                        print(f"DIFF round {rnd} {hid}:")
                        for p, a, b in out[:6]:
                            print("   ", p, "python:", str(a)[:70], "| rust:", str(b)[:70])
            print(f"round {rnd}: {len(hids)} companies, differences so far {diffs}")


main_run()
