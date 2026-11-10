"""OpenRes 0.3 game data: items, land, operations, factories, Campus, supervisors, survey, leases.

Everything the economy needs lives here as plain data plus a few formulas. Prices are derived,
never typed in: a raw item's price comes from what its hex should earn per hour; a product's price
from its inputs (plus energy) and the factory's margin. Run tools/simulate.py to see how the
numbers play out over two years.

Items have text keys ("iron_ore", "books"). Quantities are whole units, except electricity
(stored in Wh, recipes written in kWh) and Tantalum-180m (milligrams).
"""
from __future__ import annotations

import os


# ── Raw items: where they come from and how fast ───────────────────────────────────────────────
# Income tiers: what a hex earns per hour at 100 % quality without a supervisor.
TIER_INCOME = {1: 600, 2: 1_500, 3: 4_000, 4: 10_000, 5: 25_000}
# Campus level that unlocks building hexes of each tier.
TIER_UNLOCK = {1: 1, 2: 5, 3: 15, 4: 25, 5: 35}

LANDS = {
    "mineral": "Mineral deposit",
    "forest": "Forest",
    "farmland": "Farmland",
    "pasture": "Pasture",
    "any": "Any land",
    "water": "Sea, lakes and big rivers",
}

# operation key -> (name, land, {item: (tier, units per hour at 100 %)}, unlock Campus level or None)
OPERATIONS = {
    "mine": ("Mine", "mineral", {
        "stone": (1, 120), "sand": (1, 120), "clay": (1, 100), "limestone": (1, 100), "coal": (1, 80),
        "iron_ore": (2, 60), "copper_ore": (2, 50), "bauxite": (2, 50),
        "gold_ore": (3, 10), "lithium_ore": (3, 20),
        "uranium_ore": (4, 5),
        "coltan": (5, 2),
    }, None),
    "oil_well": ("Oil well", "mineral", {"crude_oil": (2, 40)}, None),
    "logging_camp": ("Logging camp", "forest", {"wood": (1, 100)}, None),
    # farms, ranches and fish farms go anywhere on land, always at full quality (owner 2026-10-26:
    # "livestock/agriculture does not care about heatmaps")
    "farm": ("Farm", "any", {
        "wheat": (1, 150), "potatoes": (1, 150), "corn": (1, 150), "tomatoes": (1, 120),
        "sugar_beet": (1, 120), "apples": (2, 100), "grapes": (2, 80), "cotton": (2, 80),
    }, None),
    "ranch": ("Ranch", "any", {
        "milk": (1, 100), "eggs": (1, 120), "wool": (2, 40), "honey": (2, 30),
        "beef": (2, 30), "pork": (2, 40), "chicken": (2, 50),
    }, None),
    # owner 2026-11-10: sea fish come from the fish farm too, so every player can have them, wherever they live
    # (the fishing port stays switched off: it would only serve players by the sea)
    "fish_farm": ("Fish farm", "any", {"carp": (2, 40), "trout": (2, 30), "sardines": (2, 60), "cod": (3, 30),
                                       "tuna": (3, 20)}, None),
    "fishing_port": ("Fishing port", "water", {"sardines": (2, 60), "cod": (3, 30), "tuna": (3, 20)}, None),
    "solar_farm": ("Solar farm", "any", {"electricity": (2, None)}, None),
    "wind_farm": ("Wind farm", "any", {"electricity": (2, None)}, None),
}

# Item ids that changed: systems.rename_items moves every stored copy to the new id once
ITEM_RENAMES = {"chicken_meat": "chicken"}       # owner 2026-11-07: Chicken, like Beef and Pork

ITEM_NAMES = {
    "stone": "Stone", "sand": "Sand", "clay": "Clay", "limestone": "Limestone", "coal": "Coal",
    "iron_ore": "Iron ore", "copper_ore": "Copper ore", "bauxite": "Bauxite", "gold_ore": "Gold ore",
    "lithium_ore": "Lithium ore", "uranium_ore": "Uranium ore", "coltan": "Coltan", "crude_oil": "Crude oil",
    "wood": "Wood", "wheat": "Wheat", "potatoes": "Potatoes", "corn": "Corn", "tomatoes": "Tomatoes",
    "sugar_beet": "Sugar beet", "apples": "Apples", "grapes": "Grapes", "cotton": "Cotton",
    "milk": "Milk", "eggs": "Eggs", "wool": "Wool", "honey": "Honey", "beef": "Beef", "pork": "Pork",
    "chicken": "Chicken", "carp": "Carp", "trout": "Trout", "sardines": "Sardines", "cod": "Cod",
    "tuna": "Tuna", "electricity": "Electricity", "smoked_fish": "Smoked fish",
    "lumber": "Lumber", "wood_pellets": "Wood pellets", "paper": "Paper", "books": "Books",
    "furniture": "Furniture", "bricks": "Bricks", "cement": "Cement", "concrete": "Concrete", "glass": "Glass",
    "steel": "Steel", "aluminium": "Aluminium", "copper_wire": "Copper wire", "plastics": "Plastics",
    "flour": "Flour", "sugar": "Sugar", "dairy_products": "Dairy products", "meat_products": "Meat products",
    "fish_products": "Fish products", "grocery_packs": "Grocery packs", "juice": "Juice", "meals": "Meals",
    "fabric": "Fabric", "clothing": "Clothing", "sweets": "Sweets", "fuel_rods": "Fuel rods",
    "silicon": "Silicon", "wafers": "Wafers", "microchips": "Microchips", "batteries": "Batteries",
    "phones": "Phones", "laptops": "Laptops", "computers": "Computers", "servers": "Servers",
    "supercomputers": "Supercomputers", "medical_devices": "Medical devices", "tantalum": "Tantalum",
    "ta180m": "Tantalum-180m",
}
UNTRADABLE = {"ta180m"}                 # strategic: produced, never sold
ENERGY = "electricity"                  # stored in Wh; recipes below say kWh

