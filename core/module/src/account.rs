//! What the old server (sign-in, accounts, moderation) needs from the game core: a company row for a new player, a new name, credits
//! (read and debit), and the removal of a company. These are internal calls: the gateway lets only the old server make them.
use crate::ach::*;
use crate::outbox::*;
use crate::quests::*;
use crate::sched::*;
use crate::tables::*;
use crate::writes::*;
use crate::game::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub fn create_player(db: &Local, hid: &str, name: &str, country: Option<String>, created_at: &str, credits: i64) -> Value {
    if db.players().hid().find(&hid.to_string()).is_none() {
        db.players().insert(Players { hid: hid.to_string(), company_name: name.to_string(), credits, xp: 0.0, level: 1, country_code: country, created_at: created_at.to_string(), pos_lat: None, pos_lng: None, pos_at: None });
    }
    json!({"err": 0})
}

pub fn rename(db: &Local, hid: &str, name: &str) -> Value {
    if let Some(mut p) = db.players().hid().find(&hid.to_string()) {
        p.company_name = name.to_string();
        db.players().hid().update(p);
        touch(db, hid); // the world databases show the name
    }
    json!({"err": 0})
}

pub fn credits(db: &Local, hid: &str) -> Value {
    match db.players().hid().find(&hid.to_string()) {
        Some(p) => json!({"err": 0, "credits": p.credits}),
        None => json!({"err": 1, "code": "no_player"}),
    }
}

pub fn debit_credits(db: &Local, hid: &str, amount: i64, kind: &str, now: i64) -> Value {
    match debit(db, now, hid, amount, kind) {
        Ok(()) => json!({"err": 0}),
        Err(e) => e,
    }
}

/// delete a company from this shard (account deletion); the world databases are cleaned by the relay (the company has no snapshot any more)
pub fn purge(db: &Local, hid: &str) -> Value {
    let h = hid.to_string();
    macro_rules! wipe {
        ($t:ident, $idx:ident, $pk:ident) => {
            let ids: Vec<_> = db.$t().$idx().filter(&h).map(|r| r.$pk).collect();
            for id in ids {
                db.$t().$pk().delete(id);
            }
        };
    }
    crate::hexstore::wipe_company(db, hid);
    wipe!(co_supervisors, hid, id);
    wipe!(co_education, hid, id);
    wipe!(co_stock, hid, id);
    wipe!(co_carry, hid, id);
    wipe!(co_plants, hid, id);
    wipe!(co_supplies, hid, id);
    wipe!(ledger, hid, id);
    wipe!(game_events, hid, id);
    wipe!(ach_rows, hid, id);
    wipe!(ach_seen, hid, id);
    wipe!(daily_quests, hid, id);
    wipe!(delivery_quests, hid, id);
    let logs: Vec<String> = db.proto_log().hid().filter(&h).map(|r| r.log_id).collect();
    for l in logs {
        db.proto_log().log_id().delete(l);
    }
    let acts: Vec<String> = db.player_activity().hid().filter(&h).map(|r| r.key).collect();
    for a in acts {
        db.player_activity().key().delete(a);
    }
    db.co_moves().hid().delete(&h);
    db.co_luxury().hid().delete(&h);
    db.co_unlock().hid().delete(&h);
    db.co_state().hid().delete(&h);
    db.ach_facts().hid().delete(&h);
    db.player_public().hid().delete(&h);
    crate::notif::purge(db, hid);
    if let Some(s) = db.notif_sched().hid().find(&h) {
        db.sched_q().scheduled_id().delete(s.sid);
        db.notif_sched().hid().delete(&h);
    }
    db.players().hid().delete(&h);
    touch(db, hid); // the relay sees that the company is gone and clears the map
    let _ = game();
    json!({"err": 0})
}
