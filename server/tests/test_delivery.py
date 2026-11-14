"""Delivery quests and the uses every item got (owner 2026-11-10, plans/item_audit)."""
import datetime

import econ
import gamedata as g
import main
from helpers import call, credits
from test_company import campus_level, put, setup_hq

Q = "/api/v1/quests"


def _stock(hid, item):
    with main.get_db() as conn:
        r = conn.execute("SELECT qty FROM co_stock WHERE hid=? AND item=?", (hid, item)).fetchone()
        return r[0] if r else 0


def test_every_item_has_a_use():
    used = {"books"} | set(g.DELIVERY_ITEMS) | g.UNTRADABLE | {g.ENERGY}
    for _name, _unlock, _margin, recipes in g.FACTORIES.values():
        for inputs, _out, _hours, _kwh in recipes:
            used |= set(inputs)
    for _level, materials in g.CAMPUS_MATERIALS:
        used |= set(materials)
    assert sorted(set(g.ITEM_NAMES) - used) == []
    assert set(g.PRICES) >= set(g.ITEM_NAMES) - g.UNTRADABLE


def test_sea_fish_come_from_the_fish_farm_and_nothing_needs_the_sea():
    # owner 2026-11-13: cod, tuna and smoked fish are removed from the game; the fish farm keeps the other fish
    raw = g.raw_items()
    for fish in ("sardines", "carp", "trout"):
        assert raw[fish][0] == "fish_farm" and g.OPERATIONS["fish_farm"][1] == "any"
    assert "cod" not in raw and "tuna" not in raw and "smoked_fish" not in g.PRICES


def test_campus_materials_only_ask_for_what_can_be_made():
    for start, materials in g.CAMPUS_MATERIALS:
        for item in set(materials) & {"furniture", "phones", "laptops", "medical_devices"}:
            assert g.item_level(item) < start, (item, start)          # its plant has been open for a while
    assert "furniture" in g.campus_upgrade(20)["materials"] and "furniture" not in g.campus_upgrade(15)["materials"]
    assert {"phones", "laptops", "medical_devices"} <= set(g.campus_upgrade(49)["materials"])


def test_no_delivery_quests_before_the_first_item_can_be_made():
    _hid, sid = setup_hq("dqa", at=(46.10, 16.30))
    d = call(Q, sid)
    assert d["deliveries"] == [] and d["deliveriesFrom"] == min(g.item_level(i) for i in g.DELIVERY_ITEMS)


def test_delivery_quests_are_dealt_shipped_once_and_replaced_the_next_day():
    hid, sid = setup_hq("dqb", at=(46.20, 16.40))
    campus_level(hid, 20)
    orders = call(Q, sid)["deliveries"]
    assert len(orders) == g.DELIVERY_SLOTS and len({o["item"] for o in orders}) == g.DELIVERY_SLOTS
    assert [o["id"] for o in call(Q, sid)["deliveries"]] == [o["id"] for o in orders]          # stable
    for o in orders:
        assert g.item_level(o["item"]) <= 20 and not o["canShip"] and not o["delivered"]
        worth = o["qty"] * g.PRICES[o["item"]]
        assert 1.09 * worth <= o["credits"] <= 1.51 * worth + 100                          # beats selling it, modestly
        assert 0.9 < worth / (g.typical_income(20) * g.DELIVERY_INCOME_HOURS) < 1.1           # grows with the Campus
        assert o["books"] > g.quest_books(20) and 0.04 < o["books"] * g.PRICES["books"] / worth < 0.06
    o = orders[0]
    assert call(Q + "/deliver", sid, id=o["id"])["code"] == "stock"
    put(hid, o["item"], o["qty"] + 5)
    put(hid, "books", 0)
    assert [x for x in call(Q, sid)["deliveries"] if x["id"] == o["id"]][0]["canShip"]
    before = credits(hid)
    r = call(Q + "/deliver", sid, id=o["id"])
    assert r["err"] == 0 and r["credits"] == o["credits"] and r["books"] == o["books"]
    assert credits(hid) == before + o["credits"] and _stock(hid, o["item"]) == 5 and _stock(hid, "books") == o["books"]
    assert call(Q + "/deliver", sid, id=o["id"])["code"] == "already_claimed"
    assert credits(hid) == before + o["credits"]
    # today the slot shows the shipped order; tomorrow it holds a new one
    shown = call(Q, sid)["deliveries"]
    assert len(shown) == g.DELIVERY_SLOTS and [x for x in shown if x["id"] == o["id"]][0]["delivered"]
    with main.get_db() as conn:
        yesterday = (econ.utcnow() - datetime.timedelta(days=1)).isoformat()
        conn.execute("UPDATE delivery_quests SET delivered_at=? WHERE id=?", (yesterday, o["id"]))
        conn.commit()
    fresh = call(Q, sid)["deliveries"]
    assert len(fresh) == g.DELIVERY_SLOTS and o["id"] not in [x["id"] for x in fresh]
    assert not any(x["delivered"] for x in fresh)


