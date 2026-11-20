//! Notifications: what is due and when. A port of systems/notify.py (due, next_timed, storage_eta): every company has ONE scheduled
//! wake-up (the earliest moment something happens to it: a training or a Campus move ends, a lease enters its last days, its storage
//! reaches the warning level or is full); it is moved after every write. When it fires, the company is collected (so the numbers
//! are exact) and the notifications that are true are queued (notify_msgs) for the gateway to hand to the notification service.
use crate::economy::*;
use crate::game::*;
use crate::plants::running_parts;
use crate::tables::*;
use crate::writes::*;
use serde_json::{json, Value};
use spacetimedb::{Local, ReducerContext, ScheduleAt, Table, Timestamp};
use std::collections::HashMap;

const LEASE_WARN_DAYS: i64 = 3;
const ETA_MIN_S: f64 = 20.0;
const ETA_MAX_S: f64 = 900.0;
const ETA_FRESH_S: f64 = 60.0;
const DAY_US: i64 = 86_400_000_000;

#[spacetimedb::table(accessor = sched_q, scheduled(run_sched))]
pub struct SchedQ {
    #[primary_key]
    #[auto_inc]
    pub scheduled_id: u64,
    pub scheduled_at: ScheduleAt,
    pub hid: String,
}

/// one wake-up per company: when, and when it was worked out
#[spacetimedb::table(accessor = notif_sched, public)]
#[derive(Clone)]
pub struct NotifSched {
    #[primary_key]
    pub hid: String,
    pub sid: u64,
    pub at: i64,
    pub made: i64,
}

#[spacetimedb::table(accessor = notif_once, public)]
#[derive(Clone)]
pub struct NotifOnce {
    #[primary_key]
    pub key: String,
    pub ts: String,
}

#[spacetimedb::reducer]
pub fn run_sched(ctx: &ReducerContext, row: SchedQ) {
    let now = ctx.timestamp.to_micros_since_unix_epoch();
    notify_check(game(), &ctx.db, &row.hid, now);
}

fn queue(db: &Local, now: i64, hid: &str, kind: &str, tkey: &str, bkey: &str, params: Value) {
    crate::notif::deliver_notice(db, now, hid, kind, tkey, bkey, &params);
}

/// once per key: true when it was new
fn once(db: &Local, key: &str, now: i64) -> bool {
    if db.notif_once().key().find(&key.to_string()).is_some() {
        return false;
    }
    db.notif_once().insert(NotifOnce { key: key.to_string(), ts: iso(now) });
    true
}

fn pct_of(db: &Local, hid: &str) -> i64 {
    crate::notif::storage_pct(db, hid)
}

/// storage notifications the moment a collection reaches a level (each once a day)
pub fn storage_notices(g: &Game, db: &Local, co: &Co, now: i64) {
    let cap = capacity(g, co.st.storage_level);
    if cap <= 0.0 {
        return;
    }
    let used = used(g, co);
    let pct = pct_of(db, &co.hid);
    let today = iso(now)[..10].to_string();
    if used >= cap - 0.5 {
        if once(db, &format!("full:{}:{}", co.hid, today), now) {
            queue(db, now, &co.hid, "storage_full", "notifStorageFullTitle", "notifStorageFullBody", json!({}));
        }
    } else if used >= cap * pct as f64 / 100.0 && once(db, &format!("high:{}:{}", co.hid, today), now) {
        queue(db, now, &co.hid, "storage_high", "notifStorageHighTitle", "notifStorageHighBody", json!({"percent": (used * 100.0 / cap) as i64}));
    }
}

/// what the clock brought for one company (the timed things first, then the storage after a collection)
pub fn notify_check(g: &Game, db: &Local, hid: &str, now: i64) {
    let Some(mut co) = load(db, hid) else { return };
    let now_iso = iso(now);
    let day_ago = iso(now - DAY_US);
    let today = now_iso[..10].to_string();
    for e in &co.edu {
        if e.finish_at.as_str() <= now_iso.as_str() && e.finish_at.as_str() > day_ago.as_str() && once(db, &format!("edu:{}", e.id), now) {
            queue(db, now, hid, "education_done", "notifSupervisorTrainedTitle", "notifSupervisorTrainedBody", json!({"education_id": e.to_step}));
        }
    }
    if let Some(mv) = &co.mv {
        let arrived = parse_iso(&mv.started_at).unwrap_or(now) + (g.move_hours * 3_600_000_000.0) as i64;
        if now - DAY_US < arrived && arrived <= now && once(db, &format!("move:{}:{}", hid, mv.started_at), now) {
            queue(db, now, hid, "campus_arrived", "notifCampusMovedTitle", "notifCampusMovedBody", json!({}));
        }
    }
    let soon = iso(now + LEASE_WARN_DAYS * DAY_US);
    let n = co.hexes.iter().filter(|h| h.op != "campus" && h.lease_until.as_deref().map(|l| l > now_iso.as_str() && l <= soon.as_str()).unwrap_or(false)).count();
    if n > 0 && once(db, &format!("lease:{}:{}", hid, today), now) {
        queue(db, now, hid, "lease_ending", "notifLeasesEndingTitle", "notifLeasesEndingBody", json!({"count": n}));
    }
    // a collection: the company is as it is now (a finished training, a Campus that arrived), and the storage is looked at
    collect(g, &mut co, now, false);
    save(db, &co);
    if let Some(fresh) = load(db, hid) {
        storage_notices(g, db, &fresh, now);
    }
    reschedule(g, db, hid, now, true);
}

