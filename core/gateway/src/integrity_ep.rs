//! The Play Integrity endpoints of a signed-in player: a challenge, and the token's verdict (a port of systems/integrity.py).
use super::{answer, form_h, Cfg};
use crate::identity::{authed, id};
use crate::store::{configured, decode, evaluate, locks, token_urlsafe};
use axum::{body::Bytes, extract::{OriginalUri, State}, http::{HeaderMap, Method}, response::Response};
use serde_json::{json, Value};
use std::sync::Arc;

fn now_f() -> f64 {
    std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_secs_f64()
}

pub async fn endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, _m: Method, h: HeaderMap, body: Bytes) -> Response {
    let f = form_h(&body, &h);
    let report = uri.path().ends_with("/report");
    let hid = match authed(&cfg, &f, if report { "integrity_report" } else { "integrity_challenge" }, true).await {
        Ok(h) => h,
        Err(r) => return r,
    };
    let out: Value = if !report {
        id(&cfg, json!({"op": "integ_challenge", "hid": hid, "configured": configured(), "nonce": token_urlsafe(32), "now_f": now_f()})).await
    } else {
        let (token, nonce) = (f.get("token").cloned().unwrap_or_default(), f.get("nonce").cloned().unwrap_or_default());
        let t = id(&cfg, json!({"op": "integ_nonce_take", "hid": hid, "nonce": nonce, "token_given": !token.is_empty(), "now_f": now_f()})).await;
        if t["err"].as_i64().unwrap_or(0) != 0 {
            t
        } else if !configured() {
            json!({"err": 0, "status": "not_configured"})
        } else {
            match decode(&cfg, &token).await {
                None => json!({"err": 0, "status": "unavailable"}),
                Some(payload) => {
                    let (problems, verdict) = evaluate(&payload, &nonce, now_f() * 1000.0);
                    let lock = locks(&verdict);
                    let ctx = if problems.is_empty() { String::new() } else { crate::risk::context(&cfg, &hid).await };
                    id(&cfg, json!({"op": "integ_store", "hid": hid, "problems": problems, "verdict": verdict.to_string(), "locks": lock, "context": ctx})).await;
                    crate::envelope::forget(&hid);
                    json!({"err": 0, "status": "checked"})
                }
            }
        }
    };
    answer(&cfg, &out.to_string())
}
