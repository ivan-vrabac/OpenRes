//! The market database, write side: buy orders (place, edit, cancel, expire), fills (take, sell) and their effects on the players'
//! shards. Port of the write endpoints of systems/market.py. Every change that has to reach a BUYER's shard (a refund, stock from a
//! fill) is written as a delivery in the same transaction as the order change; the gateway delivers them idempotently.
use crate::game::*;
use crate::market::*;
use crate::writes::{err, next_id};
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

const MAX_BID_OVER_TOP: f64 = 1.25;
const MAX_QTY: i64 = 1_000_000_000_000;

#[spacetimedb::table(accessor = m_fills, public)]
#[derive(Clone)]
pub struct MFills {
    #[primary_key]
    pub id: String,
    pub order_id: String,
    pub seller: String,
    pub buyer: String,
    pub item: String,
    #[index(btree)]
    pub state: String, // reserved | confirmed | cancelled
    pub old_open: f64,
    pub old_escrow: f64,
    pub old_status: String,
    pub trade_id: u64,
    pub created_at: String,
}

#[spacetimedb::table(accessor = m_deliveries, public)]
#[derive(Clone)]
pub struct MDeliveries {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub state: String, // held | ready
    pub fill_id: String,
    pub hid: String,
    pub kind: String, // credit | fill_buyer
    pub data: String,
}

#[spacetimedb::table(accessor = m_seen, public)]
#[derive(Clone)]
pub struct MSeen {
    #[primary_key]
    pub key: String,
}

fn deliver(db: &Local, hid: &str, kind: &str, data: Value, state: &str, fill_id: &str) {
    db.m_deliveries().insert(MDeliveries { id: 0, state: state.to_string(), fill_id: fill_id.to_string(), hid: hid.to_string(), kind: kind.to_string(), data: data.to_string() });
}

fn close_order(db: &Local, mut o: MarketOrders, status: &str) -> i64 {
    let refund = round_int(o.escrow);
    deliver(db, &o.hid, "credit", json!({"amount": o.escrow, "kind": format!("market_{}", status), "ref": o.id}), "ready", "");
    o.status = status.to_string();
    o.qty_open = 0.0;
    o.escrow = 0.0;
    db.market_orders().id().update(o);
    refund
}

/// refund the orders past their expiry (every market write starts with this); stale half-made orders are dropped
pub fn expire_due(db: &Local, now: i64) {
    let now_iso = iso(now);
    let stale = iso(now - 120 * 1_000_000);
    let rows: Vec<MarketOrders> = db.market_orders().iter().filter(|o| (o.status == "open" && o.expires_at.as_str() <= now_iso.as_str()) || (o.status == "pending" && o.created_at.as_str() < stale.as_str())).collect();
    for o in rows {
        if o.status == "pending" {
            db.market_orders().id().delete(o.id);
        } else {
            close_order(db, o, "expired");
        }
    }
}

fn item_arg(g: &Game, item: &str) -> Result<String, Value> {
    let item = item.trim();
    if !g.names.contains_key(item) {
        return Err(err("bad_input", "Unknown item", "unknown_item", json!({})));
    }
    if !tradable(g, item) {
        return Err(err("restricted", &format!("{} can't be traded on the market", g.names[item]), "item_not_tradable", json!({"item": item})));
    }
    Ok(item.to_string())
}

fn bad(msg: &str) -> Value {
    json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": msg})
}

fn qty_arg(v: &str, lo: i64) -> Result<i64, Value> {
    let x = v.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64);
    let Some(x) = x else { return Err(bad("Invalid qty")) };
    if x < lo || x > MAX_QTY {
        return Err(bad("qty out of range"));
    }
    Ok(x)
}

fn price_arg(v: &str) -> Result<f64, Value> {
    let x = v.trim().parse::<f64>().ok().filter(|x| x.is_finite());
    let Some(x) = x else { return Err(bad("Invalid price")) };
    if x < 0.01 || x > 1e12 {
        return Err(bad("price out of range"));
    }
    Ok(round(x, 2))
}

fn positive() -> Value {
    err("bad_input", "Quantity must be positive", "quantity_must_be_positive", json!({}))
}

