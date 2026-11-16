"""OpenRes 0.3: Production & Assembly (the plants inside the Campus), Tantalum-180m and dark matter.

A plant runs its chosen recipe continuously while it's switched on: each level runs the batch
from gamedata (scaled by gamedata.factory_scale) once more in parallel. It's limited by the inputs
and electricity in Central Storage and by room for its output. Plants run whenever the company is
collected (company.collect), power plants first, then in unlock order, so a chain like
wood -> lumber -> furniture flows within one collection.

Endpoints (/api/v3/..., signed-in):
  plants                       every plant: unlock level, level, recipe, per-hour flows, next cost
  plants/build    key          build a plant (level 1)
  plants/upgrade  key          next level
  plants/recipe   key recipe   choose which recipe it runs (index)
  plants/mix      key recipes  run several of its recipes at once ("0,2,3"): they share the plant evenly
  plants/run      key on       switch it on (1) or off (0)
  luxury                       Tantalum-180m: held, produced in total, the leaderboard
  darkmatter                   research level, next cost, whether it's open
  darkmatter/invest            put Ta-180m into the next research level
"""
from __future__ import annotations

import json
import math

import econ
import gamedata as g
from . import int_arg
from . import company as co

ENERGY_FIRST = [k for k, (_n, _u, _m, recipes) in g.FACTORIES.items() if recipes[0][1][0] == g.ENERGY]
ORDER = ENERGY_FIRST + sorted((k for k in g.FACTORIES if k not in ENERGY_FIRST), key=lambda k: g.FACTORIES[k][1])


# How long the measured running rate of a plant remembers (see run_plants). Owner 2026-11-16: minutes were too
# much; half a minute smooths the bursts of a few seconds and a real change shows within a minute or two.
LIVE_MINUTES = 0.5


def init_schema(conn) -> None:
    conn.executescript("""
        CREATE TABLE IF NOT EXISTS co_plants (
            hid     TEXT NOT NULL,
            key     TEXT NOT NULL,
            level   INTEGER NOT NULL DEFAULT 1,
            recipe  INTEGER NOT NULL DEFAULT 0,
            running INTEGER NOT NULL DEFAULT 1,
            PRIMARY KEY (hid, key)
        );
        -- co_plants.mix (added below): the recipes run at once, "0,2,3"; NULL: only `recipe`
        CREATE TABLE IF NOT EXISTS co_luxury (
            hid      TEXT PRIMARY KEY,
            produced REAL NOT NULL DEFAULT 0,      -- Ta-180m made in total (mg): the leaderboard
            invested REAL NOT NULL DEFAULT 0       -- put into dark matter research (mg)
        );
    """)


def mix_of(key: str, p) -> list:
    """The recipes a plant runs (indexes, in order). Several share the plant evenly (owner 2026-11-10: make all
    products, or the chosen ones, each at a smaller rate)."""
    count = len(g.FACTORIES[key][3])
    try:
        chosen = [int(x) for x in (p["mix"] or "").split(",") if x != ""]
    except (ValueError, IndexError, KeyError):
        chosen = []
    chosen = [i for i in dict.fromkeys(chosen) if 0 <= i < count]
    return chosen or [min(max(0, p["recipe"]), count - 1)]


def units(item: str, qty: float) -> float:
    """Recipe quantities -> storage units (electricity: kWh -> Wh)."""
    return qty * 1000 if item == g.ENERGY else qty


def batch(key: str, recipe: int):
    """(inputs, (output, qty), hours, kWh) for one level of a plant (scaled)."""
    inputs, (out, qty), hours, kwh = g.FACTORIES[key][3][recipe]
    s = g.factory_scale(key)
    return {i: q * s for i, q in inputs.items()}, (out, qty * s), hours, kwh * s