def test_an_order_nobody_shipped_ends_and_is_replaced():
    hid, sid = setup_hq("dqc", at=(46.30, 16.50))
    campus_level(hid, 10)
    orders = call(Q, sid)["deliveries"]
    o = orders[0]
    with main.get_db() as conn:
        conn.execute("UPDATE delivery_quests SET expires_at=? WHERE id=?",
                     ((econ.utcnow() - datetime.timedelta(minutes=1)).isoformat(), o["id"]))
        conn.commit()
    put(hid, o["item"], o["qty"])
    assert call(Q + "/deliver", sid, id=o["id"])["code"] == "expired"
    fresh = call(Q, sid)["deliveries"]
    assert len(fresh) == len(orders) and o["id"] not in [x["id"] for x in fresh]


def test_a_small_campus_gets_one_order_per_kind_of_goods():
    """Owner 2026-11-11: at Campus 5 only fish products can be made, and all three orders asked for them."""
    hid, sid = setup_hq("dqf", at=(46.60, 16.80))
    campus_level(hid, 5)
    orders = call(Q, sid)["deliveries"]
    assert [o["item"] for o in orders] == ["fish_products"]
    # three open orders for the same goods, as the first version dealt them: the extra ones are taken back
    with main.get_db() as conn:
        o = conn.execute("SELECT * FROM delivery_quests WHERE id=?", (orders[0]["id"],)).fetchone()
        for slot in (1, 2):
            conn.execute("INSERT INTO delivery_quests(hid, slot, item, qty, credits, books, created_at, expires_at) "
                         "VALUES(?,?,?,?,?,?,?,?)", (hid, slot, "fish_products", o["qty"], o["credits"], o["books"],
                                                     o["created_at"], o["expires_at"]))
        conn.commit()
    assert [x["id"] for x in call(Q, sid)["deliveries"]] == [orders[0]["id"]]
    campus_level(hid, 9)                                   # grocery packs and juice can be made now
    grown = call(Q, sid)["deliveries"]
    assert len(grown) == 3 and len({x["item"] for x in grown}) == 3 and grown[0]["id"] == orders[0]["id"]


def test_another_company_cannot_ship_my_order():
    hid, sid = setup_hq("dqd", at=(46.40, 16.60))
    campus_level(hid, 10)
    o = call(Q, sid)["deliveries"][0]
    other, osid = setup_hq("dqe", at=(46.50, 16.70))
    put(other, o["item"], o["qty"])
    assert call(Q + "/deliver", osid, id=o["id"])["code"] == "not_found"


def test_a_shipped_kind_is_not_on_order_again_the_same_day():
    """Owner 2026-11-11 (production, Campus 5): after shipping the only kind of goods, the duplicate came back at once."""
    hid, sid = setup_hq("dqg", at=(46.70, 16.90))
    campus_level(hid, 5)
    first = call(Q, sid)["deliveries"][0]
    with main.get_db() as conn:                           # the duplicate the first version left behind
        o = conn.execute("SELECT * FROM delivery_quests WHERE id=?", (first["id"],)).fetchone()
        conn.execute("INSERT INTO delivery_quests(hid, slot, item, qty, credits, books, created_at, expires_at) "
                     "VALUES(?,?,?,?,?,?,?,?)", (hid, 1, "fish_products", o["qty"], o["credits"], o["books"],
                                                 o["created_at"], o["expires_at"]))
        conn.commit()
    put(hid, "fish_products", first["qty"])
    assert call(Q + "/deliver", sid, id=first["id"])["err"] == 0
    shown = call(Q, sid)["deliveries"]
    assert [x["item"] for x in shown] == ["fish_products"] and shown[0]["delivered"] is True
