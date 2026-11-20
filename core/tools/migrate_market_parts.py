"""One-time move of a live single market database (openres-market) into the item-split databases openres-m0..m<N-1> (no open fills or deliveries may be
in flight: stop the gateway first). The old database is left untouched.
  python migrate_market_parts.py <base url> <owner token> [parts=8]"""
import json
import os
import sys

import httpx

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stdb_import import fnv1a  # noqa: E402

base, token = sys.argv[1], sys.argv[2]
PARTS = int(sys.argv[3]) if len(sys.argv) > 3 else 8
H = {"Authorization": "Bearer " + token}
cl = httpx.Client(timeout=300)


def rows(table):
    r = cl.post(f"{base}/v1/database/openres-market/sql", headers=H, content=f"SELECT * FROM {table}").json()[0]
    cols = [e["name"]["some"] for e in r["schema"]["elements"]]

    def dec(v):
        if isinstance(v, list) and len(v) == 2 and v[0] in (0, 1):
            return v[1] if v[0] == 0 else None
        return v
    return [dict(zip(cols, (dec(x) for x in row))) for row in r["rows"]]


for t in ("m_fills", "m_deliveries"):
    pending = [x for x in rows(t) if x.get("state") in ("reserved", "held", "ready")]
    if pending:
        sys.exit(f"{len(pending)} open rows in {t}: wait until they are delivered, then run again")
orders, trades, tax, days = rows("market_orders"), rows("market_trades"), rows("market_tax"), rows("market_days")
part = lambda item: fnv1a(item.strip()) % PARTS  # noqa: E731
for k in range(PARTS):
    db = f"openres-m{k}"
    cl.post(f"{base}/v1/database/{db}/call/set_shard", headers={**H, "Content-Type": "application/json"}, content=json.dumps([k]))
    mine = lambda rs: [r for r in rs if part(r["item"]) == k]  # noqa: E731
    o, t, x, d = mine(orders), mine(trades), mine(tax), mine(days)
    docs = [{"orders": o}] if o else []
    for lst, name in ((t, "trades"), (x, "tax"), (d, "days")):
        for i in range(0, len(lst), 500):
            docs.append({name: lst[i:i + 500]})
    for doc in docs:
        r = cl.post(f"{base}/v1/database/{db}/call/import_market", headers={**H, "Content-Type": "application/json"}, content=json.dumps([json.dumps(doc)]))
        if r.status_code != 200:
            sys.exit(f"import failed {db} {r.status_code} {r.text[:100]}")
    print(db, len(o), "orders", len(t), "trades", len(x), "tax", len(d), "days")
print(f"moved {len(orders)} orders, {len(trades)} trades, {len(tax)} tax rows, {len(days)} price days")
