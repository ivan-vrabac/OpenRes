//! Sign-in, accounts, legal, contact, devices, signals and reports (a port of auth.py, identity.py, account.py, legal.py and the player
//! part of moderation.py). The data is in the identity database (module identity.rs); the crypto (scrypt, Google and Apple tokens) is here.
use super::{answer, form_h, hid_from_sid, Cfg};
use crate::envelope;
use crate::orch::{call, market_each, shard_db};
use axum::{
    body::Bytes,
    extract::{OriginalUri, Path, State},
    http::{header, HeaderMap, Method, StatusCode, Uri},
    response::{IntoResponse, Response},
};
use base64::{engine::general_purpose::URL_SAFE_NO_PAD, Engine};
use serde_json::{json, Value};
use std::collections::HashMap;
use std::sync::{Arc, Mutex, OnceLock};
use std::time::{Duration, Instant};

pub const IDENTITY: &str = "openres-identity";
const NAME_RULE: &str = "3-25 letters, digits, spaces and . , [ ] ( ) -";

/// one operation of the identity database; the answer of the module, or an upstream error
pub async fn id(cfg: &Cfg, body: Value) -> Value {
    call(cfg, IDENTITY, "id", true, &[], Some(body.to_string())).await.unwrap_or_else(|| json!({"err": 1, "code": "upstream"}))
}

fn env(name: &str) -> String {
    std::env::var(name).unwrap_or_default().trim().to_string()
}

fn env_on(name: &str, default: &str) -> bool {
    let v = std::env::var(name).unwrap_or_else(|_| default.to_string());
    v.trim().eq_ignore_ascii_case("on") || v.trim() == "1"
}

pub fn integrity_enforced() -> bool {
    std::env::var("INTEGRITY_ENFORCE").map(|v| v.trim() == "1").unwrap_or(false)
}

fn json_plain(status: u16, v: Value) -> Response {
    (StatusCode::from_u16(status).unwrap_or(StatusCode::OK), [(header::CONTENT_TYPE, "application/json")], v.to_string()).into_response()
}

fn thousands(n: i64) -> String {
    let s = n.abs().to_string();
    let mut out = String::new();
    for (i, c) in s.chars().enumerate() {
        if i > 0 && (s.len() - i) % 3 == 0 {
            out.push(',');
        }
        out.push(c);
    }
    if n < 0 { format!("-{}", out) } else { out }
}

fn gerr(code: &str, msg: &str, key: &str) -> Value {
    json!({"err": 1, "code": code, "key": key, "msg": msg})
}

// ---- brute-force limiter ----------------------------------------------------------------------------------------------------

fn fails() -> &'static Mutex<HashMap<String, Vec<Instant>>> {
    static F: OnceLock<Mutex<HashMap<String, Vec<Instant>>>> = OnceLock::new();
    F.get_or_init(|| Mutex::new(HashMap::new()))
}

const LIMIT: usize = 10;
const WINDOW: Duration = Duration::from_secs(900);

fn blocked(keys: &[&str]) -> bool {
    let mut m = fails().lock().unwrap();
    keys.iter().any(|k| {
        if let Some(v) = m.get_mut(*k) {
            v.retain(|t| t.elapsed() < WINDOW);
            v.len() >= LIMIT
        } else {
            false
        }
    })
}

fn fail(keys: &[&str]) {
    let mut m = fails().lock().unwrap();
    for k in keys {
        let v = m.entry(k.to_string()).or_default();
        v.retain(|t| t.elapsed() < WINDOW);
        v.push(Instant::now());
    }
}

fn reset(keys: &[&str]) {
    let mut m = fails().lock().unwrap();
    for k in keys {
        m.remove(*k);
    }
}

fn client_ip(h: &HeaderMap) -> String {
    h.get("cf-connecting-ip").and_then(|v| v.to_str().ok()).map(|s| s.trim().to_string()).filter(|s| !s.is_empty()).unwrap_or_else(|| "?".to_string())
}

// ---- passwords ----------------------------------------------------------------------------------------------------------------------

fn unb64(s: &str) -> Option<Vec<u8>> {
    URL_SAFE_NO_PAD.decode(s.trim_end_matches('=')).ok()
}

