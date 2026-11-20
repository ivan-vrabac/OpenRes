//! The notification system (a port of systems/notify.py and notify_text.py): per-kind settings and daily maximum, the inbox the phone
//! polls, the phone tokens, the player's language, and the rendering of the texts. The core decides what is due (sched.rs) and calls
//! `deliver_notice`; the gateway sends the push (`push_q`) and answers the phone's long poll.
use crate::game::*;
use crate::writes::next_id;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};
use std::sync::OnceLock;

pub const INBOX_KEEP: usize = 200;
pub const STORAGE_HIGH_DEFAULT: i64 = 75;

/// kind -> (label, default maximum per day, 0 = unlimited)
pub const KINDS: [(&str, &str, i64); 6] = [
    ("order_filled", "Buy order filled", 20),
    ("education_done", "Education finished", 0),
    ("lease_ending", "Leases ending within 3 days", 3),
    ("campus_arrived", "Campus moved", 0),
    ("storage_high", "Central Storage filling up", 3),
    ("storage_full", "Central Storage full", 3),
];
pub const CHOICES: [i64; 7] = [1, 3, 5, 10, 20, 50, 0];

#[spacetimedb::table(accessor = notif_kinds, public)]
#[derive(Clone)]
pub struct NotifKinds {
    #[primary_key]
    pub key: String, // hid|kind
    #[index(btree)]
    pub hid: String,
    pub kind: String,
    pub enabled: i64,
    pub max_day: i64,
    pub threshold: Option<i64>,
}

/// the switch for all notifications of a company
#[spacetimedb::table(accessor = notif_prefs, public)]
#[derive(Clone)]
pub struct NotifPrefs {
    #[primary_key]
    pub hid: String,
    pub enabled: i64,
}

#[spacetimedb::table(accessor = notif_sent, public)]
#[derive(Clone)]
pub struct NotifSent {
    #[primary_key]
    pub key: String, // hid|kind|day
    pub n: i64,
}

#[spacetimedb::table(accessor = notif_inbox, public)]
#[derive(Clone)]
pub struct NotifInbox {
    #[primary_key]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub kind: String,
    pub title: String,
    pub body: String,
    pub tag: String,
    pub ts: String,
}

#[spacetimedb::table(accessor = fcm_tokens, public)]
#[derive(Clone)]
pub struct FcmTokens {
    #[primary_key]
    pub key: String, // hid|token
    #[index(btree)]
    pub hid: String,
    pub token: String,
    pub platform: String,
    pub text: i64,
    pub updated_at: String,
}

#[spacetimedb::table(accessor = player_lang, public)]
#[derive(Clone)]
pub struct PlayerLang {
    #[primary_key]
    pub hid: String,
    pub lang: String,
}

/// pushes waiting for the gateway to send (one per stored notification)
#[spacetimedb::table(accessor = push_q, public)]
#[derive(Clone)]
pub struct PushQ {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub hid: String,
    pub inbox_id: u64,
    pub title: String,
    pub body: String,
}

// ---- texts --------------------------------------------------------------------------------------------------------------

struct Texts {
    t: Value,
    glossary: Value,
}

fn texts() -> &'static Texts {
    static T: OnceLock<Texts> = OnceLock::new();
    T.get_or_init(|| Texts { t: serde_json::from_str(include_str!("notify_texts.json")).unwrap(), glossary: serde_json::from_str(include_str!("glossary_terms.json")).unwrap() })
}

pub fn lang_for(code: &str) -> String {
    if texts().t.get(code).is_some() {
        code.to_string()
    } else {
        "en".to_string()
    }
}

pub fn languages() -> Vec<String> {
    texts().t.as_object().map(|o| o.keys().cloned().collect()).unwrap_or_default()
}

fn term(lang: &str, section: &str, key: &str) -> String {
    let g = &texts().glossary;
    g[lang][section][key].as_str().or_else(|| g["en"][section][key].as_str()).unwrap_or(key).to_string()
}

fn show(v: &Value) -> String {
    match v {
        Value::String(s) => s.clone(),
        Value::Number(n) => n.to_string(),
        other => other.to_string(),
    }
}

