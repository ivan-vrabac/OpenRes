"""Market on the 0.2.3 items: system trade, buy orders only (one per item, edit/cancel), selling by
filling a buy order, escrow, the sellers' sales tax per item, room in Central Storage, whole units,
concurrency."""
import threading
import uuid

import econ
import gamedata as g
import main
from helpers import call, credits, new_player
from systems import market
from systems.market import TAX_MAX, TAX_MIN, TAX_RATE, sys_buy

M = "/api/v1/market/"
CLAY, GOLD, WOOL = "clay", "gold_ore", "wool"


def rate(item):
    """Today's sales tax of an item (fixed for the day)."""
    with main.get_db() as conn:
        r = market.tax_rate(conn, item)
        conn.commit()
    return r


def net(value, item):
    """What a seller keeps of `value` after the sales tax."""
    return value - round(value * rate(item))


def player(prefix, cr=0):
    hid, sid, _ = new_player(prefix)
    call("/api/v3/state", sid)                       # creates the company (and its start credits)
    with main.get_db() as conn:
        conn.execute("UPDATE players SET credits=? WHERE hID=?", (cr, hid))
        conn.commit()
    return hid, sid


def put(hid, item, q):
    with main.get_db() as conn:
        conn.execute("INSERT INTO co_stock(hid, item, qty) VALUES(?,?,?) ON CONFLICT(hid, item) "
                     "DO UPDATE SET qty=excluded.qty", (hid, item, q))
        conn.commit()


def have(hid, item):
    with main.get_db() as conn:
        r = conn.execute("SELECT qty FROM co_stock WHERE hid=? AND item=?", (hid, item)).fetchone()
    return r[0] if r else 0


def test_system_trade_prices_and_restrictions():
    hid, sid = player("sys", 1_000_000)
    put(hid, CLAY, 1000)
    r = call(M + "system", sid, side="sell", item=CLAY, qty=1000)
    assert r["credits"] == net(round(1000 * g.PRICES[CLAY]), CLAY) and have(hid, CLAY) == 0     # seller pays tax
    r = call(M + "system", sid, side="buy", item=CLAY, qty=100)
    value = round(100 * sys_buy(CLAY))
    assert r["cost"] == value and r["tax"] == 0 and have(hid, CLAY) == 100                  # buying: no tax
    for banned in ("ta180m",):
        assert call(M + "system", sid, side="buy", item=banned, qty=1)["code"] == "restricted"
        assert call(M + "order", sid, item=banned, qty=1, price=10)["code"] == "restricted"
    assert call(M + "system", sid, side="sell", item=CLAY, qty=999999)["code"] == "stock"
    assert call(M + "system", sid, side="buy", item=CLAY, qty=-5)["code"] == "bad_input"
    assert call(M + "system", sid, side="buy", item=CLAY, qty=g.storage_capacity(1))["code"] == "storage_full"


def test_a_system_buy_with_fit_takes_what_fits():
    hid, sid = player("fit", cr=10**10)
    free = call(M + "book", sid, item="wood")["freeSpace"]
    put(hid, "clay", free - 100)                                   # goods came in after the page was opened
    assert call(M + "system", sid, side="buy", item="wood", qty=500)["code"] == "storage_full"
    got = call(M + "system", sid, side="buy", item="wood", qty=500, fit=1)
    assert got["err"] == 0 and got["qty"] == 100
    assert got["cost"] == round(100 * call(M + "book", sid, item="wood")["systemBuy"])   # paid for what came
    assert call(M + "system", sid, side="buy", item="wood", qty=500, fit=1)["code"] == "storage_full"   # now full


def test_overview_lists_tradable_items():
    hid, sid = player("ov")
    put(hid, GOLD, 7)
    items = {i["item"]: i for i in call(M + "overview", sid)["items"]}
    assert "ta180m" not in items and "electricity" in items          # owner 2026-11-10: power is traded too
    assert items[GOLD]["owned"] == 7 and items[GOLD]["systemBuy"] == sys_buy(GOLD)


def test_sell_orders_cannot_be_placed():
    hid, sid = player("nosell")
    put(hid, GOLD, 10)
    assert call(M + "order", sid, side="sell", item=GOLD, qty=10, price=450)["code"] == "bad_input"
    assert have(hid, GOLD) == 10


