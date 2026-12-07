//! The write side of a company: credits (ledger), events, and the simple single-player actions (storage upgrade, Campus upgrade,
//! staff supplies). A request that fails is rolled back completely: the handlers use try_with_tx and return the error answer.
use crate::ach::*;
use crate::economy::*;
use crate::game::*;
use crate::outbox::*;
use crate::tables::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

#[spacetimedb::table(accessor = ledger, public)]
#[derive(Clone)]
pub struct Ledger {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub ts: String,
    pub kind: String,
    pub credits: i64,
    pub item: Option<String>,
    pub qty: f64,
    pub ref_: Option<String>,
}

#[spacetimedb::table(accessor = game_events, public)]
#[derive(Clone)]
pub struct GameEvents {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub ts: String,
    #[index(btree)]
    pub hid: String,
    pub etype: String,
    pub public: bool,
    pub data: String,
    pub dedup: String,
}

/// which shard this database is (set once after it is published): new ids carry it, so no two shards ever make the same id
#[spacetimedb::table(accessor = shard_info, public)]
#[derive(Clone)]
pub struct ShardInfo {
    #[primary_key]
    pub k: u8,
    pub no: u64,
}

#[spacetimedb::table(accessor = id_seq, public)]
#[derive(Clone)]
pub struct IdSeq {
    #[primary_key]
    pub name: String,
    pub next: u64,
}

/// a globally unique id for a hex or a supervisor: 2^40 + counter * 256 + shard number (ids imported from the Python server are
/// below 2^40, so they can never collide)
pub fn next_id(db: &Local, name: &str) -> u64 {
    let shard = db.shard_info().k().find(&0).map(|s| s.no).unwrap_or(255);
    let n = match db.id_seq().name().find(&name.to_string()) {
        Some(mut r) => {
            let n = r.next;
            r.next += 1;
            db.id_seq().name().update(r);
            n
        }
        None => {
            db.id_seq().insert(IdSeq { name: name.to_string(), next: 1 });
            0
        }
    };
    (1u64 << 40) + n * 256 + shard
}

/// ids of hexes made by a player shard (a Campus move): 2^41 + counter * 256 + shard (world shards use 2^40)
pub fn next_hex_id_p(db: &Local) -> u64 {
    let shard = db.shard_info().k().find(&0).map(|s| s.no).unwrap_or(255);
    let n = match db.id_seq().name().find(&"hexp".to_string()) {
        Some(mut r) => {
            let n = r.next;
            r.next += 1;
            db.id_seq().name().update(r);
            n
        }
        None => {
            db.id_seq().insert(IdSeq { name: "hexp".to_string(), next: 1 });
            0
        }
    };
    (1u64 << 41) + n * 256 + shard
}

/// the answer of a refusal (GameError.resp() of the Python server)
pub fn err(code: &str, msg: &str, key: &str, params: Value) -> Value {
    let mut v = json!({"err": 1, "code": code, "key": key, "msg": msg});
    if params.as_object().map(|o| !o.is_empty()).unwrap_or(false) {
        v["params"] = params;
    }
    v
}

pub fn thousands(n: i64) -> String {
    let s = n.abs().to_string();
    let mut out = String::new();
    for (i, c) in s.chars().rev().enumerate() {
        if i > 0 && i % 3 == 0 {
            out.push(',');
        }
        out.push(c);
    }
    let mut r: String = out.chars().rev().collect();
    if n < 0 {
        r.insert(0, '-');
    }
    r
}

pub fn emit(db: &Local, now: i64, etype: &str, hid: &str, data: Value, public: bool) {
    db.game_events().insert(GameEvents { id: 0, ts: iso(now), hid: hid.to_string(), etype: etype.to_string(), public, data: data.to_string(), dedup: String::new() });
}