def run_plants(conn, hid, row, hours: float, eff: float) -> None:
    """Run every switched-on plant for `hours` (called from company.collect)."""
    if hours <= 0:
        return
    plants = {r["key"]: r for r in conn.execute("SELECT key, level, recipe, running, mix, live FROM co_plants "
                                                 "WHERE hid=?", (hid,))}
    if not plants:
        return
    have = co.stock(conn, hid)
    # every recipe a plant runs gets an even share of it; one that lacks inputs leaves its share unused
    jobs = [(key, i, 1 / len(m)) for key in ORDER if key in plants and plants[key]["running"]
            for m in (mix_of(key, plants[key]),) for i in m]
    live = {}                                                   # key -> {recipe: part of its rate it really ran at}
    # owner 2026-11-16: the figure must not jump between a percentage and ACTIVE every few seconds (a plant fed by
    # another plant, or by a small stock, runs in bursts). It is an average over the last half minute or so: each stretch of
    # time counts by its length (LIVE_MINUTES is the memory), so a long stretch simply replaces the old figure.
    weight = 1 - math.exp(-hours * 60 / LIVE_MINUTES)

    def smooth(key, recipe, now_part):
        try:
            old = float(json.loads(plants[key]["live"] or "{}").get(str(recipe), now_part))
        except (ValueError, TypeError):
            old = now_part
        # owner 2026-11-16: nothing ran, or all of it ran: that shows AT ONCE (the plant sat on a percentage for half
        # a minute after its input was gone, or after it came back). Only a part in between is averaged.
        new = now_part if now_part <= 0.0 or now_part >= 1.0 else old + (now_part - old) * weight
        live.setdefault(key, {})[str(recipe)] = round(min(1.0, max(0.0, new)), 3)
    for key, recipe, share in jobs:
        p = plants[key]
        inputs, (out, qty), bh, kwh = batch(key, recipe)
        n = p["level"] * hours / bh * eff * share               # batches time allows
        full = n
        # owner 2026-11-15: a plant works with what storage holds (no full batch needed): it runs at the time-based
        # rate, limited by the stock of each input and of the electricity (the lines below)
        for item, q in inputs.items():
            n = min(n, have.get(item, 0.0) / q)
        if kwh:
            n = min(n, have.get(g.ENERGY, 0.0) / units(g.ENERGY, kwh))
        # one storage total: a batch takes its inputs out and puts its output in, so only the net grows it
        net = co.stock_units(out, units(out, qty)) - sum(co.stock_units(i, units(i, q)) for i, q in inputs.items())             - (kwh or 0)
        if net > 1e-9:
            n = min(n, max(0.0, co.free_units(conn, hid, row["storage_level"])) / net)
        ran = min(1.0, max(0.0, n / full)) if full > 1e-12 and n > 1e-9 else 0.0
        smooth(key, recipe, 1.0 if ran >= 0.9995 else ran)
        if n <= 1e-9:
            continue
        for item, q in inputs.items():
            co.take_stock(conn, hid, item, q * n)
            have[item] = have.get(item, 0.0) - q * n
        if kwh:
            co.take_stock(conn, hid, g.ENERGY, units(g.ENERGY, kwh) * n)
            have[g.ENERGY] -= units(g.ENERGY, kwh) * n
        made = co.add_stock(conn, hid, out, units(out, qty) * n, row["storage_level"])
        have[out] = have.get(out, 0.0) + made
        if out == "ta180m":
            conn.execute("INSERT INTO co_luxury(hid, produced) VALUES(?,?) ON CONFLICT(hid) "
                         "DO UPDATE SET produced=produced+excluded.produced", (hid, made))
    # owner 2026-11-16: a plant short of an input (or of electricity, or of room) makes less than its rate, and the
    # game must say so. What each recipe really ran at in this stretch is kept (written only when it changed).
    for key, p in plants.items():
        text = json.dumps(live[key], sort_keys=True) if key in live else None
        if text != p["live"]:
            conn.execute("UPDATE co_plants SET live=? WHERE hid=? AND key=?", (text, hid, key))


def live_of(key: str, p) -> dict:
    """{recipe index: part (0 to 1) of its rate the recipe really ran at} in the last settled stretch of time;
    empty when the plant has not run since this was measured (or is switched off)."""
    if not p or not p["running"]:
        return {}
    try:
        raw = json.loads(p["live"] or "{}")
        return {int(k): float(v) for k, v in raw.items() if int(k) in mix_of(key, p)}
    except (ValueError, TypeError, KeyError, IndexError):
        return {}


