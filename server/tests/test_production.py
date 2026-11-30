"""OpenRes 0.3 Production & Assembly: plants, chains, limits (inputs, electricity, storage),
Tantalum-180m and dark matter."""
import gamedata as g
import main
from helpers import call
from systems import production as pr
from test_company import age, put, setup_hq


def stock(sid):
    return call("/api/v3/state", sid)["stock"]


def set_hq(hid, level):
    with main.get_db() as conn:
        conn.execute("UPDATE co_state SET campus_level=? WHERE hid=?", (level, hid))
        conn.execute("UPDATE players SET credits=? WHERE hID=?", (10**13, hid))
        conn.commit()


def test_build_unlock_and_upgrade():
    hid, sid = setup_hq("pl1", at=(45.30, 16.50))
    assert call("/api/v3/plants/build", sid, key="steel_works")["code"] == "level"
    assert call("/api/v3/plants/build", sid, key="nonsense")["code"] == "bad_input"
    r = call("/api/v3/plants/build", sid, key="sawmill")
    assert r["level"] == 1
    assert call("/api/v3/plants/build", sid, key="sawmill")["code"] == "exists"
    credits = call("/api/v3/state", sid)["credits"]
    assert call("/api/v3/plants/upgrade", sid, key="sawmill")["level"] == 2
    assert call("/api/v3/state", sid)["credits"] == credits - g.factory_upgrade_cost("sawmill", 1)
    p = next(x for x in call("/api/v3/plants", sid)["plants"] if x["key"] == "sawmill")
    assert p["level"] == 2 and p["running"] and p["recipes"][0]["output"] == "lumber"


def test_chain_flows_and_is_limited_by_inputs_power_and_room():
    hid, sid = setup_hq("pl2", at=(45.25, 16.55))
    set_hq(hid, 5)
    for key in ("sawmill", "coal_power", "paper_mill"):
        assert call("/api/v3/plants/build", sid, key=key)["err"] == 0
    inputs, (out, qty), hours, _ = pr.batch("sawmill", 0)
    put(hid, "wood", inputs["wood"] * 3)          # enough for 3 batches
    put(hid, "coal", 10_000)
    age(hid, 10)                                   # time for 10 sawmill batches, but wood for only 3
    st = stock(sid)
    assert abs(st["lumber"] - qty * 3) < 1e-6 and st.get("wood", 0) < 1e-6
    # coal power made electricity, and the paper mill had no wood left to use it on
    assert st["electricity"] > 0
    # no electricity: the paper mill stops even with wood
    call("/api/v3/plants/run", sid, key="coal_power", on=0)
    put(hid, "electricity", 0)
    put(hid, "wood", 10_000)
    call("/api/v3/plants/run", sid, key="sawmill", on=0)
    age(hid, 5)
    assert stock(sid).get("paper", 0) == 0
    # with power it runs at its level's rate
    p_in, (p_out, p_qty), p_h, p_kwh = pr.batch("paper_mill", 0)
    put(hid, "electricity", p_kwh * 1000 * 100)
    age(hid, 2)
    assert abs(stock(sid)["paper"] - p_qty * 2 / p_h) < p_qty * 1e-4     # (plus the milliseconds of the test)


def test_switched_off_plant_does_nothing_and_recipes_switch():
    hid, sid = setup_hq("pl3", at=(45.20, 16.60))
    set_hq(hid, 10)
    call("/api/v3/plants/build", sid, key="textile_mill")
    assert call("/api/v3/plants/recipe", sid, key="textile_mill", recipe=1)["err"] == 0     # wool
    assert call("/api/v3/plants/recipe", sid, key="textile_mill", recipe=5)["code"] == "bad_input"
    put(hid, "wool", 10_000)
    put(hid, "electricity", 10**8)
    call("/api/v3/plants/run", sid, key="textile_mill", on=0)
    age(hid, 3)
    assert stock(sid).get("fabric", 0) == 0
    call("/api/v3/plants/run", sid, key="textile_mill", on=1)
    age(hid, 1)
    assert stock(sid)["fabric"] > 0 and stock(sid)["wool"] < 10_000


