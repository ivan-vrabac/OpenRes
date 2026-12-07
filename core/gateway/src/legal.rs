//! The terms and the privacy policy, and the contact form (a port of systems/legal.py).
use super::Cfg;
use crate::identity::id;
use serde_json::{json, Value};
use std::collections::HashMap;
use std::sync::Mutex;
use std::time::{Duration, Instant};

pub const LEGAL_VERSION: &str = "2026-12-07";

fn values() -> Value {
    let env = |k: &str, d: &str| std::env::var(k).ok().filter(|v| !v.is_empty()).unwrap_or_else(|| d.to_string());
    json!({
        "version": LEGAL_VERSION,
        "operator": env("LEGAL_OPERATOR", "the operator of this game server"),
        "contact": env("LEGAL_CONTACT", "Questions, data requests (access, correction, deletion, objection) and complaints: use the contact form at https://resources.vrabac.eu/contact.html. We answer within 30 days."),
    })
}

fn fill(text: &str) -> String {
    let v = values();
    text.replace("\r\n", "\n").replace("{version}", v["version"].as_str().unwrap()).replace("{operator}", v["operator"].as_str().unwrap()).replace("{contact}", v["contact"].as_str().unwrap())
}

pub fn legal() -> Value {
    json!({"err": 0, "version": LEGAL_VERSION, "terms": fill(include_str!("../assets/legal/terms.md")), "privacy": fill(include_str!("../assets/legal/privacy.md")), "values": values()})
}

/// site-wide: 10 messages, then one more every 30 minutes
fn bucket() -> &'static Mutex<(f64, Instant)> {
    static B: std::sync::OnceLock<Mutex<(f64, Instant)>> = std::sync::OnceLock::new();
    B.get_or_init(|| Mutex::new((10.0, Instant::now())))
}

fn allow() -> bool {
    let mut b = bucket().lock().unwrap();
    let tokens = (b.0 + b.1.elapsed().as_secs_f64() / 1800.0).min(10.0);
    if tokens < 1.0 {
        *b = (tokens, Instant::now());
        return false;
    }
    *b = (tokens - 1.0, Instant::now());
    true
}

async fn turnstile_ok(cfg: &Cfg, token: &str) -> bool {
    let secret = std::env::var("TURNSTILE_SECRET").unwrap_or_default();
    if secret.is_empty() {
        return true;
    }
    if token.is_empty() {
        return false;
    }
    let url = std::env::var("TURNSTILE_URL").unwrap_or_else(|_| "https://challenges.cloudflare.com/turnstile/v0/siteverify".to_string());
    let form = format!("secret={}&response={}", crate::orch::enc(&secret), crate::orch::enc(token));
    match cfg.client.post(url).header("content-type", "application/x-www-form-urlencoded").body(form).timeout(Duration::from_secs(10)).send().await {
        Ok(r) => r.json::<Value>().await.map(|v| v["success"] == true).unwrap_or(false),
        Err(_) => false,
    }
}

pub async fn contact(cfg: &Cfg, f: &HashMap<String, String>) -> Value {
    let get = |k: &str| f.get(k).cloned().unwrap_or_default();
    if !get("website").trim().is_empty() {
        return json!({"err": 0}); // a robot: it thinks it worked
    }
    let message = get("message").trim().to_string();
    let n = message.chars().count();
    if n < 10 {
        return json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Please write a little more (at least 10 characters)"});
    }
    if n > 5000 {
        return json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Please keep it under 5 000 characters"});
    }
    if !turnstile_ok(cfg, &get("turnstile")).await {
        return json!({"err": 1, "code": "bad_token", "key": "bad_token", "msg": "Please confirm you are not a robot and try again"});
    }
    if !allow() {
        return json!({"err": 1, "code": "rate_limited", "key": "rate_limited", "msg": "Too many messages, please try again later"});
    }
    let topic = { let t = get("topic"); if t.trim().is_empty() { "other".to_string() } else { t } };
    id(cfg, json!({"op": "contact", "topic": topic, "message": message, "reply_to": get("reply_to"), "company": get("company")})).await
}
