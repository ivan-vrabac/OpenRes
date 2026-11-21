//! The economy of a company: what the hexes and plants make (collect), and the answer of /api/v3/state.
//! A line-by-line port of systems/company.py (collect, add_stock, output_factor, income_per_hour, supplies_view, ...)
//! and systems/production.py (run_plants); the differential test compares every answer with the Python server's.
use crate::game::*;
use crate::tables::*;
use serde_json::{json, Map, Value};
use spacetimedb::{Local, Table};
use std::collections::HashMap;

pub struct Co {
    pub hid: String,
    pub st: CoState,
    pub st0: CoState,
    pub mv: Option<CoMoves>,
    pub hexes: Vec<CoHexes>,
    pub sups: Vec<CoSupervisors>,
    pub sups0: Vec<CoSupervisors>,
    pub supplies: Vec<CoSupplies>,
    pub edu: Vec<CoEducation>,
    pub stock: Vec<CoStock>,
    pub stock0: Vec<CoStock>,
    pub carry: Vec<CoCarry>,
    pub carry0: Vec<CoCarry>,
    pub plants: Vec<CoPlants>,
    pub gone_hexes: Vec<u64>,
    pub gone_edu: Vec<u64>,
    pub luxury_made: f64,
    pub new_hexes: Vec<CoHexes>,
    pub moved: Option<MoveDone>,
}

/// a Campus move that finished in this collect (save writes the rest: the move row, the country, the log)
pub struct MoveDone {
    pub lat: f64,
    pub lng: f64,
    pub cc: Option<String>,
    pub now: i64,
}

pub fn load(db: &Local, hid: &str) -> Option<Co> {
    let st = db.co_state().hid().find(&hid.to_string())?;
    let hid = hid.to_string();
    let mut sups: Vec<CoSupervisors> = db.co_supervisors().hid().filter(&hid).collect();
    sups.sort_by_key(|s| s.id);
    let mut supplies: Vec<CoSupplies> = db.co_supplies().hid().filter(&hid).collect();
    supplies.sort_by(|a, b| a.need.cmp(&b.need));
    let mut stock: Vec<CoStock> = db.co_stock().hid().filter(&hid).collect();
    stock.sort_by(|a, b| a.item.cmp(&b.item));
    let mut carry: Vec<CoCarry> = db.co_carry().hid().filter(&hid).collect();
    carry.sort_by(|a, b| a.item.cmp(&b.item));
    let mut hexes: Vec<CoHexes> = crate::hexstore::hexes_of(db, &hid);
    hexes.sort_by_key(|h| h.id);
    let mut edu: Vec<CoEducation> = db.co_education().hid().filter(&hid).collect();
    edu.sort_by_key(|e| e.id);
    let plants: Vec<CoPlants> = db.co_plants().hid().filter(&hid).collect();
    Some(Co {
        mv: db.co_moves().hid().find(&hid),
        st0: st.clone(),
        st,
        hexes,
        sups0: sups.clone(),
        sups,
        supplies,
        edu,
        stock0: stock.clone(),
        stock,
        carry0: carry.clone(),
        carry,
        plants,
        hid,
        gone_hexes: vec![],
        gone_edu: vec![],
        luxury_made: 0.0,
        new_hexes: vec![],
        moved: None,
    })
}

// ---- stock and storage -------------------------------------------------------------------------------------------

pub fn stock_units(g: &Game, item: &str, qty: f64) -> f64 {
    if item == "ta180m" {
        0.0
    } else if item == g.energy {
        qty / 1000.0
    } else {
        qty
    }
}

pub fn used(g: &Game, co: &Co) -> f64 {
    let mut s = 0.0;
    for r in &co.stock {
        s += stock_units(g, &r.item, r.qty);
    }
    s
}

pub fn capacity(g: &Game, level: i64) -> f64 {
    *g.storage_capacity.get(&level).unwrap_or(&0.0)
}

pub fn free_units(g: &Game, co: &Co, level: i64) -> f64 {
    (capacity(g, level) - used(g, co)).max(0.0)
}

pub fn room(g: &Game, co: &Co, level: i64, item: &str) -> f64 {
    if item == "ta180m" {
        return f64::INFINITY;
    }
    let free = free_units(g, co, level);
    if item == g.energy {
        free * 1000.0
    } else {
        free
    }
}

