//! Apple App Attest (a port of systems/app_attest.py): the iPhone proves with a device key that a sign-in and its requests come from a genuine copy
//! of the app. The keys live in the identity database; the checks of a request are done here against a cached copy of the company's keys.
use super::{answer, form_h, Cfg};
use crate::identity::{authed, id};
use axum::{body::Bytes, extract::{OriginalUri, State}, http::{HeaderMap, Method}, response::Response};
use base64::{engine::general_purpose::{STANDARD, URL_SAFE_NO_PAD}, Engine};
use ciborium::Value as Cbor;
use serde_json::{json, Value};
use sha2::{Digest, Sha256};
use std::collections::{HashMap, HashSet};
use std::sync::{Arc, Mutex, OnceLock};
use std::time::{Duration, Instant};

const ROOT_PEM: &str = include_str!("../assets/apple_attest_root.crt");
const NONCE_OID: &str = "1.2.840.113635.100.8.2";
const WINDOW: i64 = 100;
type Keys = Vec<(String, Vec<u8>, i64)>;

fn now_f() -> f64 {
    std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_secs_f64()
}

fn hex(b: &[u8]) -> String {
    b.iter().map(|x| format!("{:02x}", x)).collect()
}

fn unhex(s: &str) -> Vec<u8> {
    (0..s.len() / 2).filter_map(|i| u8::from_str_radix(&s[2 * i..2 * i + 2], 16).ok()).collect()
}

fn app_id() -> String {
    std::env::var("APP_ATTEST_APP_ID").unwrap_or_default().trim().to_string()
}

fn enforce() -> bool {
    std::env::var("APP_ATTEST_ENFORCE").unwrap_or_else(|_| "off".to_string()).trim().eq_ignore_ascii_case("on")
}

fn b64u(s: &str) -> Option<Vec<u8>> {
    URL_SAFE_NO_PAD.decode(s.trim().trim_end_matches('=')).ok()
}

fn cbor_loads(data: &[u8]) -> Option<Cbor> {
    let mut cur = std::io::Cursor::new(data);
    let v: Cbor = ciborium::de::from_reader(&mut cur).ok()?;
    if cur.position() as usize != data.len() {
        return None;
    }
    Some(v)
}

fn map_get<'a>(v: &'a Cbor, k: &str) -> Option<&'a Cbor> {
    match v {
        Cbor::Map(m) => m.iter().find(|(a, _)| a.as_text() == Some(k)).map(|(_, b)| b),
        _ => None,
    }
}

/// the device key's public point of a good attestation (a short reason when a check fails)
pub fn verify_attestation(att: &[u8], challenge: &[u8], key_id: &str, app_id: &str, production: bool) -> Result<Vec<u8>, &'static str> {
    use x509_parser::prelude::*;
    let doc = cbor_loads(att).ok_or("cbor")?;
    if map_get(&doc, "fmt").and_then(|v| v.as_text()) != Some("apple-appattest") {
        return Err("format");
    }
    let stmt = map_get(&doc, "attStmt").ok_or("statement")?;
    let auth = map_get(&doc, "authData").and_then(|v| v.as_bytes()).ok_or("statement")?.clone();
    let chain: Vec<Vec<u8>> = match map_get(stmt, "x5c") {
        Some(Cbor::Array(a)) if a.len() == 2 => a.iter().filter_map(|c| c.as_bytes().cloned()).collect(),
        _ => return Err("statement"),
    };
    if chain.len() != 2 {
        return Err("statement");
    }
    // APP_ATTEST_ROOT_FILE: another root, for tests only
    let root_text = std::env::var("APP_ATTEST_ROOT_FILE").ok().and_then(|p| std::fs::read_to_string(p).ok()).unwrap_or_else(|| ROOT_PEM.to_string());
    let (_, root_pem) = parse_x509_pem(root_text.as_bytes()).map_err(|_| "root")?;
    let root = root_pem.parse_x509().map_err(|_| "root")?;
    let leaf = X509Certificate::from_der(&chain[0]).map_err(|_| "chain")?.1;
    let inter = X509Certificate::from_der(&chain[1]).map_err(|_| "chain")?.1;
    if leaf.verify_signature(Some(inter.public_key())).is_err() || inter.verify_signature(Some(root.public_key())).is_err() {
        return Err("chain");
    }
    let ext = leaf.extensions().iter().find(|e| e.oid.to_id_string() == NONCE_OID).ok_or("nonce")?;
    if ext.value.len() < 32 {
        return Err("nonce");
    }
    let client_hash = Sha256::digest(challenge);
    let want = Sha256::digest([auth.as_slice(), client_hash.as_slice()].concat());
    if ext.value[ext.value.len() - 32..] != want[..] {
        return Err("nonce");
    }
    let point = leaf.public_key().subject_public_key.data.to_vec();
    let kid = b64u(key_id).ok_or("key id")?;
    if Sha256::digest(&point)[..] != kid[..] {
        return Err("key id");
    }
    if auth.len() < 55 || auth[..32] != Sha256::digest(app_id.as_bytes())[..] {
        return Err("app id");
    }
    if u32::from_be_bytes([auth[33], auth[34], auth[35], auth[36]]) != 0 {
        return Err("counter");
    }
    let want_aaguid: Vec<u8> = if production { [b"appattest".as_slice(), &[0u8; 7]].concat() } else { b"appattestdevelop".to_vec() };
    if auth[37..53] != want_aaguid[..] {
        return Err("environment");
    }
    let cred_len = u16::from_be_bytes([auth[53], auth[54]]) as usize;
    if auth.len() < 55 + cred_len || auth[55..55 + cred_len] != kid[..] {
        return Err("credential");
    }
    Ok(point)
}

