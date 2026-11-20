//! Achievements (a port of systems/achievements.py): the metrics of a company, the tiers reached, the hidden ones and the answer of
//! /api/v1/achievements for the player's own page.
use crate::economy::*;
use crate::game::*;
use crate::tables::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};
use std::sync::OnceLock;

#[spacetimedb::table(accessor = ach_rows, public)]
#[derive(Clone)]
pub struct AchRows {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub code: String,
    pub title: String,
    pub ts: String,
}

#[spacetimedb::table(accessor = ach_seen, public)]
#[derive(Clone)]
pub struct AchSeen {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub what: String,
    pub ts: String,
}

/// counters the metrics need that live in other systems (trades, quests, deliveries, supplies, moves): kept next to the player
#[spacetimedb::table(accessor = ach_facts, public)]
#[derive(Clone)]
pub struct AchFacts {
    #[primary_key]
    pub hid: String,
    pub created_at: String,
    pub trades: i64,
    pub streak_len: i64,
    pub quests: i64,
    pub deliveries: i64,
    pub supplied_gain: f64,
    pub moves_events: i64,
}

struct Def {
    key: String,
    title: String,
    desc: String,
    tiers: Vec<i64>,
    unit: String,
    label: String,
}

pub struct Data {
    defs: Vec<Def>,
    new_keys: Vec<String>,
    hidden: Vec<(String, String, String)>,
    beta_title: String,
    tier_names: Vec<String>,
    langs: Vec<String>,
    pub start_credits: f64,
}

pub fn data() -> &'static Data {
    static D: OnceLock<Data> = OnceLock::new();
    D.get_or_init(|| {
        let d: Value = serde_json::from_str(GAMEDATA).unwrap();
        let a = &d["ach"];
        let st = |v: &Value| v.as_str().unwrap().to_string();
        Data {
            defs: a["defs"]
                .as_array()
                .unwrap()
                .iter()
                .map(|x| Def {
                    key: st(&x["key"]),
                    title: st(&x["title"]),
                    desc: st(&x["desc"]),
                    tiers: x["tiers"].as_array().unwrap().iter().map(|t| t.as_i64().unwrap()).collect(),
                    unit: st(&x["unit"]),
                    label: st(&x["label"]),
                })
                .collect(),
            new_keys: a["new_keys"].as_array().unwrap().iter().map(st).collect(),
            hidden: a["hidden"].as_array().unwrap().iter().map(|x| (st(&x["key"]), st(&x["title"]), st(&x["desc"]))).collect(),
            beta_title: st(&a["beta"][0]),
            tier_names: a["tier_names"].as_array().unwrap().iter().map(st).collect(),
            langs: a["langs"].as_array().unwrap().iter().map(st).collect(),
            start_credits: a["start_credits"].as_f64().unwrap(),
        }
    })
}

fn metric(g: &Game, co: &Co, facts: &AchFacts, credits: i64, xp: f64, now: i64, key: &str) -> i64 {
    let st = &co.st;
    match key {
        "campus" => st.campus_level,
        "age" => {
            let c = parse_iso(&facts.created_at).unwrap_or(now);
            ((now - c).div_euclid(86_400_000_000)).max(0)
        }
        "balance" => credits,
        "value" => {
            let mut stock = 0.0;
            for r in &co.stock {
                if r.qty > 0.0 && r.item != "ta180m" {
                    stock += r.qty * (price(g, &r.item) / if r.item == g.energy { 1000.0 } else { 1.0 });
                }
            }
            let v = ((credits as f64).max(0.0) + stock + xp - data().start_credits).max(0.0);
            v as i64
        }
        "hexes" => co.hexes.iter().filter(|h| h.op != "campus").count() as i64,
        "plants" => co.plants.iter().map(|p| p.level).sum(),
        "masters" => co.sups.iter().filter(|s| s.edu >= 4).count() as i64,
        "tantalum" => 0, // set by the caller (needs the luxury row)
        "dark_matter" => st.dm_level,
        "surveys" => st.surveys,
        "trader" => facts.trades,
        "storage" => st.storage_level,
        "streak" => facts.streak_len.max(st.streak_best.max(st.streak_day)).max(0),
        "quests" => facts.quests,
        "deliveries" => facts.deliveries,
        "supplies" => (facts.supplied_gain / 100.0).floor() as i64,
        "moves" => facts.moves_events.max(if st.last_move.is_some() { 1 } else { 0 }),
        _ => 0,
    }
}

pub struct Ctx<'a> {
    pub db: &'a Local,
    pub co: &'a Co,
    pub facts: AchFacts,
    pub credits: i64,
    pub xp: f64,
    pub tantalum: i64,
    pub now: i64,
}

fn metrics(g: &Game, c: &Ctx) -> Vec<(String, i64)> {
    data()
        .defs
        .iter()
        .map(|d| {
            let v = if d.key == "tantalum" { c.tantalum } else { metric(g, c.co, &c.facts, c.credits, c.xp, c.now, &d.key) };
            (d.key.clone(), v)
        })
        .collect()
}

fn got_rows(db: &Local, hid: &str) -> Vec<AchRows> {
    db.ach_rows().hid().filter(&hid.to_string()).collect()
}

fn insert(db: &Local, hid: &str, code: &str, title: &str, ts: &str) -> bool {
    if db.ach_rows().hid().filter(&hid.to_string()).any(|r| r.code == code) {
        return false;
    }
    db.ach_rows().insert(AchRows { id: 0, hid: hid.to_string(), code: code.to_string(), title: title.to_string(), ts: ts.to_string() });
    true
}