fn stock_qty(co: &Co, item: &str) -> f64 {
    co.stock.iter().find(|r| r.item == item).map(|r| r.qty).unwrap_or(0.0)
}

/// add whole units to storage up to its limit; a part of a unit waits in the carry (owner 2026-11-13)
pub fn add_stock(g: &Game, co: &mut Co, item: &str, qty: f64, level: i64) -> f64 {
    let carry_frac = co.carry.iter().find(|r| r.item == item).map(|r| r.frac).unwrap_or(0.0);
    let total = carry_frac + qty.max(0.0);
    let whole = (total + 1e-9).floor();
    let mut frac = (total - whole).max(0.0);
    if frac < 1e-9 {
        frac = 0.0;
    }
    match co.carry.iter_mut().find(|r| r.item == item) {
        Some(r) => r.frac = frac,
        None => {
            co.carry.push(CoCarry { id: 0, hid: co.hid.clone(), item: item.to_string(), frac });
            co.carry.sort_by(|a, b| a.item.cmp(&b.item));
        }
    }
    let fit = whole.min(room(g, co, level, item)).max(0.0);
    if fit > 0.0 {
        match co.stock.iter_mut().find(|r| r.item == item) {
            Some(r) => r.qty += fit,
            None => {
                co.stock.push(CoStock { id: 0, hid: co.hid.clone(), item: item.to_string(), qty: fit });
                co.stock.sort_by(|a, b| a.item.cmp(&b.item));
            }
        }
    }
    fit
}

fn take_stock(co: &mut Co, item: &str, qty: f64) {
    if let Some(r) = co.stock.iter_mut().find(|r| r.item == item) {
        r.qty = (r.qty - qty).max(0.0);
    }
}

// ---- rates, efficiency, supplies ---------------------------------------------------------------------------------

pub fn rate_per_hour(g: &Game, op: &str, item: &str, quality: i64) -> f64 {
    let q = quality as f64;
    if item == g.energy {
        let kwh = if op == "solar_farm" { g.solar_kwh } else { g.wind_kwh };
        return kwh * 1000.0 * q / 100.0;
    }
    g.raw.get(item).map(|r| r.0).unwrap_or(0.0) * q / 100.0
}

pub fn efficiency(g: &Game, st: &CoState, now: i64) -> f64 {
    let _ = g;
    let last = st.last_visit.as_deref().and_then(parse_iso).unwrap_or(now);
    let days = secs(now, last) / 86400.0;
    let missed = ((days / 7.0).floor() as i64).max(0);
    (1.0 - 0.10 * missed as f64).max(0.30)
}

pub fn supply_fills(g: &Game, co: &Co, now: i64) -> Vec<(String, f64)> {
    let mut out = vec![];
    for r in &co.supplies {
        if !g.needs.iter().any(|n| n.key == r.need) {
            continue;
        }
        let at = parse_iso(&r.at).unwrap_or(now);
        out.push((r.need.clone(), (r.fill - secs(now, at) / 86400.0 / g.supply_days).max(0.0)));
    }
    out
}

fn bonus_of(g: &Game, fill: f64) -> f64 {
    if fill > 0.0 {
        g.supply_bonus
    } else {
        0.0
    }
}

pub fn supplies_bonus(g: &Game, co: &Co, level: i64, now: i64) -> f64 {
    let mut s = 0.0;
    for (need, fill) in supply_fills(g, co, now) {
        let lvl = g.needs.iter().find(|n| n.key == need).map(|n| n.level).unwrap_or(0);
        if lvl <= level {
            s += bonus_of(g, fill);
        }
    }
    s
}

pub fn output_factor(g: &Game, co: &Co, now: i64) -> f64 {
    efficiency(g, &co.st, now) * (1.0 + g.dm_bonus * co.st.dm_level as f64) * (1.0 + supplies_bonus(g, co, co.st.campus_level, now))
}

fn boost(g: &Game, edu: Option<i64>) -> f64 {
    1.0 + edu.map(|e| *g.edu_boost.get(&e).unwrap_or(&0.0)).unwrap_or(0.0)
}