/// scrypt$N$r$p$salt$hash as the old server stores it
pub fn verify_password(password: &str, stored: &str) -> bool {
    let parts: Vec<&str> = stored.split('$').collect();
    if parts.len() != 6 || parts[0] != "scrypt" {
        return false;
    }
    let (Ok(n), Ok(r), Ok(p), Some(salt), Some(dk)) = (parts[1].parse::<u64>(), parts[2].parse::<u32>(), parts[3].parse::<u32>(), unb64(parts[4]), unb64(parts[5])) else { return false };
    if n < 2 || !n.is_power_of_two() {
        return false;
    }
    let Ok(params) = scrypt::Params::new(n.trailing_zeros() as u8, r, p, dk.len()) else { return false };
    let mut out = vec![0u8; dk.len()];
    if scrypt::scrypt(password.as_bytes(), &salt, &params, &mut out).is_err() {
        return false;
    }
    out.iter().zip(dk.iter()).fold(0u8, |a, (x, y)| a | (x ^ y)) == 0 && out.len() == dk.len()
}

fn new_hid() -> String {
    use rand::RngCore;
    let mut b = [0u8; 16];
    rand::thread_rng().fill_bytes(&mut b);
    b.iter().map(|x| format!("{:02x}", x)).collect()
}

/// the company `name` when `password` is right (check_password_login of the old server), else the error answer
async fn check_password_login(cfg: &Cfg, name: &str, password: &str) -> Result<String, Value> {
    let canon = name.trim().to_lowercase();
    let key = format!("name:{}", canon);
    if blocked(&[&key]) {
        return Err(gerr("rate_limited", "Too many attempts. Try again later.", "too_many_attempts_try_again_later"));
    }
    let r = id(cfg, json!({"op": "pw_hash", "name": name})).await;
    let hash = r["hash"].as_str().filter(|_| r["exists"].as_bool().unwrap_or(false));
    match hash {
        Some(h) if verify_password(password, h) => {
            reset(&[&key]);
            Ok(r["hid"].as_str().unwrap_or("").to_string())
        }
        _ => {
            fail(&[&key]);
            Err(gerr("wrong_password", "Wrong company name or password.", "wrong_company_name_or_password"))
        }
    }
}

// ---- tokens ---------------------------------------------------------------------------------------------------------------------------

struct Keys {
    at: Instant,
    keys: HashMap<String, (String, String)>,
}

fn key_cache(which: &str) -> &'static tokio::sync::Mutex<Option<Keys>> {
    static G: OnceLock<tokio::sync::Mutex<Option<Keys>>> = OnceLock::new();
    static A: OnceLock<tokio::sync::Mutex<Option<Keys>>> = OnceLock::new();
    if which == "google" { G.get_or_init(|| tokio::sync::Mutex::new(None)) } else { A.get_or_init(|| tokio::sync::Mutex::new(None)) }
}

/// kid -> (n, e) of the provider's current signing keys (cached an hour)
async fn jwks(cfg: &Cfg, which: &str) -> Option<HashMap<String, (String, String)>> {
    let mut c = key_cache(which).lock().await;
    if let Some(k) = c.as_ref() {
        if k.at.elapsed() < Duration::from_secs(3600) && !k.keys.is_empty() {
            return Some(k.keys.clone());
        }
    }
    let url = if which == "google" {
        std::env::var("GOOGLE_CERTS_URL").unwrap_or_else(|_| "https://www.googleapis.com/oauth2/v3/certs".to_string())
    } else {
        std::env::var("APPLE_KEYS_URL").unwrap_or_else(|_| "https://appleid.apple.com/auth/keys".to_string())
    };
    let v: Value = cfg.client.get(url).timeout(Duration::from_secs(10)).send().await.ok()?.json().await.ok()?;
    let keys: HashMap<String, (String, String)> = v["keys"].as_array()?.iter()
        .filter(|k| k["kty"] == "RSA")
        .filter_map(|k| Some((k["kid"].as_str()?.to_string(), (k["n"].as_str()?.to_string(), k["e"].as_str()?.to_string())))).collect();
    *c = Some(Keys { at: Instant::now(), keys: keys.clone() });
    Some(keys)
}