/// the arguments of place/edit/system (the order of the checks of the Python endpoints)
pub fn order_args(g: &Game, kind: &str, side: Option<&str>, item: &str, qty: &str, price: &str) -> Result<Value, Value> {
    if kind == "place" {
        if side.unwrap_or("buy") != "buy" {
            return Err(err("bad_input", "Only buy orders can be placed: sell by filling a buy order", "only_buy_orders_can_be_placed_sell_by_filling_a_buy_order", json!({})));
        }
    }
    let item = if kind == "edit" { String::new() } else { item_arg(g, item)? };
    let q = if kind == "edit" { qty_arg(qty, 1)? } else {
        let q = qty_arg(qty, 0)?;
        if q <= 0 {
            return Err(positive());
        }
        q
    };
    let p = if kind == "system" { 0.0 } else { price_arg(price)? };
    Ok(json!({"err": 0, "item": item, "qty": q, "price": p}))
}

fn check_bid(g: &Game, db: &Local, hid: &str, item: &str, price: f64) -> Result<(), Value> {
    let mut best: Option<MarketOrders> = None;
    for o in db.market_orders().item().filter(&item.to_string()) {
        if (o.status == "open" || o.status == "editing") && o.hid != hid {
            let better = match &best {
                None => true,
                Some(b) => o.price > b.price || (o.price == b.price && o.created_at < b.created_at),
            };
            if better {
                best = Some(o);
            }
        }
    }
    if let Some(top) = best {
        if price > top.price * MAX_BID_OVER_TOP + 1e-9 {
            let lim = format!("{:.2}", top.price * MAX_BID_OVER_TOP);
            return Err(err("price_too_high", &format!("At most 25 % above the best buy order ({})", lim), "price_max_above_best", json!({"price": lim})));
        }
    }
    if price > sys_buy(g, item) + 1e-9 {
        return Err(err("price_too_high", "Too high: the system sells it for less.", "too_high_the_system_sells_it_for_less", json!({})));
    }
    if price < crate::game::price(g, item) - 1e-9 {
        return Err(err("price_too_low", "Too low: the system pays more than this.", "too_low_the_system_pays_more_than_this", json!({})));
    }
    Ok(())
}

fn held_qty(db: &Local, hid: &str, item: &str, exclude: &str) -> f64 {
    db.market_orders().hid().filter(&hid.to_string()).filter(|o| o.item == item && (o.status == "open" || o.status == "editing") && o.id != exclude).map(|o| o.qty_open).sum()
}

fn plus_days(now: i64, d: i64) -> String {
    iso(now + d * 86_400_000_000)
}

// ---- place ----------------------------------------------------------------------------------------------------------------

/// the checks before the escrow is taken; makes the order (pending) so the slot is taken; returns what the buyer already has on order
pub fn place_precheck(g: &Game, db: &Local, hid: &str, name: &str, item: &str, qty: i64, price: f64, order_id: &str, now: i64) -> Result<Value, Value> {
    expire_due(db, now);
    if db.market_orders().hid().filter(&hid.to_string()).any(|o| o.item == item && (o.status == "open" || o.status == "pending" || o.status == "editing")) {
        return Err(err("duplicate", "You already have a buy order for this item. Edit or cancel it", "you_already_have_a_buy_order_for_this_item_edit_or_cancel_it", json!({})));
    }
    check_bid(g, db, hid, item, price)?;
    let held = held_qty(db, hid, item, "");
    db.market_orders().insert(MarketOrders { id: order_id.to_string(), hid: hid.to_string(), item: item.to_string(), name: name.to_string(), price, qty_total: qty as f64, qty_open: qty as f64,
        escrow: 0.0, tax_rate: 0.0, status: "pending".to_string(), created_at: iso(now), expires_at: plus_days(now, ORDER_DAYS) });
    Ok(json!({"err": 0, "held": held}))
}

pub fn place_activate(db: &Local, order_id: &str, escrow: i64) -> Value {
    if let Some(mut o) = db.market_orders().id().find(&order_id.to_string()) {
        o.status = "open".to_string();
        o.escrow = escrow as f64;
        db.market_orders().id().update(o);
    }
    json!({"err": 0})
}

pub fn place_drop(db: &Local, order_id: &str) -> Value {
    if let Some(o) = db.market_orders().id().find(&order_id.to_string()) {
        if o.status == "pending" {
            db.market_orders().id().delete(o.id);
        }
    }
    json!({"err": 0})
}

// ---- edit -----------------------------------------------------------------------------------------------------------------

pub fn edit_lock(g: &Game, db: &Local, hid: &str, order_id: &str, price: f64, now: i64) -> Result<Value, Value> {
    expire_due(db, now);
    let Some(mut o) = db.market_orders().id().find(&order_id.to_string()).filter(|o| o.hid == hid && o.status == "open") else {
        return Err(err("gone", "Order not found or already closed", "order_not_found_or_already_closed", json!({})));
    };
    check_bid(g, db, hid, &o.item, price)?;
    let held = held_qty(db, hid, &o.item, &o.id);
    let out = json!({"err": 0, "item": o.item, "old_escrow": o.escrow, "held": held});
    o.status = "editing".to_string();
    db.market_orders().id().update(o);
    Ok(out)
}