/// the education steps of the supervisors on a hex (LEFT JOIN: one row without a supervisor)
fn hex_edus(co: &Co, hex_id: u64) -> Vec<Option<i64>> {
    let v: Vec<Option<i64>> = co.sups.iter().filter(|s| s.hex_id == Some(hex_id)).map(|s| Some(s.edu)).collect();
    if v.is_empty() {
        vec![None]
    } else {
        v
    }
}

/// (op, item, edu, sum of quality) of the hexes leased the whole time: the GROUP BY of collect() and income_per_hour()
fn aggregates(co: &Co, now_iso: &str) -> Vec<(String, String, Option<i64>, i64)> {
    let mut m: HashMap<(String, String, Option<i64>), i64> = HashMap::new();
    for h in &co.hexes {
        if h.op == "campus" {
            continue;
        }
        if let Some(l) = &h.lease_until {
            if l.as_str() < now_iso {
                continue;
            }
        }
        for e in hex_edus(co, h.id) {
            *m.entry((h.op.clone(), h.item.clone().unwrap_or_default(), e)).or_insert(0) += h.quality;
        }
    }
    let mut v: Vec<_> = m.into_iter().map(|((a, b, c), q)| (a, b, c, q)).collect();
    v.sort_by(|a, b| (&a.0, &a.1, a.2).cmp(&(&b.0, &b.1, b.2)));
    v
}

pub fn income_per_hour(g: &Game, co: &Co, now: i64) -> Vec<(String, f64)> {
    let eff = output_factor(g, co, now);
    let mut out: Vec<(String, f64)> = vec![];
    for (op, item, edu, q) in aggregates(co, &iso(now)) {
        let add = rate_per_hour(g, &op, &item, q) * boost(g, edu) * eff;
        match out.iter_mut().find(|r| r.0 == item) {
            Some(r) => r.1 += add,
            None => out.push((item, add)),
        }
    }
    out
}

// ---- plants (production.run_plants) ------------------------------------------------------------------------------

pub fn units(g: &Game, item: &str, qty: f64) -> f64 {
    if item == g.energy {
        qty * 1000.0
    } else {
        qty
    }
}

pub fn mix_of(g: &Game, key: &str, p: &CoPlants) -> Vec<usize> {
    let count = g.factories[key].recipes.len() as i64;
    let mut chosen: Vec<i64> = vec![];
    let mut ok = true;
    for x in p.mix.clone().unwrap_or_default().split(',') {
        if x.is_empty() {
            continue;
        }
        match x.trim().parse::<i64>() {
            Ok(v) => chosen.push(v),
            Err(_) => {
                ok = false;
                break;
            }
        }
    }
    if !ok {
        chosen.clear();
    }
    let mut seen: Vec<i64> = vec![];
    for c in chosen {
        if !seen.contains(&c) && c >= 0 && c < count {
            seen.push(c);
        }
    }
    if seen.is_empty() {
        vec![p.recipe.max(0).min(count - 1) as usize]
    } else {
        seen.into_iter().map(|v| v as usize).collect()
    }
}

/// (inputs, (out, qty), hours, kwh) of one level of a plant, scaled
pub fn batch(g: &Game, key: &str, recipe: usize) -> (Vec<(String, f64)>, (String, f64), f64, f64) {
    let f = &g.factories[key];
    let r = &f.recipes[recipe];
    let s = f.scale;
    (r.inputs.iter().map(|(i, q)| (i.clone(), q * s)).collect(), (r.out.clone(), r.qty * s), r.hours, r.kwh * s)
}

