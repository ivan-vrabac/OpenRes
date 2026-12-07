//! The OpenRes gateway: keeps the app's protocol (a form POST with `sid`, a zlib-compressed JSON answer) and talks to the
//! SpacetimeDB shards. It is stateless, so any number of copies can run side by side.
//!   - the session: base64(json {"hID", "iat", "sig"}), sig = urlsafe-base64(HMAC-SHA256(secret, "<hid>.<iat>"))
//!   - the shard of a player: fnv1a_64(hid) % SHARDS (the importer uses the same function)
mod mapmerge;
mod worldgen;
mod orch;
mod identity;
mod legal;
mod store;
mod gauth;
mod attest;
mod risk;
mod moderation;
mod integrity_ep;
mod push;
mod envelope;
mod rankings;
mod purchase;

use axum::{
    body::Bytes,
    extract::{OriginalUri, Path, State},
    http::{header, HeaderMap, Method, StatusCode, Uri},
    response::{IntoResponse, Response},
    routing::{get, post},
    Router,
};
use base64::{engine::general_purpose::{STANDARD, URL_SAFE, URL_SAFE_NO_PAD}, Engine};
use flate2::{write::ZlibEncoder, Compression};
use hmac::{Hmac, Mac};
use sha2::Sha256;
use std::{collections::HashMap, io::Write, sync::Arc, time::{SystemTime, UNIX_EPOCH}};

struct Cfg {
    stdb: String,
    shards: u64,
    mparts: u64,
    world: u64,
    allow_now: bool,
    secret: Vec<u8>,
    ttl: i64,
    client: reqwest::Client,
    catalog: String,
    level: u32,
}

fn fnv1a(s: &str) -> u64 {
    let mut h: u64 = 0xcbf29ce484222325;
    for b in s.bytes() {
        h = (h ^ b as u64).wrapping_mul(0x100000001b3);
    }
    h
}

fn now_s() -> i64 {
    SystemTime::now().duration_since(UNIX_EPOCH).unwrap().as_secs() as i64
}

fn hid_from_sid(cfg: &Cfg, sid: &str) -> Option<String> {
    parse_sid(cfg, sid).map(|(h, _)| h)
}

/// the player id and the issue time of a valid session, or None (missing, malformed, forged, expired)
fn parse_sid(cfg: &Cfg, sid: &str) -> Option<(String, i64)> {
    let padded = format!("{}{}", sid, "=".repeat((4 - sid.len() % 4) % 4));
    let raw = if sid.contains('-') || sid.contains('_') { URL_SAFE.decode(padded).ok()? } else { STANDARD.decode(padded).ok()? };
    let d: serde_json::Value = serde_json::from_slice(&raw).ok()?;
    let hid = d.get("hID")?.as_str()?.to_string();
    if hid.is_empty() {
        return None;
    }
    // an old store-review app sends an unsigned session: accepted only for the reviewers' accounts and only in the mixed or legacy auth mode
    if d.get("iat").is_none() && d.get("sig").is_none() {
        let mode = std::env::var("AUTH_MODE").unwrap_or_else(|_| "secure".to_string()).to_lowercase();
        let reviewers = std::env::var("LEGACY_LOGIN_HIDS").unwrap_or_default();
        if (mode == "mixed" || mode == "legacy") && reviewers.split(',').any(|h| h.trim() == hid) {
            return Some((hid, now_s()));
        }
        return None;
    }
    let iat = d.get("iat")?.as_i64()?;
    let sig = d.get("sig")?.as_str()?;
    let now = now_s();
    if iat + cfg.ttl < now || iat > now + 300 {
        return None;
    }
    let sig_bytes = URL_SAFE_NO_PAD.decode(sig.trim_end_matches('=')).ok()?;
    let mut mac = Hmac::<Sha256>::new_from_slice(&cfg.secret).ok()?;
    mac.update(format!("{}.{}", hid, iat).as_bytes());
    mac.verify_slice(&sig_bytes).ok()?;
    Some((hid, iat))
}

fn zlib(cfg: &Cfg, text: &str) -> Vec<u8> {
    let mut e = ZlibEncoder::new(Vec::with_capacity(text.len() / 2 + 32), Compression::new(cfg.level));
    e.write_all(text.as_bytes()).unwrap();
    e.finish().unwrap()
}

tokio::task_local! {
    /// a fresh session for this request's answer (the session it came with is older than a week)
    static RENEW: Option<String>;
    /// the company of this request (an answer can carry a cheat flag for the moderators)
    static CUR_HID: String;
    /// the endpoint of this request (a refusal is counted for it in the statistics)
    static CUR_EP: String;
}

static GCFG: std::sync::OnceLock<Arc<Cfg>> = std::sync::OnceLock::new();

fn answer(cfg: &Cfg, json: &str) -> Response {
    // a refusal is a small answer with "err":1 (the keys may come in any order)
    if json.len() < 600 && (json.contains("\"err\":1") || json.contains("\"err\": 1")) {
        if let Ok(ep) = CUR_EP.try_with(|e| e.clone()) {
            flush_store().lock().unwrap().entry(ep).or_insert((0, 0.0, 0.0, 0)).3 += 1;
        }
    }
    if json.contains("\"_signal\"") {
        if let Ok(mut v) = serde_json::from_str::<serde_json::Value>(json) {
            if let Some(sig) = v.as_object_mut().and_then(|o| o.remove("_signal")) {
                if let (Ok(hid), Some(c)) = (CUR_HID.try_with(|h| h.clone()), GCFG.get()) {
                    risk::record(c.clone(), hid, sig);
                }
                return answer(cfg, &v.to_string());
            }
        }
    }
    if let Ok(Some(sid)) = RENEW.try_with(|r| r.clone()) {
        if let Ok(mut v) = serde_json::from_str::<serde_json::Value>(json) {
            if v.as_object().map(|o| o.get("err").and_then(|e| e.as_i64()).unwrap_or(0) == 0).unwrap_or(false) {
                v["sid"] = serde_json::Value::String(sid);
                return ([(header::CONTENT_TYPE, "application/octet-stream")], zlib(cfg, &v.to_string())).into_response();
            }
        }
    }
    ([(header::CONTENT_TYPE, "application/octet-stream")], zlib(cfg, json)).into_response()
}

