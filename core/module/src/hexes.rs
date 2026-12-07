//! Hexes, surveys and Campus actions on the player shard (ports of company.py hex/info, hex/build, hex/renew, hex/switch,
//! hex/cancel, survey, tutorial and the map snapshot the relay copies to the world databases). What needs the world (terrain,
//! country, overlap with other companies) arrives as parameters from the gateway or is decided there first.
use crate::economy::*;
use crate::game::*;
use crate::outbox::*;
use crate::tables::*;
use crate::views::{hex_value_per_hour, lease_price, renew_factor, tier_of};
use crate::writes::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub const HEX_R: f64 = 15.0;
pub const SHARED_HEX_M: f64 = 1.0;
pub const SHARED_HEX_S: i64 = 60;   // owner 2026-11-29: 30 to 60 (keep equal to map.rs)
pub const BUILD_RANGE_M: f64 = 100.0;
pub const GPS_TOLERANCE_M: f64 = 15.0;
const TRAVEL_MAX_KMH: f64 = 1000.0;
const TRAVEL_FREE_M: f64 = 5000.0;

pub fn dist_m(lat1: f64, lng1: f64, lat2: f64, lng2: f64) -> f64 {
    let (p1, p2) = (lat1.to_radians(), lat2.to_radians());
    let (dp, dl) = (p2 - p1, (lng2 - lng1).to_radians());
    let a = (dp / 2.0).sin().powi(2) + p1.cos() * p2.cos() * (dl / 2.0).sin().powi(2);
    2.0 * 6_371_000.0 * a.sqrt().min(1.0).asin()
}