def kwh_target(key: str, p) -> float:
    """kWh per hour a running plant needs at full target (owner 2026-11-15): every recipe it runs, at its level,
    whether or not storage holds the inputs. Making is live; this is the target."""
    if not p or not p["running"]:
        return 0.0
    mix = mix_of(key, p)
    total = 0.0
    for i in mix:
        _inputs, _out, hours, kwh = batch(key, i)
        total += kwh * p["level"] / hours / len(mix)
    return total


def ready_recipes(key: str, p, stock: dict) -> list:
    """The recipes of a running plant that have something of every input and of the electricity in stock now.
    Switched off or STANDBY: none (owner 2026-11-15)."""
    if not p or not p["running"]:
        return []
    ready = []
    for i in mix_of(key, p):
        inputs, _out, _hours, kwh = batch(key, i)
        # can work at all: something of every input and of the electricity is in storage
        if all(stock.get(item, 0.0) > 0 for item in inputs) and (not kwh or stock.get(g.ENERGY, 0.0) > 0):
            ready.append(i)
    return ready


def value_now(key: str, p, stock: dict) -> float:
    """Credits per hour this plant makes right now, valued at prices. A plant that is off or on STANDBY makes 0.
    Several recipes share the level (run_plants), so each counts at its share of the plant."""
    if not p:
        return 0.0
    mix = mix_of(key, p)
    live = live_of(key, p)
    total = 0.0
    # with a measured rate (owner 2026-11-16) each running recipe counts at the part it really ran at; before the
    # first measurement, the recipes that have something of every input count in full
    for i in (mix if live else ready_recipes(key, p, stock)):
        _inputs, (o, qty), hours, _kwh = batch(key, i)
        if o not in g.UNTRADABLE:
            total += p["level"] * qty / hours / len(mix) * g.PRICES.get(o, 0) * (live.get(i, 0.0) if live else 1.0)
    return total


def plant_info(key: str, p, campus_level: int) -> dict:
    name, unlock, _m, recipes = g.FACTORIES[key]
    lv = p["level"] if p else 0
    rec = p["recipe"] if p else 0
    out = {"key": key, "name": name, "unlock": unlock, "unlocked": campus_level >= unlock, "level": lv,
           "recipe": rec, "mix": mix_of(key, p) if p else [0], "running": bool(p["running"]) if p else False,
           "nextCost": g.factory_upgrade_cost(key, lv), "recipes": [],
           # the part of its rate each running recipe really made last (owner 2026-11-16); absent until measured
           "live": {str(i): v for i, v in live_of(key, p).items()}}
    for i in range(len(recipes)):
        inputs, (o, qty), hours, kwh = batch(key, i)
        out["recipes"].append({"inputs": inputs, "output": o, "qty": qty, "hours": hours, "kwh": kwh,
                               "profitPerHour": round(g.recipe_profit_per_hour(key, i), 1)})
    # the value per hour is set by the caller, from the storage it can see (value_now): a switched-off or standby
    # plant makes nothing now, so it is worth nothing per hour (owner 2026-11-15)
    out["valuePerHour"] = 0
    return out