# ── Factories (inside the Campus) ──────────────────────────────────────────────────────────────────
# key -> (name, unlock Campus level, margin, [recipes]); recipe = (inputs, (output, qty), hours, kWh)
# A level-L factory runs L batches in parallel. The first recipe of a product sets its price.
FACTORIES = {
    # energy
    "coal_power": ("Coal power plant", 2, 0.20, [({"coal": 10}, (ENERGY, 25), 1, 0)]),
    "pellet_power": ("Pellet power plant", 4, 0.20, [({"wood_pellets": 10}, (ENERGY, 30), 1, 0)]),
    "uranium_enrichment": ("Uranium enrichment", 26, 0.35, [({"uranium_ore": 2}, ("fuel_rods", 1), 4, 500)]),
    "nuclear_power": ("Nuclear power plant", 28, 0.25, [({"fuel_rods": 1}, (ENERGY, 3_000), 4, 0)]),
    # wood
    "sawmill": ("Sawmill", 1, 0.30, [({"wood": 10}, ("lumber", 8), 1, 5)]),
    "pellet_plant": ("Pellet plant", 3, 0.25, [({"wood": 10}, ("wood_pellets", 10), 1, 2)]),
    "paper_mill": ("Paper mill", 4, 0.35, [({"wood": 20}, ("paper", 10), 1, 20)]),
    # owner 2026-11-10: books are a reward, so they are hard to make: 20 paper a book (it was 5)
    "printing_house": ("Printing house", 5, 0.40, [({"paper": 20}, ("books", 1), 1, 5)]),
    "furniture_factory": ("Furniture factory", 12, 0.45, [({"lumber": 10, "steel": 2}, ("furniture", 2), 2, 10)]),
    # construction
    "brick_works": ("Brick works", 2, 0.30, [({"clay": 20, "coal": 2}, ("bricks", 20), 1, 10)]),
    "cement_plant": ("Cement plant", 6, 0.30, [({"limestone": 20, "coal": 5}, ("cement", 15), 1, 30)]),
    "concrete_plant": ("Concrete plant", 8, 0.30, [({"cement": 5, "sand": 10, "stone": 10}, ("concrete", 20), 1, 10)]),
    "glass_works": ("Glass works", 7, 0.35, [({"sand": 20, "coal": 3}, ("glass", 10), 1, 40)]),
    "steel_works": ("Steel works", 9, 0.35, [({"iron_ore": 10, "coal": 5}, ("steel", 5), 1, 50)]),
    "aluminium_smelter": ("Aluminium smelter", 14, 0.40, [({"bauxite": 10}, ("aluminium", 4), 2, 200)]),
    "wire_mill": ("Wire mill", 11, 0.35, [({"copper_ore": 10}, ("copper_wire", 8), 1, 30)]),
    "plastics_plant": ("Plastics plant", 13, 0.40, [({"crude_oil": 10}, ("plastics", 8), 1, 40)]),
    # food
    # owner 2026-11-10: every item has a use (plans/item_audit: corn and the sea fish had none)
    "flour_mill": ("Flour mill", 3, 0.30, [({"wheat": 20}, ("flour", 15), 1, 5), ({"corn": 20}, ("flour", 15), 1, 5)]),
    "sugar_refinery": ("Sugar refinery", 6, 0.30, [({"sugar_beet": 20}, ("sugar", 5), 1, 10)]),
    "food_processing": ("Food processing plant", 5, 0.35, [
        ({"milk": 20}, ("dairy_products", 10), 1, 5),
        ({"beef": 10}, ("meat_products", 10), 1, 10),
        ({"pork": 12}, ("meat_products", 10), 1, 10),
        ({"chicken": 15}, ("meat_products", 10), 1, 10),
        ({"carp": 10}, ("fish_products", 8), 1, 5),
        ({"trout": 8}, ("fish_products", 8), 1, 5),
        ({"sardines": 15}, ("fish_products", 8), 1, 5),
        # the premium fish product: only from the tier-3 fish, smoked over wood
        ({"cod": 3, "wood": 5}, ("smoked_fish", 4), 1, 10),
        ({"tuna": 2, "wood": 5}, ("smoked_fish", 4), 1, 10),
    ]),
    "grocery_packing": ("Grocery packing", 8, 0.35, [({"potatoes": 10, "tomatoes": 10, "apples": 5}, ("grocery_packs", 5), 1, 5)]),
    "juice_plant": ("Juice plant", 9, 0.35, [({"apples": 10}, ("juice", 8), 1, 10), ({"grapes": 10}, ("juice", 8), 1, 10)]),
    "textile_mill": ("Textile mill", 10, 0.35, [({"cotton": 10}, ("fabric", 8), 1, 20), ({"wool": 5}, ("fabric", 8), 1, 20)]),
    "restaurant_kitchen": ("Restaurant kitchen", 15, 0.50, [
        ({"meat_products": 2, "flour": 4, "tomatoes": 4, "dairy_products": 2}, ("meals", 5), 1, 10),
        ({"fish_products": 3, "flour": 4, "potatoes": 6}, ("meals", 5), 1, 10),          # fish and chips
    ]),
    "clothing_factory": ("Clothing factory", 16, 0.45, [({"fabric": 10}, ("clothing", 4), 2, 20)]),
    "confectionery": ("Confectionery", 18, 0.45, [({"sugar": 5, "flour": 5, "honey": 2, "eggs": 5}, ("sweets", 5), 1, 10)]),
    # electronics
    "silicon_refinery": ("Silicon refinery", 18, 0.40, [({"sand": 20}, ("silicon", 5), 2, 300)]),
    "wafer_fab": ("Wafer fab", 20, 0.45, [({"silicon": 5}, ("wafers", 4), 2, 200)]),
    "battery_plant": ("Battery plant", 20, 0.45, [({"lithium_ore": 5, "aluminium": 2}, ("batteries", 10), 2, 100)]),
    "chip_fab": ("Chip fab", 22, 0.50, [({"wafers": 4, "gold_ore": 1, "copper_wire": 4}, ("microchips", 20), 3, 500)]),
    "electronics_assembly": ("Electronics assembly", 24, 0.45, [
        ({"microchips": 3, "batteries": 1, "glass": 1, "plastics": 1, "aluminium": 1}, ("phones", 1), 1, 5),
        ({"microchips": 6, "batteries": 2, "glass": 2, "plastics": 3, "aluminium": 3}, ("laptops", 1), 2, 10),
        ({"microchips": 8, "plastics": 4, "steel": 4, "copper_wire": 4}, ("computers", 1), 2, 15),
    ]),
    "server_plant": ("Server plant", 30, 0.45, [({"computers": 4, "copper_wire": 10, "steel": 10}, ("servers", 1), 4, 1_000)]),
    "supercomputer_center": ("Supercomputer center", 34, 0.50, [({"servers": 10, "microchips": 100}, ("supercomputers", 1), 12, 20_000)]),
    "medical_lab": ("Medical lab", 38, 0.50, [({"supercomputers": 1, "microchips": 200, "plastics": 200, "steel": 100, "glass": 100}, ("medical_devices", 50), 12, 5_000)]),
    # top tier
    "tantalum_refinery": ("Tantalum refinery", 36, 0.45, [({"coltan": 10}, ("tantalum", 1), 4, 2_000)]),
    "isotope_lab": ("Isotope lab", 40, 0.60, [({"tantalum": 10, "supercomputers": 1}, ("ta180m", 5), 24, 500_000)]),
}

