"""Test of the move of hexes into compact rows on the dev stack: `snap` saves the old format rows, `publish` puts the new module over the databases in
place (no delete), `migrate` calls /migrate_hexes until nothing is left, `check` compares every hex with the snapshot.
  python hex_migration_test.py snap|publish|migrate|check <base url> <token>"""
import json
import hashlib
import hmac
import pickle
import sys

import httpx

cmd, base, tok = sys.argv[1], sys.argv[2], sys.argv[3]
H = {"Authorization": "Bearer " + tok}
cl = httpx.Client(timeout=600)
SNAP = "P:/OpenRes/loadtest/hex_snap.pkl"


def sql(db, q):
    r = cl.post(f"{base}/v1/database/{db}/sql", headers=H, content=q).json()[0]
    cols = [e["name"]["some"] for e in r["schema"]["elements"]]

    def dec(v):
        if isinstance(v, list) and len(v) == 2 and v[0] in (0, 1):
            return v[1] if v[0] == 0 else None
        return v
    return [dict(zip(cols, (dec(x) for x in row))) for row in r["rows"]]


def hex_codes():
    import re
    src = open("P:/OpenRes/spike-stdb/module/src/hexstore.rs", encoding="utf-8").read()
    ops = re.search(r"pub const OPS: \[&str; \d+\] = \[(.*?)\];", src, re.S).group(1)
    items = re.search(r"pub const ITEMS: \[&str; \d+\] = \[(.*?)\];", src, re.S).group(1)
    return re.findall(r'"([a-z_0-9]+)"', ops), re.findall(r'"([a-z_0-9]+)"', items)


def iso_us(v):
    if not v:
        return None
    import datetime
    d = datetime.datetime(1970, 1, 1) + datetime.timedelta(microseconds=v)
    return d.strftime("%Y-%m-%dT%H:%M:%S") + (".%06d" % d.microsecond if d.microsecond else "")


DBS_S = [f"openres-s{k}" for k in range(16)]
DBS_W = [f"openres-w{k}" for k in range(16)]

if cmd == "snap":
    snap = {"co": {d: sql(d, "SELECT * FROM co_hexes") for d in DBS_S}, "w": {d: sql(d, "SELECT * FROM w_hex") for d in DBS_W}}
    pickle.dump(snap, open(SNAP, "wb"))
    print("saved", sum(len(v) for v in snap["co"].values()), "player hexes and", sum(len(v) for v in snap["w"].values()), "world hexes")
elif cmd == "publish":
    wasm = open(sys.argv[4], "rb").read()
    bad = 0
    for d in DBS_S + DBS_W:
        r = cl.put(f"{base}/v1/database/{d}?host_type=Wasm", headers=H, content=wasm)
        if r.status_code != 200:
            bad += 1
            print(d, r.status_code, r.text[:300])
    print("published in place, failures:", bad)
elif cmd == "migrate":
    import subprocess
    key = subprocess.check_output([sys.executable, "P:/OpenRes/spike-stdb/tools/internal_key.py"]).decode().strip()
    for d in DBS_S + DBS_W:
        for _ in range(100):
            r = cl.post(f"{base}/v1/database/{d}/route/migrate_hexes?n=20000", headers={"x-internal": key}).json()
            if r["left"] == 0 and r["worldLeft"] == 0:
                break
    print("migrated")
elif cmd == "check":
    snap = pickle.load(open(SNAP, "rb"))
    ops, items = hex_codes()
    n = bad = 0
    for d, rows in snap["co"].items():
        new = {r["id"]: r for r in sql(d, "SELECT * FROM co_hex")}
        left = len(sql(d, "SELECT id FROM co_hexes"))
        if left:
            print(d, "old rows left", left)
            bad += 1
        if len(new) != len(rows):
            print(d, "count", len(new), "vs", len(rows))
            bad += 1
        for o in rows:
            r = new.get(o["id"])
            n += 1
            if not r:
                bad += 1
                continue
            got = {"hid": "%016x%016x" % (r["ha"], r["hb"]), "lat": r["lat"], "lng": r["lng"], "op": ops[r["op"] - 1], "item": items[r["item"] - 1] if r["item"] else None,
                   "quality": r["quality"], "built_at": iso_us(r["built"]) or "", "lease_until": iso_us(r["lease"])}
            want = {k: o[k] for k in got}
            if got != want:
                bad += 1
                if bad < 6:
                    print("DIFF", d, o["id"], got, want)
    for d, rows in snap["w"].items():
        new = {r["id"]: r for r in sql(d, "SELECT * FROM w_hexc")}
        left = len(sql(d, "SELECT id FROM w_hex"))
        if left:
            print(d, "old world rows left", left)
            bad += 1
        if len(new) != len(rows):
            print(d, "world count", len(new), "vs", len(rows))
            bad += 1
        for o in rows:
            r = new.get(o["id"])
            n += 1
            if not r:
                bad += 1
                continue
            got = {"hid": "%016x%016x" % (r["ha"], r["hb"]), "lat": r["lat"], "lng": r["lng"], "op": ops[r["op"] - 1], "item": items[r["item"] - 1] if r["item"] else None,
                   "quality": r["quality"], "built_at": iso_us(r["built"]) or "", "lease_until": iso_us(r["lease"]), "cell": r["cell"], "edu": r["edu"], "pending_at": iso_us(r["pending"])}
            want = {k: o[k] for k in got}
            if got != want:
                bad += 1
                if bad < 6:
                    print("DIFF world", d, o["id"], got, want)
    print("compared", n, "hexes, differences:", bad)
    print("ALL PASS" if bad == 0 else "SOME FAILED")