fn run_plants(g: &Game, co: &mut Co, hours: f64, eff: f64) {
    if hours <= 0.0 || co.plants.is_empty() {
        return;
    }
    let level = co.st.storage_level;
    let mut have: HashMap<String, f64> = co.stock.iter().map(|r| (r.item.clone(), r.qty)).collect();
    let plants = co.plants.clone();
    let mut jobs: Vec<(String, usize, f64)> = vec![];
    for key in &g.plant_order {
        if let Some(p) = plants.iter().find(|p| &p.key == key) {
            if p.running != 0 {
                let m = mix_of(g, key, p);
                let n = m.len() as f64;
                for i in m {
                    jobs.push((key.clone(), i, 1.0 / n));
                }
            }
        }
    }
    for (key, recipe, share) in jobs {
        let p = plants.iter().find(|p| p.key == key).unwrap();
        let (inputs, (out, qty), bh, kwh) = batch(g, &key, recipe);
        let mut n = p.level as f64 * hours / bh * eff * share;
        for (item, q) in &inputs {
            n = n.min(have.get(item).copied().unwrap_or(0.0) / q);
        }
        if kwh != 0.0 {
            n = n.min(have.get(&g.energy).copied().unwrap_or(0.0) / units(g, &g.energy, kwh));
        }
        let mut net = stock_units(g, &out, units(g, &out, qty));
        for (i, q) in &inputs {
            net -= stock_units(g, i, units(g, i, *q));
        }
        net -= kwh;
        if net > 1e-9 {
            n = n.min(free_units(g, co, level).max(0.0) / net);
        }
        if n <= 1e-9 {
            continue;
        }
        for (item, q) in &inputs {
            take_stock(co, item, q * n);
            *have.entry(item.clone()).or_insert(0.0) -= q * n;
        }
        if kwh != 0.0 {
            take_stock(co, &g.energy, units(g, &g.energy, kwh) * n);
            *have.entry(g.energy.clone()).or_insert(0.0) -= units(g, &g.energy, kwh) * n;
        }
        let made = add_stock(g, co, &out, units(g, &out, qty) * n, level);
        *have.entry(out.clone()).or_insert(0.0) += made;
        if out == "ta180m" {
            co.luxury_made += made;
        }
    }
}

// ---- collect -----------------------------------------------------------------------------------------------------

/// the move is finished: the Campus's 7 hexes are now at the new place (company.finish_move)
fn finish_move(co: &mut Co, mv: &CoMoves, done: i64, now: i64) {
    let old: Vec<u64> = co.hexes.iter().filter(|h| h.op == "campus").map(|h| h.id).collect();
    co.gone_hexes.extend(old.iter().copied());
    co.hexes.retain(|h| h.op != "campus");
    let ids: Vec<u64> = mv.ids.split(',').filter_map(|x| x.parse().ok()).collect();
    for (k, (a, b)) in crate::wsync::compound_cells(mv.lat, mv.lng).into_iter().enumerate() {
        let h = CoHexes { id: ids.get(k).copied().unwrap_or(0), hid: co.hid.clone(), lat: a, lng: b, op: "campus".to_string(), item: None, quality: 0, built_at: iso(done), lease_until: None };
        co.new_hexes.push(h);
    }
    co.st.campus_lat = Some(mv.lat);
    co.st.campus_lng = Some(mv.lng);
    co.st.last_move = Some(iso(done));
    if let Some(cc) = &mv.cc {
        co.st.campus_cc = Some(cc.clone());
    }
    co.moved = Some(MoveDone { lat: mv.lat, lng: mv.lng, cc: mv.cc.clone(), now });
    co.mv = None;
}