/// take credits (never below zero) and write the ledger line
pub fn debit(db: &Local, now: i64, hid: &str, amount: i64, kind: &str) -> Result<(), Value> {
    if amount == 0 {
        return Ok(());
    }
    let Some(mut p) = db.players().hid().find(&hid.to_string()) else {
        return Err(err("no_player", "Player not found", "player_not_found", json!({})));
    };
    if p.credits < amount {
        return Err(err("insufficient_credits", "Not enough credits", "not_enough_credits", json!({})));
    }
    p.credits -= amount;
    db.players().hid().update(p);
    db.ledger().insert(Ledger { id: 0, hid: hid.to_string(), ts: iso(now), kind: kind.to_string(), credits: -amount, item: None, qty: 0.0, ref_: None });
    Ok(())
}

/// credits for a permanent sink, and its XP
pub fn pay(g: &Game, db: &Local, now: i64, hid: &str, amount: i64, what: &str) -> Result<(), Value> {
    let credits = db.players().hid().find(&hid.to_string()).map(|p| p.credits).unwrap_or(0);
    if credits < amount {
        return Err(err("credits", &format!("Not enough credits (needs {})", thousands(amount)), "not_enough_credits_needs", json!({"needs": thousands(amount)})));
    }
    debit(db, now, hid, amount, what)?;
    add_xp(db, hid, amount as f64 * g.xp_per_credit.get(what).copied().unwrap_or(0.0));
    Ok(())
}

/// credits in (a refund), with the ledger line
pub fn credit(db: &Local, now: i64, hid: &str, amount: i64, kind: &str) {
    if let Some(mut p) = db.players().hid().find(&hid.to_string()) {
        p.credits += amount;
        db.players().hid().update(p);
        db.ledger().insert(Ledger { id: 0, hid: hid.to_string(), ts: iso(now), kind: kind.to_string(), credits: amount, item: None, qty: 0.0, ref_: None });
    }
}

pub fn add_xp(db: &Local, hid: &str, xp: f64) {
    if let Some(mut p) = db.players().hid().find(&hid.to_string()) {
        p.xp += xp;
        db.players().hid().update(p);
        touch(db, hid);
    }
}

fn take(co: &mut Co, item: &str, qty: f64) -> Result<(), Value> {
    let have = co.stock.iter().find(|r| r.item == item).map(|r| r.qty).unwrap_or(0.0);
    if have + 1e-9 < qty {
        return Err(err("stock", &format!("Not enough {}", game().names.get(item).map(|n| n.to_lowercase()).unwrap_or(item.to_string())), "not_enough_item", json!({"item": item})));
    }
    if let Some(r) = co.stock.iter_mut().find(|r| r.item == item) {
        r.qty = (r.qty - qty).max(0.0);
    }
    Ok(())
}

pub fn ensure_supervisors(g: &Game, db: &Local, hid: &str, level: i64) {
    let have = db.co_supervisors().hid().filter(&hid.to_string()).count() as i64;
    for _ in 0..(level * g.supervisors_per_level - have).max(0) {
        let id = next_id(db, "supervisor");
        db.co_supervisors().insert(CoSupervisors { id, hid: hid.to_string(), edu: 0, hex_id: None });
    }
}

/// a collect that a write starts with: what was made until now is settled and saved (it keeps the old bonus); the company is
/// loaded again so the write works on what is stored. A finished Campus move is not ported yet.
pub fn collected(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Co, Value> {
    ensure_state(db, hid, now);
    let Some(mut co) = load(db, hid) else {
        return Err(err("no_player", "Player not found", "player_not_found", json!({})));
    };
    collect(g, &mut co, now, true);
    save(db, &co);
    let fresh = load(db, hid);
    if let Some(f) = &fresh {
        crate::sched::storage_notices(g, db, f, now);
    }
    fresh.ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))
}

