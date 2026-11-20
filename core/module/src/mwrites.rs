//! The market, shard side: what a company's own shard does in the market sagas (escrow, selling into an order, selling to the system,
//! buying from it) and the idempotent delivery of what the market database owes a company.
use crate::economy::*;
use crate::game::*;
use crate::hexes::float_arg;
use crate::market::{per, sys_buy, tradable};
use crate::outbox::*;
use crate::tables::*;
use crate::writes::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

#[spacetimedb::table(accessor = once_log, public)]
#[derive(Clone)]
pub struct OnceLog {
    #[primary_key]
    pub key: String,
    pub state: String, // started | done
    pub answer: String,
    pub ts: String,
}

#[spacetimedb::table(accessor = applied, public)]
#[derive(Clone)]
pub struct Applied {
    #[primary_key]
    pub id: String,
}

#[spacetimedb::table(accessor = market_msgs, public)]
#[derive(Clone)]
pub struct MarketMsgs {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub data: String,
}


// ---- idempotency (the rid of a request) -----------------------------------------------------------------------------------

fn once_key(scope: &str, hid: &str, rid: &str) -> String {
    format!("{}|{}|{}", scope, hid, rid)
}

pub fn once_begin(db: &Local, scope: &str, hid: &str, rid: &str, now: i64) -> Value {
    let rid: String = rid.trim().chars().take(64).collect();
    if rid.is_empty() {
        return json!({"state": "new"});
    }
    let key = once_key(scope, hid, &rid);
    if let Some(r) = db.once_log().key().find(&key) {
        if r.state == "done" {
            return json!({"state": "done", "answer": serde_json::from_str::<Value>(&r.answer).unwrap_or(Value::Null)});
        }
        let age = parse_iso(&r.ts).map(|t| (now - t) as f64 / 1e6).unwrap_or(1e9);
        if age < 60.0 {
            return json!({"state": "busy"});
        }
        db.once_log().key().delete(&key);
    }
    db.once_log().insert(OnceLog { key, state: "started".to_string(), answer: String::new(), ts: iso(now) });
    json!({"state": "new"})
}

pub fn once_finish(db: &Local, scope: &str, hid: &str, rid: &str, answer: &Value, events: &Value, now: i64) -> Value {
    let rid: String = rid.trim().chars().take(64).collect();
    if !rid.is_empty() {
        let key = once_key(scope, hid, &rid);
        if let Some(mut r) = db.once_log().key().find(&key) {
            r.state = "done".to_string();
            r.answer = answer.to_string();
            db.once_log().key().update(r);
        }
    }
    for e in events.as_array().map(|a| a.as_slice()).unwrap_or(&[]) {
        emit(db, now, e["type"].as_str().unwrap_or(""), hid, e["data"].clone(), false);
    }
    json!({"err": 0})
}

pub fn once_clear(db: &Local, scope: &str, hid: &str, rid: &str) -> Value {
    let rid: String = rid.trim().chars().take(64).collect();
    if !rid.is_empty() {
        db.once_log().key().delete(&once_key(scope, hid, &rid));
    }
    json!({"err": 0})
}

// ---- helpers --------------------------------------------------------------------------------------------------------------

fn room_units(g: &Game, co: &Co, item: &str) -> f64 {
    room(g, co, co.st.storage_level, item) / per(g, item)
}

fn put_stock(co: &mut Co, hid: &str, item: &str, qty: f64) {
    match co.stock.iter_mut().find(|s| s.item == item) {
        Some(s) => s.qty += qty,
        None => co.stock.push(CoStock { id: 0, hid: hid.to_string(), item: item.to_string(), qty }),
    }
}

fn trade_msg(db: &Local, now: i64, kind: &str, item: &str, qty: f64, price: f64, buyer: Option<&str>, seller: Option<&str>, tax: f64) {
    db.market_msgs().insert(MarketMsgs { id: 0, data: json!({"ts": iso(now), "kind": kind, "item": item, "qty": qty, "price": price, "buyer": buyer, "seller": seller, "tax": tax}).to_string() });
}