pub fn edit_commit(db: &Local, order_id: &str, price: f64, qty: i64, escrow: i64, now: i64) -> Value {
    if let Some(mut o) = db.market_orders().id().find(&order_id.to_string()) {
        let keep = (price - o.price).abs() < 1e-9;
        o.price = price;
        o.qty_total = qty as f64;
        o.qty_open = qty as f64;
        o.escrow = escrow as f64;
        o.tax_rate = TAX_RATE;
        if !keep {
            o.created_at = iso(now);
        }
        o.expires_at = plus_days(now, ORDER_DAYS);
        o.status = "open".to_string();
        db.market_orders().id().update(o);
    }
    json!({"err": 0})
}

pub fn edit_abort(db: &Local, order_id: &str) -> Value {
    if let Some(mut o) = db.market_orders().id().find(&order_id.to_string()) {
        if o.status == "editing" {
            o.status = "open".to_string();
            db.market_orders().id().update(o);
        }
    }
    json!({"err": 0})
}

// ---- cancel ---------------------------------------------------------------------------------------------------------------

pub fn cancel(db: &Local, hid: &str, order_id: &str) -> Result<Value, Value> {
    let Some(o) = db.market_orders().id().find(&order_id.to_string()).filter(|o| o.hid == hid && o.status == "open") else {
        return Err(err("gone", "Order not found or already closed", "order_not_found_or_already_closed", json!({})));
    };
    let refund = close_order(db, o, "cancelled");
    Ok(json!({"err": 0, "side": "buy", "refunded": refund}))
}

// ---- fills ----------------------------------------------------------------------------------------------------------------

fn rate_today(g: &Game, db: &Local, item: &str, now: i64) -> f64 {
    tax_rates(g, db, now).get(item).copied().unwrap_or(TAX_RATE)
}

/// the seller sells q into the resting buy order: the order and the trade change now, the buyer's side waits (held) for the confirmation
fn reserve_fill(g: &Game, db: &Local, o: &MarketOrders, seller: &str, q: f64, now: i64) -> Value {
    let value = round_int(q * o.price);
    let mut tax = round_int(value as f64 * o.tax_rate);
    if (value + tax) as f64 > o.escrow + 1e-6 {
        tax = (round_int(o.escrow) - value).max(0);
    }
    let sales_tax = round_int(value as f64 * rate_today(g, db, &o.item, now));
    let new_open = round(o.qty_open - q, 6);
    let new_escrow = o.escrow - value as f64 - tax as f64;
    let filled = new_open <= 1e-6;
    let rest = if filled { round_int(new_escrow).max(0) } else { 0 };
    let mut upd = o.clone();
    if filled {
        upd.qty_open = 0.0;
        upd.escrow = 0.0;
        upd.status = "filled".to_string();
    } else {
        upd.qty_open = new_open;
        upd.escrow = new_escrow;
    }
    db.market_orders().id().update(upd);
    let trade = db.market_trades().insert(MarketTrades { id: 0, ts: iso(now), kind: "player".to_string(), item: o.item.clone(), qty: q, price: o.price, buyer_hid: Some(o.hid.clone()),
        seller_hid: Some(seller.to_string()), tax: (tax + sales_tax) as f64, buy_order: Some(o.id.clone()) });
    let fill_id = format!("f{:x}", next_id(db, "fill"));
    db.m_fills().insert(MFills { id: fill_id.clone(), order_id: o.id.clone(), seller: seller.to_string(), buyer: o.hid.clone(), item: o.item.clone(), state: "reserved".to_string(),
        old_open: o.qty_open, old_escrow: o.escrow, old_status: o.status.clone(), trade_id: trade.id, created_at: iso(now) });
    deliver(db, &o.hid, "fill_buyer", json!({"item": o.item, "qty": q, "price": o.price, "value": value, "rest": rest, "order_id": o.id, "filled": filled,
        "qty_total": o.qty_total as i64, "fill_id": fill_id}), "held", &fill_id);
    json!({"fill_id": fill_id, "order_id": o.id, "buyer": o.hid, "item": o.item, "qty": q, "price": o.price, "value": value, "tax": sales_tax, "net": value - sales_tax, "buyer_tax": tax})
}

