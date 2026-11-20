//! The market database: orders, trades, tax and daily prices of all players (a port of the read side of systems/market.py).
//! The answers that also need the player's own stock or credits are put together by the gateway from this and the player shard.
use crate::game::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};
use std::collections::BTreeMap;

pub const ORDER_DAYS: i64 = 2;
const SYSTEM_BUY_MARKUP: f64 = 1.5;
pub const TAX_RATE: f64 = 0.15;
const TAX_MIN: f64 = 0.05;
const TAX_MAX: f64 = 0.25;
const TAX_WINDOW_DAYS: i64 = 7;

#[spacetimedb::table(accessor = market_orders, public)]
#[derive(Clone)]
pub struct MarketOrders {
    #[primary_key]
    pub id: String,
    #[index(btree)]
    pub hid: String,
    #[index(btree)]
    pub item: String,
    pub name: String, // the company's name when the order was placed (the book shows it)
    pub price: f64,
    pub qty_total: f64,
    pub qty_open: f64,
    pub escrow: f64,
    pub tax_rate: f64,
    pub status: String,
    pub created_at: String,
    pub expires_at: String,
}

#[spacetimedb::table(accessor = market_trades, public)]
#[derive(Clone)]
pub struct MarketTrades {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub ts: String,
    pub kind: String,
    #[index(btree)]
    pub item: String,
    pub qty: f64,
    pub price: f64,
    pub buyer_hid: Option<String>,
    pub seller_hid: Option<String>,
    pub tax: f64,
    pub buy_order: Option<String>,
}

#[spacetimedb::table(accessor = market_tax, public)]
#[derive(Clone)]
pub struct MarketTax {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub day: String,
    pub item: String,
    pub rate: f64,
}

/// the best seller of the day over ALL market databases (the tax of an item follows its sales against that one); the gateway sets it once a day
#[spacetimedb::table(accessor = market_top, public)]
#[derive(Clone)]
pub struct MarketTop {
    #[primary_key]
    pub day: String,
    pub top: f64,
}

#[spacetimedb::table(accessor = market_days, public)]
#[derive(Clone)]
pub struct MarketDays {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub day: String,
    pub item: String,
    pub sys_sell: f64,
    pub sys_buy: f64,
}

pub fn tradable(g: &Game, item: &str) -> bool {
    g.prices.contains_key(item) && item != "ta180m"
}

pub fn per(g: &Game, item: &str) -> f64 {
    if item == g.energy {
        1000.0
    } else {
        1.0
    }
}

pub fn sys_buy(g: &Game, item: &str) -> f64 {
    round(price(g, item) * SYSTEM_BUY_MARKUP, 2)
}

fn date_of(now: i64, back_days: i64) -> String {
    iso(now - back_days * 86_400_000_000)[..10].to_string()
}

/// the sales of the last 7 days per item in this database
pub fn sales7(db: &Local, now: i64) -> BTreeMap<String, f64> {
    let start = iso(now - TAX_WINDOW_DAYS * 86_400_000_000);
    let mut sold: BTreeMap<String, f64> = BTreeMap::new();
    for t in db.market_trades().iter() {
        if (t.kind == "player" || t.kind == "system_sell") && t.ts.as_str() >= start.as_str() {
            *sold.entry(t.item.clone()).or_insert(0.0) += t.price * t.qty;
        }
    }
    sold
}

/// the first step of the day's tax: has this database its rates already, and what did it sell (the gateway takes the best over all databases)
pub fn sales_for_tax(db: &Local, now: i64) -> Value {
    let day = date_of(now, 0);
    if db.market_top().day().find(&day).is_some() || db.market_tax().day().filter(&day).next().is_some() {
        return json!({"err": 0, "done": true});
    }
    json!({"err": 0, "done": false, "sold": sales7(db, now)})
}

pub fn set_top(db: &Local, now: i64, top: f64) -> Value {
    let day = date_of(now, 0);
    if db.market_top().day().find(&day).is_none() {
        db.market_top().insert(MarketTop { day, top });
    }
    json!({"err": 0})
}