fn proto(g: &Game, db: &Local, now: i64, hid: &str, kind: &str, item: &str, qty: f64, money: i64, other: &str, bought: bool) {
    let name = g.names.get(item).cloned().unwrap_or_default();
    if bought {
        log_(db, now, hid, "marketbuy", json!({"item": item, "name": name, "qty": qty, "cost": money, "from": other}));
    } else {
        log_(db, now, hid, "marketsold", json!({"item": item, "name": name, "qty": qty, "earned": money, "to": other}));
    }
    let _ = kind;
}

fn trade_event(db: &Local, now: i64, hid: &str, kind: &str, item: &str, qty: f64, price: f64) {
    crate::ach::facts_edit(db, hid, |f| f.trades += 1);
    emit(db, now, "market_trade", hid, json!({"kind": kind, "item": item, "qty": qty, "price": price}), false);
}

// ---- buy orders -----------------------------------------------------------------------------------------------------------

/// place: the room and the escrow (the market database has checked the bid and the duplicates)
pub fn order_hold(g: &Game, db: &Local, hid: &str, item: &str, qty: i64, price: f64, held: f64, now: i64) -> Result<Value, Value> {
    let co = collected(g, db, hid, now)?;
    if room_units(g, &co, item) - held < qty as f64 {
        return Err(err("storage_full", "Not enough room in Central Storage for this order", "not_enough_room_in_central_storage_for_this_order", json!({})));
    }
    let value = round_int(qty as f64 * price);
    debit(db, now, hid, value, "market_order_escrow")?;
    Ok(json!({"err": 0, "escrow": value, "value": value}))
}

/// edit: the old escrow back, the room, the new escrow; all or nothing
pub fn order_rehold(g: &Game, db: &Local, hid: &str, item: &str, qty: i64, price: f64, held: f64, old_escrow: f64, now: i64) -> Result<Value, Value> {
    let co = collected(g, db, hid, now)?;
    credit(db, now, hid, round_int(old_escrow), "market_edit_refund");
    if room_units(g, &co, item) - held < qty as f64 {
        return Err(err("storage_full", "Not enough room in Central Storage for this order", "not_enough_room_in_central_storage_for_this_order", json!({})));
    }
    let value = round_int(qty as f64 * price);
    debit(db, now, hid, value, "market_order_escrow")?;
    Ok(json!({"err": 0, "escrow": value, "value": value}))
}

// ---- selling into an order ------------------------------------------------------------------------------------------------

fn fill_seller_in(g: &Game, db: &Local, co: &mut Co, hid: &str, f: &Value, now: i64) -> Result<i64, Value> {
    let item = f["item"].as_str().unwrap_or("");
    let q = f["qty"].as_f64().unwrap_or(0.0);
    let net = f["net"].as_i64().unwrap_or(0);
    let units = q * per(g, item);
    let have = co.stock.iter().find(|s| s.item == item).map(|s| s.qty).unwrap_or(0.0);
    if have + 1e-9 < units {
        return Err(err("stock", &format!("Not enough {}", g.names.get(item).map(|n| n.to_lowercase()).unwrap_or_default()), "not_enough_item", json!({"item": item})));
    }
    if let Some(r) = co.stock.iter_mut().find(|s| s.item == item) {
        r.qty = (r.qty - units).max(0.0);
    }
    save(db, co);
    credit(db, now, hid, net, "market_sell");
    trade_event(db, now, hid, "player", item, q, f["price"].as_f64().unwrap_or(0.0));
    proto(g, db, now, hid, "player", item, q, net, "a player", false);
    db.applied().insert(Applied { id: f["fill_id"].as_str().unwrap_or("").to_string() });
    Ok(net)
}

pub fn take_commit(g: &Game, db: &Local, hid: &str, f: &Value, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    fill_seller_in(g, db, &mut co, hid, f, now)?;
    Ok(json!({"err": 0, "qty": f["qty"], "price": f["price"], "value": f["value"], "tax": f["tax"], "net": f["net"]}))
}

// ---- sell ----------------------------------------------------------------------------------------------------------------------

