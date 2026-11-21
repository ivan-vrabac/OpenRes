"""Core -> SQLite: writes the game data of the SpacetimeDB databases back into a SQLite file of the Python server (the ROLLBACK path:
if the new core has to be given up, the old server starts again on this file). Tables are replaced completely.
  python export_to_sqlite.py <sqlite file> <base url> <token> [shards=16]
The file must be a copy of the Python server's database (it keeps the identity tables: accounts, legal, devices ...)."""
import json
import sqlite3
import sys

import httpx

path, base, token = sys.argv[1], sys.argv[2], sys.argv[3]
SHARDS = int(sys.argv[4]) if len(sys.argv) > 4 else 16
MPARTS = int(__import__("os").environ.get("MARKET_PARTS", "8"))
H = {"Authorization": "Bearer " + token}
cl = httpx.Client(timeout=600)


def rows(db, table):
    r = cl.post(f"{base}/v1/database/{db}/sql", headers=H, content=f"SELECT * FROM {table}").json()[0]
    cols = [e["name"]["some"] for e in r["schema"]["elements"]]

    def dec(v):
        if isinstance(v, list) and len(v) == 2 and v[0] in (0, 1):          # Option: [0, value] is Some, [1, []] is None
            return v[1] if v[0] == 0 else None
        return v
    return [dict(zip(cols, (dec(x) for x in row))) for row in r["rows"]]


def hex_codes():
    """the operation and item code lists of the module (module/src/hexstore.rs): the compact hex rows store their positions"""
    import re
    src = open("P:/OpenRes/spike-stdb/module/src/hexstore.rs", encoding="utf-8").read()
    ops = re.search(r"pub const OPS: \[&str; \d+\] = \[(.*?)\];", src, re.S).group(1)
    items = re.search(r"pub const ITEMS: \[&str; \d+\] = \[(.*?)\];", src, re.S).group(1)
    return re.findall(r'"([a-z_0-9]+)"', ops), re.findall(r'"([a-z_0-9]+)"', items)


def iso_us(v):
    """microseconds since 1970 as the game writes a date (none for 0)"""
    if not v:
        return None
    import datetime
    d = datetime.datetime(1970, 1, 1) + datetime.timedelta(microseconds=v)
    return d.strftime("%Y-%m-%dT%H:%M:%S") + (".%06d" % d.microsecond if d.microsecond else "")


def hex_rows(db):
    """the hexes of a player shard as the Python server keeps them: the compact rows (co_hex) and any old format rows not moved yet"""
    ops, items = hex_codes()
    out = []
    for r in rows(db, "co_hex"):
        out.append({"id": r["id"], "hid": "%016x%016x" % (r["ha"], r["hb"]), "lat": r["lat"], "lng": r["lng"], "op": ops[r["op"] - 1],
                    "item": items[r["item"] - 1] if r["item"] else None, "quality": r["quality"], "built_at": iso_us(r["built"]) or "", "lease_until": iso_us(r["lease"])})
    return out + rows(db, "co_hexes")


# core table -> (sqlite table, {core column: sqlite column}); columns not listed keep their name, "-" drops a column
MAP = {
    "players": ("players", {"hid": "hID", "pos_lat": "pos_lat", "pos_lng": "pos_lng", "pos_at": "pos_at"}),
    "co_state": ("co_state", {}), "co_moves": ("co_moves", {"cc": "-", "ids": "-"}), "co_hexes": ("co_hexes", {}),
    "co_supervisors": ("co_supervisors", {}), "co_supplies": ("co_supplies", {"id": "-"}), "co_education": ("co_education", {}),
    "co_stock": ("co_stock", {"id": "-"}), "co_carry": ("co_carry", {"id": "-"}), "co_plants": ("co_plants", {"id": "-"}),
    "co_luxury": ("co_luxury", {}), "ach_rows": ("achievements", {"id": "-"}), "ach_seen": ("ach_seen", {"id": "-"}),
    "daily_quests": ("daily_quests", {}), "delivery_quests": ("delivery_quests", {}), "player_activity": ("player_activity", {"key": "-"}),
    "player_public": ("player_public", {}), "proto_log": ("proto_log", {}),
}
MARKET = {"market_orders": ("market_orders", {"name": "-"}), "market_trades": ("market_trades", {}), "market_tax": ("market_tax", {"id": "-"}),
          "market_days": ("market_days", {"id": "-"})}

