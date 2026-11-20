"""Exports the game data of the Python server (gamedata.py, production.ORDER) as JSON for the Rust module.
Everything that is a table is exported as it is; formulas that are simple are ported by hand in Rust, the others are exported
as tables for the levels that exist, so the Rust side cannot drift from the Python numbers."""
import json
import os
import sys

os.environ.setdefault("LOG_FILE", "C:/Users/ivrabac/AppData/Local/Temp/x.log")
os.environ.setdefault("DB_PATH", "C:/Users/ivrabac/AppData/Local/Temp/x.db")
sys.path.insert(0, "P:/OpenRes/repo-oss/server")
import gamedata as g  # noqa: E402
import systems.company as co  # noqa: E402
import systems.production as pr  # noqa: E402
import systems.achievements as ach  # noqa: E402
import systems.notify_text as nt  # noqa: E402

LV = range(1, 61)
out = {
    "energy": g.ENERGY,
    "raw": {item: {"op": op, "tier": tier, "rate": rate} for item, (op, tier, rate) in g.raw_items().items()},
    "solar_kwh": g.SOLAR_KWH_PER_HOUR, "wind_kwh": g.WIND_KWH_PER_HOUR,
    "prices": g.PRICES, "names": g.ITEM_NAMES, "untradable": sorted(g.UNTRADABLE),
    "education": {str(k): {"name": n, "boost": b, "hours": h, "books": bk, "credits": c} for k, (n, b, h, bk, c) in g.EDUCATION.items()},
    "supply_needs": [{"key": k, "name": n, "goods": list(goods), "level": g.supply_level(k)} for k, (n, goods) in g.SUPPLY_NEEDS.items()],
    "supply_bonus": g.SUPPLY_BONUS, "supply_days": g.SUPPLY_DAYS, "supply_full_above": g.SUPPLY_FULL_ABOVE,
    "supply_bar_value": {str(l): g.supply_bar_value(l) for l in LV},
    "item_level": {i: g.item_level(i) for i in g.ITEM_NAMES},
    "factories": {k: {"name": n, "unlock": u, "scale": g.factory_scale(k),
                      "recipes": [{"inputs": inputs, "out": o, "qty": q, "hours": h, "kwh": kwh} for inputs, (o, q), h, kwh in recipes]}
                  for k, (n, u, _m, recipes) in g.FACTORIES.items()},
    "plant_order": list(pr.ORDER),
    "xp_per_credit": dict(g.XP_PER_CREDIT),
    "item_order": list(g.ITEM_NAMES),
    "ach": {"defs": [{"key": k, "title": t, "desc": d, "tiers": list(tiers), "unit": u, "label": ach.LABELS[k]}
                     for k, (t, d, tiers, u) in ach.DEFS.items()],
            "new_keys": list(ach.NEW_KEYS),
            "hidden": [{"key": k, "title": t, "desc": d} for k, (t, d) in ach.HIDDEN.items()],
            "beta": list(ach.BETA), "tier_names": list(ach.TIER_NAMES),
            "langs": sorted(nt.SUPPORTED), "start_credits": co.START_CREDITS},
    "tier_income": {str(k): v for k, v in g.TIER_INCOME.items()},
    "op_tier": {op: {item: tier for item, (tier, _r) in items.items()} for op, (_n, _l, items, _u) in g.OPERATIONS.items()},
    "lease": {"days": g.LEASE_DAYS, "hours": g.LEASE_HOURS, "full_price_days": g.LEASE_FULL_PRICE_DAYS,
              "renew_min_hours": g.LEASE_RENEW_MIN_HOURS, "cancel_refund": g.LEASE_CANCEL_REFUND},
    "queue_unlocks": list(g.QUEUE_UNLOCKS),
    "quest_credits": {str(l): g.quest_credits(l) for l in range(0, 61)},
    "streak_reward": [[d, c] for d, c in g.STREAK_REWARD],
    "streak_bonus": [[e, t] for e, t in g.STREAK_BONUS],
    "streak_materials": {str(day): {str(l): g.streak_materials(day, l) for l in range(0, 61)} for day in (1, 7, 14, 30)},
    "plant_names": {k: n for k, (n, _u, _m, _r) in g.FACTORIES.items()},
    "factory_upgrade_cost": {k: {str(l): g.factory_upgrade_cost(k, l) for l in range(0, 61)} for k in g.FACTORIES},
    "recipe_profit": {k: [g.recipe_profit_per_hour(k, i) for i in range(len(v[3]))] for k, v in g.FACTORIES.items()},
    "campus_max": g.CAMPUS_MAX, "campus_stages": [[lv, n] for lv, n in g.CAMPUS_STAGES],
    "campus_upgrade": {str(l): g.campus_upgrade(l) for l in range(1, g.CAMPUS_MAX)},
    "storage_capacity": {str(l): g.storage_capacity(l) for l in LV},
    "storage_upgrade_cost": {str(l): g.storage_upgrade_cost(l) for l in LV},
    "supervisors_per_level": g.SUPERVISORS_PER_LEVEL, "max_hexes": g.MAX_HEXES,
    "move_hours": g.MOVE_HOURS, "move_every_days": g.MOVE_EVERY_DAYS, "visit_every_hours": g.VISIT_EVERY_HOURS,
    "dark_matter_bonus": g.DARK_MATTER_BONUS, "survey_radius_step": g.SURVEY_RADIUS_STEP,
    "played_guard_s": co.PLAYED_GUARD_S, "read_fresh_s": co.READ_FRESH_S,
    "quests": {
        "books": [g.quest_books(l) for l in range(0, 61)],
        "typical": [g.typical_income(l) for l in range(0, 61)],
        "delivery_items": list(g.DELIVERY_ITEMS), "slots": g.DELIVERY_SLOTS, "days": g.DELIVERY_DAYS, "hours": g.DELIVERY_INCOME_HOURS,
        "bonus": list(g.DELIVERY_BONUS), "books_share": g.REWARD_BOOKS_SHARE,
    },
    "campus_levels": [{"level": lv, "stage": g.campus_stage(lv), "supervisors": lv * g.SUPERVISORS_PER_LEVEL, "queueSlots": g.queue_slots(lv),
                       "surveyRadius": g.survey_max_radius(lv), "plants": [k for k, (_n, u, _m, _r) in g.FACTORIES.items() if u == lv],
                       "tiers": [t for t, u in g.TIER_UNLOCK.items() if u == lv], "cost": g.campus_upgrade(lv - 1) if lv > 1 else None}
                      for lv in range(1, g.CAMPUS_MAX + 1)],
    "hex": {
        "op_names": {op: n for op, (n, _l, _i, _u) in g.OPERATIONS.items()},
        "ops": [[op, [[i, tier, rate] for i, (tier, rate) in items.items()]] for op, (_n, _l, items, _u) in g.OPERATIONS.items()],
        "build_price": {op: {i: [co.build_price(op, i, l) for l in range(0, 61)] for i in items} for op, (_n, _l, items, _u) in g.OPERATIONS.items()},
        "lease_price": {op: {i: co.lease_price(op, i) for i in items} for op, (_n, _l, items, _u) in g.OPERATIONS.items()},
        "tier_unlock": {str(t): lv for t, lv in g.TIER_UNLOCK.items()},
        "survey_base_m": g.SURVEY_BASE_M, "survey_base_tax": g.SURVEY_BASE_TAX, "survey_exponent": g.SURVEY_EXPONENT,
        "explore_m": g.EXPLORE_M, "inspection_range": g.INSPECTION_RANGE_M, "bulk_cancel_s": g.LEASE_BULK_CANCEL_S,
        "first_hex_starter": g.FIRST_HEX_STARTER, "build_range": co.BUILD_RANGE_M, "gps_tolerance": co.GPS_TOLERANCE_M,
        "ta180m_value_mg": g.ta180m_value_mg(), "dm_first": g.DARK_MATTER_FIRST_MG, "dm_growth": g.DARK_MATTER_GROWTH,
        "shared_hex_s": co.SHARED_HEX_S, "shared_hex_m": co.SHARED_HEX_M, "hex_r": co.HEX_R,
    },
}
path = "P:/OpenRes/spike-stdb/module/src/gamedata.json"
open(path, "w", encoding="utf-8").write(json.dumps(out, ensure_ascii=False, separators=(",", ":")))
print("gamedata.json", os.path.getsize(path), "bytes;", len(out["factories"]), "plants,", len(out["raw"]), "raw items")