FACTORY_BUILD_HOURS = 24          # a level-1 factory costs about this many hours of its own profit
FACTORY_GROWTH = 1.12             # each further level costs 12 % more
FACTORY_GROWTH_OVERRIDE = {"isotope_lab": 1.40}     # Ta-180m must stay scarce
# Throughput: one factory level processes inputs worth about this much per hour (a level-1
# sawmill handles ~5 forest hexes); factories unlocked later process more.
FACTORY_INPUT_BASE = 3_000
FACTORY_INPUT_GROWTH = 1.12       # per Campus unlock level


# ── Derived prices ─────────────────────────────────────────────────────────────────────────────

def raw_items() -> dict:
    """item -> (operation, tier, units/h) for everything that comes from a hex."""
    out = {}
    for op, (_, _, items, _) in OPERATIONS.items():
        for item, (tier, rate) in items.items():
            if item != ENERGY:
                out.setdefault(item, (op, tier, rate))
    return out


def _derive_prices() -> dict:
    prices = {item: TIER_INCOME[tier] / rate for item, (_, tier, rate) in raw_items().items()}
    # products, in dependency order (a product's first recipe whose inputs are all priced)
    pending = {(f, i): r for f, (_, _, _, recipes) in FACTORIES.items() for i, r in enumerate(recipes)}
    while True:
        progress = False
        for (fkey, i), (inputs, (out, qty), _h, kwh) in list(pending.items()):
            if out in prices and out != ENERGY:
                del pending[(fkey, i)]
                continue
            need = list(inputs) + ([ENERGY] if kwh else [])
            if all(x in prices for x in need):
                cost = sum(prices[x] * q for x, q in inputs.items()) + (prices[ENERGY] * kwh if kwh else 0)
                if out == ENERGY:
                    if ENERGY not in prices:                       # coal power sets the kWh price
                        prices[ENERGY] = cost * (1 + FACTORIES[fkey][2]) / qty
                else:
                    prices[out] = cost * (1 + FACTORIES[fkey][2]) / qty
                del pending[(fkey, i)]
                progress = True
        if not progress:
            break
    return prices


