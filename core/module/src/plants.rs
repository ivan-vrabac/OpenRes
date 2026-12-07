//! /api/v3/plants: the plants of a company with the part of its rate each recipe runs at right now.
//! A port of production.py (plants, plant_info, running_parts, value_now, kwh_target, ready_recipes).
use crate::economy::*;
use crate::game::*;
use crate::tables::CoPlants;
use serde_json::{json, Map, Value};
use std::collections::HashMap;

const STOCKED_SECONDS: f64 = 15.0;

pub(crate) fn untradable(item: &str) -> bool {
    item == "ta180m"
}

fn kwh_target(g: &Game, key: &str, p: Option<&CoPlants>) -> f64 {
    let Some(p) = p else { return 0.0 };
    if p.running == 0 {
        return 0.0;
    }
    let mix = mix_of(g, key, p);
    let mut total = 0.0;
    for &i in &mix {
        let (_inputs, _out, hours, kwh) = batch(g, key, i);
        total += kwh * p.level as f64 / hours / mix.len() as f64;
    }
    total
}

pub(crate) fn ready_recipes(g: &Game, key: &str, p: &CoPlants, stock: &HashMap<String, f64>) -> Vec<usize> {
    if p.running == 0 {
        return vec![];
    }
    let mut ready = vec![];
    for i in mix_of(g, key, p) {
        let (inputs, _out, _hours, kwh) = batch(g, key, i);
        if inputs.iter().all(|(item, _)| stock.get(item).copied().unwrap_or(0.0) > 0.0)
            && (kwh == 0.0 || stock.get(&g.energy).copied().unwrap_or(0.0) > 0.0)
        {
            ready.push(i);
        }
    }
    ready
}

pub(crate) fn value_now(g: &Game, key: &str, p: &CoPlants, stock: &HashMap<String, f64>, parts: Option<&HashMap<usize, f64>>) -> f64 {
    let mix = mix_of(g, key, p);
    let mut total = 0.0;
    let list: Vec<usize> = if parts.is_some() { mix.clone() } else { ready_recipes(g, key, p, stock) };
    for i in list {
        let (_inputs, (o, qty), hours, _kwh) = batch(g, key, i);
        if !untradable(&o) {
            let part = parts.map(|m| m.get(&i).copied().unwrap_or(0.0)).unwrap_or(1.0);
            total += p.level as f64 * qty / hours / mix.len() as f64 * price(g, &o) * part;
        }
    }
    total
}

/// {plant key: {recipe index: the part (0 to 1) of its rate the recipe runs at right now}}, a dry run of run_plants
pub(crate) fn running_parts(g: &Game, co: &Co, now: i64, stock: &HashMap<String, f64>) -> HashMap<String, HashMap<usize, f64>> {
    let eff = output_factor(g, co, now);
    let income = income_per_hour(g, co, now);
    let free = free_units(g, co, co.st.storage_level);
    let mut jobs: Vec<(String, usize, f64)> = vec![];
    for key in &g.plant_order {
        if let Some(p) = co.plants.iter().find(|p| &p.key == key) {
            if p.running != 0 {
                let m = mix_of(g, key, p);
                let n = m.len() as f64;
                for i in m {
                    jobs.push((key.clone(), i, 1.0 / n));
                }
            }
        }
    }
    let mut parts: HashMap<String, HashMap<usize, f64>> = HashMap::new();
    let mut made_before: Vec<((String, usize), (String, f64))> = vec![];
    for _round in 0..3 {
        let mut flow: HashMap<String, f64> = income.iter().cloned().collect();
        for (_k, (item, per_hour)) in &made_before {
            *flow.entry(item.clone()).or_insert(0.0) += per_hour;
        }
        let mut made_now: Vec<((String, usize), (String, f64))> = vec![];
        for (key, recipe, share) in &jobs {
            let p = co.plants.iter().find(|p| &p.key == key).unwrap();
            let (inputs, (out, qty), bh, kwh) = batch(g, key, *recipe);
            let full = p.level as f64 / bh * eff * share;
            if let Some((_k, (item, per_hour))) = made_before.iter().find(|(k, _)| k.0 == *key && k.1 == *recipe) {
                *flow.entry(item.clone()).or_insert(0.0) -= per_hour;
            }
            let mut needs: Vec<(String, f64)> = inputs.iter().map(|(i, q)| (i.clone(), units(g, i, *q))).collect();
            if kwh != 0.0 {
                let e = units(g, &g.energy, kwh);
                match needs.iter_mut().find(|n| n.0 == g.energy) {
                    Some(n) => n.1 += e,
                    None => needs.push((g.energy.clone(), e)),
                }
            }
            let mut n = full;
            for (item, q) in &needs {
                if *q <= 0.0 || full <= 0.0 {
                    continue;
                }
                if stock.get(item).copied().unwrap_or(0.0) >= q * full * STOCKED_SECONDS / 3600.0 {
                    continue;
                }
                n = n.min(flow.get(item).copied().unwrap_or(0.0).max(0.0) / q);
            }
            let mut net = stock_units(g, &out, units(g, &out, qty));
            for (i, q) in &inputs {
                net -= stock_units(g, i, units(g, i, *q));
            }
            net -= kwh;
            if net > 1e-9 && free < 1.0 {
                n = 0.0;
            }
            for (item, q) in &needs {
                *flow.entry(item.clone()).or_insert(0.0) -= q * n;
            }
            let made = units(g, &out, qty) * n;
            *flow.entry(out.clone()).or_insert(0.0) += made;
            made_now.push(((key.clone(), *recipe), (out.clone(), made)));
            let part = if full > 0.0 { n / full } else { 0.0 };
            let v = if part <= 1e-9 {
                0.0
            } else if part >= 1.0 - 1e-9 {
                1.0
            } else {
                round(part, 4).max(0.0001).min(0.9999)
            };
            parts.entry(key.clone()).or_default().insert(*recipe, v);
        }
        if made_now == made_before {
            break;
        }
        made_before = made_now;
    }
    parts
}

