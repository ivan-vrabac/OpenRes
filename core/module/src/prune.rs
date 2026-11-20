//! The janitor of a player shard (the old server's retention rules): activity log 7 days, game events 7 days, credit ledger 90 days, played days 110 days,
//! idempotency records 3 days, notification counters 3 days. Without it the rows of players who never open their log would pile up in memory for ever.
use crate::game::*;
use crate::mwrites::*;
use crate::notif::*;
use crate::outbox::*;
use crate::tables::*;
use crate::writes::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

const DAY: i64 = 86_400_000_000;

/// removes up to `limit` old rows; returns how many went (the caller repeats until it is below the limit)
pub fn prune_old(db: &Local, now: i64, limit: usize) -> Value {
    let mut left = limit;
    let mut gone = 0usize;
    let c7 = iso(now - 7 * DAY);
    let c90 = iso(now - 90 * DAY);
    let c3 = iso(now - 3 * DAY);
    let day110 = iso(now - 110 * DAY)[..10].to_string();
    let day3 = iso(now - 3 * DAY)[..10].to_string();
    let ids: Vec<String> = db.proto_log().iter().filter(|r| r.created_at.as_str() < c7.as_str()).take(left).map(|r| r.log_id).collect();
    for i in &ids { db.proto_log().log_id().delete(i); }
    left -= ids.len(); gone += ids.len();
    let ids: Vec<u64> = db.game_events().iter().filter(|r| r.ts.as_str() < c7.as_str()).take(left).map(|r| r.id).collect();
    for i in &ids { db.game_events().id().delete(*i); }
    left -= ids.len(); gone += ids.len();
    let ids: Vec<u64> = db.ledger().iter().filter(|r| r.ts.as_str() < c90.as_str()).take(left).map(|r| r.id).collect();
    for i in &ids { db.ledger().id().delete(*i); }
    left -= ids.len(); gone += ids.len();
    let ids: Vec<String> = db.player_activity().iter().filter(|r| r.day.as_str() < day110.as_str()).take(left).map(|r| r.key).collect();
    for i in &ids { db.player_activity().key().delete(i); }
    left -= ids.len(); gone += ids.len();
    let ids: Vec<String> = db.once_log().iter().filter(|r| r.state == "done" && r.ts.as_str() < c3.as_str()).take(left).map(|r| r.key).collect();
    for i in &ids { db.once_log().key().delete(i); }
    left -= ids.len(); gone += ids.len();
    let ids: Vec<String> = db.notif_sent().iter().filter(|r| r.key.rsplit('|').next().map(|d| d < day3.as_str()).unwrap_or(false)).take(left).map(|r| r.key).collect();
    for i in &ids { db.notif_sent().key().delete(i); }
    gone += ids.len();
    let _ = left;
    json!({"err": 0, "gone": gone, "more": gone >= limit})
}