fn pct_decode(v: &str) -> String {
    let b = v.as_bytes();
    let mut out: Vec<u8> = Vec::with_capacity(b.len());
    let mut i = 0;
    while i < b.len() {
        match b[i] {
            b'+' => out.push(b' '),
            b'%' if i + 2 < b.len() + 0 && (b[i + 1] as char).is_ascii_hexdigit() && (b[i + 2] as char).is_ascii_hexdigit() => {
                out.push(u8::from_str_radix(&v[i + 1..i + 3], 16).unwrap());
                i += 2;
            }
            c => out.push(c),
        }
        i += 1;
    }
    String::from_utf8_lossy(&out).into_owned()
}

fn form_h(body: &Bytes, h: &HeaderMap) -> HashMap<String, String> {
    let mut m = form(body);
    m.remove("__cc");
    if let Some(cc) = h.get("cf-ipcountry").and_then(|v| v.to_str().ok()) {
        m.insert("__cc".to_string(), cc.to_string());
    }
    m.remove("__path");
    if let Some(p) = h.get("x-openres-path").and_then(|v| v.to_str().ok()) {
        m.insert("__path".to_string(), p.to_string());
    }
    m
}

fn form(body: &Bytes) -> HashMap<String, String> {
    let mut m = HashMap::new();
    for kv in String::from_utf8_lossy(body).split('&') {
        let mut it = kv.splitn(2, '=');
        if let (Some(k), Some(v)) = (it.next(), it.next()) {
            m.insert(pct_decode(k), pct_decode(v));
        }
    }
    m
}

/// the path of the request, for the iPhone's signed requests (they sign it with their fields)
async fn path_header(mut req: axum::extract::Request, next: axum::middleware::Next) -> Response {
    let p = req.uri().path().to_string();
    if let Ok(v) = axum::http::HeaderValue::from_str(&p) {
        req.headers_mut().insert("x-openres-path", v);
    }
    next.run(req).await
}

async fn market_endpoint(State(cfg): State<Arc<Cfg>>, Path(ep): Path<String>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, &format!("market_{}", ep), form_h(&body, &_h)).await
}

async fn quests_deliver_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "quests_deliver", form_h(&body, &_h)).await
}

async fn quests_claim_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "quests_claim", form_h(&body, &_h)).await
}


async fn notify_endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, method: Method, h: HeaderMap, Path(ep): Path<String>, body: Bytes) -> Response {
    if !matches!(ep.as_str(), "prefs" | "set" | "storage_high") {
        return not_found();
    }
    handle(&cfg, &format!("notify_{}", ep), form_h(&body, &h)).await
}

async fn game_log_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "game_log", form_h(&body, &_h)).await
}

async fn game_country_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "set_country", form_h(&body, &_h)).await
}

async fn rank_endpoint(State(cfg): State<Arc<Cfg>>, Path(which): Path<String>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, &format!("rank_{}", which), form_h(&body, &_h)).await
}

async fn profile_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "profile", form_h(&body, &_h)).await
}

async fn move_cancel_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "campus_move_cancel", form_h(&body, &_h)).await
}

async fn write_endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, method: Method, h: HeaderMap, Path((group, act)): Path<(String, String)>, body: Bytes) -> Response {
    let ep = match (group.as_str(), act.as_str()) {
        ("storage", "upgrade") => "storage_upgrade",
        ("campus", "upgrade") => "campus_upgrade",
        ("supplies", "give") => "supplies_give",
        ("supervisors", "assign") => "supervisors_assign",
        ("supervisors", "unassign") => "supervisors_unassign",
        ("education", "start") => "education_start",
        ("education", "cancel") => "education_cancel",
        ("hex", "info") => "hex_info",
        ("hex", "build") => "hex_build",
        ("hex", "switch") => "hex_switch",
        ("hex", "owner") => "hex_owner",
        ("hex", "renew") => "hex_renew",
        ("hex", "cancel") => "hex_cancel",
        ("survey", "map") => "survey_map",
        ("streak", "claim") => "streak_claim",
        ("hex", "detail") => "hex_detail",
        ("campus", "levels") => "campus_levels",
        ("campuses", "top") => "campuses_top",
        ("achievements", "seen") => "achievements_seen",
        ("darkmatter", "invest") => "darkmatter_invest",
        ("education", "order") => "education_order",
        ("campus", "place") => "campus_place",
        ("campus", "move") => "campus_move",
        ("campus", "visit") => "campus_visit",
        _ => "unknown",
    };
    if ep == "unknown" && !(group == "plants" && matches!(act.as_str(), "build" | "upgrade" | "recipe" | "mix" | "run")) {
        return not_found();
    }
    let mut f = form_h(&body, &h);
    if group == "plants" && matches!(act.as_str(), "build" | "upgrade" | "recipe" | "mix" | "run") {
        f.insert("what".to_string(), act.clone());
        return handle(&cfg, "plants_write", f).await;
    }
    handle(&cfg, ep, f).await
}

async fn sell_quote_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "sell_quote", form_h(&body, &_h)).await
}

async fn hex_list_endpoint(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    handle(&cfg, "hex_list", form_h(&body, &_h)).await
}

