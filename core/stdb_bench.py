"""Load test of the SpacetimeDB reducer HTTP path, players spread over several databases (shards).
  stdb_bench.py <base> <token> <players> <clients> <seconds> <mode> <reducer> <shards>
  mode: seed (seed_company for every player in its shard), run (call <reducer> with the hid [and now_ms for collect])
  Player i lives in database openres-s<i % shards>."""
import asyncio, json, random, sys, time
import aiohttp

base, token, players, clients, secs, mode = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), sys.argv[6]
reducer = sys.argv[7] if len(sys.argv) > 7 else "touch"
shards = int(sys.argv[8]) if len(sys.argv) > 8 else 1
H = {"Authorization": "Bearer " + token, "Content-Type": "application/json"}


def url(i, red):
    return f"{base}/v1/database/openres-s{i % shards}/call/{red}"


async def main():
    conn = aiohttp.TCPConnector(limit=0)
    async with aiohttp.ClientSession(connector=conn) as s:
        if mode == "seed":
            sem = asyncio.Semaphore(100)
            async def add(i):
                async with sem:
                    async with s.post(url(i, "seed_company"), headers=H, data=json.dumps([f"c{i}", 150])) as r:
                        await r.read()
            t = time.time()
            await asyncio.gather(*[add(i) for i in range(players)])
            print(f"seeded {players} companies of 150 hexes into {shards} databases in {time.time()-t:.1f}s")
            return
        lat = []; err = 0; end = time.time() + secs

        async def worker():
            nonlocal err
            while time.time() < end:
                i = random.randrange(players)
                hid = f"c{i}"
                args = [hid, int(time.time() * 1000) + 3600000] if reducer == "collect" else [hid]
                t = time.perf_counter()
                try:
                    if reducer == "route":          # the module's own HTTP route: no token check
                        q = f"{base}/v1/database/openres-s{i % shards}/route/collect?hid={hid}&now={int(time.time() * 1000) + 3600000}"
                        ctx = s.get(q)
                    else:
                        ctx = s.post(url(i, reducer), headers=H, data=json.dumps(args))
                    async with ctx as r:
                        await r.read()
                        if r.status != 200:
                            err += 1
                except Exception:
                    err += 1
                lat.append(time.perf_counter() - t)
        t0 = time.time()
        await asyncio.gather(*[worker() for _ in range(clients)])
        el = time.time() - t0
        lat.sort()
        n = len(lat)
        print(f"{clients} clients: {n/el:.0f} calls/s, errors {err}, p50 {lat[n//2]*1000:.1f} ms, p95 {lat[int(n*.95)]*1000:.1f} ms, p99 {lat[int(n*.99)]*1000:.1f} ms")

asyncio.run(main())
