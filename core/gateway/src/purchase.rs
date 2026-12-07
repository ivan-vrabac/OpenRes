//! The full game unlock (owner 2026-12-07): the one-time store purchase "full_game" (2.99 EUR) unlocks 5,000 hexes; free accounts hold
//! 100 hexes per Campus level up to 500 (module unlock.rs). This file checks a purchase with the store's own signature and records it:
//!   iPhone: the StoreKit 2 transaction (a JWS signed by Apple, the same chain check as the AppTransaction of the store proof)
//!   Android: the purchase data signed with the app's Google Play licence key (PLAY_LICENSE_KEY in gateway.env, Base64 from the Play
//!            Console, Monetization setup). Without the key Android purchases can not be checked and are refused.
//! One transaction unlocks one account (identity table purchases). A refund ends the unlock; an account that then holds more hexes than
//! the free limit is banned (owner rule). Apple sends refunds to /api/v1/store/apple (App Store Server Notifications V2); Google refunds
//! are read every 10 minutes from the Voided Purchases API (the service account of INTEGRITY_CREDENTIALS needs access to the app in the
//! Play Console, Users and permissions: view financial data). The moderator action "refund" stays as a fallback.
use super::{answer, form_h, hid_from_sid, Cfg};
use crate::identity::id;
use crate::orch::{call, shard_db};
use axum::{body::Bytes, extract::State, http::HeaderMap, response::Response};
use base64::{engine::general_purpose::STANDARD, Engine};
use serde_json::{json, Value};
use std::sync::Arc;

pub const PRODUCT: &str = "full_game";

fn err(code: &str, msg: &str) -> Value {
    json!({"err": 1, "code": code, "key": code, "msg": msg})
}

fn testing_allowed() -> bool {
    std::env::var("STORE_PROOF_TESTING").map(|v| v == "1").unwrap_or(false)
}

/// (transaction id, platform) of a valid Apple transaction of the full game
fn check_apple(jws: &str) -> Result<String, Value> {
    let bad = || err("purchase_invalid", "The purchase could not be checked.");
    let c = crate::store::verify_app_transaction(jws).ok_or_else(bad)?;
    let bundle = std::env::var("APPLE_BUNDLE_IDS").ok().filter(|v| !v.trim().is_empty()).unwrap_or_else(|| "resources.vrabac.eu".to_string());
    if !c["bundleId"].as_str().map(|b| bundle.split(',').any(|x| x.trim() == b)).unwrap_or(false) || c["productId"] != PRODUCT {
        println!("purchase (ios) refused: bundle {} product {}", c["bundleId"], c["productId"]);
        return Err(bad());
    }
    // Apple's App Review buys with sandbox accounts in the release build, so sandbox purchases are accepted (only test accounts made in
    // App Store Connect can make them; sign-ins from TestFlight copies stay refused unless STORE_PROOF_TESTING=1). Xcode stays testing only.
    let env = c["environment"].as_str().unwrap_or("");
    if env != "Production" && env != "Sandbox" && !testing_allowed() {
        println!("purchase (ios) refused: environment {:?}", env);
        return Err(bad());
    }
    if !c["revocationDate"].is_null() {
        return Err(err("purchase_refunded", "This purchase was refunded."));
    }
    let txn = c["originalTransactionId"].as_str().or_else(|| c["transactionId"].as_str()).unwrap_or("").to_string();
    if txn.is_empty() {
        return Err(bad());
    }
    Ok(format!("ios:{}", txn))
}