fn ported(ep: &str) -> bool {
    matches!(ep, "catalog" | "state" | "plants" | "me" | "map" | "supervisors" | "streak" | "hex_list" | "achievements" | "market_overview" | "market_book" | "market_mine" | "market_prices" | "sell_quote" | "storage_upgrade" | "campus_upgrade" | "supplies_give" | "supervisors_assign" | "supervisors_unassign" | "education_start" | "education_cancel" | "plants_write" | "hex_info" | "hex_build" | "hex_switch" | "hex_owner" | "survey_map" | "tutorial" | "survey" | "hex_renew" | "hex_cancel" | "streak_claim" | "campus_place" | "campus_move" | "campus_visit" | "campus_move_cancel" | "darkmatter" | "darkmatter_invest" | "luxury" | "education_order" | "sell" | "market_order" | "market_edit" | "market_take" | "market_cancel" | "market_system" | "quests" | "quests_deliver" | "quests_claim" | "achievements" | "achievements_seen" | "campuses_top" | "profile" | "rank_players" | "rank_campus" | "rank_hexes" | "rank_countries" | "rank_tantalum" | "rank_resource" | "hex_detail" | "campus_levels" | "game_log" | "set_country" | "market_history" | "market_quote" | "notify_prefs" | "notify_set" | "notify_storage_high")
}

async fn endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, method: Method, h: HeaderMap, Path(ep): Path<String>, body: Bytes) -> Response {
    if !ported(&ep) {
        return not_found();
    }
    handle(&cfg, &ep, form_h(&body, &h)).await
}

/// unknown paths (nothing is forwarded to any other server)
fn not_found() -> Response {
    (StatusCode::NOT_FOUND, [(header::CONTENT_TYPE, "application/json")], r#"{"error": "not found"}"#).into_response()
}

async fn fallback_404() -> Response {
    not_found()
}

fn flush_store() -> &'static std::sync::Mutex<HashMap<String, (u64, f64, f64, u64)>> {
    static M: std::sync::OnceLock<std::sync::Mutex<HashMap<String, (u64, f64, f64, u64)>>> = std::sync::OnceLock::new();
    M.get_or_init(|| std::sync::Mutex::new(HashMap::new()))
}

/// the counters of the last minute go to the identity database (per day statistics for the moderators)
fn start_stats_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        loop {
            tokio::time::sleep(std::time::Duration::from_secs(60)).await;
            let batch: Vec<(String, (u64, f64, f64, u64))> = flush_store().lock().unwrap().drain().collect();
            if !batch.is_empty() {
                let rows: Vec<serde_json::Value> = batch.iter().map(|(p, (n, t, mx, rf))| serde_json::json!({"path": p, "calls": n, "ms_total": t, "ms_max": mx, "refused": rf})).collect();
                let _ = identity::id(&cfg, serde_json::json!({"op": "stats_add", "rows": rows})).await;
            }
        }
    });
}

fn metrics_store() -> &'static std::sync::Mutex<HashMap<String, (u64, f64, f64)>> {
    static M: std::sync::OnceLock<std::sync::Mutex<HashMap<String, (u64, f64, f64)>>> = std::sync::OnceLock::new();
    M.get_or_init(|| std::sync::Mutex::new(HashMap::new()))
}

/// calls, total and slowest milliseconds per endpoint (GET /api/v1/metrics with the internal key)
async fn metrics(State(cfg): State<Arc<Cfg>>, h: HeaderMap) -> Response {
    let ok = h.get("x-internal").and_then(|v| v.to_str().ok()).map(|v| v == orch::internal_key(&cfg)).unwrap_or(false);
    if !ok {
        return (StatusCode::FORBIDDEN, "").into_response();
    }
    let eps: serde_json::Map<String, serde_json::Value> = metrics_store().lock().unwrap().iter()
        .map(|(k, (n, tot, mx))| (k.clone(), serde_json::json!({"calls": n, "avg_ms": if *n > 0 { tot / *n as f64 } else { 0.0 }, "max_ms": mx}))).collect();
    let lag = orch::relay_lag(&cfg).await;
    ([(header::CONTENT_TYPE, "application/json")], serde_json::json!({"endpoints": eps, "relay_lag_shards": lag}).to_string()).into_response()
}

async fn handle(cfg: &Arc<Cfg>, ep: &str, f: HashMap<String, String>) -> Response {
    let t0 = std::time::Instant::now();
    let name = ep.to_string();
    let r = handle_timed(cfg, ep, f).await;
    let ms = t0.elapsed().as_secs_f64() * 1000.0;
    {
        let mut f = flush_store().lock().unwrap();
        let e = f.entry(name.clone()).or_insert((0, 0.0, 0.0, 0));
        e.0 += 1;
        e.1 += ms;
        if ms > e.2 {
            e.2 = ms;
        }
    }
    let mut m = metrics_store().lock().unwrap();
    let e = m.entry(name).or_insert((0, 0.0, 0.0));
    e.0 += 1;
    e.1 += ms;
    if ms > e.2 {
        e.2 = ms;
    }
    r
}

async fn handle_timed(cfg: &Arc<Cfg>, ep: &str, f: HashMap<String, String>) -> Response {
    let renew = f.get("sid").and_then(|s| parse_sid(cfg, s)).filter(|(_, iat)| now_s() - iat > envelope::RENEW_AFTER_S).map(|(h, _)| envelope::make_sid(cfg, &h));
    let hid = f.get("sid").and_then(|s| hid_from_sid(cfg, s)).unwrap_or_default();
    CUR_EP.scope(ep.to_string(), CUR_HID.scope(hid, RENEW.scope(renew, handle_inner(cfg, ep, f)))).await
}