pub fn float_arg(v: Option<&str>, name: &str, default: Option<f64>, lo: f64, hi: f64) -> Result<f64, Value> {
    let x = match v.map(|s| s.trim()).filter(|s| !s.is_empty()) {
        Some(s) => s.parse::<f64>().ok(),
        None => default,
    };
    let Some(x) = x else { return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": format!("Invalid {}", name)})) };
    if !x.is_finite() {
        return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": format!("Invalid {}", name)}));
    }
    if x < lo || x > hi {
        return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": format!("{} out of range", name)}));
    }
    Ok(x)
}

pub fn build_price(g: &Game, op: &str, item: &str, level: i64) -> i64 {
    g.hexd["build_price"][op][item][level.clamp(0, 60) as usize].as_i64().unwrap_or(0)
}

fn hexd_f(g: &Game, k: &str) -> f64 {
    g.hexd[k].as_f64().unwrap_or(0.0)
}

fn names(g: &Game, item: &str) -> String {
    g.names.get(item).cloned().unwrap_or_default()
}

fn tier_unlock(g: &Game, tier: i64) -> i64 {
    g.hexd["tier_unlock"][tier.to_string()].as_i64().unwrap_or(1)
}

/// Raise 'teleport' when the position implies impossible travel, else remember it (main.check_travel); `write` false only looks
pub fn travel_check(db: &Local, hid: &str, lat: f64, lng: f64, now: i64, write: bool) -> Result<(), Value> {
    let Some(mut p) = db.players().hid().find(&hid.to_string()) else { return Ok(()) };
    if let (Some(plat), Some(plng), Some(at)) = (p.pos_lat, p.pos_lng, p.pos_at.clone()) {
        let dt_h = match parse_iso(&at) {
            Some(t) => ((now - t) as f64 / 1e6 / 3600.0).max(1e-6),
            None => 1e9,
        };
        let mut d = dist_m(plat, plng, lat, lng);
        if p.company_name == "PlayReview" || p.company_name == "AppleReview" {
            d = 0.0;
        }
        if d > TRAVEL_FREE_M && d / 1000.0 / dt_h > TRAVEL_MAX_KMH {
            // `_signal` is for the gateway: it keeps the flag for the moderators and strips the field before the app sees the answer
            let mut e = err("teleport", "Your position jumped too far too fast. Wait a moment and try again.", "your_position_jumped_too_far_too_fast_wait_a_moment_and_try", json!({}));
            e["_signal"] = json!({"kind": "teleport", "detail": format!("{:.1} km in {:.1} min ({:.0} km/h) from {:.4},{:.4}", d / 1000.0, dt_h * 60.0, d / 1000.0 / dt_h, plat, plng), "lat": lat, "lng": lng});
            return Err(e);
        }
    }
    if write {
        p.pos_lat = Some(lat);
        p.pos_lng = Some(lng);
        p.pos_at = Some(iso(now));
        db.players().hid().update(p);
    }
    Ok(())
}

/// the app on a real device check (Play Integrity); enforced only when the account endpoints are ported and it is switched on
pub fn integrity_require(_db: &Local, _hid: &str) -> Result<(), Value> {
    Ok(())
}

fn in_reach(lat: f64, lng: f64, plat: f64, plng: f64) -> Result<(), Value> {
    let d = dist_m(lat, lng, plat, plng);
    if d > BUILD_RANGE_M + GPS_TOLERANCE_M {
        return Err(err("range", &format!("Too far: build within {} m of where you stand ({:.0} m)", BUILD_RANGE_M as i64, d), "too_far_to_build", json!({"range": BUILD_RANGE_M as i64, "distance": format!("{:.0}", d)})));
    }
    Ok(())
}

// ---- map snapshot (read by the relay) -----------------------------------------------------------------------------------

pub fn map_snapshot(db: &Local, hid: &str) -> Value {
    let Some(p) = db.players().hid().find(&hid.to_string()) else { return Value::Null };
    let st = db.co_state().hid().find(&hid.to_string());
    let sups: Vec<CoSupervisors> = db.co_supervisors().hid().filter(&hid.to_string()).collect();
    let hexes: Vec<Value> = crate::hexstore::hexes_of(db, hid).into_iter().map(|h| {
        let edu = sups.iter().filter(|s| s.hex_id == Some(h.id)).map(|s| s.edu).max().unwrap_or(-1);
        json!({"id": h.id, "lat": h.lat, "lng": h.lng, "op": h.op, "item": h.item, "quality": h.quality, "lease_until": h.lease_until, "built_at": h.built_at, "edu": edu})
    }).collect();
    let campus = st.as_ref().filter(|s| s.campus_level > 0 && s.campus_lat.is_some()).map(|s| json!({"level": s.campus_level, "lat": s.campus_lat, "lng": s.campus_lng}));
    let mv = db.co_moves().hid().find(&hid.to_string()).map(|m| json!({"lat": m.lat, "lng": m.lng}));
    json!({"hid": hid, "name": p.company_name, "xp": p.xp, "created_at": p.created_at, "campus": campus, "move": mv, "hexes": hexes})
}

/// the companies that changed since a sequence number
pub fn outbox_since(db: &Local, since: u64, limit: usize) -> Value {
    let mut rows: Vec<OutboxDirty> = db.outbox_dirty().seq().filter(since + 1..).collect();
    rows.sort_by_key(|r| r.seq);
    rows.truncate(limit);
    Value::Array(rows.iter().map(|r| json!({"hid": r.hid, "seq": r.seq, "mask": r.mask})).collect())
}

// ---- reads ---------------------------------------------------------------------------------------------------------------

/// hex/info: what could be built at a point (the terrain comes from the gateway: {"options": {op: {item: q}}})
pub fn hex_info(g: &Game, db: &Local, hid: &str, terrain: &Value) -> Value {
    let lv = db.co_state().hid().find(&hid.to_string()).map(|s| s.campus_level).unwrap_or(0);
    let mut out = serde_json::Map::new();
    if let Some(opts) = terrain["options"].as_object() {
        for (op, items) in opts {
            let mut m = serde_json::Map::new();
            for (item, qv) in items.as_object().unwrap_or(&serde_json::Map::new()) {
                let q = qv.as_i64().unwrap_or(0);
                let tier = tier_of(g, op, item);
                let rate = rate_per_hour(g, op, item, q) / if *item == g.energy { 1000.0 } else { 1.0 };
                m.insert(item.clone(), json!({"quality": q, "tier": tier, "unlocked": lv >= tier_unlock(g, tier), "unlockLevel": tier_unlock(g, tier),
                    "build": build_price(g, op, item, lv), "lease": lease_price(g, op, item) as i64,
                    "perHour": round(rate, 1), "valuePerHour": round_int(hex_value_per_hour(g, op, item, q))}));
            }
            out.insert(op.clone(), Value::Object(m));
        }
    }
    json!({"err": 0, "options": out})
}

pub fn survey_row(db: &Local, hid: &str) -> Value {
    match db.co_state().hid().find(&hid.to_string()) {
        Some(s) => json!({"survey_at": s.survey_at, "lat": s.survey_lat, "lng": s.survey_lng, "r": s.survey_r}),
        None => json!({"survey_at": null}),
    }
}

pub fn hex_pos(db: &Local, hid: &str, id: u64) -> Value {
    match crate::hexstore::find(db, id) {
        Some(h) if h.hid == hid && h.op != "campus" => json!({"lat": h.lat, "lng": h.lng, "op": h.op, "item": h.item}),
        _ => Value::Null,
    }
}

// ---- writes --------------------------------------------------------------------------------------------------------------

pub fn tutorial_save(g: &Game, db: &Local, hid: &str, seen: &str, at: &str, now: i64) -> Result<Value, Value> {
    let v = seen.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64);
    let Some(v) = v else { return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid seen"})) };
    let seen = v.clamp(0, 2);
    let at: String = at.trim().chars().take(80).collect();
    let at = if at.is_empty() { None } else { Some(at) };
    let mut co = collected(g, db, hid, now)?;
    co.st.tutorial_seen = seen;
    co.st.tutorial_at = at.clone();
    save(db, &co);
    Ok(json!({"err": 0, "tutorial": {"seen": seen, "at": at}}))
}

pub fn survey(g: &Game, db: &Local, hid: &str, lat: &str, lng: &str, radius: &str, now: i64) -> Result<Value, Value> {
    let lat = float_arg(Some(lat), "lat", None, -90.0, 90.0)?;
    let lng = float_arg(Some(lng), "lng", None, -180.0, 180.0)?;
    let radius = float_arg(if radius.is_empty() { None } else { Some(radius) }, "radius", Some(100.0), 50.0, 50_000.0)?;
    let mut co = collected(g, db, hid, now)?;
    let max_r = g.survey_step * co.st.campus_level.max(1);
    if radius > max_r as f64 {
        return Err(err("radius", &format!("Your Campus allows surveys up to {} m", thousands(max_r)), "survey_radius_limit", json!({"metres": thousands(max_r)})));
    }
    let area = (radius / hexd_f(g, "survey_base_m")).powi(2);
    let tax = round_hundreds(hexd_f(g, "survey_base_tax") * area.powf(hexd_f(g, "survey_exponent"))) as i64;
    pay(g, db, now, hid, tax, "survey")?;
    co.st.survey_lat = Some(lat);
    co.st.survey_lng = Some(lng);
    co.st.survey_r = Some(radius);
    co.st.survey_at = Some(iso(now));
    co.st.survey_next = Some(iso(now));
    co.st.surveys += 1;
    emit(db, now, "survey", hid, json!({"radius": radius}), false);
    if let (Some(clat), Some(clng)) = (co.st.campus_lat, co.st.campus_lng) {
        if dist_m(lat, lng, clat, clng) >= hexd_f(g, "explore_m") {
            emit(db, now, "survey_far", hid, json!({"radius": radius}), false);
        }
    }
    log_(db, now, hid, "survey", json!({"lat": lat, "lng": lng, "radius": radius, "cost": tax}));
    save(db, &co);
    Ok(json!({"err": 0, "tax": tax, "next": iso(now)}))
}

pub struct BuildArgs {
    pub lat: f64,
    pub lng: f64,
    pub plat: f64,
    pub plng: f64,
    pub op: String,
    pub item: String,
    pub q: i64,
    pub hex_id: u64, // 0: only check
}

/// hex/build: with hex_id 0 only the checks that come before the overlap check (nothing is written); with an id: all of it
/// (the gateway has claimed the spot in the world database by then)
pub fn hex_build(g: &Game, db: &Local, hid: &str, a: &BuildArgs, now: i64) -> Result<Value, Value> {
    let check = a.hex_id == 0;
    if !g.hexd["build_price"][&a.op].is_object() || g.hexd["build_price"][&a.op][&a.item].is_null() {
        return Err(err("bad_input", "Unknown operation or product", "unknown_operation_or_product", json!({})));
    }
    travel_check(db, hid, a.plat, a.plng, now, !check)?;
    let mut co = if check {
        ensure_state(db, hid, now);
        load(db, hid).ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))?
    } else {
        collected(g, db, hid, now)?
    };
    let lv = co.st.campus_level;
    if lv == 0 {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    }
    integrity_require(db, hid)?;
    let tier = tier_of(g, &a.op, &a.item);
    if lv < tier_unlock(g, tier) {
        return Err(err("level", &format!("Unlocked at Campus level {}", tier_unlock(g, tier)), "unlocked_at_campus_level", json!({"level": tier_unlock(g, tier)})));
    }
    in_reach(a.lat, a.lng, a.plat, a.plng)?;
    if a.q <= 0 {
        return Err(err("no_resource", &format!("No {} at this spot.", names(g, &a.item).to_lowercase()), "no_item_at_spot", json!({"item": a.item})));
    }
    let n = co.hexes.iter().filter(|h| h.op != "campus").count() as i64;
    let cap = crate::unlock::hex_cap(g, db, hid, lv);
    if n >= cap {
        if cap < g.max_hexes {
            // the free limit (owner 2026-12-07): 100 hexes per Campus level up to level 5, the full game unlocks the rest
            return Err(err("free_hex_limit", &format!("The free game holds {} hexes. Unlock the full game for up to {} hexes.", thousands(cap), thousands(g.max_hexes)),
                           "free_hex_limit", json!({"max": thousands(cap), "full": thousands(g.max_hexes)})));
        }
        return Err(err("max_hexes", &format!("You have the maximum of {} hexes", thousands(g.max_hexes)), "max_hexes_reached", json!({"max": thousands(g.max_hexes)})));
    }
    if check {
        return Ok(json!({"err": 0, "check": 1}));
    }
    let price = build_price(g, &a.op, &a.item, lv);
    pay(g, db, now, hid, price, "hex")?;
    let until = now + (g.lease.days * 86_400_000_000.0) as i64;
    crate::hexstore::insert(db, CoHexes { id: a.hex_id, hid: hid.to_string(), lat: a.lat, lng: a.lng, op: a.op.clone(), item: Some(a.item.clone()), quality: a.q, built_at: iso(now), lease_until: Some(iso(until)) });
    if n == 0 && a.item != g.energy {
        match co.stock.iter_mut().find(|s| s.item == a.item) {
            Some(s) => s.qty += hexd_f(g, "first_hex_starter"),
            None => co.stock.push(CoStock { id: 0, hid: hid.to_string(), item: a.item.clone(), qty: hexd_f(g, "first_hex_starter") }),
        }
        save(db, &co);
    }
    emit(db, now, "hex_built", hid, json!({"op": a.op, "item": a.item}), false);
    log_(db, now, hid, "hex_built", json!({"lat": a.lat, "lng": a.lng, "name": names(g, &a.item), "quality": a.q, "cost": price}));
    touch(db, hid);
    Ok(json!({"err": 0, "id": a.hex_id, "quality": a.q}))
}