/// Add what the hexes made since the last collection; hand expired hexes back.
pub fn collect(g: &Game, co: &mut Co, now: i64, played: bool) -> bool {
    let now_iso = iso(now);
    let last = co.st.last_collect.as_deref().and_then(parse_iso).unwrap_or(now);
    let mut moved_at: Option<i64> = None;
    let had_move = co.mv.is_some();
    if let Some(mv) = co.mv.clone() {
        let done = parse_iso(&mv.started_at).unwrap_or(now) + (g.move_hours * 3600.0 * 1e6) as i64;
        if done <= now {
            finish_move(co, &mv, done, now);
            moved_at = Some(done);
        }
    }
    if secs(now, last) >= 1.0 {
        let eff = output_factor(g, co, now);
        // finish_education
        let due: Vec<CoEducation> = co.edu.iter().filter(|e| e.finish_at.as_str() <= now_iso.as_str()).cloned().collect();
        for e in due {
            if let Some(s) = co.sups.iter_mut().find(|s| s.id == e.sup_id) {
                s.edu = e.to_step;
            }
            co.gone_edu.push(e.id);
            co.edu.retain(|x| x.id != e.id);
        }
        let mut made: Vec<(String, f64)> = vec![];
        let full = secs(now, last) / 3600.0;
        for (op, item, edu, q) in aggregates(co, &now_iso) {
            let add = rate_per_hour(g, &op, &item, q) * boost(g, edu) * full;
            match made.iter_mut().find(|r| r.0 == item) {
                Some(r) => r.1 += add,
                None => made.push((item, add)),
            }
        }
        // the hexes whose lease ran out meanwhile count up to its end
        let expired: Vec<CoHexes> =
            co.hexes.iter().filter(|h| h.op != "campus" && h.lease_until.as_deref().map(|l| l < now_iso.as_str()).unwrap_or(false)).cloned().collect();
        for h in expired {
            let end = parse_iso(h.lease_until.as_deref().unwrap()).unwrap_or(now);
            let hours = secs(now.min(end), last) / 3600.0;
            if hours <= 0.0 {
                continue;
            }
            for e in hex_edus(co, h.id) {
                let add = rate_per_hour(g, &h.op, h.item.as_deref().unwrap_or(""), h.quality) * boost(g, e) * hours;
                let item = h.item.clone().unwrap_or_default();
                match made.iter_mut().find(|r| r.0 == item) {
                    Some(r) => r.1 += add,
                    None => made.push((item, add)),
                }
            }
        }
        let level = co.st.storage_level;
        for (item, q) in made {
            add_stock(g, co, &item, q * eff, level);
        }
        let plant_from = if had_move { moved_at.map(|m| m.max(last)).unwrap_or(now) } else { last };
        run_plants(g, co, (secs(now, plant_from) / 3600.0).max(0.0), eff);
        let seen = co.st.played_at.as_deref().and_then(parse_iso);
        if played && (seen.is_none() || secs(now, seen.unwrap()) >= g.played_guard_s) {
            co.st.last_collect = Some(now_iso.clone());
            co.st.played_at = Some(now_iso.clone());
        } else {
            co.st.last_collect = Some(now_iso.clone());
        }
    }
    // leases that ran out are handed back (their output was counted above)
    let gone: Vec<u64> = co.hexes.iter().filter(|h| h.op != "campus" && h.lease_until.as_deref().map(|l| l < now_iso.as_str()).unwrap_or(false)).map(|h| h.id).collect();
    if !gone.is_empty() {
        for id in &gone {
            co.gone_hexes.push(*id);
        }
        co.hexes.retain(|h| !gone.contains(&h.id));
        let ids: Vec<u64> = co.hexes.iter().map(|h| h.id).collect();
        for s in co.sups.iter_mut() {
            if let Some(hx) = s.hex_id {
                if !ids.contains(&hx) {
                    s.hex_id = None;
                }
            }
        }
    }
    true
}

/// write back what collect changed
pub fn save(db: &Local, co: &Co) {
    db.co_state().hid().update(co.st.clone());
    for r in &co.stock {
        if r.id == 0 {
            db.co_stock().insert(r.clone());
        } else if co.stock0.iter().find(|o| o.id == r.id).map(|o| o.qty != r.qty).unwrap_or(true) {
            db.co_stock().id().update(r.clone());
        }
    }
    for r in &co.carry {
        if r.id == 0 {
            db.co_carry().insert(r.clone());
        } else if co.carry0.iter().find(|o| o.id == r.id).map(|o| o.frac != r.frac).unwrap_or(true) {
            db.co_carry().id().update(r.clone());
        }
    }
    let mut map_changed = !co.gone_hexes.is_empty() || !co.new_hexes.is_empty();
    for s in &co.sups {
        if co.sups0.iter().find(|o| o.id == s.id).map(|o| o.edu != s.edu || o.hex_id != s.hex_id).unwrap_or(true) {
            db.co_supervisors().id().update(s.clone());
            map_changed = true;
        }
    }
    if map_changed {
        crate::outbox::touch(db, &co.hid);
    }
    for id in &co.gone_edu {
        db.co_education().id().delete(*id);
    }
    for id in &co.gone_hexes {
        crate::hexstore::delete(db, *id);
    }
    for h in &co.new_hexes {
        let mut h = h.clone();
        if h.id == 0 {
            h.id = crate::writes::next_hex_id_p(db);
        }
        crate::hexstore::insert(db, h);
    }
    if let Some(m) = &co.moved {
        db.co_moves().hid().delete(&co.hid);
        if let (Some(cc), Some(mut p)) = (&m.cc, db.players().hid().find(&co.hid)) {
            p.country_code = Some(cc.clone());
            db.players().hid().update(p);
        }
        crate::writes::emit(db, m.now, "campus_moved", &co.hid, json!({}), false);
        crate::ach::facts_edit(db, &co.hid, |f| f.moves_events += 1);
        crate::outbox::log_(db, m.now, &co.hid, "campus_moved", json!({"lat": m.lat, "lng": m.lng}));
        crate::outbox::touch(db, &co.hid);
    }
    if co.luxury_made > 0.0 {
        match db.co_luxury().hid().find(&co.hid) {
            Some(mut l) => {
                l.produced += co.luxury_made;
                db.co_luxury().hid().update(l);
            }
            None => {
                db.co_luxury().insert(CoLuxury { hid: co.hid.clone(), produced: co.luxury_made, invested: 0.0 });
            }
        }
    }
}

