"""Makes a test copy where companies can afford and do the write actions (materials, storage level, goods for the staff):
  python make_write_db.py <in> <out>"""
import shutil
import sqlite3
import sys

src, out = sys.argv[1], sys.argv[2]
shutil.copy(src, out)
c = sqlite3.connect(out)
sys.path.insert(0, "P:/OpenRes/repo-oss/server")
import gamedata as g  # noqa: E402

import random
random.seed(4)
pool = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level=50 ORDER BY hid LIMIT 160")]
for hid in pool[:60]:                    # sixty companies at lower Campus levels, to upgrade
    c.execute("UPDATE co_state SET campus_level=? WHERE hid=?", (random.randint(2, 30), hid))
real = [r for r in c.execute("SELECT hid, campus_level FROM co_state WHERE campus_level BETWEEN 1 AND 49 ORDER BY hid LIMIT 60")]
clones = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level=50 ORDER BY hid LIMIT 100")]
goods = sorted({i for _n, gs in g.SUPPLY_NEEDS.values() for i in gs} | {'books', 'fish_products', 'grocery_packs', 'juice', 'furniture', 'meals', 'clothing', 'sweets', 'phones', 'laptops', 'medical_devices'})


def give(hid, item, qty):
    c.execute("INSERT INTO co_stock(hid, item, qty) VALUES(?,?,?) ON CONFLICT(hid, item) DO UPDATE SET qty=excluded.qty", (hid, item, qty))


for hid, lv in real:
    need = g.campus_upgrade(lv)
    c.execute("UPDATE co_state SET storage_level=MAX(storage_level, ?) WHERE hid=?", (need["storage"], hid))
    for item, q in need["materials"].items():
        give(hid, item, q * 2 + 5.5)
    for item in goods:
        give(hid, item, 1e6)
for hid in clones:
    c.execute("UPDATE co_state SET storage_level=25 WHERE hid=?", (hid,))      # room for the goods (and for the market tests)
    for item in goods:
        give(hid, item, 1e6)
nid = 9_000_000
for hid in clones:                       # staff for the supervisor and education tests
    for _ in range(5):
        nid += 1
        c.execute("INSERT INTO co_supervisors(id, hid, edu, hex_id) VALUES(?,?,?,NULL)", (nid, hid, random.randint(0, 4)))
for _i, hid in enumerate(clones[:6]):                   # companies that can research dark matter: everyone fully educated, Ta-180m in storage
    c.execute("UPDATE co_supervisors SET edu=4 WHERE hid=?", (hid,))
    give(hid, "ta180m", 20000.5)
    c.execute("INSERT INTO co_luxury(hid, produced, invested) VALUES(?,?,0) ON CONFLICT(hid) DO UPDATE SET produced=excluded.produced", (hid, 1234.5 + _i * 10))
c.execute("UPDATE players SET credits=5000000000")
c.commit()
print("write test copy:", out, len(real), "real companies below level 50,", len(clones), "level 50 companies")
