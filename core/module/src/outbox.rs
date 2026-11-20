//! The activity log (proto_log) and the outbox: which companies changed what the map shows (the relay in the gateway copies those
//! to the world databases).
use crate::game::*;
use crate::writes::*;
use serde_json::Value;
use spacetimedb::{Local, Table};

#[spacetimedb::table(accessor = proto_log, public)]
#[derive(Clone)]
pub struct ProtoLog {
    #[primary_key]
    pub log_id: String,
    #[index(btree)]
    pub hid: String,
    pub log_type: String,
    pub data_json: String,
    pub created_at: String,
}

#[spacetimedb::table(accessor = outbox_dirty, public)]
#[derive(Clone)]
pub struct OutboxDirty {
    #[primary_key]
    pub hid: String,
    #[index(btree)]
    pub seq: u64,
    pub mask: u32, // the world databases that hold rows of this company (set by the relay)
}

fn next_seq(db: &Local, name: &str) -> u64 {
    match db.id_seq().name().find(&name.to_string()) {
        Some(mut r) => {
            let n = r.next;
            r.next += 1;
            db.id_seq().name().update(r);
            n
        }
        None => {
            db.id_seq().insert(IdSeq { name: name.to_string(), next: 2 });
            1
        }
    }
}

/// the company changed something the map shows
pub fn touch(db: &Local, hid: &str) {
    let seq = next_seq(db, "outbox");
    match db.outbox_dirty().hid().find(&hid.to_string()) {
        Some(mut r) => {
            r.seq = seq;
            db.outbox_dirty().hid().update(r);
        }
        None => {
            db.outbox_dirty().insert(OutboxDirty { hid: hid.to_string(), seq, mask: 0 });
        }
    }
}

/// one line in the player's activity log (Account > Activity log)
pub fn log_(db: &Local, now: i64, hid: &str, kind: &str, data: Value) {
    let id = next_id(db, "log");
    db.proto_log().insert(ProtoLog { log_id: format!("{:x}", id), hid: hid.to_string(), log_type: kind.to_string(), data_json: data.to_string(), created_at: iso(now) });
}

/// the days a company played (the leaderboards weigh value and Campus by it): one row per company and day
#[spacetimedb::table(accessor = player_activity, public)]
#[derive(Clone)]
pub struct PlayerActivity {
    #[primary_key]
    pub key: String,
    #[index(btree)]
    pub hid: String,
    pub day: String,
}

pub fn record_activity(db: &Local, hid: &str, now: i64) {
    let day = iso(now)[..10].to_string();
    let key = format!("{}|{}", hid, day);
    if db.player_activity().key().find(&key).is_none() {
        db.player_activity().insert(PlayerActivity { key, hid: hid.to_string(), day });
    }
}

/// the public id of a company (never the internal id): made on first use
#[spacetimedb::table(accessor = player_public, public)]
#[derive(Clone)]
pub struct PlayerPublic {
    #[primary_key]
    pub hid: String,
    #[index(btree)]
    pub pid: String,
}

pub fn pid_of(db: &Local, hid: &str) -> String {
    if let Some(r) = db.player_public().hid().find(&hid.to_string()) {
        return r.pid;
    }
    let n = db.id_seq().name().find(&"pid".to_string()).map(|r| r.next).unwrap_or(0);
    match db.id_seq().name().find(&"pid".to_string()) {
        Some(mut r) => {
            r.next += 1;
            db.id_seq().name().update(r);
        }
        None => {
            db.id_seq().insert(IdSeq { name: "pid".to_string(), next: 1 });
        }
    }
    use sha2::{Digest, Sha256};
    let d = Sha256::digest(format!("pid|{}|{}", hid, n).as_bytes());
    let pid: String = d.iter().take(8).map(|b| format!("{:02x}", b)).collect();
    db.player_public().insert(PlayerPublic { hid: hid.to_string(), pid: pid.clone() });
    pid
}