/// the verified claims of an RS256 token signed by one of the provider's keys (the claims are checked by the caller)
async fn verify_rs256(cfg: &Cfg, which: &str, token: &str) -> Option<Value> {
    let header = jsonwebtoken::decode_header(token).ok()?;
    if header.alg != jsonwebtoken::Algorithm::RS256 {
        return None;
    }
    let kid = header.kid?;
    let keys = jwks(cfg, which).await?;
    let (n, e) = keys.get(&kid)?;
    let key = jsonwebtoken::DecodingKey::from_rsa_components(n, e).ok()?;
    let mut v = jsonwebtoken::Validation::new(jsonwebtoken::Algorithm::RS256);
    v.validate_exp = false;
    v.validate_aud = false;
    v.required_spec_claims.clear();
    jsonwebtoken::decode::<Value>(token, &key, &v).ok().map(|d| d.claims)
}

fn google_ids() -> Vec<String> {
    env("GOOGLE_CLIENT_IDS").split(',').map(|x| x.trim().to_string()).filter(|x| !x.is_empty()).collect()
}

fn now_f() -> f64 {
    std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_secs_f64()
}

fn num(v: &Value) -> Option<f64> {
    v.as_f64().or_else(|| v.as_str().and_then(|s| s.parse::<f64>().ok()))
}

fn bad_google() -> Value {
    gerr("bad_token", "Google sign-in failed. Please try again.", "google_sign_in_failed_please_try_again")
}

async fn verify_google(cfg: &Cfg, token: &str) -> Result<Value, Value> {
    let ids = google_ids();
    if ids.is_empty() {
        return Err(gerr("disabled", "Google sign-in is not set up on this server", "google_sign_in_is_not_set_up_on_this_server"));
    }
    let Some(c) = verify_rs256(cfg, "google", token).await else { return Err(bad_google()) };
    let now = now_f();
    let aud_ok = match &c["aud"] {
        Value::String(a) => ids.contains(a),
        Value::Array(a) => a.iter().any(|x| x.as_str().map(|s| ids.iter().any(|i| i == s)).unwrap_or(false)),
        _ => false,
    };
    let iss_ok = matches!(c["iss"].as_str(), Some("accounts.google.com") | Some("https://accounts.google.com"));
    let exp_ok = num(&c["exp"]).map(|e| e >= now - 300.0).unwrap_or(false);
    let iat_ok = num(&c["iat"]).map(|i| i <= now + 300.0).unwrap_or(false);
    let nbf_ok = c.get("nbf").and_then(num).map(|n| n <= now + 300.0).unwrap_or(true);
    if !aud_ok || !iss_ok || !exp_ok || !iat_ok || !nbf_ok || c["sub"].as_str().unwrap_or("").is_empty() {
        return Err(bad_google());
    }
    Ok(c)
}

fn bad_apple() -> Value {
    gerr("bad_token", "Sign in with Apple failed. Please try again.", "sign_in_with_apple_failed_please_try_again")
}

async fn verify_apple(cfg: &Cfg, token: &str) -> Result<Value, Value> {
    let Some(c) = verify_rs256(cfg, "apple", token).await else { return Err(bad_apple()) };
    let audiences: Vec<String> = {
        let v = env("APPLE_BUNDLE_IDS");
        let v = if v.is_empty() { "resources.vrabac.eu".to_string() } else { v };
        v.split(',').map(|x| x.trim().to_string()).filter(|x| !x.is_empty()).collect()
    };
    let now = now_f();
    let ok = c["iss"] == "https://appleid.apple.com"
        && c["aud"].as_str().map(|a| audiences.iter().any(|x| x == a)).unwrap_or(false)
        && !c["sub"].as_str().unwrap_or("").is_empty()
        && num(&c["exp"]).map(|e| e >= now - 300.0).unwrap_or(false)
        && c.get("iat").and_then(num).map(|i| i <= now + 300.0).unwrap_or(true);
    if ok { Ok(c) } else { Err(bad_apple()) }
}

fn truthy(v: &Value) -> bool {
    match v {
        Value::Bool(b) => *b,
        Value::String(s) => !s.is_empty(),
        Value::Number(n) => n.as_f64().unwrap_or(0.0) != 0.0,
        _ => false,
    }
}

// ---- the store proof ----------------------------------------------------------------------------------------------------------------------