/// the text of a notification key in a language (English when there is none), with its {placeholders} filled
pub fn render(lang: &str, key: &str, params: &Value) -> String {
    let mut p: serde_json::Map<String, Value> = params.as_object().cloned().unwrap_or_default();
    if let Some(k) = p.remove("item_key") {
        p.insert("item".to_string(), json!(term(lang, "items", show(&k).as_str())));
    }
    if let Some(k) = p.remove("education_id") {
        p.insert("education".to_string(), json!(term(lang, "education", show(&k).as_str())));
    }
    let tt = &texts().t;
    let mut text = tt[lang][key].as_str().or_else(|| tt["en"][key].as_str()).unwrap_or(key).to_string();
    // {count, plural, =1{one} other{more}}
    if text.starts_with("{count, plural, =1{") && text.ends_with("}}") {
        let inner = &text["{count, plural, =1{".len()..text.len() - 1];
        if let Some(i) = inner.find("} other{") {
            let (one, more) = (&inner[..i], &inner[i + "} other{".len()..inner.len() - 1]);
            let count = p.get("count").map(|c| c.as_i64().unwrap_or(0)).unwrap_or(0);
            text = (if count == 1 { one } else { more }).to_string();
        }
    }
    for (name, value) in &p {
        text = text.replace(&format!("{{{}}}", name), &show(value));
    }
    text
}

pub fn lang_of(db: &Local, hid: &str) -> String {
    db.player_lang().hid().find(&hid.to_string()).map(|l| l.lang).unwrap_or_else(|| "en".to_string())
}

/// the app sends its language with every start-up: only a change is written
pub fn set_lang(db: &Local, hid: &str, code: &str) {
    let new = lang_for(code);
    match db.player_lang().hid().find(&hid.to_string()) {
        Some(mut l) => {
            if l.lang != new {
                l.lang = new;
                db.player_lang().hid().update(l);
            }
        }
        None => {
            db.player_lang().insert(PlayerLang { hid: hid.to_string(), lang: new });
        }
    }
}

// ---- settings ---------------------------------------------------------------------------------------------------------------

fn default_cap(kind: &str) -> i64 {
    KINDS.iter().find(|k| k.0 == kind).map(|k| k.2).unwrap_or(0)
}

fn prefs(db: &Local, hid: &str, kind: &str) -> (bool, i64) {
    match db.notif_kinds().key().find(&format!("{}|{}", hid, kind)) {
        Some(r) => (r.enabled != 0, r.max_day),
        None => (true, default_cap(kind)),
    }
}

pub fn storage_pct(db: &Local, hid: &str) -> i64 {
    db.notif_kinds().key().find(&format!("{}|storage_high", hid)).and_then(|r| r.threshold).filter(|t| *t != 0).unwrap_or(STORAGE_HIGH_DEFAULT)
}

pub fn get_prefs(db: &Local, hid: &str) -> Value {
    let kinds: Vec<Value> = KINDS.iter().map(|(k, label, def)| {
        let (on, mx) = prefs(db, hid, k);
        json!({"kind": k, "label": label, "enabled": on, "maxPerDay": mx, "default": def})
    }).collect();
    json!({"err": 0, "choices": CHOICES, "thresholds": (50..100).step_by(5).collect::<Vec<i64>>(), "storageHigh": storage_pct(db, hid), "kinds": kinds})
}

fn bad(msg: &str, key: &str) -> Value {
    json!({"err": 1, "code": "bad_input", "key": key, "msg": msg})
}

