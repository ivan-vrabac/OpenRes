"""Achievements: three tiers each, computed on the server from the player's real data and
recorded once per tier in the `achievements` table (code "<key>_<tier>"). 0.2.3: the list follows
the new game (Campus, hexes, plants, supervisors, Tantalum-180m, dark matter, surveys, trades).
"""
from __future__ import annotations

import datetime
import json

import econ

# key: (title, description, (tier thresholds), unit)
DEFS = {
    "campus":       ("Campus", "Reach Campus level", (10, 25, 50), ""),
    "age":          ("Veteran", "Account age", (100, 180, 365), "days"),
    "balance":      ("Tycoon", "Account balance", (100_000_000, 10_000_000_000, 500_000_000_000), "credits"),
    "value":        ("High score", "Company value", (100_000_000, 10_000_000_000, 1_000_000_000_000), "credits"),
    "hexes":        ("Landowner", "Hexes leased", (25, 250, 2500), "hexes"),
    "plants":       ("Industrialist", "Total plant levels", (10, 100, 500), "levels"),
    "masters":      ("Academy", "Supervisors with a Master's", (10, 100, 500), "supervisors"),
    "tantalum":     ("Isotope hunter", "Tantalum-180m made", (1_000, 100_000, 1_000_000), "mg"),
    "dark_matter":  ("Dark matter", "Dark matter research level", (1, 10, 50), ""),
    "surveys":      ("Surveyor", "Government surveys", (10, 100, 1000), "surveys"),
    "trader":       ("Trader", "Market trades", (10, 100, 1000), "trades"),
    "storage":      ("Storekeeper", "Central Storage level", (10, 20, 30), ""),
    "streak":       ("Loyal", "Daily reward streak", (7, 30, 90), "days"),
    # 2026-11-18 (owner): only sent to apps that ask for them (ach=2), older apps would show the bare key
    "quests":       ("Taskmaster", "Daily quests completed", (10, 100, 500), "quests"),
    "deliveries":   ("Courier", "Deliveries made", (10, 50, 200), "deliveries"),
    # counted in whole bars (owner 2026-11-20): every 100 % filled adds one step, partial fills of all five needs add up (a need's full bar is worth
    # 2 % output): all five needs kept full for a month is 5, so the stars are 1, 5 and 15 (about three months)
    "supplies":     ("Caretaker", "Staff supplied (every full bar)", (1, 5, 15), "bars"),
    "moves":        ("Nomad", "Campus moves", (1, 3, 10), "moves"),
}
NEW_KEYS = ("quests", "deliveries", "supplies", "moves")
# Hidden achievements (owner 2026-11-18): one star each, listed only once earned (marked "Hidden achievement"), and
# they count in maxStars. They are given by what the player has looked at (table ach_seen).
HIDDEN = {
    "credits":  ("Credits roll", "Looked at the picture credits"),
    "legal":    ("Fine print", "Read the terms of use and the privacy policy"),
    "polyglot": ("Polyglot", "Played the game in every language"),
}
# The closed beta tester star (owner 2026-11-18): given by hand (tools/grant_achievement.py), not in the list: the app
# shows it at the top of the page with a thank-you. It is the only star above the maximum.
BETA = ("Closed beta tester", "Played in the closed test")
SEEN_WHAT = ("credits", "terms", "privacy")
TIER_NAMES = ("First star", "Second star", "Third star")
# short score label shown as "<label>: value / target"
LABELS = {
    "campus": "Campus level", "age": "Days", "balance": "Credits", "value": "Value", "hexes": "Hexes",
    "plants": "Plant levels", "masters": "Master's", "tantalum": "mg", "dark_matter": "Research level",
    "surveys": "Surveys", "trader": "Trades", "storage": "Storage level", "streak": "Streak days",
    "quests": "Quests", "deliveries": "Deliveries", "supplies": "Bars filled", "moves": "Moves",
}


def _one(conn, sql, args=()):
    try:
        r = conn.execute(sql, args).fetchone()
    except Exception:          # table of a disabled system may not exist
        return 0
    return (r[0] or 0) if r else 0