fn parse_ids(s: &str) -> Vec<u64> {
    s.split(',').filter(|x| !x.trim().is_empty() && x.trim().chars().all(|c| c.is_ascii_digit())).filter_map(|x| x.trim().parse::<u64>().ok()).take(10_000).collect()
}

fn lease_left_days(h: &CoHexes, now: i64) -> f64 {
    secs(h.lease_until.as_deref().and_then(parse_iso).unwrap_or(now), now) / 86400.0
}

fn renew_wait_hours(g: &Game, left_days: f64) -> f64 {
    let used_h = g.lease.days * 24.0 - left_days * 24.0;
    (g.lease.renew_min_hours - used_h).max(0.0)
}

fn renew_price(g: &Game, op: &str, item: &str, left_days: f64) -> i64 {
    round_int(lease_price(g, op, item) * renew_factor(g, left_days))
}

fn cancel_refund(g: &Game, op: &str, item: &str, left_days: f64) -> i64 {
    (lease_price(g, op, item) * left_days.max(0.0) / g.lease.days * g.lease.cancel_refund) as i64
}

pub fn hex_renew(g: &Game, db: &Local, hid: &str, ids: &str, now: i64) -> Result<Value, Value> {
    let ids = parse_ids(ids);
    if ids.is_empty() {
        return Err(err("bad_input", "No hexes", "no_hexes", json!({})));
    }
    let co = collected(g, db, hid, now)?;
    let until = iso(now + (g.lease.days * 86_400_000_000.0) as i64);
    let mut total = 0i64;
    let mut rows: Vec<u64> = vec![];
    let mut one: Option<CoHexes> = None;
    for id in &ids {
        let Some(h) = co.hexes.iter().find(|h| h.id == *id && h.op != "campus") else { continue };
        let left = lease_left_days(h, now);
        let wait = renew_wait_hours(g, left);
        if wait > 0.0 {
            if ids.len() == 1 {
                return Err(err("too_soon", &format!("This lease can be renewed in {} h", wait.ceil() as i64), "lease_renew_in", json!({"hours": wait.ceil() as i64})));
            }
            continue;
        }
        total += renew_price(g, &h.op, h.item.as_deref().unwrap_or(""), left);
        rows.push(h.id);
        one = Some(h.clone());
    }
    if rows.is_empty() {
        return Err(err("too_soon", "Nothing to renew: leases can be renewed a day after the last renewal", "nothing_to_renew_leases_can_be_renewed_a_day_after_the_last", json!({})));
    }
    pay(g, db, now, hid, total, "lease")?;
    for id in &rows {
        if let Some(mut h) = crate::hexstore::find(db, *id) {
            h.lease_until = Some(until.clone());
            crate::hexstore::update(db, &h);
        }
        emit(db, now, "hex_renewed", hid, json!({}), false);
    }
    if rows.len() == 1 {
        let o = one.unwrap();
        log_(db, now, hid, "hex_renewed", json!({"n": 1, "cost": total, "name": names(g, o.item.as_deref().unwrap_or("")), "lat": o.lat, "lng": o.lng}));
    } else {
        log_(db, now, hid, "hex_renewed", json!({"n": rows.len(), "cost": total}));
    }
    touch(db, hid);
    Ok(json!({"err": 0, "renewed": rows.len(), "paid": total}))
}

