//! The rows of the leaderboards of one shard (a port of systems/rankings.py). The gateway merges the rows of all shards, sorts them like
//! the Python server does, and adds the public references of the rows that are shown.
use crate::economy::*;
use crate::ach::*;
use crate::game::*;
use crate::outbox::*;
use crate::plants::{ready_recipes, untradable};
use crate::tables::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};
use std::collections::{BTreeSet, HashMap};

const ACTIVITY_DAYS: i64 = 100;

fn unit_price(g: &Game, item: &str) -> f64 {
    price(g, item) / if item == g.energy { 1000.0 } else { 1.0 }
}

/// hid -> share of days played (activity_of)
fn activity(db: &Local, now: i64) -> HashMap<String, f64> {
    let today = iso(now)[..10].to_string();
    let cutoff = iso(now - ACTIVITY_DAYS * 86_400_000_000)[..10].to_string();
    let mut all: HashMap<String, i64> = HashMap::new();
    let mut last: HashMap<String, i64> = HashMap::new();
    for a in db.player_activity().iter() {
        if a.day.as_str() <= today.as_str() {
            *all.entry(a.hid.clone()).or_insert(0) += 1;
            if a.day.as_str() >= cutoff.as_str() {
                *last.entry(a.hid).or_insert(0) += 1;
            }
        }
    }
    let mut out = HashMap::new();
    for p in db.players().iter() {
        let created = p.created_at.replace(' ', "T");
        let age = parse_iso(&created).map(|c| ((now - c) as f64 / 86_400_000_000.0).floor() as i64).unwrap_or(1).max(1);
        let v = if age < ACTIVITY_DAYS { all.get(&p.hid).copied().unwrap_or(0) as f64 / age as f64 } else { last.get(&p.hid).copied().unwrap_or(0) as f64 / ACTIVITY_DAYS as f64 };
        out.insert(p.hid.clone(), v.min(1.0));
    }
    out
}

fn stock_values(g: &Game, db: &Local) -> HashMap<String, f64> {
    let mut m: HashMap<String, f64> = HashMap::new();
    for s in db.co_stock().iter() {
        if s.qty > 0.0 && s.item != "ta180m" {
            *m.entry(s.hid).or_insert(0.0) += s.qty * unit_price(g, &s.item);
        }
    }
    m
}

fn stocks(db: &Local) -> HashMap<String, HashMap<String, f64>> {
    let mut m: HashMap<String, HashMap<String, f64>> = HashMap::new();
    for s in db.co_stock().iter() {
        m.entry(s.hid).or_default().insert(s.item, s.qty);
    }
    m
}

fn cc_of(p: &Players) -> String {
    p.country_code.clone().unwrap_or_default()
}

/// credits + Central Storage at prices + credits invested for good, less the start credits
pub fn company_value(g: &Game, p: &Players, stock_value: f64) -> f64 {
    let start = crate::ach::data().start_credits;
    (((p.credits.max(0)) as f64 + stock_value + p.xp) - start).max(0.0).max(0.0)
}

/// a running plant's value added per hour at full rate: outputs less inputs and electricity, at prices. Raw inputs are
/// already counted at the hexes, so only the margin is added here (no double counting). Does not depend on stock right now.
pub(crate) fn plant_margin(g: &Game, p: &CoPlants) -> f64 {
    if p.running == 0 {
        return 0.0;
    }
    let mix = mix_of(g, &p.key, p);
    let mut total = 0.0;
    for &i in &mix {
        let (inputs, (out, qty), hours, kwh) = batch(g, &p.key, i);
        if untradable(&out) {
            continue;
        }
        let cost: f64 = inputs.iter().map(|(it, q)| q * unit_price(g, it)).sum::<f64>() + kwh * unit_price(g, &g.energy);
        let margin = (qty * unit_price(g, &out) - cost).max(0.0);
        total += p.level as f64 * margin / hours / mix.len() as f64;
    }
    total
}