/// the new counter of a good assertion (the device key signed the request data), or a reason
pub fn verify_assertion(assertion: &[u8], client_data: &[u8], point: &[u8], app_id: &str) -> Result<i64, &'static str> {
    let doc = cbor_loads(assertion).ok_or("assertion")?;
    let sig = map_get(&doc, "signature").and_then(|v| v.as_bytes()).ok_or("assertion")?;
    let auth = map_get(&doc, "authenticatorData").and_then(|v| v.as_bytes()).ok_or("assertion")?;
    if auth.len() < 37 {
        return Err("assertion");
    }
    if auth[..32] != Sha256::digest(app_id.as_bytes())[..] {
        return Err("app id");
    }
    let counter = u32::from_be_bytes([auth[33], auth[34], auth[35], auth[36]]) as i64;
    let nonce = Sha256::digest([auth.as_slice(), Sha256::digest(client_data).as_slice()].concat());
    ring::signature::UnparsedPublicKey::new(&ring::signature::ECDSA_P256_SHA256_ASN1, point).verify(&nonce, sig).map_err(|_| "signature")?;
    Ok(counter)
}

/// what the phone signs for a request: the path and the request's fields in a fixed order
pub fn request_data(path: &str, f: &HashMap<String, String>) -> Vec<u8> {
    let mut keys: Vec<&String> = f.keys().filter(|k| !matches!(k.as_str(), "assertion" | "assertion_key" | "assertion_digest") && !k.starts_with("__")).collect();
    keys.sort();
    format!("{}\n{}", path, keys.iter().map(|k| format!("{}={}", k, f[*k])).collect::<Vec<_>>().join("&")).into_bytes()
}

// ---- the company's keys (cached a minute) and the counters -----------------------------------------------------------------------------------

struct KeyCache {
    at: Instant,
    keys: Keys,
    reviewer: bool,
}

fn key_cache() -> &'static Mutex<HashMap<String, KeyCache>> {
    static C: OnceLock<Mutex<HashMap<String, KeyCache>>> = OnceLock::new();
    C.get_or_init(|| Mutex::new(HashMap::new()))
}

fn seen() -> &'static Mutex<HashMap<String, (i64, HashSet<i64>)>> {
    static S: OnceLock<Mutex<HashMap<String, (i64, HashSet<i64>)>>> = OnceLock::new();
    S.get_or_init(|| Mutex::new(HashMap::new()))
}

fn dirty() -> &'static Mutex<HashMap<String, i64>> {
    static D: OnceLock<Mutex<HashMap<String, i64>>> = OnceLock::new();
    D.get_or_init(|| Mutex::new(HashMap::new()))
}

async fn keys_of(cfg: &Cfg, hid: &str) -> (Keys, bool) {
    if let Some(c) = key_cache().lock().unwrap().get(hid) {
        if c.at.elapsed() < Duration::from_secs(60) {
            return (c.keys.clone(), c.reviewer);
        }
    }
    let r = id(cfg, json!({"op": "attest_keys", "hid": hid})).await;
    if r["err"].as_i64().unwrap_or(1) != 0 {
        return (vec![], false);
    }
    let keys: Keys = r["keys"].as_array().cloned().unwrap_or_default().iter()
        .map(|k| (k["key_id"].as_str().unwrap_or("").to_string(), unhex(k["point"].as_str().unwrap_or("")), k["counter"].as_i64().unwrap_or(0))).collect();
    let reviewer = r["reviewer"].as_bool().unwrap_or(false);
    key_cache().lock().unwrap().insert(hid.to_string(), KeyCache { at: Instant::now(), keys: keys.clone(), reviewer });
    (keys, reviewer)
}

/// a counter is accepted once, and only when it is recent (within WINDOW of the newest)
fn accept_counter(key_id: &str, persisted: i64, counter: i64) -> bool {
    let mut s = seen().lock().unwrap();
    let e = s.entry(key_id.to_string()).or_insert((persisted, HashSet::new()));
    if e.0 < persisted {
        e.0 = persisted;
    }
    if counter <= e.0 - WINDOW || e.1.contains(&counter) {
        return false;
    }
    e.1.insert(counter);
    if counter > e.0 {
        e.0 = counter;
        dirty().lock().unwrap().insert(key_id.to_string(), counter);
    }
    let floor = e.0 - WINDOW;
    e.1.retain(|c| *c > floor);
    true
}

