//! Push notifications and the phone's long poll (a port of main.py's FCM helper and notify.py's poll). The core stores the notification
//! in the player's inbox and queues a push; this sends it through Firebase Cloud Messaging (HTTP v1) and wakes held polls.
use super::{hid_from_sid, Cfg};
use crate::orch::{call, shard_db};
use axum::{body::Bytes, extract::State, http::{header, HeaderMap, StatusCode}, response::{IntoResponse, Response}};
use serde_json::{json, Value};
use std::collections::HashMap;
use std::sync::{Arc, Mutex, OnceLock};
use std::time::{Duration, Instant};

fn latest() -> &'static Mutex<HashMap<String, i64>> {
    static L: OnceLock<Mutex<HashMap<String, i64>>> = OnceLock::new();
    L.get_or_init(|| Mutex::new(HashMap::new()))
}

fn flag(name: &str) -> bool {
    std::env::var(name).map(|v| v.trim().eq_ignore_ascii_case("on")).unwrap_or(false)
}

pub fn ios_push_text() -> bool {
    flag("IOS_PUSH_TEXT")
}

pub fn android_push_text() -> bool {
    flag("ANDROID_PUSH_TEXT")
}

/// the FCM message: a wake-up ("poll"), an alert for the iPhone, optionally the text for Android (fcm_message of the old server)
pub fn fcm_message(token: &str, platform: &str, title: &str, body: &str, text: bool) -> Value {
    let mut msg = json!({"token": token, "data": {"poll": "1"}});
    if platform == "ios" {
        let mut alert = json!({"title": "OpenRes", "body": "You have a new notification"});
        if ios_push_text() && (!title.is_empty() || !body.is_empty()) {
            alert = json!({"title": if title.is_empty() { "OpenRes" } else { title }, "body": body});
        }
        msg["apns"] = json!({"payload": {"aps": {"alert": alert, "sound": "default", "content-available": 1}}});
    } else {
        msg["android"] = json!({"priority": "HIGH"});
        if text && android_push_text() && (!title.is_empty() || !body.is_empty()) {
            msg["android"]["notification"] = json!({"title": if title.is_empty() { "OpenRes" } else { title }, "body": body, "channel_id": "openres_alerts",
                "icon": "ic_notification", "default_sound": true, "notification_priority": "PRIORITY_HIGH", "visibility": "PUBLIC"});
        }
    }
    json!({"message": msg})
}

/// one push: "ok", "gone" (the phone no longer has this token) or "failed"
pub async fn send_fcm(cfg: &Cfg, token: &str, platform: &str, title: &str, body: &str, text: bool) -> &'static str {
    let project = std::env::var("FIREBASE_PROJECT_ID").unwrap_or_default();
    if project.is_empty() {
        return "failed";
    }
    let b = crate::gauth::bearer(cfg, "GOOGLE_APPLICATION_CREDENTIALS", "https://www.googleapis.com/auth/firebase.messaging").await;
    if b.is_empty() {
        return "failed";
    }
    let base = std::env::var("FCM_BASE_URL").unwrap_or_else(|_| "https://fcm.googleapis.com".to_string());
    let url = format!("{}/v1/projects/{}/messages:send", base, project);
    let r = cfg.client.post(url).header("Authorization", format!("Bearer {}", b)).header("Content-Type", "application/json")
        .body(fcm_message(token, platform, title, body, text).to_string()).timeout(Duration::from_secs(10)).send().await;
    match r {
        Ok(r) if r.status() == StatusCode::OK => "ok",
        Ok(r) if r.status() == StatusCode::NOT_FOUND => "gone",
        _ => "failed",
    }
}

