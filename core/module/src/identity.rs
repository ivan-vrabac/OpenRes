//! Accounts and everything about who a player is (a port of auth.py, identity.py, account.py, legal.py, moderation.py, integrity.py):
//! company names, sign-in methods, passwords (hashes), bans, legal acceptance, contact messages, devices, cheat signals, reports.
//! One database (`openres-identity`) holds it; every operation is one call `run(op, body)` so the gateway has one route to know.
//! The tables are private (not public): password hashes and device ids are never readable through the SQL endpoint.
use crate::game::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub const RENAME_STEP: i64 = 100_000;
pub const DELAY_AFTER_DAYS: i64 = 30;
pub const DELAY_DAYS: i64 = 30;
pub const LEGAL_VERSION: &str = "2026-12-07";
pub const EXEMPT: [&str; 2] = ["PlayReview", "AppleReview"];
pub const REASONS: [&str; 6] = ["insult", "hate", "sexual", "spam", "cheating", "other"];
pub const SIGNAL_KINDS: [&str; 3] = ["teleport", "integrity", "mock_gps"];
pub const SIGNAL_GAP_S: i64 = 600;
const VALID_HOURS: i64 = 72;

#[spacetimedb::table(accessor = accounts)]
#[derive(Clone)]
pub struct Accounts {
    #[primary_key]
    pub hid: String,
    pub name: String,
    #[unique]
    pub norm: String,
    pub created_at: String,
    pub name_changes: i64,
    pub delete_at: Option<String>,
}

#[spacetimedb::table(accessor = auth_identities)]
#[derive(Clone)]
pub struct AuthIdentities {
    #[primary_key]
    pub key: String, // provider|subject
    pub provider: String,
    pub subject: String,
    #[index(btree)]
    pub hid: String,
    pub email: Option<String>,
    pub created_at: String,
}

#[spacetimedb::table(accessor = player_auth)]
#[derive(Clone)]
pub struct PlayerAuth {
    #[primary_key]
    pub hid: String,
    pub pw_hash: String,
    pub updated_at: i64,
}

#[spacetimedb::table(accessor = legal_acceptance)]
#[derive(Clone)]
pub struct LegalAcceptance {
    #[primary_key]
    pub key: String, // hid|version
    #[index(btree)]
    pub hid: String,
    pub version: String,
    pub ts: String,
}

#[spacetimedb::table(accessor = contact_messages)]
#[derive(Clone)]
pub struct ContactMessages {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub ts: String,
    pub topic: String,
    pub reply_to: String,
    pub company: String,
    pub message: String,
    pub handled: i64,
}

/// store purchases of the full game (owner 2026-12-07): one transaction unlocks one account only
#[spacetimedb::table(accessor = purchases)]
#[derive(Clone)]
pub struct Purchases {
    #[primary_key]
    pub txn: String,
    #[index(btree)]
    pub hid: String,
    pub platform: String,
    pub at: String,
    pub refunded: Option<String>,
}

#[spacetimedb::table(accessor = player_bans)]
#[derive(Clone)]
pub struct PlayerBans {
    #[primary_key]
    pub key: String, // hid|kind
    #[index(btree)]
    pub hid: String,
    pub kind: String,
    pub until: Option<String>,
    pub reason: String,
    pub ts: String,
}

#[spacetimedb::table(accessor = player_devices)]
#[derive(Clone)]
pub struct PlayerDevices {
    #[primary_key]
    pub key: String, // hid|device
    #[index(btree)]
    pub hid: String,
    #[index(btree)]
    pub device: String,
    pub first_seen: String,
    pub last_seen: String,
}

#[spacetimedb::table(accessor = cheat_signals)]
#[derive(Clone)]
pub struct CheatSignals {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub ts: String,
    #[index(btree)]
    pub hid: String,
    pub kind: String,
    pub detail: String,
    pub lat: Option<f64>,
    pub lng: Option<f64>,
    pub reviewed: i64,
}

#[spacetimedb::table(accessor = reports)]
#[derive(Clone)]
pub struct Reports {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub ts: String,
    pub reporter_hid: String,
    #[index(btree)]
    pub target_hid: String,
    #[unique]
    pub once_key: String, // reporter|kind|target: one report of a kind per pair
    pub kind: String,
    pub reason: String,
    pub note: String,
    pub status: String,
    pub action: Option<String>,
    pub handled_at: Option<String>,
}

#[spacetimedb::table(accessor = mod_settings)]
#[derive(Clone)]
pub struct ModSettings {
    #[primary_key]
    pub key: String,
    pub value: String,
}

#[spacetimedb::table(accessor = mod_log)]
#[derive(Clone)]
pub struct ModLog {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    pub ts: String,
    pub action: String,
    pub target: String,
    pub detail: String,
}

#[spacetimedb::table(accessor = co_integrity)]
#[derive(Clone)]
pub struct CoIntegrity {
    #[primary_key]
    pub hid: String,
    pub ok: i64,
    pub problems: String,
    pub verdict: String,
    pub checked_at: Option<String>,
    pub nonce: Option<String>,
    pub nonce_until: Option<f64>,
    pub locked: i64,
}

#[spacetimedb::table(accessor = store_nonces)]
#[derive(Clone)]
pub struct StoreNonces {
    #[primary_key]
    pub nonce: String,
    pub until: f64,
}

#[spacetimedb::table(accessor = store_proofs)]
#[derive(Clone)]
pub struct StoreProofs {
    #[primary_key]
    pub key: String, // hid|platform
    #[index(btree)]
    pub hid: String,
    pub platform: String,
    pub verdict: String,
    pub checked_at: String,
}

#[spacetimedb::table(accessor = app_attest_challenges)]
#[derive(Clone)]
pub struct AppAttestChallenges {
    #[primary_key]
    pub challenge: String,
    pub expires: f64,
}

