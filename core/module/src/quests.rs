//! Daily quests and delivery quests (a port of systems/quests.py). Quests are dealt when the list is opened (the Python server also
//! deals them in a midnight sweep); progress comes from the game events of the day, which the other write endpoints record.
use crate::ach::*;
use crate::economy::*;
use crate::game::*;
use crate::tables::*;
use crate::writes::*;
use serde_json::{json, Value};
use sha2::{Digest, Sha256};
use spacetimedb::{Local, Table};

const DAILY_COUNT: usize = 3;
const EASY: [&str; 3] = ["renew", "trade", "visit"];

#[spacetimedb::table(accessor = daily_quests, public)]
#[derive(Clone)]
pub struct DailyQuests {
    #[primary_key]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub day: String,
    pub code: String,
    pub assigned_at: String,
    pub expires_at: String,
    pub claimed_at: Option<String>,
    pub target: Option<i64>,
}

#[spacetimedb::table(accessor = delivery_quests, public)]
#[derive(Clone)]
pub struct DeliveryQuests {
    #[primary_key]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub slot: i64,
    pub item: String,
    pub qty: i64,
    pub credits: i64,
    pub books: i64,
    pub created_at: String,
    pub expires_at: String,
    pub delivered_at: Option<String>,
}

/// code -> (title for 1, title for more, event type, target lo, target hi); lo == hi: a fixed target
const POOL: [(&str, &str, &str, &str, i64, i64); 11] = [
    ("build_hexes", "Lease {} new hex", "Lease {} new hexes", "hex_built", 2, 5),
    ("survey", "Make {} government survey", "Make {} government surveys", "survey", 1, 3),
    ("plant", "Build or upgrade {} plant", "Build or upgrade {} plants", "plant_upgraded", 1, 2),
    ("educate", "Send {} supervisor to education", "Send {} supervisors to education", "education_started", 1, 2),
    ("trade", "Make {} market trade", "Make {} market trades", "market_trade", 2, 5),
    ("renew", "Renew {} hex lease", "Renew {} hex leases", "hex_renewed", 1, 3),
    ("visit", "Visit your Campus", "Visit your Campus", "campus_visit", 1, 1),
    ("appoint", "Appoint {} supervisor to a hex", "Appoint {} supervisors to hexes", "supervisor_appointed", 1, 3),
    ("buy_order", "Place a buy order on the Market", "Place {} buy orders on the Market", "market_order", 1, 1),
    ("explore", "Survey at least 1 km away from your Campus", "Survey at least 1 km away from your Campus", "survey_far", 1, 1),
    ("place_campus", "Place your Campus", "Place your Campus", "campus_placed", 1, 1),
];

fn pool(code: &str) -> Option<&'static (&'static str, &'static str, &'static str, &'static str, i64, i64)> {
    POOL.iter().find(|p| p.0 == code)
}

fn sha_hex(s: &str) -> String {
    Sha256::digest(s.as_bytes()).iter().map(|b| format!("{:02x}", b)).collect()
}

/// int(sha256(s).hexdigest(), 16) % m
fn sha_mod(s: &str, m: u64) -> u64 {
    let mut r: u128 = 0;
    for b in Sha256::digest(s.as_bytes()).iter() {
        r = (r * 256 + *b as u128) % m as u128;
    }
    r as u64
}

fn day_of(now: i64) -> String {
    iso(now)[..10].to_string()
}

fn midnight_after(now: i64) -> i64 {
    let d = 86_400_000_000i64;
    now - now.rem_euclid(d) + d
}

fn target_of(code: &str, hid: &str, day: &str) -> i64 {
    let p = pool(code).unwrap();
    if p.4 == p.5 {
        return p.4;
    }
    p.4 + sha_mod(&format!("target|{}|{}|{}", hid, day, code), (p.5 - p.4 + 1) as u64) as i64
}

fn title_of(code: &str, target: i64) -> String {
    let p = pool(code).unwrap();
    (if target == 1 { p.1 } else { p.2 }).replace("{}", &target.to_string())
}

fn pick(hid: &str, day: &str, codes: &[String]) -> Vec<String> {
    let mut ranked: Vec<(String, String)> = codes.iter().map(|c| (sha_hex(&format!("{}|{}|{}", hid, day, c)), c.clone())).collect();
    ranked.sort();
    ranked.into_iter().take(DAILY_COUNT).map(|(_, c)| c).collect()
}