pub fn plants_json(g: &Game, co: &Co, now: i64) -> Value {
    let stock: HashMap<String, f64> = co.stock.iter().map(|r| (r.item.clone(), r.qty)).collect();
    let parts = running_parts(g, co, now, &stock);
    let lv_campus = co.st.campus_level;
    let mut out = vec![];
    let mut kwh_total = 0.0;
    for key in &g.plant_order {
        let f = &g.factories[key];
        let p = co.plants.iter().find(|p| &p.key == key);
        let lv = p.map(|p| p.level).unwrap_or(0);
        let mut recipes = vec![];
        for i in 0..f.recipes.len() {
            let (inputs, (o, qty), hours, kwh) = batch(g, key, i);
            let mut inp = Map::new();
            for (a, b) in inputs {
                inp.insert(a, json!(b));
            }
            recipes.push(json!({"inputs": Value::Object(inp), "output": o, "qty": qty, "hours": hours, "kwh": kwh,
                                "profitPerHour": round(f.profit[i], 1)}));
        }
        let mix: Vec<usize> = match p {
            Some(p) => mix_of(g, key, p),
            None => vec![0],
        };
        let mine = parts.get(key);
        let mut live = Map::new();
        if let Some(m) = mine {
            let mut ks: Vec<_> = m.iter().collect();
            ks.sort_by_key(|(i, _)| **i);
            for (i, v) in ks {
                live.insert(i.to_string(), json!(v));
            }
        }
        let value = match p {
            Some(p) if p.running != 0 => {
                let pt = mine.filter(|m| !m.is_empty());
                round(value_now(g, key, p, &stock, pt), 0)
            }
            _ => 0.0,
        };
        // the same value-added figure the leaderboard uses, at the part of its rate the plant really runs at now
        let margin = match p {
            Some(p) if p.running != 0 => round(crate::rank::plant_margin(g, p, mine), 0),
            _ => 0.0,
        };
        out.push(json!({"key": key, "name": f.name, "unlock": f.unlock, "unlocked": lv_campus >= f.unlock, "level": lv,
                        "recipe": p.map(|p| p.recipe).unwrap_or(0), "mix": mix, "running": p.map(|p| p.running != 0).unwrap_or(false),
                        "nextCost": f.upgrade_cost.get(&lv).copied().unwrap_or(0.0), "recipes": recipes,
                        "valuePerHour": value, "marginPerHour": margin, "live": Value::Object(live)}));
        kwh_total += kwh_target(g, key, p);
    }
    json!({"err": 0, "plants": out, "kwhUsePerHour": round(kwh_total, 2)})
}