/// collect_read: an answer that only shows things accepts what was collected at most READ_FRESH_S ago
/// a player who never opened the game has no company row yet: made on the first request (company.state_row)
pub fn ensure_state(db: &Local, hid: &str, now: i64) {
    if db.co_state().hid().find(&hid.to_string()).is_some() {
        return;
    }
    let Some(mut p) = db.players().hid().find(&hid.to_string()) else { return };
    let t = iso(now);
    db.co_state().insert(CoState {
        hid: hid.to_string(), campus_level: 0, campus_lat: None, campus_lng: None, storage_level: 1, last_visit: Some(t.clone()), last_collect: Some(t),
        survey_lat: None, survey_lng: None, survey_r: None, survey_at: None, survey_next: None, ta_mg: 0.0, dm_level: 0, streak_day: 0, streak_last: None,
        last_move: None, surveys: 0, visit_at: None, streak_best: 0, campus_cc: None, tutorial_seen: 0, tutorial_at: None, played_at: None, bulk_cancel: None,
    });
    p.credits = crate::ach::data().start_credits as i64;
    db.players().hid().update(p);
}

pub fn collect_read(g: &Game, db: &Local, hid: &str, now: i64) -> Option<(Co, bool)> {
    ensure_state(db, hid, now);
    let mut co = load(db, hid)?;
    let now_iso = iso(now);
    let last = co.st.last_collect.as_deref().and_then(parse_iso);
    let fresh = match last {
        Some(l) => {
            let d = secs(now, l);
            d >= 0.0
                && d < g.read_fresh_s
                && co.mv.is_none()
                && !co.hexes.iter().any(|h| h.op != "campus" && h.lease_until.as_deref().map(|x| x < now_iso.as_str()).unwrap_or(false))
                && !co.edu.iter().any(|e| e.finish_at.as_str() <= now_iso.as_str())
        }
        None => false,
    };
    if fresh {
        return Some((co, true));
    }
    let ok = collect(g, &mut co, now, true);
    if ok {
        save(db, &co);
        crate::sched::storage_notices(g, db, &co, now);
    }
    Some((co, ok))
}

// ---- the state answer --------------------------------------------------------------------------------------------

fn num_map(v: Vec<(String, f64)>) -> Value {
    let mut m = Map::new();
    for (k, x) in v {
        m.insert(k, json!(x));
    }
    Value::Object(m)
}