/// the purchase data of Google Play, checked with the licence key (RSA, SHA-1 as Google signs it)
fn check_android(data: &str, signature: &str) -> Result<String, Value> {
    let bad = || err("purchase_invalid", "The purchase could not be checked.");
    let key = std::env::var("PLAY_LICENSE_KEY").unwrap_or_default();
    if key.trim().is_empty() {
        return Err(err("purchase_unavailable", "Purchases can not be checked right now. Try again later."));
    }
    let der = STANDARD.decode(key.trim()).map_err(|_| bad())?;
    use x509_parser::prelude::FromDer;
    let (_, spki) = x509_parser::x509::SubjectPublicKeyInfo::from_der(&der).map_err(|_| bad())?;
    let sig = STANDARD.decode(signature.trim()).map_err(|_| bad())?;
    ring::signature::UnparsedPublicKey::new(&ring::signature::RSA_PKCS1_2048_8192_SHA1_FOR_LEGACY_USE_ONLY, spki.subject_public_key.data.as_ref())
        .verify(data.as_bytes(), &sig)
        .map_err(|_| {
            println!("purchase (android) refused: bad signature");
            bad()
        })?;
    let d: Value = serde_json::from_str(data).map_err(|_| bad())?;
    if d["packageName"].as_str() != Some(crate::store::package().as_str()) || d["productId"] != PRODUCT {
        println!("purchase (android) refused: package {} product {}", d["packageName"], d["productId"]);
        return Err(bad());
    }
    // 0 purchased, 1 cancelled, 2 pending (paid later in a shop: unlocks when it is paid)
    match d["purchaseState"].as_i64().unwrap_or(0) {
        0 => {}
        2 => return Err(err("purchase_pending", "The payment is not finished yet.")),
        _ => return Err(bad()),
    }
    let token = d["purchaseToken"].as_str().unwrap_or("").to_string();
    if token.is_empty() {
        return Err(bad());
    }
    Ok(format!("android:{}", token))
}

async fn unlock(cfg: &Cfg, hid: &str, platform: &str, txn: &str) -> Value {
    let b = id(cfg, json!({"op": "purchase_bind", "hid": hid, "txn": txn, "platform": platform})).await;
    if b["err"].as_i64().unwrap_or(1) != 0 {
        return if b.get("code").is_some() { b } else { err("upstream", "Try again later.") };
    }
    let r = call(cfg, &shard_db(cfg, hid), "unlock_set", true, &[("hid", hid.to_string()), ("source", platform.to_string()), ("txn", txn.to_string())], None).await;
    match r {
        Some(v) if v["err"].as_i64() == Some(0) => {
            println!("purchase: {} unlocked ({})", hid, platform);
            json!({"err": 0, "unlocked": true, "maxHexes": v["cap"]})
        }
        _ => err("upstream", "Try again later."),
    }
}

