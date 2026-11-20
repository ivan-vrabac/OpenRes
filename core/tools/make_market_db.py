"""Makes a test copy of the migrated data with open market orders (the production copy has none open), so the market reads can be compared:
  python make_market_db.py <in> <out>"""
import datetime
import random
import shutil
import sqlite3
import sys
import uuid

src, out = sys.argv[1], sys.argv[2]
shutil.copy(src, out)
c = sqlite3.connect(out)
random.seed(21)
sys.path.insert(0, "P:/OpenRes/repo-oss/server")
import gamedata as g  # noqa: E402

items = [i for i in g.ITEM_NAMES if i in g.PRICES and i not in g.UNTRADABLE]
hids = [r[0] for r in c.execute("SELECT hid FROM co_state WHERE campus_level>0 LIMIT 300")]
now = datetime.datetime.utcnow()
n = 0
for k in range(60):
    item = random.choice(items[:20])                 # a few items get several orders
    price = round(g.PRICES[item] * random.choice([0.5, 0.7, 0.9, 1.0, 1.1]), 2)
    qty = random.choice([10, 100, 1000, 25000])
    created = now - datetime.timedelta(hours=random.randint(1, 30), minutes=random.randint(0, 59))
    c.execute("INSERT INTO market_orders(id, hid, item, price, qty_total, qty_open, escrow, tax_rate, status, created_at, expires_at) "
              "VALUES(?,?,?,?,?,?,?,?,?,?,?)",
              (uuid.uuid4().hex, random.choice(hids), item, price, qty, qty - random.choice([0, 0, qty // 4]), price * qty, 0.15, "open",
               created.isoformat(), (now + datetime.timedelta(days=3)).isoformat()))
    n += 1
# a few trades today so the daily tax and the price charts have something to work with
for k in range(40):
    item = random.choice(items[:20])
    c.execute("INSERT INTO market_trades(ts, kind, item, qty, price, buyer_hid, seller_hid, tax, buy_order) VALUES(?,?,?,?,?,?,?,?,?)",
              ((now - datetime.timedelta(hours=random.randint(1, 100))).isoformat(), random.choice(["player", "system_sell"]), item,
               random.choice([5, 50, 500]), g.PRICES[item] * random.choice([0.9, 1.0, 1.1]), random.choice(hids), random.choice(hids), 0.0, None))
c.commit()
print("market test copy:", out, n, "open orders")
