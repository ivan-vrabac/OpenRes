"""Row counts and sums of the test databases of a SpacetimeDB instance (backup and restore proof).
  python bk_check.py <url> <token>"""
import hashlib
import json
import sys

import httpx

url, tok = sys.argv[1], sys.argv[2]
H = {"Authorization": "Bearer " + tok}
Q = {"openres-s0": ["players", "co_hex", "co_stock", "ledger", "proto_log"], "openres-s1": ["players", "co_hex", "co_stock"], "openres-s2": ["players", "co_hex"],
     "openres-s3": ["players", "co_hex"], "openres-w0": ["w_hexc", "w_campus", "hex_grid"], "openres-w1": ["w_hexc", "w_campus"],
     "openres-m0": ["market_orders", "market_trades", "market_tax"], "openres-m1": ["market_orders", "market_trades", "market_tax"]}
out = {}
for db, tables in Q.items():
    for t in tables:
        col = {"players": "hid", "co_hex": "id", "co_stock": "id", "ledger": "id", "proto_log": "log_id", "w_hexc": "id", "w_campus": "hid", "hex_grid": "id",
               "market_orders": "id", "market_trades": "id", "market_tax": "id"}[t]
        r = httpx.post(f"{url}/v1/database/{db}/sql", headers=H, content=f"SELECT {col} FROM {t}", timeout=300).json()
        out[f"{db}.{t}"] = len(r[0]["rows"])
    if db.startswith("openres-s"):
        r = httpx.post(f"{url}/v1/database/{db}/sql", headers=H, content="SELECT credits FROM players", timeout=120).json()
        out[f"{db}.sum_credits"] = sum(x[0] for x in r[0]["rows"])
print(json.dumps(out, sort_keys=True))
print("fingerprint", hashlib.sha1(json.dumps(out, sort_keys=True).encode()).hexdigest()[:12])
