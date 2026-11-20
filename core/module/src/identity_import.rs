//! The migration of the old server's identity tables: rows as JSON objects with the column names of the old database.
use crate::identity::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub fn import(db: &Local, b: &Value) -> Value {
    let rows = b["rows"].as_array().cloned().unwrap_or_default();
    let st = |r: &Value, k: &str| r[k].as_str().unwrap_or("").to_string();
    let os = |r: &Value, k: &str| r[k].as_str().map(|x| x.to_string());
    let n = |r: &Value, k: &str| r[k].as_i64().unwrap_or(0);
    let mut count = 0;
    for r in &rows {
        match b["table"].as_str().unwrap_or("") {
            "accounts" => {
                let name = st(r, "company_name");
                if db.accounts().hid().find(&st(r, "hID")).is_none() && db.accounts().norm().find(&norm_name(&name)).is_none() {
                    db.accounts().insert(Accounts { hid: st(r, "hID"), norm: norm_name(&name), name, created_at: st(r, "created_at"), name_changes: n(r, "name_changes"), delete_at: os(r, "delete_at") });
                    count += 1;
                }
            }
            "auth_identities" => {
                let key = format!("{}|{}", st(r, "provider"), st(r, "subject"));
                if db.auth_identities().key().find(&key).is_none() {
                    db.auth_identities().insert(AuthIdentities { key, provider: st(r, "provider"), subject: st(r, "subject"), hid: st(r, "hid"), email: os(r, "email"), created_at: st(r, "created_at") });
                    count += 1;
                }
            }
            "player_auth" => {
                if db.player_auth().hid().find(&st(r, "hid")).is_none() {
                    db.player_auth().insert(PlayerAuth { hid: st(r, "hid"), pw_hash: st(r, "pw_hash"), updated_at: n(r, "updated_at") });
                    count += 1;
                }
            }
            "legal_acceptance" => {
                let key = format!("{}|{}", st(r, "hid"), st(r, "version"));
                if db.legal_acceptance().key().find(&key).is_none() {
                    db.legal_acceptance().insert(LegalAcceptance { key, hid: st(r, "hid"), version: st(r, "version"), ts: st(r, "ts") });
                    count += 1;
                }
            }
            "contact_messages" => {
                db.contact_messages().insert(ContactMessages { id: 0, ts: st(r, "ts"), topic: st(r, "topic"), reply_to: st(r, "reply_to"), company: st(r, "company"), message: st(r, "message"), handled: n(r, "handled") });
                count += 1;
            }
            "player_bans" => {
                let key = format!("{}|{}", st(r, "hid"), st(r, "kind"));
                if db.player_bans().key().find(&key).is_none() {
                    db.player_bans().insert(PlayerBans { key, hid: st(r, "hid"), kind: st(r, "kind"), until: os(r, "until"), reason: st(r, "reason"), ts: st(r, "ts") });
                    count += 1;
                }
            }
            "player_devices" => {
                let key = format!("{}|{}", st(r, "hid"), st(r, "device"));
                if db.player_devices().key().find(&key).is_none() {
                    db.player_devices().insert(PlayerDevices { key, hid: st(r, "hid"), device: st(r, "device"), first_seen: st(r, "first_seen"), last_seen: st(r, "last_seen") });
                    count += 1;
                }
            }
            "cheat_signals" => {
                db.cheat_signals().insert(CheatSignals { id: 0, ts: st(r, "ts"), hid: st(r, "hid"), kind: st(r, "kind"), detail: st(r, "detail"), lat: r["lat"].as_f64(), lng: r["lng"].as_f64(), reviewed: n(r, "reviewed") });
                count += 1;
            }
            "reports" => {
                let once_key = format!("{}|{}|{}|{}", st(r, "reporter_hid"), st(r, "kind"), r["message_id"].as_i64().unwrap_or(0), st(r, "target_hid"));
                if db.reports().once_key().find(&once_key).is_none() {
                    db.reports().insert(Reports { id: 0, ts: st(r, "ts"), reporter_hid: st(r, "reporter_hid"), target_hid: st(r, "target_hid"), once_key, kind: st(r, "kind"), reason: st(r, "reason"), note: st(r, "note"),
                        status: st(r, "status"), action: os(r, "action"), handled_at: os(r, "handled_at") });
                    count += 1;
                }
            }
            "mod_settings" => {
                if db.mod_settings().key().find(&st(r, "key")).is_none() {
                    db.mod_settings().insert(ModSettings { key: st(r, "key"), value: st(r, "value") });
                    count += 1;
                }
            }
            "mod_log" => {
                db.mod_log().insert(ModLog { id: 0, ts: st(r, "ts"), action: st(r, "action"), target: st(r, "target"), detail: st(r, "detail") });
                count += 1;
            }
            "app_attest_keys" => {
                if db.app_attest_keys().key_id().find(&st(r, "key_id")).is_none() {
                    let point = r["point"].as_str().map(|p| p.to_string()).unwrap_or_default();
                    db.app_attest_keys().insert(AppAttestKeys { key_id: st(r, "key_id"), hid: st(r, "hid"), point, created: st(r, "created"), counter: n(r, "counter") });
                    count += 1;
                }
            }
            "store_proofs" => {
                let key = format!("{}|{}", st(r, "hid"), st(r, "platform"));
                if db.store_proofs().key().find(&key).is_none() {
                    db.store_proofs().insert(StoreProofs { key, hid: st(r, "hid"), platform: st(r, "platform"), verdict: st(r, "verdict"), checked_at: st(r, "checked_at") });
                    count += 1;
                }
            }
            "co_integrity" => {
                if db.co_integrity().hid().find(&st(r, "hid")).is_none() {
                    db.co_integrity().insert(CoIntegrity { hid: st(r, "hid"), ok: n(r, "ok"), problems: st(r, "problems"), verdict: st(r, "verdict"), checked_at: os(r, "checked_at"), nonce: None, nonce_until: None, locked: n(r, "locked") });
                    count += 1;
                }
            }
            _ => return gerr("bad_input", "Unknown table", "bad_input", json!({})),
        }
    }
    json!({"err": 0, "imported": count})
}
