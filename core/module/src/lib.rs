//! OpenRes on SpacetimeDB: the game's data and rules.
//! Every request arrives as an HTTP route of this database (a "shard": the players of one database are the ones whose
//! player number hashes to it); the gateway in front checks the session and chooses the shard.
mod ach;
mod economy;
mod game;
mod map;
mod market;
mod plants;
mod tables;
mod views;
mod world;
mod writes;
mod outbox;
mod hexes;
mod hexstore;
mod wsync;
mod mkt;
mod quests;
mod rank;
mod sched;
mod notif;
mod names;
mod identity;
mod identity_import;
mod identity_mod;
mod modinfo;
mod prune;
mod account;
mod mwrites;
mod unlock;
#[cfg(feature = "restore")]
mod restore;

use game::*;
use serde_json::{json, Value};
use spacetimedb::http::{handler, router, Body, HandlerContext, Request, Response, Router};
use spacetimedb::{ReducerContext, Table};
use std::sync::OnceLock;
use ach::*;
use writes::*;
use outbox::*;
use quests::*;
use mwrites::*;
use market::*;
use tables::*;
use world::*;

const CATALOG: &str = include_str!("catalog.json");

fn catalog_v() -> &'static str {
    static V: OnceLock<String> = OnceLock::new();
    V.get_or_init(|| serde_json::from_str::<Value>(CATALOG).ok().and_then(|c| c["v"].as_str().map(|s| s.to_string())).unwrap_or_default())
}

fn s(v: &Value, k: &str) -> Option<String> {
    v.get(k).and_then(|x| x.as_str()).map(|x| x.to_string())
}
fn i(v: &Value, k: &str) -> i64 {
    v.get(k).and_then(|x| x.as_i64()).unwrap_or(0)
}
fn f(v: &Value, k: &str) -> f64 {
    v.get(k).and_then(|x| x.as_f64()).unwrap_or(0.0)
}
fn of(v: &Value, k: &str) -> Option<f64> {
    v.get(k).and_then(|x| x.as_f64())
}
fn arr<'a>(d: &'a Value, k: &str) -> Vec<&'a Value> {
    d.get(k).and_then(|x| x.as_array()).map(|a| a.iter().collect()).unwrap_or_default()
}


/// settings of this database that only its owner can change: the key the gateway must show on every call, and whether a request may
/// set the clock (tests only)
#[spacetimedb::table(accessor = config)]
pub struct Config {
    #[primary_key]
    pub k: String,
    pub v: String,
}

fn config_value(ctx: &mut HandlerContext, k: &str) -> Option<String> {
    ctx.with_tx(|tx| tx.db.config().k().find(&k.to_string()).map(|c| c.v))
}

/// every route asks for the gateway's key (set with set_internal_key); a database without a key lets everything through (a fresh dev one)
fn guard(ctx: &mut HandlerContext, req: &Request) -> Option<Response> {
    let Some(want) = config_value(ctx, "internal") else { return None };
    let given = req.headers().get("x-internal").and_then(|v| v.to_str().ok()).unwrap_or("");
    if given == want {
        return None;
    }
    Some(Response::builder().status(403).header("content-type", "application/json").body(Body::from_bytes("{\"err\":1,\"code\":\"forbidden\"}")).unwrap())
}

/// the identity that published the database is its owner (the init reducer runs once, at the first publish)
#[spacetimedb::reducer(init)]
pub fn init(ctx: &ReducerContext) {
    set_cfg(ctx, "owner", &format!("{:?}", ctx.sender()));
}

fn is_owner(ctx: &ReducerContext) -> bool {
    ctx.db.config().k().find(&"owner".to_string()).map(|c| c.v == format!("{:?}", ctx.sender())).unwrap_or(false)
}

#[spacetimedb::reducer]
pub fn set_internal_key(ctx: &ReducerContext, key: String) {
    if !is_owner(ctx) {
        return;
    }
    set_cfg(ctx, "internal", &key);
}

#[spacetimedb::reducer]
pub fn set_config(ctx: &ReducerContext, k: String, v: String) {
    if !is_owner(ctx) || k == "owner" {
        return;
    }
    set_cfg(ctx, &k, &v);
}

fn set_cfg(ctx: &ReducerContext, k: &str, v: &str) {
    match ctx.db.config().k().find(&k.to_string()) {
        Some(mut c) => {
            c.v = v.to_string();
            ctx.db.config().k().update(c);
        }
        None => {
            ctx.db.config().insert(Config { k: k.to_string(), v: v.to_string() });
        }
    }
}

/// Loads one company from a JSON document made by the importer (tools/stdb_import.py): the rows of the SQLite tables.
#[spacetimedb::reducer]
pub fn import_company(ctx: &ReducerContext, doc: String) {
    if !is_owner(ctx) {
        return;
    }
    let Ok(d) = serde_json::from_str::<Value>(&doc) else { return };
    let p = &d["player"];
    let Some(hid) = s(p, "hID") else { return };
    ctx.db.players().insert(Players {
        hid: hid.clone(),
        company_name: s(p, "company_name").unwrap_or_default(),
        credits: i(p, "credits"),
        xp: f(p, "xp"),
        level: i(p, "level"),
        country_code: s(p, "country_code"),
        created_at: s(p, "created_at").unwrap_or_default(),
        pos_lat: of(p, "pos_lat"),
        pos_lng: of(p, "pos_lng"),
        pos_at: s(p, "pos_at"),
    });
    for l in arr(&d, "proto_log") {
        ctx.db.proto_log().insert(ProtoLog { log_id: s(l, "log_id").unwrap_or_default(), hid: hid.clone(), log_type: s(l, "log_type").unwrap_or_default(), data_json: s(l, "data_json").unwrap_or_default(), created_at: s(l, "created_at").unwrap_or_default() });
    }
    for e in arr(&d, "events") {
        ctx.db.game_events().insert(GameEvents { id: 0, ts: s(e, "ts").unwrap_or_default(), hid: hid.clone(), etype: s(e, "type").unwrap_or_default(), public: e["public"].as_i64().unwrap_or(0) != 0, data: s(e, "data").unwrap_or_default(), dedup: s(e, "dedup").unwrap_or_default() });
    }
    for q in arr(&d, "daily_quests") {
        ctx.db.daily_quests().insert(DailyQuests { id: q["id"].as_u64().unwrap_or(0), hid: hid.clone(), day: s(q, "day").unwrap_or_default(), code: s(q, "code").unwrap_or_default(),
            assigned_at: s(q, "assigned_at").unwrap_or_default(), expires_at: s(q, "expires_at").unwrap_or_default(), claimed_at: s(q, "claimed_at"), target: q.get("target").and_then(|x| x.as_i64()) });
    }
    for q in arr(&d, "delivery_quests") {
        ctx.db.delivery_quests().insert(DeliveryQuests { id: q["id"].as_u64().unwrap_or(0), hid: hid.clone(), slot: i(q, "slot"), item: s(q, "item").unwrap_or_default(), qty: i(q, "qty"),
            credits: i(q, "credits"), books: i(q, "books"), created_at: s(q, "created_at").unwrap_or_default(), expires_at: s(q, "expires_at").unwrap_or_default(), delivered_at: s(q, "delivered_at") });
    }
    if let Some(pid) = s(&d["pid"], "pid") {
        ctx.db.player_public().insert(PlayerPublic { hid: hid.clone(), pid });
    }
    for day in d["activity"].as_array().map(|a| a.as_slice()).unwrap_or(&[]) {
        if let Some(day) = day.as_str() {
            ctx.db.player_activity().insert(PlayerActivity { key: format!("{}|{}", hid, day), hid: hid.clone(), day: day.to_string() });
        }
    }
    let c = &d["state"];
    if c.is_object() {
        ctx.db.co_state().insert(CoState {
            hid: hid.clone(),
            campus_level: i(c, "campus_level"),
            campus_lat: of(c, "campus_lat"),
            campus_lng: of(c, "campus_lng"),
            storage_level: i(c, "storage_level"),
            last_visit: s(c, "last_visit"),
            last_collect: s(c, "last_collect"),
            survey_lat: of(c, "survey_lat"),
            survey_lng: of(c, "survey_lng"),
            survey_r: of(c, "survey_r"),
            survey_at: s(c, "survey_at"),
            survey_next: s(c, "survey_next"),
            ta_mg: f(c, "ta_mg"),
            dm_level: i(c, "dm_level"),
            streak_day: i(c, "streak_day"),
            streak_last: s(c, "streak_last"),
            last_move: s(c, "last_move"),
            surveys: i(c, "surveys"),
            visit_at: s(c, "visit_at"),
            streak_best: i(c, "streak_best"),
            campus_cc: s(c, "campus_cc"),
            tutorial_seen: i(c, "tutorial_seen"),
            tutorial_at: s(c, "tutorial_at"),
            played_at: s(c, "played_at"),
            bulk_cancel: s(c, "bulk_cancel"),
        });
    }
    let m = &d["move"];
    if m.is_object() {
        ctx.db.co_moves().insert(CoMoves { hid: hid.clone(), lat: f(m, "lat"), lng: f(m, "lng"), started_at: s(m, "started_at").unwrap_or_default(), cc: s(m, "cc"), ids: s(m, "ids").unwrap_or_default() });
    }
    for h in arr(&d, "hexes") {
        hexstore::insert(&ctx.db, CoHexes {
            id: h["id"].as_u64().unwrap_or(0),
            hid: hid.clone(),
            lat: f(h, "lat"),
            lng: f(h, "lng"),
            op: s(h, "op").unwrap_or_default(),
            item: s(h, "item"),
            quality: i(h, "quality"),
            built_at: s(h, "built_at").unwrap_or_default(),
            lease_until: s(h, "lease_until"),
        });
    }
    for x in arr(&d, "supervisors") {
        ctx.db.co_supervisors().insert(CoSupervisors { id: x["id"].as_u64().unwrap_or(0), hid: hid.clone(), edu: i(x, "edu"), hex_id: x["hex_id"].as_u64() });
    }
    for x in arr(&d, "supplies") {
        ctx.db.co_supplies().insert(CoSupplies { id: 0, hid: hid.clone(), need: s(x, "need").unwrap_or_default(), fill: f(x, "fill"), at: s(x, "at").unwrap_or_default() });
    }
    for x in arr(&d, "education") {
        ctx.db.co_education().insert(CoEducation { id: x["id"].as_u64().unwrap_or(0), hid: hid.clone(), sup_id: x["sup_id"].as_u64().unwrap_or(0), to_step: i(x, "to_step"), finish_at: s(x, "finish_at").unwrap_or_default() });
    }
    for x in arr(&d, "stock") {
        ctx.db.co_stock().insert(CoStock { id: 0, hid: hid.clone(), item: s(x, "item").unwrap_or_default(), qty: f(x, "qty") });
    }
    for x in arr(&d, "carry") {
        ctx.db.co_carry().insert(CoCarry { id: 0, hid: hid.clone(), item: s(x, "item").unwrap_or_default(), frac: f(x, "frac") });
    }
    for x in arr(&d, "plants") {
        ctx.db.co_plants().insert(CoPlants { id: 0, hid: hid.clone(), key: s(x, "key").unwrap_or_default(), level: i(x, "level"), recipe: i(x, "recipe"), running: i(x, "running"), mix: s(x, "mix") });
    }
    for x in arr(&d, "achievements") {
        ctx.db.ach_rows().insert(ach::AchRows { id: 0, hid: hid.clone(), code: s(x, "code").unwrap_or_default(), title: s(x, "title").unwrap_or_default(), ts: s(x, "ts").unwrap_or_default() });
    }
    for x in arr(&d, "ach_seen") {
        ctx.db.ach_seen().insert(ach::AchSeen { id: 0, hid: hid.clone(), what: s(x, "what").unwrap_or_default(), ts: s(x, "ts").unwrap_or_default() });
    }
    let fa = &d["facts"];
    if fa.is_object() {
        ctx.db.ach_facts().insert(ach::AchFacts {
            hid: hid.clone(),
            created_at: s(fa, "created_at").unwrap_or_default(),
            trades: i(fa, "trades"),
            streak_len: i(fa, "streak_len"),
            quests: i(fa, "quests"),
            deliveries: i(fa, "deliveries"),
            supplied_gain: f(fa, "supplied_gain"),
            moves_events: i(fa, "moves_events"),
        });
    }
    let l = &d["luxury"];
    if l.is_object() {
        ctx.db.co_luxury().insert(CoLuxury { hid: hid.clone(), produced: f(l, "produced"), invested: f(l, "invested") });
    }
}