fn storage_net_per_hour(g: &Game, co: &Co, now: i64) -> f64 {
    let mut net: f64 = income_per_hour(g, co, now).iter().map(|(i, q)| stock_units(g, i, *q)).sum();
    if !co.plants.is_empty() {
        let eff = output_factor(g, co, now);
        let stock: HashMap<String, f64> = co.stock.iter().map(|s| (s.item.clone(), s.qty)).collect();
        for (key, parts) in running_parts(g, co, now, &stock) {
            let Some(p) = co.plants.iter().find(|p| p.key == key) else { continue };
            let mix = mix_of(g, &key, p);
            for (i, part) in parts {
                let (inputs, (out, qty), hours, kwh) = batch(g, &key, i);
                let taken: f64 = inputs.iter().map(|(n, q)| stock_units(g, n, units(g, n, *q))).sum::<f64>() + kwh;
                let one = stock_units(g, &out, units(g, &out, qty)) - taken;
                net += one * p.level as f64 / hours * eff / mix.len() as f64 * part;
            }
        }
    }
    net
}

/// how late a storage may be looked at again, by how long its owner has not played
fn eta_cap(played_at: Option<&str>, now: i64) -> f64 {
    let idle = played_at.and_then(parse_iso).map(|p| (now - p) as f64 / 1e6).unwrap_or(0.0);
    if idle < 86_400.0 {
        ETA_MAX_S
    } else if idle < 7.0 * 86_400.0 {
        3600.0
    } else {
        6.0 * 3600.0
    }
}

fn storage_eta(g: &Game, db: &Local, co: &Co, now: i64) -> Option<i64> {
    let cap = capacity(g, co.st.storage_level);
    let used = used(g, co);
    let pct = pct_of(db, &co.hid);
    let left: Vec<f64> = [cap * pct as f64 / 100.0, cap - 0.5].iter().map(|x| x - used).filter(|x| *x > 0.0).collect();
    if left.is_empty() {
        return None;
    }
    let net = storage_net_per_hour(g, co, now);
    if net <= 1e-9 {
        return None;
    }
    let min_left = left.iter().cloned().fold(f64::INFINITY, f64::min);
    let secs = ETA_MIN_S.max((min_left / net * 3600.0 + 1.0).min(eta_cap(co.st.played_at.as_deref(), now)));
    Some(now + (secs * 1e6) as i64)
}

/// the next moment something happens to the company (None: nothing is under way)
pub fn next_due(g: &Game, db: &Local, co: &Co, now: i64) -> Option<i64> {
    let now_iso = iso(now);
    let mut times: Vec<i64> = vec![];
    for e in &co.edu {
        if e.finish_at.as_str() > now_iso.as_str() {
            times.extend(parse_iso(&e.finish_at));
        }
    }
    if let Some(mv) = &co.mv {
        let arrives = parse_iso(&mv.started_at).unwrap_or(now) + (g.move_hours * 3_600_000_000.0) as i64;
        if arrives > now {
            times.push(arrives);
        }
    }
    let warn = LEASE_WARN_DAYS * DAY_US;
    let beyond = iso(now + warn);
    if let Some(m) = co.hexes.iter().filter(|h| h.op != "campus").filter_map(|h| h.lease_until.as_deref()).filter(|l| *l > beyond.as_str()).filter_map(parse_iso).min() {
        times.push(m - warn);
    }
    if co.hexes.iter().any(|h| h.op != "campus" && h.lease_until.as_deref().map(|l| l > now_iso.as_str()).unwrap_or(false)) {
        times.push(now - now.rem_euclid(DAY_US) + DAY_US);
    }
    times.extend(storage_eta(g, db, co, now));
    times.into_iter().min()
}

/// move the company's wake-up (one per company); force: work it out again even if it was worked out a moment ago
pub fn reschedule(g: &Game, db: &Local, hid: &str, now: i64, force: bool) {
    let old = db.notif_sched().hid().find(&hid.to_string());
    if !force {
        if let Some(o) = &old {
            if (now - o.made) as f64 / 1e6 < ETA_FRESH_S {
                return;
            }
        }
    }
    let Some(co) = load(db, hid) else { return };
    let at = next_due(g, db, &co, now);
    if let Some(o) = &old {
        db.sched_q().scheduled_id().delete(o.sid);
    }
    match at {
        Some(t) => {
            let row = db.sched_q().insert(SchedQ { scheduled_id: 0, scheduled_at: Timestamp::from_micros_since_unix_epoch(t.max(now + 1_000_000)).into(), hid: hid.to_string() });
            let n = NotifSched { hid: hid.to_string(), sid: row.scheduled_id, at: t, made: now };
            if old.is_some() {
                db.notif_sched().hid().update(n);
            } else {
                db.notif_sched().insert(n);
            }
        }
        None => {
            db.notif_sched().hid().delete(&hid.to_string());
        }
    }
}

/// (re)schedule every company of this shard (after an import); returns how many
pub fn schedule_all(g: &Game, db: &Local, now: i64) -> usize {
    let hids: Vec<String> = db.co_state().iter().map(|s| s.hid).collect();
    for h in &hids {
        reschedule(g, db, h, now, true);
    }
    hids.len()
}