fn campus_level(co: &Co) -> i64 {
    co.st.campus_level.max(1)
}

fn quests_data(g: &Game) -> &Value {
    &g.questd
}

fn renew_wait_hours(g: &Game, lease_until: i64, now: i64) -> f64 {
    let used_h = g.lease.days * 24.0 - secs(lease_until, now) / 3600.0;
    (g.lease.renew_min_hours - used_h).max(0.0)
}

fn renewable(g: &Game, co: &Co, now: i64) -> i64 {
    let left = secs(midnight_after(now), now) / 3600.0;
    co.hexes.iter().filter(|h| h.op != "campus").filter(|h| renew_wait_hours(g, h.lease_until.as_deref().and_then(parse_iso).unwrap_or(now), now) <= left).count() as i64
}

fn doable(g: &Game, co: &Co, code: &str, now: i64) -> bool {
    let placed = co.st.campus_level > 0;
    if code == "place_campus" {
        return !placed;
    }
    if code == "survey" || code == "trade" {
        return true;
    }
    if !placed {
        return false;
    }
    match code {
        "renew" => renewable(g, co, now) > 0,
        "educate" => co.sups.iter().any(|s| s.edu < 4),
        "appoint" => co.hexes.iter().any(|h| h.op != "campus"),
        "build_hexes" => (co.hexes.iter().filter(|h| h.op != "campus").count() as i64) < g.max_hexes,
        _ => true,
    }
}

fn fit_target(g: &Game, co: &Co, code: &str, target: i64, now: i64) -> i64 {
    match code {
        "renew" => target.min(renewable(g, co, now).max(1)),
        "educate" => target.min(1 + g.queue_unlocks.iter().filter(|lv| campus_level(co) >= **lv).count() as i64),
        "appoint" => target.min((co.hexes.iter().filter(|h| h.op != "campus").count() as i64).max(1)),
        _ => target,
    }
}

fn available(g: &Game, co: &Co, now: i64) -> Vec<String> {
    POOL.iter().map(|p| p.0).filter(|c| doable(g, co, c, now)).map(|c| c.to_string()).collect()
}

fn progress(db: &Local, q: &DailyQuests) -> i64 {
    let target = q.target.unwrap_or_else(|| target_of(&q.code, &q.hid, &q.day));
    let since = format!("{}T00:00:00", q.day);
    let etype = pool(&q.code).map(|p| p.3).unwrap_or("");
    let n = db.game_events().hid().filter(&q.hid).filter(|e| e.etype == etype && e.ts.as_str() >= since.as_str()).count() as i64;
    n.min(target)
}

fn repair(g: &Game, db: &Local, co: &Co, day: &str, rows: &[DailyQuests], now: i64) {
    let mut have: Vec<String> = rows.iter().map(|r| r.code.clone()).collect();
    for q in rows {
        if q.claimed_at.is_some() || pool(&q.code).is_none() {
            continue;
        }
        let target = q.target.unwrap_or_else(|| target_of(&q.code, &q.hid, day));
        let done = progress(db, q);
        if done >= target {
            continue;
        }
        if q.code == "renew" && (done > 0 || renewable(g, co, now) > 0) {
            let reachable = done + renewable(g, co, now);
            if reachable < target {
                let mut u = q.clone();
                u.target = Some(reachable);
                db.daily_quests().id().update(u);
            }
        } else if !doable(g, co, &q.code, now) {
            let mut spare: Vec<String> = available(g, co, now).into_iter().filter(|c| !have.contains(c)).collect();
            let easy = EASY.contains(&q.code.as_str()) && q.target == Some(1);
            if easy && spare.iter().any(|c| EASY.contains(&c.as_str())) {
                spare.retain(|c| EASY.contains(&c.as_str()));
            }
            if !spare.is_empty() {
                let code = pick(&q.hid, day, &spare).remove(0);
                have.push(code.clone());
                let t = if easy && EASY.contains(&code.as_str()) { 1 } else { fit_target(g, co, &code, target_of(&code, &q.hid, day), now) };
                let mut u = q.clone();
                u.code = code;
                u.assigned_at = iso(now);
                u.target = Some(t);
                db.daily_quests().id().update(u);
            }
        }
    }
}