/// market/take: sell into one buy order
pub fn take(g: &Game, db: &Local, seller: &str, order_id: &str, qty: i64, now: i64) -> Result<Value, Value> {
    expire_due(db, now);
    let Some(o) = db.market_orders().id().find(&order_id.to_string()).filter(|o| o.status == "open") else {
        return Err(err("gone", "This order is no longer available", "this_order_is_no_longer_available", json!({})));
    };
    if o.hid == seller {
        return Err(err("own_order", "You can't fill your own order", "you_can_t_fill_your_own_order", json!({})));
    }
    let q = (qty as f64).min(o.qty_open);
    if q <= 0.0 {
        return Err(positive());
    }
    let f = reserve_fill(g, db, &o, seller, q, now);
    Ok(json!({"err": 0, "fill": f}))
}

/// sell: reserve the fills of the best matching orders for `left` stored units
pub fn sell_match(g: &Game, db: &Local, seller: &str, item: &str, min_price: f64, left: f64, now: i64) -> Value {
    expire_due(db, now);
    let mut left = left;
    let mut fills: Vec<Value> = vec![];
    if tradable(g, item) {
        let mut matching: Vec<MarketOrders> = db.market_orders().item().filter(&item.to_string()).filter(|o| o.status == "open" && o.hid != seller && o.price >= min_price - 1e-9).collect();
        matching.sort_by(|a, b| b.price.partial_cmp(&a.price).unwrap_or(std::cmp::Ordering::Equal).then(a.created_at.cmp(&b.created_at)));
        let per_u = per(g, item);
        for o in matching {
            let q = ((left / per_u) as i64).min(o.qty_open as i64);
            if q <= 0 {
                break;
            }
            fills.push(reserve_fill(g, db, &o, seller, q as f64, now));
            left -= q as f64 * per_u;
        }
    }
    json!({"err": 0, "fills": fills, "left": left, "rate": rate_today(g, db, item, now)})
}

pub fn fills_confirm(db: &Local, ids: &[String]) -> Value {
    for id in ids {
        if let Some(mut f) = db.m_fills().id().find(id) {
            if f.state == "reserved" {
                f.state = "confirmed".to_string();
                db.m_fills().id().update(f);
            }
        }
        let held: Vec<MDeliveries> = db.m_deliveries().state().filter(&"held".to_string()).filter(|d| &d.fill_id == id).collect();
        for mut d in held {
            d.state = "ready".to_string();
            db.m_deliveries().id().update(d);
        }
    }
    json!({"err": 0})
}

/// the seller side refused: the order and the trade are as they were
pub fn fills_cancel(db: &Local, ids: &[String]) -> Value {
    for id in ids {
        let Some(mut f) = db.m_fills().id().find(id) else { continue };
        if f.state != "reserved" {
            continue;
        }
        if let Some(mut o) = db.market_orders().id().find(&f.order_id) {
            o.qty_open = f.old_open;
            o.escrow = f.old_escrow;
            o.status = f.old_status.clone();
            db.market_orders().id().update(o);
        }
        db.market_trades().id().delete(f.trade_id);
        let held: Vec<MDeliveries> = db.m_deliveries().state().filter(&"held".to_string()).filter(|d| &d.fill_id == id).collect();
        for d in held {
            db.m_deliveries().id().delete(d.id);
        }
        f.state = "cancelled".to_string();
        db.m_fills().id().update(f);
    }
    json!({"err": 0})
}

pub fn deliveries_ready(db: &Local, limit: usize) -> Value {
    let mut rows: Vec<MDeliveries> = db.m_deliveries().state().filter(&"ready".to_string()).collect();
    rows.sort_by_key(|d| d.id);
    rows.truncate(limit);
    Value::Array(rows.iter().map(|d| json!({"id": d.id, "hid": d.hid, "kind": d.kind, "data": serde_json::from_str::<Value>(&d.data).unwrap_or(Value::Null)})).collect())
}

pub fn delivery_done(db: &Local, id: u64) -> Value {
    db.m_deliveries().id().delete(id);
    json!({"err": 0})
}

/// fills that were reserved but never confirmed or cancelled (the gateway died between the steps): [{id, seller}]
pub fn stuck_fills(db: &Local, now: i64) -> Value {
    let limit = iso(now - 30 * 1_000_000);
    Value::Array(db.m_fills().state().filter(&"reserved".to_string()).filter(|f| f.created_at.as_str() < limit.as_str()).map(|f| json!({"id": f.id, "seller": f.seller})).collect())
}