def metrics(conn, h, hid) -> dict:
    p = conn.execute("SELECT * FROM players WHERE hID=?", (hid,)).fetchone()
    st = conn.execute("SELECT campus_level, storage_level, dm_level FROM co_state WHERE hid=?", (hid,)).fetchone()
    now = econ.utcnow()
    try:
        age = max(0, (now - datetime.datetime.fromisoformat(p["created_at"])).days)
    except (TypeError, ValueError):
        age = 0
    from . import rankings
    value = rankings.company_values(conn, hid).get(hid, 0)       # the overall board's value (before activity)
    return {
        "campus": st["campus_level"] if st else 0,
        "age": age,
        "balance": int(p["credits"] or 0),
        "value": int(value),
        "hexes": _one(conn, "SELECT COUNT(*) FROM co_hexes WHERE hid=? AND op!='campus'", (hid,)),
        "plants": _one(conn, "SELECT SUM(level) FROM co_plants WHERE hid=?", (hid,)),
        "masters": _one(conn, "SELECT COUNT(*) FROM co_supervisors WHERE hid=? AND edu>=4", (hid,)),
        "tantalum": int(_one(conn, "SELECT produced FROM co_luxury WHERE hid=?", (hid,))),
        "dark_matter": st["dm_level"] if st else 0,
        "surveys": _one(conn, "SELECT surveys FROM co_state WHERE hid=?", (hid,)),
        "trader": _one(conn, "SELECT COUNT(*) FROM market_trades WHERE buyer_hid=? OR seller_hid=?", (hid, hid)),
        "storage": st["storage_level"] if st else 1,
        # the daily reward streak (owner 2026-11-06); the old quest streak still counts for who had one
        "streak": max(_one(conn, "SELECT MAX(length) FROM streak_rewards WHERE hid=? AND every=1", (hid,)),
                      _one(conn, "SELECT MAX(streak_best, streak_day) FROM co_state WHERE hid=?", (hid,)), 0),
        "quests": _one(conn, "SELECT COUNT(*) FROM daily_quests WHERE hid=? AND claimed_at IS NOT NULL", (hid,)),
        "deliveries": _one(conn, "SELECT COUNT(*) FROM delivery_quests WHERE hid=? AND delivered_at IS NOT NULL", (hid,)),
        "supplies": supply_steps(conn, hid),
        "moves": max(_one(conn, "SELECT COUNT(*) FROM game_events WHERE hid=? AND type='campus_moved'", (hid,)),
                     1 if _one(conn, "SELECT COUNT(*) FROM co_state WHERE hid=? AND last_move IS NOT NULL", (hid,)) else 0),
    }