/// POST /api/v3/purchase/verify: sid, platform (ios or android), proof (iOS: the transaction JWS; Android: the purchase data), signature (Android)
pub async fn verify(State(cfg): State<Arc<Cfg>>, h: HeaderMap, body: Bytes) -> Response {
    let f = form_h(&body, &h);
    let Some(hid) = f.get("sid").and_then(|s| hid_from_sid(&cfg, s)) else {
        return answer(&cfg, r#"{"err":1,"code":"auth","msg":"Please sign in again."}"#);
    };
    let get = |k: &str| f.get(k).map(|v| v.trim().to_string()).unwrap_or_default();
    let platform = get("platform");
    let checked = match platform.as_str() {
        "ios" => check_apple(&get("proof")),
        "android" => check_android(&get("proof"), &get("signature")),
        _ => Err(err("bad_input", "Unknown platform")),
    };
    let out = match checked {
        Ok(txn) => unlock(&cfg, &hid, &platform, &txn).await,
        Err(e) => e,
    };
    answer(&cfg, &out.to_string())
}

/// a refund: the unlock ends; above the free limit the account is banned. txn empty = the account's purchase (moderator action)
pub async fn refund(cfg: &Cfg, hid: &str, txn: &str) -> Value {
    let r = id(cfg, json!({"op": "purchase_refund", "hid": hid, "txn": txn})).await;
    if r["err"].as_i64() != Some(0) {
        return r;
    }
    if r["already"].as_bool().unwrap_or(false) && !txn.is_empty() {
        return json!({"err": 0, "already": true});
    }
    let (hid, txn) = (r["hid"].as_str().unwrap_or("").to_string(), r["txn"].as_str().unwrap_or("").to_string());
    let v = call(cfg, &shard_db(cfg, &hid), "unlock_revoke", true, &[("hid", hid.clone()), ("txn", txn.clone())], None).await.unwrap_or(Value::Null);
    let over = v["over"].as_bool().unwrap_or(false);
    if over {
        let reason = format!("The full game purchase was refunded and the company is above the free game (hexes {} of {} allowed, Campus level {} of 5).", v["hexes"], v["freeLimit"], v["campusLevel"]);
        id(cfg, json!({"op": "mod_act", "action": "ban", "target": hid, "hours": "", "reason": reason})).await;
    }
    println!("purchase: refund of {} for {} (over the free limit: {})", txn, hid, over);
    json!({"err": 0, "hid": hid, "revoked": v["err"].as_i64() == Some(0), "hexes": v["hexes"], "freeLimit": v["freeLimit"], "banned": over})
}

/// POST /api/v1/store/apple: App Store Server Notifications V2 ({"signedPayload": JWS}); REFUND and REVOKE end the unlock
pub async fn apple_notify(State(cfg): State<Arc<Cfg>>, body: Bytes) -> Response {
    let ok = || answer(&cfg, r#"{"err":0}"#);
    let Ok(b) = serde_json::from_slice::<Value>(&body) else { return ok() };
    let Some(p) = b["signedPayload"].as_str().and_then(crate::store::verify_app_transaction) else {
        println!("apple notification: bad signature");
        return ok();
    };
    let kind = p["notificationType"].as_str().unwrap_or("").to_string();
    if kind != "REFUND" && kind != "REVOKE" {
        return ok();
    }
    let Some(t) = p["data"]["signedTransactionInfo"].as_str().and_then(crate::store::verify_app_transaction) else { return ok() };
    if t["productId"] != PRODUCT {
        return ok();
    }
    let txn = t["originalTransactionId"].as_str().or_else(|| t["transactionId"].as_str()).unwrap_or("");
    if !txn.is_empty() {
        refund(&cfg, "", &format!("ios:{}", txn)).await;
    }
    ok()
}

const PUBLISHER_SCOPE: &str = "https://www.googleapis.com/auth/androidpublisher";

/// Google Play refunds (and chargebacks): every 10 minutes the voided purchases of the last 30 days; each one ends its unlock once
pub fn start_voided_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        tokio::time::sleep(std::time::Duration::from_secs(90)).await;
        let mut warned = false;
        let mut seen_ok = false;
        loop {
            let b = crate::gauth::bearer(&cfg, "INTEGRITY_CREDENTIALS", PUBLISHER_SCOPE).await;
            if !b.is_empty() {
                let start = (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_millis() as u64).saturating_sub(29 * 86_400_000);
                let mut token = String::new();
                loop {
                    let mut url = format!("https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{}/purchases/voidedpurchases?startTime={}&type=0&maxResults=1000", crate::store::package(), start);
                    if !token.is_empty() {
                        url.push_str(&format!("&token={}", token));
                    }
                    let r = cfg.client.get(&url).header("Authorization", format!("Bearer {}", b)).timeout(std::time::Duration::from_secs(30)).send().await;
                    let Ok(r) = r else { break };
                    if !r.status().is_success() {
                        if !warned {
                            println!("voided purchases: HTTP {} (does the service account have access to the app in the Play Console?)", r.status());
                            warned = true;
                        }
                        break;
                    }
                    warned = false;
                    let v: Value = r.json().await.unwrap_or(Value::Null);
                    if !seen_ok {
                        // once per start: Google lets the service account read the voided purchases
                        println!("voided purchases: access ok ({} in the last 29 days on this page)", v["voidedPurchases"].as_array().map(|a| a.len()).unwrap_or(0));
                        seen_ok = true;
                    }
                    for p in v["voidedPurchases"].as_array().cloned().unwrap_or_default() {
                        if let Some(t) = p["purchaseToken"].as_str() {
                            let out = refund(&cfg, "", &format!("android:{}", t)).await;
                            if out["err"].as_i64() == Some(0) && !out["already"].as_bool().unwrap_or(false) {
                                println!("voided purchases: refund of {} applied", p["orderId"]);
                            }
                        }
                    }
                    match v["tokenPagination"]["nextPageToken"].as_str() {
                        Some(n) if !n.is_empty() => token = n.to_string(),
                        _ => break,
                    }
                }
            }
            tokio::time::sleep(std::time::Duration::from_secs(600)).await;
        }
    });
}