def test_buy_order_escrow_tax_fill_and_refund():
    b_hid, b_sid = player("buyer", 1_000_000)
    s_hid, s_sid = player("seller", 0)
    price = g.PRICES[GOLD] * 1.2
    q = call(M + "quote", b_sid, action="buy_order", item=GOLD, qty=100, price=price)
    value = round(100 * price)
    assert q == {"err": 0, "value": value, "tax": 0, "total": value, "taxRate": 0}        # buying is tax-free
    r = call(M + "order", b_sid, item=GOLD, qty=100, price=price)
    assert r["escrow"] == value and credits(b_hid) == 1_000_000 - value
    put(s_hid, GOLD, 60)
    r = call(M + "take", s_sid, orderID=r["orderID"], qty=60)           # the seller pays the sales tax
    assert r["value"] == round(60 * price) and credits(s_hid) == net(round(60 * price), GOLD)
    assert have(b_hid, GOLD) == 60
    mine = call(M + "mine", b_sid)["orders"][0]
    assert mine["qtyOpen"] == 40 and mine["item"] == GOLD
    r = call(M + "cancel", b_sid, orderID=mine["id"])
    assert credits(b_hid) == 1_000_000 - round(60 * price)


def test_one_order_per_item_edit_and_priority():
    a_hid, a_sid = player("onea", 10_000_000)
    b_hid, b_sid = player("oneb", 10_000_000)
    p = g.PRICES[GOLD]
    oa = call(M + "order", a_sid, item=GOLD, qty=10, price=p * 1.05)["orderID"]
    assert call(M + "order", a_sid, item=GOLD, qty=5, price=p * 1.06)["code"] == "duplicate"
    assert call(M + "order", b_sid, item=GOLD, qty=10, price=p - 1)["code"] == "price_too_low"
    call(M + "order", b_sid, item=GOLD, qty=10, price=p * 1.05)
    book = call(M + "book", b_sid, item=GOLD)
    same = [x for x in book["bids"] if abs(x["price"] - round(p * 1.05, 2)) < 1e-9]
    assert same[0]["id"] == oa                                     # same price: older first
    assert book["myOrder"] and book["freeSpace"] > 0
    assert call(M + "edit", a_sid, orderID=oa, qty=20, price=p * 1.1)["err"] == 0
    assert call(M + "book", b_sid, item=GOLD)["bids"][0]["id"] == oa       # higher price on top


def test_bid_cap_room_own_orders_and_idempotency():
    a_hid, a_sid = player("capa", 10_000_000)
    b_hid, b_sid = player("capb", 10_000_000)
    cap = "copper_ore"                                                     # no other test bids on it
    p = g.PRICES[cap]
    call(M + "order", a_sid, item=cap, qty=10, price=p)                    # at the floor
    assert call(M + "order", b_sid, item=cap, qty=10, price=p * 1.26)["code"] == "price_too_high"
    assert call(M + "order", b_sid, item=cap, qty=10, price=p * 1.25)["err"] == 0
    assert call(M + "order", b_sid, item=CLAY, qty=1, price=sys_buy(CLAY) + 1)["code"] == "price_too_high"
    assert call(M + "order", b_sid, item="iron_ore", qty=g.storage_capacity(1) + 1,
                price=g.PRICES["iron_ore"])["code"] == "storage_full"
    own = call(M + "mine", b_sid)["orders"][0]
    assert call(M + "take", b_sid, orderID=own["id"], qty=1)["code"] == "own_order"
    rid = uuid.uuid4().hex
    first = call(M + "order", a_sid, item="sand", qty=5, price=g.PRICES["sand"], rid=rid)
    again = call(M + "order", a_sid, item="sand", qty=5, price=g.PRICES["sand"], rid=rid)
    assert first == again
    assert sum(1 for o in call(M + "mine", a_sid)["orders"] if o["item"] == "sand") == 1


def test_concurrent_sellers_never_overfill():
    b_hid, b_sid = player("race", 10_000)
    order = call(M + "order", b_sid, item=CLAY, qty=100, price=g.PRICES[CLAY])["orderID"]
    sellers = [player(f"rs{i}", 0) for i in range(8)]
    for s in sellers:
        put(s[0], CLAY, 30)
    results = []
    ts = [threading.Thread(target=lambda sid=s[1]: results.append(call(M + "take", sid, orderID=order, qty=30)))
          for s in sellers]
    for t in ts:
        t.start()
    for t in ts:
        t.join()
    assert have(b_hid, CLAY) == 100                                        # exactly what was asked
    assert sum(1 for r in results if r["err"] == 0) == 4                  # 30+30+30+10
    assert sum(credits(s[0]) for s in sellers) == 3 * net(round(30 * g.PRICES[CLAY]), CLAY) + \
        net(round(10 * g.PRICES[CLAY]), CLAY)


