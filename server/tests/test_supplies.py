"""Staff supplies (owner 2026-11-10): five needs, +2 % output each, bars that drain over 30 days."""
import datetime

import gamedata as g
import main
from helpers import call
from systems import company as co
from test_company import campus_level, put, setup_hq

GIVE = "/api/v3/supplies/give"


def _stock(hid, item):
    with main.get_db() as conn:
        r = conn.execute("SELECT qty FROM co_stock WHERE hid=? AND item=?", (hid, item)).fetchone()
        return r[0] if r else 0


def _age(hid, days):
    with main.get_db() as conn:
        for need, at in conn.execute("SELECT need, at FROM co_supplies WHERE hid=?", (hid,)).fetchall():
            back = (datetime.datetime.fromisoformat(at) - datetime.timedelta(days=days)).isoformat()
            conn.execute("UPDATE co_supplies SET at=? WHERE hid=? AND need=?", (back, hid, need))
        conn.commit()


def _need(sid, key):
    s = call("/api/v3/state", sid)["campus"]["supplies"]
    return s, [n for n in s["needs"] if n["key"] == key][0]


def test_needs_open_one_by_one_and_cost_grows_with_the_campus():
    levels = {n: g.supply_level(n) for n in g.SUPPLY_NEEDS}
    assert levels == {"food": 8, "drinks": 9, "furniture": 12, "clothing": 16, "technology": 24}
    assert abs(g.SUPPLY_BONUS * len(g.SUPPLY_NEEDS) - 0.10) < 1e-9
    values = [g.supply_bar_value(lv) for lv in range(1, 51)]
    assert values == sorted(values) and values[0] == values[4] == g.SUPPLY_BASE and values[5] > values[4]
    assert g.supply_bonus(1.0) == g.supply_bonus(0.01) == g.SUPPLY_BONUS     # the whole bonus while any time is left
    assert g.supply_bonus(0) == 0                                                  # nothing once it is empty


def test_supplying_fills_a_bar_never_past_full_and_boosts_output():
    hid, sid = setup_hq("spa", at=(47.10, 16.30))
    campus_level(hid, 8)                # food opens at Campus 8 now that the fish products are gone from it
    s, food = _need(sid, "food")
    assert s["bonus"] == 0 and food["open"] and not _need(sid, "drinks")[1]["open"]
    assert [n["from"] for n in s["needs"]] == [8, 9, 12, 16, 24]
    fish = [x for x in food["goods"] if x["item"] == "meals"][0]
    assert fish["full"] * g.PRICES["meals"] >= g.supply_bar_value(8)
    assert call(GIVE, sid, need="food", item="meals", qty=10)["code"] == "stock"
    assert call(GIVE, sid, need="drinks", item="juice", qty=10)["code"] == "locked"
    assert call(GIVE, sid, need="food", item="juice", qty=10)["code"] == "bad_input"
    put(hid, "meals", fish["full"] * 3)
    half = fish["full"] // 4
    r = call(GIVE, sid, need="food", item="meals", qty=half)
    assert r["err"] == 0 and r["used"] == half
    s, food = _need(sid, "food")
    assert 0.24 < food["fill"] <= 0.26 and food["bonus"] == g.SUPPLY_BONUS      # binary: full while any time is left
    r = call(GIVE, sid, need="food", item="meals", qty=fish["full"] * 2)         # far too much: only what fits
    assert r["err"] == 0 and r["used"] <= fish["full"] - half + 1
    assert _stock(hid, "meals") == fish["full"] * 3 - half - r["used"]
    s, food = _need(sid, "food")
    assert food["fill"] == 1.0 and abs(s["bonus"] - g.SUPPLY_BONUS) < 1e-9
    assert call(GIVE, sid, need="food", item="meals", qty=1)["code"] == "full"
    with main.get_db() as conn:
        row = conn.execute("SELECT * FROM co_state WHERE hid=?", (hid,)).fetchone()
        assert abs(co.output_factor(conn, hid, row, co.utcnow()) - (1 + g.SUPPLY_BONUS)) < 1e-9


def test_a_bar_drains_over_thirty_days_and_can_always_be_topped_up():
    hid, sid = setup_hq("spb", at=(47.20, 16.40))
    campus_level(hid, 10)
    put(hid, "juice", 10 ** 7)
    assert call(GIVE, sid, need="drinks", item="juice", qty=10 ** 7)["err"] == 0
    _age(hid, 12)
    s, d = _need(sid, "drinks")
    assert 0.59 < d["fill"] < 0.61 and d["bonus"] == g.SUPPLY_BONUS and 17 < d["daysLeft"] < 19
    _age(hid, 12)                                                    # 24 days: a fifth left
    s, d = _need(sid, "drinks")
    assert 0.19 < d["fill"] < 0.21 and d["bonus"] == g.SUPPLY_BONUS      # still full while any time is left
    assert call(GIVE, sid, need="drinks", item="juice", qty=10 ** 6)["err"] == 0
    assert _need(sid, "drinks")[1]["fill"] == 1.0
    _age(hid, 45)
    s, d = _need(sid, "drinks")
    assert d["fill"] == 0 and s["bonus"] == 0


def test_all_five_needs_give_ten_percent():
    hid, sid = setup_hq("spc", at=(47.30, 16.50))
    campus_level(hid, 30)
    for need, item in (("food", "meals"), ("drinks", "sweets"), ("furniture", "furniture"), ("clothing", "clothing"),
                       ("technology", "laptops")):
        put(hid, item, 10 ** 8)
        assert call(GIVE, sid, need=need, item=item, qty=10 ** 8)["err"] == 0
    s = call("/api/v3/state", sid)["campus"]["supplies"]
    assert abs(s["bonus"] - 0.10) < 1e-9 and s["max"] == s["bonus"]
