//! Game data (exported from the Python server's gamedata.py as gamedata.json) and the small helpers the rules need:
//! Python-compatible times (ISO strings, naive UTC) and rounding.
use serde_json::Value;
use std::collections::HashMap;
use std::sync::OnceLock;

pub const GAMEDATA: &str = include_str!("gamedata.json");

pub struct Recipe {
    pub inputs: Vec<(String, f64)>,
    pub out: String,
    pub qty: f64,
    pub hours: f64,
    pub kwh: f64,
}

pub struct Factory {
    pub name: String,
    pub upgrade_cost: HashMap<i64, f64>,
    pub profit: Vec<f64>,
    pub unlock: i64,
    pub scale: f64,
    pub recipes: Vec<Recipe>,
}

pub struct Need {
    pub key: String,
    pub name: String,
    pub goods: Vec<String>,
    pub level: i64,
}

pub struct Lease {
    pub days: f64,
    pub hours: f64,
    pub full_price_days: f64,
    pub renew_min_hours: f64,
    pub cancel_refund: f64,
}

pub struct Game {
    pub campus_levels: Value,
    pub questd: Value,
    pub hexd: Value,
    pub xp_per_credit: HashMap<String, f64>,
    pub item_order: Vec<String>,
    pub tier_income: HashMap<i64, f64>,
    pub op_tier: HashMap<String, HashMap<String, i64>>,
    pub lease: Lease,
    pub queue_unlocks: Vec<i64>,
    pub quest_credits: HashMap<i64, f64>,
    pub streak_reward: Vec<(i64, f64)>,
    pub streak_bonus: Vec<(i64, i64)>,
    pub streak_materials: HashMap<i64, HashMap<i64, Value>>,
    pub edu_steps: Vec<Value>,
    pub energy: String,
    pub raw: HashMap<String, (f64, String)>, // item -> (rate, op)
    pub solar_kwh: f64,
    pub wind_kwh: f64,
    pub prices: HashMap<String, f64>,
    pub names: HashMap<String, String>,
    pub edu_boost: HashMap<i64, f64>,
    pub needs: Vec<Need>,
    pub supply_bonus: f64,
    pub supply_days: f64,
    pub bar_value: HashMap<i64, f64>,
    pub item_level: HashMap<String, i64>,
    pub factories: HashMap<String, Factory>,
    pub plant_order: Vec<String>,
    pub campus_max: i64,
    pub stages: Vec<(i64, String)>,
    pub campus_upgrade: HashMap<i64, Value>,
    pub storage_capacity: HashMap<i64, f64>,
    pub storage_upgrade_cost: HashMap<i64, f64>,
    pub supervisors_per_level: i64,
    pub max_hexes: i64,
    pub move_hours: f64,
    pub move_every_days: f64,
    pub visit_every_hours: f64,
    pub dm_bonus: f64,
    pub survey_step: i64,
    pub played_guard_s: f64,
    pub read_fresh_s: f64,
}

fn num(v: &Value) -> f64 {
    v.as_f64().unwrap_or(0.0)
}

