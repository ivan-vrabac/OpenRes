//! The full game unlock (owner 2026-12-07). Free accounts hold 100 hexes per Campus level up to level 5 (100, 200, 300, 400, then 500)
//! and can not upgrade the Campus past level 5 (writes.rs campus_upgrade);
//! the one-time purchase "full_game" (5 EUR in both stores) unlocks the full limit (g.max_hexes, 5,000). Accounts created before the
//! config value "free_from" (an ISO time; unset or empty = the app is still paid, every account counts as unlocked) bought the paid app
//! and count as unlocked. A refund revokes the unlock; the gateway then suspends the account when it holds more than the free limit.
//! Nothing is ever taken away here: a company above its limit keeps its hexes and only cannot build more.
use crate::game::*;
use crate::tables::*;
use crate::config;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub const FREE_HEXES_PER_LEVEL: i64 = 100;
pub const FREE_LEVELS: i64 = 5;
pub const PRODUCT: &str = "full_game";

fn free_from(db: &Local) -> Option<String> {
    db.config().k().find(&"free_from".to_string()).map(|c| c.v.trim().to_string()).filter(|v| !v.is_empty())
}

/// the account counts as bought: a purchase that was not refunded, or created while the app was paid
pub fn unlocked(db: &Local, hid: &str) -> bool {
    if let Some(u) = db.co_unlock().hid().find(&hid.to_string()) {
        return !u.revoked;
    }
    // config "free_test": hids (comma separated) that count as free players, so the owner can test the purchase on his own account
    if db.config().k().find(&"free_test".to_string()).map(|c| c.v.split(',').any(|x| x.trim() == hid)).unwrap_or(false) {
        return false;
    }
    let Some(ff) = free_from(db) else { return true };
    db.players().hid().find(&hid.to_string()).map(|p| p.created_at.replace(' ', "T") < ff).unwrap_or(false)
}

pub fn free_limit(campus_level: i64) -> i64 {
    FREE_HEXES_PER_LEVEL * campus_level.clamp(1, FREE_LEVELS)
}

/// how many hexes (without the Campus) the company may hold
pub fn hex_cap(g: &Game, db: &Local, hid: &str, campus_level: i64) -> i64 {
    if unlocked(db, hid) {
        g.max_hexes
    } else {
        free_limit(campus_level).min(g.max_hexes)
    }
}

fn hexes_of(db: &Local, hid: &str) -> i64 {
    crate::hexstore::hexes_of(db, hid).iter().filter(|h| h.op != "campus").count() as i64
}

fn campus_of(db: &Local, hid: &str) -> i64 {
    db.co_state().hid().find(&hid.to_string()).map(|s| s.campus_level).unwrap_or(0)
}

pub fn info(g: &Game, db: &Local, hid: &str) -> Value {
    let lv = campus_of(db, hid);
    let u = db.co_unlock().hid().find(&hid.to_string());
    json!({"err": 0, "unlocked": unlocked(db, hid), "hexes": hexes_of(db, hid), "freeLimit": free_limit(lv), "cap": hex_cap(g, db, hid, lv),
           "campusLevel": lv, "source": u.as_ref().map(|u| u.source.clone()), "txn": u.as_ref().map(|u| u.txn.clone()), "revoked": u.map(|u| u.revoked)})
}

/// a verified purchase (the gateway checked it with the store and that the transaction belongs to no other account)
pub fn set(g: &Game, db: &Local, hid: &str, source: &str, txn: &str, now_iso: &str) -> Value {
    if db.players().hid().find(&hid.to_string()).is_none() {
        return json!({"err": 1, "code": "no_player"});
    }
    let row = CoUnlock { hid: hid.to_string(), source: source.to_string(), txn: txn.to_string(), at: now_iso.to_string(), revoked: false };
    match db.co_unlock().hid().find(&hid.to_string()) {
        Some(_) => {
            db.co_unlock().hid().update(row);
        }
        None => {
            db.co_unlock().insert(row);
        }
    }
    info(g, db, hid)
}

/// a refund of that transaction: the unlock ends; the answer says whether the company is above the free limit
pub fn revoke(g: &Game, db: &Local, hid: &str, txn: &str) -> Value {
    let Some(mut u) = db.co_unlock().hid().find(&hid.to_string()) else {
        return json!({"err": 1, "code": "no_unlock"});
    };
    if u.txn != txn {
        return json!({"err": 1, "code": "other_txn"});
    }
    u.revoked = true;
    db.co_unlock().hid().update(u);
    let mut out = info(g, db, hid);
    // above the free game: more hexes than the free limit, or a Campus past level 5 (owner: banned after a refund)
    let over = out["hexes"].as_i64().unwrap_or(0) > out["freeLimit"].as_i64().unwrap_or(0) || out["campusLevel"].as_i64().unwrap_or(0) > FREE_LEVELS;
    out["over"] = json!(over);
    out
}
