"""Imports the identity tables of the old server's SQLite file into the identity database (openres-identity).
  python stdb_import_identity.py <sqlite file> <stdb url>"""
import hashlib
import hmac
import json
import os
import sqlite3
import sys

import httpx

src, url = sys.argv[1], sys.argv[2]
secret = os.environ.get("SESSION_SECRET", "loadtest-only-secret").encode()
key = hmac.new(secret, b"openres-internal", hashlib.sha256).hexdigest()
c = sqlite3.connect(f"file:{src}?mode=ro", uri=True)
c.row_factory = sqlite3.Row
cl = httpx.Client(timeout=300, headers={"x-internal": key})
TABLES = [("accounts", "SELECT hID, company_name, created_at, name_changes, delete_at FROM players"), ("auth_identities", "SELECT * FROM auth_identities"),
          ("player_auth", "SELECT * FROM player_auth"), ("legal_acceptance", "SELECT * FROM legal_acceptance"), ("contact_messages", "SELECT * FROM contact_messages"),
          ("player_bans", "SELECT * FROM player_bans"), ("player_devices", "SELECT * FROM player_devices"), ("cheat_signals", "SELECT * FROM cheat_signals"),
          ("reports", "SELECT * FROM reports"), ("mod_settings", "SELECT * FROM mod_settings"), ("mod_log", "SELECT * FROM mod_log"), ("co_integrity", "SELECT * FROM co_integrity"),
          ("app_attest_keys", "SELECT key_id, hid, lower(hex(point)) AS point, created, COALESCE(counter, 0) AS counter FROM app_attest_keys"),
          ("store_proofs", "SELECT * FROM store_proofs")]
total = 0
for table, sql in TABLES:
    try:
        rows = [dict(r) for r in c.execute(sql)]
    except sqlite3.OperationalError:
        continue
    for i in range(0, len(rows), 500):
        r = cl.post(f"{url}/v1/database/openres-identity/route/id", content=json.dumps({"op": "import", "table": table, "rows": rows[i:i + 500]}))
        total += r.json().get("imported", 0)
print("identity rows imported:", total)