pub fn supplies_view(g: &Game, co: &Co, level: i64, now: i64) -> Value {
    let fills = supply_fills(g, co, now);
    let value = *g.bar_value.get(&level.max(1)).unwrap_or(&0.0);
    let mut needs = vec![];
    for n in &g.needs {
        let fill = if n.level <= level { fills.iter().find(|f| f.0 == n.key).map(|f| f.1).unwrap_or(0.0) } else { 0.0 };
        let goods: Vec<Value> = n
            .goods
            .iter()
            .map(|i| json!({"item": i, "name": g.names[i], "full": (value / price(g, i)).ceil() as i64, "from": g.item_level[i]}))
            .collect();
        let empty_us = (fill * g.supply_days * 86400.0 * 1e6).round() as i64;
        needs.push(json!({"key": n.key, "name": n.name, "from": n.level, "open": n.level <= level, "fill": round(fill, 4),
            "bonus": bonus_of(g, fill), "daysLeft": round(fill * g.supply_days, 1),
            "emptyAt": format!("{}Z", iso(now + empty_us)), "goods": goods}));
    }
    let bonus: f64 = needs.iter().map(|n| n["bonus"].as_f64().unwrap()).sum();
    let from = g.needs.iter().map(|n| n.level).min().unwrap_or(1);
    json!({"bonus": bonus, "max": g.supply_bonus * g.needs.len() as f64, "each": g.supply_bonus, "days": g.supply_days,
           "fullAbove": 0.5, "from": from, "needs": needs})
}

pub fn state_json(g: &Game, co: &Co, credits: i64, catalog_v: &str, now: i64) -> Value {
    let st = &co.st;
    let lv = st.campus_level;
    let now_iso = iso(now);
    let non_campus: Vec<&CoHexes> = co.hexes.iter().filter(|h| h.op != "campus").collect();
    let in30 = iso(now + 30 * 86400 * 1_000_000);
    let expiring = non_campus.iter().filter(|h| h.lease_until.as_deref().map(|l| l < in30.as_str()).unwrap_or(false)).count();
    let _ = now_iso;
    let campus = if lv > 0 {
        let stage = g.stages.iter().filter(|s| lv >= s.0).last().map(|s| s.1.clone()).unwrap_or_default();
        let next_visit = st.visit_at.as_deref().and_then(parse_iso).map(|v| v + (g.visit_every_hours * 3600.0 * 1e6) as i64).filter(|n| *n > now).map(iso);
        let moving = co.mv.as_ref().map(|m| {
            let fin = parse_iso(&m.started_at).unwrap_or(now) + (g.move_hours * 3600.0 * 1e6) as i64;
            json!({"lat": m.lat, "lng": m.lng, "finish": iso(fin)})
        });
        let next_move = st
            .last_move
            .as_deref()
            .and_then(parse_iso)
            .map(|l| l + (g.move_every_days * 86400.0 * 1e6) as i64)
            .filter(|n| *n > now)
            .map(iso);
        let next = if lv < g.campus_max { g.campus_upgrade.get(&lv).cloned().unwrap_or(Value::Null) } else { Value::Null };
        json!({"level": lv, "lat": st.campus_lat, "lng": st.campus_lng, "stage": stage, "nextVisit": next_visit,
               "efficiency": efficiency(g, st, now), "lastVisit": st.last_visit, "research": st.dm_level as f64 * g.dm_bonus,
               "supplies": supplies_view(g, co, lv, now), "next": next, "moving": moving, "nextMove": next_move})
    } else {
        Value::Null
    };
    let survey = if st.survey_at.is_some() {
        json!({"lat": st.survey_lat, "lng": st.survey_lng, "radius": st.survey_r, "at": st.survey_at})
    } else {
        Value::Null
    };
    let mut stock = Map::new();
    for r in &co.stock {
        stock.insert(r.item.clone(), json!(r.qty));
    }
    let level = st.storage_level;
    let appointed = co.sups.iter().filter(|s| s.hex_id.is_some()).count();
    json!({"err": 0, "credits": credits, "campus": campus, "catalogV": catalog_v,
           "tutorial": {"seen": st.tutorial_seen, "at": st.tutorial_at},
           "storage": {"level": level, "capacity": capacity(g, level), "used": round(used(g, co), 3),
                       "nextCost": g.storage_upgrade_cost.get(&level).copied().unwrap_or(0.0), "nextCapacity": capacity(g, level + 1)},
           "stock": Value::Object(stock), "incomePerHour": num_map(income_per_hour(g, co, now)),
           "hexes": non_campus.len(), "maxHexes": g.max_hexes, "expiringSoon": expiring,
           "survey": survey, "surveyNext": st.survey_next,
           "surveyMaxRadius": g.survey_step * lv.max(1), "supervisors": lv * g.supervisors_per_level, "appointed": appointed})
}

pub fn stock_qty_of(co: &Co, item: &str) -> f64 {
    stock_qty(co, item)
}
