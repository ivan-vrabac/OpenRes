"""Differential test of the market reads through the gateway: the real Python server (in process, time fixed) against the
SpacetimeDB market database + player shards put together by the gateway.
  python diff_market.py <sqlite file> <gateway url> <how many companies>"""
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
src, gw, count = sys.argv[1], sys.argv[2], int(sys.argv[3])
tmp = tempfile.mkdtemp(prefix="diff-market-")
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


def call(path, hid, form):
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
    elif a != b:
        out.append((path, a, b))


c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
owners = [r[0] for r in c.execute("SELECT DISTINCT hid FROM market_orders WHERE status='open'")]
others = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level>0 LIMIT 400")]
random.seed(5)
random.shuffle(others)
items_with_orders = [r[0] for r in c.execute("SELECT DISTINCT item FROM market_orders WHERE status='open'")]
players = owners[:count // 2] + others[:count - count // 2]
cases = []
for hid in players:
    cases.append(("/api/v1/market/overview", {}))
    cases.append(("/api/v1/market/mine", {}))
    for item in random.sample(items_with_orders, 2) + [random.choice(list(g.ITEM_NAMES))]:
        cases.append(("/api/v1/market/book", {"item": item}))
        cases.append(("/api/v3/sell/quote", {"item": item}))
    cases.append(("/api/v1/market/prices", {"item": random.choice(items_with_orders), "days": random.choice([7, 30, 365])}))
    cases.append(("/api/v1/market/book", {"item": "ta180m"}))
    cases.append(("/api/v3/sell/quote", {"item": "nonsense"}))
# the same list of cases per player
diffs = 0
shown = 0
n = 0
with httpx.Client(timeout=60) as cl:
    i = 0
    for hid in players:
        for path, form in cases[i:i + 9]:
            want = call(path, hid, form)
            r = cl.post(f"{gw}{path}", data={"sid": main.make_sid(hid), "now": NOW.isoformat(), **{k: str(v) for k, v in form.items()}})
            got = json.loads(zlib.decompress(r.content))
            out = []
            close(want, got, "", out)
            n += 1
            if out:
                diffs += 1
                if shown < 6:
                    shown += 1
                    print(f"DIFF {path} {form} {hid}:")
                    for p, a, b in out[:5]:
                        print("   ", p, "python:", str(a)[:80], "| rust:", str(b)[:80])
        i += 9
print(f"market: {n} answers compared, differences: {diffs}")
