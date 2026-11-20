//! The flag log for the moderators: a cheat flag (impossible jump, fake GPS, failed device check) is kept with what the company had been doing just before
//! (its last activity log lines). Only flagged moments are kept, for as long as the "cheat signals" retention says (up to a year); the normal activity log
//! stays 7 days.
use super::Cfg;
use crate::identity::id;
use crate::orch::{call, shard_db};
use serde_json::{json, Value};
use std::sync::Arc;

/// the company's last 40 activity log lines as compact JSON text ("" when there are none)
pub async fn context(cfg: &Cfg, hid: &str) -> String {
    let Some(r) = call(cfg, &shard_db(cfg, hid), "game_log", true, &[("hid", hid.to_string()), ("offset", "0".to_string())], None).await else { return String::new() };
    let lines: Vec<Value> = r["entries"].as_array().cloned().unwrap_or_default().into_iter().take(40)
        .map(|e| json!({"ts": e["ts"], "type": e["type"], "data": e["data"]})).collect();
    if lines.is_empty() {
        return String::new();
    }
    json!({"log": lines}).to_string()
}

/// a flag raised inside a request (the answer carried `_signal`): kept in the background
pub fn record(cfg: Arc<Cfg>, hid: String, sig: Value) {
    tokio::spawn(async move {
        let ctx = context(&cfg, &hid).await;
        let _ = id(&cfg, json!({"op": "signal_add", "hid": hid, "kind": sig["kind"], "detail": sig["detail"], "lat": sig["lat"], "lng": sig["lng"], "context": ctx})).await;
    });
}