#[spacetimedb::table(accessor = app_attest_keys)]
#[derive(Clone)]
pub struct AppAttestKeys {
    #[primary_key]
    pub key_id: String,
    #[index(btree)]
    pub hid: String,
    pub point: String, // hex of the uncompressed point
    pub created: String,
    pub counter: i64,
}

/// who runs the gateway's background workers (only one gateway instance may)
#[spacetimedb::table(accessor = worker_lease)]
#[derive(Clone)]
pub struct WorkerLease {
    #[primary_key]
    pub name: String,
    pub holder: String,
    pub until: f64,
}

/// calls and time per endpoint and day (the moderator page's statistics; the gateway adds its counts once a minute)
#[spacetimedb::table(accessor = req_stats)]
#[derive(Clone)]
pub struct ReqStats {
    #[primary_key]
    pub key: String, // day|path
    #[index(btree)]
    pub day: String,
    pub path: String,
    pub calls: i64,
    pub ms_total: f64,
    pub ms_max: f64,
    pub refused: i64,
}

/// what the company had been doing when a flag was raised (its last activity log lines, position): kept with the flag, as long as the flag
#[spacetimedb::table(accessor = risk_context)]
#[derive(Clone)]
pub struct RiskContext {
    #[primary_key]
    pub id: u64, // the id of the flag (cheat_signals)
    #[index(btree)]
    pub hid: String,
    pub ts: String,
    pub context: String,
}

pub fn gerr(code: &str, msg: &str, key: &str, params: Value) -> Value {
    let mut o = json!({"err": 1, "code": code, "key": key, "msg": msg});
    if params.as_object().map(|p| !p.is_empty()).unwrap_or(false) {
        o["params"] = params;
    }
    o
}

pub fn s(b: &Value, k: &str) -> String {
    b[k].as_str().unwrap_or("").to_string()
}

pub fn norm_name(n: &str) -> String {
    n.trim().to_lowercase()
}

fn age_days(now: i64, created: &str) -> i64 {
    parse_iso(created).map(|c| (now - c).div_euclid(86_400_000_000)).unwrap_or(0)
}

// ---- bans -------------------------------------------------------------------------------------------------------------------

pub fn active_ban(db: &Local, now: i64, hid: &str) -> Option<PlayerBans> {
    let b = db.player_bans().key().find(&format!("{}|full", hid))?;
    match &b.until {
        None => Some(b),
        Some(u) if u.as_str() > iso(now).as_str() => Some(b),
        _ => None,
    }
}

fn ban_fields(b: &PlayerBans) -> Value {
    match &b.until {
        None => json!({"key": "banned_for_good", "params": {"reason": b.reason}}),
        Some(u) => json!({"key": "banned_until", "params": {"until": format!("{} UTC", u[..16.min(u.len())].replace('T', " ")), "reason": b.reason}}),
    }
}

fn ban_text(b: &PlayerBans) -> String {
    let when = match &b.until {
        None => "for good".to_string(),
        Some(u) => format!("until {} UTC", u[..16.min(u.len())].replace('T', " ")),
    };
    format!("This company is banned {}.{}", when, if b.reason.is_empty() { String::new() } else { format!(" Reason: {}", b.reason) })
}

fn ban_error(b: &PlayerBans) -> Value {
    let f = ban_fields(b);
    gerr("banned", &ban_text(b), f["key"].as_str().unwrap_or(""), f["params"].clone())
}

pub fn ban_json(b: &Option<PlayerBans>) -> Value {
    match b {
        Some(b) => json!({"kind": "full", "until": b.until, "reason": b.reason}),
        None => Value::Null,
    }
}

pub fn set_ban(db: &Local, now: i64, hid: &str, hours: Option<f64>, reason: &str) {
    let until = hours.filter(|h| *h != 0.0).map(|h| iso(now + (h * 3_600_000_000.0) as i64));
    let key = format!("{}|full", hid);
    let row = PlayerBans { key: key.clone(), hid: hid.to_string(), kind: "full".to_string(), until, reason: reason.to_string(), ts: iso(now) };
    if db.player_bans().key().find(&key).is_some() {
        db.player_bans().key().update(row);
    } else {
        db.player_bans().insert(row);
    }
}

// ---- gate ----------------------------------------------------------------------------------------------------------------------------

fn name_of(db: &Local, hid: &str) -> String {
    db.accounts().hid().find(&hid.to_string()).map(|a| a.name).unwrap_or_default()
}

/// the decision before a game request: a ban signs the player out, a copy not from the store plays nothing, and (guarded) needs a good verdict
fn gate(db: &Local, now: i64, b: &Value) -> Value {
    let hid = s(b, "hid");
    if active_ban(db, now, &hid).is_some() {
        return json!({"err": 1, "code": "auth", "msg": "Please sign in again."});
    }
    let enforce = b["enforce"].as_bool().unwrap_or(false);
    if !enforce || EXEMPT.contains(&name_of(db, &hid).as_str()) {
        return json!({"err": 0});
    }
    let row = db.co_integrity().hid().find(&hid);
    if row.as_ref().map(|r| r.locked != 0).unwrap_or(false) && !b["open"].as_bool().unwrap_or(false) {
        return gerr("integrity", "This copy of OpenRes is not from Google Play. Install it from Google Play to play.", "not_from_google_play", json!({}));
    }
    if b["guarded"].as_bool().unwrap_or(false) {
        let limit = now - VALID_HOURS * 3_600_000_000;
        let good = row.as_ref().map(|r| r.ok != 0 && r.checked_at.as_deref().and_then(parse_iso).map(|c| c >= limit).unwrap_or(false)).unwrap_or(false);
        if !good {
            return gerr("integrity", "This needs the app from Google Play on a real device.", "this_needs_the_app_from_google_play_on_a_real_device", json!({}));
        }
    }
    json!({"err": 0})
}