async fn handle_inner(cfg: &Arc<Cfg>, ep: &str, f: HashMap<String, String>) -> Response {
    let cfg = cfg.clone();
    let ep = ep.to_string();
    let Some(hid) = f.get("sid").and_then(|s| hid_from_sid(&cfg, s)) else {
        return answer(&cfg, r#"{"err":1,"code":"auth","msg":"Please sign in again."}"#);
    };
    // banned players are signed out (the old server keeps the bans), then the caps
    if let Some(refusal) = envelope::gate(&cfg, &hid, false, false).await {
        return answer(&cfg, &refusal);
    }
    let what = f.get("what").cloned().unwrap_or_default();
    if ported(&ep) && (envelope::over_cap(&hid, &ep) || envelope::too_often(&hid, &ep, &what)) {
        return answer(&cfg, r#"{"err":1,"code":"rate_limited","msg":"Slow down a little and try again."}"#);
    }
    if ported(&ep) {
        if let Some(cc) = f.get("__cc") {
            let (c2, h2, cc2) = (cfg.clone(), hid.clone(), cc.clone());
            tokio::spawn(async move { envelope::see_country(&c2, &h2, Some(&cc2)).await });
        }
        if envelope::guarded(&ep) {
            if let Some(refusal) = envelope::gate(&cfg, &hid, true, false).await {
                return answer(&cfg, &refusal);
            }
        }
    }
    if ep.starts_with("market_") || ep == "sell" || ep == "sell_quote" {
        orch::ensure_tax(&cfg, &f).await;
    }
    if matches!(ep.as_str(), "market_order" | "market_edit") {
        touch_orders(&hid).await;
    }
    if let Some(refusal) = attest::guard(&cfg, &hid, &f).await {
        return answer(&cfg, &refusal);
    }
    orch::ensure_player(&cfg, &hid).await;
    if ep == "catalog" {
        return answer(&cfg, &cfg.catalog);
    }
    if !ported(&ep) {
        return answer(&cfg, r#"{"err":1,"code":"todo","msg":"not ported yet"}"#);
    }
    if ep == "map" {
        return answer(&cfg, &map_request(&cfg, &hid, &f).await);
    }
    match ep.as_str() {
        "sell" => return answer(&cfg, &orch::sell(&cfg, &hid, &f).await),
        "market_order" => return answer(&cfg, &orch::market_place(&cfg, &hid, &f).await),
        "market_edit" => return answer(&cfg, &orch::market_edit(&cfg, &hid, &f).await),
        "market_take" => return answer(&cfg, &orch::market_take(&cfg, &hid, &f).await),
        "market_cancel" => return answer(&cfg, &orch::market_cancel(&cfg, &hid, &f).await),
        "market_system" => return answer(&cfg, &orch::market_system(&cfg, &hid, &f).await),
        "hex_info" => return answer(&cfg, &orch::hex_info(&cfg, &hid, &f).await),
        "hex_build" => return answer(&cfg, &orch::hex_build(&cfg, &hid, &f).await),
        "hex_switch" => return answer(&cfg, &orch::hex_switch(&cfg, &hid, &f).await),
        "hex_owner" => return answer(&cfg, &orch::hex_owner(&cfg, &hid, &f).await),
        "survey_map" => return answer(&cfg, &orch::survey_map(&cfg, &hid, &f).await),
        "streak_claim" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "streak_claim", &f, &[]).await),
        "campus_place" => return answer(&cfg, &orch::campus_start(&cfg, &hid, &f, false).await),
        "campus_move" => return answer(&cfg, &orch::campus_start(&cfg, &hid, &f, true).await),
        "campus_visit" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "campus_visit", &f, &["lat", "lng"]).await),
        "campus_move_cancel" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "campus_move_cancel", &f, &[]).await),
        "darkmatter" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "darkmatter", &f, &[]).await),
        "darkmatter_invest" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "darkmatter_invest", &f, &[]).await),
        "education_order" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "education_order", &f, &["sups"]).await),
        "luxury" => return answer(&cfg, &orch::luxury(&cfg, &hid, &f).await),
        "quests" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "quests", &f, &[]).await),
        "quests_deliver" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "quests_deliver", &f, &["id"]).await),
        "quests_claim" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "quests_claim", &f, &["id"]).await),
        "achievements" => return answer(&cfg, &orch::achievements(&cfg, &hid, &f).await),
        "achievements_seen" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "ach_seen", &f, &["what"]).await),
        "campuses_top" => return answer(&cfg, &rankings::campuses_top(&cfg, &hid, &f).await),
        "profile" => return answer(&cfg, &rankings::profile(&cfg, &hid, &f).await),
        "rank_players" => return answer(&cfg, &rankings::rank(&cfg, &hid, "players", &f).await),
        "rank_campus" => return answer(&cfg, &rankings::rank(&cfg, &hid, "campus", &f).await),
        "rank_hexes" => return answer(&cfg, &rankings::rank(&cfg, &hid, "hexes", &f).await),
        "rank_countries" => return answer(&cfg, &rankings::rank(&cfg, &hid, "countries", &f).await),
        "rank_tantalum" => return answer(&cfg, &rankings::rank(&cfg, &hid, "tantalum", &f).await),
        "rank_resource" => return answer(&cfg, &rankings::rank(&cfg, &hid, "resource", &f).await),
        "hex_detail" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "hex_detail", &f, &["id"]).await),
        "campus_levels" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "campus_levels", &f, &[]).await),
        "game_log" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "game_log", &f, &["offset", "type"]).await),
        "set_country" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "set_country", &f, &["code"]).await),
        "market_history" => return answer(&cfg, &orch::market_history(&cfg, &hid, &f).await),
        "market_quote" => return answer(&cfg, &orch::market_quote(&cfg, &hid, &f).await),
        "notify_prefs" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "notify_prefs", &f, &[]).await),
        "notify_set" => {
            let mut keys: Vec<&str> = vec!["kind"];
            if f.contains_key("enabled") { keys.push("enabled"); }
            if f.contains_key("maxPerDay") { keys.push("maxPerDay"); }
            return answer(&cfg, &orch::simple_post(&cfg, &hid, "notify_set", &f, &keys).await);
        }
        "notify_storage_high" => {
            let keys: Vec<&str> = if f.contains_key("percent") { vec!["percent"] } else { vec![] };
            return answer(&cfg, &orch::simple_post(&cfg, &hid, "notify_storage_high", &f, &keys).await);
        }
        "tutorial" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "tutorial", &f, &["seen", "at"]).await),
        "survey" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "survey", &f, &["lat", "lng", "radius"]).await),
        "hex_renew" => return answer(&cfg, &orch::simple_post(&cfg, &hid, "hex_renew", &f, &["ids"]).await),
        "hex_cancel" => {
            let mut g = f.clone();
            let ids = g.get("ids").filter(|s| !s.is_empty()).cloned().or_else(|| g.get("id").cloned()).unwrap_or_default();
            g.insert("ids".to_string(), ids);
            return answer(&cfg, &orch::simple_post(&cfg, &hid, "hex_cancel", &g, &["ids"]).await);
        }
        _ => {}
    }
    if ep.starts_with("market_") || ep == "sell_quote" {
        return answer(&cfg, &market_request(&cfg, &ep, &hid, &f).await);
    }
    let mut url = format!("{}/v1/database/openres-s{}/route/{}?hid={}", cfg.stdb, fnv1a(&hid) % cfg.shards, ep, hid);
    for k in ["sort", "offset", "limit", "ach", "need", "item", "qty", "hex", "sup", "what", "key", "recipe", "recipes", "on", "lang"] {
        if let Some(v) = f.get(k) {
            url.push_str(&format!("&{}={}", k, orch::enc(v)));
        }
    }
    url.push_str(&nowq(&cfg, &f));
    let is_write = matches!(ep.as_str(), "storage_upgrade" | "campus_upgrade" | "supplies_give" | "supervisors_assign" | "supervisors_unassign" | "education_start" | "education_cancel" | "plants_write");
    let sent = if is_write { cfg.client.post(&url).send().await } else { cfg.client.get(&url).send().await };
    match sent {
        Ok(r) if r.status() == StatusCode::OK => match r.text().await {
            Ok(t) => answer(&cfg, &t),
            Err(_) => answer(&cfg, r#"{"err":1,"code":"upstream"}"#),
        },
        Ok(r) => {
            note_fail(&format!("status {}", r.status()));
            answer(&cfg, r#"{"err":1,"code":"upstream"}"#)
        }
        Err(e) => {
            note_fail(&format!("error {:?} connect={} timeout={} request={}", e.source_chain(), e.is_connect(), e.is_timeout(), e.is_request()));
            answer(&cfg, r#"{"err":1,"code":"upstream"}"#)
        }
    }
}

/// the map: the world databases that own the cells of the box answer, one request each (usually one database), merged here
async fn map_request(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let bad = r#"{"err":1,"code":"upstream"}"#.to_string();
    let Some(dbs) = mapmerge::shards_for(f, cfg.world) else {
        // not a valid box: any database says why
        let url = format!("{}/v1/database/openres-w0/route/map?hid={}", cfg.stdb, hid);
        return match cfg.client.get(&url).send().await {
            Ok(r) => r.text().await.unwrap_or(bad),
            Err(_) => bad,
        };
    };
    let single = dbs.len() == 1;
    let mut q = String::new();
    for k in ["south", "west", "north", "east", "detail", "cloud"] {
        if let Some(v) = f.get(k) {
            q.push_str(&format!("&{}={}", k, v));
        }
    }
    q.push_str(&nowq(cfg, f));
    if single {
        if let Some(v) = f.get("sig") {
            q.push_str(&format!("&sig={}", v));
        }
    } else {
        // the app already has an answer (its sig): ask every database of the view only for its version first, which is cheap;
        // when the sum is what the app holds, nothing changed and no database has to build its full answer (owner 2026-11-29:
        // the app asks every 5 s, so an unchanged map must cost almost nothing). Any trouble: the full way below.
        if let Some(client_sig) = f.get("sig") {
            let pq = format!("{}&probe=1", q);
            let probes = dbs.iter().map(|k| {
                let url = format!("{}/v1/database/openres-w{}/route/map?hid={}{}", cfg.stdb, k, hid, pq);
                let client = cfg.client.clone();
                async move {
                    match client.get(&url).send().await {
                        Ok(r) if r.status() == StatusCode::OK => r.text().await.ok(),
                        _ => None,
                    }
                }
            });
            let mut answers = vec![];
            for t in futures::future::join_all(probes).await {
                match t.and_then(|t| serde_json::from_str::<serde_json::Value>(&t).ok()) {
                    Some(v) if v.get("err").and_then(|x| x.as_i64()) == Some(0) => answers.push(v),
                    _ => {
                        answers.clear();
                        break;
                    }
                }
            }
            if answers.len() == dbs.len() {
                let sig = mapmerge::merged_sig(&answers, f);
                if sig == *client_sig {
                    return serde_json::json!({"err": 0, "same": 1, "sig": sig}).to_string();
                }
            }
        }
        q.push_str("&merge=1");
    }
    let calls = dbs.iter().map(|k| {
        let url = format!("{}/v1/database/openres-w{}/route/map?hid={}{}", cfg.stdb, k, hid, q);
        let client = cfg.client.clone();
        async move {
            match client.get(&url).send().await {
                Ok(r) if r.status() == StatusCode::OK => r.text().await.ok(),
                Ok(r) => {
                    note_fail(&format!("status {}", r.status()));
                    None
                }
                Err(e) => {
                    note_fail(&format!("error {:?} connect={} timeout={} request={}", e.source_chain(), e.is_connect(), e.is_timeout(), e.is_request()));
                    None
                }
            }
        }
    });
    let texts = futures::future::join_all(calls).await;
    if single {
        return texts.into_iter().next().flatten().unwrap_or(bad);
    }
    let mut results = vec![];
    for t in texts {
        match t.and_then(|t| serde_json::from_str::<serde_json::Value>(&t).ok()) {
            Some(v) => results.push(v),
            None => return bad,
        }
    }
    mapmerge::merge(results, f, hid).to_string()
}

trait Chain {
    fn source_chain(&self) -> String;
}
impl Chain for reqwest::Error {
    fn source_chain(&self) -> String {
        let mut out = self.to_string();
        let mut cur: Option<&(dyn std::error::Error + 'static)> = std::error::Error::source(self);
        while let Some(c) = cur {
            out.push_str(" <- ");
            out.push_str(&c.to_string());
            cur = c.source();
        }
        out
    }
}

static FAILS: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);

/// every 500th failure towards the databases is printed (what kind it was)
fn note_fail(what: &str) {
    let n = FAILS.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
    if n % 500 == 0 {
        eprintln!("upstream failure #{}: {}", n, what);
    }
}

/// a test may set the time of a request (ALLOW_TEST_NOW=1 only: never in production)
fn nowq(cfg: &Cfg, f: &HashMap<String, String>) -> String {
    match (cfg.allow_now, f.get("now")) {
        (true, Some(n)) => format!("&now={}", n),
        _ => String::new(),
    }
}

async fn get_json(cfg: &Cfg, url: &str) -> Option<serde_json::Value> {
    match cfg.client.get(url).send().await {
        Ok(r) if r.status() == StatusCode::OK => serde_json::from_str(&r.text().await.ok()?).ok(),
        Ok(r) => {
            note_fail(&format!("status {}", r.status()));
            None
        }
        Err(e) => {
            note_fail(&format!("error {}", e.source_chain()));
            None
        }
    }
}

/// the market: the market databases answer (one per group of items); what the company holds and has room for comes from its player shard
async fn market_request(cfg: &Cfg, ep: &str, hid: &str, f: &HashMap<String, String>) -> String {
    let bad = r#"{"err":1,"code":"upstream"}"#.to_string();
    // reads of the market are shared: a company without open orders sees what everybody without orders sees (cached 3 s); only the few companies
    // with open orders ask the market databases for themselves (their own orders are left out of the book)
    let cacheable = matches!(ep, "market_overview" | "market_book" | "market_prices" | "sell_quote" | "market_mine") && !(cfg.allow_now && f.contains_key("now"));
    let shared = cacheable && (ep == "market_prices" || !has_orders(cfg, hid).await);
    if shared && ep == "market_mine" {
        return r#"{"err":0,"orders":[]}"#.to_string();
    }
    let item = f.get("item").map(|x| x.trim().to_string()).unwrap_or_default();
    let all = ep == "market_overview" || ep == "market_mine";
    let parts: Vec<u64> = if all { (0..cfg.mparts).collect() } else { vec![orch::part_of(cfg, &item)] };
    let url_of = |p: u64| {
        let mut url = format!("{}/v1/database/{}/route/{}?hid={}", cfg.stdb, orch::mdb(p), ep, if shared { "" } else { hid });
        for k in ["item", "days"] {
            if let Some(v) = f.get(k) {
                url.push_str(&format!("&{}={}", k, v));
            }
        }
        url.push_str(&nowq(cfg, f));
        url
    };
    let mut shard_url = format!("{}/v1/database/openres-s{}/route/stock?hid={}", cfg.stdb, fnv1a(hid) % cfg.shards, hid);
    shard_url.push_str(&nowq(cfg, f));
    let wants_stock = ep == "market_overview" || ep == "market_book";
    let (ms, s) = futures::join!(
        futures::future::join_all(parts.iter().map(|p| { let u = url_of(*p); async move { m_fetch(cfg, &u, shared).await } })),
        async { if wants_stock { get_json(cfg, &shard_url).await } else { Some(serde_json::Value::Null) } }
    );
    let Some(s) = s else { return bad };
    let mut got: Vec<serde_json::Value> = vec![];
    for m in ms {
        let Some(m) = m else { return bad };
        if m["err"].as_i64().unwrap_or(0) != 0 {
            return m.to_string();
        }
        got.push(m);
    }
    let mut m = match ep {
        "market_overview" => {
            // every database lists all items; each one is right for its own items only
            let mut base = got.remove(0);
            let full: Vec<serde_json::Value> = std::iter::once(base.clone()).chain(got.into_iter()).collect();
            if let Some(items) = base["items"].as_array_mut() {
                for (i, it) in items.iter_mut().enumerate() {
                    let q = orch::part_of(cfg, it["item"].as_str().unwrap_or("")) as usize;
                    if q < full.len() {
                        *it = full[q]["items"][i].clone();
                    }
                }
            }
            base
        }
        "market_mine" => {
            let mut orders: Vec<serde_json::Value> = got.iter().flat_map(|g| g["orders"].as_array().cloned().unwrap_or_default()).collect();
            orders.sort_by(|a, b| b["_c"].as_str().unwrap_or("").cmp(a["_c"].as_str().unwrap_or("")));
            for o in orders.iter_mut() {
                if let Some(x) = o.as_object_mut() {
                    x.remove("_c");
                }
            }
            serde_json::json!({"err": 0, "orders": orders})
        }
        _ => got.remove(0),
    };
    if s["err"].as_i64().unwrap_or(0) != 0 {
        return s.to_string();
    }
    if wants_stock {
        let per = |item: &str| if item == "electricity" { 1000.0 } else { 1.0 };
        let stock = |item: &str| s["stock"][item].as_f64().unwrap_or(0.0);
        if ep == "market_overview" {
            if let Some(items) = m["items"].as_array_mut() {
                for it in items.iter_mut() {
                    let item = it["item"].as_str().unwrap_or("").to_string();
                    it["owned"] = serde_json::json!(stock(&item) / per(&item));
                }
            }
        } else {
            m["owned"] = serde_json::json!(stock(&item) / per(&item));
            m["credits"] = s["credits"].clone();
            m["freeSpace"] = serde_json::json!(s["free"].as_f64().unwrap_or(0.0) as i64);
        }
    }
    m.to_string()
}

type Slot = std::sync::Arc<tokio::sync::Mutex<Option<(std::time::Instant, serde_json::Value)>>>;

struct MCache {
    slots: HashMap<String, Slot>,
    hids: std::collections::HashSet<String>,
    hids_at: Option<std::time::Instant>,
    touched: HashMap<String, std::time::Instant>,
}

fn mcache() -> &'static std::sync::Mutex<MCache> {
    static C: std::sync::OnceLock<std::sync::Mutex<MCache>> = std::sync::OnceLock::new();
    C.get_or_init(|| std::sync::Mutex::new(MCache { slots: HashMap::new(), hids: Default::default(), hids_at: None, touched: HashMap::new() }))
}

fn refresh_gate() -> &'static tokio::sync::Mutex<()> {
    static G: std::sync::OnceLock<tokio::sync::Mutex<()>> = std::sync::OnceLock::new();
    G.get_or_init(|| tokio::sync::Mutex::new(()))
}