pub fn storage_upgrade(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let lv = co.st.storage_level;
    pay(g, db, now, hid, g.storage_upgrade_cost.get(&lv).copied().unwrap_or(0.0) as i64, "storage")?;
    co.st.storage_level = lv + 1;
    save(db, &co);
    log_(db, now, hid, "storage_upgrade", json!({"level": lv + 1, "cost": g.storage_upgrade_cost.get(&lv).copied().unwrap_or(0.0) as i64}));
    Ok(json!({"err": 0, "level": lv + 1, "capacity": g.storage_capacity.get(&(lv + 1)).copied().unwrap_or(0.0)}))
}

pub fn campus_upgrade(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let lv = co.st.campus_level;
    if lv == 0 {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    }
    if lv >= g.campus_max {
        return Err(err("max", "Your Campus is at the highest level", "your_campus_is_at_the_highest_level", json!({})));
    }
    // the free game stops at Campus level 5 (owner 2026-12-07); the full game unlock opens all 50
    if lv >= crate::unlock::FREE_LEVELS && !crate::unlock::unlocked(db, hid) {
        return Err(err("free_campus_limit", &format!("The free game goes up to Campus level {}. Unlock the full game for all {} levels.", crate::unlock::FREE_LEVELS, g.campus_max),
                       "free_campus_limit", json!({"level": crate::unlock::FREE_LEVELS, "max": g.campus_max})));
    }
    let need = g.campus_upgrade.get(&lv).cloned().unwrap_or(Value::Null);
    let need_storage = need["storage"].as_i64().unwrap_or(1);
    if co.st.storage_level < need_storage {
        return Err(err("storage", &format!("Needs Central Storage level {}", need_storage), "needs_storage_level", json!({"level": need_storage})));
    }
    let materials: Vec<(String, f64)> = need["materials"].as_object().map(|m| m.iter().map(|(k, v)| (k.clone(), v.as_f64().unwrap_or(0.0))).collect()).unwrap_or_default();
    let mut missing = vec![];
    for (item, q) in &materials {
        let have = co.stock.iter().find(|r| &r.item == item).map(|r| r.qty).unwrap_or(0.0);
        if have + 1e-9 < *q {
            missing.push(format!("{} {}", thousands(*q as i64 - have.trunc() as i64), g.names[item].to_lowercase()));
        }
    }
    if !missing.is_empty() {
        let list = missing.join(", ");
        return Err(err("materials", &format!("Missing: {}", list), "materials_missing", json!({"items": list})));
    }
    pay(g, db, now, hid, need["credits"].as_f64().unwrap_or(0.0) as i64, "campus")?;
    let mut mat_value = 0.0;
    for (item, q) in &materials {
        take(&mut co, item, *q)?;
        mat_value += price(g, item) * q;
    }
    add_xp(db, hid, mat_value * g.xp_per_credit.get("campus").copied().unwrap_or(1.0));
    co.st.campus_level = lv + 1;
    save(db, &co);
    ensure_supervisors(g, db, hid, lv + 1);
    touch(db, hid);
    log_(db, now, hid, "campus_upgrade", json!({"level": lv + 1, "cost": need["credits"].as_f64().unwrap_or(0.0) as i64}));
    let stage = g.stages.iter().filter(|s| lv + 1 >= s.0).last().map(|s| s.1.clone()).unwrap_or_default();
    Ok(json!({"err": 0, "level": lv + 1, "stage": stage, "supervisors": (lv + 1) * g.supervisors_per_level}))
}