// ---- accounts ------------------------------------------------------------------------------------------------------------------------------

fn create_company(db: &Local, now: i64, hid: &str, name: &str) -> Result<(), Value> {
    if name.is_empty() || name.chars().count() > 25 {
        return Err(gerr("invalid_name", &format!("Name: {}", crate::names::RULE), "name_rule", json!({"rule": crate::names::RULE})));
    }
    if let Some(bad) = crate::names::name_problem(name) {
        let f = crate::names::problem_fields(&bad);
        return Err(gerr("invalid_name", &bad, f["key"].as_str().unwrap_or(""), f["params"].clone()));
    }
    if db.accounts().norm().find(&norm_name(name)).is_some() {
        return Err(gerr("name_taken", "That company name is taken. Choose another.", "that_company_name_is_taken_choose_another", json!({})));
    }
    db.accounts().insert(Accounts { hid: hid.to_string(), name: name.to_string(), norm: norm_name(name), created_at: iso(now), name_changes: 0, delete_at: None });
    Ok(())
}

fn has_method(db: &Local, hid: &str) -> bool {
    db.auth_identities().hid().filter(&hid.to_string()).next().is_some()
}

fn identity_of(db: &Local, provider: &str, sub: &str) -> Option<AuthIdentities> {
    db.auth_identities().key().find(&format!("{}|{}", provider, sub))
}

fn add_identity(db: &Local, now: i64, provider: &str, sub: &str, hid: &str, email: Option<String>) {
    db.auth_identities().insert(AuthIdentities { key: format!("{}|{}", provider, sub), provider: provider.to_string(), subject: sub.to_string(), hid: hid.to_string(), email, created_at: iso(now) });
}

fn drop_identities(db: &Local, hid: &str, provider: Option<&str>) {
    let rows: Vec<AuthIdentities> = db.auth_identities().hid().filter(&hid.to_string()).filter(|r| provider.map(|p| p == r.provider).unwrap_or(true)).collect();
    for r in rows {
        db.auth_identities().key().delete(&r.key);
    }
}

/// a known account signs in, or a new one names a company, or links an existing password company (verified by the gateway)
fn signin(db: &Local, now: i64, b: &Value) -> Result<Value, Value> {
    let (provider, sub) = (s(b, "provider"), s(b, "sub"));
    let email = b["email"].as_str().filter(|e| !e.is_empty()).map(|e| e.to_string());
    let mut created = false;
    let hid = match identity_of(db, &provider, &sub) {
        Some(i) => i.hid,
        None => {
            let link = s(b, "link_hid");
            let name = s(b, "name");
            let hid2 = if !link.is_empty() {
                if has_method(db, &link) {
                    let key = if provider == "google" { "this_company_already_signs_in_with_another_google_account" } else { "this_company_already_signs_in_with_another_account" };
                    let msg = if provider == "google" { "This company already signs in with another Google account" } else { "This company already signs in with another account" };
                    return Err(gerr("already_linked", msg, key, json!({})));
                }
                db.player_auth().hid().delete(&link);
                link
            } else if !name.is_empty() {
                created = true;
                let hid2 = s(b, "new_hid");
                create_company(db, now, &hid2, &name)?;
                hid2
            } else {
                return Err(gerr("need_name", "Choose a name for your company", "choose_a_name_for_your_company", json!({})));
            };
            add_identity(db, now, &provider, &sub, &hid2, email);
            hid2
        }
    };
    if let Some(ban) = active_ban(db, now, &hid) {
        return Err(ban_error(&ban));
    }
    let a = db.accounts().hid().find(&hid);
    let name = a.as_ref().map(|a| a.name.clone()).unwrap_or_default();
    let created_at = a.as_ref().map(|a| a.created_at.clone()).unwrap_or_default();
    if let Some(mut a) = a {
        if a.delete_at.is_some() {
            a.delete_at = None;
            db.accounts().hid().update(a);
        }
    }
    Ok(json!({"err": 0, "hID": hid, "created": created, "name": name, "created_at": created_at}))
}

/// link a provider to a signed-in company; for a company without any linked account the gateway must have checked its password
fn link(db: &Local, now: i64, b: &Value) -> Result<Value, Value> {
    let (hid, provider, sub) = (s(b, "hid"), s(b, "provider"), s(b, "sub"));
    let email = b["email"].as_str().filter(|e| !e.is_empty()).map(|e| e.to_string());
    if let Some(i) = identity_of(db, &provider, &sub) {
        if i.hid != hid {
            return Err(if provider == "google" {
                gerr("google_taken", "This Google account already has a company", "this_google_account_already_has_a_company", json!({}))
            } else {
                gerr("apple_taken", "This Apple account already has a company", "this_apple_account_already_has_a_company", json!({}))
            });
        }
    }
    if !has_method(db, &hid) {
        if !b["pw_verified"].as_bool().unwrap_or(false) {
            return Ok(json!({"err": 0, "need_password": true, "name": name_of(db, &hid)}));
        }
        db.player_auth().hid().delete(&hid);
    }
    drop_identities(db, &hid, Some(&provider));
    add_identity(db, now, &provider, &sub, &hid, email.clone());
    Ok(if provider == "google" { json!({"err": 0, "google": true, "email": email.unwrap_or_default()}) } else { json!({"err": 0, "apple": true}) })
}