fn load() -> Game {
    let d: Value = serde_json::from_str(GAMEDATA).expect("gamedata.json");
    let m = |k: &str| d[k].as_object().expect(k).clone();
    let mut raw = HashMap::new();
    for (item, v) in m("raw") {
        raw.insert(item, (num(&v["rate"]), v["op"].as_str().unwrap().to_string()));
    }
    let fmap = |k: &str| -> HashMap<String, f64> { m(k).into_iter().map(|(a, b)| (a, num(&b))).collect() };
    let imap = |k: &str| -> HashMap<i64, f64> { m(k).into_iter().map(|(a, b)| (a.parse().unwrap(), num(&b))).collect() };
    let mut edu_boost = HashMap::new();
    for (k, v) in m("education") {
        edu_boost.insert(k.parse().unwrap(), num(&v["boost"]));
    }
    let mut needs = Vec::new();
    for v in d["supply_needs"].as_array().unwrap() {
        needs.push(Need {
            key: v["key"].as_str().unwrap().to_string(),
            name: v["name"].as_str().unwrap().to_string(),
            goods: v["goods"].as_array().unwrap().iter().map(|x| x.as_str().unwrap().to_string()).collect(),
            level: v["level"].as_i64().unwrap(),
        });
    }
    let mut factories = HashMap::new();
    for (k, v) in m("factories") {
        let recipes = v["recipes"]
            .as_array()
            .unwrap()
            .iter()
            .map(|r| Recipe {
                inputs: r["inputs"].as_object().unwrap().iter().map(|(a, b)| (a.clone(), num(b))).collect(),
                out: r["out"].as_str().unwrap().to_string(),
                qty: num(&r["qty"]),
                hours: num(&r["hours"]),
                kwh: num(&r["kwh"]),
            })
            .collect();
        let upgrade_cost = d["factory_upgrade_cost"][&k].as_object().unwrap().iter().map(|(a, b)| (a.parse().unwrap(), num(b))).collect();
        let profit = d["recipe_profit"][&k].as_array().unwrap().iter().map(num).collect();
        factories.insert(k.clone(), Factory { name: v["name"].as_str().unwrap().to_string(), upgrade_cost, profit, unlock: v["unlock"].as_i64().unwrap(), scale: num(&v["scale"]), recipes });
    }
    let lz = &d["lease"];
    let mut op_tier: HashMap<String, HashMap<String, i64>> = HashMap::new();
    for (op, items) in d["op_tier"].as_object().unwrap() {
        op_tier.insert(op.clone(), items.as_object().unwrap().iter().map(|(a, b)| (a.clone(), b.as_i64().unwrap())).collect());
    }
    let mut streak_materials: HashMap<i64, HashMap<i64, Value>> = HashMap::new();
    for (day, lv) in d["streak_materials"].as_object().unwrap() {
        streak_materials.insert(day.parse().unwrap(), lv.as_object().unwrap().iter().map(|(a, b)| (a.parse().unwrap(), b.clone())).collect());
    }
    let mut edu_steps: Vec<Value> = vec![];
    let mut ek: Vec<(i64, &Value)> = d["education"].as_object().unwrap().iter().map(|(k, v)| (k.parse().unwrap(), v)).collect();
    ek.sort_by_key(|x| x.0);
    for (k, v) in ek {
        edu_steps.push(serde_json::json!({"id": k, "name": v["name"], "boost": v["boost"], "hours": v["hours"], "books": v["books"], "credits": v["credits"]}));
    }
    Game {
        campus_levels: d["campus_levels"].clone(),
        questd: d["quests"].clone(),
        hexd: d["hex"].clone(),
        xp_per_credit: m("xp_per_credit").into_iter().map(|(a, b)| (a, num(&b))).collect(),
        item_order: d["item_order"].as_array().unwrap().iter().map(|x| x.as_str().unwrap().to_string()).collect(),
        tier_income: m("tier_income").into_iter().map(|(a, b)| (a.parse().unwrap(), num(&b))).collect(),
        op_tier,
        lease: Lease { days: num(&lz["days"]), hours: num(&lz["hours"]), full_price_days: num(&lz["full_price_days"]), renew_min_hours: num(&lz["renew_min_hours"]), cancel_refund: num(&lz["cancel_refund"]) },
        queue_unlocks: d["queue_unlocks"].as_array().unwrap().iter().map(|x| x.as_i64().unwrap()).collect(),
        quest_credits: imap("quest_credits"),
        streak_reward: d["streak_reward"].as_array().unwrap().iter().map(|x| (x[0].as_i64().unwrap(), x[1].as_f64().unwrap())).collect(),
        streak_bonus: d["streak_bonus"].as_array().unwrap().iter().map(|x| (x[0].as_i64().unwrap(), x[1].as_i64().unwrap())).collect(),
        streak_materials,
        edu_steps,
        energy: d["energy"].as_str().unwrap().to_string(),
        raw,
        solar_kwh: num(&d["solar_kwh"]),
        wind_kwh: num(&d["wind_kwh"]),
        prices: fmap("prices"),
        names: m("names").into_iter().map(|(a, b)| (a, b.as_str().unwrap().to_string())).collect(),
        edu_boost,
        needs,
        supply_bonus: num(&d["supply_bonus"]),
        supply_days: num(&d["supply_days"]),
        bar_value: imap("supply_bar_value"),
        item_level: m("item_level").into_iter().map(|(a, b)| (a, b.as_i64().unwrap())).collect(),
        factories,
        plant_order: d["plant_order"].as_array().unwrap().iter().map(|x| x.as_str().unwrap().to_string()).collect(),
        campus_max: d["campus_max"].as_i64().unwrap(),
        stages: d["campus_stages"].as_array().unwrap().iter().map(|x| (x[0].as_i64().unwrap(), x[1].as_str().unwrap().to_string())).collect(),
        campus_upgrade: m("campus_upgrade").into_iter().map(|(a, b)| (a.parse().unwrap(), b)).collect(),
        storage_capacity: imap("storage_capacity"),
        storage_upgrade_cost: imap("storage_upgrade_cost"),
        supervisors_per_level: d["supervisors_per_level"].as_i64().unwrap(),
        max_hexes: d["max_hexes"].as_i64().unwrap(),
        move_hours: num(&d["move_hours"]),
        move_every_days: num(&d["move_every_days"]),
        visit_every_hours: num(&d["visit_every_hours"]),
        dm_bonus: num(&d["dark_matter_bonus"]),
        survey_step: d["survey_radius_step"].as_i64().unwrap(),
        played_guard_s: num(&d["played_guard_s"]),
        read_fresh_s: num(&d["read_fresh_s"]),
    }
}