pub fn supplies_give(g: &Game, db: &Local, hid: &str, need_key: &str, item: &str, qty: i64, now: i64) -> Result<Value, Value> {
    let Some(need) = g.needs.iter().find(|n| n.key == need_key) else {
        return Err(err("bad_input", "The staff have no use for that", "the_staff_have_no_use_for_that", json!({})));
    };
    if !need.goods.iter().any(|x| x == item) {
        return Err(err("bad_input", "The staff have no use for that", "the_staff_have_no_use_for_that", json!({})));
    }
    let mut co = collected(g, db, hid, now)?;
    let lv = co.st.campus_level;
    if lv == 0 {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    }
    if need.level > lv {
        return Err(err("locked", &format!("Opens at Campus level {}", need.level), "opens_at_campus_level", json!({"level": need.level})));
    }
    let fill_before = supply_fills(g, &co, now).iter().find(|f| f.0 == need_key).map(|f| f.1).unwrap_or(0.0);
    let value = g.bar_value.get(&lv).copied().unwrap_or(0.0);
    let missing = (1.0 - fill_before) * value / price(g, item);
    if missing < 0.5 {
        return Err(err("full", "This bar is full", "this_bar_is_full", json!({})));
    }
    let used = (qty as f64).min((missing - 1e-9).ceil());
    take(&mut co, item, used)?;
    let fill = (fill_before + used * price(g, item) / value).min(1.0);
    match co.supplies.iter_mut().find(|r| r.need == need_key) {
        Some(r) => {
            r.fill = fill;
            r.at = iso(now);
            db.co_supplies().id().update(r.clone());
        }
        None => {
            let row = CoSupplies { id: 0, hid: hid.to_string(), need: need_key.to_string(), fill, at: iso(now) };
            let ins = db.co_supplies().insert(row);
            co.supplies.push(ins);
            co.supplies.sort_by(|a, b| a.need.cmp(&b.need));
        }
    }
    save(db, &co);
    emit(db, now, "staff_supplied", hid, json!({"need": need_key, "item": item, "qty": used as i64, "gain": round((fill - fill_before) * 100.0, 3)}), false);
    // the achievement counter (every 2 % of a bar)
    if let Some(mut f) = db.ach_facts().hid().find(&hid.to_string()) {
        f.supplied_gain += round((fill - fill_before) * 100.0, 3);
        db.ach_facts().hid().update(f);
    }
    let view = supplies_view(g, &co, lv, now);
    Ok(json!({"err": 0, "used": used as i64, "supplies": view}))
}

fn parse_id(s: &str) -> Option<u64> {
    s.trim().parse::<f64>().ok().filter(|v| *v >= 0.0).map(|v| v as u64)
}

pub fn supervisors_assign(g: &Game, db: &Local, hid: &str, hex: u64, sup: Option<u64>, free_pick: bool, now: i64) -> Result<Value, Value> {
    let _ = g;
    let mut co = collected(g, db, hid, now)?;
    let found = if !free_pick {
        co.sups.iter().find(|s| Some(s.id) == sup).map(|s| (s.id, s.hex_id))
    } else {
        let mut free: Vec<&CoSupervisors> = co.sups.iter().filter(|s| s.hex_id.is_none()).collect();
        free.sort_by(|a, b| b.edu.cmp(&a.edu).then(a.id.cmp(&b.id)));
        match free.first() {
            Some(s) => Some((s.id, s.hex_id)),
            None => return Err(err("none_free", "Every supervisor is already working on a hex", "every_supervisor_is_already_working_on_a_hex", json!({}))),
        }
    };
    let hx = co.hexes.iter().any(|h| h.id == hex && h.op != "campus");
    let (Some((sup_id, old)), true) = (found, hx) else {
        return Err(err("not_found", "Supervisor or hex not found", "supervisor_or_hex_not_found", json!({})));
    };
    for s in co.sups.iter_mut() {
        if s.hex_id == Some(hex) {
            s.hex_id = old;
        }
    }
    if let Some(s) = co.sups.iter_mut().find(|s| s.id == sup_id) {
        s.hex_id = Some(hex);
    }
    save(db, &co);
    touch(db, hid);
    if old.is_none() {
        emit(db, now, "supervisor_appointed", hid, json!({"hex": hex}), false);
    }
    Ok(json!({"err": 0}))
}

pub fn supervisors_unassign(g: &Game, db: &Local, hid: &str, hex: u64, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let mut any = false;
    for s in co.sups.iter_mut() {
        if s.hex_id == Some(hex) {
            s.hex_id = None;
            any = true;
        }
    }
    if !any {
        return Err(err("not_found", "No supervisor on this hex", "no_supervisor_on_this_hex", json!({})));
    }
    save(db, &co);
    touch(db, hid);
    Ok(json!({"err": 0}))
}

