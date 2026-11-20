//! A bearer token for a Google API from a service account file (a JWT signed with its key, swapped at the token URL), cached until it runs out.
use super::Cfg;
use serde_json::{json, Value};
use std::collections::HashMap;
use std::sync::OnceLock;
use std::time::{Duration, Instant};

fn cache() -> &'static tokio::sync::Mutex<HashMap<String, (String, Instant)>> {
    static C: OnceLock<tokio::sync::Mutex<HashMap<String, (String, Instant)>>> = OnceLock::new();
    C.get_or_init(|| tokio::sync::Mutex::new(HashMap::new()))
}

/// `path_env` names the environment variable with the service account file; empty answer: not configured or not obtainable
pub async fn bearer(cfg: &Cfg, path_env: &str, scope: &str) -> String {
    let Some(path) = std::env::var(path_env).ok().filter(|p| !p.is_empty()) else { return String::new() };
    let ck = format!("{}|{}", path, scope);
    let mut c = cache().lock().await;
    if let Some((t, until)) = c.get(&ck) {
        if *until > Instant::now() {
            return t.clone();
        }
    }
    let Ok(raw) = std::fs::read_to_string(&path) else { return String::new() };
    let Ok(sa) = serde_json::from_str::<Value>(&raw) else { return String::new() };
    let uri = std::env::var("FCM_TOKEN_URL").unwrap_or_else(|_| sa["token_uri"].as_str().unwrap_or("https://oauth2.googleapis.com/token").to_string());
    let now = super::now_s();
    let claims = json!({"iss": sa["client_email"], "scope": scope, "aud": uri, "iat": now, "exp": now + 3600});
    let Ok(key) = jsonwebtoken::EncodingKey::from_rsa_pem(sa["private_key"].as_str().unwrap_or("").as_bytes()) else { return String::new() };
    let Ok(jwt) = jsonwebtoken::encode(&jsonwebtoken::Header::new(jsonwebtoken::Algorithm::RS256), &claims, &key) else { return String::new() };
    let form = format!("grant_type={}&assertion={}", crate::orch::enc("urn:ietf:params:oauth:grant-type:jwt-bearer"), crate::orch::enc(&jwt));
    let Ok(r) = cfg.client.post(&uri).header("content-type", "application/x-www-form-urlencoded").body(form).timeout(Duration::from_secs(10)).send().await else { return String::new() };
    let Ok(v) = r.json::<Value>().await else { return String::new() };
    let tok = v["access_token"].as_str().unwrap_or("").to_string();
    if !tok.is_empty() {
        c.insert(ck, (tok.clone(), Instant::now() + Duration::from_secs(v["expires_in"].as_u64().unwrap_or(3600).saturating_sub(120))));
    }
    tok
}