pub fn sell_begin(g: &Game, db: &Local, hid: &str, item: &str, qty: &str, min_price: &str, now: i64) -> Result<Value, Value> {
    let item = item.trim();
    let qty = float_arg(Some(qty), "qty", None, 0.0, f64::INFINITY)?;
    let _min = float_arg(if min_price.is_empty() { None } else { Some(min_price) }, "minPrice", Some(0.0), 0.0, f64::INFINITY)?;
    if !g.prices.contains_key(item) || item == "ta180m" {
        return Err(err("bad_input", "This can't be sold", "this_can_t_be_sold", json!({})));
    }
    let co = collected(g, db, hid, now)?;
    let have = co.stock.iter().find(|s| s.item == item).map(|s| s.qty).unwrap_or(0.0);
    let mut q = qty.min(have);
    if item != g.energy {
        q = ((q + 1e-9) as i64) as f64;
    }
    if q <= 1e-9 {
        return Err(err("stock", &format!("No {} left in Central Storage", g.names.get(item).map(|n| n.to_lowercase()).unwrap_or(item.to_string())), "item_none_left_in_storage", json!({"item": item})));
    }
    Ok(json!({"err": 0, "qty": q, "item": item, "tradable": tradable(g, item)}))
}

pub fn sell_commit(g: &Game, db: &Local, hid: &str, item: &str, qty: f64, min_price: f64, fills: &Value, left: f64, rate: f64, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let mut got: i64 = 0;
    let mut orders = 0;
    for f in fills.as_array().map(|a| a.as_slice()).unwrap_or(&[]) {
        got += fill_seller_in(g, db, &mut co, hid, f, now)?;
        orders += 1;
    }
    let mut left = left;
    let mut to_system = 0.0;
    if left > 1e-9 && price(g, item) >= min_price - 1e-9 {
        to_system = left;
        let have = co.stock.iter().find(|s| s.item == item).map(|s| s.qty).unwrap_or(0.0);
        if have + 1e-9 < left {
            return Err(err("stock", &format!("Not enough {}", g.names.get(item).map(|n| n.to_lowercase()).unwrap_or_default()), "not_enough_item", json!({"item": item})));
        }
        if let Some(r) = co.stock.iter_mut().find(|s| s.item == item) {
            r.qty = (r.qty - left).max(0.0);
        }
        save(db, &co);
        let value = (left * price(g, item) / if item == g.energy { 1000.0 } else { 1.0 }) as i64;
        let tax = round_int(value as f64 * rate);
        let value = value - tax;
        credit(db, now, hid, value, "system_sell");
        let shown = if item == g.energy { left / 1000.0 } else { left };
        trade_msg(db, now, "system_sell", item, shown, price(g, item), None, Some(hid), tax as f64);
        trade_event(db, now, hid, "system_sell", item, shown, price(g, item));
        log_(db, now, hid, "sold", json!({"name": g.names.get(item).cloned().unwrap_or_default(), "qty": shown, "unit": if item == g.energy { "kWh" } else { "" }, "credits": value}));
        got += value;
        left = 0.0;
    }
    Ok(json!({"err": 0, "credits": got, "sold": qty - left, "unsold": left, "orders": orders, "system": to_system}))
}

// ---- the system ----------------------------------------------------------------------------------------------------------------

