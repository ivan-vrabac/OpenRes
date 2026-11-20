"""World generator differential test: random points (at: land, item qualities, sun, wind), survey pictures and countries,
Python world.py / countries.py against the gateway's Rust port (/_w/..., ALLOW_TEST_NOW=1).
  python diff_world.py <gateway url> <points> <surveys> <countries>"""
import base64
import json
import os
import random
import sys

import httpx

sys.path.insert(0, "P:/OpenRes/repo-oss/server")
os.chdir("P:/OpenRes/repo-oss/server")
import world as w  # noqa: E402
import countries  # noqa: E402

gw, npts, nsur, ncc = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
random.seed(5)
cl = httpx.Client(timeout=300)


def spots(n):
    out = []
    for _ in range(n):
        r = random.random()
        if r < 0.5:       # on the populated world
            out.append((random.uniform(-55, 70), random.uniform(-170, 175)))
        elif r < 0.8:     # Croatia and neighbours, where the players are
            out.append((random.uniform(42, 47), random.uniform(13, 20)))
        else:
            out.append((random.uniform(-90, 90), random.uniform(-180, 180)))
    return out


bad = 0
for lat, lng in spots(npts):
    want = w.at(lat, lng)
    got = cl.get(f"{gw}/_w/at", params={"lat": lat, "lng": lng}).json()
    gi = {k: v for k, v in got["items"]}
    if (want["land"], want["items"], want["sun"], want["wind"]) != (got["land"], gi, got["sun"], got["wind"]):
        bad += 1
        if bad <= 5:
            d = {k: (want["items"].get(k), gi.get(k)) for k in set(want["items"]) | set(gi) if want["items"].get(k) != gi.get(k)}
            print("AT DIFF", lat, lng, want["land"], got["land"], want["sun"], got["sun"], want["wind"], got["wind"], d)
print(f"points: {npts} compared, differences: {bad}")
bad = 0
total_px = diff_px = 0
for lat, lng in spots(nsur):
    what = random.choice(["land", "sun", "wind", "iron_ore", "wheat", "gold_ore", "clay", "eggs"])
    what = what if what in ("land", "sun", "wind") or what in w.items() else "land"
    radius = random.choice([50, 100, 300, 1000, 2500])
    v, clat, clng, step, n = w.survey_grid(what, lat, lng, radius)
    got = cl.get(f"{gw}/_w/survey", params={"lat": lat, "lng": lng, "radius": radius, "what": what}).json()
    gv = base64.b64decode(got["values"])
    wv = v.tobytes()
    nd = sum(1 for a, b in zip(wv, gv) if a != b) if len(wv) == len(gv) else len(wv)
    total_px += len(wv)
    diff_px += nd
    if (n, step) != (got["n"], got["step"]) or abs(clat - got["clat"]) > 1e-9 or abs(clng - got["clng"]) > 1e-9 or nd:
        bad += 1
        if bad <= 5:
            print("SURVEY DIFF", what, lat, lng, radius, (n, step, clat, clng), (got["n"], got["step"], got["clat"], got["clng"]), "pixels differing:", nd)
print(f"surveys: {nsur} compared ({total_px} pixels, {diff_px} differ), differences: {bad}")
bad = 0
for lat, lng in spots(ncc):
    want = countries.country_at(lat, lng)
    got = cl.get(f"{gw}/_w/country", params={"lat": lat, "lng": lng}).json()["cc"]
    if want != got:
        bad += 1
        if bad <= 8:
            print("COUNTRY DIFF", lat, lng, want, got)
print(f"countries: {ncc} compared, differences: {bad}")
