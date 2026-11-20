//! What the moderator page needs from a player shard: public ids, the campus level, a company's game picture, and the wipe of a cheater's game.
use crate::game::*;
use crate::tables::*;
use crate::market::*;
use crate::ach::*;
use crate::quests::*;
use crate::plants::*;
use crate::outbox::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub fn batch(db: &Local, hids: &[String]) -> Value {
    let mut out = serde_json::Map::new();
    for h in hids {
        if db.players().hid().find(h).is_none() {
            continue;
        }
        let campus = db.co_state().hid().find(h).map(|s| s.campus_level).unwrap_or(0);
        out.insert(h.clone(), json!({"pid": pid_of(db, h), "campus": campus}));
    }
    Value::Object(out)
}

pub fn info(db: &Local, hid: &str) -> Value {
    let Some(p) = db.players().hid().find(&hid.to_string()) else { return json!({"err": 1, "code": "no_player"}) };
    let st = db.co_state().hid().find(&hid.to_string());
    let hexes = db.co_hexes().hid().filter(&hid.to_string()).filter(|h| h.op != "campus").count();
    let days = db.player_activity().hid().filter(&hid.to_string()).count();
    let mut logs: Vec<crate::outbox::ProtoLog> = db.proto_log().hid().filter(&hid.to_string()).collect();
    logs.sort_by(|a, b| b.created_at.cmp(&a.created_at));
    let log: Vec<Value> = logs.iter().take(100).map(|r| json!({"ts": r.created_at, "type": r.log_type, "data": r.data_json})).collect();
    json!({"err": 0, "pid": pid_of(db, hid), "created": p.created_at, "credits": p.credits, "invested": p.xp, "country": p.country_code.clone().unwrap_or_default(),
           "position": {"lat": p.pos_lat, "lng": p.pos_lng, "at": p.pos_at},
           "campus": st.map(|s| json!({"level": s.campus_level, "lat": s.campus_lat, "lng": s.campus_lng})), "hexes": hexes, "daysPlayed": days, "log": log})
}

/// a company's whole game goes (the account, its ban, reports and cheat signals stay): Campus, hexes, storage, plants, quests, credits
pub fn wipe_game(db: &Local, hid: &str) -> Value {
    let h = hid.to_string();
    let mut n: i64 = 0;
    macro_rules! wipe {
        ($t:ident, $idx:ident, $pk:ident) => {
            let ids: Vec<_> = db.$t().$idx().filter(&h).map(|r| r.$pk).collect();
            for id in ids {
                db.$t().$pk().delete(id);
                n += 1;
            }
        };
    }
    wipe!(co_hexes, hid, id);
    wipe!(co_supervisors, hid, id);
    wipe!(co_education, hid, id);
    wipe!(co_stock, hid, id);
    wipe!(co_carry, hid, id);
    wipe!(co_plants, hid, id);
    wipe!(co_supplies, hid, id);
    wipe!(ach_rows, hid, id);
    wipe!(ach_seen, hid, id);
    wipe!(daily_quests, hid, id);
    wipe!(delivery_quests, hid, id);
    for t in [db.co_moves().hid().delete(&h), db.co_luxury().hid().delete(&h), db.co_state().hid().delete(&h), db.ach_facts().hid().delete(&h)] {
        n += t as i64;
    }
    if let Some(mut p) = db.players().hid().find(&h) {
        p.credits = 0;
        p.xp = 0.0;
        db.players().hid().update(p);
    }
    crate::outbox::touch(db, hid);
    json!({"err": 0, "n": n})
}

/// the buy orders of a wiped company are cancelled (their escrow is not paid back)
pub fn wipe_orders(db: &Local, hid: &str) -> Value {
    let mut n = 0;
    for mut o in db.market_orders().hid().filter(&hid.to_string()).filter(|o| o.status == "open").collect::<Vec<_>>() {
        o.status = "cancelled".to_string();
        o.qty_open = 0.0;
        o.escrow = 0.0;
        db.market_orders().id().update(o);
        n += 1;
    }
    json!({"err": 0, "n": n})
}
