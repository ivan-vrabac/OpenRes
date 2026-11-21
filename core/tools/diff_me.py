"""Differential test: the answers of the SpacetimeDB routes against the Python server's rules, on the same data.
  python diff_me.py <sqlite file> <base url> <shards>"""
import asyncio
import json
import sqlite3
import sys

import httpx

import hashlib as _h, hmac as _m
IH = {"x-internal": _m.new(b"loadtest-only-secret", b"openres-internal", _h.sha256).hexdigest()}

sys.path.insert(0, 'P:/OpenRes/spike-stdb/tools')
from stdb_import import shard_of  # noqa: E402


async def main():
    path, base, shards = sys.argv[1], sys.argv[2], int(sys.argv[3])
    c = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    players = c.execute("SELECT hID, company_name, credits, country_code FROM players").fetchall()
    campus = {r[0]: r[1] for r in c.execute("SELECT hid, campus_level FROM co_state")}
    bad = 0
    sem = asyncio.Semaphore(64)
    async with httpx.AsyncClient(timeout=30, limits=httpx.Limits(max_connections=64), headers=IH) as cl:
        async def one(p):
            nonlocal bad
            hid, name, credits, cc = p
            # what the Python server's /api/v3/me answers (company.py: me)
            want = {"err": 0, "hID": hid, "name": name, "credits": int(credits or 0), "country": cc or "",
                    "campusLevel": campus.get(hid, 0)}
            async with sem:
                r = await cl.get(f"{base}/v1/database/openres-s{shard_of(hid, shards)}/route/me", params={"hid": hid})
            got = r.json()
            if got != want:
                bad += 1
                if bad <= 3:
                    print("DIFF", want, got)
        await asyncio.gather(*[one(p) for p in players])
        print(f"me: {len(players)} companies compared, {bad} differ")
        # the catalog: the very bytes of the Python payload
        r = await cl.get(f"{base}/v1/database/openres-s0/route/catalog")
        mine = open('P:/OpenRes/spike-stdb/module/src/catalog.json', encoding='utf-8').read()
        print("catalog identical to the Python payload:", r.text == mine, len(r.text))

asyncio.run(main())