fn status(db: &Local, hid: &str) -> Value {
    let g = db.auth_identities().hid().filter(&hid.to_string()).find(|r| r.provider == "google");
    let a = db.auth_identities().hid().filter(&hid.to_string()).find(|r| r.provider == "apple");
    json!({"err": 0, "google": g.is_some(), "email": g.as_ref().and_then(|r| r.email.clone()).unwrap_or_default(), "password": db.player_auth().hid().find(&hid.to_string()).is_some(),
           "apple": a.is_some(), "appleEmail": a.as_ref().and_then(|r| r.email.clone()).unwrap_or_default(), "googleSubject": g.map(|r| r.subject).unwrap_or_default()})
}

fn unlink(db: &Local, hid: &str, provider: &str) -> Result<Value, Value> {
    if provider != "google" && provider != "apple" {
        return Err(gerr("bad_input", "Unknown sign-in method", "unknown_sign_in_method", json!({})));
    }
    let rows: Vec<AuthIdentities> = db.auth_identities().hid().filter(&hid.to_string()).collect();
    if !rows.iter().any(|r| r.provider == provider) {
        return Err(gerr("not_linked", "This sign-in is not linked to your company", "this_sign_in_is_not_linked_to_your_company", json!({})));
    }
    let has_pw = db.player_auth().hid().find(&hid.to_string()).is_some();
    if rows.len() - 1 + if has_pw { 1 } else { 0 } < 1 {
        return Err(gerr("last_method", "Link another sign-in first; this is the only way in to your company.", "link_another_sign_in_first_this_is_the_only_way_in_to_your_c", json!({})));
    }
    drop_identities(db, hid, Some(provider));
    Ok(json!({"err": 0, "unlinked": provider}))
}

fn rename_cost(changes: i64) -> i64 {
    RENAME_STEP * changes.max(0)
}

fn info(db: &Local, now: i64, hid: &str) -> Value {
    let Some(a) = db.accounts().hid().find(&hid.to_string()) else { return json!({"err": 1, "code": "no_player"}) };
    let age = age_days(now, &a.created_at);
    json!({"err": 0, "name": a.name, "ageDays": age, "nameChanges": a.name_changes, "renameCost": rename_cost(a.name_changes),
           "deleteAt": a.delete_at, "deletionDelayed": age > DELAY_AFTER_DAYS, "delayDays": DELAY_DAYS,
           "rules": format!("{}. Rude or misleading names are not accepted; accounts with such names can be banned or deleted.", crate::names::RULE)})
}

/// the checks of a name change; answers the cost (the gateway takes the credits in the player's shard, then commits)
fn rename_check(db: &Local, hid: &str, new: &str) -> Result<Value, Value> {
    if let Some(problem) = crate::names::name_problem(new) {
        let f = crate::names::problem_fields(&problem);
        return Err(gerr("invalid_name", &problem, f["key"].as_str().unwrap_or(""), f["params"].clone()));
    }
    let a = db.accounts().hid().find(&hid.to_string()).ok_or_else(|| gerr("no_player", "Player not found", "player_not_found", json!({})))?;
    if new == a.name {
        return Err(gerr("same_name", "That is already your name", "that_is_already_your_name", json!({})));
    }
    let canon = norm_name(new);
    if let Some(o) = db.accounts().norm().find(&canon) {
        if o.hid != hid {
            return Err(gerr("name_taken", "That company name is taken", "that_company_name_is_taken", json!({})));
        }
    }
    let free = canon == a.norm;
    Ok(json!({"err": 0, "cost": if free { 0 } else { rename_cost(a.name_changes) }, "free": free, "old": a.name, "changes": a.name_changes}))
}

fn rename_commit(db: &Local, hid: &str, new: &str) -> Result<Value, Value> {
    let c = rename_check(db, hid, new)?;
    let mut a = db.accounts().hid().find(&hid.to_string()).unwrap();
    let free = c["free"].as_bool().unwrap_or(false);
    a.name = new.to_string();
    a.norm = norm_name(new);
    if !free {
        a.name_changes += 1;
    }
    let (cost, next) = (c["cost"].clone(), rename_cost(a.name_changes));
    db.accounts().hid().update(a);
    Ok(json!({"err": 0, "name": new, "cost": cost, "nextCost": next, "old": c["old"]}))
}

/// every identity row of a company goes (account deletion)
pub fn purge(db: &Local, hid: &str) {
    let h = hid.to_string();
    db.accounts().hid().delete(&h);
    drop_identities(db, hid, None);
    db.player_auth().hid().delete(&h);
    for k in db.legal_acceptance().hid().filter(&h).map(|r| r.key).collect::<Vec<_>>() {
        db.legal_acceptance().key().delete(&k);
    }
    db.player_bans().hid().delete(&h);
    for k in db.player_devices().hid().filter(&h).map(|r| r.key).collect::<Vec<_>>() {
        db.player_devices().key().delete(&k);
    }
    db.cheat_signals().hid().delete(&h);
    let _ = db.risk_context().hid().delete(&h);
    for id in db.reports().iter().filter(|r| r.reporter_hid == hid || r.target_hid == hid).map(|r| r.id).collect::<Vec<_>>() {
        db.reports().id().delete(id);
    }
    db.co_integrity().hid().delete(&h);
    for k in db.app_attest_keys().hid().filter(&h).map(|r| r.key_id).collect::<Vec<_>>() {
        db.app_attest_keys().key_id().delete(&k);
    }
    for k in db.store_proofs().hid().filter(&h).map(|r| r.key).collect::<Vec<_>>() {
        db.store_proofs().key().delete(&k);
    }
    // the full game purchases of the company (privacy policy: deleted with the account)
    for k in db.purchases().hid().filter(&h).map(|r| r.txn).collect::<Vec<_>>() {
        db.purchases().txn().delete(&k);
    }
}

