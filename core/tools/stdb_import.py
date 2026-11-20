"""Loads the companies of a SQLite game database into the SpacetimeDB shards (dev only).
  python stdb_import.py <sqlite file> <base url> <token> <shards> [limit]
The shard of a player is fnv1a_64(hid) % shards: the gateway uses the same function."""
import asyncio
import json
import sqlite3
import sys

import httpx

FNV_OFFSET, FNV_PRIME = 0xcbf29ce484222325, 0x100000001b3


def fnv1a(s: str) -> int:
    h = FNV_OFFSET
    for b in s.encode():
        h = ((h ^ b) * FNV_PRIME) & 0xFFFFFFFFFFFFFFFF
    return h


def shard_of(hid: str, shards: int) -> int:
    return fnv1a(hid) % shards


def rows(c, sql, args=()):
    cur = c.execute(sql, args)
    names = [d[0] for d in cur.description]
    return [dict(zip(names, r)) for r in cur.fetchall()]


async def main():
    path, base, token, shards = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
    limit = int(sys.argv[5]) if len(sys.argv) > 5 else 10 ** 9
    c = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    players = rows(c, "SELECT * FROM players ORDER BY hID LIMIT ?", (limit,))
    state = {r["hid"]: r for r in rows(c, "SELECT * FROM co_state")}
    def group(sql):
        g = {}
        try:
            data = rows(c, sql)
        except sqlite3.OperationalError:        # a table the server makes lazily may not exist
            return g
        for r in data:
            g.setdefault(r["hid"], []).append(r)
        return g
    hexes = group("SELECT id, hid, lat, lng, op, item, quality, built_at, lease_until FROM co_hexes")
    sups = group("SELECT id, hid, edu, hex_id FROM co_supervisors")
    supplies = group("SELECT hid, need, fill, at FROM co_supplies")
    edu = group("SELECT id, hid, sup_id, to_step, finish_at FROM co_education")
    stock = group("SELECT hid, item, qty FROM co_stock")
    carry = group("SELECT hid, item, frac FROM co_carry")
    plants = group("SELECT hid, key, level, recipe, running, mix FROM co_plants")
    moves = {r["hid"]: r for r in rows(c, "SELECT * FROM co_moves")}
    luxury = {r["hid"]: r for r in rows(c, "SELECT * FROM co_luxury")}
    ach_rows = group("SELECT hid, code, title, ts FROM achievements")
    ach_seen = group("SELECT hid, what, ts FROM ach_seen")
    import json as _json
    sys.path.insert(0, "P:/OpenRes/repo-oss/server")
    import gamedata as _g

    def count(sql):
        try:
            return {r[0]: r[1] for r in c.execute(sql)}
        except sqlite3.OperationalError:
            return {}
    trades = count("SELECT hid, COUNT(*) FROM (SELECT buyer_hid AS hid FROM market_trades UNION ALL SELECT seller_hid FROM market_trades WHERE seller_hid IS NOT buyer_hid) WHERE hid IS NOT NULL GROUP BY hid")
    streaks = count("SELECT hid, MAX(length) FROM streak_rewards WHERE every=1 GROUP BY hid")
    quests = count("SELECT hid, COUNT(*) FROM daily_quests WHERE claimed_at IS NOT NULL GROUP BY hid")
    deliveries = count("SELECT hid, COUNT(*) FROM delivery_quests WHERE delivered_at IS NOT NULL GROUP BY hid")
    moved_events = count("SELECT hid, COUNT(*) FROM game_events WHERE type='campus_moved' GROUP BY hid")
    supplied = {}
    for hid_, raw in c.execute("SELECT hid, data FROM game_events WHERE type='staff_supplied'"):
        try:
            d_ = _json.loads(raw or "{}")
        except ValueError:
            continue
        lv_ = (state.get(hid_) or {}).get("campus_level") or 1
        value_ = _g.supply_bar_value(max(1, lv_))
        supplied[hid_] = supplied.get(hid_, 0.0) + (float(d_["gain"]) if "gain" in d_ else min(100.0, d_.get("qty", 0) * _g.PRICES.get(d_.get("item"), 0) / value_ * 100))
    import datetime as _dt
    today = _dt.datetime.utcnow().strftime("%Y-%m-%d")
    cut100 = (_dt.datetime.utcnow() - _dt.timedelta(days=100)).strftime("%Y-%m-%d")
    pids = {r["hid"]: r["pid"] for r in rows(c, "SELECT hid, pid FROM player_public")} if c.execute("SELECT 1 FROM sqlite_master WHERE name='player_public'").fetchone() else {}
    activity = {}
    if c.execute("SELECT 1 FROM sqlite_master WHERE name='player_activity'").fetchone():
        for hid_, day_ in c.execute("SELECT hid, day FROM player_activity WHERE day>=?", (cut100,)):
            activity.setdefault(hid_, []).append(day_)
    cut7 = (_dt.datetime.utcnow() - _dt.timedelta(days=7)).isoformat()
    proto = group("SELECT log_id, hid, log_type, data_json, created_at FROM proto_log WHERE created_at >= " + repr(cut7))
    events = group("SELECT ts, hid, type, public, data, dedup FROM game_events WHERE ts >= " + repr(today))
    dq = group("SELECT id, hid, day, code, assigned_at, expires_at, claimed_at, target FROM daily_quests WHERE day>=?".replace("?", repr(today)))
    delq = group("SELECT id, hid, slot, item, qty, credits, books, created_at, expires_at, delivered_at FROM delivery_quests "
                 "WHERE id IN (SELECT MAX(id) FROM delivery_quests GROUP BY hid, slot)")
    for hid_, m_ in moves.items():                       # the country of the new place (the move finishes inside a later collect)
        try:
            import countries as _c
            m_["cc"] = _c.country_at(m_["lat"], m_["lng"])
        except Exception:
            m_["cc"] = None
    H = {"Authorization": "Bearer " + token, "Content-Type": "application/json"}
    for k in range(shards):                              # tell every shard its number (new ids carry it)
        httpx.post(f"{base}/v1/database/openres-s{k}/call/set_shard", headers=H, content=json.dumps([k]), timeout=60)
    sem = asyncio.Semaphore(64)
    done = 0
    async with httpx.AsyncClient(timeout=60, limits=httpx.Limits(max_connections=64)) as cl:
        async def one(p):
            nonlocal done
            h = p["hID"]
            doc = {"player": p, "state": state.get(h), "move": moves.get(h), "hexes": hexes.get(h, []),
                   "supervisors": sups.get(h, []), "supplies": supplies.get(h, []), "education": edu.get(h, []),
                   "stock": stock.get(h, []), "carry": carry.get(h, []), "plants": plants.get(h, []), "luxury": luxury.get(h),
                   "achievements": ach_rows.get(h, []), "ach_seen": ach_seen.get(h, []), "pid": {"pid": pids.get(h)} if pids.get(h) else None,
                   "activity": activity.get(h, []), "proto_log": proto.get(h, []), "events": events.get(h, []), "daily_quests": dq.get(h, []), "delivery_quests": delq.get(h, []),
                   "facts": {"created_at": p.get("created_at"), "trades": trades.get(h, 0), "streak_len": streaks.get(h, 0),
                             "quests": quests.get(h, 0), "deliveries": deliveries.get(h, 0), "supplied_gain": supplied.get(h, 0.0),
                             "moves_events": moved_events.get(h, 0)}}
            async with sem:
                r = await cl.post(f"{base}/v1/database/openres-s{shard_of(p['hID'], shards)}/call/import_company",
                                  headers=H, content=json.dumps([json.dumps(doc)]))
                if r.status_code != 200:
                    print("failed", p["hID"], r.status_code, r.text[:100])
                done += 1
        await asyncio.gather(*[one(p) for p in players])
    print(f"imported {done} players into {shards} shards")

if __name__ == "__main__":
    asyncio.run(main())