pub fn game() -> &'static Game {
    static G: OnceLock<Game> = OnceLock::new();
    G.get_or_init(load)
}

// ---- times: Python's naive UTC datetimes as ISO strings, kept as microseconds since 1970 ----

fn days_from_civil(y: i64, m: i64, d: i64) -> i64 {
    let y = if m <= 2 { y - 1 } else { y };
    let era = if y >= 0 { y } else { y - 399 } / 400;
    let yoe = y - era * 400;
    let doy = (153 * (if m > 2 { m - 3 } else { m + 9 }) + 2) / 5 + d - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    era * 146097 + doe - 719468
}

fn civil_from_days(z: i64) -> (i64, i64, i64) {
    let z = z + 719468;
    let era = if z >= 0 { z } else { z - 146096 } / 146097;
    let doe = z - era * 146097;
    let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    let y = yoe + era * 400;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let d = doy - (153 * mp + 2) / 5 + 1;
    let m = if mp < 10 { mp + 3 } else { mp - 9 };
    (if m <= 2 { y + 1 } else { y }, m, d)
}

/// "2026-11-19T17:14:17.899718" or "2026-11-19 17:14:17" -> microseconds since 1970
pub fn parse_iso(s: &str) -> Option<i64> {
    let b = s.as_bytes();
    if b.len() < 10 {
        return None;
    }
    let n = |a: usize, z: usize| s.get(a..z)?.parse::<i64>().ok();
    let (y, mo, d) = (n(0, 4)?, n(5, 7)?, n(8, 10)?);
    let (mut h, mut mi, mut se, mut us) = (0, 0, 0, 0);
    if b.len() >= 16 {
        h = n(11, 13)?;
        mi = n(14, 16)?;
        if b.len() >= 19 {
            se = n(17, 19)?;
            if b.len() > 20 && b[19] == b'.' {
                let frac = &s[20..];
                let digits: String = frac.chars().take_while(|c| c.is_ascii_digit()).take(6).collect();
                us = format!("{:0<6}", digits).parse::<i64>().ok()?;
            }
        }
    }
    Some((days_from_civil(y, mo, d) * 86400 + h * 3600 + mi * 60 + se) * 1_000_000 + us)
}

/// Python's datetime.isoformat() for a naive datetime: microseconds only when they are not zero
pub fn iso(us: i64) -> String {
    let secs = us.div_euclid(1_000_000);
    let micro = us.rem_euclid(1_000_000);
    let (y, m, d) = civil_from_days(secs.div_euclid(86400));
    let sod = secs.rem_euclid(86400);
    let base = format!("{:04}-{:02}-{:02}T{:02}:{:02}:{:02}", y, m, d, sod / 3600, (sod % 3600) / 60, sod % 60);
    if micro == 0 {
        base
    } else {
        format!("{}.{:06}", base, micro)
    }
}

pub fn secs(a: i64, b: i64) -> f64 {
    (a - b) as f64 / 1e6
}

/// Python's round(x, ndigits) (correctly rounded decimal, ties to even)
pub fn round(x: f64, nd: usize) -> f64 {
    format!("{:.*}", nd, x).parse().unwrap_or(x)
}

/// Python's round(x, -3)
pub fn round_thousands(x: f64) -> f64 {
    let q = x / 1000.0;
    let r = q.round();
    let r = if (q - q.trunc()).abs() == 0.5 { 2.0 * (q / 2.0).round() } else { r };
    r * 1000.0
}

pub fn price(g: &Game, item: &str) -> f64 {
    *g.prices.get(item).unwrap_or(&0.0)
}

/// Python's round(x) for an int result (ties to even)
pub fn round_int(x: f64) -> i64 {
    x.round_ties_even() as i64
}

/// Python's round(x, -2)
pub fn round_hundreds(x: f64) -> f64 {
    (x / 100.0).round_ties_even() * 100.0
}