/// Loads a chunk of the world read model (hexes, Campuses, moves, map versions, cloud counters) from a JSON document made by
/// tools/stdb_import.py
#[spacetimedb::reducer]
pub fn import_world(ctx: &ReducerContext, doc: String) {
    if !is_owner(ctx) {
        return;
    }
    let Ok(d) = serde_json::from_str::<Value>(&doc) else { return };
    for h in arr(&d, "hexes") {
        let (lat, lng) = (f(h, "lat"), f(h, "lng"));
        hexstore::w_insert(&ctx.db, WHex {
            id: h["id"].as_u64().unwrap_or(0),
            hid: s(h, "hid").unwrap_or_default(),
            lat,
            lng,
            op: s(h, "op").unwrap_or_default(),
            item: s(h, "item"),
            quality: i(h, "quality"),
            lease_until: s(h, "lease_until"),
            built_at: s(h, "built_at").unwrap_or_default(),
            cell: map::cell_of(lat, lng),
            edu: h.get("edu").and_then(|x| x.as_i64()).unwrap_or(-1),
            pending_at: None,
        });
    }
    for c in arr(&d, "campuses") {
        let (lat, lng) = (f(c, "lat"), f(c, "lng"));
        ctx.db.w_campus().insert(WCampus {
            hid: s(c, "hid").unwrap_or_default(),
            cell: map::cell_of(lat, lng),
            level: i(c, "level"),
            lat,
            lng,
            name: s(c, "name").unwrap_or_default(),
            xp: f(c, "xp"),
            created_at: s(c, "created_at").unwrap_or_default(),
        });
    }
    for m in arr(&d, "moves") {
        ctx.db.w_move().insert(WMove { hid: s(m, "hid").unwrap_or_default(), lat: f(m, "lat"), lng: f(m, "lng"), name: s(m, "name").unwrap_or_default() });
    }
    for v in arr(&d, "map_ver") {
        ctx.db.map_ver().insert(MapVer { cell: i(v, "cell"), ver: i(v, "ver") });
    }
    for g in arr(&d, "hex_grid") {
        let (level, cy) = (i(g, "level"), i(g, "cy"));
        ctx.db.hex_grid().insert(HexGrid { id: 0, lcy: level * 1_000_000 + cy + 500_000, level, cy, cx: i(g, "cx"), n: i(g, "n"), slat: f(g, "slat"), slng: f(g, "slng") });
    }
}

/// DEV ONLY (never in a production build): makes `count` synthetic companies named <prefix><number> with `hexes` hexes each, for scale tests
#[cfg(feature = "dev")]
#[spacetimedb::reducer]
pub fn dev_seed(ctx: &ReducerContext, prefix: String, from: u32, count: u32, hexes: u32) {
    if !is_owner(ctx) {
        return;
    }
    for n in from..from + count {
        let hid = format!("{:016x}{:016x}", wsync::fnv1a(&prefix), n as u64); // 32 hex digits like a real company id
        ctx.db.players().insert(Players { hid: hid.clone(), company_name: format!("Dev{}", hid), credits: 5_000_000_000, xp: 1000.0, level: 1, country_code: Some("hr".to_string()), created_at: "2026-01-01T00:00:00".to_string(), pos_lat: None, pos_lng: None, pos_at: None });
        let lat = 45.0 + (n % 1000) as f64 * 0.001;
        let lng = 16.0 + ((n / 1000) % 1000) as f64 * 0.001;
        ctx.db.co_state().insert(CoState {
            hid: hid.clone(), campus_level: 20, campus_lat: Some(lat), campus_lng: Some(lng), storage_level: 5,
            last_visit: Some("2026-11-19T12:00:00".to_string()), last_collect: Some("2026-11-19T12:00:00".to_string()),
            survey_lat: None, survey_lng: None, survey_r: None, survey_at: None, survey_next: None, ta_mg: 0.0, dm_level: 0,
            streak_day: 0, streak_last: None, last_move: None, surveys: 0, visit_at: None, streak_best: 0, campus_cc: Some("hr".to_string()),
            tutorial_seen: 2, tutorial_at: None, played_at: Some("2026-11-19T12:00:00".to_string()), bulk_cancel: None,
        });
        for k in 0..hexes {
            hexstore::insert(&ctx.db, CoHexes {
                id: 0, hid: hid.clone(), lat: lat + (k as f64) * 0.00005, lng: lng + (k as f64) * 0.00003,
                op: "mine".to_string(), item: Some(["stone", "sand", "clay", "coal"][(k % 4) as usize].to_string()), quality: 50 + (k % 50) as i64,
                built_at: "2026-11-01T00:00:00".to_string(), lease_until: Some("2027-02-01T00:00:00".to_string()),
            });
        }
        for item in ["stone", "sand", "clay", "coal", "wood"] {
            ctx.db.co_stock().insert(CoStock { id: 0, hid: hid.clone(), item: item.to_string(), qty: 100.0 });
        }
    }
}

/// Loads the market (orders, trades, tax, daily prices) from a JSON document made by tools/stdb_import_market.py
#[spacetimedb::reducer]
pub fn import_market(ctx: &ReducerContext, doc: String) {
    if !is_owner(ctx) {
        return;
    }
    let Ok(d) = serde_json::from_str::<Value>(&doc) else { return };
    for o in arr(&d, "orders") {
        ctx.db.market_orders().insert(MarketOrders {
            id: s(o, "id").unwrap_or_default(), hid: s(o, "hid").unwrap_or_default(), item: s(o, "item").unwrap_or_default(),
            name: s(o, "name").unwrap_or_default(), price: f(o, "price"), qty_total: f(o, "qty_total"), qty_open: f(o, "qty_open"),
            escrow: f(o, "escrow"), tax_rate: f(o, "tax_rate"), status: s(o, "status").unwrap_or_default(),
            created_at: s(o, "created_at").unwrap_or_default(), expires_at: s(o, "expires_at").unwrap_or_default(),
        });
    }
    for t in arr(&d, "trades") {
        ctx.db.market_trades().insert(MarketTrades {
            id: 0, ts: s(t, "ts").unwrap_or_default(), kind: s(t, "kind").unwrap_or_default(), item: s(t, "item").unwrap_or_default(),
            qty: f(t, "qty"), price: f(t, "price"), buyer_hid: s(t, "buyer_hid"), seller_hid: s(t, "seller_hid"), tax: f(t, "tax"), buy_order: s(t, "buy_order"),
        });
    }
    for t in arr(&d, "tax") {
        ctx.db.market_tax().insert(MarketTax { id: 0, day: s(t, "day").unwrap_or_default(), item: s(t, "item").unwrap_or_default(), rate: f(t, "rate") });
    }
    for t in arr(&d, "days") {
        ctx.db.market_days().insert(MarketDays { id: 0, day: s(t, "day").unwrap_or_default(), item: s(t, "item").unwrap_or_default(), sys_sell: f(t, "sys_sell"), sys_buy: f(t, "sys_buy") });
    }
}