def test_tantalum_luxury_and_dark_matter():
    hid, sid = setup_hq("pl4", at=(45.15, 16.65))
    set_hq(hid, 40)
    call("/api/v3/plants/build", sid, key="isotope_lab")
    inputs, (out, qty), hours, kwh = pr.batch("isotope_lab", 0)
    for item, q in inputs.items():
        put(hid, item, q * 2)
    put(hid, "electricity", kwh * 1000 * 2)
    age(hid, hours * 2)
    lux = call("/api/v3/luxury", sid)
    assert abs(lux["producedMg"] - qty * 2) < 1e-3 and abs(lux["heldMg"] - qty * 2) < 1e-3
    assert lux["top"][0]["you"]
    assert call("/api/v3/sell", sid, item="ta180m", qty=1)["code"] == "bad_input"        # untradable
    # dark matter opens only when all 500 supervisors are fully educated
    assert call("/api/v3/darkmatter/invest", sid)["code"] == "closed"
    set_hq(hid, 50)
    call("/api/v3/supervisors", sid)                       # (supervisors are created on level-up)
    with main.get_db() as conn:
        from systems import company as co
        co.ensure_supervisors(conn, hid, 50)
        conn.execute("UPDATE co_supervisors SET edu=4 WHERE hid=?", (hid,))
        conn.commit()
    put(hid, "ta180m", g.dark_matter_cost_mg(1))
    dm = call("/api/v3/darkmatter", sid)
    assert dm["open"] and dm["level"] == 0
    assert call("/api/v3/darkmatter/invest", sid)["level"] == 1
    assert call("/api/v3/darkmatter", sid)["bonus"] == g.DARK_MATTER_BONUS
    assert call("/api/v3/state", sid)["campus"]["research"] == g.DARK_MATTER_BONUS     # shown on the Campus
    assert call("/api/v3/luxury", sid)["investedMg"] == g.dark_matter_cost_mg(1)


def _plant(sid, key):
    return [p for p in call("/api/v3/plants", sid)["plants"] if p["key"] == key][0]


def test_a_plant_can_run_several_recipes_that_share_it_evenly():
    """Owner 2026-11-10: make all products, or the chosen ones, each at a smaller rate."""
    hid, sid = setup_hq("plmix", at=(45.25, 16.70))
    set_hq(hid, 10)
    call("/api/v3/plants/build", sid, key="textile_mill")
    assert _plant(sid, "textile_mill")["mix"] == [0]
    assert call("/api/v3/plants/mix", sid, key="textile_mill", recipes="")["code"] == "bad_input"
    assert call("/api/v3/plants/mix", sid, key="textile_mill", recipes="0,7")["code"] == "bad_input"
    assert call("/api/v3/plants/mix", sid, key="textile_mill", recipes="x")["code"] == "bad_input"
    assert call("/api/v3/plants/mix", sid, key="sawmill", recipes="0")["code"] == "not_built"
    # one recipe: a whole plant's worth of fabric from cotton
    c_in, (_, c_qty), c_h, c_kwh = pr.batch("textile_mill", 0)
    w_in, (_, w_qty), w_h, w_kwh = pr.batch("textile_mill", 1)
    put(hid, "cotton", 20_000)
    put(hid, "wool", 20_000)
    put(hid, "electricity", 10**8)
    age(hid, 2)
    alone = stock(sid)["fabric"]
    assert abs(alone - c_qty * 2 / c_h) < c_qty * 1e-3
    # both: each recipe gets half the plant, cotton and wool are both used
    assert call("/api/v3/plants/mix", sid, key="textile_mill", recipes="1,0,1")["mix"] == [0, 1]
    assert _plant(sid, "textile_mill")["mix"] == [0, 1]
    before = stock(sid)
    age(hid, 2)
    after = stock(sid)
    made = after["fabric"] - before["fabric"]
    assert abs(made - (c_qty / c_h + w_qty / w_h)) < (c_qty + w_qty) * 1e-3          # 2 h at half each
    assert abs((before["cotton"] - after["cotton"]) - c_in["cotton"] / c_h) < c_in["cotton"] * 1e-3
    assert abs((before["wool"] - after["wool"]) - w_in["wool"] / w_h) < w_in["wool"] * 1e-3
    # a recipe without its input leaves its half unused: the other one is not sped up
    put(hid, "wool", 0)
    before = stock(sid)["fabric"]
    age(hid, 2)
    assert abs(stock(sid)["fabric"] - before - c_qty / c_h) < c_qty * 1e-3
    # choosing a single recipe the old way ends the mix
    assert call("/api/v3/plants/recipe", sid, key="textile_mill", recipe=1)["err"] == 0
    assert _plant(sid, "textile_mill")["mix"] == [1] and _plant(sid, "textile_mill")["recipe"] == 1