/// today's sales tax of every tradable item (worked out once a day from the sales of the last 7 days)
pub fn tax_rates(g: &Game, db: &Local, now: i64) -> BTreeMap<String, f64> {
    let day = date_of(now, 0);
    let rows: Vec<MarketTax> = db.market_tax().day().filter(&day).collect();
    if !rows.is_empty() {
        return rows.into_iter().map(|r| (r.item, r.rate)).collect();
    }
    let sold = sales7(db, now);
    let local_top = sold.iter().filter(|(i, _)| i.as_str() != "ta180m").map(|(_, v)| *v).fold(0.0, f64::max);
    let top = db.market_top().day().find(&day).map(|t| t.top).unwrap_or(local_top);
    let mut out = BTreeMap::new();
    for (i, _) in g.prices.iter() {
        if i == "ta180m" {
            continue;
        }
        let rate = if top <= 0.0 { TAX_RATE } else { round(TAX_MIN + (TAX_MAX - TAX_MIN) * sold.get(i).copied().unwrap_or(0.0) / top, 4) };
        db.market_tax().insert(MarketTax { id: 0, day: day.clone(), item: i.clone(), rate });
        out.insert(i.clone(), rate);
    }
    out
}

fn open_orders(db: &Local, item: &str, now_iso: &str) -> Vec<MarketOrders> {
    db.market_orders().item().filter(&item.to_string()).filter(|o| o.status == "open" && o.expires_at.as_str() > now_iso).collect()
}

fn bids(db: &Local, hid: &str, item: &str, limit: usize, now_iso: &str) -> Vec<Value> {
    let mut v = open_orders(db, item, now_iso);
    v.sort_by(|a, b| b.price.partial_cmp(&a.price).unwrap().then(a.created_at.cmp(&b.created_at)));
    v.into_iter().take(limit).map(|o| json!({"id": o.id, "price": o.price, "qty": o.qty_open, "isMine": o.hid == hid, "expiresAt": o.expires_at, "name": o.name})).collect()
}

fn item_error(g: &Game, item: &str) -> Option<Value> {
    if !g.names.contains_key(item) {
        return Some(json!({"err": 1, "code": "bad_input", "key": "unknown_item", "msg": "Unknown item"}));
    }
    if !tradable(g, item) {
        return Some(json!({"err": 1, "code": "restricted", "key": "item_not_tradable", "msg": format!("{} can't be traded on the market", g.names[item]), "params": {"item": item}}));
    }
    None
}

/// the market's part of /api/v1/market/overview (the gateway adds what the company owns)
pub fn overview(g: &Game, db: &Local, hid: &str, now: i64) -> Value {
    let rates = tax_rates(g, db, now);
    let now_iso = iso(now);
    let mut items: Vec<Value> = vec![];
    for item in &g.item_order {
        if !tradable(g, item) {
            continue;
        }
        let orders: Vec<MarketOrders> = open_orders(db, item, &now_iso).into_iter().filter(|o| o.hid != hid).collect();
        let mut it = json!({"item": item, "name": g.names[item], "systemSell": price(g, item), "systemBuy": sys_buy(g, item),
                            "taxRate": rates.get(item).copied().unwrap_or(TAX_RATE)});
        if let Some(best) = orders.iter().map(|o| o.price).fold(None, |m: Option<f64>, p| Some(m.map_or(p, |x| x.max(p)))) {
            let qty: f64 = orders.iter().filter(|o| o.price == best).map(|o| o.qty_open).sum();
            it["bestBid"] = json!(best);
            it["bidQty"] = json!(qty);
        }
        items.push(it);
    }
    json!({"err": 0, "items": items, "taxMin": TAX_MIN, "taxMax": TAX_MAX, "orderDays": ORDER_DAYS})
}

/// the market's part of /api/v1/market/book
pub fn book(g: &Game, db: &Local, hid: &str, item: &str, now: i64) -> Value {
    if let Some(e) = item_error(g, item) {
        return e;
    }
    let rates = tax_rates(g, db, now);
    let now_iso = iso(now);
    let mine = open_orders(db, item, &now_iso).into_iter().find(|o| o.hid == hid);
    json!({"err": 0, "item": item, "bids": bids(db, hid, item, 50, &now_iso), "systemSell": price(g, item), "systemBuy": sys_buy(g, item),
           "taxRate": rates.get(item).copied().unwrap_or(TAX_RATE),
           "myOrder": mine.map(|o| json!({"id": o.id, "price": o.price, "qty": o.qty_open as i64, "escrow": round_int(o.escrow), "expiresAt": o.expires_at}))})
}