async fn push_once(cfg: &Cfg, k: u64) -> usize {
    let shard = format!("openres-s{}", k);
    let Some(Value::Array(rows)) = call(cfg, &shard, "push_list", false, &[("limit", "100".to_string())], None).await else { return 0 };
    let mut upto = 0;
    for r in &rows {
        let hid = r["hid"].as_str().unwrap_or("").to_string();
        let inbox_id = r["inbox_id"].as_i64().unwrap_or(0);
        {
            let mut l = latest().lock().unwrap();
            let e = l.entry(hid.clone()).or_insert(0);
            if inbox_id > *e {
                *e = inbox_id;
            }
        }
        if let Some(Value::Array(toks)) = call(cfg, &shard, "tokens", false, &[("hid", hid.clone())], None).await {
            for t in toks {
                let token = t["token"].as_str().unwrap_or("").to_string();
                let res = send_fcm(cfg, &token, t["platform"].as_str().unwrap_or("android"), r["title"].as_str().unwrap_or(""), r["body"].as_str().unwrap_or(""), t["text"].as_i64() == Some(1)).await;
                if res == "gone" {
                    let _ = call(cfg, &shard, "drop_token", true, &[("hid", hid.clone()), ("token", token)], None).await;
                }
            }
        }
        upto = r["id"].as_u64().unwrap_or(upto);
    }
    if upto > 0 {
        let _ = call(cfg, &shard, "push_ack", true, &[("upto", upto.to_string())], None).await;
    }
    rows.len()
}

pub fn start_push_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        let mut idle: u64 = 0;
        loop {
            let mut n = 0;
            for k in 0..cfg.shards {
                n += push_once(&cfg, k).await;
            }
            if n == 0 {
                idle += 1;
                tokio::time::sleep(Duration::from_millis((200 * idle).min(800))).await;
            } else {
                idle = 0;
            }
        }
    });
}

/// POST /api/v1/notify/poll: the phone's notification worker. `after` -1: where the inbox is now; with `wait` the request is held up to 50 s
pub async fn poll(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    let f = super::form(&body);
    let json = |v: Value| ([(header::CONTENT_TYPE, "application/json")], v.to_string()).into_response();
    let Some(hid) = f.get("sid").and_then(|s| hid_from_sid(&cfg, s)) else { return json(json!({"err": 1, "code": "auth"})) };
    let after = f.get("after").map(|a| a.trim().parse::<i64>()).unwrap_or(Ok(-1));
    let wait = f.get("wait").map(|a| a.trim().parse::<i64>()).unwrap_or(Ok(0));
    let (Ok(after), Ok(wait)) = (after, wait) else { return json(json!({"err": 1, "code": "bad_input"})) };
    let wait = wait.clamp(0, 50) as u64;
    let db = shard_db(&cfg, &hid);
    let fetch = |after: i64| {
        let (cfg, db, hid) = (cfg.clone(), db.clone(), hid.clone());
        async move { call(&cfg, &db, "inbox_since", false, &[("hid", hid), ("after", after.to_string())], None).await }
    };
    let Some(mut got) = fetch(after).await else { return json(json!({"err": 1, "code": "upstream"})) };
    let deadline = Instant::now() + Duration::from_secs(wait);
    while after >= 0 && got["items"].as_array().map(|a| a.is_empty()).unwrap_or(true) && Instant::now() < deadline {
        tokio::time::sleep(Duration::from_secs(1)).await;
        if latest().lock().unwrap().get(&hid).copied().unwrap_or(0) > after {
            if let Some(g2) = fetch(after).await {
                got = g2;
            }
        }
    }
    let android_text = android_push_text() && got["android_token_text"].as_bool().unwrap_or(false);
    json(json!({"err": 0, "next": got["next"], "iosText": ios_push_text(), "androidText": android_text, "items": got["items"]}))
}

/// POST /api/game/push/register: a phone's push token (plain text answer)
pub async fn register(State(cfg): State<Arc<Cfg>>, _h: HeaderMap, body: Bytes) -> Response {
    let f = super::form(&body);
    let ok = ([(header::CONTENT_TYPE, "text/plain")], "OK").into_response();
    let Some(hid) = f.get("sid").and_then(|s| hid_from_sid(&cfg, s)) else { return ok };
    let mut p = vec![("hid", hid.clone())];
    for k in ["token", "platform", "text"] {
        p.push((k, f.get(k).cloned().unwrap_or_default()));
    }
    if p[2].1.is_empty() {
        p[2].1 = "android".to_string();
    }
    let _ = call(&cfg, &shard_db(&cfg, &hid), "push_register", true, &p, None).await;
    ok
}
