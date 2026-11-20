"""Row counts and sums of the test databases of a SpacetimeDB instance (backup and restore proof).
  python bk_check.py <url> <token>"""
import hashlib
import json
import sys

import httpx

url, tok = sys.argv[1], sys.argv[2]
H = {"Authorization": "Bearer " + tok}
Q = {"openres-s0": ["players", "co_hexes", "co_stock", "ledger", "proto_log"], "openres-s1": ["players", "co_hexes", "co_stock"], "openres-s2": ["players", "co_hexes"],
     "openres-s3": ["players", "co_hexes"], "openres-w0": ["w_hex", "w_campus", "hex_grid"], "openres-w1": ["w_hex", "w_campus"],
     "openres-m0": ["market_orders", "market_trades", "market_tax"], "openres-m1": ["market_orders", "market_trades", "market_tax"]}
out = {}
for db, tables in Q.items():
    for t in tables:
        col = {"players": "hid", "co_hexes": "id", "co_stock": "id", "ledger": "id", "proto_log": "log_id", "w_hex": "id", "w_campus": "hid", "hex_grid": "id",
               "market_orders": "id", "market_trades": "id", "market_tax": "id"}[t]
        r = httpx.post(f"{url}/v1/database/{db}/sql", headers=H, content=f"SELECT {col} FROM {t}", timeout=300).json()
        out[f"{db}.{t}"] = len(r[0]["rows"])
    if db.startswith("openres-s"):
        r = httpx.post(f"{url}/v1/database/{db}/sql", headers=H, content="SELECT credits FROM players", timeout=120).json()
        out[f"{db}.sum_credits"] = sum(x[0] for x in r[0]["rows"])
print(json.dumps(out, sort_keys=True))
print("fingerprint", hashlib.sha1(json.dumps(out, sort_keys=True).encode()).hexdigest()[:12])