fn pct_decode(v: &str) -> String {
    let b = v.as_bytes();
    let mut out: Vec<u8> = Vec::with_capacity(b.len());
    let mut i = 0;
    while i < b.len() {
        match b[i] {
            b'+' => out.push(b' '),
            b'%' if i + 2 < b.len() + 0 && (b[i + 1] as char).is_ascii_hexdigit() && (b[i + 2] as char).is_ascii_hexdigit() => {
                out.push(u8::from_str_radix(&v[i + 1..i + 3], 16).unwrap());
                i += 2;
            }
            c => out.push(c),
        }
        i += 1;
    }
    String::from_utf8_lossy(&out).into_owned()
}

fn query_param(req: &Request, name: &str) -> String {
    let q = req.uri().query().unwrap_or("");
    for kv in q.split('&') {
        let mut it = kv.splitn(2, '=');
        if let (Some(k), Some(v)) = (it.next(), it.next()) {
            if k == name {
                return pct_decode(v);
            }
        }
    }
    String::new()
}

fn json_response(body: String) -> Response {
    Response::builder().status(200).header("content-type", "application/json").body(Body::from_bytes(body)).unwrap()
}

/// The moment of a request: the database's clock, or `now=` (an ISO time) when a test sets it
fn now_us(ctx: &HandlerContext, req: &Request) -> i64 {
    #[cfg(feature = "testclock")]
    let n = query_param(req, "now");
    #[cfg(not(feature = "testclock"))]
    let n = String::new();
    if !n.is_empty() {
        if let Some(t) = parse_iso(&n) {
            return t;
        }
    }
    ctx.timestamp.to_micros_since_unix_epoch()
}

#[handler]
fn catalog(_ctx: &mut HandlerContext, _req: Request) -> Response {
    json_response(CATALOG.to_string())
}

/// /api/v3/me: who is signed in
#[handler]
fn me(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let lang = query_param(&req, "lang");
    let now = now_us(ctx, &req);
    let out: Value = ctx.with_tx(|tx| {
        economy::ensure_state(&tx.db, &hid, now);
        record_activity(&tx.db, &hid, now);
        if !lang.is_empty() && tx.db.players().hid().find(&hid).is_some() {
            notif::set_lang(&tx.db, &hid, &lang);
        }
        let Some(p) = tx.db.players().hid().find(&hid) else {
            return json!({"err": 1, "code": "no_player", "key": "please_sign_in_again", "msg": "Please sign in again."});
        };
        let level = tx.db.co_state().hid().find(&hid).map(|c| c.campus_level).unwrap_or(0);
        json!({"err": 0, "hID": p.hid, "name": p.company_name, "credits": p.credits,
               "country": p.country_code.unwrap_or_default(), "campusLevel": level})
    });
    json_response(out.to_string())
}

/// /api/v3/state: the company's overview (collects first when the stored numbers are older than a few seconds)
#[handler]
fn state(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        record_activity(&tx.db, &hid, now);
        let Some((co, ok)) = economy::collect_read(g, &tx.db, &hid, now) else {
            return json!({"err": 1, "code": "no_player"});
        };
        if !ok {
            return json!({"err": 1, "code": "todo_move", "msg": "a finished Campus move is not ported yet"});
        }
        let credits = tx.db.players().hid().find(&hid).map(|p| p.credits).unwrap_or(0);
        let mut v = economy::state_json(g, &co, credits, catalog_v(), now);
        // the full game unlock (owner 2026-12-07): maxHexes is this company's limit now; old apps keep reading it
        let lv = co.st.campus_level;
        v["maxHexes"] = json!(unlock::hex_cap(g, &tx.db, &hid, lv));
        v["fullMaxHexes"] = json!(g.max_hexes);
        v["unlocked"] = json!(unlock::unlocked(&tx.db, &hid));
        v["freeHexLimit"] = json!(unlock::free_limit(lv));
        v
    });
    json_response(out.to_string())
}

/// /api/v3/plants
#[handler]
fn plants_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        let Some((co, ok)) = economy::collect_read(g, &tx.db, &hid, now) else {
            return json!({"err": 1, "code": "no_player"});
        };
        if !ok {
            return json!({"err": 1, "code": "todo_move", "msg": "a finished Campus move is not ported yet"});
        }
        plants::plants_json(g, &co, now)
    });
    json_response(out.to_string())
}

/// /api/v3/map (in the world database)
#[handler]
fn map_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let fl = |k: &str| query_param(&req, k).parse::<f64>().ok().filter(|v| v.is_finite());
    let (Some(south), Some(west), Some(north), Some(east)) = (fl("south"), fl("west"), fl("north"), fl("east")) else {
        return json_response(json!({"err": 1, "code": "bad_input", "msg": "Invalid south"}).to_string());
    };
    if !(-90.0..=90.0).contains(&south) || !(-90.0..=90.0).contains(&north) || !(-180.0..=180.0).contains(&west) || !(-180.0..=180.0).contains(&east) {
        return json_response(json!({"err": 1, "code": "bad_input", "msg": "south out of range"}).to_string());
    }
    let detail = { let d = query_param(&req, "detail"); if d.is_empty() { "1".to_string() } else { d } };
    let cloud = { let c = query_param(&req, "cloud"); if c.is_empty() { None } else { c.parse::<i64>().ok() } };
    let sig = { let x = query_param(&req, "sig"); if x.is_empty() { None } else { Some(x) } };
    let q = map::Q { hid: query_param(&req, "hid"), s: south, w: west, n: north, e: east, detail, cloud, sig, merge: query_param(&req, "merge") == "1", probe: query_param(&req, "probe") == "1" };
    let now = now_us(ctx, &req);
    let out: Value = ctx.with_tx(|tx| map::map_json(&tx.db, &q, now));
    json_response(out.to_string())
}

/// the company overview endpoints that only read: they all start with collect_read
fn with_company(ctx: &mut HandlerContext, req: &Request, f: impl Fn(&game::Game, &economy::Co, i64) -> Value) -> Response {
    let hid = query_param(req, "hid");
    let now = now_us(ctx, req);
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        let Some((co, ok)) = economy::collect_read(g, &tx.db, &hid, now) else {
            return json!({"err": 1, "code": "no_player"});
        };
        if !ok {
            return json!({"err": 1, "code": "todo_move", "msg": "a finished Campus move is not ported yet"});
        }
        f(g, &co, now)
    });
    json_response(out.to_string())
}

#[handler]
fn supervisors_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    with_company(ctx, &req, views::supervisors_json)
}

#[handler]
fn streak_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    with_company(ctx, &req, views::streak_json)
}

#[handler]
fn hex_list_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let sort = { let x = query_param(&req, "sort"); if x.is_empty() { "lease".to_string() } else { x.trim().to_string() } };
    if !matches!(sort.as_str(), "lease" | "item" | "quality" | "value") {
        return json_response(json!({"err": 1, "code": "bad_input", "key": "unknown_sort", "msg": "Unknown sort"}).to_string());
    }
    let offset = query_param(&req, "offset").parse::<usize>().unwrap_or(0);
    let limit = query_param(&req, "limit").parse::<usize>().unwrap_or(100).max(1).min(10_000);
    with_company(ctx, &req, move |g, co, now| views::hex_list_json(g, co, &sort, offset, limit, now))
}

/// /api/v1/achievements: the player's own page (the tiers reached are recorded now), or with `viewer` (the codes the viewer has
/// earned, comma separated) another player's public page: read only, hidden ones only if the viewer earned them too
#[handler]
fn achievements_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let v2 = query_param(&req, "ach") == "2";
    let has_viewer = req.uri().query().unwrap_or("").split('&').any(|kv| kv.starts_with("viewer="));
    let viewer: Vec<String> = query_param(&req, "viewer").split(',').filter(|x| !x.is_empty()).map(|x| x.to_string()).collect();
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        let Some(co) = economy::load(&tx.db, &hid) else {
            return json!({"err": 1, "code": "no_player"});
        };
        let Some(p) = tx.db.players().hid().find(&hid) else {
            return json!({"err": 1, "code": "no_player"});
        };
        let facts = tx.db.ach_facts().hid().find(&hid).unwrap_or(ach::AchFacts { hid: hid.clone(), created_at: String::new(), trades: 0, streak_len: 0, quests: 0, deliveries: 0, supplied_gain: 0.0, moves_events: 0 });
        let tantalum = tx.db.co_luxury().hid().find(&hid).map(|l| l.produced as i64).unwrap_or(0);
        let c = ach::Ctx { db: &tx.db, co: &co, facts, credits: p.credits, xp: p.xp, tantalum, now };
        if has_viewer {
            return ach::page(g, &c, &hid, v2, vec![], Some(&viewer));
        }
        let new = ach::check(g, &c, &hid);
        ach::page(g, &c, &hid, v2, new, None)
    });
    json_response(out.to_string())
}

/// the codes of the achievements a company has earned
#[handler]
fn ach_codes_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| json!(tx.db.ach_rows().hid().filter(&hid).map(|r| r.code).collect::<Vec<_>>())).to_string())
}

/// the company behind a public id
#[handler]
fn hid_of_pid_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let pid = query_param(&req, "pid");
    json_response(ctx.with_tx(|tx| match tx.db.player_public().pid().filter(&pid).next() {
        Some(r) => json!({"hid": r.hid}),
        None => Value::Null,
    }).to_string())
}

/// achievements/seen: what the player has looked at (picture credits, terms, privacy, a language), once each
#[handler]
fn ach_seen_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let what = query_param(&req, "what").trim().to_string();
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        let ok = matches!(what.as_str(), "credits" | "terms" | "privacy") || (what.starts_with("lang:") && ach::langs().iter().any(|l| *l == what[5..]));
        if !ok {
            return json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Unknown"});
        }
        let Some(co) = economy::load(&tx.db, &hid) else {
            return json!({"err": 1, "code": "no_player"});
        };
        let Some(p) = tx.db.players().hid().find(&hid) else {
            return json!({"err": 1, "code": "no_player"});
        };
        if !tx.db.ach_seen().hid().filter(&hid).any(|r| r.what == what) {
            tx.db.ach_seen().insert(ach::AchSeen { id: 0, hid: hid.clone(), what: what.clone(), ts: iso(now) });
        }
        let facts = tx.db.ach_facts().hid().find(&hid).unwrap_or(ach::AchFacts { hid: hid.clone(), created_at: String::new(), trades: 0, streak_len: 0, quests: 0, deliveries: 0, supplied_gain: 0.0, moves_events: 0 });
        let tantalum = tx.db.co_luxury().hid().find(&hid).map(|l| l.produced as i64).unwrap_or(0);
        let c = ach::Ctx { db: &tx.db, co: &co, facts, credits: p.credits, xp: p.xp, tantalum, now };
        let new = ach::check(g, &c, &hid);
        json!({"err": 0, "new": new})
    });
    json_response(out.to_string())
}