/// (platform, verdict) of the proof sent with a sign-in, or the error answer
async fn store_check(cfg: &Cfg, f: &HashMap<String, String>, ios_only: bool) -> Result<(String, Value), Value> {
    crate::store::check(cfg, f, ios_only).await
}

async fn store_keep(cfg: &Cfg, hid: &str, platform: &str, verdict: &Value) {
    if platform == "android" || platform == "ios" {
        let _ = id(cfg, json!({"op": "store_keep", "hid": hid, "platform": platform, "verdict": verdict.to_string()})).await;
    }
}

// ---- endpoints -----------------------------------------------------------------------------------------------------------------------------

fn form_of(f: &HashMap<String, String>, k: &str) -> String {
    f.get(k).cloned().unwrap_or_default()
}

fn auth_error() -> Value {
    json!({"err": 1, "code": "auth", "msg": "Please sign in again."})
}

/// the signed-in player of an authenticated endpoint (a banned company is signed out), or the answer to send
pub async fn authed(cfg: &Arc<Cfg>, f: &HashMap<String, String>, ep: &str, open: bool) -> Result<String, Response> {
    let Some(hid) = f.get("sid").and_then(|s| hid_from_sid(cfg, s)) else { return Err(answer(cfg, &auth_error().to_string())) };
    if let Some(refusal) = envelope::gate(cfg, &hid, false, open).await {
        return Err(answer(cfg, &refusal));
    }
    if envelope::over_cap(&hid, ep) || envelope::too_often(&hid, ep, "") {
        return Err(answer(cfg, r#"{"err":1,"code":"rate_limited","msg":"Slow down a little and try again."}"#));
    }
    if let Some(refusal) = crate::attest::guard(cfg, &hid, f).await {
        return Err(answer(cfg, &refusal));
    }
    Ok(hid)
}

fn valid_name_len(name: &str) -> bool {
    let n = name.chars().count();
    (1..=25).contains(&n)
}

/// POST /api/v1/auth/session: only the store reviewers' accounts sign in with a name and password (owner 2026-11-12)
async fn session(cfg: &Arc<Cfg>, f: &HashMap<String, String>, h: &HeaderMap) -> Response {
    let name = form_of(f, "name").trim().to_string();
    let password = form_of(f, "password");
    let mode = form_of(f, "mode");
    if !valid_name_len(&name) {
        return json_plain(200, json!({"error": "invalid_name", "key": "invalid_name", "message": format!("Name: {}", NAME_RULE)}));
    }
    let canon = name.to_lowercase();
    let (ip_key, name_key) = (format!("ip:{}", client_ip(h)), format!("name:{}", canon));
    if blocked(&[&ip_key, &name_key]) {
        return json_plain(429, json!({"error": "rate_limited", "key": "rate_limited", "message": "Too many attempts. Try again later."}));
    }
    let r = id(cfg, json!({"op": "pw_hash", "name": name})).await;
    let hid = r["hid"].as_str().unwrap_or("").to_string();
    let reviewers: Vec<String> = env("LEGACY_LOGIN_HIDS").split(',').map(|x| x.trim().to_string()).filter(|x| !x.is_empty()).collect();
    if hid.is_empty() || !r["exists"].as_bool().unwrap_or(false) || !reviewers.contains(&hid) {
        return json_plain(200, json!({"error": "use_google", "message": "Sign in with Google, Apple or Game Center."}));
    }
    if r["linked"].as_bool().unwrap_or(false) {
        return json_plain(200, json!({"error": "use_google", "key": "use_google", "message": "This company signs in with Google."}));
    }
    if mode == "register" {
        return json_plain(200, json!({"error": "name_taken", "key": "name_taken", "message": "That company name is taken. Choose another, or log in."}));
    }
    match r["hash"].as_str() {
        None => return json_plain(200, json!({"error": "no_password", "key": "no_password", "message": "This account has no password yet. Ask the server admin."})),
        Some(stored) if !verify_password(&password, stored) => {
            fail(&[&ip_key, &name_key]);
            return json_plain(401, json!({"error": "wrong_password", "key": "wrong_password", "message": "Wrong company name or password."}));
        }
        _ => {}
    }
    let l = id(cfg, json!({"op": "reviewer_login", "name": name})).await;
    if let Some(ban) = l.get("banned").filter(|b| !b.is_null()) {
        return json_plain(200, json!({"error": "banned", "key": ban["key"], "params": ban["params"], "message": ban["msg"]}));
    }
    reset(&[&name_key]);
    let sid = envelope::make_sid(cfg, &hid);
    json_plain(200, json!({"hID": hid, "sid": sid, "created": false, "deletionCancelled": l["deletionCancelled"].as_bool().unwrap_or(false)}))
}

/// Google and Apple sign-in: a known account signs in; a new one names a company or links an existing password company once
async fn provider_signin(cfg: &Arc<Cfg>, f: &HashMap<String, String>, which: &str) -> Value {
    let ios_only = which == "apple";
    let (platform, verdict) = match store_check(cfg, f, ios_only).await {
        Ok(x) => x,
        Err(e) => return e,
    };
    let token = form_of(f, "id_token").trim().to_string();
    let (claims, email) = if which == "google" {
        match verify_google(cfg, &token).await {
            Ok(c) => {
                let e = if truthy(&c["email_verified"]) { c["email"].as_str().map(|e| e.to_lowercase()) } else { None };
                (c, e)
            }
            Err(e) => return e,
        }
    } else {
        match verify_apple(cfg, &token).await {
            Ok(c) => {
                let e = c["email"].as_str().filter(|e| !e.is_empty()).map(|e| e.to_lowercase());
                (c, e)
            }
            Err(e) => return e,
        }
    };
    let sub = claims["sub"].as_str().unwrap_or("").to_string();
    let known = id(cfg, json!({"op": "identity_lookup", "provider": which, "sub": sub})).await;
    let mut link_hid = String::new();
    if known["hid"].is_null() {
        let link_name = form_of(f, "link_name").trim().to_string();
        if !link_name.is_empty() {
            match check_password_login(cfg, &link_name, &form_of(f, "link_password")).await {
                Ok(h) => link_hid = h,
                Err(e) => return e,
            }
        }
    }
    let r = id(cfg, json!({"op": "signin", "provider": which, "sub": sub, "email": email, "name": form_of(f, "name").trim(), "link_hid": link_hid, "new_hid": new_hid()})).await;
    if r["err"].as_i64().unwrap_or(0) != 0 {
        return r;
    }
    let hid = r["hID"].as_str().unwrap_or("").to_string();
    if r["created"].as_bool().unwrap_or(false) {
        // the company starts in its shard
        crate::orch::create_company_shard(cfg, &hid, r["name"].as_str().unwrap_or(""), r["created_at"].as_str().unwrap_or("")).await;
    }
    store_keep(cfg, &hid, &platform, &verdict).await;
    json!({"err": 0, "hID": hid, "sid": envelope::make_sid(cfg, &hid), "created": r["created"], "name": r["name"]})
}

async fn play_games(cfg: &Arc<Cfg>, f: &HashMap<String, String>) -> Value {
    let (code, client_id) = (form_of(f, "code").trim().to_string(), form_of(f, "client_id").trim().to_string());
    let secret = env("GOOGLE_CLIENT_SECRET");
    if secret.is_empty() || !google_ids().contains(&client_id) {
        return gerr("disabled", "Play Games sign-in is not set up on this server", "play_games_sign_in_is_not_set_up_on_this_server");
    }
    let url = std::env::var("GOOGLE_TOKEN_URL").unwrap_or_else(|_| "https://oauth2.googleapis.com/token".to_string());
    let form = format!("code={}&client_id={}&client_secret={}&grant_type=authorization_code&redirect_uri=", crate::orch::enc(&code), crate::orch::enc(&client_id), crate::orch::enc(&secret));
    let token = match cfg.client.post(url).header("content-type", "application/x-www-form-urlencoded").body(form).timeout(Duration::from_secs(10)).send().await {
        Ok(r) if r.status() == StatusCode::OK => r.json::<Value>().await.ok().and_then(|v| v["id_token"].as_str().map(|s| s.to_string())),
        _ => None,
    };
    match token.filter(|t| !t.is_empty()) {
        Some(t) => json!({"err": 0, "id_token": t}),
        None => gerr("bad_token", "Play Games sign-in failed. Please try again.", "play_games_sign_in_failed_please_try_again"),
    }
}

async fn auth_status(cfg: &Arc<Cfg>, hid: &str, f: &HashMap<String, String>) -> Value {
    let mut s = id(cfg, json!({"op": "status", "hid": hid})).await;
    let subject = s["googleSubject"].as_str().unwrap_or("").to_string();
    if let Some(o) = s.as_object_mut() {
        o.remove("googleSubject");
        o.insert("googleAvailable".to_string(), json!(!google_ids().is_empty()));
    }
    let token = form_of(f, "id_token").trim().to_string();
    if !token.is_empty() {
        match verify_google(cfg, &token).await {
            Ok(c) => s["match"] = json!(s["google"].as_bool().unwrap_or(false) && c["sub"].as_str().unwrap_or("") == subject),
            Err(e) => return e,
        }
    }
    s
}

async fn provider_link(cfg: &Arc<Cfg>, hid: &str, f: &HashMap<String, String>, which: &str) -> Value {
    let (platform, verdict) = match store_check(cfg, f, which == "apple").await {
        Ok(x) => x,
        Err(e) => return e,
    };
    let token = form_of(f, "id_token").trim().to_string();
    let (claims, email) = if which == "google" {
        match verify_google(cfg, &token).await {
            Ok(c) => {
                let e = if truthy(&c["email_verified"]) { c["email"].as_str().map(|e| e.to_lowercase()) } else { None };
                (c, e)
            }
            Err(e) => return e,
        }
    } else {
        match verify_apple(cfg, &token).await {
            Ok(c) => {
                let e = c["email"].as_str().filter(|e| !e.is_empty()).map(|e| e.to_lowercase());
                (c, e)
            }
            Err(e) => return e,
        }
    };
    let sub = claims["sub"].as_str().unwrap_or("").to_string();
    let mut body = json!({"op": "link", "hid": hid, "provider": which, "sub": sub, "email": email});
    let mut r = id(cfg, body.clone()).await;
    if r["need_password"].as_bool().unwrap_or(false) {
        let name = r["name"].as_str().unwrap_or("").to_string();
        match check_password_login(cfg, &name, &form_of(f, "password")).await {
            Ok(h) if h == hid => {}
            _ => return gerr("wrong_password", "Wrong password.", "wrong_password"),
        }
        body["pw_verified"] = json!(true);
        r = id(cfg, body).await;
    }
    if r["err"].as_i64().unwrap_or(0) == 0 {
        store_keep(cfg, hid, &platform, &verdict).await;
    }
    r
}

/// the company's rows in its shard and the market go (account deletion that is due)
pub async fn purge_everywhere(cfg: &Cfg, hid: &str) {
    let _ = call(cfg, &shard_db(cfg, hid), "purge", true, &[("hid", hid.to_string())], None).await;
    let _ = market_each(cfg, "m_purge", true, &[("hid", hid.to_string())]).await;
    crate::orch::forget_player(hid);
}

async fn delete_account(cfg: &Arc<Cfg>, hid: &str) -> Value {
    let r = id(cfg, json!({"op": "delete", "hid": hid})).await;
    if r["deleted"].as_bool().unwrap_or(false) {
        purge_everywhere(cfg, hid).await;
    }
    r
}

async fn account(cfg: &Arc<Cfg>, ep: &str, f: &HashMap<String, String>, hid: &str) -> Value {
    match ep {
        "info" => {
            let mut r = id(cfg, json!({"op": "info", "hid": hid})).await;
            if r["err"].as_i64().unwrap_or(0) == 0 {
                let c = call(cfg, &shard_db(cfg, hid), "credits", false, &[("hid", hid.to_string())], None).await;
                r["credits"] = json!(c.and_then(|c| c["credits"].as_i64()).unwrap_or(0));
            }
            r
        }
        "rename" => {
            let new = form_of(f, "name").trim().to_string();
            let c = id(cfg, json!({"op": "rename_check", "hid": hid, "name": new})).await;
            if c["err"].as_i64().unwrap_or(0) != 0 {
                return c;
            }
            let cost = c["cost"].as_i64().unwrap_or(0);
            let db = shard_db(cfg, hid);
            if cost > 0 {
                let d = call(cfg, &db, "debit", true, &[("hid", hid.to_string()), ("amount", cost.to_string()), ("kind", "rename".to_string())], None).await;
                match d {
                    Some(d) if d["err"].as_i64().unwrap_or(1) == 0 => {}
                    Some(_) => {
                        let t = thousands(cost);
                        return json!({"err": 1, "code": "insufficient_credits", "key": "name_change_costs", "msg": format!("A name change costs \u{a793}{}", t), "params": {"cost": t}});
                    }
                    None => return json!({"err": 1, "code": "upstream"}),
                }
            }
            let r = id(cfg, json!({"op": "rename_commit", "hid": hid, "name": new})).await;
            if r["err"].as_i64().unwrap_or(0) != 0 {
                return r;
            }
            let p = vec![("hid", hid.to_string()), ("name", new.clone()), ("from", r["old"].as_str().unwrap_or("").to_string()), ("cost", cost.to_string())];
            let _ = call(cfg, &db, "rename", true, &p, None).await;
            let _ = market_each(cfg, "m_rename", true, &[("hid", hid.to_string()), ("name", new)]).await;
            json!({"err": 0, "name": r["name"], "cost": r["cost"], "nextCost": r["nextCost"]})
        }
        "delete" => {
            if form_of(f, "confirm") != "DELETE" {
                return gerr("bad_input", "Confirmation missing", "confirmation_missing");
            }
            delete_account(cfg, hid).await
        }
        _ => id(cfg, json!({"op": "cancel_delete", "hid": hid})).await,
    }
}

/// the website's account-deletion page: Google sign-in, then the same deletion as in the app
async fn google_delete(cfg: &Arc<Cfg>, f: &HashMap<String, String>) -> Value {
    let c = match verify_google(cfg, form_of(f, "id_token").trim()).await {
        Ok(c) => c,
        Err(e) => return e,
    };
    let r = id(cfg, json!({"op": "identity_lookup", "provider": "google", "sub": c["sub"]})).await;
    match r["hid"].as_str() {
        Some(h) => delete_account(cfg, h).await,
        None => gerr("no_account", "No OpenRes company uses this Google account", "no_openres_company_uses_this_google_account"),
    }
}

/// the worker that deletes the accounts whose delay is over (hourly)
pub fn start_deletion_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        loop {
            tokio::time::sleep(Duration::from_secs(3600)).await;
            let r = id(&cfg, json!({"op": "due_deletions"})).await;
            for h in r["hids"].as_array().cloned().unwrap_or_default() {
                if let Some(hid) = h.as_str() {
                    let _ = id(&cfg, json!({"op": "purge", "hid": hid})).await;
                    purge_everywhere(&cfg, hid).await;
                }
            }
        }
    });
}