/// the company has (or just touched) buy orders: then the market answers for it alone
async fn has_orders(cfg: &Cfg, hid: &str) -> bool {
    let stale = |c: &MCache| c.hids_at.map(|a| a.elapsed() >= std::time::Duration::from_secs(5)).unwrap_or(true);
    if stale(&mcache().lock().unwrap()) {
        let _g = refresh_gate().lock().await; // one refresh at a time; the others wait and then find it fresh
        if stale(&mcache().lock().unwrap()) {
            let rs = futures::future::join_all((0..cfg.mparts).map(|p| { let u = format!("{}/v1/database/{}/route/m_order_hids", cfg.stdb, orch::mdb(p)); async move { get_json(cfg, &u).await } })).await;
            let mut c = mcache().lock().unwrap();
            if rs.iter().all(|r| r.is_some()) {
                c.hids = rs.iter().flatten().flat_map(|v| v["hids"].as_array().cloned().unwrap_or_default()).filter_map(|h| h.as_str().map(|s| s.to_string())).collect();
            }
            c.hids_at = Some(std::time::Instant::now());
            c.touched.retain(|_, t| t.elapsed() < std::time::Duration::from_secs(30));
        }
    }
    let c = mcache().lock().unwrap();
    c.hids.contains(hid) || c.touched.contains_key(hid)
}