pub fn mine(g: &Game, db: &Local, hid: &str, now: i64) -> Value {
    let now_iso = iso(now);
    let mut v: Vec<MarketOrders> = db.market_orders().hid().filter(&hid.to_string()).filter(|o| o.status == "open" && o.expires_at.as_str() > now_iso.as_str()).collect();
    v.sort_by(|a, b| b.created_at.cmp(&a.created_at));
    let orders: Vec<Value> = v
        .iter()
        .map(|o| json!({"id": o.id, "side": "buy", "item": o.item, "name": g.names.get(&o.item), "price": o.price, "qtyTotal": o.qty_total,
                        "qtyOpen": o.qty_open, "escrow": round_int(o.escrow), "taxRate": o.tax_rate, "expiresAt": o.expires_at, "_c": o.created_at}))
        .collect();
    json!({"err": 0, "orders": orders})
}

pub fn prices(g: &Game, db: &Local, item: &str, days_in: i64, now: i64) -> Value {
    if let Some(e) = item_error(g, item) {
        return e;
    }
    let days = if days_in == 7 || days_in == 30 || days_in == 365 { days_in } else { 30 };
    let today = date_of(now, 0);
    let start = date_of(now, days - 1);
    // the daily snapshot of the system prices
    if db.market_days().day().filter(&today).next().is_none() {
        for i in &g.item_order {
            if tradable(g, i) {
                db.market_days().insert(MarketDays { id: 0, day: today.clone(), item: i.clone(), sys_sell: price(g, i), sys_buy: sys_buy(g, i) });
            }
        }
    }
    let snap: BTreeMap<String, (f64, f64)> =
        db.market_days().iter().filter(|r| r.item == item && r.day.as_str() >= start.as_str()).map(|r| (r.day, (r.sys_sell, r.sys_buy))).collect();
    let mut avg: BTreeMap<String, (f64, f64)> = BTreeMap::new();
    for t in db.market_trades().item().filter(&item.to_string()) {
        if t.kind == "player" && t.ts.as_str() >= start.as_str() {
            let e = avg.entry(t.ts[..10].to_string()).or_insert((0.0, 0.0));
            e.0 += t.price * t.qty;
            e.1 += t.qty;
        }
    }
    let mut out = vec![];
    for i in 0..days {
        let d = date_of(now, days - 1 - i);
        let (ss, sb) = snap.get(&d).copied().unwrap_or((price(g, item), sys_buy(g, item)));
        let (a, q) = avg.get(&d).map(|(s, q)| (Some(s / q), *q)).unwrap_or((None, 0.0));
        out.push(json!({"day": d, "systemSell": ss, "systemBuy": sb, "avg": a.map(|x| round(x, 2)).unwrap_or(ss), "traded": q as i64}));
    }
    json!({"err": 0, "item": item, "days": out})
}

/// /api/v3/sell/quote: what the buy orders of other companies take, best first, and the system price under them
pub fn sell_quote(g: &Game, db: &Local, hid: &str, item: &str, now: i64) -> Value {
    if !g.prices.contains_key(item) || item == "ta180m" {
        return json!({"err": 1, "code": "bad_input", "key": "this_can_t_be_sold", "msg": "This can't be sold"});
    }
    let rates = tax_rates(g, db, now);
    let now_iso = iso(now);
    let levels: Vec<Value> = bids(db, hid, item, 200, &now_iso)
        .into_iter()
        .filter(|b| !b["isMine"].as_bool().unwrap_or(false))
        .map(|b| json!({"price": b["price"], "qty": b["qty"].as_f64().unwrap_or(0.0) as i64, "name": b["name"]}))
        .collect();
    json!({"err": 0, "item": item, "levels": levels, "system": price(g, item), "taxRate": rates.get(item).copied().unwrap_or(TAX_RATE)})
}

pub fn unused(_g: &Game) -> f64 {
    per(_g, "x")
}
