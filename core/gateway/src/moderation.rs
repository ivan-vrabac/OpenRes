//! The moderator endpoints (a port of the second half of systems/moderation.py): /api/v1/mod/reports, company and act, with the moderator password.
//! The lists come from the identity database; public ids and the game picture are filled in from the player shards.
use super::{answer, form_h, Cfg};
use crate::identity::id;
use crate::orch::{call, hid_of_pid, market_each, shard_db};
use axum::{body::Bytes, extract::{OriginalUri, State}, http::{HeaderMap, Method}, response::Response};
use serde_json::{json, Value};
use std::collections::{HashMap, HashSet};
use std::sync::{Arc, Mutex, OnceLock};
use std::time::Instant;

/// 10 wrong passwords, then one more every minute (the old server's bucket)
fn bucket() -> &'static Mutex<(f64, Instant)> {
    static B: OnceLock<Mutex<(f64, Instant)>> = OnceLock::new();
    B.get_or_init(|| Mutex::new((10.0, Instant::now())))
}

fn allow() -> bool {
    let mut b = bucket().lock().unwrap();
    let tokens = (b.0 + b.1.elapsed().as_secs_f64() / 60.0).min(10.0);
    if tokens < 1.0 {
        *b = (tokens, Instant::now());
        return false;
    }
    *b = (tokens - 1.0, Instant::now());
    true
}

fn mod_ok(f: &HashMap<String, String>) -> bool {
    let want = std::env::var("MOD_PASSWORD").unwrap_or_default();
    let given = f.get("mod_password").cloned().unwrap_or_default();
    !want.is_empty() && want.len() == given.len() && want.bytes().zip(given.bytes()).fold(0u8, |a, (x, y)| a | (x ^ y)) == 0
}

fn gerr(code: &str, msg: &str, key: &str) -> Value {
    json!({"err": 1, "code": code, "key": key, "msg": msg})
}

fn collect(v: &Value, out: &mut HashSet<String>) {
    match v {
        Value::String(s) => {
            if let Some(h) = s.strip_prefix("hid:").or_else(|| s.strip_prefix("campus:")) {
                out.insert(h.to_string());
            }
        }
        Value::Array(a) => a.iter().for_each(|x| collect(x, out)),
        Value::Object(o) => o.values().for_each(|x| collect(x, out)),
        _ => {}
    }
}

fn replace(v: &mut Value, info: &HashMap<String, Value>) {
    match v {
        Value::String(s) => {
            if let Some(h) = s.strip_prefix("hid:") {
                *v = json!(info.get(h).and_then(|i| i["pid"].as_str()).unwrap_or(""));
            } else if let Some(h) = s.strip_prefix("campus:") {
                *v = json!(info.get(h).and_then(|i| i["campus"].as_i64()).unwrap_or(0));
            }
        }
        Value::Array(a) => a.iter_mut().for_each(|x| replace(x, info)),
        Value::Object(o) => o.values_mut().for_each(|x| replace(x, info)),
        _ => {}
    }
}

/// the public ids and campus levels the answer asks for, from the shards of the companies
async fn fill(cfg: &Cfg, mut v: Value) -> Value {
    let mut hids = HashSet::new();
    collect(&v, &mut hids);
    let mut by_shard: HashMap<String, Vec<String>> = HashMap::new();
    for h in hids {
        by_shard.entry(shard_db(cfg, &h)).or_default().push(h);
    }
    let rs = futures::future::join_all(by_shard.into_iter().map(|(db, hs)| async move { call(cfg, &db, "mod_batch", true, &[], Some(json!({"hids": hs}).to_string())).await })).await;
    let mut info: HashMap<String, Value> = HashMap::new();
    for r in rs.into_iter().flatten() {
        if let Some(o) = r.as_object() {
            for (k, x) in o {
                info.insert(k.clone(), x.clone());
            }
        }
    }
    replace(&mut v, &info);
    v
}