/// the request carries a valid signature of one of the company's device keys (and its counter goes up)
pub async fn check_request(cfg: &Cfg, hid: &str, path: &str, f: &HashMap<String, String>) -> bool {
    let key_id = f.get("assertion_key").cloned().unwrap_or_default();
    let (keys, _) = keys_of(cfg, hid).await;
    let Some((_, point, counter)) = keys.into_iter().find(|k| k.0 == key_id) else {
        println!("appattest: no such device key for this company");
        return false;
    };
    let data = request_data(path, f);
    let Some(assertion) = STANDARD.decode(f.get("assertion").map(|a| a.as_str()).unwrap_or("")).ok() else { return false };
    match verify_assertion(&assertion, &data, &point, &app_id()) {
        Ok(new_counter) => accept_counter(&key_id, counter, new_counter),
        Err(e) => {
            println!("appattest: refused: {} (counter {}) {}", e, counter, path);
            false
        }
    }
}

/// a company with an attested iPhone key that sends a game request without a signature: its session alone is not enough
pub async fn unsigned_refused(cfg: &Cfg, hid: &str, path: &str, f: &HashMap<String, String>) -> bool {
    if ["/api/v1/auth/", "/api/v1/appattest/", "/api/v1/legal", "/api/v1/contact"].iter().any(|p| path.starts_with(p)) || f.contains_key("assertion") {
        return false;
    }
    let (keys, reviewer) = keys_of(cfg, hid).await;
    !reviewer && !keys.is_empty()
}

/// the refusal a request gets under the iPhone checks (None: go on)
pub async fn guard(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> Option<String> {
    let path = f.get("__path").cloned().unwrap_or_default();
    if path.is_empty() {
        return None;
    }
    let refuse = || Some(json!({"err": 1, "code": "assertion", "key": "please_sign_in_again", "msg": "Please sign in again."}).to_string());
    if enforce() && unsigned_refused(cfg, hid, &path, f).await {
        return refuse();
    }
    if f.contains_key("assertion") && !check_request(cfg, hid, &path, f).await && enforce() {
        return Some(json!({"err": 1, "code": "assertion", "key": "app_attest_failed", "msg": "This copy of the app could not be verified."}).to_string());
    }
    None
}

/// the counters go to the identity database every half minute
pub fn start_counter_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        loop {
            tokio::time::sleep(Duration::from_secs(30)).await;
            let batch: Vec<(String, i64)> = dirty().lock().unwrap().drain().collect();
            if !batch.is_empty() {
                let updates: Vec<Value> = batch.iter().map(|(k, c)| json!({"key_id": k, "counter": c})).collect();
                let _ = id(&cfg, json!({"op": "attest_counters", "updates": updates})).await;
            }
        }
    });
}

pub async fn endpoint(State(cfg): State<Arc<Cfg>>, OriginalUri(uri): OriginalUri, _m: Method, h: HeaderMap, body: Bytes) -> Response {
    let f = form_h(&body, &h);
    if uri.path().ends_with("/challenge") {
        let c = crate::store::token_urlsafe(32);
        let r = id(&cfg, json!({"op": "attest_challenge", "challenge": c, "now_f": now_f()})).await;
        let _ = r;
        return answer(&cfg, &json!({"err": 0, "challenge": c}).to_string());
    }
    let hid = match authed(&cfg, &f, "appattest_attest", true).await {
        Ok(h) => h,
        Err(r) => return r,
    };
    let app = app_id();
    let out: Value = if app.is_empty() {
        json!({"err": 1, "code": "app_attest_off", "key": "app_attest_off", "msg": "App Attest is not set up on this server."})
    } else {
        let c = f.get("challenge").map(|c| c.trim().to_string()).unwrap_or_default();
        let t = id(&cfg, json!({"op": "attest_take", "challenge": c, "now_f": now_f()})).await;
        match (t["ok"].as_bool().unwrap_or(false), b64u(&c)) {
            (true, Some(challenge)) => {
                let key_id = f.get("key_id").map(|k| k.trim().to_string()).unwrap_or_default();
                let production = !std::env::var("APP_ATTEST_PRODUCTION").unwrap_or_else(|_| "on".to_string()).trim().eq_ignore_ascii_case("off");
                let att = STANDARD.decode(f.get("attestation").map(|a| a.trim()).unwrap_or("")).ok();
                match att.map(|a| verify_attestation(&a, &challenge, &key_id, &app, production)) {
                    Some(Ok(point)) => {
                        id(&cfg, json!({"op": "attest_store", "hid": hid, "key_id": key_id, "point": hex(&point)})).await;
                        key_cache().lock().unwrap().remove(&hid);
                        json!({"err": 0})
                    }
                    _ => json!({"err": 1, "code": "attest_failed", "key": "app_attest_failed", "msg": "This copy of the app could not be verified."}),
                }
            }
            _ => json!({"err": 1, "code": "bad_challenge", "key": "try_again", "msg": "Try again"}),
        }
    };
    answer(&cfg, &out.to_string())
}