/// today's sales tax of an item (worked out once a day)
pub fn tax_rate_route(g: &Game, db: &Local, item: &str, now: i64) -> Value {
    json!({"rate": rate_today(g, db, item, now)})
}

/// a trade record from a shard (a sale to or purchase from the system); idempotent by key
pub fn record_trade(db: &Local, key: &str, t: &Value, now: i64) -> Value {
    if db.m_seen().key().find(&key.to_string()).is_some() {
        return json!({"err": 0, "dup": true});
    }
    db.m_seen().insert(MSeen { key: key.to_string() });
    db.market_trades().insert(MarketTrades { id: 0, ts: t["ts"].as_str().map(|x| x.to_string()).unwrap_or(iso(now)), kind: t["kind"].as_str().unwrap_or("").to_string(), item: t["item"].as_str().unwrap_or("").to_string(), qty: t["qty"].as_f64().unwrap_or(0.0),
        price: t["price"].as_f64().unwrap_or(0.0), buyer_hid: t["buyer"].as_str().map(|s| s.to_string()), seller_hid: t["seller"].as_str().map(|s| s.to_string()), tax: t["tax"].as_f64().unwrap_or(0.0), buy_order: None });
    json!({"err": 0})
}

/// the 100 latest trades of a company
pub fn history(db: &Local, hid: &str) -> Value {
    let mut rows: Vec<MarketTrades> = db.market_trades().iter().filter(|t| t.buyer_hid.as_deref() == Some(hid) || t.seller_hid.as_deref() == Some(hid)).collect();
    rows.sort_by(|a, b| b.id.cmp(&a.id));
    rows.truncate(100);
    json!({"err": 0, "trades": rows.iter().map(|t| {
        let buy = t.buyer_hid.as_deref() == Some(hid);
        json!({"ts": t.ts, "kind": t.kind, "item": t.item, "qty": t.qty, "price": t.price, "side": if buy { "buy" } else { "sell" }, "tax": if buy { t.tax } else { 0.0 }})
    }).collect::<Vec<_>>()})
}

/// a preview of what a market action costs or pays (nothing changes)
pub fn quote(g: &Game, db: &Local, action: &str, item: &str, qty: &str, price: &str, now: i64) -> Result<Value, Value> {
    let item = item_arg(g, item)?;
    let q = qty_arg(qty, 0)?;
    if q <= 0 {
        return Err(positive());
    }
    match action {
        "system_sell" => {
            let v = round_int(q as f64 * crate::game::price(g, &item));
            let rate = rate_today(g, db, &item, now);
            let tax = round_int(v as f64 * rate);
            Ok(json!({"err": 0, "value": v, "tax": tax, "total": v - tax, "taxRate": rate}))
        }
        "system_buy" => {
            let v = round_int(q as f64 * sys_buy(g, &item));
            Ok(json!({"err": 0, "value": v, "tax": 0, "total": v, "taxRate": 0}))
        }
        "buy_order" => {
            let p = crate::hexes::float_arg(Some(price), "price", None, 0.0, f64::INFINITY)?;
            let value = round_int(q as f64 * p);
            Ok(json!({"err": 0, "value": value, "tax": 0, "total": value, "taxRate": 0}))
        }
        _ => Err(err("bad_input", "Unknown action", "unknown_action", json!({}))),
    }
}

/// a company's new name on its open orders
pub fn rename_orders(db: &Local, hid: &str, name: &str) -> Value {
    let rows: Vec<MarketOrders> = db.market_orders().hid().filter(&hid.to_string()).collect();
    for mut o in rows {
        o.name = name.to_string();
        db.market_orders().id().update(o);
    }
    json!({"err": 0})
}

/// a deleted company: its orders go, the trades keep their rows without the company's id
pub fn purge_company(db: &Local, hid: &str) -> Value {
    let rows: Vec<MarketOrders> = db.market_orders().hid().filter(&hid.to_string()).collect();
    for o in rows {
        db.market_orders().id().delete(o.id);
    }
    let trades: Vec<MarketTrades> = db.market_trades().iter().filter(|t| t.buyer_hid.as_deref() == Some(hid) || t.seller_hid.as_deref() == Some(hid)).collect();
    for mut t in trades {
        if t.buyer_hid.as_deref() == Some(hid) {
            t.buyer_hid = None;
        }
        if t.seller_hid.as_deref() == Some(hid) {
            t.seller_hid = None;
        }
        db.market_trades().id().update(t);
    }
    json!({"err": 0})
}