/// a company that places, edits, takes or cancels an order is asked for itself from now on
async fn touch_orders(hid: &str) {
    mcache().lock().unwrap().touched.insert(hid.to_string(), std::time::Instant::now());
}

/// shared answers live 3 s; one request per key fetches, the others wait for it
async fn m_fetch(cfg: &Cfg, url: &str, shared: bool) -> Option<serde_json::Value> {
    if !shared {
        return get_json(cfg, url).await;
    }
    let slot: Slot = {
        let mut c = mcache().lock().unwrap();
        if c.slots.len() > 5000 {
            c.slots.clear();
        }
        c.slots.entry(url.to_string()).or_default().clone()
    };
    let mut s = slot.lock().await;
    if let Some((at, v)) = s.as_ref() {
        if at.elapsed() < std::time::Duration::from_secs(3) {
            return Some(v.clone());
        }
    }
    let v = get_json(cfg, url).await?;
    *s = Some((std::time::Instant::now(), v.clone()));
    Some(v)
}


/// test routes for the world generator (ALLOW_TEST_NOW=1 only): /_w/at, /_w/survey, /_w/country
async fn world_test(State(cfg): State<Arc<Cfg>>, Path(what): Path<String>, axum::extract::Query(q): axum::extract::Query<HashMap<String, String>>) -> Response {
    if !cfg.allow_now {
        return (StatusCode::NOT_FOUND, "").into_response();
    }
    if what == "clouds" {
        return (StatusCode::OK, serde_json::json!({"fixed": orch::rebuild_clouds(&cfg).await}).to_string()).into_response();
    }
    if what == "lag" {
        return (StatusCode::OK, serde_json::json!({"lag": orch::relay_lag(&cfg).await}).to_string()).into_response();
    }
    let f = |k: &str| q.get(k).and_then(|v| v.parse::<f64>().ok()).unwrap_or(0.0);
    let (lat, lng) = (f("lat"), f("lng"));
    let what2 = q.get("what").cloned().unwrap_or_default();
    let radius = f("radius");
    let body = tokio::task::spawn_blocking(move || {
        let w = worldgen::world();
        match what.as_str() {
            "at" => {
                let (items, sun, wind) = w.at(lat, lng);
                serde_json::json!({"items": items, "sun": sun, "wind": wind}).to_string()
            }
            "survey" => {
                let (v, clat, clng, step, n) = w.survey_grid(&what2, lat, lng, radius, false);
                serde_json::json!({"clat": clat, "clng": clng, "step": step, "n": n, "values": STANDARD.encode(&v)}).to_string()
            }
            "country" => serde_json::json!({"cc": w.country_at(lat, lng)}).to_string(),
            _ => String::new(),
        }
    }).await.unwrap();
    (StatusCode::OK, body).into_response()
}