def test_expired_order_refunds():
    hid, sid = player("exp", 10_000)
    call(M + "order", sid, item=CLAY, qty=100, price=g.PRICES[CLAY])
    with main.get_db() as conn:
        conn.execute("UPDATE market_orders SET expires_at='2000-01-01' WHERE hid=?", (hid,))
        conn.commit()
    call(M + "overview", sid)
    assert call(M + "mine", sid)["orders"] == []
    assert credits(hid) == 10_000


def test_price_history_has_every_day():
    _, sid = player("ph")
    r = call(M + "prices", sid, item=GOLD, days=7)
    assert len(r["days"]) == 7 and r["days"][-1]["systemSell"] == g.PRICES[GOLD]


def test_storage_sell_fills_best_orders_then_system_above_the_min_price():
    p = g.PRICES[WOOL]
    b1, b1_sid = player("sb1", 10_000_000)
    b2, b2_sid = player("sb2", 10_000_000)
    s_hid, s_sid = player("ss", 0)
    assert call(M + "order", b1_sid, item=WOOL, qty=30, price=round(p * 1.2, 2))["err"] == 0
    assert call(M + "order", b2_sid, item=WOOL, qty=30, price=round(p * 1.1, 2))["err"] == 0
    put(s_hid, WOOL, 100)
    q = call("/api/v3/sell/quote", s_sid, item=WOOL)
    assert [lv["qty"] for lv in q["levels"]] == [30, 30] and q["levels"][0]["price"] > q["levels"][1]["price"]
    assert q["system"] == p
    r = call("/api/v3/sell", s_sid, item=WOOL, qty=100, minPrice=p * 1.15)      # only the best order is good enough
    assert r["sold"] == 30 and r["unsold"] == 70 and r["orders"] == 1 and r["system"] == 0
    assert have(s_hid, WOOL) == 70 and have(b1, WOOL) == 30
    r = call("/api/v3/sell", s_sid, item=WOOL, qty=70)                         # any price: order, then system
    assert r["sold"] == 70 and r["orders"] == 1 and r["system"] == 40 and have(s_hid, WOOL) == 0
    sysv = int(40 * p)
    assert credits(s_hid) == net(round(30 * round(p * 1.2, 2)), WOOL) + net(round(30 * round(p * 1.1, 2)), WOOL) + \
        sysv - round(sysv * rate(WOOL))


def test_sales_tax_follows_player_sales_of_the_last_week():
    with main.get_db() as conn:
        conn.execute("DELETE FROM market_tax WHERE day=?", (econ.utcnow().date().isoformat(),))   # today's rates are cached
        rates = market.tax_rates(conn)
        sold = market.sold_value(conn)
        conn.commit()
    assert all(TAX_MIN - 1e-9 <= r <= TAX_MAX + 1e-9 for r in rates.values())
    top = max((v for i, v in sold.items() if i in rates), default=0.0)
    if top > 0:                                        # the item sold most pays the most, one nobody sold the least
        busiest = max((i for i in rates if sold.get(i, 0) > 0), key=lambda i: sold[i])
        assert abs(rates[busiest] - TAX_MAX) < 1e-6
        unsold = [i for i in rates if sold.get(i, 0) == 0]
        assert not unsold or abs(rates[unsold[0]] - TAX_MIN) < 1e-6
    else:
        assert all(abs(r - TAX_RATE) < 1e-9 for r in rates.values())
    q = call(M + "overview", player("taxov")[1])
    assert all("taxRate" in i for i in q["items"])


def test_storage_sell_sells_what_is_left_when_a_plant_used_some():
    """Owner 2026-11-03: wood was used by a plant while the sell sheet was open and the sale failed."""
    s_hid, s_sid = player("partial", 0)
    put(s_hid, WOOL, 40.6)
    r = call("/api/v3/sell", s_sid, item=WOOL, qty=100)
    assert r["err"] == 0 and r["sold"] == 40 and r["unsold"] == 0
    assert abs(have(s_hid, WOOL) - 0.6) < 1e-6
    r = call("/api/v3/sell", s_sid, item=WOOL, qty=5)
    assert r["err"] != 0                                              # nothing whole left


