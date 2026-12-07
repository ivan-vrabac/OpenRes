//! The moderators' part of the identity database (a port of systems/moderation.py): the lists of the moderator page, a company's full picture,
//! and the actions. Public ids and game data live in the player shards: the answers carry placeholders ("hid:<hid>" in pid fields, "campus:<hid>")
//! that the gateway fills in from the shards.
use crate::game::*;
use crate::identity::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};
use std::collections::BTreeMap;

pub const RETENTION: [(&str, &str, i64, i64); 5] = [
    ("reports", "Reports (with the reported text)", 365, 365),
    ("ended_bans", "Ended bans", 365, 365),
    ("mod_log", "Moderation log", 365, 365),
    ("contact", "Contact messages", 365, 365),
    ("cheat_signals", "Cheat signals (jumps, device checks, fake GPS)", 365, 365),
];
const RETENTION_MIN: i64 = 30;

fn name_of(db: &Local, hid: &str) -> String {
    db.accounts().hid().find(&hid.to_string()).map(|a| a.name).unwrap_or_else(|| "(deleted)".to_string())
}

fn pid_ph(hid: &str) -> String {
    format!("hid:{}", hid)
}

fn retention_days(db: &Local, key: &str) -> i64 {
    let (_, default, most) = RETENTION.iter().find(|r| r.0 == key).map(|r| (r.1, r.2, r.3)).unwrap();
    let v = db.mod_settings().key().find(&format!("retention.{}", key)).and_then(|r| r.value.parse::<i64>().ok()).unwrap_or(default);
    v.min(most).max(RETENTION_MIN)
}

fn risk_of(kinds: &BTreeMap<String, i64>, same_phone: i64, integrity_ok: Option<bool>) -> (i64, &'static str) {
    let mut pts: i64 = kinds.iter().map(|(k, n)| match k.as_str() { "teleport" => 3, "mock_gps" => 5, "integrity" => 4, _ => 1 } * n).sum::<i64>() + 2 * same_phone;
    if integrity_ok == Some(false) {
        pts += 5;
    }
    (pts, if pts >= 15 { "high" } else if pts >= 5 { "medium" } else { "low" })
}

fn same_device_count(db: &Local, hid: &str) -> i64 {
    let mut others = std::collections::HashSet::new();
    for d in db.player_devices().hid().filter(&hid.to_string()) {
        for o in db.player_devices().device().filter(&d.device) {
            if o.hid != hid {
                others.insert(o.hid);
            }
        }
    }
    others.len() as i64
}

fn contains_ci(hay: &str, needle: &str) -> bool {
    hay.to_ascii_lowercase().contains(&needle.to_ascii_lowercase())
}