pub fn hex_switch(g: &Game, db: &Local, hid: &str, id: &str, item: &str, q: i64, now: i64) -> Result<Value, Value> {
    let hex_id = id.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as u64);
    let Some(hex_id) = hex_id else { return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid id"})) };
    let item = item.trim();
    let co = collected(g, db, hid, now)?;
    let Some(r) = co.hexes.iter().find(|h| h.id == hex_id && h.op != "campus").cloned() else {
        return Err(err("not_found", "Hex not found", "hex_not_found", json!({})));
    };
    if r.op == "mine" {
        return Err(err("fixed", "A mine always produces what its deposit holds", "a_mine_always_produces_what_its_deposit_holds", json!({})));
    }
    let known = g.op_tier.get(&r.op).map(|m| m.contains_key(item)).unwrap_or(false);
    if Some(item) == r.item.as_deref() || !known {
        return Err(err("bad_input", "Choose another product of this operation", "choose_another_product_of_this_operation", json!({})));
    }
    if q <= 0 {
        return Err(err("no_resource", &format!("No {} at this spot.", names(g, item).to_lowercase()), "no_item_at_spot", json!({"item": item})));
    }
    let lp = lease_price(g, &r.op, item) as i64;
    let credits = db.players().hid().find(&hid.to_string()).map(|p| p.credits).unwrap_or(0);
    if credits < lp {
        return Err(err("credits", "Not enough credits", "not_enough_credits", json!({})));
    }
    pay(g, db, now, hid, lp, "lease")?;
    if let Some(mut h) = crate::hexstore::find(db, hex_id) {
        h.item = Some(item.to_string());
        h.quality = q;
        crate::hexstore::update(db, &h);
    }
    log_(db, now, hid, "hex_switched", json!({"lat": r.lat, "lng": r.lng, "name": names(g, item), "quality": q, "cost": lp}));
    touch(db, hid);
    Ok(json!({"err": 0, "quality": q}))
}