/// the market database's routes
#[handler]
fn market_overview_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, now, g) = (query_param(&req, "hid"), now_us(ctx, &req), game());
    let out: Value = ctx.with_tx(|tx| market::overview(g, &tx.db, &hid, now));
    json_response(out.to_string())
}

#[handler]
fn market_book_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, item, now, g) = (query_param(&req, "hid"), query_param(&req, "item").trim().to_string(), now_us(ctx, &req), game());
    let out: Value = ctx.with_tx(|tx| market::book(g, &tx.db, &hid, &item, now));
    json_response(out.to_string())
}

#[handler]
fn market_mine_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, now, g) = (query_param(&req, "hid"), now_us(ctx, &req), game());
    let out: Value = ctx.with_tx(|tx| market::mine(g, &tx.db, &hid, now));
    json_response(out.to_string())
}

#[handler]
fn market_prices_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (item, now, g) = (query_param(&req, "item").trim().to_string(), now_us(ctx, &req), game());
    let days = query_param(&req, "days").parse::<i64>().unwrap_or(30).max(1).min(365);
    let out: Value = ctx.with_tx(|tx| market::prices(g, &tx.db, &item, days, now));
    json_response(out.to_string())
}

#[handler]
fn sell_quote_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, item, now, g) = (query_param(&req, "hid"), query_param(&req, "item").trim().to_string(), now_us(ctx, &req), game());
    let out: Value = ctx.with_tx(|tx| market::sell_quote(g, &tx.db, &hid, &item, now));
    json_response(out.to_string())
}

/// the player shard's part of the market answers: what the company holds, its credits and room (after collect_read, like Python)
#[handler]
fn stock_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        let Some((co, ok)) = economy::collect_read(g, &tx.db, &hid, now) else {
            return json!({"err": 1, "code": "no_player"});
        };
        if !ok {
            return json!({"err": 1, "code": "todo_move", "msg": "a finished Campus move is not ported yet"});
        }
        let credits = tx.db.players().hid().find(&hid).map(|p| p.credits).unwrap_or(0);
        let mut stock = serde_json::Map::new();
        for r in &co.stock {
            stock.insert(r.item.clone(), json!(r.qty));
        }
        json!({"err": 0, "stock": Value::Object(stock), "credits": credits, "free": economy::free_units(g, &co, co.st.storage_level)})
    });
    json_response(out.to_string())
}

/// tells a shard which number it is (new ids carry it)
#[spacetimedb::reducer]
pub fn set_shard(ctx: &ReducerContext, no: u64) {
    if !is_owner(ctx) {
        return;
    }
    if let Some(mut r) = ctx.db.shard_info().k().find(&0) {
        r.no = no;
        ctx.db.shard_info().k().update(r);
    } else {
        ctx.db.shard_info().insert(ShardInfo { k: 0, no });
    }
}

/// the write routes: a refusal rolls the whole request back (try_with_tx) and is the answer
fn write_route(ctx: &mut HandlerContext, req: &Request, f: impl Fn(&game::Game, &spacetimedb::Local, &str, i64) -> Result<Value, Value>) -> Response {
    let hid = query_param(req, "hid");
    let now = now_us(ctx, req);
    let g = game();
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| {
        let v = f(g, &tx.db, &hid, now)?;
        sched::reschedule(g, &tx.db, &hid, now, true);       // what a write changed may move the company's next wake-up
        Ok(v)
    });
    json_response(match r {
        Ok(v) => v,
        Err(e) => e,
    }.to_string())
}

#[handler]
fn storage_upgrade_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| writes::storage_upgrade(g, db, hid, now))
}

#[handler]
fn campus_upgrade_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| writes::campus_upgrade(g, db, hid, now))
}

#[handler]
fn supplies_give_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let need = query_param(&req, "need").trim().to_string();
    let item = query_param(&req, "item").trim().to_string();
    let qty = query_param(&req, "qty").parse::<f64>().ok().map(|v| v as i64).unwrap_or(0);
    if qty < 1 {
        return json_response(writes::err("bad_input", "qty out of range", "bad_input", json!({})).to_string());
    }
    write_route(ctx, &req, move |g, db, hid, now| writes::supplies_give(g, db, hid, &need, &item, qty, now))
}

fn id_param(req: &Request, k: &str) -> Option<u64> {
    let v = query_param(req, k);
    v.trim().parse::<f64>().ok().filter(|x| *x >= 0.0).map(|x| x as u64)
}

fn bad_input() -> Response {
    json_response(writes::err("bad_input", "bad input", "bad_input", json!({})).to_string())
}

#[handler]
fn supervisors_assign_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let Some(hex) = id_param(&req, "hex") else { return bad_input() };
    let free_pick = query_param(&req, "sup").is_empty();
    let sup = id_param(&req, "sup");
    if !free_pick && sup.is_none() {
        return bad_input();
    }
    write_route(ctx, &req, move |g, db, hid, now| writes::supervisors_assign(g, db, hid, hex, sup, free_pick, now))
}

#[handler]
fn supervisors_unassign_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let Some(hex) = id_param(&req, "hex") else { return bad_input() };
    write_route(ctx, &req, move |g, db, hid, now| writes::supervisors_unassign(g, db, hid, hex, now))
}

#[handler]
fn education_start_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let Some(sup) = id_param(&req, "sup") else { return bad_input() };
    write_route(ctx, &req, move |g, db, hid, now| writes::education_start(g, db, hid, sup, now))
}

#[handler]
fn education_cancel_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let Some(sup) = id_param(&req, "sup") else { return bad_input() };
    write_route(ctx, &req, move |g, db, hid, now| writes::education_cancel(g, db, hid, sup, now))
}

#[handler]
fn plants_write_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let what = query_param(&req, "what");
    let key = query_param(&req, "key");
    let arg = match what.as_str() {
        "recipe" => query_param(&req, "recipe"),
        "run" => query_param(&req, "on"),
        "mix" => query_param(&req, "recipes"),
        _ => String::new(),
    };
    write_route(ctx, &req, move |g, db, hid, now| writes::plants_write(g, db, hid, &what, &key, &arg, now))
}

#[handler]
fn streak_claim_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| hexes::streak_claim(g, db, hid, now))
}

fn campus_args(req: &Request) -> Result<hexes::CampusArgs, Value> {
    let p = |k: &str| query_param(req, k);
    let (lat, lng) = (hexes::float_arg(Some(&p("lat")), "lat", None, -90.0, 90.0)?, hexes::float_arg(Some(&p("lng")), "lng", None, -180.0, 180.0)?);
    let (plat, plng) = (hexes::float_arg(Some(&p("plat")), "plat", None, -90.0, 90.0)?, hexes::float_arg(Some(&p("plng")), "plng", None, -180.0, 180.0)?);
    let cc = Some(p("cc")).filter(|s| !s.is_empty());
    let ids = p("ids").split(',').filter_map(|x| x.parse::<u64>().ok()).collect();
    Ok(hexes::CampusArgs { lat, lng, plat, plng, cc, ids })
}

#[handler]
fn campus_place_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    match campus_args(&req) {
        Err(e) => json_response(e.to_string()),
        Ok(a) => write_route(ctx, &req, move |g, db, hid, now| hexes::campus_place(g, db, hid, &a, now)),
    }
}

/// ids given (any): the move starts; none: only the checks before the overlap check
#[handler]
fn campus_move_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    match campus_args(&req) {
        Err(e) => json_response(e.to_string()),
        Ok(a) => write_route(ctx, &req, move |g, db, hid, now| hexes::campus_move(g, db, hid, &a, now)),
    }
}

#[handler]
fn campus_visit_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (lat, lng) = (query_param(&req, "lat"), query_param(&req, "lng"));
    write_route(ctx, &req, move |g, db, hid, now| hexes::campus_visit(g, db, hid, &lat, &lng, now))
}

#[handler]
fn campus_move_cancel_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| hexes::campus_move_cancel(g, db, hid, now))
}

#[handler]
fn claim_compound_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (hid, name) = (p("hid"), p("name"));
    let (lat, lng) = (p("lat").parse::<f64>().unwrap_or(0.0), p("lng").parse::<f64>().unwrap_or(0.0));
    let is_move = p("move") == "1";
    let others: Value = serde_json::from_str(&p("others")).unwrap_or(Value::Null);
    let now = now_us(ctx, &req);
    let w = p("w").parse::<u64>().unwrap_or(0);
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| wsync::claim_compound(&tx.db, &hid, &name, lat, lng, is_move, &others, w, now));
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn release_compound_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let ids: Vec<u64> = query_param(&req, "ids").split(',').filter_map(|x| x.parse().ok()).collect();
    let is_move = query_param(&req, "move") == "1";
    json_response(ctx.with_tx(|tx| { wsync::release_compound(&tx.db, &hid, &ids, is_move); json!({"err": 0}) }).to_string())
}

#[handler]
fn darkmatter_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| hexes::darkmatter(g, db, hid, now))
}

#[handler]
fn darkmatter_invest_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| hexes::darkmatter_invest(g, db, hid, now))
}

#[handler]
fn luxury_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| hexes::luxury(g, db, hid, now))
}