fn all_value_of(g: &Game, hexes: &[&CoHexes], plants: &[&CoPlants], stock: &HashMap<String, f64>, now_iso: &str) -> (f64, i64) {
    let mut v = 0.0;
    let mut n = 0i64;
    // a hex's output is quality x a rate of its operation and item: summed per (operation, item) like the database does
    let mut sums: Vec<((String, String), (i64, i64))> = vec![];
    for h in hexes.iter().filter(|h| h.op != "campus" && h.lease_until.as_deref().map(|l| l >= now_iso).unwrap_or(true)) {
        let key = (h.op.clone(), h.item.clone().unwrap_or_default());
        match sums.iter_mut().find(|s| s.0 == key) {
            Some(s) => {
                s.1 .0 += h.quality;
                s.1 .1 += 1;
            }
            None => sums.push((key, (h.quality, 1))),
        }
    }
    for ((op, item), (q, c)) in sums {
        v += rate_per_hour(g, &op, &item, q) * unit_price(g, &item);
        n += c;
    }
    for p in plants {
        v += plant_margin(g, p);
        if p.running != 0 {
            n += p.level;
        }
    }
    (v, n)
}

pub fn rank_rows(g: &Game, db: &Local, board: &str, item: &str, now: i64) -> Value {
    let players: Vec<Players> = db.players().iter().collect();
    match board {
        "overall" => {
            let act = activity(db, now);
            let sv = stock_values(g, db);
            let rows: Vec<Value> = players.iter().map(|p| {
                let v = company_value(g, p, sv.get(&p.hid).copied().unwrap_or(0.0));
                let a = act.get(&p.hid).copied().unwrap_or(0.0);
                json!([round_int(v * a), round_int(a * 100.0), p.hid, round_int(v), cc_of(p)])
            }).collect();
            Value::Array(rows)
        }
        "campus" => {
            let act = activity(db, now);
            let by: HashMap<String, &Players> = players.iter().map(|p| (p.hid.clone(), p)).collect();
            let rows: Vec<Value> = db.co_state().iter().filter(|s| s.campus_level > 0).filter_map(|s| {
                let p = by.get(&s.hid)?;
                let a = act.get(&s.hid).copied().unwrap_or(0.0);
                Some(json!([s.campus_level, round_int(a * 100.0), s.hid, s.campus_level, p.created_at, a, cc_of(p), s.campus_lat, s.campus_lng, s.campus_cc, p.company_name]))
            }).collect();
            Value::Array(rows)
        }
        "hexes" => {
            let by: HashMap<String, &Players> = players.iter().map(|p| (p.hid.clone(), p)).collect();
            let mut acc: HashMap<String, (i64, BTreeSet<String>)> = HashMap::new();
            crate::hexstore::each(db, |h| {
                if h.op != "campus" {
                    let e = acc.entry(h.hid.clone()).or_default();
                    e.0 += 1;
                    e.1.insert(h.item.clone().unwrap_or_default());
                }
            });
            Value::Array(acc.into_iter().map(|(hid, (n, items))| json!([n, items.len(), hid, by.get(&hid).map(|p| cc_of(p)).unwrap_or_default()])).collect())
        }
        "tantalum" => {
            let by: HashMap<String, &Players> = players.iter().map(|p| (p.hid.clone(), p)).collect();
            Value::Array(db.co_luxury().iter().filter(|l| l.invested > 0.0).map(|l| json!([round(l.invested, 3), round(l.produced, 3), l.hid, by.get(&l.hid).map(|p| cc_of(p)).unwrap_or_default()])).collect())
        }
        "raw" => {
            let by: HashMap<String, &Players> = players.iter().map(|p| (p.hid.clone(), p)).collect();
            let mut acc: HashMap<String, (f64, i64)> = HashMap::new();
            let mut sums: HashMap<(String, String), (i64, i64)> = HashMap::new();
            let now_iso = iso(now);
            crate::hexstore::each(db, |h| {
                if h.item.as_deref() == Some(item) && h.lease_until.as_deref().map(|l| l >= now_iso.as_str()).unwrap_or(true) {
                    let e = sums.entry((h.hid.clone(), h.op.clone())).or_default();
                    e.0 += h.quality;
                    e.1 += 1;
                }
            });
            for ((hid, op), (q, n)) in sums {
                let e = acc.entry(hid).or_default();
                e.0 += rate_per_hour(g, &op, item, q) * unit_price(g, item);
                e.1 += n;
            }
            Value::Array(acc.into_iter().map(|(hid, (v, n))| json!([round_int(v), n, hid, by.get(&hid).map(|p| cc_of(p)).unwrap_or_default()])).collect())
        }
        "prod" => {
            let by: HashMap<String, &Players> = players.iter().map(|p| (p.hid.clone(), p)).collect();
            let st = stocks(db);
            let empty = HashMap::new();
            let mut acc: HashMap<String, (f64, i64)> = HashMap::new();
            for p in db.co_plants().iter() {
                let stock = st.get(&p.hid).unwrap_or(&empty);
                let mix = mix_of(g, &p.key, &p);
                for i in ready_recipes(g, &p.key, &p, stock) {
                    let (_inputs, (out, qty), hours, _kwh) = batch(g, &p.key, i);
                    if out != item || untradable(&out) {
                        continue;
                    }
                    let e = acc.entry(p.hid.clone()).or_default();
                    e.0 += p.level as f64 * qty / hours / mix.len() as f64 * price(g, &out);
                    e.1 += p.level;
                }
            }
            Value::Array(acc.into_iter().map(|(hid, (v, n))| json!([round_int(v), n, hid, by.get(&hid).map(|p| cc_of(p)).unwrap_or_default()])).collect())
        }
        _ => {
            // all: what is made right now in an hour, valued at prices
            let by: HashMap<String, &Players> = players.iter().map(|p| (p.hid.clone(), p)).collect();
            let st = stocks(db);
            let empty = HashMap::new();
            let now_iso = iso(now);
            let mut hexes: HashMap<String, Vec<CoHexes>> = HashMap::new();
            crate::hexstore::each(db, |h| {
                if h.op != "campus" {
                    hexes.entry(h.hid.clone()).or_default().push(h);
                }
            });
            let mut plants: HashMap<String, Vec<CoPlants>> = HashMap::new();
            for p in db.co_plants().iter() {
                plants.entry(p.hid.clone()).or_default().push(p);
            }
            let mut ids: BTreeSet<String> = hexes.keys().cloned().collect();
            ids.extend(plants.keys().cloned());
            let mut out = vec![];
            for hid in ids {
                let hx: Vec<&CoHexes> = hexes.get(&hid).map(|v| v.iter().collect()).unwrap_or_default();
                let pl: Vec<&CoPlants> = plants.get(&hid).map(|v| v.iter().collect()).unwrap_or_default();
                let (v, n) = all_value_of(g, &hx, &pl, st.get(&hid).unwrap_or(&empty), &now_iso);
                out.push(json!([round_int(v), n, hid, by.get(&hid).map(|p| cc_of(p)).unwrap_or_default()]));
            }
            Value::Array(out)
        }
    }
}