pub fn hex_cancel(g: &Game, db: &Local, hid: &str, ids: &str, now: i64) -> Result<Value, Value> {
    let ids = parse_ids(ids);
    if ids.is_empty() {
        return Err(err("bad_input", "No hexes", "no_hexes", json!({})));
    }
    let mut co = collected(g, db, hid, now)?;
    if ids.len() > 1 {
        let wait = hexd_f(g, "bulk_cancel_s");
        if let Some(last) = co.st.bulk_cancel.as_deref().and_then(parse_iso) {
            if secs(now, last) < wait {
                return Err(err("wait", &format!("Wait {} s between cancelling several hexes", wait as i64), "wait_between_cancels", json!({"seconds": wait as i64})));
            }
        }
        co.st.bulk_cancel = Some(iso(now));
    }
    let mut refund = 0i64;
    let mut done = 0;
    let mut one: Option<CoHexes> = None;
    for id in &ids {
        let Some(h) = co.hexes.iter().find(|h| h.id == *id && h.op != "campus").cloned() else { continue };
        refund += cancel_refund(g, &h.op, h.item.as_deref().unwrap_or(""), lease_left_days(&h, now));
        co.hexes.retain(|x| x.id != h.id);
        co.gone_hexes.push(h.id);
        one = Some(h);
        done += 1;
    }
    if done == 0 {
        return Err(err("not_found", "Hex not found", "hex_not_found", json!({})));
    }
    credit(db, now, hid, refund, "lease_refund");
    let ids_left: Vec<u64> = co.hexes.iter().map(|h| h.id).collect();
    for s in co.sups.iter_mut() {
        if let Some(hx) = s.hex_id {
            if !ids_left.contains(&hx) {
                s.hex_id = None;
            }
        }
    }
    save(db, &co);
    if done == 1 {
        let o = one.unwrap();
        log_(db, now, hid, "hex_cancelled", json!({"n": 1, "refund": refund, "name": names(g, o.item.as_deref().unwrap_or("")), "lat": o.lat, "lng": o.lng}));
    } else {
        log_(db, now, hid, "hex_cancelled", json!({"n": done, "refund": refund}));
    }
    touch(db, hid);
    Ok(json!({"err": 0, "cancelled": done, "refund": refund}))
}