#[handler]
fn luxury_top_route(ctx: &mut HandlerContext, _req: Request) -> Response {
    if let Some(r) = guard(ctx, &_req) {
        return r;
    }
    json_response(ctx.with_tx(|tx| hexes::luxury_top(&tx.db)).to_string())
}

#[handler]
fn education_order_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let sups = query_param(&req, "sups");
    write_route(ctx, &req, move |g, db, hid, now| writes::education_order(g, db, hid, &sups, now))
}

#[handler]
fn quests_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    write_route(ctx, &req, |g, db, hid, now| quests::quests(g, db, hid, now))
}

#[handler]
fn quests_deliver_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let id = query_param(&req, "id");
    write_route(ctx, &req, move |g, db, hid, now| quests::deliver(g, db, hid, &id, now))
}

#[handler]
fn quests_claim_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let id = query_param(&req, "id");
    write_route(ctx, &req, move |g, db, hid, now| quests::claim(g, db, hid, &id, now))
}

/// the full game unlock (unlock.rs): GET /unlock_info?hid, POST /unlock_set?hid&source&txn, POST /unlock_revoke?hid&txn (internal, from the gateway)
#[handler]
fn unlock_info_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let g = game();
    json_response(ctx.with_tx(|tx| unlock::info(g, &tx.db, &hid)).to_string())
}

#[handler]
fn unlock_set_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, source, txn) = (query_param(&req, "hid"), query_param(&req, "source"), query_param(&req, "txn"));
    let now = now_us(ctx, &req);
    let g = game();
    if hid.is_empty() || txn.is_empty() || !matches!(source.as_str(), "ios" | "android" | "grant") {
        return json_response(json!({"err": 1, "code": "bad_input"}).to_string());
    }
    json_response(ctx.with_tx(|tx| unlock::set(g, &tx.db, &hid, &source, &txn, &iso(now))).to_string())
}

#[handler]
fn unlock_revoke_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, txn) = (query_param(&req, "hid"), query_param(&req, "txn"));
    let g = game();
    json_response(ctx.with_tx(|tx| unlock::revoke(g, &tx.db, &hid, &txn)).to_string())
}

#[handler]
fn rank_rows_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (board, item) = (query_param(&req, "board"), query_param(&req, "item"));
    let now = now_us(ctx, &req);
    let g = game();
    json_response(ctx.with_tx(|tx| rank::rank_rows(g, &tx.db, &board, &item, now)).to_string())
}

#[handler]
fn rank_value_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let g = game();
    json_response(ctx.with_tx(|tx| json!({"value": rank::company_all_value(g, &tx.db, &hid, now)})).to_string())
}

#[handler]
fn public_refs_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hids: Vec<String> = query_param(&req, "hids").split(',').filter(|x| !x.is_empty()).map(|x| x.to_string()).collect();
    json_response(ctx.with_tx(|tx| rank::public_refs(&tx.db, &hids)).to_string())
}

#[handler]
fn country_of_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| json!({"country": tx.db.players().hid().find(&hid).and_then(|p| p.country_code)})).to_string())
}

#[handler]
fn my_invested_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| rank::my_invested(&tx.db, &hid)).to_string())
}

#[handler]
fn lux_rank_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let x = query_param(&req, "x").parse::<f64>().unwrap_or(0.0);
    json_response(ctx.with_tx(|tx| rank::lux_rank(&tx.db, x)).to_string())
}

#[handler]
fn profile_data_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, viewer) = (query_param(&req, "hid"), query_param(&req, "viewer"));
    let now = now_us(ctx, &req);
    let g = game();
    json_response(ctx.with_tx(|tx| rank::profile_data(g, &tx.db, &hid, &viewer, now)).to_string())
}

#[handler]
fn m_expire_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    market_route(ctx, &req, |_g, db, now| { mkt::expire_due(db, now); Ok(json!({"err": 0})) })
}

#[handler]
fn m_history_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::history(db, &hid)))
}

#[handler]
fn m_quote_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (action, item, qty, price) = (p("action"), p("item"), p("qty"), p("price"));
    market_route(ctx, &req, move |g, db, now| mkt::quote(g, db, &action, &item, &qty, &price, now))
}

#[handler]
fn hex_detail_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, idv) = (query_param(&req, "hid"), query_param(&req, "id"));
    let now = now_us(ctx, &req);
    let g = game();
    let out: Value = ctx.with_tx(|tx| {
        let Some(id) = idv.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as u64) else {
            return json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid id"});
        };
        let Some((co, _)) = economy::collect_read(g, &tx.db, &hid, now) else {
            return json!({"err": 1, "code": "no_player"});
        };
        match co.hexes.iter().find(|h| h.id == id && h.op != "campus") {
            Some(h) => json!({"err": 0, "hex": views::hex_detail(g, h, co.sups.iter().find(|s| s.hex_id == Some(id)).map(|s| s.edu), now)}),
            None => json!({"err": 1, "code": "not_found", "key": "hex_not_found", "msg": "Hex not found"}),
        }
    });
    json_response(out.to_string())
}

#[handler]
fn campus_levels_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let g = game();
    json_response(ctx.with_tx(|tx| json!({"err": 0, "level": tx.db.co_state().hid().find(&hid).map(|s| s.campus_level).unwrap_or(0), "levels": g.campus_levels})).to_string())
}

/// the player's activity log (7 days)
#[handler]
fn game_log_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let offset = query_param(&req, "offset").trim().parse::<f64>().ok().map(|x| x as i64).unwrap_or(0).max(0) as usize;
    let kind = query_param(&req, "type");
    let now = now_us(ctx, &req);
    let out: Value = ctx.with_tx(|tx| {
        let cutoff = iso(now - 7 * 86_400_000_000);
        let all: Vec<ProtoLog> = tx.db.proto_log().hid().filter(&hid).collect();
        for r in all.iter().filter(|r| r.created_at.as_str() < cutoff.as_str()) {
            tx.db.proto_log().log_id().delete(&r.log_id);
        }
        let mut rows: Vec<&ProtoLog> = all.iter().filter(|r| r.created_at.as_str() >= cutoff.as_str() && (kind.is_empty() || r.log_type == kind)).collect();
        rows.sort_by(|a, b| b.created_at.cmp(&a.created_at).then(b.log_id.cmp(&a.log_id)));
        let total = rows.len();
        let entries: Vec<Value> = rows.iter().skip(offset).take(100).map(|r| json!({"logID": r.log_id, "type": r.log_type, "data": serde_json::from_str::<Value>(&r.data_json).unwrap_or(json!({})), "ts": r.created_at})).collect();
        json!({"entries": entries, "total": total, "offset": offset})
    });
    json_response(out.to_string())
}

#[handler]
fn set_country_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let code: String = query_param(&req, "code").chars().take(5).collect();
    if code.is_empty() {
        return json_response(json!({"err": 1}).to_string());
    }
    json_response(ctx.with_tx(|tx| {
        match tx.db.players().hid().find(&hid) {
            Some(mut p) => { p.country_code = Some(code.clone()); tx.db.players().hid().update(p); }
            None => {}
        }
        json!({"err": 0})
    }).to_string())
}

/// the company's wake-up now (tests set the time with now=; after an import all companies are scheduled with all=1)
#[handler]
fn sched_check_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let all = query_param(&req, "all") == "1";
    let now = now_us(ctx, &req);
    let g = game();
    json_response(ctx.with_tx(|tx| {
        if all {
            return json!({"scheduled": sched::schedule_all(g, &tx.db, now)});
        }
        sched::notify_check(g, &tx.db, &hid, now);
        json!({"err": 0})
    }).to_string())
}

#[handler]
fn has_player_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| json!({"has": tx.db.players().hid().find(&hid).is_some()})).to_string())
}

#[handler]
fn create_player_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (hid, name, cc, created) = (p("hid"), p("name"), Some(p("country")).filter(|c| !c.is_empty()), p("created_at"));
    let credits = p("credits").parse::<i64>().unwrap_or(0);
    json_response(ctx.with_tx(|tx| account::create_player(&tx.db, &hid, &name, cc.clone(), &created, credits)).to_string())
}

#[handler]
fn rename_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, name, from) = (query_param(&req, "hid"), query_param(&req, "name"), query_param(&req, "from"));
    let cost = query_param(&req, "cost").parse::<i64>().unwrap_or(0);
    let now = now_us(ctx, &req);
    json_response(ctx.with_tx(|tx| {
        if !from.is_empty() { outbox::log_(&tx.db, now, &hid, "rename", json!({"from": from, "to": name, "cost": cost})); }
        account::rename(&tx.db, &hid, &name)
    }).to_string())
}

#[handler]
fn credits_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| account::credits(&tx.db, &hid)).to_string())
}

#[handler]
fn debit_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, kind) = (query_param(&req, "hid"), query_param(&req, "kind"));
    let amount = query_param(&req, "amount").parse::<i64>().unwrap_or(0);
    let now = now_us(ctx, &req);
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| { let v = account::debit_credits(&tx.db, &hid, amount, &kind, now); if v["err"].as_i64().unwrap_or(0) != 0 { Err(v) } else { Ok(v) } });
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn purge_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| account::purge(&tx.db, &hid)).to_string())
}

#[handler]
fn m_rename_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, name) = (query_param(&req, "hid"), query_param(&req, "name"));
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::rename_orders(db, &hid, &name)))
}

#[handler]
fn mod_batch_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let hids: Vec<String> = body_json(req)["hids"].as_array().cloned().unwrap_or_default().iter().filter_map(|h| h.as_str().map(|s| s.to_string())).collect();
    json_response(ctx.with_tx(|tx| modinfo::batch(&tx.db, &hids)).to_string())
}

#[handler]
fn mod_info_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| modinfo::info(&tx.db, &hid)).to_string())
}

#[handler]
fn wipe_game_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| modinfo::wipe_game(&tx.db, &hid)).to_string())
}

#[handler]
fn m_wipe_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let hid = query_param(&req, "hid");
    market_route(ctx, &req, move |_g, db, _now| Ok(modinfo::wipe_orders(db, &hid)))
}