pub fn mod_reports(db: &Local, now: i64, b: &Value) -> Value {
    let status = if b["status"].is_null() || b["status"].as_str() == Some("") { "open".to_string() } else { b["status"].as_str().unwrap_or("open").to_string() };
    let t = iso(now);
    let mut reps: Vec<Reports> = db.reports().iter().filter(|r| r.status == status).collect();
    reps.sort_by(|a, b| b.id.cmp(&a.id));
    let reports: Vec<Value> = reps.iter().take(200).map(|r| json!({"id": r.id, "ts": r.ts, "kind": r.kind, "reason": r.reason, "note": r.note, "text": Value::Null, "messageId": Value::Null,
        "status": r.status, "reporter": name_of(db, &r.reporter_hid), "target": name_of(db, &r.target_hid), "targetPid": pid_ph(&r.target_hid), "targetBan": ban_json(&active_ban(db, now, &r.target_hid))})).collect();
    let mut msgs: Vec<ContactMessages> = db.contact_messages().iter().collect();
    msgs.sort_by(|a, b| b.id.cmp(&a.id));
    let contact: Vec<Value> = msgs.iter().filter(|c| c.handled == 0).take(100).map(|c| json!({"id": c.id, "ts": c.ts, "topic": c.topic, "reply_to": c.reply_to, "company": c.company, "message": c.message, "handled": c.handled})).collect();
    let done_contact: Vec<Value> = msgs.iter().filter(|c| c.handled == 1).take(30).map(|c| json!({"id": c.id, "ts": c.ts, "topic": c.topic, "reply_to": c.reply_to, "message": c.message})).collect();
    let mut all: Vec<Reports> = db.reports().iter().filter(|r| r.status != "open").collect();
    all.sort_by(|a, b| b.id.cmp(&a.id));
    let done_reports: Vec<Value> = all.iter().take(30).map(|r| json!({"id": r.id, "ts": r.ts, "reason": r.reason, "status": r.status, "action": r.action, "target": name_of(db, &r.target_hid)})).collect();
    let q = b["q"].as_str().unwrap_or("").trim().to_string();
    let mut accs: Vec<Accounts> = db.accounts().iter().filter(|a| contains_ci(&a.name, &q)).collect();
    accs.sort_by(|a, b| b.created_at.cmp(&a.created_at));
    let companies: Vec<Value> = accs.iter().take(200).map(|a| json!({"name": a.name, "pid": pid_ph(&a.hid), "created": a.created_at, "banned": active_ban(db, now, &a.hid).is_some()})).collect();
    let mut logs: Vec<ModLog> = db.mod_log().iter().collect();
    logs.sort_by(|a, b| b.id.cmp(&a.id));
    let log: Vec<Value> = logs.iter().take(100).map(|l| json!({"ts": l.ts, "action": l.action, "target": l.target, "detail": l.detail})).collect();
    let mut bans: Vec<PlayerBans> = db.player_bans().iter().filter(|x| x.until.as_deref().map(|u| u > t.as_str()).unwrap_or(true)).collect();
    bans.sort_by(|a, b| b.ts.cmp(&a.ts));
    let bans_out: Vec<Value> = bans.iter().map(|x| json!({"target": name_of(db, &x.hid), "pid": pid_ph(&x.hid), "kind": x.kind, "until": x.until, "reason": x.reason})).collect();
    // phones used by more than one company
    let mut by_dev: BTreeMap<String, Vec<PlayerDevices>> = BTreeMap::new();
    for d in db.player_devices().iter() {
        by_dev.entry(d.device.clone()).or_default().push(d);
    }
    let mut shared_raw: Vec<(String, Vec<PlayerDevices>)> = by_dev.into_iter().filter(|(_, v)| v.iter().map(|d| d.hid.clone()).collect::<std::collections::HashSet<_>>().len() > 1).collect();
    shared_raw.sort_by(|a, b| b.1.iter().map(|d| d.last_seen.clone()).max().cmp(&a.1.iter().map(|d| d.last_seen.clone()).max()));
    let shared: Vec<Value> = shared_raw.iter().take(100).map(|(dev, v)| {
        let mut v = v.clone();
        v.sort_by(|a, b| b.last_seen.cmp(&a.last_seen));
        json!({"device": dev.chars().take(10).collect::<String>(), "companies": v.iter().map(|r| json!({"name": name_of(db, &r.hid), "pid": pid_ph(&r.hid), "lastSeen": r.last_seen})).collect::<Vec<_>>()})
    }).collect();
    let mut ended: Vec<PlayerBans> = db.player_bans().iter().filter(|x| x.until.as_deref().map(|u| u <= t.as_str()).unwrap_or(false)).collect();
    ended.sort_by(|a, b| b.until.cmp(&a.until));
    let ended_out: Vec<Value> = ended.iter().take(100).map(|x| json!({"target": name_of(db, &x.hid), "pid": pid_ph(&x.hid), "until": x.until, "reason": x.reason})).collect();
    // suspects: companies with cheat signals nobody has looked at yet
    let mut groups: BTreeMap<String, (i64, String)> = BTreeMap::new();
    let mut kinds_of: BTreeMap<String, BTreeMap<String, i64>> = BTreeMap::new();
    for s in db.cheat_signals().iter().filter(|s| s.reviewed == 0) {
        let g = groups.entry(s.hid.clone()).or_insert((0, String::new()));
        g.0 += 1;
        if s.ts > g.1 {
            g.1 = s.ts.clone();
        }
        *kinds_of.entry(s.hid.clone()).or_default().entry(s.kind.clone()).or_insert(0) += 1;
    }
    let mut gl: Vec<(String, (i64, String))> = groups.into_iter().collect();
    gl.sort_by(|a, b| b.1 .0.cmp(&a.1 .0).then(b.1 .1.cmp(&a.1 .1)));
    let mut suspects: Vec<(i64, Value)> = gl.iter().take(200).map(|(hid, (n, last))| {
        let kinds = kinds_of.get(hid).cloned().unwrap_or_default();
        let ig = db.co_integrity().hid().find(hid).map(|r| r.ok != 0);
        let same = same_device_count(db, hid);
        let (pts, level) = risk_of(&kinds, same, ig);
        (pts, json!({"name": name_of(db, hid), "pid": pid_ph(hid), "signals": n, "last": last, "kinds": kinds, "risk": pts, "riskLevel": level,
                     "campus": format!("campus:{}", hid), "integrityOk": ig, "sameDevice": same, "banned": active_ban(db, now, hid).is_some()}))
    }).collect();
    suspects.sort_by(|a, b| b.0.cmp(&a.0));
    let mut arch: BTreeMap<String, (i64, String)> = BTreeMap::new();
    for s in db.cheat_signals().iter().filter(|s| s.reviewed == 1) {
        let g = arch.entry(s.hid.clone()).or_insert((0, String::new()));
        g.0 += 1;
        if s.ts > g.1 {
            g.1 = s.ts.clone();
        }
    }
    let mut al: Vec<(String, (i64, String))> = arch.into_iter().collect();
    al.sort_by(|a, b| b.1 .1.cmp(&a.1 .1));
    let archived: Vec<Value> = al.iter().take(100).map(|(hid, (n, last))| json!({"name": name_of(db, hid), "pid": pid_ph(hid), "signals": n, "last": last})).collect();
    let retention: Vec<Value> = RETENTION.iter().map(|(k, label, d, most)| json!({"key": k, "label": label, "days": retention_days(db, k), "min": RETENTION_MIN, "max": most, "default": d})).collect();
    json!({"err": 0, "reports": reports, "contact": contact, "bans": bans_out, "sharedDevices": shared, "companies": companies, "doneContact": done_contact, "doneReports": done_reports,
           "log": log, "endedBans": ended_out, "suspects": suspects.into_iter().map(|x| x.1).collect::<Vec<_>>(), "archivedSignals": archived, "retention": retention})
}