def test_overview_best_bid_ignores_your_own_order():
    p = g.PRICES[WOOL]
    me, me_sid = player("ovme", 10_000_000)
    assert call(M + "order", me_sid, item=WOOL, qty=10, price=round(p * 1.3, 2))["err"] == 0
    items = {e["item"]: e for e in call(M + "overview", me_sid)["items"]}
    assert "bestBid" not in items[WOOL]


def test_renamed_item_keeps_stock_tax_history_and_json(monkeypatch):
    """An item that gets a new id (gamedata.ITEM_RENAMES) keeps everything stored under the old one, once."""
    import systems
    hid, _ = player("ren")
    old, new = "old_thing_x", "new_thing_x"
    with main.get_db() as conn:
        conn.execute("INSERT OR REPLACE INTO co_stock(hid, item, qty) VALUES (?, ?, 7)", (hid, old))
        conn.execute("INSERT INTO market_tax(item, day, rate) VALUES (?, '2026-01-01', 0.1)", (old,))
        conn.execute("INSERT INTO ledger(hid, ts, kind, ref) VALUES (?, datetime('now'), 'x', ?)",
                     (hid, f'{{"item": "{old}", "other": "{old}_not"}}'))
        conn.commit()
        monkeypatch.setitem(g.ITEM_RENAMES, old, new)
        systems.rename_items(conn)
        assert conn.execute("SELECT qty FROM co_stock WHERE hid=? AND item=?", (hid, new)).fetchone()[0] == 7
        assert not conn.execute("SELECT 1 FROM co_stock WHERE item=?", (old,)).fetchone()
        assert conn.execute("SELECT 1 FROM market_tax WHERE item=?", (new,)).fetchone()
        d = conn.execute("SELECT ref FROM ledger WHERE hid=? AND kind='x'", (hid,)).fetchone()[0]
        assert f'"{new}"' in d and f'"{old}_not"' in d      # only the exact quoted id
        # once: a row with the old id written later stays (nothing scans again)
        conn.execute("INSERT INTO market_tax(item, day, rate) VALUES (?, '2026-01-02', 0.1)", (old,))
        systems.rename_items(conn)
        assert conn.execute("SELECT 1 FROM market_tax WHERE item=?", (old,)).fetchone()


def test_electricity_is_traded_in_kwh():
    """Owner 2026-11-10: power can be bought. The Market counts kWh, Central Storage keeps Wh."""
    E = "electricity"
    buyer, bsid = player("pwrb", 10**9)
    r = call(M + "system", bsid, side="buy", item=E, qty=100)
    assert r["err"] == 0 and r["qty"] == 100 and r["cost"] == round(100 * sys_buy(E))
    assert have(buyer, E) == 100_000                                             # Wh
    items = {i["item"]: i for i in call(M + "overview", bsid)["items"]}
    assert items[E]["owned"] == 100 and call(M + "book", bsid, item=E)["owned"] == 100
    # storage counts electricity per kWh: no more kWh than free units
    free = call(M + "book", bsid, item=E)["freeSpace"]
    assert call(M + "system", bsid, side="buy", item=E, qty=free + 1)["code"] == "storage_full"
    # a buy order for 50 kWh, filled by another company selling from its storage (the sell sheet sends Wh)
    price = round(g.PRICES[E] * 1.2, 2)
    assert call(M + "order", bsid, item=E, qty=50, price=price)["err"] == 0
    seller, ssid = player("pwrs", 0)
    put(seller, E, 80_000)
    before = have(buyer, E)
    r = call("/api/v3/sell", ssid, item=E, qty=80_000, minPrice=0)
    assert r["err"] == 0 and r["orders"] == 1
    assert have(buyer, E) == before + 50_000 and have(seller, E) == 0            # 50 kWh to the order, 30 to the system
    assert call(M + "book", bsid, item=E)["myOrder"] is None
    # selling back to the system: 10 kWh
    assert call(M + "system", bsid, side="sell", item=E, qty=10)["err"] == 0
    assert have(buyer, E) == before + 50_000 - 10_000