fn assign_today(g: &Game, db: &Local, co: &Co, hid: &str, now: i64) {
    let day = day_of(now);
    let mine: Vec<DailyQuests> = db.daily_quests().hid().filter(&hid.to_string()).collect();
    // quests of a kind that no longer exists are dropped, so today's are dealt again (claimed ones stay)
    let gone: Vec<&DailyQuests> = mine.iter().filter(|q| q.claimed_at.is_none() && pool(&q.code).is_none()).collect();
    for q in &gone {
        db.daily_quests().id().delete(q.id);
    }
    if !gone.is_empty() && !mine.iter().any(|q| q.day == day && q.claimed_at.is_some()) {
        for q in mine.iter().filter(|q| q.day == day) {
            db.daily_quests().id().delete(q.id);
        }
    }
    let mut rows: Vec<DailyQuests> = db.daily_quests().hid().filter(&hid.to_string()).filter(|q| q.day == day).collect();
    rows.sort_by_key(|q| q.id);
    if !rows.is_empty() {
        repair(g, db, co, &day, &rows, now);
        return;
    }
    let can = available(g, co, now);
    let easy: Vec<String> = can.iter().filter(|c| EASY.contains(&c.as_str())).cloned().collect();
    let first = if easy.is_empty() { None } else { Some(pick(hid, &day, &easy).remove(0)) };
    let mut deal: Vec<(String, i64)> = vec![];
    if let Some(f) = &first {
        deal.push((f.clone(), 1));
    }
    let rest: Vec<String> = can.iter().filter(|c| Some(*c) != first.as_ref()).cloned().collect();
    for c in pick(hid, &day, &rest) {
        let t = fit_target(g, co, &c, target_of(&c, hid, &day), now);
        deal.push((c, t));
    }
    for (code, target) in deal.into_iter().take(DAILY_COUNT) {
        let id = next_id(db, "quest");
        db.daily_quests().insert(DailyQuests { id, hid: hid.to_string(), day: day.clone(), code, assigned_at: iso(now), expires_at: iso(midnight_after(now)), claimed_at: None, target: Some(target) });
    }
}

fn newest_slots(db: &Local, hid: &str) -> Vec<DeliveryQuests> {
    let all: Vec<DeliveryQuests> = db.delivery_quests().hid().filter(&hid.to_string()).collect();
    let mut out: Vec<DeliveryQuests> = vec![];
    for q in all {
        match out.iter().position(|o| o.slot == q.slot) {
            Some(i) => {
                if q.id > out[i].id {
                    out[i] = q;
                }
            }
            None => out.push(q),
        }
    }
    out.sort_by_key(|q| q.slot);
    out
}

fn deliverable(g: &Game, level: i64) -> Vec<String> {
    quests_data(g)["delivery_items"].as_array().map(|a| a.iter().filter_map(|x| x.as_str()).filter(|i| g.item_level.get(*i).copied().unwrap_or(99) <= level).map(|s| s.to_string()).collect()).unwrap_or_default()
}

fn delivery_order(g: &Game, item: &str, level: i64, roll: f64) -> (i64, i64, i64) {
    let d = quests_data(g);
    let typical = d["typical"][level.clamp(0, 60) as usize].as_f64().unwrap_or(0.0);
    let p = price(g, item);
    let qty = round_int(typical * d["hours"].as_f64().unwrap_or(3.0) / p).max(1);
    let (lo, hi) = (d["bonus"][0].as_f64().unwrap_or(1.1), d["bonus"][1].as_f64().unwrap_or(1.5));
    let credits = qty as f64 * p * (lo + (hi - lo) * roll.clamp(0.0, 1.0));
    let qb = d["books"][level.clamp(0, 60) as usize].as_i64().unwrap_or(0);
    let books = qb.max(round_int(qty as f64 * p * d["books_share"].as_f64().unwrap_or(0.0) / price(g, "books")));
    (qty, round_hundreds(credits).max(100.0) as i64, books)
}