/// the identity part of a company's full picture (the game part comes from its shard)
pub fn mod_company(db: &Local, now: i64, hid: &str) -> Value {
    let ig = db.co_integrity().hid().find(&hid.to_string());
    let mut devs: Vec<PlayerDevices> = db.player_devices().hid().filter(&hid.to_string()).collect();
    devs.sort_by(|a, b| b.last_seen.cmp(&a.last_seen));
    let devices: Vec<Value> = devs.iter().map(|d| {
        let others: Vec<Value> = db.player_devices().device().filter(&d.device).filter(|o| o.hid != hid).map(|o| json!({"name": name_of(db, &o.hid), "pid": pid_ph(&o.hid)})).collect();
        json!({"device": d.device.chars().take(10).collect::<String>(), "first": d.first_seen, "last": d.last_seen, "others": others})
    }).collect();
    let mut sigs: Vec<CheatSignals> = db.cheat_signals().hid().filter(&hid.to_string()).collect();
    sigs.sort_by(|a, b| b.id.cmp(&a.id));
    let signals: Vec<Value> = sigs.iter().take(300).map(|s| json!({"id": s.id, "ts": s.ts, "kind": s.kind, "detail": s.detail, "lat": s.lat, "lng": s.lng, "reviewed": s.reviewed,
                                                                    "hasContext": db.risk_context().id().find(s.id).is_some()})).collect();
    let mut reps: Vec<Reports> = db.reports().target_hid().filter(&hid.to_string()).collect();
    reps.sort_by(|a, b| b.id.cmp(&a.id));
    let reports: Vec<Value> = reps.iter().take(50).map(|r| json!({"ts": r.ts, "reason": r.reason, "note": r.note, "status": r.status, "by": name_of(db, &r.reporter_hid)})).collect();
    let mut ids: Vec<AuthIdentities> = db.auth_identities().hid().filter(&hid.to_string()).collect();
    ids.sort_by(|a, b| a.created_at.cmp(&b.created_at));
    let mut accounts: Vec<Value> = ids.iter().map(|r| json!({"provider": r.provider, "email": r.email.clone().unwrap_or_default(), "subject": format!("{}\u{2026}", r.subject.chars().take(6).collect::<String>()), "since": r.created_at})).collect();
    if db.player_auth().hid().find(&hid.to_string()).is_some() {
        accounts.push(json!({"provider": "password", "email": "", "subject": "", "since": Value::Null}));
    }
    let store: Vec<Value> = db.store_proofs().hid().filter(&hid.to_string()).map(|r| json!({"platform": r.platform, "verdict": r.verdict, "at": r.checked_at})).collect();
    // the full game purchases of the company (owner 2026-12-07: purchases and refunds on the moderator page)
    let mut pur: Vec<crate::identity::Purchases> = db.purchases().hid().filter(&hid.to_string()).collect();
    pur.sort_by(|a, b| b.at.cmp(&a.at));
    let purchases: Vec<Value> = pur.iter().map(|p| {
        let id = p.txn.split_once(':').map(|(_, t)| t).unwrap_or(&p.txn);
        json!({"platform": p.platform, "txn": id.chars().take(14).collect::<String>(), "at": p.at, "refunded": p.refunded})
    }).collect();
    json!({"err": 0, "reports": reports, "devices": devices, "signals": signals, "accounts": accounts, "store": store, "purchases": purchases, "ban": ban_json(&active_ban(db, now, hid)),
           "integrity": ig.map(|r| json!({"ok": r.ok != 0, "problems": r.problems, "verdict": r.verdict, "at": r.checked_at})), "name": name_of(db, hid)})
}