def test_kwh_using_is_the_target_even_when_standby_and_zero_when_off():
    # owner 2026-11-15: "using" is the target a running plant needs per hour, whatever storage holds
    hid, sid = setup_hq("pl3", at=(45.22, 16.52))
    set_hq(hid, 5)
    assert call("/api/v3/plants/build", sid, key="paper_mill")["err"] == 0
    _p_in, _p_out, p_h, p_kwh = pr.batch("paper_mill", 0)
    with main.get_db() as conn:
        conn.execute("UPDATE players SET credits=? WHERE hID=?", (10**13, hid))
        conn.commit()
    put(hid, "electricity", 0)                       # no power in storage: STANDBY, but still a target
    total = call("/api/v3/plants", sid)["kwhUsePerHour"]
    assert abs(total - round(p_kwh / p_h, 2)) < 0.02
    call("/api/v3/plants/run", sid, key="paper_mill", on=0)
    assert call("/api/v3/plants", sid)["kwhUsePerHour"] == 0


def test_the_part_of_its_rate_a_plant_runs_at_is_calculated_at_once_and_does_not_jump():
    """owner 2026-11-16: a power plant short of fuel showed its full kWh. The part of its rate each running recipe
    runs at is calculated from this moment's state (no measuring over time, no waiting, no jumping):
    an input in storage does not limit; an input that is not in storage limits to what comes in per hour."""
    from systems import company as co
    hid, sid = setup_hq("pl-part", at=(45.21, 16.51))
    set_hq(hid, 5)
    assert call("/api/v3/plants/build", sid, key="coal_power")["err"] == 0
    inputs, (out, qty), hours, _ = pr.batch("coal_power", 0)
    assert out == g.ENERGY

    def part(key="coal_power"):
        return _plant(sid, key)["live"]

    put(hid, "coal", 0)
    assert part() == {"0": 0.0}                       # nothing in storage, nothing coming in: STANDBY
    put(hid, "coal", inputs["coal"] / hours)          # an hour of fuel in storage: all of it, at once
    assert part() == {"0": 1.0}
    put(hid, "coal", 0)
    assert part() == {"0": 0.0}                       # taken away: nothing, at once (no percentage in between)
    # a coal hex that delivers less than the plant burns: the plant runs at exactly that part
    with main.get_db() as conn:
        conn.execute("INSERT INTO co_hexes(hid, lat, lng, op, item, quality, built_at, lease_until) "
                     "VALUES(?,?,?,?,?,?,?,?)", (hid, 45.2101, 16.5101, "mine", "coal", 30, "2026-01-01", "2099-01-01"))
        conn.commit()
        row = co.state_row(conn, hid)
        coming = co.income_per_hour(conn, hid, row)["coal"]
        eff = co.output_factor(conn, hid, row, co.utcnow())
    want = coming / (inputs["coal"] / hours * eff)
    assert 0.01 < want < 0.99, want                   # (the test needs a hex that is too small for the plant)
    put(hid, "coal", 0)
    seen = []
    for seconds in (0, 3, 5, 2, 40, 5, 1, 7):         # looked at again and again, at uneven moments
        if seconds:
            age(hid, seconds / 3600)
        seen.append(part()["0"])
    assert all(abs(v - want) < 0.002 for v in seen), (want, seen)
    # a second plant that needs the same coal comes after the power plant and finds none left
    assert call("/api/v3/plants/build", sid, key="brick_works")["err"] == 0
    b_in, _b_out, b_h, _b_kwh = pr.batch("brick_works", 0)
    put(hid, "clay", b_in["clay"] * 10)
    put(hid, "electricity", 10_000_000)
    assert part("brick_works") == {"0": 0.0}
    assert abs(part()["0"] - want) < 0.002
    # with coal in storage both run in full
    put(hid, "coal", (inputs["coal"] / hours + b_in["coal"] / b_h) * 2)
    assert part() == {"0": 1.0} and part("brick_works") == {"0": 1.0}
    # switched off: nothing to report
    call("/api/v3/plants/run", sid, key="coal_power", on=0)
    assert part() == {}