PRICES = _derive_prices()            # credits per unit (electricity: per kWh; ta180m: per mg)


def recipe_cost(recipe) -> float:
    inputs, _out, _h, kwh = recipe
    return sum(PRICES[x] * q for x, q in inputs.items()) + PRICES[ENERGY] * kwh


def factory_scale(fkey: str) -> int:
    """Batches a level-1 factory runs at once (its first recipe sets the size)."""
    recipe = FACTORIES[fkey][3][0]
    target = FACTORY_INPUT_BASE * FACTORY_INPUT_GROWTH ** (FACTORIES[fkey][1] - 1)
    return max(1, round(target / (recipe_cost(recipe) / recipe[2])))


def recipe_profit_per_hour(fkey: str, i: int = 0) -> float:
    """Value added per hour by one level of a factory, at system prices."""
    recipe = FACTORIES[fkey][3][i]
    inputs, (out, qty), hours, kwh = recipe
    value = PRICES[out] * qty
    return (value - recipe_cost(recipe)) / hours * factory_scale(fkey)


def recipe_input_per_hour(fkey: str, i: int = 0) -> float:
    """Credits' worth of inputs (and energy) one factory level uses per hour."""
    recipe = FACTORIES[fkey][3][i]
    return recipe_cost(recipe) / recipe[2] * factory_scale(fkey)


def factory_upgrade_cost(fkey: str, level: int) -> int:
    """Credits to go from `level` to level + 1 (level 0 = building it)."""
    base = max(recipe_profit_per_hour(fkey, i) for i in range(len(FACTORIES[fkey][3]))) * FACTORY_BUILD_HOURS
    return int(round(base * FACTORY_GROWTH_OVERRIDE.get(fkey, FACTORY_GROWTH) ** level, -2))


# ── Hexes: build and lease ─────────────────────────────────────────────────────────────────────
HEX_BUILD_HOURS = 96               # a hex costs 4 days of its own output (at 100 % quality)
# owner 2026-11-01: the start money bought about 10 hexes, then nothing happened for two weeks. New companies
# build cheaply and learn the game: a quarter of the price at Campus 1, the full price from Campus 10.
HEX_EARLY_SHARE = 0.25
HEX_FULL_PRICE_LEVEL = 10
LEASE_DAYS = 90                    # the most a lease can run; renewing sets it back to 90 days
LEASE_HOURS = 24                   # a full renewal costs one day of the hex's output
LEASE_FULL_PRICE_DAYS = 30         # the renewal price grows with the days used, full from 30 on:
                                   # renewing late gives more days for the same price (owner 2026-10-26)


LEASE_RENEW_MIN_HOURS = 24         # a lease can be renewed only a day after the last renewal
LEASE_CRITICAL_DAYS = 30           # the map shows the countdown only in the last 30 days
LEASE_CANCEL_REFUND = 0.30         # cancelling returns 30 % of the value of the days left
LEASE_BULK_CANCEL_S = 5            # "cancel all": at most one bulk cancel every 5 s


def lease_renew_factor(days_left: float) -> float:
    """Share of the full renewal price, from the days left on the lease."""
    used = max(0.0, LEASE_DAYS - days_left)
    return min(used, LEASE_FULL_PRICE_DAYS) / LEASE_FULL_PRICE_DAYS
MAX_HEXES = 10_000
SOLAR_KWH_PER_HOUR = TIER_INCOME[2] / PRICES[ENERGY] * 0.8      # a bit below a tier-2 hex
WIND_KWH_PER_HOUR = TIER_INCOME[2] / PRICES[ENERGY] * 0.9


