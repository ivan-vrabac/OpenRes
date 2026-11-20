//! What every signed-in request goes through before and after the game code (a port of the envelope in systems/__init__.py): the general
//! cap and the per-action limits, the ban / lock / integrity gate (kept by the old server, asked and cached), the country a request comes
//! from, and the sliding session (an older session gets a fresh one with a good answer).
use super::{now_s, Cfg};
use crate::orch::{call_url, internal_key};
use base64::{engine::general_purpose::{STANDARD, URL_SAFE_NO_PAD}, Engine};
use hmac::{Hmac, Mac};
use sha2::Sha256;
use std::collections::{HashMap, VecDeque};
use std::sync::{Mutex, OnceLock};
use std::time::{Duration, Instant};

pub const RENEW_AFTER_S: i64 = 7 * 86400;

/// path-like key of an endpoint -> (at most N in S seconds), the actions that change the game (owner limits of the old server)
pub fn limit_of(ep: &str, what: &str) -> Option<(usize, u64)> {
    Some(match ep {
        "survey" => (40, 60),
        "hex_build" | "hex_renew" | "hex_switch" | "sell" => (30, 60),
        "hex_cancel" => (20, 60),
        "market_order" | "market_edit" | "market_cancel" => (20, 60),
        "market_take" | "market_system" => (30, 60),
        "plants_write" => match what {
            "build" => (20, 60),
            "upgrade" | "run" => (60, 60),
            "recipe" => (30, 60),
            _ => return None,
        },
        "supervisors_assign" | "supervisors_unassign" => (60, 60),
        "education_start" | "education_cancel" | "education_order" => (30, 60),
        "campus_upgrade" | "storage_upgrade" | "quests_claim" => (20, 60),
        "account_rename" => (5, 3600),
        "integrity_report" => (6, 3600),
        _ => return None,
    })
}

/// the endpoints that need a good, recent integrity verdict when the old server enforces it
pub fn guarded(ep: &str) -> bool {
    matches!(ep, "survey" | "campus_visit" | "sell" | "market_order" | "market_edit" | "market_take" | "market_system" | "hex_build" | "campus_place" | "campus_move")
}

struct State {
    general: HashMap<String, (u64, u64)>,           // who -> (clock minute, requests)
    actions: HashMap<String, VecDeque<Instant>>,    // who|action -> the times of the last ones
    gate: HashMap<(String, u8), (Instant, Option<String>)>,
    country: HashMap<String, String>,
    calls: u64,
}

fn state() -> &'static Mutex<State> {
    static S: OnceLock<Mutex<State>> = OnceLock::new();
    S.get_or_init(|| Mutex::new(State { general: HashMap::new(), actions: HashMap::new(), gate: HashMap::new(), country: HashMap::new(), calls: 0 }))
}

fn env_u64(k: &str, d: u64) -> u64 {
    std::env::var(k).ok().and_then(|v| v.parse().ok()).unwrap_or(d)
}

/// the general cap: every request counts, per player, per clock minute (the map has its own allowance)
pub fn over_cap(who: &str, ep: &str) -> bool {
    let map = matches!(ep, "map" | "campuses_top");
    let cap = if map { env_u64("MAP_CAP_PER_MINUTE", 240) } else { env_u64("CAP_PER_MINUTE", 90) };
    let minute = (now_s() / 60) as u64;
    let key = if map { format!("map:{}", who) } else { who.to_string() };
    let mut s = state().lock().unwrap();
    s.calls += 1;
    if s.calls % 20_000 == 0 {
        s.general.retain(|_, v| v.0 + 1 >= minute);
        let now = Instant::now();
        s.actions.retain(|_, q| q.back().map(|t| now.duration_since(*t) < Duration::from_secs(3600)).unwrap_or(false));
        s.gate.retain(|_, v| v.0.elapsed() < Duration::from_secs(60));
    }
    let e = s.general.entry(key).or_insert((minute, 0));
    if e.0 != minute {
        *e = (minute, 0);
    }
    e.1 += 1;
    e.1 > cap
}

/// the action limit: true when the player already used it N times within the window (then not counted)
pub fn too_often(hid: &str, ep: &str, what: &str) -> bool {
    let Some((n, secs)) = limit_of(ep, what) else { return false };
    if std::env::var("NO_ACTION_LIMITS").is_ok() {
        return false;
    }
    let now = Instant::now();
    let mut s = state().lock().unwrap();
    let q = s.actions.entry(format!("{}|{}|{}", hid, ep, what)).or_default();
    while q.front().map(|t| now.duration_since(*t) >= Duration::from_secs(secs)).unwrap_or(false) {
        q.pop_front();
    }
    if q.len() >= n {
        return true;
    }
    q.push_back(now);
    false
}