pub fn set_pref(db: &Local, hid: &str, kind: &str, enabled: &str, max: Option<&str>) -> Result<Value, Value> {
    let kind = kind.trim();
    if !KINDS.iter().any(|k| k.0 == kind) {
        return Err(bad("Unknown notification", "unknown_notification"));
    }
    let on = if matches!(enabled, "1" | "true") || enabled.is_empty() { 1 } else { 0 };
    let mx = match max.map(|m| m.trim()).filter(|m| !m.is_empty()) {
        None => default_cap(kind),
        Some(m) => {
            let v = m.parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64).ok_or_else(|| json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid maxPerDay"}))?;
            if !(0..=1000).contains(&v) {
                return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "maxPerDay out of range"}));
            }
            v
        }
    };
    if !CHOICES.contains(&mx) {
        return Err(bad("Choose one of the offered limits", "choose_one_of_the_offered_limits"));
    }
    let key = format!("{}|{}", hid, kind);
    match db.notif_kinds().key().find(&key) {
        Some(mut r) => {
            r.enabled = on;
            r.max_day = mx;
            db.notif_kinds().key().update(r);
        }
        None => {
            db.notif_kinds().insert(NotifKinds { key, hid: hid.to_string(), kind: kind.to_string(), enabled: on, max_day: mx, threshold: None });
        }
    }
    Ok(get_prefs(db, hid))
}

pub fn set_storage_high(db: &Local, hid: &str, percent: &str) -> Result<Value, Value> {
    let pct = if percent.trim().is_empty() {
        STORAGE_HIGH_DEFAULT
    } else {
        let v = percent.trim().parse::<f64>().ok().filter(|x| x.is_finite()).map(|x| x as i64).ok_or_else(|| json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Invalid percent"}))?;
        if !(0..=100).contains(&v) {
            return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "percent out of range"}));
        }
        v
    };
    if !(50..100).contains(&pct) || pct % 5 != 0 {
        return Err(bad("Choose one of the offered levels", "choose_one_of_the_offered_levels"));
    }
    let (on, mx) = prefs(db, hid, "storage_high");
    let key = format!("{}|storage_high", hid);
    match db.notif_kinds().key().find(&key) {
        Some(mut r) => {
            r.threshold = Some(pct);
            db.notif_kinds().key().update(r);
        }
        None => {
            db.notif_kinds().insert(NotifKinds { key, hid: hid.to_string(), kind: "storage_high".to_string(), enabled: on as i64, max_day: mx, threshold: Some(pct) });
        }
    }
    Ok(get_prefs(db, hid))
}

// ---- delivery -------------------------------------------------------------------------------------------------------------------

/// settings, daily maximum and the inbox (and the push to send): what notify._deliver does
pub fn deliver(db: &Local, now: i64, hid: &str, kind: &str, title: &str, body: &str, tag: &str) {
    if let Some(p) = db.notif_prefs().hid().find(&hid.to_string()) {
        if p.enabled == 0 {
            return;
        }
    }
    let (on, cap) = prefs(db, hid, kind);
    if !on {
        return;
    }
    let day = iso(now)[..10].to_string();
    let key = format!("{}|{}|{}", hid, kind, day);
    let n = db.notif_sent().key().find(&key).map(|r| r.n).unwrap_or(0);
    if cap != 0 && n >= cap {
        return;
    }
    match db.notif_sent().key().find(&key) {
        Some(mut r) => {
            r.n += 1;
            db.notif_sent().key().update(r);
        }
        None => {
            db.notif_sent().insert(NotifSent { key, n: 1 });
        }
    }
    let id = next_id(db, "inbox");
    db.notif_inbox().insert(NotifInbox { id, hid: hid.to_string(), kind: kind.to_string(), title: title.to_string(), body: body.to_string(), tag: tag.to_string(), ts: iso(now) });
    let mut mine: Vec<u64> = db.notif_inbox().hid().filter(&hid.to_string()).map(|r| r.id).collect();
    mine.sort();
    if mine.len() > INBOX_KEEP {
        for old in &mine[..mine.len() - INBOX_KEEP] {
            db.notif_inbox().id().delete(*old);
        }
    }
    db.push_q().insert(PushQ { id: 0, hid: hid.to_string(), inbox_id: id, title: title.to_string(), body: body.to_string() });
}

/// a notification that came due: rendered in the player's language, then delivered
pub fn deliver_notice(db: &Local, now: i64, hid: &str, kind: &str, tkey: &str, bkey: &str, params: &Value) {
    let lang = lang_of(db, hid);
    deliver(db, now, hid, kind, &render(&lang, tkey, &json!({})), &render(&lang, bkey, params), kind);
}