#[tokio::main]
async fn main() {
    let env = |k: &str, d: &str| std::env::var(k).unwrap_or_else(|_| d.to_string());
    let stdb = env("STDB", "http://stdb:3000");
    // every call to the databases carries the internal key (the modules refuse routes without it)
    let key_hdr = {
        let secret = env("SESSION_SECRET", "loadtest-only-secret").into_bytes();
        let mut m = Hmac::<Sha256>::new_from_slice(&secret).unwrap();
        m.update(b"openres-internal");
        let hex: String = m.finalize().into_bytes().iter().map(|b| format!("{:02x}", b)).collect();
        let mut h = header::HeaderMap::new();
        h.insert("x-internal", header::HeaderValue::from_str(&hex).unwrap());
        h
    };
    let client = reqwest::Client::builder().default_headers(key_hdr).pool_max_idle_per_host(20000).pool_idle_timeout(None).tcp_nodelay(true).build().unwrap();
    let catalog = client.get(format!("{}/v1/database/openres-s0/route/catalog", stdb)).send().await.expect("catalog").text().await.expect("catalog text");
    let cfg = Arc::new(Cfg {
        shards: env("SHARDS", "16").parse().unwrap(),
        mparts: env("MARKET_PARTS", "8").parse().unwrap(),
        world: env("WORLD_SHARDS", "16").parse().unwrap(),
        allow_now: env("ALLOW_TEST_NOW", "0") == "1",
        secret: env("SESSION_SECRET", "loadtest-only-secret").into_bytes(),
        ttl: 90 * 86400,
        level: env("ZLIB_LEVEL", "9").parse().unwrap(),
        stdb,
        client,
        catalog,
    });
    let _ = GCFG.set(cfg.clone());
    attest::start_counter_worker(cfg.clone());
    start_stats_worker(cfg.clone());
    if env("RELAY", "1") == "1" {
        // only one gateway runs the workers: a lease in the identity database, renewed every 10 s; a gateway that loses it stops (the container restarts)
        let c = cfg.clone();
        tokio::spawn(async move {
            let holder = format!("{}-{}", std::process::id(), now_s());
            let lease = |c: Arc<Cfg>, h: String| async move { identity::id(&c, serde_json::json!({"op": "lease", "name": "workers", "holder": h, "now_f": now_s() as f64, "ttl": 30.0})).await };
            loop {
                if lease(c.clone(), holder.clone()).await["held"].as_bool().unwrap_or(false) {
                    break;
                }
                tokio::time::sleep(std::time::Duration::from_secs(10)).await;
            }
            println!("this gateway runs the workers");
            // a stopping gateway hands the lease over at once (a restart does not wait for the lease to run out)
            let (c3, h3) = (c.clone(), holder.clone());
            tokio::spawn(async move {
                let mut term = tokio::signal::unix::signal(tokio::signal::unix::SignalKind::terminate()).unwrap();
                term.recv().await;
                let _ = identity::id(&c3, serde_json::json!({"op": "lease", "name": "workers", "holder": h3, "now_f": now_s() as f64, "ttl": 0.0})).await;
                std::process::exit(0);
            });
            orch::start_relay(c.clone());
            orch::start_market_workers(c.clone());
            push::start_push_worker(c.clone());
            identity::start_deletion_worker(c.clone());
            moderation::start_prune_worker(c.clone());
            purchase::start_voided_worker(c.clone());
            orch::start_pending_sweeper(c.clone());
            orch::start_janitor(c.clone());
            if env("CLOUD_REBUILD", "1") == "1" {
                orch::start_cloud_worker(c.clone());
            }
            let mut lost = 0;
            loop {
                tokio::time::sleep(std::time::Duration::from_secs(10)).await;
                let r = lease(c.clone(), holder.clone()).await;
                if r["code"] == "upstream" {
                    continue;
                }
                if r["held"].as_bool().unwrap_or(false) { lost = 0; } else { lost += 1; }
                if lost >= 2 {
                    println!("the workers lease was lost: stopping");
                    std::process::exit(1);
                }
            }
        });
    }
    let app = Router::new()
        .route("/api/v3/hex/list", post(hex_list_endpoint))
        .route("/api/v3/purchase/verify", post(purchase::verify))
        .route("/api/v1/store/apple", post(purchase::apple_notify))
        .route("/api/v3/sell/quote", post(sell_quote_endpoint))
        .route("/api/v3/campus/move/cancel", post(move_cancel_endpoint))
        .route("/api/v1/auth/*rest", post(identity::endpoint))
        .route("/api/v1/appattest/:ep", post(attest::endpoint))
        .route("/api/v1/mod/:ep", post(moderation::endpoint))
        .route("/api/v1/account/:ep", post(identity::endpoint))
        .route("/api/v1/legal", post(identity::endpoint))
        .route("/api/v1/legal/accept", post(identity::endpoint))
        .route("/api/v1/contact", post(identity::endpoint))
        .route("/api/v1/device", post(identity::endpoint))
        .route("/api/v1/signal", post(identity::endpoint))
        .route("/api/v1/report", post(identity::endpoint))
        .route("/api/v3/integrity/challenge", post(integrity_ep::endpoint))
        .route("/api/v3/integrity/report", post(integrity_ep::endpoint))
        .route("/api/v1/notify/poll", post(push::poll))
        .route("/api/v1/notify/:ep", post(notify_endpoint))
        .route("/api/game/push/register", post(push::register))
        .route("/api/game/log", post(game_log_endpoint))
        .route("/api/game/player/country", post(game_country_endpoint))
        .route("/api/v1/rank/:which", post(rank_endpoint))
        .route("/api/v1/social/profile", post(profile_endpoint))
        .route("/api/v1/quests/deliver", post(quests_deliver_endpoint))
        .route("/api/v1/quests/claim", post(quests_claim_endpoint))
        .route("/api/v3/:group/:act", post(write_endpoint))
        .route("/api/v1/market/:ep", post(market_endpoint))
        .route("/api/v3/:ep", post(endpoint))
        .route("/api/v1/:ep", post(endpoint))
        .route("/api/v1/health", get(identity::health))
        .route("/api/v1/metrics", get(metrics))
        .fallback(fallback_404)
        .layer(axum::middleware::from_fn(path_header))
        .route("/_w/:what", get(world_test))
        .with_state(cfg);
    let port = std::env::var("PORT").unwrap_or_else(|_| "8002".to_string());
    let listener = tokio::net::TcpListener::bind(format!("0.0.0.0:{}", port)).await.unwrap();
    println!("gateway listening on {}", port);
    axum::serve(listener, app).await.unwrap();
}
