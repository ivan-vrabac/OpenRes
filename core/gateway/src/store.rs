//! Store proof for signing in (a port of systems/store_proof.py) and Play Integrity decoding/evaluation (systems/integrity.py):
//! only a copy from Google Play or the App Store may connect an account.
use super::Cfg;
use crate::identity::id;
use base64::{engine::general_purpose::{STANDARD, URL_SAFE_NO_PAD}, Engine};
use serde_json::{json, Value};
use sha2::{Digest, Sha256};
use std::collections::HashMap;
use std::time::Duration;

const APPLE_ROOT_G3_SHA256: &str = "63343abfb89a6a03ebb57e9b3f5fa7be7c4f5c756f3017b3a8c488c3653e9179";
const APPLE_ROOT_G3_PEM: &str = include_str!("../assets/apple_root_g3.crt");
const TEST_ENVIRONMENTS: [&str; 3] = ["Sandbox", "ProductionSandbox", "Xcode"];
pub const SCOPE: &str = "https://www.googleapis.com/auth/playintegrity";
const TOKEN_AGE_S: f64 = 300.0;

fn on(name: &str, default: &str) -> bool {
    std::env::var(name).unwrap_or_else(|_| default.to_string()).trim().eq_ignore_ascii_case("on")
}

fn enforcing() -> bool {
    !std::env::var("STORE_PROOF").unwrap_or_else(|_| "on".to_string()).trim().eq_ignore_ascii_case("off")
}

fn android_enforced() -> bool {
    enforcing() && on("STORE_PROOF_ANDROID", "off")
}

fn ios_enforced() -> bool {
    enforcing() && on("STORE_PROOF_IOS", "off")
}

fn testing_allowed() -> bool {
    std::env::var("STORE_PROOF_TESTING").map(|v| v == "1").unwrap_or(false)
}

pub fn package() -> String {
    std::env::var("INTEGRITY_PACKAGE").ok().filter(|v| !v.is_empty()).unwrap_or_else(|| "resources.vrabac.eu".to_string())
}

pub fn configured() -> bool {
    std::env::var("INTEGRITY_CREDENTIALS").map(|v| !v.is_empty()).unwrap_or(false)
}

fn now_f() -> f64 {
    std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_secs_f64()
}

pub fn token_urlsafe(n: usize) -> String {
    use rand::RngCore;
    let mut b = vec![0u8; n];
    rand::thread_rng().fill_bytes(&mut b);
    URL_SAFE_NO_PAD.encode(b)
}

/// Google's decoded verdict of a Play Integrity token (tokenPayloadExternal)
pub async fn decode(cfg: &Cfg, token: &str) -> Option<Value> {
    let b = crate::gauth::bearer(cfg, "INTEGRITY_CREDENTIALS", SCOPE).await;
    if b.is_empty() {
        return None;
    }
    let base = std::env::var("PLAY_INTEGRITY_URL").unwrap_or_else(|_| "https://playintegrity.googleapis.com".to_string());
    let r = cfg.client.post(format!("{}/v1/{}:decodeIntegrityToken", base, package())).header("Authorization", format!("Bearer {}", b))
        .json(&json!({"integrity_token": token})).timeout(Duration::from_secs(15)).send().await.ok()?;
    if !r.status().is_success() {
        return None;
    }
    r.json::<Value>().await.ok().map(|v| v["tokenPayloadExternal"].clone())
}

/// (what is wrong, the verdict worth keeping) of a decoded token
pub fn evaluate(payload: &Value, nonce: &str, now_ms: f64) -> (Vec<String>, Value) {
    let (req, app, device, account, env) = (&payload["requestDetails"], &payload["appIntegrity"], &payload["deviceIntegrity"], &payload["accountDetails"], &payload["environmentDetails"]);
    let labels: Vec<Value> = device["deviceRecognitionVerdict"].as_array().cloned().unwrap_or_default();
    let mut problems = vec![];
    if req["requestPackageName"].as_str() != Some(package().as_str()) {
        problems.push("wrong_package".to_string());
    }
    if req["requestHash"].as_str() != Some(nonce) {
        problems.push("wrong_nonce".to_string());
    }
    let ts = req["timestampMillis"].as_str().and_then(|s| s.parse::<f64>().ok()).or_else(|| req["timestampMillis"].as_f64()).unwrap_or(0.0);
    if (now_ms - ts).abs() > TOKEN_AGE_S * 1000.0 {
        problems.push("old_token".to_string());
    }
    if app["appRecognitionVerdict"] != "PLAY_RECOGNIZED" {
        problems.push("app_not_recognized".to_string());
    }
    if !labels.iter().any(|l| l == "MEETS_DEVICE_INTEGRITY") {
        problems.push("device_integrity".to_string());
    }
    if account["appLicensingVerdict"] != "LICENSED" {
        problems.push("not_licensed".to_string());
    }
    if env["playProtectVerdict"] == "HIGH_RISK" {
        problems.push("play_protect".to_string());
    }
    let verdict = json!({"app": app["appRecognitionVerdict"], "device": labels, "license": account["appLicensingVerdict"], "playProtect": env["playProtectVerdict"],
                         "accessRisk": env["appAccessRiskVerdict"], "activity": device["recentDeviceActivity"]["deviceActivityLevel"]});
    (problems, verdict)
}