pub fn streak_claim(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    let s = crate::views::streak_json(g, &co, now);
    if s["claimed"].as_bool().unwrap_or(false) {
        return Err(err("claimed", "Today's reward is already yours. Come back tomorrow.", "today_s_reward_is_already_yours_come_back_tomorrow", json!({})));
    }
    let level = co.st.storage_level;
    let mut got = serde_json::Map::new();
    if let Some(m) = s["materials"].as_object() {
        for (item, q) in m {
            let fit = add_stock(g, &mut co, item, q.as_f64().unwrap_or(0.0), level);
            got.insert(item.clone(), json!(fit));
        }
    }
    let credits = s["credits"].as_i64().unwrap_or(0);
    let bonus = s["bonus"].as_i64().unwrap_or(0);
    let day = s["day"].as_i64().unwrap_or(0);
    credit(db, now, hid, credits + bonus, "login_streak");
    co.st.streak_day = day;
    co.st.streak_last = Some(iso(now)[..10].to_string());
    co.st.streak_best = co.st.streak_best.max(day);
    save(db, &co);
    log_(db, now, hid, "daily_reward", json!({"day": day, "credits": credits + bonus}));
    Ok(json!({"err": 0, "day": day, "credits": credits, "bonus": bonus, "materials": got}))
}

pub struct CampusArgs {
    pub lat: f64,
    pub lng: f64,
    pub plat: f64,
    pub plng: f64,
    pub cc: Option<String>,
    pub ids: Vec<u64>, // empty: only the checks before the overlap check
}

/// campus/place (check: the checks before the overlap check; with ids: all of it, the spots are claimed by then)
pub fn campus_place(g: &Game, db: &Local, hid: &str, a: &CampusArgs, now: i64) -> Result<Value, Value> {
    let check = a.ids.is_empty();
    travel_check(db, hid, a.plat, a.plng, now, !check)?;
    let _ = ensure_state(db, hid, now);
    let mut co = if check { load(db, hid).ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))? } else { collected(g, db, hid, now)? };
    if co.st.campus_level > 0 {
        return Err(err("has_campus", "You already have a Campus", "you_already_have_a_campus", json!({})));
    }
    integrity_require(db, hid)?;
    in_reach(a.lat, a.lng, a.plat, a.plng)?;
    if check {
        return Ok(json!({"err": 0, "check": 1}));
    }
    for (k, (clat, clng)) in crate::wsync::compound_cells(a.lat, a.lng).into_iter().enumerate() {
        crate::hexstore::insert(db, CoHexes { id: a.ids[k], hid: hid.to_string(), lat: clat, lng: clng, op: "campus".to_string(), item: None, quality: 0, built_at: iso(now), lease_until: None });
    }
    co.st.campus_level = 1;
    co.st.campus_lat = Some(a.lat);
    co.st.campus_lng = Some(a.lng);
    co.st.last_visit = Some(iso(now));
    if let Some(cc) = &a.cc {
        co.st.campus_cc = Some(cc.clone());
        if let Some(mut p) = db.players().hid().find(&hid.to_string()) {
            p.country_code = Some(cc.clone());
            db.players().hid().update(p);
        }
    }
    save(db, &co);
    ensure_supervisors(g, db, hid, 1);
    emit(db, now, "campus_placed", hid, json!({}), false);
    log_(db, now, hid, "campus_placed", json!({"lat": a.lat, "lng": a.lng}));
    touch(db, hid);
    Ok(json!({"err": 0, "level": 1}))
}