struct Sets {
    at: Option<Instant>,
    banned: std::collections::HashSet<String>,
    locked: std::collections::HashSet<String>,
}

fn sets() -> &'static tokio::sync::Mutex<Sets> {
    static S: std::sync::OnceLock<tokio::sync::Mutex<Sets>> = std::sync::OnceLock::new();
    S.get_or_init(|| tokio::sync::Mutex::new(Sets { at: None, banned: Default::default(), locked: Default::default() }))
}

/// the ban / lock / integrity decision for this player: None = go on, Some(answer) = refuse. Bans and locks come from one list refreshed every 10 s
/// (not one question per player); only the guarded endpoints (they need a good, recent verdict) ask for the player itself, cached 60 s.
/// `open`: the endpoint is one a locked copy may use
pub async fn gate(cfg: &Cfg, hid: &str, guarded: bool, open: bool) -> Option<String> {
    {
        let mut s = sets().lock().await;
        if s.at.map(|a| a.elapsed() >= Duration::from_secs(10)).unwrap_or(true) {
            let r = crate::identity::id(cfg, serde_json::json!({"op": "gate_sets"})).await;
            if r["err"].as_i64() == Some(0) {
                s.banned = r["banned"].as_array().cloned().unwrap_or_default().iter().filter_map(|h| h.as_str().map(|x| x.to_string())).collect();
                s.locked = r["locked"].as_array().cloned().unwrap_or_default().iter().filter_map(|h| h.as_str().map(|x| x.to_string())).collect();
            }
            s.at = Some(Instant::now()); // also when the identity database did not answer: the old lists stay and it is asked again in 10 s
        }
        if s.banned.contains(hid) {
            return Some(r#"{"err":1,"code":"auth","msg":"Please sign in again."}"#.to_string());
        }
        if crate::identity::integrity_enforced() && !open && s.locked.contains(hid) {
            return Some(serde_json::json!({"err": 1, "code": "integrity", "key": "not_from_google_play", "msg": "This copy of OpenRes is not from Google Play. Install it from Google Play to play."}).to_string());
        }
    }
    if !(guarded && crate::identity::integrity_enforced()) {
        return None;
    }
    let key = (hid.to_string(), 1u8);
    if let Some((at, v)) = state().lock().unwrap().gate.get(&key) {
        if at.elapsed() < Duration::from_secs(15) {
            return v.clone();
        }
    }
    let r = crate::identity::id(cfg, serde_json::json!({"op": "gate", "hid": hid, "guarded": true, "open": open, "enforce": true})).await;
    let verdict = match r["code"].as_str() {
        Some("upstream") => return None,
        _ if r["err"].as_i64().unwrap_or(0) != 0 => Some(r.to_string()),
        _ => None,
    };
    state().lock().unwrap().gate.insert(key, (Instant::now(), verdict.clone()));
    verdict
}

/// a player's verdict changed (integrity report): ask again at the next guarded request
pub fn forget(hid: &str) {
    state().lock().unwrap().gate.retain(|k, _| k.0 != hid);
}

/// the country a request comes from (Cloudflare's header): the company's country until it has a Campus
pub async fn see_country(cfg: &Cfg, hid: &str, header: Option<&str>) {
    let cc = header.unwrap_or("").trim().to_lowercase();
    if cc.len() != 2 || !cc.chars().all(|c| c.is_ascii_alphabetic()) || cc == "xx" || cc == "t1" {
        return;
    }
    {
        let mut s = state().lock().unwrap();
        if s.country.get(hid).map(|c| *c == cc).unwrap_or(false) {
            return;
        }
        s.country.insert(hid.to_string(), cc.clone());
    }
    let _ = crate::orch::call(cfg, &crate::orch::shard_db(cfg, hid), "see_country", true, &[("hid", hid.to_string()), ("cc", cc)], None).await;
}

/// a session as the old server makes it: {"hID","iat","sig"} in base64 (no padding)
pub fn make_sid(cfg: &Cfg, hid: &str) -> String {
    let iat = now_s();
    let mut mac = Hmac::<Sha256>::new_from_slice(&cfg.secret).unwrap();
    mac.update(format!("{}.{}", hid, iat).as_bytes());
    let sig = URL_SAFE_NO_PAD.encode(mac.finalize().into_bytes());
    let payload = format!(r#"{{"hID":{},"iat":{},"sig":"{}"}}"#, serde_json::to_string(hid).unwrap(), iat, sig);
    STANDARD.encode(payload.as_bytes()).trim_end_matches('=').to_string()
}
