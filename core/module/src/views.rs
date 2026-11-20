//! More read endpoints of a company: supervisors, hex list, streak (ports of company.py hex_list/hex_detail/supervisors/streak_status).
use crate::economy::*;
use crate::game::*;
use crate::tables::*;
use serde_json::{json, Value};

pub(crate) fn tier_of(g: &Game, op: &str, item: &str) -> i64 {
    g.op_tier.get(op).and_then(|m| m.get(item)).copied().unwrap_or(1)
}

fn raw_tier(g: &Game, item: &str) -> i64 {
    // the tier of a raw item: the tier it has in its operation
    let op = &g.raw[item].1;
    tier_of(g, op, item)
}

pub(crate) fn lease_price(g: &Game, op: &str, item: &str) -> f64 {
    if item != g.energy {
        let inc = g.tier_income[&raw_tier(g, item)];
        round_hundreds(inc * g.lease.hours)
    } else {
        round_hundreds(g.tier_income[&tier_of(g, op, item)] * g.lease.hours)
    }
}

pub(crate) fn renew_factor(g: &Game, days_left: f64) -> f64 {
    let used = (g.lease.days - days_left).max(0.0);
    used.min(g.lease.full_price_days) / g.lease.full_price_days
}

pub(crate) fn hex_value_per_hour(g: &Game, op: &str, item: &str, q: i64) -> f64 {
    let price = price(g, item) / if item == g.energy { 1000.0 } else { 1.0 };
    rate_per_hour(g, op, item, q) * price
}

pub fn hex_detail(g: &Game, h: &CoHexes, edu: Option<i64>, now: i64) -> Value {
    let item = h.item.clone().unwrap_or_default();
    let lease = h.lease_until.as_deref().and_then(parse_iso).unwrap_or(now);
    let left_s = secs(lease, now);
    let lp = lease_price(g, &h.op, &item);
    let used_h = g.lease.days * 24.0 - left_s / 3600.0;
    let boost = 1.0 + edu.map(|e| g.edu_boost.get(&e).copied().unwrap_or(0.0)).unwrap_or(0.0);
    json!({"id": h.id, "lat": h.lat, "lng": h.lng, "op": h.op, "item": h.item, "quality": h.quality, "edu": edu,
           "builtAt": h.built_at, "leaseUntil": h.lease_until,
           "leaseDays": round(left_s / 86400.0, 3),
           "renewPrice": round_int(lp * renew_factor(g, left_s / 86400.0)),
           "renewInHours": round((g.lease.renew_min_hours - used_h).max(0.0), 2),
           "cancelRefund": (lp * (left_s / 86400.0).max(0.0) / g.lease.days * g.lease.cancel_refund) as i64,
           "valuePerHour": round(hex_value_per_hour(g, &h.op, &item, h.quality), 1),
           "ratePerHour": round(rate_per_hour(g, &h.op, &item, h.quality) * boost, 2)})
}

pub fn hex_list_json(g: &Game, co: &Co, sort: &str, offset: usize, limit: usize, now: i64) -> Value {
    let mut rows: Vec<(&CoHexes, Option<i64>)> = vec![];
    for h in co.hexes.iter().filter(|h| h.op != "campus") {
        for e in co.sups.iter().filter(|s| s.hex_id == Some(h.id)).map(|s| Some(s.edu)).chain(std::iter::empty()) {
            rows.push((h, e));
        }
        if !co.sups.iter().any(|s| s.hex_id == Some(h.id)) {
            rows.push((h, None));
        }
    }
    let total = co.hexes.iter().filter(|h| h.op != "campus").count();
    match sort {
        "lease" => rows.sort_by(|a, b| a.0.lease_until.cmp(&b.0.lease_until).then(a.0.id.cmp(&b.0.id))),
        "item" => rows.sort_by(|a, b| a.0.item.cmp(&b.0.item).then(b.0.quality.cmp(&a.0.quality)).then(a.0.id.cmp(&b.0.id))),
        "quality" => rows.sort_by(|a, b| b.0.quality.cmp(&a.0.quality).then(a.0.id.cmp(&b.0.id))),
        _ => rows.sort_by(|a, b| {
            let va = hex_value_per_hour(g, &a.0.op, a.0.item.as_deref().unwrap_or(""), a.0.quality);
            let vb = hex_value_per_hour(g, &b.0.op, b.0.item.as_deref().unwrap_or(""), b.0.quality);
            vb.partial_cmp(&va).unwrap_or(std::cmp::Ordering::Equal).then(a.0.id.cmp(&b.0.id))
        }),
    }
    let page: Vec<Value> = rows.into_iter().skip(offset).take(limit).map(|(h, e)| hex_detail(g, h, e, now)).collect();
    json!({"err": 0, "total": total, "offset": offset, "hexes": page})
}