def supply_steps(conn, hid) -> int:
    """Whole bars the staff supplies filled (the percent gains of all needs add up, 100 % is one step). Older events have no "gain": it is worked out from the
    goods and the Campus level of today."""
    import gamedata as g
    try:
        rows = conn.execute("SELECT data FROM game_events WHERE hid=? AND type='staff_supplied'", (hid,)).fetchall()
        lv = conn.execute("SELECT campus_level FROM co_state WHERE hid=?", (hid,)).fetchone()
    except Exception:
        return 0
    value = g.supply_bar_value(max(1, (lv[0] if lv else 1) or 1))
    total = 0.0
    for (raw,) in rows:
        try:
            d = json.loads(raw or "{}")
        except ValueError:
            continue
        if "gain" in d:
            total += float(d["gain"])
        else:
            total += min(100.0, d.get("qty", 0) * g.PRICES.get(d.get("item"), 0) / value * 100)
    return int(total // 100)


def seen(conn, hid) -> set:
    try:
        return {r[0] for r in conn.execute("SELECT what FROM ach_seen WHERE hid=?", (hid,))}
    except Exception:
        return set()


def hidden_reached(conn, hid) -> list:
    """Hidden achievements earned by what the player has looked at (beta is given by hand)."""
    from . import notify_text
    got = seen(conn, hid)
    out = []
    if "credits" in got:
        out.append("credits")
    if {"terms", "privacy"} <= got:
        out.append("legal")
    if {f"lang:{c}" for c in notify_text.SUPPORTED} <= got:
        out.append("polyglot")
    return out


def grant(conn, hid, key) -> bool:
    """Give a hidden achievement or, by hand, "beta". True when it was new."""
    title = BETA[0] if key == "beta" else HIDDEN[key][0]
    cur = conn.execute("INSERT OR IGNORE INTO achievements(hid, code, title, ts) VALUES(?,?,?,?)",
                       (hid, f"{key}_1", title, econ.utcnow_iso()))
    return cur.rowcount == 1


def check(conn, h, hid) -> list:
    """Record newly reached tiers (inside the caller's tx). Returns the new ones."""
    m = metrics(conn, h, hid)
    new = []
    now = econ.utcnow_iso()
    for key, (title, _, tiers, _) in DEFS.items():
        for i, t in enumerate(tiers):
            if m[key] >= t:
                cur = conn.execute("INSERT OR IGNORE INTO achievements(hid, code, title, ts) VALUES(?,?,?,?)",
                                   (hid, f"{key}_{i + 1}", f"{title}: {TIER_NAMES[i]}", now))
                if cur.rowcount == 1:
                    new.append({"key": key, "tier": i + 1, "title": title})
    for key in hidden_reached(conn, hid):
        if grant(conn, hid, key):
            new.append({"key": key, "tier": 1, "title": HIDDEN[key][0], "hidden": True})
    return new


def install(api) -> None:
    h = api.h
    with h.get_db() as conn:
        conn.execute("CREATE TABLE IF NOT EXISTS ach_seen(hid TEXT NOT NULL, what TEXT NOT NULL, ts TEXT NOT NULL, "
                     "PRIMARY KEY (hid, what))")
        conn.commit()

    @api.endpoint("/api/v3/achievements/seen")
    def achievements_seen(conn, hid, form):
        """The app says what the player has looked at (picture credits, terms, privacy, a language): once each."""
        from . import notify_text
        what = (form.get("what") or "").strip()
        ok = what in SEEN_WHAT or (what.startswith("lang:") and what[5:] in notify_text.SUPPORTED)
        if not ok:
            raise econ.GameError("bad_input", "Unknown", key="bad_input")
        with econ.tx(conn):
            conn.execute("INSERT OR IGNORE INTO ach_seen(hid, what, ts) VALUES(?,?,?)", (hid, what, econ.utcnow_iso()))
            new = check(conn, h, hid)
        return {"err": 0, "new": new}

    @api.endpoint("/api/v1/achievements")
    def achievements(conn, hid, form):
        """Your achievements, or another player's (pid=..., public) — only your own are updated."""
        new = []
        pid = (form.get("pid") or "").strip()
        if pid:
            from . import players as social
            target = social.hid_of(conn, pid)            # raises no_player
        else:
            target = hid
        if target == hid:
            with econ.tx(conn):
                new = check(conn, h, hid)
        viewer = hid
        hid = target
        m = metrics(conn, h, hid)
        got = {r[0]: r[1] for r in conn.execute("SELECT code, ts FROM achievements WHERE hid=?", (hid,))}
        v2 = (form.get("ach") or "") == "2"          # an app that knows the newer achievements and the hidden ones
        out = []
        for key, (title, desc, tiers, unit) in DEFS.items():
            if key in NEW_KEYS and not v2:
                continue
            stars = sum(1 for i in range(len(tiers)) if f"{key}_{i + 1}" in got)
            nxt = next((t for t in tiers if m[key] < t), None)
            out.append({"key": key, "title": title, "description": desc, "unit": unit, "label": LABELS[key],
                        "value": m[key],
                        "tiers": list(tiers), "stars": stars, "next": nxt,
                        "unlockedAt": [got.get(f"{key}_{i + 1}") for i in range(len(tiers))]})
        hidden_stars = sum(1 for k in HIDDEN if f"{k}_1" in got)     # the stars stay, whatever is listed
        # listed only once earned; on another player's page only those the viewer has earned too (owner 2026-11-19)
        seen_by_viewer = got if viewer == hid else {r[0] for r in conn.execute(
            "SELECT code FROM achievements WHERE hid=?", (viewer,))}
        if v2:
            for key, (title, desc) in HIDDEN.items():
                if f"{key}_1" in got and f"{key}_1" in seen_by_viewer:
                    out.append({"key": key, "title": title, "description": desc, "unit": "", "label": "", "value": 1,
                                "tiers": [1], "stars": 1, "next": None, "hidden": True,
                                "unlockedAt": [got.get(f"{key}_1")]})
        beta = "beta_1" in got
        # by name, the same as in Play Games
        earned = [f"{title}: {TIER_NAMES[i]}" for key, (title, _, tiers, _) in DEFS.items()
                  for i in range(len(tiers)) if f"{key}_{i + 1}" in got]
        earned += [HIDDEN[k][0] for k in HIDDEN if f"{k}_1" in got]
        if beta:
            earned.append(BETA[0])
        listed = [a for a in out if not a.get("hidden")]
        # the three hidden ones count in the maximum (v2 apps); the beta star is the one above it
        return {"err": 0, "achievements": out, "new": new, "earned": earned, "beta": beta,
                "stars": sum(a["stars"] for a in out if not a.get("hidden")) + (hidden_stars if v2 else 0) + (1 if beta else 0),
                "maxStars": 3 * len(listed) + (len(HIDDEN) if v2 else 0)}