fn delete_account(db: &Local, now: i64, hid: &str) -> Value {
    let Some(mut a) = db.accounts().hid().find(&hid.to_string()) else { return json!({"err": 0, "deleted": true}) };
    if age_days(now, &a.created_at) <= DELAY_AFTER_DAYS {
        purge(db, hid);
        return json!({"err": 0, "deleted": true});
    }
    let at = iso(now + DELAY_DAYS * 86_400_000_000);
    a.delete_at = Some(at.clone());
    db.accounts().hid().update(a);
    json!({"err": 0, "deleted": false, "deleteAt": at})
}

// ---- signals and reports ---------------------------------------------------------------------------------------------------------------

fn signal(db: &Local, now: i64, hid: &str, kind: &str, detail: &str, lat: Option<f64>, lng: Option<f64>, context: &str) {
    if hid.is_empty() || !SIGNAL_KINDS.contains(&kind) {
        return;
    }
    let since = iso(now - SIGNAL_GAP_S * 1_000_000);
    if db.cheat_signals().hid().filter(&hid.to_string()).any(|r| r.kind == kind && r.ts > since) {
        return;
    }
    let row = db.cheat_signals().insert(CheatSignals { id: 0, ts: iso(now), hid: hid.to_string(), kind: kind.to_string(), detail: detail.chars().take(300).collect(), lat, lng, reviewed: 0 });
    if !context.is_empty() {
        db.risk_context().insert(RiskContext { id: row.id, hid: hid.to_string(), ts: iso(now), context: context.chars().take(12000).collect() });
    }
}

fn is_hex64(d: &str) -> bool {
    d.len() == 64 && d.bytes().all(|c| c.is_ascii_digit() || (b'a'..=b'f').contains(&c))
}

fn device(db: &Local, now: i64, hid: &str, d: &str) -> Result<Value, Value> {
    let d = d.trim().to_lowercase();
    if !is_hex64(&d) {
        return Err(gerr("bad_input", "Invalid device", "invalid_device", json!({})));
    }
    let key = format!("{}|{}", hid, d);
    match db.player_devices().key().find(&key) {
        Some(mut r) => {
            r.last_seen = iso(now);
            db.player_devices().key().update(r);
        }
        None => {
            db.player_devices().insert(PlayerDevices { key, hid: hid.to_string(), device: d, first_seen: iso(now), last_seen: iso(now) });
        }
    }
    Ok(json!({"err": 0}))
}

fn app_signal(db: &Local, now: i64, hid: &str, b: &Value) -> Result<Value, Value> {
    if s(b, "kind") != "mock_gps" {
        return Err(gerr("bad_input", "Invalid signal", "invalid_signal", json!({})));
    }
    let f = |k: &str| b[k].as_str().and_then(|v| v.trim().parse::<f64>().ok()).filter(|x| x.is_finite());
    let (lat, lng) = match (f("lat"), f("lng")) {
        (Some(a), Some(o)) if (-90.0..=90.0).contains(&a) && (-180.0..=180.0).contains(&o) => (Some(a), Some(o)),
        _ => (None, None),
    };
    signal(db, now, hid, "mock_gps", &s(b, "detail").chars().take(100).collect::<String>(), lat, lng, &s(b, "context"));
    Ok(json!({"err": 0}))
}

fn report(db: &Local, now: i64, hid: &str, b: &Value) -> Result<Value, Value> {
    let (kind, reason) = (s(b, "kind"), if b["reason"].is_null() { "other".to_string() } else { s(b, "reason") });
    if kind != "player" || !REASONS.contains(&reason.as_str()) {
        return Err(gerr("bad_input", "Invalid report", "invalid_report", json!({})));
    }
    let note: String = s(b, "note").trim().chars().take(500).collect();
    let target = s(b, "target");
    if target.is_empty() {
        return Err(gerr("no_player", "Player not found", "player_not_found", json!({})));
    }
    if target == hid {
        return Err(gerr("bad_input", "You can't report yourself", "you_can_t_report_yourself", json!({})));
    }
    let once_key = format!("{}|{}|{}", hid, kind, target);
    if db.reports().once_key().find(&once_key).is_none() {
        db.reports().insert(Reports { id: 0, ts: iso(now), reporter_hid: hid.to_string(), target_hid: target, once_key, kind, reason, note, status: "open".to_string(), action: None, handled_at: None });
    }
    Ok(json!({"err": 0, "message": "Thank you. A moderator will look at it."}))
}

