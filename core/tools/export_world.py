"""Exports the noise tables of the Python world generator (permutations and offsets of every Field) for the Rust port.
  python export_world.py <out json>"""
import json
import os
import sys

sys.path.insert(0, "P:/OpenRes/repo-oss/server")
os.chdir("P:/OpenRes/repo-oss/server")
import world as w  # noqa: E402
import gamedata as g  # noqa: E402

fields = {"land-mineral": w._mineral, "land-forest": w._forest, "land-agri": w._agri, "sun": w._sun_noise, "wind": w._wind_noise}
items = {}
for item, (land_req, f, cut) in w._ITEMS.items():
    fields["item-" + item] = f
    items[item] = {"land": land_req, "cut": cut}


def dump(f):
    return {"scale": f.scale, "perms": [[int(x) for x in p[:256]] for p in f.perms], "offsets": [[float(x) for x in o] for o in f.offsets]}


out = {"fields": {k: dump(v) for k, v in fields.items()}, "items": items,
       "item_order": list(w._ITEMS), "gentle_min": w.GENTLE_MIN,
       "ops": {op: {"land": land, "unlock": unlock, "items": {i: [t, r] for i, (t, r) in its.items()}} for op, (_n, land, its, unlock) in g.OPERATIONS.items()},
       "energy": g.ENERGY}
json.dump(out, open(sys.argv[1], "w"))
print("world tables:", len(fields), "fields,", len(items), "items ->", sys.argv[1])