/// the checks and changes of a moderator's action that belong to the identity database; `n` is what the shard wipe removed (wipe)
pub fn mod_act(db: &Local, now: i64, b: &Value) -> Result<Value, Value> {
    let s = |k: &str| b[k].as_str().unwrap_or("").to_string();
    let action = s("action");
    let rid = s("report").trim().parse::<u64>().unwrap_or(0);
    let r = if rid != 0 { db.reports().id().find(rid) } else { None };
    let target = match &r {
        Some(r) => Some(r.target_hid.clone()),
        None => Some(s("target")).filter(|t| !t.is_empty()),
    };
    let hours = s("hours").trim().parse::<f64>().ok().filter(|h| *h != 0.0);
    let hours_text = s("hours");
    let mut reason: String = {
        let given = s("reason");
        let base = if given.is_empty() { r.as_ref().map(|r| r.reason.clone()).unwrap_or_default() } else { given };
        base.trim().chars().take(200).collect()
    };
    let bad = |msg: &str, key: &str| Err(gerr("bad_input", msg, key, json!({})));
    let t = iso(now);
    let mut renamed: Option<(String, String)> = None;
    match (action.as_str(), &target) {
        ("ban", Some(t)) => set_ban(db, now, t, hours, &reason),
        ("unban", Some(t)) => {
            let _ = db.player_bans().hid().delete(t);
        }
        ("rename", Some(t)) => {
            let new = s("name").trim().to_string();
            if let Some(problem) = crate::names::name_problem(&new) {
                let f = crate::names::problem_fields(&problem);
                return Err(gerr("invalid_name", &problem, f["key"].as_str().unwrap_or(""), f["params"].clone()));
            }
            if let Some(o) = db.accounts().norm().find(&norm_name(&new)) {
                if &o.hid != t {
                    return Err(gerr("name_taken", "That company name is taken", "that_company_name_is_taken", json!({})));
                }
            }
            let old = name_of(db, t);
            if let Some(mut a) = db.accounts().hid().find(t) {
                a.name = new.clone();
                a.norm = norm_name(&new);
                db.accounts().hid().update(a);
            }
            renamed = Some((old.clone(), new.clone()));
            reason = format!("was {}", old);
        }
        ("contact_done", _) | ("contact_reopen", _) => {
            if let Some(mut c) = db.contact_messages().id().find(s("contact").trim().parse::<u64>().unwrap_or(0)) {
                c.handled = if action == "contact_done" { 1 } else { 0 };
                db.contact_messages().id().update(c);
            }
        }
        ("report_reopen", _) if r.is_some() => {
            let mut x = r.clone().unwrap();
            x.status = "open".to_string();
            x.action = None;
            x.handled_at = None;
            db.reports().id().update(x);
        }
        ("signals_done", Some(t)) | ("signals_reopen", Some(t)) => {
            for mut sg in db.cheat_signals().hid().filter(t).collect::<Vec<_>>() {
                sg.reviewed = if action == "signals_done" { 1 } else { 0 };
                db.cheat_signals().id().update(sg);
            }
        }
        ("wipe", Some(t)) => {
            if s("confirm") != name_of(db, t) {
                return bad("Type the company name to confirm", "type_the_company_name_to_confirm");
            }
            if b["n"].is_null() {
                return Ok(json!({"err": 0, "pending": true, "name": name_of(db, t), "target": t}));
            }
            let why = if reason.is_empty() { "cheating".to_string() } else { reason.clone() };
            set_ban(db, now, t, None, &why);
            for mut sg in db.cheat_signals().hid().filter(t).collect::<Vec<_>>() {
                sg.reviewed = 1;
                db.cheat_signals().id().update(sg);
            }
            reason = format!("{}, banned for good, {} rows of game data removed", why, b["n"].as_i64().unwrap_or(0));
        }
        ("delete_all", Some(t)) => {
            // erasure on request (GDPR): the company name typed again confirms it; the gateway first removes the shard and the market data, then this removes the identity data
            let name = name_of(db, t);
            if s("confirm") != name {
                return bad("Type the company name to confirm", "type_the_company_name_to_confirm");
            }
            if b["n"].is_null() {
                return Ok(json!({"err": 0, "pending": true, "name": name, "target": t}));
            }
            crate::identity::purge(db, t);
            // the moderators' own log keeps no trace of the name: the entries about it are made anonymous, the contact messages it wrote are removed
            for mut l in db.mod_log().iter().filter(|l| l.target == name || l.detail.contains(&name)).collect::<Vec<_>>() {
                if l.target == name { l.target = "(erased)".to_string(); }
                l.detail = l.detail.replace(&name, "(erased)");
                db.mod_log().id().update(l);
            }
            for id in db.contact_messages().iter().filter(|c| !c.company.is_empty() && c.company.to_lowercase() == name.to_lowercase()).map(|c| c.id).collect::<Vec<_>>() {
                db.contact_messages().id().delete(id);
            }
            reason = "all data deleted on request".to_string();
        }
        ("retention", _) => {
            let key = s("key");
            let Some(row) = RETENTION.iter().find(|r| r.0 == key) else { return bad("Unknown setting", "unknown_setting") };
            let days = s("days").trim().parse::<i64>().unwrap_or(0);
            if !(RETENTION_MIN..=row.3).contains(&days) {
                return Err(gerr("bad_input", &format!("Between {} and {} days (longer needs a new privacy policy)", RETENTION_MIN, row.3), "retention_days_range", json!({"min": RETENTION_MIN, "max": row.3})));
            }
            let k = format!("retention.{}", key);
            let v = ModSettings { key: k.clone(), value: days.to_string() };
            if db.mod_settings().key().find(&k).is_some() { db.mod_settings().key().update(v); } else { db.mod_settings().insert(v); }
            reason = format!("{}: {} days", row.1, days);
        }
        ("dismiss", _) => {}
        _ => return bad("Unknown action", "unknown_action"),
    }
    if let Some(r) = &r {
        if action != "report_reopen" {
            let status = if action == "dismiss" { "dismissed" } else { "actioned" };
            if let Some(mut x) = db.reports().id().find(r.id) {
                if x.status == "open" {
                    x.status = status.to_string();
                    x.action = Some(action.clone());
                    x.handled_at = Some(t.clone());
                    db.reports().id().update(x);
                }
            }
        }
    }
    let what = match &target {
        Some(t) => name_of(db, t),
        None if !s("contact").is_empty() => format!("message #{}", s("contact")),
        None => String::new(),
    };
    let detail: Vec<String> = [
        if rid != 0 { format!("report #{}", rid) } else { String::new() },
        if !hours_text.is_empty() { format!("{} hours", hours_text) } else { String::new() },
        if action == "ban" && hours_text.is_empty() { "forever".to_string() } else { String::new() },
        reason.clone(),
    ].into_iter().filter(|x| !x.is_empty()).collect();
    db.mod_log().insert(ModLog { id: 0, ts: t, action: action.clone(), target: what, detail: detail.join(" ") });
    Ok(json!({"err": 0, "target": target, "rename": renamed.map(|(o, n)| json!({"old": o, "new": n}))}))
}