fn legal_accept(db: &Local, now: i64, hid: &str, v: &str) -> Result<Value, Value> {
    if v.trim() != LEGAL_VERSION {
        return Err(json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": "Please accept the current terms"}));
    }
    let key = format!("{}|{}", hid, LEGAL_VERSION);
    if db.legal_acceptance().key().find(&key).is_none() {
        db.legal_acceptance().insert(LegalAcceptance { key, hid: hid.to_string(), version: LEGAL_VERSION.to_string(), ts: iso(now) });
    }
    Ok(json!({"err": 0}))
}

fn contact(db: &Local, now: i64, b: &Value) -> Value {
    let cut = |k: &str, n: usize| s(b, k).trim().chars().take(n).collect::<String>();
    db.contact_messages().insert(ContactMessages { id: 0, ts: iso(now), topic: cut("topic", 40), reply_to: cut("reply_to", 200), company: cut("company", 40), message: s(b, "message").trim().to_string(), handled: 0 });
    json!({"err": 0})
}

/// one operation of the identity database
pub fn run(db: &Local, now: i64, b: &Value) -> Value {
    let hid = s(b, "hid");
    let r: Result<Value, Value> = match b["op"].as_str().unwrap_or("") {
        "gate" => Ok(gate(db, now, b)),
        "gate_sets" => {
            // who is banned and who is locked out right now: the gateway asks once every few seconds instead of once per player
            let t = iso(now);
            let banned: Vec<String> = db.player_bans().iter().filter(|x| x.until.as_deref().map(|u| u > t.as_str()).unwrap_or(true)).map(|x| x.hid).collect();
            let locked: Vec<String> = db.co_integrity().iter().filter(|r| r.locked != 0 && !EXEMPT.contains(&name_of(db, &r.hid).as_str())).map(|r| r.hid).collect();
            Ok(json!({"err": 0, "banned": banned, "locked": locked}))
        }
        "ban" => Ok(json!({"err": 0, "ban": ban_json(&active_ban(db, now, &hid))})),
        "purchase_bind" => {
            // the account a verified transaction unlocks; a transaction already bound to another account is refused
            let txn = s(b, "txn");
            if txn.is_empty() || hid.is_empty() {
                return json!({"err": 1, "code": "bad_input"});
            }
            match db.purchases().txn().find(&txn) {
                Some(p) if p.hid != hid => Ok(json!({"err": 1, "code": "purchase_other_account", "key": "purchase_other_account", "msg": "This purchase belongs to another company."})),
                Some(p) if p.refunded.is_some() => Ok(json!({"err": 1, "code": "purchase_refunded", "key": "purchase_refunded", "msg": "This purchase was refunded."})),
                Some(_) => Ok(json!({"err": 0, "new": false})),
                None => {
                    db.purchases().insert(Purchases { txn, hid: hid.clone(), platform: s(b, "platform"), at: iso(now), refunded: None });
                    Ok(json!({"err": 0, "new": true}))
                }
            }
        }
        "purchase_refund" => {
            // a refund: the transaction (or the account's purchase) is marked; the answer names the account and the transaction
            let txn = s(b, "txn");
            // without a transaction (moderator action): the newest purchase of the company that is not refunded yet
            let row = if !txn.is_empty() {
                db.purchases().txn().find(&txn)
            } else {
                db.purchases().hid().filter(&hid).filter(|p| p.refunded.is_none()).max_by(|a, b| a.at.cmp(&b.at))
            };
            match row {
                None => Ok(json!({"err": 1, "code": "no_purchase"})),
                Some(mut p) => {
                    let already = p.refunded.is_some();
                    if !already {
                        p.refunded = Some(iso(now));
                        db.purchases().txn().update(p.clone());
                    }
                    Ok(json!({"err": 0, "hid": p.hid, "txn": p.txn, "already": already}))
                }
            }
        }
        "find_name" => Ok(json!({"err": 0, "hid": db.accounts().norm().find(&norm_name(&s(b, "name"))).map(|a| a.hid)})),
        "account" => Ok(match db.accounts().hid().find(&hid) {
            Some(a) => json!({"err": 0, "hid": a.hid, "name": a.name, "created_at": a.created_at}),
            None => json!({"err": 1, "code": "no_account"}),
        }),
        "pw_hash" => {
            let h = if hid.is_empty() { db.accounts().norm().find(&norm_name(&s(b, "name"))).map(|a| a.hid).unwrap_or_default() } else { hid.clone() };
            Ok(json!({"err": 0, "hid": h, "hash": db.player_auth().hid().find(&h).map(|p| p.pw_hash), "linked": has_method(db, &h), "exists": db.accounts().hid().find(&h).is_some(),
                      "banned": active_ban(db, now, &h).map(|x| ban_error(&x))}))
        }
        "reviewer_login" => {
            // the store reviewers sign in with name and password: the account, its ban, and a deletion in progress cancelled
            let Some(a) = db.accounts().norm().find(&norm_name(&s(b, "name"))) else { return json!({"err": 0, "found": false}) };
            if let Some(ban) = active_ban(db, now, &a.hid) {
                return json!({"err": 0, "found": true, "hid": a.hid, "banned": ban_error(&ban)});
            }
            let cancelled = a.delete_at.is_some();
            let h = a.hid.clone();
            if cancelled {
                let mut a2 = a;
                a2.delete_at = None;
                db.accounts().hid().update(a2);
            }
            Ok(json!({"err": 0, "found": true, "hid": h, "deletionCancelled": cancelled}))
        }
        "signin" => signin(db, now, b),
        "link" => link(db, now, b),
        "status" => Ok(status(db, &hid)),
        "unlink" => unlink(db, &hid, &s(b, "provider")),
        "info" => Ok(info(db, now, &hid)),
        "rename_check" => rename_check(db, &hid, &s(b, "name")),
        "rename_commit" => rename_commit(db, &hid, &s(b, "name")),
        "delete" => Ok(delete_account(db, now, &hid)),
        "purge" => {
            purge(db, &hid);
            Ok(json!({"err": 0}))
        }
        "cancel_delete" => {
            if let Some(mut a) = db.accounts().hid().find(&hid) {
                a.delete_at = None;
                db.accounts().hid().update(a);
            }
            Ok(json!({"err": 0}))
        }
        "due_deletions" => {
            let t = iso(now);
            Ok(json!({"err": 0, "hids": db.accounts().iter().filter(|a| a.delete_at.as_deref().map(|d| d <= t.as_str()).unwrap_or(false)).map(|a| a.hid).collect::<Vec<_>>()}))
        }
        "legal_accept" => legal_accept(db, now, &hid, &s(b, "version")),
        "contact" => Ok(contact(db, now, b)),
        "device" => device(db, now, &hid, &s(b, "device")),
        "signal" => app_signal(db, now, &hid, b),
        "signal_add" => {
            signal(db, now, &hid, &s(b, "kind"), &s(b, "detail"), b["lat"].as_f64(), b["lng"].as_f64(), &s(b, "context"));
            Ok(json!({"err": 0}))
        }
        "report" => report(db, now, &hid, b),
        "identity_lookup" => Ok(json!({"err": 0, "hid": identity_of(db, &s(b, "provider"), &s(b, "sub")).map(|i| i.hid)})),
        "store_keep" => {
            let key = format!("{}|{}", hid, s(b, "platform"));
            let row = StoreProofs { key: key.clone(), hid: hid.clone(), platform: s(b, "platform"), verdict: s(b, "verdict"), checked_at: iso(now) };
            if db.store_proofs().key().find(&key).is_some() { db.store_proofs().key().update(row); } else { db.store_proofs().insert(row); }
            Ok(json!({"err": 0}))
        }
        "nonce_new" => {
            let t = b["now_f"].as_f64().unwrap_or(0.0);
            for n in db.store_nonces().iter().filter(|n| n.until < t).map(|n| n.nonce).collect::<Vec<_>>() {
                db.store_nonces().nonce().delete(&n);
            }
            db.store_nonces().insert(StoreNonces { nonce: s(b, "nonce"), until: t + 300.0 });
            Ok(json!({"err": 0}))
        }
        "nonce_take" => {
            let t = b["now_f"].as_f64().unwrap_or(0.0);
            let ok = match db.store_nonces().nonce().find(&s(b, "nonce")) {
                Some(n) if n.until >= t => true,
                _ => false,
            };
            if ok { db.store_nonces().nonce().delete(&s(b, "nonce")); }
            Ok(json!({"err": 0, "ok": ok}))
        }
        "integ_challenge" => {
            let r = db.co_integrity().hid().find(&hid);
            let wait_h = if r.as_ref().map(|r| r.ok != 0).unwrap_or(false) { 24 } else { 1 };
            let recent = r.as_ref().and_then(|r| r.checked_at.as_deref()).and_then(parse_iso).map(|c| (now - c) < wait_h * 3_600_000_000).unwrap_or(false);
            let due = b["configured"].as_bool().unwrap_or(false) && !EXEMPT.contains(&name_of(db, &hid).as_str()) && !recent;
            if !due {
                return json!({"err": 0, "due": false});
            }
            let nonce = s(b, "nonce");
            let until = b["now_f"].as_f64().unwrap_or(0.0) + 300.0;
            match r {
                Some(mut r) => { r.nonce = Some(nonce.clone()); r.nonce_until = Some(until); db.co_integrity().hid().update(r); }
                None => { db.co_integrity().insert(CoIntegrity { hid: hid.clone(), ok: 0, problems: "[]".to_string(), verdict: "{}".to_string(), checked_at: None, nonce: Some(nonce.clone()), nonce_until: Some(until), locked: 0 }); }
            }
            Ok(json!({"err": 0, "due": true, "nonce": nonce}))
        }
        "integ_nonce_take" => {
            let t = b["now_f"].as_f64().unwrap_or(0.0);
            let token_given = b["token_given"].as_bool().unwrap_or(false);
            match db.co_integrity().hid().find(&hid) {
                Some(mut r) if token_given && r.nonce.as_deref().map(|n| !n.is_empty() && n == s(b, "nonce")).unwrap_or(false) && r.nonce_until.unwrap_or(0.0) >= t => {
                    r.nonce = None;
                    db.co_integrity().hid().update(r);
                    Ok(json!({"err": 0}))
                }
                _ => Err(gerr("bad_nonce", "Try again", "try_again", json!({}))),
            }
        }
        "integ_store" => {
            let problems = b["problems"].as_array().cloned().unwrap_or_default();
            let mut r = db.co_integrity().hid().find(&hid).unwrap_or(CoIntegrity { hid: hid.clone(), ok: 0, problems: "[]".to_string(), verdict: "{}".to_string(), checked_at: None, nonce: None, nonce_until: None, locked: 0 });
            let exists = db.co_integrity().hid().find(&hid).is_some();
            r.ok = if problems.is_empty() { 1 } else { 0 };
            r.problems = Value::Array(problems.clone()).to_string();
            r.verdict = s(b, "verdict");
            r.checked_at = Some(iso(now));
            r.locked = if !problems.is_empty() && b["locks"].as_bool().unwrap_or(false) { 1 } else { 0 };
            if exists { db.co_integrity().hid().update(r); } else { db.co_integrity().insert(r); }
            if !problems.is_empty() {
                let d = problems.iter().map(|p| p.as_str().unwrap_or("").to_string()).collect::<Vec<_>>().join(", ");
                signal(db, now, &hid, "integrity", &d, None, None, &s(b, "context"));
            }
            Ok(json!({"err": 0}))
        }
        "attest_challenge" => {
            let t = b["now_f"].as_f64().unwrap_or(0.0);
            for c in db.app_attest_challenges().iter().filter(|c| c.expires < t).map(|c| c.challenge).collect::<Vec<_>>() {
                db.app_attest_challenges().challenge().delete(&c);
            }
            db.app_attest_challenges().insert(AppAttestChallenges { challenge: s(b, "challenge"), expires: t + 300.0 });
            Ok(json!({"err": 0}))
        }
        "attest_take" => {
            let t = b["now_f"].as_f64().unwrap_or(0.0);
            let c = s(b, "challenge");
            let ok = db.app_attest_challenges().challenge().find(&c).map(|r| r.expires >= t).unwrap_or(false);
            db.app_attest_challenges().challenge().delete(&c);
            Ok(json!({"err": 0, "ok": ok}))
        }
        "attest_store" => {
            let row = AppAttestKeys { key_id: s(b, "key_id"), hid: hid.clone(), point: s(b, "point"), created: iso(now), counter: 0 };
            match db.app_attest_keys().key_id().find(&s(b, "key_id")) {
                Some(_) => { db.app_attest_keys().key_id().update(row); }
                None => { db.app_attest_keys().insert(row); }
            }
            Ok(json!({"err": 0}))
        }
        "attest_keys" => Ok(json!({"err": 0, "keys": db.app_attest_keys().hid().filter(&hid).map(|k| json!({"key_id": k.key_id, "point": k.point, "counter": k.counter})).collect::<Vec<_>>(),
                                   "reviewer": EXEMPT.contains(&name_of(db, &hid).as_str())})),
        "attest_counters" => {
            for u in b["updates"].as_array().cloned().unwrap_or_default() {
                if let Some(mut k) = db.app_attest_keys().key_id().find(&u["key_id"].as_str().unwrap_or("").to_string()) {
                    let c = u["counter"].as_i64().unwrap_or(0);
                    if c > k.counter {
                        k.counter = c;
                        db.app_attest_keys().key_id().update(k);
                    }
                }
            }
            Ok(json!({"err": 0}))
        }
        "set_password" => {
            // the owner's tool (tools/id_admin.py): the password hash of an account (the store reviewers sign in with a password)
            if db.accounts().hid().find(&hid).is_none() {
                return gerr("no_player", "Player not found", "player_not_found", json!({}));
            }
            let row = PlayerAuth { hid: hid.clone(), pw_hash: s(b, "hash"), updated_at: now / 1_000_000 };
            if db.player_auth().hid().find(&hid).is_some() { db.player_auth().hid().update(row); } else { db.player_auth().insert(row); }
            Ok(json!({"err": 0}))
        }
        "lease" => {
            let (name, holder) = (s(b, "name"), s(b, "holder"));
            let t = b["now_f"].as_f64().unwrap_or(0.0);
            let ttl = b["ttl"].as_f64().unwrap_or(30.0);
            let row = WorkerLease { name: name.clone(), holder: holder.clone(), until: t + ttl };
            let held = match db.worker_lease().name().find(&name) {
                Some(l) if l.holder != holder && l.until > t => false,
                Some(_) => { db.worker_lease().name().update(row); true }
                None => { db.worker_lease().insert(row); true }
            };
            Ok(json!({"err": 0, "held": held}))
        }
        "stats_add" => {
            let day = iso(now)[..10].to_string();
            for r in b["rows"].as_array().cloned().unwrap_or_default() {
                let path = r["path"].as_str().unwrap_or("").to_string();
                let key = format!("{}|{}", day, path);
                let (n, t, mx) = (r["calls"].as_i64().unwrap_or(0), r["ms_total"].as_f64().unwrap_or(0.0), r["ms_max"].as_f64().unwrap_or(0.0));
                match db.req_stats().key().find(&key) {
                    Some(mut x) => { x.calls += n; x.ms_total += t; if mx > x.ms_max { x.ms_max = mx; } x.refused += r["refused"].as_i64().unwrap_or(0); db.req_stats().key().update(x); }
                    None => { db.req_stats().insert(ReqStats { key, day: day.clone(), path, calls: n, ms_total: t, ms_max: mx, refused: r["refused"].as_i64().unwrap_or(0) }); }
                }
            }
            let old = iso(now - 30 * 86_400_000_000)[..10].to_string();
            for k in db.req_stats().iter().filter(|x| x.day < old).map(|x| x.key).collect::<Vec<_>>() {
                db.req_stats().key().delete(&k);
            }
            Ok(json!({"err": 0}))
        }
        "stats_get" => {
            let days = b["days"].as_i64().unwrap_or(1).clamp(1, 30);
            let since = iso(now - (days - 1) * 86_400_000_000)[..10].to_string();
            let mut agg: std::collections::BTreeMap<String, (i64, f64, f64, i64)> = std::collections::BTreeMap::new();
            for x in db.req_stats().iter().filter(|x| x.day >= since) {
                let e = agg.entry(x.path.clone()).or_default();
                e.0 += x.calls;
                e.1 += x.ms_total;
                if x.ms_max > e.2 { e.2 = x.ms_max; }
                e.3 += x.refused;
            }
            let r1 = |v: f64| (v * 10.0).round() / 10.0;
            let mut rows: Vec<(String, (i64, f64, f64, i64))> = agg.into_iter().collect();
            rows.sort_by(|a, b| b.1 .0.cmp(&a.1 .0));
            Ok(json!({"err": 0, "stats": rows.iter().map(|(p, (n, t, mx, rf))| json!({"path": p, "calls": n, "avgMs": if *n > 0 { r1(t / *n as f64) } else { 0.0 }, "maxMs": r1(*mx), "totalS": r1(t / 1000.0), "refused": rf})).collect::<Vec<_>>()}))
        }
        "mod_context" => {
            let id = b["id"].as_u64().unwrap_or(0);
            Ok(match db.risk_context().id().find(id) {
                Some(c) => json!({"err": 0, "ts": c.ts, "context": serde_json::from_str::<Value>(&c.context).unwrap_or(Value::Null)}),
                None => json!({"err": 0, "context": Value::Null}),
            })
        }
        "mod_flags" => Ok(crate::identity_mod::mod_flags(db, b)),
        "mod_reports" => Ok(crate::identity_mod::mod_reports(db, now, b)),
        "mod_company_core" => Ok(crate::identity_mod::mod_company(db, now, &hid)),
        "mod_act" => crate::identity_mod::mod_act(db, now, b),
        "mod_prune" => Ok(crate::identity_mod::prune(db, now)),
        "name_problem" => Ok(json!({"err": 0, "problem": crate::names::name_problem(&s(b, "name"))})),
        "import" => Ok(crate::identity_import::import(db, b)),
        "create" => create_company(db, now, &hid, &s(b, "name")).map(|_| json!({"err": 0})),
        _ => Err(gerr("bad_input", "Unknown operation", "bad_input", json!({}))),
    };
    match r {
        Ok(v) => v,
        Err(e) => e,
    }
}