/// one company's Output "all" figure (the Company tab shows the same number as the board)
pub fn company_all_value(g: &Game, db: &Local, hid: &str, now: i64) -> i64 {
    let hexes: Vec<CoHexes> = crate::hexstore::hexes_of(db, hid);
    let plants: Vec<CoPlants> = db.co_plants().hid().filter(&hid.to_string()).collect();
    let stock: HashMap<String, f64> = db.co_stock().hid().filter(&hid.to_string()).map(|s| (s.item, s.qty)).collect();
    let hx: Vec<&CoHexes> = hexes.iter().collect();
    let pl: Vec<&CoPlants> = plants.iter().collect();
    round_int(all_value_of(g, &hx, &pl, &stock, &iso(now)).0)
}

/// the public references of companies: {hid: {pid, name, level, campusLevel}}
pub fn public_refs(db: &Local, hids: &[String]) -> Value {
    let mut m = serde_json::Map::new();
    for hid in hids {
        let p = db.players().hid().find(hid);
        let st = db.co_state().hid().find(hid);
        m.insert(hid.clone(), json!({"pid": pid_of(db, hid), "name": p.as_ref().map(|p| p.company_name.clone()).unwrap_or("?".to_string()),
            "level": p.as_ref().map(|p| if p.level == 0 { 1 } else { p.level }).unwrap_or(1), "campusLevel": st.map(|s| s.campus_level).unwrap_or(0)}));
    }
    Value::Object(m)
}

pub fn my_invested(db: &Local, hid: &str) -> Value {
    json!({"invested": db.co_luxury().hid().find(&hid.to_string()).map(|l| l.invested)})
}

/// how many companies made more Ta-180m than x
pub fn lux_rank(db: &Local, x: f64) -> Value {
    json!({"n": db.co_luxury().iter().filter(|l| l.produced > x).count()})
}