/// everything under /api/v1/auth, /account, legal, contact, device, signal, report (anything not ported yet goes to the old server)
pub async fn endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, method: Method, h: HeaderMap, body: Bytes) -> Response {
    let f = form_h(&body, &h);
    let path = uri.path().trim_end_matches('/').to_string();
    let rest = path.strip_prefix("/api/v1/").unwrap_or("").to_string();
    // no sign-in needed
    match rest.as_str() {
        "auth/session" => return session(&cfg, &f, &h).await,
        "auth/config" => return answer(&cfg, &json!({"err": 0, "google": !google_ids().is_empty(), "googleOnly": !google_ids().is_empty()}).to_string()),
        "auth/google" => return answer(&cfg, &provider_signin(&cfg, &f, "google").await.to_string()),
        "auth/apple" => return answer(&cfg, &provider_signin(&cfg, &f, "apple").await.to_string()),
        "auth/play_games" => return answer(&cfg, &play_games(&cfg, &f).await.to_string()),
        "auth/google/delete" => return answer(&cfg, &google_delete(&cfg, &f).await.to_string()),
        "auth/proof_nonce" => return answer(&cfg, &crate::store::proof_nonce(&cfg).await.to_string()),
        "legal" => return answer(&cfg, &crate::legal::legal().to_string()),
        "contact" => return answer(&cfg, &crate::legal::contact(&cfg, &f).await.to_string()),
        "auth/password" => {
            if f.get("sid").and_then(|s| hid_from_sid(&cfg, s)).is_none() {
                return json_plain(401, json!({"error": "unauthorized", "key": "unauthorized", "message": "Please sign in again."}));
            }
            return json_plain(200, json!({"error": "not_available", "message": "Passwords cannot be changed in the app."}));
        }
        _ => {}
    }
    let (ep, open) = match rest.as_str() {
        "auth/status" | "auth/google/link" | "auth/apple/link" | "auth/unlink" | "legal/accept" | "account/info" | "account/rename" | "account/delete" | "account/cancel_delete" => (rest.replace('/', "_"), true),
        "device" | "signal" | "report" => (rest.clone(), false),
        _ => return super::not_found(),
    };
    let hid = match authed(&cfg, &f, &ep, open).await {
        Ok(h) => h,
        Err(r) => return r,
    };
    let out: Value = match rest.as_str() {
        "auth/status" => auth_status(&cfg, &hid, &f).await,
        "auth/google/link" => provider_link(&cfg, &hid, &f, "google").await,
        "auth/apple/link" => provider_link(&cfg, &hid, &f, "apple").await,
        "auth/unlink" => id(&cfg, json!({"op": "unlink", "hid": hid, "provider": form_of(&f, "provider").trim()})).await,
        "legal/accept" => id(&cfg, json!({"op": "legal_accept", "hid": hid, "version": form_of(&f, "version")})).await,
        "account/info" => account(&cfg, "info", &f, &hid).await,
        "account/rename" => account(&cfg, "rename", &f, &hid).await,
        "account/delete" => account(&cfg, "delete", &f, &hid).await,
        "account/cancel_delete" => account(&cfg, "cancel", &f, &hid).await,
        "device" => id(&cfg, json!({"op": "device", "hid": hid, "device": form_of(&f, "device")})).await,
        "signal" => {
            let ctx = if form_of(&f, "kind") == "mock_gps" { crate::risk::context(&cfg, &hid).await } else { String::new() };
            id(&cfg, json!({"op": "signal", "hid": hid, "kind": form_of(&f, "kind"), "lat": form_of(&f, "lat"), "lng": form_of(&f, "lng"), "detail": form_of(&f, "detail"), "context": ctx})).await
        }
        _ => {
            // report: the player is named by its public id
            let kind = form_of(&f, "kind");
            let reason = f.get("reason").cloned().unwrap_or_else(|| "other".to_string());
            let mut target = String::new();
            if kind == "player" && ["insult", "hate", "sexual", "spam", "cheating", "other"].contains(&reason.as_str()) {
                target = crate::orch::hid_of_pid(&cfg, form_of(&f, "pid").trim()).await.unwrap_or_default();
            }
            id(&cfg, json!({"op": "report", "hid": hid, "kind": kind, "reason": reason, "note": form_of(&f, "note"), "target": target})).await
        }
    };
    answer(&cfg, &out.to_string())
}