def hex_income(item: str) -> float:
    """Credits per hour of a hex at 100 % quality without a supervisor."""
    if item == ENERGY:
        return TIER_INCOME[2]
    return TIER_INCOME[raw_items()[item][1]]


def hex_price_share(campus_level: int) -> float:
    """Share of the full build price a company pays at this Campus level."""
    return min(1.0, HEX_EARLY_SHARE + (1 - HEX_EARLY_SHARE) * (max(1, campus_level) - 1) / (HEX_FULL_PRICE_LEVEL - 1))


def hex_build_cost(item: str, campus_level: int = HEX_FULL_PRICE_LEVEL) -> int:
    return int(round(hex_income(item) * HEX_BUILD_HOURS * hex_price_share(campus_level), -2))


def lease_cost(item: str) -> int:
    return int(round(hex_income(item) * LEASE_HOURS, -2))


# ── Supervisors and education ──────────────────────────────────────────────────────────────────
SUPERVISORS_PER_LEVEL = 10
# step -> (name, output boost, hours, books, credits)
EDUCATION = {
    0: ("Untrained", 0.25, 0, 0, 0),
    1: ("Course", 0.50, 0.5, 10, 20_000),
    2: ("Diploma", 1.00, 3, 50, 200_000),
    3: ("Degree", 1.50, 6, 200, 2_000_000),
    4: ("Master's", 2.00, 12, 1_000, 20_000_000),
}
QUEUE_UNLOCKS = (10, 20, 30, 40, 50)         # one more education queue slot at each of these levels


# The map's base tiles, sent to the app in the catalog (owner 2026-11-03): if OpenStreetMap ever asks us to
# move, set TILE_URL (and TILE_ATTRIBUTION, TILE_MAX_ZOOM) in the server's environment and every player
# switches on the next start, without a new app release.
TILE_URL = os.environ.get("TILE_URL") or "https://tile.openstreetmap.org/{z}/{x}/{y}.png"
TILE_ATTRIBUTION = os.environ.get("TILE_ATTRIBUTION") or "© OpenStreetMap contributors"
TILE_MAX_ZOOM = int(os.environ.get("TILE_MAX_ZOOM") or 19)

# the first hex a company builds puts this much of its product in Central Storage at once, so a new
# player has something to sell in the tutorial right away (owner 2026-11-03)
FIRST_HEX_STARTER = 10

# dev server only (docker-compose of P:/Resources-dev): every education takes this many seconds, for testing
DEV_EDUCATION_SECONDS = float(os.environ.get("DEV_EDUCATION_SECONDS") or 0)


def education_hours(step: int) -> float:
    return DEV_EDUCATION_SECONDS / 3600 if DEV_EDUCATION_SECONDS else EDUCATION[step][2]


def queue_slots(campus_level: int) -> int:
    return 1 + sum(1 for lv in QUEUE_UNLOCKS if campus_level >= lv)


# ── Campus: 50 levels in 5 stages ────────────────────────────────────────────────────
CAMPUS_MAX = 50
# what the campus looks like at each stage (tools/draw_campus.py draws every level)
CAMPUS_STAGES = [(1, "Temporary camp"), (6, "Small business premises"), (16, "Industrial yard"),
                 (26, "Industrial park"), (39, "Corporate campus")]
CAMPUS_BASE = 1_500_000
CAMPUS_GROWTH = 1.24
# materials by level bracket: share of the level's credit cost paid in these goods (by value)
# owner 2026-11-10: furniture, phones, laptops and medical devices had no use; a growing Campus is furnished and
# equipped with them (small shares on top of the building materials). Each comes in only at a level where its
# plant has been open for a while (furniture 12, phones and laptops 24, medical devices 38).
CAMPUS_MATERIALS = [
    (1, {"lumber": 0.2, "bricks": 0.2}),
    (11, {"bricks": 0.1, "concrete": 0.2, "glass": 0.1}),
    (16, {"bricks": 0.1, "concrete": 0.2, "glass": 0.1, "furniture": 0.05}),
    (21, {"concrete": 0.1, "glass": 0.1, "steel": 0.2, "furniture": 0.05}),
    (31, {"steel": 0.15, "aluminium": 0.15, "copper_wire": 0.1, "phones": 0.05, "laptops": 0.05}),
    (41, {"steel": 0.1, "microchips": 0.15, "computers": 0.15, "phones": 0.05, "laptops": 0.05}),
    (45, {"steel": 0.1, "microchips": 0.15, "computers": 0.15, "phones": 0.05, "laptops": 0.05,
          "medical_devices": 0.05}),
]


def campus_stage(level: int) -> str:
    """The campus's development stage at `level`."""
    return [name for lv, name in CAMPUS_STAGES if level >= lv][-1]