fn deal_deliveries(g: &Game, db: &Local, co: &Co, hid: &str, now: i64) {
    let level = co.st.campus_level;
    let items = deliverable(g, level);
    if items.is_empty() {
        return;
    }
    let mut newest = newest_slots(db, hid);
    let iso_now = iso(now);
    let today = day_of(now);
    let mut taken: Vec<String> = newest.iter().filter(|q| q.delivered_at.as_deref().map(|d| d[..10] == today[..]).unwrap_or(false)).map(|q| q.item.clone()).collect();
    for q in newest.clone() {
        if q.delivered_at.is_some() || q.expires_at.as_str() <= iso_now.as_str() {
            continue;
        }
        if taken.contains(&q.item) {
            db.delivery_quests().id().delete(q.id);
        } else {
            taken.push(q.item.clone());
        }
    }
    newest = newest_slots(db, hid);
    let slots = quests_data(g)["slots"].as_i64().unwrap_or(3);
    let days = quests_data(g)["days"].as_i64().unwrap_or(7);
    for slot in 0..slots {
        let q = newest.iter().find(|x| x.slot == slot);
        if let Some(q) = q {
            if q.delivered_at.is_none() && q.expires_at.as_str() > iso_now.as_str() {
                continue;
            }
            if let Some(d) = &q.delivered_at {
                if day_of(now).as_str() <= &d[..10] {
                    continue;
                }
            }
        }
        let free: Vec<&String> = items.iter().filter(|i| !taken.contains(i)).collect();
        if free.is_empty() {
            continue;
        }
        let last = q.map(|x| x.id).unwrap_or(0);
        let item = free.iter().min_by_key(|i| sha_hex(&format!("delivery|{}|{}|{}|{}", hid, slot, last, i))).unwrap().to_string();
        taken.push(item.clone());
        let roll = sha_mod(&format!("delivery-bonus|{}|{}|{}", hid, slot, last), 1001) as f64 / 1000.0;
        let (qty, credits, books) = delivery_order(g, &item, level, roll);
        let id = next_id(db, "delivery");
        db.delivery_quests().insert(DeliveryQuests { id, hid: hid.to_string(), slot, item, qty, credits, books, created_at: iso_now.clone(), expires_at: iso(now + days * 86_400_000_000), delivered_at: None });
    }
}

fn deliveries_view(g: &Game, db: &Local, co: &Co, hid: &str, now: i64) -> Value {
    let iso_now = iso(now);
    let stock = |i: &str| co.stock.iter().find(|s| s.item == i).map(|s| s.qty).unwrap_or(0.0);
    Value::Array(newest_slots(db, hid).iter().filter(|q| q.delivered_at.is_some() || q.expires_at.as_str() > iso_now.as_str()).map(|q| {
        json!({"id": q.id, "item": q.item, "name": g.names.get(&q.item).cloned().unwrap_or(q.item.clone()), "qty": q.qty, "have": (stock(&q.item).min(q.qty as f64)) as i64, "credits": q.credits, "books": q.books,
               "expiresAt": q.expires_at, "delivered": q.delivered_at.is_some(), "canShip": q.delivered_at.is_none() && stock(&q.item) + 1e-9 >= q.qty as f64})
    }).collect())
}

pub fn quests(g: &Game, db: &Local, hid: &str, now: i64) -> Result<Value, Value> {
    ensure_state(db, hid, now);
    let co = load(db, hid).ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))?;
    assign_today(g, db, &co, hid, now);
    deal_deliveries(g, db, &co, hid, now);
    let level = campus_level(&co);
    let day = day_of(now);
    let mut rows: Vec<DailyQuests> = db.daily_quests().hid().filter(&hid.to_string()).filter(|q| q.day == day).collect();
    rows.sort_by_key(|q| q.id);
    let view: Vec<Value> = rows.iter().filter(|q| pool(&q.code).is_some()).map(|q| {
        let target = q.target.unwrap_or_else(|| target_of(&q.code, hid, &q.day));
        let p = progress(db, q);
        json!({"id": q.id, "day": q.day, "code": q.code, "title": title_of(&q.code, target), "target": target, "progress": p, "expiresAt": q.expires_at, "claimed": q.claimed_at.is_some(), "claimable": q.claimed_at.is_none() && p >= target})
    }).collect();
    let daily = crate::views::streak_status(g, &co.st, now);
    let books = quests_data(g)["books"][level.clamp(0, 60) as usize].clone();
    let from = quests_data(g)["delivery_items"].as_array().map(|a| a.iter().filter_map(|x| x.as_str()).map(|i| g.item_level.get(i).copied().unwrap_or(99)).min().unwrap_or(1)).unwrap_or(1);
    Ok(json!({"err": 0, "quests": view, "reward": {"credits": g.quest_credits.get(&level).copied().unwrap_or(0.0) as i64, "books": books}, "endsAt": iso(midnight_after(now)),
        "daily": daily, "streak": daily["current"], "deliveries": deliveries_view(g, db, &co, hid, now), "deliveriesFrom": from}))
}