pub fn now_iso() -> String {
    chrono_like_now()
}

pub fn today_utc() -> String {
    chrono_like_now()[..10].to_string()
}

pub async fn health() -> Response {
    let t = chrono_like_now();
    ([(header::CONTENT_TYPE, "application/json"), (header::ACCESS_CONTROL_ALLOW_ORIGIN, "*"), (header::CACHE_CONTROL, "no-store")], json!({"ok": true, "time": t}).to_string()).into_response()
}

fn chrono_like_now() -> String {
    let us = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_micros() as i64;
    let secs = us.div_euclid(1_000_000);
    let (y, m, d) = civil(secs.div_euclid(86400));
    let sod = secs.rem_euclid(86400);
    format!("{:04}-{:02}-{:02}T{:02}:{:02}:{:02}.{:06}", y, m, d, sod / 3600, (sod % 3600) / 60, sod % 60, us.rem_euclid(1_000_000))
}

fn civil(z: i64) -> (i64, i64, i64) {
    let z = z + 719468;
    let era = z.div_euclid(146097);
    let doe = z.rem_euclid(146097);
    let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    let y = yoe + era * 400;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let d = doy - (153 * mp + 2) / 5 + 1;
    let m = if mp < 10 { mp + 3 } else { mp - 9 };
    (if m <= 2 { y + 1 } else { y }, m, d)
}

#[allow(unused)]
fn _unused(_: Path<String>, _: Uri) {}