db = sqlite3.connect(path)
db.execute("PRAGMA foreign_keys=OFF")
have = {r[0] for r in db.execute("SELECT name FROM sqlite_master WHERE type='table'")}


def put(table, mapping, data):
    cols_sql = [r[1] for r in db.execute(f'PRAGMA table_info("{table}")')]
    n = 0
    for row in data:
        rec = {}
        for k, v in row.items():
            tgt = mapping.get(k, k)
            if tgt == "-" or tgt not in cols_sql:
                continue
            rec[tgt] = v
        if not rec:
            continue
        db.execute(f'INSERT OR REPLACE INTO "{table}"({",".join(rec)}) VALUES({",".join("?" * len(rec))})', list(rec.values()))
        n += 1
    return n


total = {}
# companies made after the switch exist only in the identity database and the shards: their player row is made first
for a in rows("openres-identity", "accounts"):
    db.execute("INSERT OR IGNORE INTO players(hID, company_name, created_at, credits, wa) VALUES(?,?,?,0,100)", (a["hid"], a["name"], a["created_at"]))
for core, (table, mapping) in MAP.items():
    if table not in have:
        continue
    if table == "players":              # the accounts live here too: only the game columns are updated
        n = 0
        for k in range(SHARDS):
            for r in rows(f"openres-s{k}", core):
                db.execute("UPDATE players SET company_name=?, credits=?, xp=?, level=?, country_code=?, pos_lat=?, pos_lng=?, pos_at=? WHERE hID=?",
                           (r["company_name"], r["credits"], r["xp"], r["level"], r["country_code"], r["pos_lat"], r["pos_lng"], r["pos_at"], r["hid"]))
                n += 1
        total[table] = n
        continue
    if table == "co_hexes":
        db.execute("DELETE FROM hex_grid") if "hex_grid" in have else None
    db.execute(f'DELETE FROM "{table}"')
    n = 0
    for k in range(SHARDS):
        n += put(table, mapping, hex_rows(f"openres-s{k}") if core == "co_hexes" else rows(f"openres-s{k}", core))
    total[table] = n
for core, (table, mapping) in MARKET.items():
    if table not in have:
        continue
    db.execute(f'DELETE FROM "{table}"')
    total[table] = sum(put(table, mapping, rows(f"openres-m{k}", core)) for k in range(MPARTS))
# the identity database (accounts, links, bans, reports ...): its private tables are readable with the owner token
IDENTITY = {"auth_identities": ("auth_identities", {"key": "-"}), "player_auth": ("player_auth", {}), "legal_acceptance": ("legal_acceptance", {"key": "-"}),
            "contact_messages": ("contact_messages", {}), "player_bans": ("player_bans", {"key": "-"}), "player_devices": ("player_devices", {"key": "-"}),
            "cheat_signals": ("cheat_signals", {}), "reports": ("reports", {"once_key": "-"}), "mod_settings": ("mod_settings", {}), "mod_log": ("mod_log", {}),
            "co_integrity": ("co_integrity", {}), "store_proofs": ("store_proofs", {"key": "-"})}
for core, (table, mapping) in IDENTITY.items():
    if table not in have:
        continue
    db.execute(f'DELETE FROM "{table}"')
    total[table] = put(table, mapping, rows("openres-identity", core))
for a in rows("openres-identity", "accounts"):
    db.execute("UPDATE players SET company_name=?, name_changes=?, delete_at=? WHERE hID=?", (a["name"], a["name_changes"], a["delete_at"], a["hid"]))
db.commit()
print(json.dumps(total))