/// the flag log (cheat signals of all companies, newest first, kept as long as the "cheat signals" retention): filter by kind, review state, company text, days
pub fn mod_flags(db: &Local, b: &Value) -> Value {
    let kind = b["kind"].as_str().unwrap_or("").to_string();
    let state = b["state"].as_str().unwrap_or("").to_string();
    let q = b["q"].as_str().unwrap_or("").trim().to_string();
    let days = b["days"].as_i64().unwrap_or(30).clamp(1, 400);
    let since = iso(crate::game::parse_iso(b["now"].as_str().unwrap_or("")).unwrap_or(0) - days * 86_400_000_000);
    let mut rows: Vec<CheatSignals> = db.cheat_signals().iter()
        .filter(|s| (kind.is_empty() || s.kind == kind) && (state.is_empty() || (state == "open" && s.reviewed == 0) || (state == "reviewed" && s.reviewed == 1))
            && s.ts.as_str() >= since.as_str() && (q.is_empty() || contains_ci(&name_of(db, &s.hid), &q) || contains_ci(&s.detail, &q)))
        .collect();
    rows.sort_by(|a, b| b.id.cmp(&a.id));
    let total = rows.len();
    let flags: Vec<Value> = rows.iter().take(300).map(|s| json!({"id": s.id, "ts": s.ts, "kind": s.kind, "detail": s.detail, "lat": s.lat, "lng": s.lng, "reviewed": s.reviewed,
        "name": name_of(db, &s.hid), "pid": pid_ph(&s.hid), "hasContext": db.risk_context().id().find(s.id).is_some(), "banned": active_ban(db, 0, &s.hid).is_some()})).collect();
    json!({"err": 0, "total": total, "flags": flags})
}