/// a copy that was not bought, or is not our build, is shut out of the whole game
pub fn locks(verdict: &Value) -> bool {
    verdict["license"] == "UNLICENSED" || verdict["app"] == "UNRECOGNIZED_VERSION"
}

fn refuse(text: &str) -> Value {
    let key = match text {
        "Sign-in needs the OpenRes app from Google Play on a real device." => "sign_in_needs_play_device",
        "Sign-in needs the OpenRes app from the App Store." => "sign_in_needs_app_store",
        "Sign-in needs the OpenRes app from Google Play or the App Store." => "sign_in_needs_play_or_app_store",
        _ => "not_store_app",
    };
    json!({"err": 1, "code": "not_store_app", "key": key, "msg": text})
}

fn err(code: &str, msg: &str, key: &str) -> Value {
    json!({"err": 1, "code": code, "key": key, "msg": msg})
}

pub async fn proof_nonce(cfg: &Cfg) -> Value {
    let nonce = token_urlsafe(32);
    id(cfg, json!({"op": "nonce_new", "nonce": nonce, "now_f": now_f()})).await;
    json!({"err": 0, "nonce": nonce})
}

async fn check_play(cfg: &Cfg, token: &str, nonce: &str) -> Result<Value, Value> {
    let t = id(cfg, json!({"op": "nonce_take", "nonce": nonce, "now_f": now_f()})).await;
    if !t["ok"].as_bool().unwrap_or(false) {
        return Err(err("bad_nonce", "Try again", "try_again"));
    }
    if !configured() {
        return Err(err("store_unavailable", "Sign-in with Google is not available right now.", "sign_in_with_google_is_not_available_right_now"));
    }
    let Some(payload) = decode(cfg, token).await else {
        return Err(err("store_unavailable", "Could not check the app with Google Play. Try again later.", "could_not_check_the_app_with_google_play_try_again_later"));
    };
    let (problems, verdict) = evaluate(&payload, nonce, now_f() * 1000.0);
    if !problems.is_empty() {
        println!("store proof (android) refused: {}", problems.join(", "));
        return Err(refuse("Sign-in needs the OpenRes app from Google Play on a real device."));
    }
    Ok(verdict)
}

fn b64u(s: &str) -> Option<Vec<u8>> {
    URL_SAFE_NO_PAD.decode(s.trim_end_matches('=')).ok()
}

/// the leaf certificate's public key (an uncompressed point) of an Apple-signed chain that leads to the pinned Apple root
fn verify_chain(x5c: &[Value]) -> Option<Vec<u8>> {
    use x509_parser::prelude::*;
    let mut ders: Vec<Vec<u8>> = x5c.iter().map(|c| STANDARD.decode(c.as_str()?).ok()).collect::<Option<Vec<_>>>()?;
    // STORE_PROOF_ROOT_FILE: another root (and its fingerprint in STORE_PROOF_ROOT_SHA256), for tests only
    let root_text = std::env::var("STORE_PROOF_ROOT_FILE").ok().and_then(|p| std::fs::read_to_string(p).ok()).unwrap_or_else(|| APPLE_ROOT_G3_PEM.to_string());
    let pinned = std::env::var("STORE_PROOF_ROOT_SHA256").ok().filter(|_| std::env::var("STORE_PROOF_ROOT_FILE").is_ok()).unwrap_or_else(|| APPLE_ROOT_G3_SHA256.to_string());
    let (_, pem) = parse_x509_pem(root_text.as_bytes()).ok()?;
    let root_der = pem.contents.clone();
    if hex(&Sha256::digest(&root_der)) != pinned {
        return None;
    }
    if ders.last() == Some(&root_der) {
        ders.pop();
    }
    ders.push(root_der);
    let certs: Vec<X509Certificate> = ders.iter().map(|d| X509Certificate::from_der(d).ok().map(|c| c.1)).collect::<Option<Vec<_>>>()?;
    for pair in certs.windows(2) {
        let (child, parent) = (&pair[0], &pair[1]);
        if !child.validity().is_valid() {
            return None;
        }
        child.verify_signature(Some(parent.public_key())).ok()?;
    }
    Some(certs.first()?.public_key().subject_public_key.data.to_vec())
}