async fn company(cfg: &Cfg, pid: &str) -> Value {
    let Some(hid) = hid_of_pid(cfg, pid.trim()).await else { return gerr("no_player", "Player not found", "player_not_found") };
    let core = id(cfg, json!({"op": "mod_company_core", "hid": hid})).await;
    let info = call(cfg, &shard_db(cfg, &hid), "mod_info", false, &[("hid", hid.clone())], None).await.unwrap_or_else(|| json!({"err": 1}));
    if core["err"].as_i64().unwrap_or(1) != 0 || info["err"].as_i64().unwrap_or(1) != 0 || core["name"] == "(deleted)" {
        return gerr("not_found", "Company not found", "company_not_found");
    }
    let unlock = call(cfg, &shard_db(cfg, &hid), "unlock_info", false, &[("hid", hid.clone())], None).await.unwrap_or(Value::Null);
    let out = json!({"err": 0, "unlock": unlock, "purchases": core["purchases"], "name": core["name"], "pid": pid, "created": info["created"], "credits": info["credits"], "invested": info["invested"], "country": info["country"],
                     "position": info["position"], "campus": info["campus"], "hexes": info["hexes"], "daysPlayed": info["daysPlayed"], "ban": core["ban"], "reports": core["reports"],
                     "integrity": core["integrity"], "devices": core["devices"], "signals": core["signals"], "log": info["log"], "accounts": core["accounts"], "store": core["store"]});
    fill(cfg, out).await
}

async fn act(cfg: &Cfg, f: &HashMap<String, String>) -> Value {
    let get = |k: &str| f.get(k).cloned().unwrap_or_default();
    let pid = get("pid");
    let mut target = String::new();
    if get("report").trim().parse::<u64>().unwrap_or(0) == 0 && !pid.is_empty() {
        match hid_of_pid(cfg, pid.trim()).await {
            Some(h) => target = h,
            None => return gerr("no_player", "Player not found", "player_not_found"),
        }
    }
    if get("action") == "refund" {
        // owner 2026-12-07: a Google Play refund, entered by hand (Apple refunds arrive by themselves)
        if target.is_empty() {
            return gerr("bad_input", "Give the company (pid) of the refunded purchase", "bad_input");
        }
        return crate::purchase::refund(cfg, &target, "").await;
    }
    let mut body = json!({"op": "mod_act", "action": get("action"), "report": get("report"), "target": target, "hours": get("hours"), "reason": get("reason"), "name": get("name"),
                          "contact": get("contact"), "confirm": get("confirm"), "key": get("key"), "days": get("days")});
    let mut r = id(cfg, body.clone()).await;
    if r["pending"].as_bool().unwrap_or(false) && get("action") == "delete_all" {
        // erasure on request: the company's rows in its shard and the market go, then the identity data
        let hid = r["target"].as_str().unwrap_or("").to_string();
        crate::identity::purge_everywhere(cfg, &hid).await;
        body["n"] = json!(0);
        body["target"] = json!(hid);
        r = id(cfg, body).await;
    } else if r["pending"].as_bool().unwrap_or(false) {
        // the wipe: the company's game goes in its shard and the open buy orders in the market, then the ban and the log are written
        let hid = r["target"].as_str().unwrap_or("").to_string();
        let a = call(cfg, &shard_db(cfg, &hid), "wipe_game", true, &[("hid", hid.clone())], None).await;
        let b = market_each(cfg, "m_wipe", true, &[("hid", hid.clone())]).await.map(|v| json!({"n": v.iter().map(|x| x["n"].as_i64().unwrap_or(0)).sum::<i64>()}));
        let n = a.and_then(|v| v["n"].as_i64()).unwrap_or(0) + b.and_then(|v| v["n"].as_i64()).unwrap_or(0);
        body["n"] = json!(n);
        body["target"] = json!(hid);
        r = id(cfg, body).await;
    }
    if r["err"].as_i64().unwrap_or(0) == 0 {
        if let (Some(old), Some(new)) = (r["rename"]["old"].as_str(), r["rename"]["new"].as_str()) {
            let hid = r["target"].as_str().unwrap_or("").to_string();
            let p = vec![("hid", hid.clone()), ("name", new.to_string()), ("from", old.to_string()), ("cost", "0".to_string())];
            let _ = call(cfg, &shard_db(cfg, &hid), "rename", true, &p, None).await;
            let _ = market_each(cfg, "m_rename", true, &[("hid", hid), ("name", new.to_string())]).await;
        }
        return json!({"err": 0});
    }
    r
}