/// the daily clean-up: everything older than its retention goes
pub fn prune(db: &Local, now: i64) -> Value {
    let cut = |key: &str| iso(now - retention_days(db, key) * 86_400_000_000);
    let (c_rep, c_ban, c_log, c_con, c_sig) = (cut("reports"), cut("ended_bans"), cut("mod_log"), cut("contact"), cut("cheat_signals"));
    for id in db.reports().iter().filter(|r| r.ts < c_rep).map(|r| r.id).collect::<Vec<_>>() { db.reports().id().delete(id); }
    for k in db.player_bans().iter().filter(|b| b.until.as_deref().map(|u| u < c_ban.as_str()).unwrap_or(false)).map(|b| b.key).collect::<Vec<_>>() { db.player_bans().key().delete(&k); }
    for id in db.mod_log().iter().filter(|l| l.ts < c_log).map(|l| l.id).collect::<Vec<_>>() { db.mod_log().id().delete(id); }
    for id in db.contact_messages().iter().filter(|c| c.ts < c_con).map(|c| c.id).collect::<Vec<_>>() { db.contact_messages().id().delete(id); }
    for id in db.cheat_signals().iter().filter(|s| s.ts < c_sig).map(|s| s.id).collect::<Vec<_>>() { db.cheat_signals().id().delete(id); }
    for id in db.risk_context().iter().filter(|c| c.ts < c_sig).map(|c| c.id).collect::<Vec<_>>() { db.risk_context().id().delete(id); }
    json!({"err": 0})
}