fn edu_hours(g: &Game, step: i64) -> f64 {
    g.edu_steps.iter().find(|e| e["id"].as_i64() == Some(step)).map(|e| e["hours"].as_f64().unwrap_or(0.0)).unwrap_or(0.0)
}

fn hours_us(h: f64) -> i64 {
    (h * 3_600_000_000.0).round() as i64
}

pub fn education_start(g: &Game, db: &Local, hid: &str, sup_id: u64, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let Some(sup) = co.sups.iter().find(|s| s.id == sup_id).cloned() else {
        return Err(err("not_found", "Supervisor not found", "supervisor_not_found", json!({})));
    };
    let mut queue: Vec<CoEducation> = co.edu.clone();
    queue.sort_by(|a, b| a.finish_at.cmp(&b.finish_at));
    if queue.iter().any(|q| q.sup_id == sup_id) {
        return Err(err("busy", "This supervisor is already in the queue", "this_supervisor_is_already_in_the_queue", json!({})));
    }
    if sup.edu >= 4 {
        return Err(err("max", "This supervisor has the highest education", "this_supervisor_has_the_highest_education", json!({})));
    }
    let slots = 1 + g.queue_unlocks.iter().filter(|lv| co.st.campus_level >= **lv).count();
    if queue.len() >= slots {
        return Err(err("queue", "The education queue is full", "the_education_queue_is_full", json!({})));
    }
    let step = sup.edu + 1;
    let e = g.edu_steps.iter().find(|e| e["id"].as_i64() == Some(step)).cloned().unwrap_or(Value::Null);
    let books = e["books"].as_f64().unwrap_or(0.0);
    let cost = e["credits"].as_f64().unwrap_or(0.0) as i64;
    let hours = edu_hours(g, step);
    take(&mut co, "books", books)?;
    pay(g, db, now, hid, cost, "education")?;
    add_xp(db, hid, books * price(g, "books") * g.xp_per_credit.get("education").copied().unwrap_or(0.0));
    let start = queue.iter().filter_map(|q| parse_iso(&q.finish_at)).fold(now, |a, b| a.max(b));
    let finish = start + hours_us(hours);
    let row = db.co_education().insert(CoEducation { id: 0, hid: hid.to_string(), sup_id, to_step: step, finish_at: iso(finish) });
    let _ = row;
    save(db, &co);
    emit(db, now, "education_started", hid, json!({"step": step}), false);
    log_(db, now, hid, "education", json!({"step": e["name"], "cost": cost, "books": books as i64}));
    Ok(json!({"err": 0, "step": step, "finish": iso(finish)}))
}