// ---- the phone ----------------------------------------------------------------------------------------------------------------------

pub fn register_token(db: &Local, now: i64, hid: &str, token: &str, platform: &str, text: &str) {
    if (platform != "android" && platform != "ios") || token.is_empty() {
        return;
    }
    let text = if text == "1" && platform == "android" { 1 } else { 0 };
    let key = format!("{}|{}", hid, token);
    match db.fcm_tokens().key().find(&key) {
        Some(mut r) => {
            r.updated_at = iso(now);
            r.platform = platform.to_string();
            r.text = text;
            db.fcm_tokens().key().update(r);
        }
        None => {
            db.fcm_tokens().insert(FcmTokens { key, hid: hid.to_string(), token: token.to_string(), platform: platform.to_string(), text, updated_at: iso(now) });
        }
    }
}

pub fn tokens(db: &Local, hid: &str) -> Value {
    Value::Array(db.fcm_tokens().hid().filter(&hid.to_string()).map(|t| json!({"token": t.token, "platform": t.platform, "text": t.text})).collect())
}

pub fn drop_token(db: &Local, hid: &str, token: &str) {
    db.fcm_tokens().key().delete(&format!("{}|{}", hid, token));
}

/// the phone's long poll: notifications after `after` (-1: just where the inbox is now)
pub fn inbox_since(db: &Local, hid: &str, after: i64) -> Value {
    let mut rows: Vec<NotifInbox> = db.notif_inbox().hid().filter(&hid.to_string()).collect();
    rows.sort_by_key(|r| r.id);
    let android_text = db.fcm_tokens().hid().filter(&hid.to_string()).any(|t| t.platform == "android" && t.text == 1);
    if after < 0 {
        return json!({"next": rows.last().map(|r| r.id).unwrap_or(0), "items": [], "android_token_text": android_text});
    }
    let items: Vec<Value> = rows.iter().filter(|r| r.id as i64 > after).take(20).map(|r| json!({"id": r.id, "kind": r.kind, "title": r.title, "body": r.body, "tag": r.tag, "ts": r.ts})).collect();
    let next = items.last().and_then(|i| i["id"].as_i64()).unwrap_or(after);
    json!({"next": next, "items": items, "android_token_text": android_text})
}

pub fn push_list(db: &Local, limit: usize) -> Value {
    let mut rows: Vec<PushQ> = db.push_q().iter().collect();
    rows.sort_by_key(|r| r.id);
    rows.truncate(limit);
    Value::Array(rows.iter().map(|r| json!({"id": r.id, "hid": r.hid, "inbox_id": r.inbox_id, "title": r.title, "body": r.body})).collect())
}

pub fn push_ack(db: &Local, upto: u64) {
    let ids: Vec<u64> = db.push_q().iter().filter(|r| r.id <= upto).map(|r| r.id).collect();
    for id in ids {
        db.push_q().id().delete(id);
    }
}

/// a deleted company: its settings, inbox, phone tokens and language go
pub fn purge(db: &Local, hid: &str) {
    let h = hid.to_string();
    let kinds: Vec<String> = db.notif_kinds().hid().filter(&h).map(|r| r.key).collect();
    for k in kinds {
        db.notif_kinds().key().delete(k);
    }
    let inbox: Vec<u64> = db.notif_inbox().hid().filter(&h).map(|r| r.id).collect();
    for i in inbox {
        db.notif_inbox().id().delete(i);
    }
    let toks: Vec<String> = db.fcm_tokens().hid().filter(&h).map(|r| r.key).collect();
    for k in toks {
        db.fcm_tokens().key().delete(k);
    }
    let sent: Vec<String> = db.notif_sent().iter().filter(|r| r.key.starts_with(&format!("{}|", hid))).map(|r| r.key).collect();
    for k in sent {
        db.notif_sent().key().delete(k);
    }
    db.notif_prefs().hid().delete(&h);
    db.player_lang().hid().delete(&h);
}