#[handler]
fn m_sales_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let now = now_us(ctx, &req);
    json_response(ctx.with_tx(|tx| market::sales_for_tax(&tx.db, now)).to_string())
}

#[handler]
fn m_set_top_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let now = now_us(ctx, &req);
    let top = query_param(&req, "top").parse::<f64>().unwrap_or(0.0);
    json_response(ctx.with_tx(|tx| market::set_top(&tx.db, now, top)).to_string())
}

#[handler]
fn cloud_truth_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let level = query_param(&req, "level").parse::<usize>().unwrap_or(0).min(5);
    json_response(ctx.with_tx(|tx| wsync::cloud_truth(&tx.db, level)).to_string())
}

#[handler]
fn cloud_reconcile_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let level = query_param(&req, "level").parse::<usize>().unwrap_or(0).min(5);
    let rows = body_json(req);
    json_response(ctx.with_tx(|tx| wsync::cloud_reconcile(&tx.db, level, &rows)).to_string())
}

#[handler]
fn prune_old_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let now = now_us(ctx, &req);
    let limit = query_param(&req, "limit").parse::<usize>().unwrap_or(2000).clamp(1, 20000);
    json_response(ctx.with_tx(|tx| prune::prune_old(&tx.db, now, limit)).to_string())
}

#[handler]
fn m_has_order_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let id = query_param(&req, "order_id");
    json_response(ctx.with_tx(|tx| json!({"has": tx.db.market_orders().id().find(&id).is_some()})).to_string())
}

#[handler]
fn m_order_hids_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    json_response(ctx.with_tx(|tx| {
        let mut h: Vec<String> = tx.db.market_orders().iter().filter(|o| matches!(o.status.as_str(), "open" | "pending" | "editing")).map(|o| o.hid).collect();
        h.sort();
        h.dedup();
        json!({"hids": h})
    }).to_string())
}

#[handler]
fn m_purge_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::purge_company(db, &hid)))
}

#[handler]
fn pending_stale_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let secs = query_param(&req, "secs").parse::<f64>().unwrap_or(90.0);
    let now = now_us(ctx, &req);
    json_response(ctx.with_tx(|tx| wsync::pending_stale(&tx.db, secs, now)).to_string())
}

/// does the company still have this hex (the sweeper of stale claims asks); a hex that exists is told to the relay (touch)
#[handler]
fn hex_exists_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, id) = (query_param(&req, "hid"), query_param(&req, "id").parse::<u64>().unwrap_or(0));
    json_response(ctx.with_tx(|tx| {
        let has = hexstore::owned_by(&tx.db, &hid, id);
        if has {
            touch(&tx.db, &hid);
        }
        json!({"has": has})
    }).to_string())
}

#[handler]
fn see_country_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, cc) = (query_param(&req, "hid"), query_param(&req, "cc"));
    json_response(ctx.with_tx(|tx| {
        let has_campus_cc = tx.db.co_state().hid().find(&hid).map(|s| s.campus_cc.is_some()).unwrap_or(false);
        if !has_campus_cc {
            if let Some(mut p) = tx.db.players().hid().find(&hid) {
                if p.country_code.as_deref().unwrap_or("") != cc {
                    p.country_code = Some(cc.clone());
                    tx.db.players().hid().update(p);
                }
            }
        }
        json!({"err": 0})
    }).to_string())
}

fn has_key(req: &Request, k: &str) -> bool {
    let want = format!("{}=", k);
    req.uri().query().unwrap_or("").split('&').any(|kv| kv.starts_with(&want))
}

#[handler]
fn notify_prefs_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| notif::get_prefs(&tx.db, &hid)).to_string())
}

#[handler]
fn notify_set_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let (hid, kind) = (query_param(&req, "hid"), query_param(&req, "kind"));
    let enabled = if has_key(&req, "enabled") { query_param(&req, "enabled") } else { "1".to_string() };
    let max = if has_key(&req, "maxPerDay") { Some(query_param(&req, "maxPerDay")) } else { None };
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| notif::set_pref(&tx.db, &hid, &kind, &enabled, max.as_deref()));
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn notify_storage_high_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let (hid, pct) = (query_param(&req, "hid"), query_param(&req, "percent"));
    let now = now_us(ctx, &req);
    let g = game();
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| { let v = notif::set_storage_high(&tx.db, &hid, &pct)?; sched::reschedule(g, &tx.db, &hid, now, true); Ok(v) });
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn push_register_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let p = |k: &str| query_param(&req, k);
    let (hid, token, platform, text) = (p("hid"), p("token"), p("platform"), p("text"));
    let now = now_us(ctx, &req);
    json_response(ctx.with_tx(|tx| { notif::register_token(&tx.db, now, &hid, token.trim(), &platform, &text); json!({"err": 0}) }).to_string())
}

#[handler]
fn tokens_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| notif::tokens(&tx.db, &hid)).to_string())
}

#[handler]
fn drop_token_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let (hid, token) = (query_param(&req, "hid"), query_param(&req, "token"));
    json_response(ctx.with_tx(|tx| { notif::drop_token(&tx.db, &hid, &token); json!({"err": 0}) }).to_string())
}

#[handler]
fn inbox_since_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let (hid, after) = (query_param(&req, "hid"), query_param(&req, "after").parse::<i64>().unwrap_or(-1));
    json_response(ctx.with_tx(|tx| notif::inbox_since(&tx.db, &hid, after)).to_string())
}

#[handler]
fn push_list_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let limit = query_param(&req, "limit").parse::<usize>().unwrap_or(100);
    json_response(ctx.with_tx(|tx| notif::push_list(&tx.db, limit)).to_string())
}

#[handler]
fn push_ack_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let upto = query_param(&req, "upto").parse::<u64>().unwrap_or(0);
    json_response(ctx.with_tx(|tx| { notif::push_ack(&tx.db, upto); json!({"err": 0}) }).to_string())
}

#[handler]
fn render_test_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let (lang, key) = (query_param(&req, "lang"), query_param(&req, "key"));
    let params: Value = serde_json::from_str(&query_param(&req, "params")).unwrap_or(json!({}));
    let _ = ctx;
    json_response(json!({"text": notif::render(&lang, &key, &params), "langs": notif::languages()}).to_string())
}

#[handler]
fn identity_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) { return r; }
    let now = now_us(ctx, &req);
    let body = body_json(req);
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| { let v = identity::run(&tx.db, now, &body); if v["err"].as_i64().unwrap_or(0) != 0 { Err(v) } else { Ok(v) } });
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn tutorial_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (seen, at) = (query_param(&req, "seen"), query_param(&req, "at"));
    write_route(ctx, &req, move |g, db, hid, now| hexes::tutorial_save(g, db, hid, &seen, &at, now))
}

#[handler]
fn survey_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (lat, lng, radius) = (query_param(&req, "lat"), query_param(&req, "lng"), query_param(&req, "radius"));
    write_route(ctx, &req, move |g, db, hid, now| hexes::survey(g, db, hid, &lat, &lng, &radius, now))
}

/// hex/build: with hex_id=0 the checks before the overlap check, with an id the whole build
#[handler]
fn hex_build_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let args = (|| -> Result<hexes::BuildArgs, Value> {
        let (lat, lng) = (hexes::float_arg(Some(&p("lat")), "lat", None, -90.0, 90.0)?, hexes::float_arg(Some(&p("lng")), "lng", None, -180.0, 180.0)?);
        let (plat, plng) = (hexes::float_arg(Some(&p("plat")), "plat", None, -90.0, 90.0)?, hexes::float_arg(Some(&p("plng")), "plng", None, -180.0, 180.0)?);
        Ok(hexes::BuildArgs { lat, lng, plat, plng, op: p("op").trim().to_string(), item: p("item").trim().to_string(), q: p("q").parse().unwrap_or(0), hex_id: p("hex_id").parse().unwrap_or(0) })
    })();
    match args {
        Err(e) => json_response(e.to_string()),
        Ok(a) => write_route(ctx, &req, move |g, db, hid, now| hexes::hex_build(g, db, hid, &a, now)),
    }
}

#[handler]
fn hex_renew_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let ids = query_param(&req, "ids");
    write_route(ctx, &req, move |g, db, hid, now| hexes::hex_renew(g, db, hid, &ids, now))
}

#[handler]
fn hex_switch_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (id, item) = (query_param(&req, "id"), query_param(&req, "item"));
    let q = query_param(&req, "q").parse().unwrap_or(0);
    write_route(ctx, &req, move |g, db, hid, now| hexes::hex_switch(g, db, hid, &id, &item, q, now))
}

#[handler]
fn hex_cancel_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let ids = query_param(&req, "ids");
    write_route(ctx, &req, move |g, db, hid, now| hexes::hex_cancel(g, db, hid, &ids, now))
}

#[handler]
fn hex_info_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let terrain: Value = serde_json::from_str(&query_param(&req, "terrain")).unwrap_or(Value::Null);
    let g = game();
    json_response(ctx.with_tx(|tx| hexes::hex_info(g, &tx.db, &hid, &terrain)).to_string())
}

#[handler]
fn survey_row_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| hexes::survey_row(&tx.db, &hid)).to_string())
}

#[handler]
fn hex_pos_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let id = query_param(&req, "id").parse::<u64>().unwrap_or(0);
    json_response(ctx.with_tx(|tx| hexes::hex_pos(&tx.db, &hid, id)).to_string())
}

#[handler]
fn map_snapshot_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| hexes::map_snapshot(&tx.db, &hid)).to_string())
}

#[handler]
fn outbox_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let since = query_param(&req, "since").parse::<u64>().unwrap_or(0);
    let limit = query_param(&req, "limit").parse::<usize>().unwrap_or(500);
    json_response(ctx.with_tx(|tx| hexes::outbox_since(&tx.db, since, limit)).to_string())
}

// ---- world database routes (the gateway and its relay call these) ----