pub fn campus_visit(g: &Game, db: &Local, hid: &str, lat: &str, lng: &str, now: i64) -> Result<Value, Value> {
    let lat = float_arg(Some(lat), "lat", None, -90.0, 90.0)?;
    let lng = float_arg(Some(lng), "lng", None, -180.0, 180.0)?;
    travel_check(db, hid, lat, lng, now, true)?;
    let mut co = collected(g, db, hid, now)?;
    let (Some(clat), Some(clng)) = (co.st.campus_lat, co.st.campus_lng) else {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    };
    if co.st.campus_level == 0 {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    }
    let d = dist_m(lat, lng, clat, clng);
    let range = hexd_f(g, "inspection_range");
    if d > range + GPS_TOLERANCE_M {
        return Err(err("range", &format!("Come within {} m of your Campus ({:.0} m now)", range as i64, d), "come_within_campus", json!({"range": range as i64, "distance": format!("{:.0}", d)})));
    }
    if let Some(v) = co.st.visit_at.as_deref().and_then(parse_iso) {
        let nxt = v + (g.visit_every_hours * 3_600_000_000.0) as i64;
        if nxt > now {
            let wait = (((nxt - now) as f64 / 1e6 / 60.0).ceil() as i64).max(1);
            return Err(err("too_soon", &format!("You can visit again in {} h {} min", wait / 60, wait % 60), "visit_again_in", json!({"hours": wait / 60, "minutes": wait % 60})));
        }
    }
    co.st.last_visit = Some(iso(now));
    co.st.visit_at = Some(iso(now));
    save(db, &co);
    emit(db, now, "campus_visit", hid, json!({}), false);
    log_(db, now, hid, "campus_visit", json!({"lat": clat, "lng": clng}));
    Ok(json!({"err": 0, "efficiency": 1.0}))
}

/// campus/move (check: the checks before the overlap check; ids given: it starts)
pub fn campus_move(g: &Game, db: &Local, hid: &str, a: &CampusArgs, now: i64) -> Result<Value, Value> {
    let check = a.ids.is_empty();
    travel_check(db, hid, a.plat, a.plng, now, !check)?;
    let _ = ensure_state(db, hid, now);
    let co = if check { load(db, hid).ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))? } else { collected(g, db, hid, now)? };
    let (Some(clat), Some(clng)) = (co.st.campus_lat, co.st.campus_lng) else {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    };
    if co.st.campus_level == 0 {
        return Err(err("no_campus", "Place your Campus first", "place_your_campus_first", json!({})));
    }
    if co.mv.is_some() {
        return Err(err("moving", "Your Campus is already moving. Cancel that move first.", "your_campus_is_already_moving_cancel_that_move_first", json!({})));
    }
    let next_move = co.st.last_move.as_deref().and_then(parse_iso).map(|t| t + (g.move_every_days * 86_400_000_000.0) as i64).filter(|t| *t > now);
    if let Some(t) = next_move {
        let date = iso(t)[..10].to_string();
        return Err(err("too_soon", &format!("Your Campus can move again on {}", date), "campus_move_again_on", json!({"date": date})));
    }
    integrity_require(db, hid)?;
    in_reach(a.lat, a.lng, a.plat, a.plng)?;
    if dist_m(a.lat, a.lng, clat, clng) < 1.0 {
        return Err(err("same_place", "Your Campus is already here", "your_campus_is_already_here", json!({})));
    }
    if check {
        return Ok(json!({"err": 0, "check": 1}));
    }
    db.co_moves().insert(CoMoves { hid: hid.to_string(), lat: a.lat, lng: a.lng, started_at: iso(now), cc: a.cc.clone(), ids: (0..7).map(|_| next_hex_id_p(db).to_string()).collect::<Vec<_>>().join(",") });
    log_(db, now, hid, "campus_move", json!({"lat": a.lat, "lng": a.lng}));
    touch(db, hid);
    let finish = now + (g.move_hours * 3_600_000_000.0) as i64;
    Ok(json!({"err": 0, "moving": {"lat": a.lat, "lng": a.lng, "finish": iso(finish)}, "nextMove": null}))
}