/// record the newly reached tiers; returns the new ones
pub fn check(g: &Game, c: &Ctx, hid: &str) -> Vec<Value> {
    let d = data();
    let ts = iso(c.now);
    let m = metrics(g, c);
    let mut new = vec![];
    for def in &d.defs {
        let v = m.iter().find(|x| x.0 == def.key).unwrap().1;
        for (i, t) in def.tiers.iter().enumerate() {
            if v >= *t && insert(c.db, hid, &format!("{}_{}", def.key, i + 1), &format!("{}: {}", def.title, d.tier_names[i]), &ts) {
                new.push(json!({"key": def.key, "tier": i + 1, "title": def.title}));
            }
        }
    }
    let seen: Vec<String> = c.db.ach_seen().hid().filter(&hid.to_string()).map(|r| r.what).collect();
    let mut reached: Vec<&str> = vec![];
    if seen.iter().any(|s| s == "credits") {
        reached.push("credits");
    }
    if seen.iter().any(|s| s == "terms") && seen.iter().any(|s| s == "privacy") {
        reached.push("legal");
    }
    if d.langs.iter().all(|l| seen.iter().any(|s| *s == format!("lang:{}", l))) {
        reached.push("polyglot");
    }
    for key in reached {
        let title = d.hidden.iter().find(|h| h.0 == key).map(|h| h.1.clone()).unwrap_or_default();
        if insert(c.db, hid, &format!("{}_1", key), &title, &ts) {
            new.push(json!({"key": key, "tier": 1, "title": title, "hidden": true}));
        }
    }
    new
}

pub fn page(g: &Game, c: &Ctx, hid: &str, v2: bool, new: Vec<Value>, viewer: Option<&Vec<String>>) -> Value {
    let d = data();
    let m = metrics(g, c);
    let got: Vec<AchRows> = got_rows(c.db, hid);
    let has = |code: &str| got.iter().any(|r| r.code == code);
    let ts_of = |code: &str| got.iter().find(|r| r.code == code).map(|r| Value::String(r.ts.clone())).unwrap_or(Value::Null);
    let mut out: Vec<Value> = vec![];
    for def in &d.defs {
        if d.new_keys.contains(&def.key) && !v2 {
            continue;
        }
        let stars = (0..def.tiers.len()).filter(|i| has(&format!("{}_{}", def.key, i + 1))).count();
        let value = m.iter().find(|x| x.0 == def.key).unwrap().1;
        let next = def.tiers.iter().find(|t| value < **t);
        out.push(json!({"key": def.key, "title": def.title, "description": def.desc, "unit": def.unit, "label": def.label, "value": value,
            "tiers": def.tiers, "stars": stars, "next": next,
            "unlockedAt": (0..def.tiers.len()).map(|i| ts_of(&format!("{}_{}", def.key, i + 1))).collect::<Vec<_>>()}));
    }
    let hidden_stars = d.hidden.iter().filter(|h| has(&format!("{}_1", h.0))).count();
    if v2 {
        for (key, title, desc) in &d.hidden {
            if has(&format!("{}_1", key)) && viewer.map(|v| v.iter().any(|c| *c == format!("{}_1", key))).unwrap_or(true) {
                out.push(json!({"key": key, "title": title, "description": desc, "unit": "", "label": "", "value": 1, "tiers": [1],
                    "stars": 1, "next": Value::Null, "hidden": true, "unlockedAt": [ts_of(&format!("{}_1", key))]}));
            }
        }
    }
    let beta = has("beta_1");
    let mut earned: Vec<String> = vec![];
    for def in &d.defs {
        for i in 0..def.tiers.len() {
            if has(&format!("{}_{}", def.key, i + 1)) {
                earned.push(format!("{}: {}", def.title, d.tier_names[i]));
            }
        }
    }
    for h in &d.hidden {
        if has(&format!("{}_1", h.0)) {
            earned.push(h.1.clone());
        }
    }
    if beta {
        earned.push(d.beta_title.clone());
    }
    let listed = out.iter().filter(|a| a.get("hidden").is_none()).count() as i64;
    let stars: i64 = out.iter().filter(|a| a.get("hidden").is_none()).map(|a| a["stars"].as_i64().unwrap()).sum::<i64>()
        + if v2 { hidden_stars as i64 } else { 0 }
        + if beta { 1 } else { 0 };
    json!({"err": 0, "achievements": out, "new": new, "earned": earned, "beta": beta, "stars": stars,
           "maxStars": 3 * listed + if v2 { d.hidden.len() as i64 } else { 0 }})
}

/// change the counters the metrics need (a row is made for a company that has none yet)
pub fn facts_edit(db: &Local, hid: &str, f: impl FnOnce(&mut AchFacts)) {
    match db.ach_facts().hid().find(&hid.to_string()) {
        Some(mut r) => {
            f(&mut r);
            db.ach_facts().hid().update(r);
        }
        None => {
            let created = db.players().hid().find(&hid.to_string()).map(|p| p.created_at).unwrap_or_default();
            let mut r = AchFacts { hid: hid.to_string(), created_at: created, trades: 0, streak_len: 0, quests: 0, deliveries: 0, supplied_gain: 0.0, moves_events: 0 };
            f(&mut r);
            db.ach_facts().insert(r);
        }
    }
}

pub fn langs() -> &'static Vec<String> {
    &data().langs
}

/// (the keys of the tiered achievements, the keys of the hidden ones)
pub fn def_keys() -> (Vec<String>, Vec<String>) {
    let d = data();
    (d.defs.iter().map(|x| x.key.clone()).collect(), d.hidden.iter().map(|h| h.0.clone()).collect())
}