#[handler]
fn claim_hex_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (hid, op) = (p("hid"), p("op"));
    let (lat, lng) = (p("lat").parse::<f64>().unwrap_or(0.0), p("lng").parse::<f64>().unwrap_or(0.0));
    let others: Value = serde_json::from_str(&p("others")).unwrap_or(Value::Null);
    let now = now_us(ctx, &req);
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| wsync::claim_hex(&tx.db, &hid, lat, lng, &op, &others, now));
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn release_hex_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let id = query_param(&req, "id").parse::<u64>().unwrap_or(0);
    json_response(ctx.with_tx(|tx| { wsync::release_hex(&tx.db, id); json!({"err": 0}) }).to_string())
}

#[handler]
fn nearby_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (lat, lng) = (query_param(&req, "lat").parse::<f64>().unwrap_or(0.0), query_param(&req, "lng").parse::<f64>().unwrap_or(0.0));
    let m = query_param(&req, "m").parse::<f64>().unwrap_or(60.0);
    json_response(ctx.with_tx(|tx| wsync::near_json(&wsync::nearby_m(&tx.db, lat, lng, m))).to_string())
}

#[handler]
fn replace_company_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let now = now_us(ctx, &req);
    let doc: Value = serde_json::from_str(&req.into_body().into_string_lossy()).unwrap_or(Value::Null);
    json_response(ctx.with_tx(|tx| wsync::replace_company(&tx.db, &doc, now)).to_string())
}

#[handler]
fn cloud_apply_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let rows: Value = serde_json::from_str(&req.into_body().into_string_lossy()).unwrap_or(Value::Null);
    json_response(ctx.with_tx(|tx| { wsync::cloud_apply(&tx.db, &rows); json!({"err": 0}) }).to_string())
}

/// the relay's position in this shard's outbox (and the world mask of a company)
#[handler]
fn relay_cursor_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let set = query_param(&req, "set");
    json_response(ctx.with_tx(|tx| {
        let db = &tx.db;
        if let Ok(v) = set.parse::<u64>() {
            match db.id_seq().name().find(&"relay_cursor".to_string()) {
                Some(mut r) => { r.next = v; db.id_seq().name().update(r); }
                None => { db.id_seq().insert(IdSeq { name: "relay_cursor".to_string(), next: v }); }
            }
        }
        json!({"cursor": db.id_seq().name().find(&"relay_cursor".to_string()).map(|r| r.next).unwrap_or(0)})
    }).to_string())
}

#[handler]
fn outbox_mask_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, mask) = (query_param(&req, "hid"), query_param(&req, "mask").parse::<u32>().unwrap_or(0));
    json_response(ctx.with_tx(|tx| {
        match tx.db.outbox_dirty().hid().find(&hid) { Some(mut r) => { r.mask = mask; tx.db.outbox_dirty().hid().update(r); } None => { tx.db.outbox_dirty().insert(OutboxDirty { hid: hid.clone(), seq: 0, mask }); } }
        json!({"err": 0})
    }).to_string())
}

#[handler]
fn hex_owner_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let id = query_param(&req, "id").parse::<u64>().unwrap_or(0);
    json_response(ctx.with_tx(|tx| match hexstore::w_find(&tx.db, id) {
        Some(h) => json!({"hid": h.hid, "op": h.op}),
        None => Value::Null,
    }).to_string())
}

#[handler]
fn company_name_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    json_response(ctx.with_tx(|tx| json!({"name": tx.db.players().hid().find(&hid).map(|p| p.company_name)})).to_string())
}


// ---- the market database and the shard side of the market (the gateway runs the sagas) ----

fn market_route(ctx: &mut HandlerContext, req: &Request, f: impl Fn(&game::Game, &spacetimedb::Local, i64) -> Result<Value, Value>) -> Response {
    let now = now_us(ctx, req);
    let g = game();
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| f(g, &tx.db, now));
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

fn body_json(req: Request) -> Value {
    serde_json::from_str(&req.into_body().into_string_lossy()).unwrap_or(Value::Null)
}

fn ids_param(req: &Request, k: &str) -> Vec<String> {
    query_param(req, k).split(',').filter(|x| !x.is_empty()).map(|x| x.to_string()).collect()
}

#[handler]
fn m_order_args_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let side = if req.uri().query().unwrap_or("").split('&').any(|kv| kv.starts_with("side=")) { Some(p("side")) } else { None };
    let (kind, item, qty, price) = (p("kind"), p("item"), p("qty"), p("price"));
    market_route(ctx, &req, move |g, _db, _now| mkt::order_args(g, &kind, side.as_deref(), &item, &qty, &price))
}

#[handler]
fn m_place_pre_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (hid, name, item, oid) = (p("hid"), p("name"), p("item"), p("order_id"));
    let (qty, price) = (p("qty").parse::<i64>().unwrap_or(0), p("price").parse::<f64>().unwrap_or(0.0));
    market_route(ctx, &req, move |g, db, now| mkt::place_precheck(g, db, &hid, &name, &item, qty, price, &oid, now))
}

#[handler]
fn m_place_activate_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (oid, escrow) = (query_param(&req, "order_id"), query_param(&req, "escrow").parse::<i64>().unwrap_or(0));
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::place_activate(db, &oid, escrow)))
}

#[handler]
fn m_place_drop_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let oid = query_param(&req, "order_id");
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::place_drop(db, &oid)))
}

#[handler]
fn m_edit_lock_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, oid, price) = (query_param(&req, "hid"), query_param(&req, "order_id"), query_param(&req, "price").parse::<f64>().unwrap_or(0.0));
    market_route(ctx, &req, move |g, db, now| mkt::edit_lock(g, db, &hid, &oid, price, now))
}

#[handler]
fn m_edit_commit_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (oid, price, qty, escrow) = (p("order_id"), p("price").parse::<f64>().unwrap_or(0.0), p("qty").parse::<i64>().unwrap_or(0), p("escrow").parse::<i64>().unwrap_or(0));
    market_route(ctx, &req, move |_g, db, now| Ok(mkt::edit_commit(db, &oid, price, qty, escrow, now)))
}

#[handler]
fn m_edit_abort_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let oid = query_param(&req, "order_id");
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::edit_abort(db, &oid)))
}

#[handler]
fn m_cancel_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, oid) = (query_param(&req, "hid"), query_param(&req, "order_id"));
    market_route(ctx, &req, move |_g, db, _now| mkt::cancel(db, &hid, &oid))
}

#[handler]
fn m_take_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, oid, qty) = (query_param(&req, "hid"), query_param(&req, "order_id"), query_param(&req, "qty"));
    market_route(ctx, &req, move |g, db, now| {
        let q = qty.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64).ok_or_else(|| json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid qty"}))?;
        if q < 0 || q > 1_000_000_000_000 {
            return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "qty out of range"}));
        }
        mkt::take(g, db, &hid, &oid, q, now)
    })
}

#[handler]
fn m_sell_match_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (hid, item, minp, left) = (p("hid"), p("item"), p("min_price").parse::<f64>().unwrap_or(0.0), p("left").parse::<f64>().unwrap_or(0.0));
    market_route(ctx, &req, move |g, db, now| Ok(mkt::sell_match(g, db, &hid, &item, minp, left, now)))
}

#[handler]
fn m_confirm_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let ids = ids_param(&req, "ids");
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::fills_confirm(db, &ids)))
}

#[handler]
fn m_cancel_fills_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let ids = ids_param(&req, "ids");
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::fills_cancel(db, &ids)))
}

#[handler]
fn m_deliveries_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let limit = query_param(&req, "limit").parse::<usize>().unwrap_or(200);
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::deliveries_ready(db, limit)))
}

#[handler]
fn m_delivery_done_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let id = query_param(&req, "id").parse::<u64>().unwrap_or(0);
    market_route(ctx, &req, move |_g, db, _now| Ok(mkt::delivery_done(db, id)))
}

#[handler]
fn m_stuck_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    market_route(ctx, &req, |_g, db, now| Ok(mkt::stuck_fills(db, now)))
}

#[handler]
fn m_tax_rate_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let item = query_param(&req, "item");
    market_route(ctx, &req, move |g, db, now| Ok(mkt::tax_rate_route(g, db, &item, now)))
}

#[handler]
fn m_record_trade_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let now = now_us(ctx, &req);
    let key = query_param(&req, "key");
    let t = body_json(req);
    json_response(ctx.with_tx(|tx| mkt::record_trade(&tx.db, &key, &t, now)).to_string())
}

#[handler]
fn once_begin_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, scope, rid) = (query_param(&req, "hid"), query_param(&req, "scope"), query_param(&req, "rid"));
    let now = now_us(ctx, &req);
    json_response(ctx.with_tx(|tx| mwrites::once_begin(&tx.db, &scope, &hid, &rid, now)).to_string())
}

#[handler]
fn once_finish_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, scope, rid) = (query_param(&req, "hid"), query_param(&req, "scope"), query_param(&req, "rid"));
    let now = now_us(ctx, &req);
    let body = body_json(req);
    json_response(ctx.with_tx(|tx| mwrites::once_finish(&tx.db, &scope, &hid, &rid, &body["answer"], &body["events"], now)).to_string())
}

#[handler]
fn once_clear_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let (hid, scope, rid) = (query_param(&req, "hid"), query_param(&req, "scope"), query_param(&req, "rid"));
    json_response(ctx.with_tx(|tx| mwrites::once_clear(&tx.db, &scope, &hid, &rid)).to_string())
}

#[handler]
fn order_hold_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (item, qty, price, held) = (p("item"), p("qty").parse::<i64>().unwrap_or(0), p("price").parse::<f64>().unwrap_or(0.0), p("held").parse::<f64>().unwrap_or(0.0));
    write_route(ctx, &req, move |g, db, hid, now| mwrites::order_hold(g, db, hid, &item, qty, price, held, now))
}