def install(api) -> None:
    h = api.h
    with h.get_db() as conn:
        init_schema(conn)
        if "mix" not in {r[1] for r in conn.execute("PRAGMA table_info(co_plants)")}:
            conn.execute("ALTER TABLE co_plants ADD COLUMN mix TEXT")
        if "live" not in {r[1] for r in conn.execute("PRAGMA table_info(co_plants)")}:
            conn.execute("ALTER TABLE co_plants ADD COLUMN live TEXT")     # see run_plants
        conn.commit()
    co.PRODUCTION_HOOKS.append(run_plants)

    def plant_row(conn, hid, key):
        return conn.execute("SELECT * FROM co_plants WHERE hid=? AND key=?", (hid, key)).fetchone()

    def known(key):
        if key not in g.FACTORIES:
            raise econ.GameError("bad_input", "Unknown plant", key="unknown_plant")
        return key

    @api.endpoint("/api/v3/plants")
    def plants(conn, hid, form):
        with econ.tx(conn):
            row = co.collect(conn, hid)
        have = {r["key"]: r for r in conn.execute("SELECT * FROM co_plants WHERE hid=?", (hid,))}
        stock = co.stock(conn, hid)
        plants_out = [plant_info(k, have.get(k), row["campus_level"]) for k in ORDER]
        for item in plants_out:
            item["valuePerHour"] = round(value_now(item["key"], have.get(item["key"]), stock))
        return {"err": 0, "plants": plants_out,
                "kwhUsePerHour": round(sum(kwh_target(k, have.get(k)) for k in ORDER), 2)}

    @api.endpoint("/api/v3/plants/build")
    def plants_build(conn, hid, form):
        key = known((form.get("key") or "").strip())
        with econ.tx(conn):
            row = co.collect(conn, hid)
            if row["campus_level"] < g.FACTORIES[key][1]:
                raise econ.GameError("level", f"Unlocked at Campus level {g.FACTORIES[key][1]}", key="unlocked_at_campus_level", params={"level": g.FACTORIES[key][1]})
            if plant_row(conn, hid, key):
                raise econ.GameError("exists", "Already built: upgrade it instead", key="already_built_upgrade_it_instead")
            co.pay(conn, hid, g.factory_upgrade_cost(key, 0), "factory")
            conn.execute("INSERT INTO co_plants(hid, key) VALUES(?,?)", (hid, key))
            econ.emit(conn, "plant_upgraded", hid, {"key": key, "level": 1}, public=False)
            co.log(conn, hid, "plant", name=g.FACTORIES[key][0], level=1, cost=g.factory_upgrade_cost(key, 0))
        return {"err": 0, "level": 1}

    @api.endpoint("/api/v3/plants/upgrade")
    def plants_upgrade(conn, hid, form):
        key = known((form.get("key") or "").strip())
        with econ.tx(conn):
            co.collect(conn, hid)
            p = plant_row(conn, hid, key)
            if not p:
                raise econ.GameError("not_built", "Build it first", key="build_it_first")
            co.pay(conn, hid, g.factory_upgrade_cost(key, p["level"]), "factory")
            conn.execute("UPDATE co_plants SET level=level+1 WHERE hid=? AND key=?", (hid, key))
            econ.emit(conn, "plant_upgraded", hid, {"key": key, "level": p["level"] + 1}, public=False)
            co.log(conn, hid, "plant", name=g.FACTORIES[key][0], level=p["level"] + 1,
                   cost=g.factory_upgrade_cost(key, p["level"]))
        return {"err": 0, "level": p["level"] + 1}

    @api.endpoint("/api/v3/plants/recipe")
    def plants_recipe(conn, hid, form):
        key = known((form.get("key") or "").strip())
        recipe = int_arg(form, "recipe", lo=0, hi=len(g.FACTORIES[key][3]) - 1)
        with econ.tx(conn):
            co.collect(conn, hid)
            if not conn.execute("UPDATE co_plants SET recipe=?, mix=NULL WHERE hid=? AND key=?",
                                (recipe, hid, key)).rowcount:
                raise econ.GameError("not_built", "Build it first", key="build_it_first")
        return {"err": 0}

    @api.endpoint("/api/v3/plants/mix")
    def plants_mix(conn, hid, form):
        """Run several recipes of a plant at once: they share it evenly. One transaction: what was made until now
        is settled with the old choice, then the new one holds."""
        key = known((form.get("key") or "").strip())
        count = len(g.FACTORIES[key][3])
        try:
            chosen = list(dict.fromkeys(int(x) for x in (form.get("recipes") or "").split(",") if x.strip() != ""))
        except ValueError:
            raise econ.GameError("bad_input", "Choose the recipes to run", key="choose_the_recipes_to_run")
        if not chosen or len(chosen) > count or any(i < 0 or i >= count for i in chosen):
            raise econ.GameError("bad_input", "Choose the recipes to run", key="choose_the_recipes_to_run")
        chosen.sort()
        with econ.tx(conn):
            co.collect(conn, hid)
            mix = ",".join(map(str, chosen)) if len(chosen) > 1 else None
            if not conn.execute("UPDATE co_plants SET recipe=?, mix=? WHERE hid=? AND key=?",
                                (chosen[0], mix, hid, key)).rowcount:
                raise econ.GameError("not_built", "Build it first", key="build_it_first")
        return {"err": 0, "mix": chosen}

    @api.endpoint("/api/v3/plants/run")
    def plants_run(conn, hid, form):
        key = known((form.get("key") or "").strip())
        on = int_arg(form, "on", lo=0, hi=1)
        with econ.tx(conn):
            co.collect(conn, hid)
            if not conn.execute("UPDATE co_plants SET running=? WHERE hid=? AND key=?", (on, hid, key)).rowcount:
                raise econ.GameError("not_built", "Build it first", key="build_it_first")
        return {"err": 0, "running": bool(on)}

    def luxury_row(conn, hid):
        r = conn.execute("SELECT produced, invested FROM co_luxury WHERE hid=?", (hid,)).fetchone()
        return (r["produced"], r["invested"]) if r else (0.0, 0.0)

    @api.endpoint("/api/v3/luxury")
    def luxury(conn, hid, form):
        with econ.tx(conn):
            co.collect(conn, hid)
        produced, invested = luxury_row(conn, hid)
        top = [{"name": r["company_name"], "mg": round(r["produced"], 3), "you": r["hid"] == hid}
               for r in conn.execute("SELECT l.hid, l.produced, p.company_name FROM co_luxury l "
                                     "JOIN players p ON p.hID=l.hid WHERE l.produced>0 "
                                     "ORDER BY l.produced DESC LIMIT 1")]      # owner 2026-11-07: the record holder only
        return {"err": 0, "heldMg": round(co.stock(conn, hid).get("ta180m", 0.0), 3),
                "producedMg": round(produced, 3), "investedMg": round(invested, 3), "top": top}

    def all_educated(conn, hid, row) -> bool:
        total = row["campus_level"] * g.SUPERVISORS_PER_LEVEL
        if total < g.CAMPUS_MAX * g.SUPERVISORS_PER_LEVEL:
            return False
        return conn.execute("SELECT COUNT(*) FROM co_supervisors WHERE hid=? AND edu>=4", (hid,)).fetchone()[0] >= total

    @api.endpoint("/api/v3/darkmatter")
    def darkmatter(conn, hid, form):
        with econ.tx(conn):
            row = co.collect(conn, hid)
        lv = row["dm_level"]
        return {"err": 0, "open": all_educated(conn, hid, row), "level": lv,
                "bonus": lv * g.DARK_MATTER_BONUS, "nextMg": g.dark_matter_cost_mg(lv + 1),
                "heldMg": round(co.stock(conn, hid).get("ta180m", 0.0), 3)}

    @api.endpoint("/api/v3/darkmatter/invest")
    def darkmatter_invest(conn, hid, form):
        with econ.tx(conn):
            row = co.collect(conn, hid)
            if not all_educated(conn, hid, row):
                raise econ.GameError("closed", "Dark matter research opens when all 500 supervisors are fully educated", key="dark_matter_research_opens_when_all_500_supervisors_are_full")
            mg = g.dark_matter_cost_mg(row["dm_level"] + 1)
            co.take_stock(conn, hid, "ta180m", mg)
            conn.execute("UPDATE co_state SET dm_level=dm_level+1 WHERE hid=?", (hid,))
            co.log(conn, hid, "dark_matter", level=row["dm_level"] + 1, mg=mg)
            conn.execute("UPDATE players SET xp=COALESCE(xp,0)+? WHERE hID=?",
                         (mg * g.ta180m_value_mg() * g.XP_PER_CREDIT["dark_matter"], hid))
            conn.execute("INSERT INTO co_luxury(hid, invested) VALUES(?,?) ON CONFLICT(hid) "
                         "DO UPDATE SET invested=invested+excluded.invested", (hid, mg))
        return {"err": 0, "level": row["dm_level"] + 1}