pub fn supervisors_json(g: &Game, co: &Co, now: i64) -> Value {
    let lv = co.st.campus_level;
    let sups: Vec<Value> = co.sups.iter().map(|s| json!({"id": s.id, "edu": s.edu, "hex": s.hex_id})).collect();
    let mut queue: Vec<&CoEducation> = co.edu.iter().collect();
    queue.sort_by(|a, b| a.finish_at.cmp(&b.finish_at).then(a.id.cmp(&b.id)));
    let queue: Vec<Value> = queue.iter().map(|e| json!({"sup": e.sup_id, "to": e.to_step, "finish": e.finish_at})).collect();
    let maxed = co.sups.iter().filter(|s| s.edu >= 4).count() as i64;
    let total = lv * g.supervisors_per_level;
    let by_step: Vec<i64> = (0..5).map(|k| co.sups.iter().filter(|s| s.edu == k).count() as i64).collect();
    let slots = 1 + g.queue_unlocks.iter().filter(|u| lv >= **u).count() as i64;
    json!({"err": 0, "now": iso(now), "total": total, "maxed": maxed,
           "assigned": co.sups.iter().filter(|s| s.hex_id.map(|h| h != 0).unwrap_or(false)).count(),
           "byStep": by_step, "supervisors": sups, "queue": queue, "slots": slots,
           "allEducated": total == g.campus_max * g.supervisors_per_level && maxed == total,
           "slotLevels": g.queue_unlocks, "campusLevel": lv, "steps": g.edu_steps})
}

fn quest_credits(g: &Game, level: i64) -> f64 {
    g.quest_credits.get(&level.max(0)).copied().unwrap_or(0.0)
}

fn streak_reward(g: &Game, day: i64, level: i64) -> i64 {
    let mult = g.streak_reward.iter().filter(|(d, _)| day >= *d).last().map(|x| x.1).unwrap_or(1.0);
    (quest_credits(g, level) * mult) as i64
}

fn streak_materials(g: &Game, day: i64, level: i64) -> Value {
    let key = [30, 14, 7, 1].iter().find(|k| day >= **k).copied().unwrap_or(1);
    g.streak_materials.get(&key).and_then(|m| m.get(&level.max(0))).cloned().unwrap_or(json!({}))
}

fn streak_bonus(g: &Game, day: i64, level: i64) -> i64 {
    let times: i64 = g.streak_bonus.iter().filter(|(e, _)| day > 0 && day % e == 0).map(|(_, t)| *t).sum();
    quest_credits(g, level) as i64 * times
}

fn next_streak_bonus(g: &Game, day: i64) -> i64 {
    g.streak_bonus.iter().map(|(e, _)| (day / e + 1) * e).min().unwrap_or(0)
}

fn date_of(us: i64, back_days: i64) -> String {
    iso(us - back_days * 86_400_000_000)[..10].to_string()
}

pub fn streak_status(g: &Game, st: &CoState, now: i64) -> Value {
    let today = date_of(now, 0);
    let last = st.streak_last.clone().unwrap_or_default();
    let claimed = last == today;
    let going = (0..3).any(|d| date_of(now, d) == last);
    let current = if going { st.streak_day } else { 0 };
    let day = if claimed { current } else { current + 1 };
    let missed = going && !claimed && last != date_of(now, 1);
    let nxt = next_streak_bonus(g, day);
    json!({"day": day, "current": current, "claimed": claimed, "missedOne": missed && current != 0,
           "credits": streak_reward(g, day, st.campus_level), "bonus": streak_bonus(g, day, st.campus_level),
           "materials": streak_materials(g, day, st.campus_level),
           "nextBonus": {"day": nxt, "credits": streak_bonus(g, nxt, st.campus_level)},
           "best": st.streak_best.max(current)})
}

pub fn streak_json(g: &Game, co: &Co, now: i64) -> Value {
    let lv = co.st.campus_level;
    let mut v = json!({"err": 0});
    for (k, x) in streak_status(g, &co.st, now).as_object().unwrap() {
        v[k] = x.clone();
    }
    let table: Vec<Value> = g.streak_reward.iter().map(|(d, _)| json!({"from": d, "credits": streak_reward(g, *d, lv), "materials": streak_materials(g, *d, lv)})).collect();
    let bonuses: Vec<Value> = g.streak_bonus.iter().map(|(e, t)| json!({"every": e, "credits": quest_credits(g, lv) as i64 * t})).collect();
    v["table"] = json!(table);
    v["bonuses"] = json!(bonuses);
    v
}