#[handler]
fn order_rehold_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (item, qty, price, held, old) = (p("item"), p("qty").parse::<i64>().unwrap_or(0), p("price").parse::<f64>().unwrap_or(0.0), p("held").parse::<f64>().unwrap_or(0.0), p("old_escrow").parse::<f64>().unwrap_or(0.0));
    write_route(ctx, &req, move |g, db, hid, now| mwrites::order_rehold(g, db, hid, &item, qty, price, held, old, now))
}

#[handler]
fn take_commit_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let hid = query_param(&req, "hid");
    let now = now_us(ctx, &req);
    let f = body_json(req);
    let g = game();
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| mwrites::take_commit(g, &tx.db, &hid, &f, now));
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn sell_begin_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (item, qty, minp) = (p("item"), p("qty"), p("min_price"));
    write_route(ctx, &req, move |g, db, hid, now| mwrites::sell_begin(g, db, hid, &item, &qty, &minp, now))
}

#[handler]
fn sell_commit_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (hid, item) = (p("hid"), p("item"));
    let (qty, minp, left, rate) = (p("qty").parse::<f64>().unwrap_or(0.0), p("min_price").parse::<f64>().unwrap_or(0.0), p("left").parse::<f64>().unwrap_or(0.0), p("rate").parse::<f64>().unwrap_or(0.0));
    let now = now_us(ctx, &req);
    let fills = body_json(req);
    let g = game();
    let r: Result<Value, Value> = ctx.try_with_tx(|tx| mwrites::sell_commit(g, &tx.db, &hid, &item, qty, minp, &fills, left, rate, now));
    json_response(match r { Ok(v) => v, Err(e) => e }.to_string())
}

#[handler]
fn system_trade_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let p = |k: &str| query_param(&req, k);
    let (side, item, qty, fit, rate) = (p("side"), p("item"), p("qty").parse::<i64>().unwrap_or(0), p("fit") == "1", p("rate").parse::<f64>().unwrap_or(0.0));
    write_route(ctx, &req, move |g, db, hid, now| mwrites::system_trade(g, db, hid, &side, &item, qty, fit, rate, now))
}

#[handler]
fn apply_delivery_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let now = now_us(ctx, &req);
    let b = body_json(req);
    let g = game();
    json_response(ctx.with_tx(|tx| mwrites::apply_delivery(g, &tx.db, b["id"].as_str().unwrap_or(""), b["hid"].as_str().unwrap_or(""), b["kind"].as_str().unwrap_or(""), &b["data"], now)).to_string())
}

#[handler]
fn fill_applied_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let id = query_param(&req, "fill_id");
    json_response(ctx.with_tx(|tx| mwrites::fill_applied(&tx.db, &id)).to_string())
}

#[handler]
fn market_msgs_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let limit = query_param(&req, "limit").parse::<usize>().unwrap_or(200);
    json_response(ctx.with_tx(|tx| mwrites::market_msgs_list(&tx.db, limit)).to_string())
}

#[handler]
fn market_msgs_ack_route(ctx: &mut HandlerContext, req: Request) -> Response {
    if let Some(r) = guard(ctx, &req) {
        return r;
    }
    let upto = query_param(&req, "upto").parse::<u64>().unwrap_or(0);
    json_response(ctx.with_tx(|tx| { mwrites::market_msgs_ack(&tx.db, upto); json!({"err": 0}) }).to_string())
}

#[router]
fn router() -> Router {
    Router::new().get("/catalog", catalog).get("/me", me).get("/state", state).get("/plants", plants_route).get("/map", map_route)
        .get("/supervisors", supervisors_route)
        .get("/streak", streak_route)
        .get("/hex_list", hex_list_route)
        .get("/achievements", achievements_route)
        .get("/market_overview", market_overview_route)
        .get("/market_book", market_book_route)
        .get("/market_mine", market_mine_route)
        .get("/market_prices", market_prices_route)
        .get("/sell_quote", sell_quote_route)
        .get("/stock", stock_route)
        .post("/storage_upgrade", storage_upgrade_route)
        .post("/campus_upgrade", campus_upgrade_route)
        .post("/supplies_give", supplies_give_route)
        .post("/supervisors_assign", supervisors_assign_route)
        .post("/supervisors_unassign", supervisors_unassign_route)
        .post("/education_start", education_start_route)
        .post("/education_cancel", education_cancel_route)
        .post("/plants_write", plants_write_route)
        .post("/tutorial", tutorial_route)
        .post("/id", identity_route)
        .post("/notify_prefs", notify_prefs_route)
        .post("/notify_set", notify_set_route)
        .post("/notify_storage_high", notify_storage_high_route)
        .post("/push_register", push_register_route)
        .get("/tokens", tokens_route)
        .post("/drop_token", drop_token_route)
        .get("/inbox_since", inbox_since_route)
        .get("/push_list", push_list_route)
        .post("/push_ack", push_ack_route)
        .get("/render_test", render_test_route)
        .post("/see_country", see_country_route)
        .get("/pending_stale", pending_stale_route)
        .post("/hex_exists", hex_exists_route)
        .get("/has_player", has_player_route)
        .post("/create_player", create_player_route)
        .post("/rename", rename_route)
        .get("/credits", credits_route)
        .post("/debit", debit_route)
        .post("/purge", purge_route)
        .post("/m_rename", m_rename_route)
        .post("/m_purge", m_purge_route)
        .get("/m_order_hids", m_order_hids_route)
        .get("/m_has_order", m_has_order_route)
        .post("/prune_old", prune_old_route)
        .post("/cloud_truth", cloud_truth_route)
        .post("/cloud_reconcile", cloud_reconcile_route)
        .post("/m_sales", m_sales_route)
        .post("/m_set_top", m_set_top_route)
        .post("/mod_batch", mod_batch_route)
        .get("/mod_info", mod_info_route)
        .post("/wipe_game", wipe_game_route)
        .post("/m_wipe", m_wipe_route)
        .post("/sched_check", sched_check_route)
        .post("/m_history", m_history_route)
        .post("/m_expire", m_expire_route)
        .post("/m_quote", m_quote_route)
        .post("/hex_detail", hex_detail_route)
        .post("/campus_levels", campus_levels_route)
        .post("/game_log", game_log_route)
        .post("/set_country", set_country_route)
        .get("/my_invested", my_invested_route)
        .get("/country_of", country_of_route)
        .get("/lux_rank", lux_rank_route)
        .post("/profile_data", profile_data_route)
        .get("/ach_codes", ach_codes_route)
        .get("/hid_of_pid", hid_of_pid_route)
        .post("/ach_seen", ach_seen_route)
        .get("/rank_rows", rank_rows_route)
        .get("/unlock_info", unlock_info_route)
        .post("/unlock_set", unlock_set_route)
        .post("/unlock_revoke", unlock_revoke_route)
        .get("/rank_value", rank_value_route)
        .post("/public_refs", public_refs_route)
        .post("/quests", quests_route)
        .post("/quests_deliver", quests_deliver_route)
        .post("/quests_claim", quests_claim_route)
        .post("/darkmatter", darkmatter_route)
        .post("/darkmatter_invest", darkmatter_invest_route)
        .post("/luxury", luxury_route)
        .get("/luxury_top", luxury_top_route)
        .post("/education_order", education_order_route)
        .post("/campus_place", campus_place_route)
        .post("/campus_move", campus_move_route)
        .post("/campus_visit", campus_visit_route)
        .post("/campus_move_cancel", campus_move_cancel_route)
        .post("/claim_compound", claim_compound_route)
        .post("/release_compound", release_compound_route)
        .post("/streak_claim", streak_claim_route)
        .post("/survey", survey_route)
        .post("/hex_build", hex_build_route)
        .post("/hex_renew", hex_renew_route)
        .post("/hex_switch", hex_switch_route)
        .post("/hex_cancel", hex_cancel_route)
        .get("/hex_info", hex_info_route)
        .get("/survey_row", survey_row_route)
        .get("/hex_pos", hex_pos_route)
        .get("/map_snapshot", map_snapshot_route)
        .get("/outbox", outbox_route)
        .post("/claim_hex", claim_hex_route)
        .post("/release_hex", release_hex_route)
        .get("/nearby", nearby_route)
        .post("/replace_company", replace_company_route)
        .post("/cloud_apply", cloud_apply_route)
        .post("/relay_cursor", relay_cursor_route)
        .post("/outbox_mask", outbox_mask_route)
        .get("/hex_owner", hex_owner_route)
        .get("/company_name", company_name_route)
        .post("/m_order_args", m_order_args_route)
        .post("/m_place_pre", m_place_pre_route)
        .post("/m_place_activate", m_place_activate_route)
        .post("/m_place_drop", m_place_drop_route)
        .post("/m_edit_lock", m_edit_lock_route)
        .post("/m_edit_commit", m_edit_commit_route)
        .post("/m_edit_abort", m_edit_abort_route)
        .post("/m_cancel", m_cancel_route)
        .post("/m_take", m_take_route)
        .post("/m_sell_match", m_sell_match_route)
        .post("/m_confirm", m_confirm_route)
        .post("/m_cancel_fills", m_cancel_fills_route)
        .get("/m_deliveries", m_deliveries_route)
        .post("/m_delivery_done", m_delivery_done_route)
        .get("/m_stuck_fills", m_stuck_route)
        .post("/m_tax_rate", m_tax_rate_route)
        .post("/m_record_trade", m_record_trade_route)
        .post("/once_begin", once_begin_route)
        .post("/once_finish", once_finish_route)
        .post("/once_clear", once_clear_route)
        .post("/order_hold", order_hold_route)
        .post("/order_rehold", order_rehold_route)
        .post("/take_commit", take_commit_route)
        .post("/sell_begin", sell_begin_route)
        .post("/sell_commit", sell_commit_route)
        .post("/system_trade", system_trade_route)
        .post("/apply_delivery", apply_delivery_route)
        .get("/fill_applied", fill_applied_route)
        .get("/market_msgs", market_msgs_route)
        .post("/market_msgs_ack", market_msgs_ack_route)
}
