"""Exports what the app needs to draw survey pictures itself (owner 2026-11-18): the noise tables of every field
(world.py: permutations, offsets, scale), which field and cut each item uses, and golden values to prove the Dart
code gives the server's numbers.

  python tools/export_survey_world.py <app dir>      -> <app>/assets/survey_world.json, <app>/test/survey_golden.json
"""
import hashlib
import json
import math
import random
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import world  # noqa: E402


def field_dump(f):
    return {"scale": f.scale, "octaves": len(f.perms),
            "perms": [[int(x) for x in p[:256]] for p in f.perms],
            "offsets": [[float(x) for x in o] for o in f.offsets]}


def main(app):
    app = Path(app)
    fields = {"sun": field_dump(world._sun_noise), "wind": field_dump(world._wind_noise)}
    items = {}
    for item, (_land, field, cut) in world._ITEMS.items():
        fields[field_name := "item-" + item] = field_dump(field)
        items[item] = {"field": field_name, "cut": cut}
    out = {"version": 1, "fields": fields, "items": items}
    (app / "assets").mkdir(parents=True, exist_ok=True)
    (app / "assets" / "survey_world.json").write_text(json.dumps(out, separators=(",", ":")))

    rnd = random.Random(7)
    layers = ["sun", "wind"] + list(items)
    points = []
    for _ in range(4000):
        lat, lng = rnd.uniform(-80, 80), rnd.uniform(-180, 180)
        what = rnd.choice(layers)
        v = world.sun(lat, lng) if what == "sun" else world.wind(lat, lng) if what == "wind" else world.quality(what, lat, lng)
        points.append([what, lat, lng, int(v)])
    grids = []
    for lat, lng, r, what in [(45.8131, 15.9772, 100, "iron_ore"), (45.8131, 15.9772, 500, "sun"), (-33.86, 151.21, 2000, "wind"),
                              (12.06, -18.06, 5000, rnd.choice(list(items))), (64.1, -21.9, 1000, rnd.choice(list(items)))]:
        v, clat, clng, step, n = world.survey_grid(what, lat, lng, r)
        grids.append({"what": what, "lat": lat, "lng": lng, "r": r, "n": n, "step": step, "clat": clat, "clng": clng,
                      "sha256": hashlib.sha256(v.tobytes()).hexdigest()})   # a hash: a 5 km picture is 261,000 bytes
    (app / "test").mkdir(parents=True, exist_ok=True)
    (app / "test" / "survey_golden.json").write_text(json.dumps({"points": points, "grids": grids}, separators=(",", ":")))
    print("items", len(items), "fields", len(fields), "points", len(points), "grids", len(grids))


if __name__ == "__main__":
    main(sys.argv[1])