pub fn education_cancel(g: &Game, db: &Local, hid: &str, sup_id: u64, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let mut rows: Vec<CoEducation> = co.edu.clone();
    rows.sort_by(|a, b| a.finish_at.cmp(&b.finish_at));
    let Some(idx) = rows.iter().position(|r| r.sup_id == sup_id) else {
        return Err(err("not_found", "This supervisor isn't in the queue", "this_supervisor_isn_t_in_the_queue", json!({})));
    };
    if idx == 0 {
        return Err(err("in_training", "This training has started and can't be cancelled", "this_training_has_started_and_can_t_be_cancelled", json!({})));
    }
    let r = rows[idx].clone();
    let e = g.edu_steps.iter().find(|e| e["id"].as_i64() == Some(r.to_step)).cloned().unwrap_or(Value::Null);
    let books = e["books"].as_f64().unwrap_or(0.0);
    let cost = e["credits"].as_f64().unwrap_or(0.0) as i64;
    match co.stock.iter_mut().find(|s| s.item == "books") {
        Some(s) => s.qty += books,
        None => co.stock.push(CoStock { id: 0, hid: hid.to_string(), item: "books".to_string(), qty: books }),
    }
    if let Some(mut p) = db.players().hid().find(&hid.to_string()) {
        p.credits += cost;
        p.xp = (p.xp - books * price(g, "books") * g.xp_per_credit.get("education").copied().unwrap_or(0.0)).max(0.0);
        db.players().hid().update(p);
        db.ledger().insert(Ledger { id: 0, hid: hid.to_string(), ts: iso(now), kind: "education_refund".to_string(), credits: cost, item: None, qty: 0.0, ref_: Some(sup_id.to_string()) });
    }
    db.co_education().id().delete(r.id);
    // one after another: the first keeps its time, each next one starts when the one before it ends
    let rest: Vec<CoEducation> = rows.into_iter().filter(|x| x.id != r.id).collect();
    let mut prev = 0i64;
    for (i, mut x) in rest.into_iter().enumerate() {
        if i == 0 {
            prev = parse_iso(&x.finish_at).unwrap_or(now);
            continue;
        }
        prev += hours_us(edu_hours(g, x.to_step));
        x.finish_at = iso(prev);
        db.co_education().id().update(x);
    }
    save(db, &co);
    log_(db, now, hid, "education_cancelled", json!({"step": e["name"], "cost": cost, "books": books as i64}));
    Ok(json!({"err": 0, "books": books as i64, "credits": cost}))
}

/// a refusal without a translation key (int_arg of the Python server)
fn err_nokey(code: &str, msg: &str) -> Value {
    json!({"err": 1, "code": code, "key": code, "msg": msg})
}

fn int_arg(v: &str, name: &str, lo: i64, hi: i64) -> Result<i64, Value> {
    let x = v.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64);
    let Some(x) = x else { return Err(err_nokey("bad_input", &format!("Invalid {}", name))) };
    if x < lo || x > hi {
        return Err(err_nokey("bad_input", &format!("{} out of range", name)));
    }
    Ok(x)
}

fn plant_cost(g: &Game, key: &str, level: i64) -> i64 {
    g.factories[key].upgrade_cost.get(&level).copied().unwrap_or(0.0) as i64
}

fn known_plant<'a>(g: &'a Game, key: &str) -> Result<&'a Factory, Value> {
    g.factories.get(key).ok_or_else(|| err("bad_input", "Unknown plant", "unknown_plant", json!({})))
}

fn not_built() -> Value {
    err("not_built", "Build it first", "build_it_first", json!({}))
}

