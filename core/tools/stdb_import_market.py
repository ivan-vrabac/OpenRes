"""Loads the market of a SQLite game database into the SpacetimeDB database openres-market.
  python stdb_import_market.py <sqlite file> <base url> <token>"""
import json
import os
import sqlite3
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stdb_import import fnv1a

import httpx


def rows(c, sql):
    cur = c.execute(sql)
    names = [d[0] for d in cur.description]
    return [dict(zip(names, r)) for r in cur.fetchall()]


path, base, token = sys.argv[1], sys.argv[2], sys.argv[3]
c = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
orders = rows(c, "SELECT o.*, COALESCE(p.company_name, '') AS name FROM market_orders o LEFT JOIN players p ON p.hID = o.hid")
trades = rows(c, "SELECT ts, kind, item, qty, price, buyer_hid, seller_hid, tax, buy_order FROM market_trades")
tax = rows(c, "SELECT day, item, rate FROM market_tax")
days = rows(c, "SELECT day, item, sys_sell, sys_buy FROM market_days")
H = {"Authorization": "Bearer " + token, "Content-Type": "application/json"}
PARTS = int(os.environ.get("MARKET_PARTS", "8"))
part = lambda item: fnv1a(item.strip()) % PARTS  # noqa: E731
with httpx.Client(timeout=120) as cl:
    for k in range(PARTS):
        db = f"openres-m{k}"
        cl.post(f"{base}/v1/database/{db}/call/set_shard", headers=H, content=json.dumps([k]))
        mine = lambda rows: [r for r in rows if part(r["item"]) == k]  # noqa: E731
        o, t, x, d = mine(orders), mine(trades), mine(tax), mine(days)
        docs = [{"orders": o}] if o else []
        for i in range(0, len(t), 500):
            docs.append({"trades": t[i:i + 500]})
        for i in range(0, len(x), 500):
            docs.append({"tax": x[i:i + 500]})
        for i in range(0, len(d), 500):
            docs.append({"days": d[i:i + 500]})
        for doc in docs:
            r = cl.post(f"{base}/v1/database/{db}/call/import_market", headers=H, content=json.dumps([json.dumps(doc)]))
            if r.status_code != 200:
                print("failed", db, r.status_code, r.text[:100])
print(f"market: {len(orders)} orders, {len(trades)} trades, {len(tax)} tax rows, {len(days)} price days in {PARTS} databases")
