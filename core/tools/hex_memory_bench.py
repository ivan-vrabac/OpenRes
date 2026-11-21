"""Memory per hex, old rows against compact rows (dev stack): publishes the module to a fresh database, seeds companies x hexes with dev_seed, and reads the
memory of the stdb container before and after. python hex_memory_bench.py <name> <wasm> <calls>"""
import json
import subprocess
import sys
import time

import httpx

name, wasm, calls = sys.argv[1], sys.argv[2], int(sys.argv[3])
U = "http://192.168.100.254:3000"
H = {"Authorization": "Bearer " + open("P:/OpenRes/spike-stdb/stdb_token.txt").read().strip()}


def mem():
    out = subprocess.check_output(["docker", "stats", "--no-stream", "--format", "{{.MemUsage}}", "stdb"]).decode().split("/")[0].strip()
    n, u = float("".join(c for c in out if c.isdigit() or c == ".")), out.lstrip("0123456789.")
    return n * {"B": 1, "KiB": 1 / 1024, "MiB": 1, "GiB": 1024}[u] if u != "B" else n / 1e6


httpx.delete(f"{U}/v1/database/{name}", headers=H)
r = httpx.put(f"{U}/v1/database/{name}?host_type=Wasm", headers=H, content=open(wasm, "rb").read(), timeout=120)
print("published", r.status_code)
time.sleep(3)
before = mem()
for i in range(calls):
    r = httpx.post(f"{U}/v1/database/{name}/call/dev_seed", headers={**H, "Content-Type": "application/json"}, content=json.dumps([f"b{i}-", 0, 100, 150]), timeout=300)
    if r.status_code != 200:
        print("seed failed", r.status_code, r.text[:200])
        break
time.sleep(5)
after = mem()
n = calls * 100 * 150
print(f"{name}: {n} hexes, memory {before:.0f} MiB -> {after:.0f} MiB, {(after - before) * 1048576 / n:.0f} bytes per hex")