fn id_arg(v: &str) -> Result<u64, Value> {
    let x = v.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64);
    let Some(x) = x else { return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid id"})) };
    if x < 1 {
        return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "id out of range"}));
    }
    Ok(x as u64)
}

pub fn deliver(g: &Game, db: &Local, hid: &str, id: &str, now: i64) -> Result<Value, Value> {
    let qid = id_arg(id)?;
    ensure_state(db, hid, now);
    let Some(mut q) = db.delivery_quests().id().find(&qid).filter(|q| q.hid == hid) else {
        return Err(err("not_found", "Delivery quest not found", "delivery_quest_not_found", json!({})));
    };
    if q.delivered_at.is_some() {
        return Err(err("already_claimed", "Already delivered", "already_delivered", json!({})));
    }
    if q.expires_at.as_str() <= iso(now).as_str() {
        return Err(err("expired", "This delivery quest has ended", "this_delivery_quest_has_ended", json!({})));
    }
    let mut co = load(db, hid).ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))?;
    let have = co.stock.iter().find(|s| s.item == q.item).map(|s| s.qty).unwrap_or(0.0);
    if have + 1e-9 < q.qty as f64 {
        return Err(err("stock", &format!("Not enough {}", g.names.get(&q.item).map(|n| n.to_lowercase()).unwrap_or_default()), "not_enough_item", json!({"item": q.item})));
    }
    if let Some(r) = co.stock.iter_mut().find(|s| s.item == q.item) {
        r.qty = (r.qty - q.qty as f64).max(0.0);
    }
    credit(db, now, hid, q.credits, "delivery_reward");
    let level = co.st.storage_level;
    let books = add_stock(g, &mut co, "books", q.books as f64, level);
    save(db, &co);
    q.delivered_at = Some(iso(now));
    let (item, qty, credits) = (q.item.clone(), q.qty, q.credits);
    db.delivery_quests().id().update(q);
    emit(db, now, "delivery_completed", hid, json!({"item": item, "qty": qty}), false);
    facts_edit(db, hid, |f| f.deliveries += 1);
    Ok(json!({"err": 0, "credits": credits, "books": books}))
}

pub fn claim(g: &Game, db: &Local, hid: &str, id: &str, now: i64) -> Result<Value, Value> {
    let qid = id_arg(id)?;
    ensure_state(db, hid, now);
    let Some(mut q) = db.daily_quests().id().find(&qid).filter(|q| q.hid == hid) else {
        return Err(err("not_found", "Quest not found", "quest_not_found", json!({})));
    };
    if q.claimed_at.is_some() {
        return Err(err("already_claimed", "Reward already claimed", "reward_already_claimed", json!({})));
    }
    if q.day != day_of(now) {
        return Err(err("expired", "This quest has expired", "this_quest_has_expired", json!({})));
    }
    let target = q.target.unwrap_or_else(|| target_of(&q.code, hid, &q.day));
    if progress(db, &q) < target {
        return Err(err("not_done", "Quest not completed yet", "quest_not_completed_yet", json!({})));
    }
    let mut co = load(db, hid).ok_or_else(|| err("no_player", "Player not found", "player_not_found", json!({})))?;
    let level = campus_level(&co);
    let credits = g.quest_credits.get(&level).copied().unwrap_or(0.0) as i64;
    q.claimed_at = Some(iso(now));
    let code = q.code.clone();
    db.daily_quests().id().update(q);
    credit(db, now, hid, credits, "quest_reward");
    let want = quests_data(g)["books"][level.clamp(0, 60) as usize].as_f64().unwrap_or(0.0);
    let storage = co.st.storage_level;
    let books = add_stock(g, &mut co, "books", want, storage);
    save(db, &co);
    emit(db, now, "quest_completed", hid, json!({"code": code}), false);
    if !db.ach_rows().hid().filter(&hid.to_string()).any(|r| r.code == "first_quest") {
        db.ach_rows().insert(AchRows { id: 0, hid: hid.to_string(), code: "first_quest".to_string(), title: "Completed a daily quest".to_string(), ts: iso(now) });
    }
    facts_edit(db, hid, |f| f.quests += 1);
    Ok(json!({"err": 0, "credits": credits, "books": books, "milestones": []}))
}