pub async fn endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, _m: Method, h: HeaderMap, body: Bytes) -> Response {
    let f = form_h(&body, &h);
    if !mod_ok(&f) {
        let e = if !allow() { gerr("rate_limited", "Too many attempts. Try again later.", "too_many_attempts_try_again_later") } else { gerr("auth", "Wrong moderator password", "wrong_moderator_password") };
        return answer(&cfg, &e.to_string());
    }
    let out = match uri.path().trim_end_matches('/').rsplit('/').next().unwrap_or("") {
        "company" => company(&cfg, f.get("pid").map(|p| p.as_str()).unwrap_or("")).await,
        "flags" => {
            let g = |k: &str| f.get(k).cloned().unwrap_or_default();
            let r = id(&cfg, json!({"op": "mod_flags", "kind": g("kind"), "state": g("state"), "q": g("q"), "days": g("days").parse::<i64>().unwrap_or(30), "now": crate::identity::now_iso()})).await;
            fill(&cfg, r).await
        }
        "context" => id(&cfg, json!({"op": "mod_context", "id": f.get("id").and_then(|x| x.trim().parse::<u64>().ok()).unwrap_or(0)})).await,
        "act" => act(&cfg, &f).await,
        _ => {
            if let Some(c) = f.get("company").filter(|c| !c.is_empty()) {
                company(&cfg, c).await
            } else if f.get("flags").map(|x| !x.is_empty()).unwrap_or(false) {
                // the website forwards only mod/reports and mod/act: the flag log and its context come through here
                let g = |k: &str| f.get(k).cloned().unwrap_or_default();
                let r = id(&cfg, json!({"op": "mod_flags", "kind": g("kind"), "state": g("state"), "q": g("q"), "days": g("days").parse::<i64>().unwrap_or(30), "now": crate::identity::now_iso()})).await;
                fill(&cfg, r).await
            } else if let Some(cid) = f.get("context").filter(|c| !c.is_empty()) {
                id(&cfg, json!({"op": "mod_context", "id": cid.trim().parse::<u64>().unwrap_or(0)})).await
            } else if f.get("stats").map(|s| !s.is_empty()).unwrap_or(false) {
                stats(&cfg, &f).await
            } else {
                let r = id(&cfg, json!({"op": "mod_reports", "status": f.get("status").cloned().unwrap_or_default(), "q": f.get("q").cloned().unwrap_or_default()})).await;
                fill(&cfg, r).await
            }
        }
    };
    answer(&cfg, &out.to_string())
}

/// calls and time per endpoint over the last days (kept per day in the identity database; this minute's counts join at the next flush)
async fn stats(cfg: &Cfg, f: &HashMap<String, String>) -> Value {
    let days = f.get("days").and_then(|d| d.trim().parse::<i64>().ok()).unwrap_or(1).clamp(1, 30);
    let mut r = id(cfg, json!({"op": "stats_get", "days": days})).await;
    if let Some(o) = r.as_object_mut() {
        o.insert("days".to_string(), json!(days));
    }
    r
}

/// the daily clean-up of moderation data (older than the retention the moderators set)
pub fn start_prune_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        tokio::time::sleep(std::time::Duration::from_secs(120)).await;
        loop {
            let _ = id(&cfg, json!({"op": "mod_prune"})).await;
            tokio::time::sleep(std::time::Duration::from_secs(86400)).await;
        }
    });
}