/// plants/build, upgrade, recipe, mix, run in one function (`what`), the raw form values are checked in the Python order
pub fn plants_write(g: &Game, db: &Local, hid: &str, what: &str, key: &str, arg: &str, now: i64) -> Result<Value, Value> {
    let key = key.trim();
    let f = known_plant(g, key)?;
    let count = f.recipes.len() as i64;
    let mut recipe = 0;
    let mut chosen: Vec<i64> = vec![];
    let mut on = 0;
    if what == "recipe" {
        recipe = int_arg(arg, "recipe", 0, count - 1)?;
    } else if what == "run" {
        on = int_arg(arg, "on", 0, 1)?;
    } else if what == "mix" {
        let bad = || err("bad_input", "Choose the recipes to run", "choose_the_recipes_to_run", json!({}));
        for x in arg.split(',') {
            if x.trim().is_empty() {
                continue;
            }
            let v = x.trim().parse::<i64>().map_err(|_| bad())?;
            if !chosen.contains(&v) {
                chosen.push(v);
            }
        }
        if chosen.is_empty() || chosen.len() as i64 > count || chosen.iter().any(|i| *i < 0 || *i >= count) {
            return Err(bad());
        }
        chosen.sort();
    }
    let co = collected(g, db, hid, now)?;
    let cur = db.co_plants().hid().filter(&hid.to_string()).find(|p| p.key == key);
    match what {
        "build" => {
            if co.st.campus_level < f.unlock {
                return Err(err("level", &format!("Unlocked at Campus level {}", f.unlock), "unlocked_at_campus_level", json!({"level": f.unlock})));
            }
            if cur.is_some() {
                return Err(err("exists", "Already built: upgrade it instead", "already_built_upgrade_it_instead", json!({})));
            }
            pay(g, db, now, hid, plant_cost(g, key, 0), "factory")?;
            db.co_plants().insert(CoPlants { id: 0, hid: hid.to_string(), key: key.to_string(), level: 1, recipe: 0, running: 1, mix: None });
            emit(db, now, "plant_upgraded", hid, json!({"key": key, "level": 1}), false);
            log_(db, now, hid, "plant", json!({"name": f.name, "level": 1, "cost": plant_cost(g, key, 0)}));
            Ok(json!({"err": 0, "level": 1}))
        }
        "upgrade" => {
            let Some(mut p) = cur else { return Err(not_built()) };
            pay(g, db, now, hid, plant_cost(g, key, p.level), "factory")?;
            p.level += 1;
            let lv = p.level;
            db.co_plants().id().update(p);
            emit(db, now, "plant_upgraded", hid, json!({"key": key, "level": lv}), false);
            log_(db, now, hid, "plant", json!({"name": f.name, "level": lv, "cost": plant_cost(g, key, lv - 1)}));
            Ok(json!({"err": 0, "level": lv}))
        }
        "recipe" => {
            let Some(mut p) = cur else { return Err(not_built()) };
            p.recipe = recipe;
            p.mix = None;
            db.co_plants().id().update(p);
            Ok(json!({"err": 0}))
        }
        "mix" => {
            let Some(mut p) = cur else { return Err(not_built()) };
            p.recipe = chosen[0];
            p.mix = if chosen.len() > 1 { Some(chosen.iter().map(|i| i.to_string()).collect::<Vec<_>>().join(",")) } else { None };
            db.co_plants().id().update(p);
            Ok(json!({"err": 0, "mix": chosen}))
        }
        _ => {
            let Some(mut p) = cur else { return Err(not_built()) };
            p.running = on;
            db.co_plants().id().update(p);
            Ok(json!({"err": 0, "running": on == 1}))
        }
    }
}

/// education/order: a new order of the waiting supervisors (the one in training stays first)
pub fn education_order(g: &Game, db: &Local, hid: &str, sups: &str, now: i64) -> Result<Value, Value> {
    let order: Vec<i64> = sups.split(',').filter(|x| !x.trim().is_empty() && x.trim().trim_start_matches('-').chars().all(|c| c.is_ascii_digit()) && !x.trim().trim_start_matches('-').is_empty()).filter_map(|x| x.trim().parse().ok()).collect();
    let co = collected(g, db, hid, now)?;
    let mut rows: Vec<CoEducation> = co.edu.clone();
    rows.sort_by(|a, b| a.finish_at.cmp(&b.finish_at));
    let waiting: Vec<CoEducation> = rows.iter().skip(1).cloned().collect();
    let mut a: Vec<i64> = order.clone();
    a.sort();
    let mut b: Vec<i64> = waiting.iter().map(|r| r.sup_id as i64).collect();
    b.sort();
    let mut dedup = order.clone();
    dedup.sort();
    dedup.dedup();
    if a != b || dedup.len() != order.len() {
        return Err(err("bad_input", "The queue changed: open it again", "the_queue_changed_open_it_again", json!({})));
    }
    let mut prev = rows.first().and_then(|r| parse_iso(&r.finish_at)).unwrap_or(now);
    for s in order {
        let mut r = waiting.iter().find(|w| w.sup_id as i64 == s).cloned().unwrap();
        prev += hours_us(edu_hours(g, r.to_step));
        r.finish_at = iso(prev);
        db.co_education().id().update(r);
    }
    Ok(json!({"err": 0}))
}