fn hex(b: &[u8]) -> String {
    b.iter().map(|x| format!("{:02x}", x)).collect()
}

/// the signed AppTransaction claims, or None
pub fn verify_app_transaction(jws: &str) -> Option<Value> {
    let parts: Vec<&str> = jws.split('.').collect();
    if parts.len() != 3 {
        return None;
    }
    let header: Value = serde_json::from_slice(&b64u(parts[0])?).ok()?;
    if header["alg"] != "ES256" {
        return None;
    }
    let point = verify_chain(header["x5c"].as_array().filter(|a| !a.is_empty())?)?;
    let sig = b64u(parts[2])?;
    if sig.len() != 64 {
        return None;
    }
    ring::signature::UnparsedPublicKey::new(&ring::signature::ECDSA_P256_SHA256_FIXED, &point).verify(format!("{}.{}", parts[0], parts[1]).as_bytes(), &sig).ok()?;
    serde_json::from_slice(&b64u(parts[1])?).ok()
}

fn check_apple(jws: &str) -> Result<Value, Value> {
    let bad = || refuse("Sign-in needs the OpenRes app from the App Store.");
    let Some(claims) = verify_app_transaction(jws) else {
        println!("store proof (ios) rejected");
        return Err(bad());
    };
    let env = claims["environment"].as_str().or_else(|| claims["receiptType"].as_str()).unwrap_or("").to_string();
    let bundles: Vec<String> = {
        let v = std::env::var("APPLE_BUNDLE_IDS").unwrap_or_default();
        let v = if v.trim().is_empty() { "resources.vrabac.eu".to_string() } else { v };
        v.split(',').map(|x| x.trim().to_string()).filter(|x| !x.is_empty()).collect()
    };
    if !claims["bundleId"].as_str().map(|b| bundles.iter().any(|x| x == b)).unwrap_or(false) {
        println!("store proof (ios) bundle {} refused", claims["bundleId"]);
        return Err(bad());
    }
    if env != "Production" && !(TEST_ENVIRONMENTS.contains(&env.as_str()) && testing_allowed()) {
        println!("store proof (ios) environment {:?} refused", env);
        return Err(bad());
    }
    println!("store proof (ios) accepted: environment {:?}", env);
    Ok(json!({"environment": env, "bundleId": claims["bundleId"], "appVersion": claims["applicationVersion"]}))
}

/// (platform, verdict) of the proof sent with a sign-in, or the error answer
pub async fn check(cfg: &Cfg, f: &HashMap<String, String>, ios_only: bool) -> Result<(String, Value), Value> {
    let get = |k: &str| f.get(k).map(|v| v.trim().to_string()).unwrap_or_default();
    let (platform, proof) = (get("proof_platform"), get("proof"));
    if ios_only && ios_enforced() && platform != "ios" {
        println!("store proof (ios) refused: Apple sign-in without an iPhone proof (platform {:?})", platform);
        return Err(refuse("Sign-in needs the OpenRes app from the App Store."));
    }
    if platform == "android" {
        if !android_enforced() {
            return Ok((platform, json!({"verified": false, "note": "Android proof not enforced yet"})));
        }
        if proof.is_empty() {
            return Err(refuse("Sign-in needs the OpenRes app from Google Play on a real device."));
        }
        return check_play(cfg, &proof, &get("proof_nonce")).await.map(|v| (platform, v));
    }
    if platform == "ios" {
        if !ios_enforced() {
            return Ok((platform, json!({"verified": false, "note": "iOS proof not enforced yet"})));
        }
        if proof.is_empty() {
            println!("store proof (ios) refused: the app sent no proof; reason from the app: {:?}", get("proof_error").chars().take(300).collect::<String>());
            return Err(refuse("Sign-in needs the OpenRes app from the App Store."));
        }
        return check_apple(&proof).map(|v| (platform, v));
    }
    if android_enforced() {
        println!("store proof refused: the app sent no proof and no platform");
        return Err(refuse("Sign-in needs the OpenRes app from Google Play or the App Store."));
    }
    Ok(("off".to_string(), json!({})))
}
