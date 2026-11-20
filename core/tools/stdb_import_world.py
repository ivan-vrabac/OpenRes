"""Loads the world read model (hexes, Campuses, moves, map versions, cloud counters) of a SQLite game database into the SpacetimeDB world
databases openres-w0 .. openres-w<W-1>. Each database owns the 0.1 degree cells whose hash falls to it.
  python stdb_import_world.py <sqlite file> <base url> <token> <W> [chunk]"""
import asyncio
import json
import math
import sqlite3
import sys

import httpx

sys.path.insert(0, 'P:/OpenRes/spike-stdb/tools')
from stdb_import import fnv1a  # noqa: E402

import hashlib, hmac  # noqa: E402
IKEY = hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()
CLOUD_SIZES = (0.002, 0.01, 0.05, 0.25, 1.0, 5.0)


def cell_of(lat, lng):
    """the 0.1 degree cell of a point (the same number as map_ver.cell)"""
    return (math.floor(lat * 10) + 900) * 4000 + math.floor(lng * 10) + 1800


def tile_shard(lat, lng, w):
    """the world database that owns the 0.1 degree cell of a point (the gateway uses the same function)"""
    return fnv1a(str(cell_of(lat, lng))) % w


def rows(c, sql):
    cur = c.execute(sql)
    names = [d[0] for d in cur.description]
    return [dict(zip(names, r)) for r in cur.fetchall()]


async def main():
    path, base, token, W = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
    chunk = int(sys.argv[5]) if len(sys.argv) > 5 else 1000
    c = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    hexes = rows(c, "SELECT h.id, h.hid, h.lat, h.lng, h.op, h.item, h.quality, h.lease_until, h.built_at, "
                    "(SELECT MAX(s.edu) FROM co_supervisors s WHERE s.hex_id = h.id) AS edu FROM co_hexes h")
    campuses = rows(c, "SELECT c.hid, c.campus_level AS level, c.campus_lat AS lat, c.campus_lng AS lng, p.company_name AS name, p.xp, "
                       "p.created_at FROM co_state c JOIN players p ON p.hID=c.hid WHERE c.campus_level>0 AND c.campus_lat IS NOT NULL")
    moves = rows(c, "SELECT m.hid, m.lat, m.lng, p.company_name AS name FROM co_moves m JOIN players p ON p.hID=m.hid")
    ver = rows(c, "SELECT cell, ver FROM map_ver")
    grid = rows(c, "SELECT level, cy, cx, n, slat, slng FROM hex_grid")
    per = [{"hexes": [], "campuses": [], "moves": [], "map_ver": [], "hex_grid": []} for _ in range(W)]
    for h in hexes:
        h["edu"] = -1 if h["edu"] is None else h["edu"]
        per[tile_shard(h["lat"], h["lng"], W)]["hexes"].append(h)
    for x in campuses:
        per[tile_shard(x["lat"], x["lng"], W)]["campuses"].append(x)
    for x in moves:
        per[tile_shard(x["lat"], x["lng"], W)]["moves"].append(x)
    for v in ver:                                   # a map version belongs to the tile of its 0.1 degree cell
        lat, lng = (v["cell"] // 4000 - 900) / 10, (v["cell"] % 4000 - 1800) / 10
        per[tile_shard(lat, lng, W)]["map_ver"].append(v)
    for g in grid:                                  # a cloud cell belongs to the tile of its south west corner
        z = CLOUD_SIZES[g["level"]]
        per[tile_shard(g["cy"] * z, g["cx"] * z, W)]["hex_grid"].append(g)
    docs = []                                       # (shard, document)
    for k in range(W):
        p = per[k]
        for key in ("hexes", "hex_grid"):
            for i in range(0, len(p[key]), chunk):
                docs.append((k, {key: p[key][i:i + chunk]}))
        docs.append((k, {"campuses": p["campuses"], "moves": p["moves"], "map_ver": p["map_ver"]}))
    H = {"Authorization": "Bearer " + token, "Content-Type": "application/json"}
    for k in range(W):                              # tell every world database its number (new hex ids carry it)
        httpx.post(f"{base}/v1/database/openres-w{k}/call/set_shard", headers=H, content=json.dumps([k]), timeout=60)
    sem = asyncio.Semaphore(16)
    async with httpx.AsyncClient(timeout=120) as cl:
        async def send(k, d):
            async with sem:
                r = await cl.post(f"{base}/v1/database/openres-w{k}/call/import_world", headers=H, content=json.dumps([json.dumps(d)]))
                if r.status_code != 200:
                    print("failed", k, r.status_code, r.text[:100])
        await asyncio.gather(*[send(k, d) for k, d in docs])
    # which world databases hold rows of each company: the relay needs it to clean up rows that moved to another database
    from stdb_import import shard_of
    masks = {}
    for k in range(W):
        for h in per[k]["hexes"]:
            masks[h["hid"]] = masks.get(h["hid"], 0) | (1 << k)
        for x in per[k]["campuses"]:
            masks[x["hid"]] = masks.get(x["hid"], 0) | (1 << k)
        for x in per[k]["moves"]:
            masks[x["hid"]] = masks.get(x["hid"], 0) | (1 << k)
    S = 16
    async with httpx.AsyncClient(timeout=120) as cl2:
        sem2 = asyncio.Semaphore(32)

        async def setmask(hid, mask):
            async with sem2:
                await cl2.post(f"{base}/v1/database/openres-s{shard_of(hid, S)}/route/outbox_mask?hid={hid}&mask={mask}", headers={**H, "x-internal": IKEY})
        await asyncio.gather(*[setmask(h, m) for h, m in masks.items()])
    print(f"world in {W} databases: {len(hexes)} hexes ({min(len(p['hexes']) for p in per)} to {max(len(p['hexes']) for p in per)} each), "
          f"{len(campuses)} campuses, {len(moves)} moves, {len(ver)} map versions, {len(grid)} cloud cells")

asyncio.run(main())