pub fn system_trade(g: &Game, db: &Local, hid: &str, side: &str, item: &str, qty: i64, fit: bool, rate: f64, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let per_u = per(g, item);
    if side == "sell" {
        let value = round_int(qty as f64 * price(g, item));
        let tax = round_int(value as f64 * rate);
        let units = qty as f64 * per_u;
        let have = co.stock.iter().find(|s| s.item == item).map(|s| s.qty).unwrap_or(0.0);
        if have + 1e-9 < units {
            return Err(err("stock", &format!("Not enough {}", g.names.get(item).map(|n| n.to_lowercase()).unwrap_or_default()), "not_enough_item", json!({"item": item})));
        }
        if let Some(r) = co.stock.iter_mut().find(|s| s.item == item) {
            r.qty = (r.qty - units).max(0.0);
        }
        save(db, &co);
        credit(db, now, hid, value - tax, "system_sell");
        trade_msg(db, now, "system_sell", item, qty as f64, price(g, item), None, Some(hid), tax as f64);
        trade_event(db, now, hid, "system_sell", item, qty as f64, price(g, item));
        proto(g, db, now, hid, "system_sell", item, qty as f64, value - tax, "the system", false);
        return Ok(json!({"err": 0, "qty": qty, "credits": value - tax, "tax": tax}));
    }
    if side == "buy" {
        let fits = room_units(g, &co, item) as i64;
        let buy = if fit { (qty).min(fits) } else { qty };
        if buy < 1 || fits < buy {
            return Err(err("storage_full", "Not enough room in Central Storage", "not_enough_room_in_central_storage", json!({})));
        }
        let value = round_int(buy as f64 * sys_buy(g, item));
        debit(db, now, hid, value, "system_buy")?;
        put_stock(&mut co, hid, item, buy as f64 * per_u);
        save(db, &co);
        trade_msg(db, now, "system_buy", item, buy as f64, sys_buy(g, item), Some(hid), None, 0.0);
        trade_event(db, now, hid, "system_buy", item, buy as f64, sys_buy(g, item));
        proto(g, db, now, hid, "system_buy", item, buy as f64, value, "the system", true);
        return Ok(json!({"err": 0, "qty": buy, "cost": value, "tax": 0}));
    }
    Err(err("bad_input", "side must be buy or sell", "side_must_be_buy_or_sell", json!({})))
}

// ---- deliveries from the market database (idempotent) ---------------------------------------------------------------------------

pub fn apply_delivery(g: &Game, db: &Local, id: &str, hid: &str, kind: &str, d: &Value, now: i64) -> Value {
    if db.applied().id().find(&id.to_string()).is_some() {
        return json!({"err": 0, "dup": true});
    }
    db.applied().insert(Applied { id: id.to_string() });
    if db.players().hid().find(&hid.to_string()).is_none() {
        return json!({"err": 0, "gone": true});
    }
    match kind {
        "credit" => {
            credit(db, now, hid, round_int(d["amount"].as_f64().unwrap_or(0.0)), d["kind"].as_str().unwrap_or("market"));
        }
        "fill_buyer" => {
            let item = d["item"].as_str().unwrap_or("");
            let q = d["qty"].as_f64().unwrap_or(0.0);
            if let Some(mut co) = load(db, hid) {
                put_stock(&mut co, hid, item, q * per(g, item));
                save(db, &co);
            }
            let rest = d["rest"].as_i64().unwrap_or(0);
            if rest > 0 {
                credit(db, now, hid, rest, "market_escrow_rest");
            }
            trade_event(db, now, hid, "player", item, q, d["price"].as_f64().unwrap_or(0.0));
            proto(g, db, now, hid, "player", item, q, d["value"].as_i64().unwrap_or(0), "a player", true);
            if d["filled"].as_bool().unwrap_or(false) {
                crate::notif::deliver_notice(db, now, hid, "order_filled", "notifBuyOrderFilledTitle", "notifBuyOrderFilledBody", &json!({"quantity": thousands(d["qty_total"].as_i64().unwrap_or(0)), "item_key": item}));
            }
        }
        _ => {}
    }
    json!({"err": 0})
}

/// did this shard apply the seller side of a fill (the sweeper decides between confirming and cancelling a stuck one)
pub fn fill_applied(db: &Local, fill_id: &str) -> Value {
    json!({"applied": db.applied().id().find(&fill_id.to_string()).is_some()})
}

pub fn market_msgs_list(db: &Local, limit: usize) -> Value {
    let mut rows: Vec<MarketMsgs> = db.market_msgs().iter().collect();
    rows.sort_by_key(|r| r.id);
    rows.truncate(limit);
    Value::Array(rows.iter().map(|r| json!({"id": r.id, "data": serde_json::from_str::<Value>(&r.data).unwrap_or(Value::Null)})).collect())
}

pub fn market_msgs_ack(db: &Local, upto: u64) {
    let ids: Vec<u64> = db.market_msgs().iter().filter(|r| r.id <= upto).map(|r| r.id).collect();
    for id in ids {
        db.market_msgs().id().delete(id);
    }
}