def campus_upgrade(level: int) -> dict:
    """What it takes to go from `level` to level + 1: credits, materials (units), storage level."""
    # the first levels come quickly (a new player should see the Campus grow in the first days)
    ramp = max(0.02, min(1.0, (level / 10) ** 2))
    credits = CAMPUS_BASE * CAMPUS_GROWTH ** (level - 1) * ramp
    shares = [m for start, m in CAMPUS_MATERIALS if level >= start][-1]
    materials = {item: max(1, int(credits * share / PRICES[item])) for item, share in shares.items()}
    return {"credits": int(round(credits, -3)), "materials": materials, "storage": max(1, level // 2)}


# ── Central Storage ────────────────────────────────────────────────────────────────────────────
# One total for everything (owner 2026-10-31: not a limit per item, scarce items shouldn't leave
# room unused): units of all items together; electricity counts per kWh; Tantalum-180m (mg, tiny) is
# kept apart and never counts.
STORAGE_BASE = 250_000            # units in all at level 1
STORAGE_GROWTH = 1.45
STORAGE_COST_BASE = 50_000
STORAGE_COST_GROWTH = 1.30


def storage_capacity(level: int) -> int:
    return int(STORAGE_BASE * STORAGE_GROWTH ** (level - 1))


def storage_upgrade_cost(level: int) -> int:
    return int(round(STORAGE_COST_BASE * STORAGE_COST_GROWTH ** (level - 1), -3))


# ── Weekly inspection ──────────────────────────────────────────────────────────────────────────
INSPECTION_RANGE_M = 200
VISIT_EVERY_HOURS = 8              # owner 2026-11-02: at most one visit in this time

# ── Moving the Campus (plan section 3: once a month, 24 h, cancellable; plants pause meanwhile) ──
MOVE_EVERY_DAYS = 30
MOVE_HOURS = 24


def efficiency(days_since_visit: float) -> float:
    """1.0 up to 7 days after the last Campus visit, then -10 % per missed week, never below 30 %."""
    missed = max(0, int(days_since_visit // 7))
    return max(0.30, 1.0 - 0.10 * missed)


# ── Government survey ──────────────────────────────────────────────────────────────────────────
SURVEY_BASE_M = 100
SURVEY_BASE_TAX = 1_000            # for 100 m; bigger surveys cost less per area
SURVEY_EXPONENT = 0.9              # < 1: a big survey is cheaper per area than small ones
SURVEY_RADIUS_STEP = 100             # owner 2026-10-31: 100 m per Campus level (100 m at 1, 5 km at 50)


def survey_tax(radius_m: float) -> int:
    area = (radius_m / SURVEY_BASE_M) ** 2
    return int(round(SURVEY_BASE_TAX * area ** SURVEY_EXPONENT, -2))


def survey_wait_minutes(radius_m: float) -> float:
    """No waiting between surveys, only the tax (owner 2026-10-26)."""
    return 0.0


def survey_max_radius(campus_level: int) -> int:
    return SURVEY_RADIUS_STEP * max(1, campus_level)


# ── Dark matter research ───────────────────────────────────────────────────────────────────────
DARK_MATTER_FIRST_MG = 1_000      # 1 g for level 1
DARK_MATTER_GROWTH = 1.25
DARK_MATTER_BONUS = 0.01          # +1 % output on everything per level


def dark_matter_cost_mg(level: int) -> int:
    """Ta-180m (mg) to reach `level` from level - 1."""
    return int(DARK_MATTER_FIRST_MG * DARK_MATTER_GROWTH ** (level - 1))


# ── Login streak ───────────────────────────────────────────────────────────────────────────────
# owner 2026-11-01: quest rewards instead of fixed credits, so it's worth the same at every Campus level
STREAK_REWARD = [(1, 1), (7, 1.25), (14, 1.5), (30, 2)]   # day reached -> quest rewards a day
QUEST_CAMPUS_SHARE = 0.002                           # a quest reward: this share of the next Campus level
QUEST_MIN_CREDITS = 5000
# ... and materials (plan: "credits + materials"): books, which supervisor education needs
STREAK_MATERIALS = [(1, {"books": 10}), (7, {"books": 50}), (14, {"books": 150}), (30, {"books": 500})]
# owner 2026-11-06: ONE streak, the daily reward's. The bonuses the quest streak used to pay come on these days:
# every 7th day of the streak 5 quest rewards more, every 30th day 10 more (both on day 210, 420, ...)
STREAK_BONUS = [(7, 5), (30, 10)]
QUEST_BOOKS = 10           # owner 2026-11-06: every quest also pays books (education needs them)
EXPLORE_M = 1000           # the "explore" quest: a survey at least this far from your Campus


QUEST_SMOOTH_TO = 10       # up to this Campus level the reward grows a little every level (owner 2026-11-03)


def _quest_formula(campus_level: int) -> int:
    nxt = campus_upgrade(min(max(1, campus_level), CAMPUS_MAX - 1))["credits"]
    return int(round(nxt * QUEST_CAMPUS_SHARE, -2))


def quest_credits(campus_level: int) -> int:
    """A quest reward (and the daily reward's unit). From QUEST_MIN_CREDITS at Campus 1 it grows by the same
    factor every level up to QUEST_SMOOTH_TO, then follows the next Campus level's price: no flat start
    followed by big jumps."""
    lv = max(1, campus_level)
    if lv >= QUEST_SMOOTH_TO:
        return max(QUEST_MIN_CREDITS, _quest_formula(lv))
    top = _quest_formula(QUEST_SMOOTH_TO) / QUEST_MIN_CREDITS
    return int(round(QUEST_MIN_CREDITS * top ** ((lv - 1) / (QUEST_SMOOTH_TO - 1)), -2))


def streak_reward(day: int, campus_level: int) -> int:
    return int(quest_credits(campus_level) * [c for d, c in STREAK_REWARD if day >= d][-1])


def books_factor(campus_level: int) -> int:
    """Book rewards grow with the Campus (owner 2026-11-06): x1 at levels 1-4, x2 from 5, x3 from 10, ... x11 at 50."""
    return 1 + max(0, campus_level) // 5


# owner 2026-11-10: a fixed handful of books is nothing to a company that prints them by the thousand. Late in the
# game the books of a reward are worth this share of its credits; early on the amounts above stay (they are more).
REWARD_BOOKS_SHARE = 0.05


def reward_books(base: int, credits: float, campus_level: int) -> int:
    return max(base * books_factor(campus_level), round(credits * REWARD_BOOKS_SHARE / PRICES["books"]))


def quest_books(campus_level: int) -> int:
    return reward_books(QUEST_BOOKS, quest_credits(campus_level), campus_level)


# ── Delivery quests (owner 2026-11-10) ───────────────────────────────────────────────────────────
# Orders for the goods nothing else needs (plans/item_audit): the company ships them from Central Storage and is
# paid more than the Market's system price, plus books. The amount asked grows with the Campus (owner 2026-11-10:
# "the quantity required should increase, not just the reward"): an order is worth a few hours of what an active
# company of that level earns, and pays 10 to 50 % over the goods' system price.
DELIVERY_ITEMS = ("fish_products", "grocery_packs", "juice", "furniture", "meals", "clothing", "sweets",
                  "smoked_fish", "phones", "laptops", "medical_devices")
DELIVERY_SLOTS = 3          # open orders per company
DELIVERY_DAYS = 7           # an order waits this long
DELIVERY_INCOME_HOURS = 3   # an order's goods are worth this many hours of typical_income() at the Campus level
DELIVERY_BONUS = (1.10, 1.50)   # paid: the goods' system price times a number in this range, drawn per order
# and books worth REWARD_BOOKS_SHARE of the goods
# (selling pays the system price less tax, the system sells at 1.5 times its price: buying there never pays)
# What a company typically earns per hour, by Campus level: the casual profile of tools/simulate.py (720k at
# Campus 19, 1.9M at 27, 6.7M at 36, 20M at 43: 14.8 % more per level, about 105k at Campus 5). A player who plays
# daily earns close to twice that at the same level.
TYPICAL_INCOME_BASE = 105_000
TYPICAL_INCOME_LEVEL = 5
TYPICAL_INCOME_GROWTH = 1.148


def typical_income(campus_level: int) -> float:
    return TYPICAL_INCOME_BASE * TYPICAL_INCOME_GROWTH ** (max(TYPICAL_INCOME_LEVEL, campus_level) - TYPICAL_INCOME_LEVEL)


def item_level(item: str, _seen: tuple = ()) -> int:
    """The Campus level from which a company can make `item` itself (its hex tier, or its plant and inputs)."""
    if item == ENERGY:
        return 1
    raw = raw_items()
    if item in raw:
        return TIER_UNLOCK[raw[item][1]]
    best = CAMPUS_MAX + 1
    for _name, unlock, _margin, recipes in FACTORIES.values():
        for inputs, (out, _qty), _hours, _kwh in recipes:
            if out == item and item not in _seen:
                best = min(best, max([unlock] + [item_level(x, _seen + (item,)) for x in inputs]))
    return best


def delivery_order(item: str, campus_level: int, roll: float = 0.5) -> dict:
    """What a delivery quest for `item` asks and pays at this Campus level; `roll` (0..1) picks the bonus."""
    qty = max(1, round(typical_income(campus_level) * DELIVERY_INCOME_HOURS / PRICES[item]))
    lo, hi = DELIVERY_BONUS
    credits = qty * PRICES[item] * (lo + (hi - lo) * max(0.0, min(1.0, roll)))
    books = max(quest_books(campus_level), round(qty * PRICES[item] * REWARD_BOOKS_SHARE / PRICES["books"]))
    return {"qty": qty, "credits": max(100, int(round(credits, -2))), "books": books}


# ── Staff supplies (owner 2026-11-10) ────────────────────────────────────────────────────────────
# The staff work better when they are looked after: five needs, each worth SUPPLY_BONUS of output on everything
# while its bar is kept up. A bar is filled with goods from Central Storage, as much as the company likes, and
# drains evenly over SUPPLY_DAYS (like the weekly visit, nothing is lost at once). A need opens at the Campus
# level its first goods can be made at, so every new one is a new +2 %.
# need -> (name, goods that fill it)
SUPPLY_NEEDS = {
    "food": ("Food", ("meals", "grocery_packs", "fish_products", "smoked_fish")),
    "drinks": ("Drinks and treats", ("juice", "sweets")),
    "furniture": ("Furniture", ("furniture",)),
    "clothing": ("Clothing", ("clothing",)),
    "technology": ("Technology", ("phones", "laptops", "computers")),
}
SUPPLY_BONUS = 0.02         # output on everything, per need
SUPPLY_DAYS = 30            # a full bar lasts this long
SUPPLY_FULL_ABOVE = 0.5     # the whole bonus while the bar is at least this full; below it, in proportion
# What a full bar costs, in goods at system prices: tuned per Campus level to about 40 % of what the need's +2 %
# earns a typical company in those 30 days (typical_income(): the casual profile of tools/simulate.py; for a player
# who plays daily it is nearer a quarter of the gain).
SUPPLY_BASE = 600_000
SUPPLY_BASE_LEVEL = 5
SUPPLY_GROWTH = 1.148


def supply_level(need: str) -> int:
    """The Campus level a need opens at."""
    return min(item_level(i) for i in SUPPLY_NEEDS[need][1])


def supply_bar_value(campus_level: int) -> int:
    """Credits' worth of goods (system prices) that fill one need's bar from empty."""
    return int(round(SUPPLY_BASE * SUPPLY_GROWTH ** (max(SUPPLY_BASE_LEVEL, campus_level) - SUPPLY_BASE_LEVEL), -3))


def supply_bonus(fill: float) -> float:
    """The output bonus of one need whose bar is `fill` (0..1) full."""
    return SUPPLY_BONUS * max(0.0, min(1.0, fill / SUPPLY_FULL_ABOVE))


def streak_materials(day: int, campus_level: int = 1) -> dict:
    return {k: reward_books(v, streak_reward(day, campus_level), campus_level) if k == "books" else v
            for k, v in [m for d, m in STREAK_MATERIALS if day >= d][-1].items()}


def streak_bonus(day: int, campus_level: int) -> int:
    """The extra credits of a streak day that is a multiple of 7 and/or 30 (0 on other days)."""
    times = sum(t for every, t in STREAK_BONUS if day > 0 and day % every == 0)
    return quest_credits(campus_level) * times


def next_streak_bonus(day: int) -> int:
    """The next streak day (after `day`) that pays a bonus."""
    return min(((day // every) + 1) * every for every, _ in STREAK_BONUS)


# ── XP: the value of what is permanently consumed ──────────────────────────────────────────────
XP_PER_CREDIT = {"campus": 1.0, "storage": 1.0, "factory": 1.0, "education": 1.0, "hex": 1.0,
                 "lease": 1.0, "survey": 0.25, "dark_matter": 1.0}


def ta180m_value_mg() -> float:
    """What one mg of Ta-180m costs to make (its 'value' for XP; it has no market price)."""
    inputs, (_out, qty), _h, kwh = FACTORIES["isotope_lab"][3][0]
    return recipe_cost(FACTORIES["isotope_lab"][3][0]) / qty


def check() -> list[str]:
    """Consistency problems (used by tests)."""
    problems = []
    for f, (_, _, _, recipes) in FACTORIES.items():
        for recipe in recipes:
            for x in list(recipe[0]) + [recipe[1][0]]:
                if x not in ITEM_NAMES:
                    problems.append(f"{f}: unknown item {x}")
                elif x not in PRICES:
                    problems.append(f"{f}: no price for {x}")
    for item in ITEM_NAMES:
        if item not in PRICES:
            problems.append(f"{item}: no price")
    for lv in range(1, CAMPUS_MAX):
        up = campus_upgrade(lv)
        cap = storage_capacity(up["storage"])
        need = sum(up["materials"].values())
        if need > cap * 0.5:              # half the storage stays free for everything else
            problems.append(f"Campus {lv}: {need:,} units of materials fill more than half of storage "
                            f"level {up['storage']} ({cap:,})")
    if not problems:
        for f, (_, _, _, recipes) in FACTORIES.items():
            for i in range(len(recipes)):
                p = recipe_profit_per_hour(f, i)
                if p <= 0:
                    problems.append(f"{f} recipe {i} loses money ({p:.0f}/h)")
    return problems