pub fn campus_move_cancel(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let co = collected(g, db, hid, now)?;
    if co.mv.is_none() {
        return Err(err("not_moving", "Your Campus isn't moving", "your_campus_isn_t_moving", json!({})));
    }
    db.co_moves().hid().delete(&hid.to_string());
    log_(db, now, hid, "campus_move_cancelled", json!({}));
    touch(db, hid);
    Ok(json!({"err": 0}))
}

fn dm_next_mg(g: &Game, level: i64) -> i64 {
    (hexd_f(g, "dm_first") * hexd_f(g, "dm_growth").powi((level - 1) as i32)) as i64
}

fn all_educated(g: &Game, co: &Co) -> bool {
    let total = co.st.campus_level * g.supervisors_per_level;
    if total < g.campus_max * g.supervisors_per_level {
        return false;
    }
    co.sups.iter().filter(|s| s.edu >= 4).count() as i64 >= total
}

pub fn darkmatter(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let co = collected(g, db, hid, now)?;
    let lv = co.st.dm_level;
    let held = co.stock.iter().find(|s| s.item == "ta180m").map(|s| s.qty).unwrap_or(0.0);
    Ok(json!({"err": 0, "open": all_educated(g, &co), "level": lv, "bonus": lv as f64 * g.dm_bonus, "nextMg": dm_next_mg(g, lv + 1), "heldMg": round(held, 3)}))
}

pub fn darkmatter_invest(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let mut co = collected(g, db, hid, now)?;
    if !all_educated(g, &co) {
        return Err(err("closed", "Dark matter research opens when all 500 supervisors are fully educated", "dark_matter_research_opens_when_all_500_supervisors_are_full", json!({})));
    }
    let lv = co.st.dm_level;
    let mg = dm_next_mg(g, lv + 1);
    let have = co.stock.iter().find(|s| s.item == "ta180m").map(|s| s.qty).unwrap_or(0.0);
    if have + 1e-9 < mg as f64 {
        return Err(err("stock", &format!("Not enough {}", names(g, "ta180m").to_lowercase()), "not_enough_item", json!({"item": "ta180m"})));
    }
    if let Some(r) = co.stock.iter_mut().find(|s| s.item == "ta180m") {
        r.qty = (r.qty - mg as f64).max(0.0);
    }
    co.st.dm_level = lv + 1;
    save(db, &co);
    log_(db, now, hid, "dark_matter", json!({"level": lv + 1, "mg": mg}));
    add_xp(db, hid, mg as f64 * hexd_f(g, "ta180m_value_mg") * g.xp_per_credit.get("dark_matter").copied().unwrap_or(0.0));
    match db.co_luxury().hid().find(&hid.to_string()) {
        Some(mut l) => {
            l.invested += mg as f64;
            db.co_luxury().hid().update(l);
        }
        None => {
            db.co_luxury().insert(CoLuxury { hid: hid.to_string(), produced: 0.0, invested: mg as f64 });
        }
    }
    Ok(json!({"err": 0, "level": lv + 1}))
}

/// luxury: held, produced, invested; "top" is the record holder of ALL shards, so the gateway adds it (this shard's own best is top_local)
pub fn luxury(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    let co = collected(g, db, hid, now)?;
    let (produced, invested) = db.co_luxury().hid().find(&hid.to_string()).map(|l| (l.produced, l.invested)).unwrap_or((0.0, 0.0));
    let held = co.stock.iter().find(|s| s.item == "ta180m").map(|s| s.qty).unwrap_or(0.0);
    Ok(json!({"err": 0, "heldMg": round(held, 3), "producedMg": round(produced, 3), "investedMg": round(invested, 3), "top_local": luxury_top(db)}))
}

pub fn luxury_top(db: &Local) -> Value {
    let best = db.co_luxury().iter().filter(|l| l.produced > 0.0).max_by(|a, b| a.produced.partial_cmp(&b.produced).unwrap_or(std::cmp::Ordering::Equal));
    match best {
        Some(l) => json!({"hid": l.hid, "name": db.players().hid().find(&l.hid).map(|p| p.company_name).unwrap_or_default(), "mg": round(l.produced, 3)}),
        None => Value::Null,
    }
}