/// the public profile of a company without its ranks (the gateway adds them from the boards)
pub fn profile_data(g: &Game, db: &Local, hid: &str, viewer: &str, now: i64) -> Value {
    let Some(p) = db.players().hid().find(&hid.to_string()) else {
        return json!({"err": 1, "code": "no_player", "key": "player_not_found", "msg": "Player not found"});
    };
    let st = db.co_state().hid().find(&hid.to_string());
    let campus = st.as_ref().map(|s| s.campus_level).unwrap_or(0);
    let hex_rows: Vec<CoHexes> = crate::hexstore::hexes_of(db, hid).into_iter().filter(|h| h.op != "campus").collect();
    let value = company_all_value(g, db, hid, now);
    let ta = db.co_luxury().hid().find(&hid.to_string()).map(|l| l.produced).unwrap_or(0.0);
    let mut ach: Vec<AchRows> = db.ach_rows().hid().filter(&hid.to_string()).collect();
    ach.sort_by(|a, b| b.ts.cmp(&a.ts));
    let ach_out: Vec<Value> = ach.iter().take(50).map(|r| json!({"code": r.code, "title": r.title, "ts": r.ts})).collect();
    let (keys, hidden) = crate::ach::def_keys();
    let mut codes: Vec<String> = vec![];
    for k in &keys {
        for i in 1..=3 {
            codes.push(format!("{}_{}", k, i));
        }
    }
    for k in hidden.iter().chain(std::iter::once(&"beta".to_string())) {
        codes.push(format!("{}_1", k));
    }
    let stars = ach.iter().filter(|r| codes.contains(&r.code)).count();
    let age = parse_iso(&p.created_at.replace(' ', "T")).map(|c| ((now - c) as f64 / 86_400_000_000.0).floor().max(0.0) as i64);
    // electricity hexes are listed by their operation (a solar or wind farm is not an "Electricity" hex)
    let mut by: Vec<(String, Value, i64)> = vec![];
    for h in &hex_rows {
        let item = h.item.clone().unwrap_or_default();
        let energy = item == g.energy && g.hexd["op_names"][&h.op].is_string();
        let key = if energy { h.op.clone() } else { item.clone() };
        let name = if energy { g.hexd["op_names"][&h.op].as_str().unwrap_or("").to_string() } else { g.names.get(&item).cloned().unwrap_or(item.clone()) };
        match by.iter_mut().find(|b| b.0 == key) {
            Some(b) => b.2 += 1,
            None => by.push((key, json!({"item": item, "op": h.op, "name": name}), 1)),
        }
    }
    by.sort_by(|a, b| b.2.cmp(&a.2).then(a.1["name"].as_str().cmp(&b.1["name"].as_str())));
    let hex_by_item: Vec<Value> = by.into_iter().map(|(_, mut v, n)| { v["count"] = json!(n); v }).collect();
    let mut plants: Vec<CoPlants> = db.co_plants().hid().filter(&hid.to_string()).filter(|p| g.factories.contains_key(&p.key)).collect();
    plants.sort_by(|a, b| b.level.cmp(&a.level).then(a.key.cmp(&b.key)));
    let plants_out: Vec<Value> = plants.iter().map(|p| json!({"key": p.key, "name": g.factories[&p.key].name, "level": p.level})).collect();
    let stage = if campus > 0 { g.stages.iter().filter(|s| campus >= s.0).last().map(|s| json!(s.1)).unwrap_or(Value::Null) } else { Value::Null };
    let mut out = json!({
        "pid": pid_of(db, hid), "name": p.company_name, "level": if p.level == 0 { 1 } else { p.level }, "campusLevel": campus, "campusStage": stage,
        "hexes": hex_rows.len(), "valuePerHour": value, "tantalumMg": round(ta, 3), "country": p.country_code, "memberSince": p.created_at.chars().take(10).collect::<String>(),
        "achievements": ach_out, "isMe": viewer == hid, "ageDays": age, "hexesByItem": hex_by_item, "plants": plants_out,
        "stars": stars, "maxStars": 3 * keys.len() + hidden.len(), "_ta_raw": ta,
    });
    if viewer == hid {
        out["credits"] = json!(p.credits);
    }
    out
}
