//! Requests that need more than one database or the world generator: hex info/build/switch/owner, survey pictures, and the
//! relay that copies company changes from the player shards to the world databases.
use super::{fnv1a, Cfg};
use crate::mapmerge::{cell_of, cell_shard};
use crate::worldgen::world;
use base64::{engine::general_purpose::STANDARD, Engine};
use serde_json::{json, Value};
use std::collections::{BTreeMap, HashMap};
use std::sync::Arc;

pub fn enc(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    for b in s.bytes() {
        if b.is_ascii_alphanumeric() || matches!(b, b'-' | b'_' | b'.' | b'~') {
            out.push(b as char);
        } else {
            out.push_str(&format!("%{:02X}", b));
        }
    }
    out
}

fn query(params: &[(&str, String)]) -> String {
    params.iter().map(|(k, v)| format!("{}={}", k, enc(v))).collect::<Vec<_>>().join("&")
}

pub fn shard_db(cfg: &Cfg, hid: &str) -> String {
    format!("openres-s{}", fnv1a(hid) % cfg.shards)
}

/// one call to a route of a database; the answer parsed (None: unreachable or not JSON)
pub async fn call(cfg: &Cfg, db: &str, route: &str, post: bool, params: &[(&str, String)], body: Option<String>) -> Option<Value> {
    let url = format!("{}/v1/database/{}/route/{}?{}", cfg.stdb, db, route, query(params));
    let mut rq = if post { cfg.client.post(&url) } else { cfg.client.get(&url) };
    if let Some(b) = body {
        rq = rq.body(b);
    }
    let r = rq.send().await.ok()?;
    if r.status() != reqwest::StatusCode::OK {
        return None;
    }
    serde_json::from_str(&r.text().await.ok()?).ok()
}

fn upstream() -> String {
    r#"{"err":1,"code":"upstream"}"#.to_string()
}

fn bad_input(msg: &str) -> String {
    json!({"err": 1, "code": "bad_input", "key": "bad_input", "msg": msg}).to_string()
}

/// float_arg of the Python server
fn float_arg(v: Option<&String>, name: &str, default: Option<f64>, lo: f64, hi: f64) -> Result<f64, String> {
    let x = match v.map(|s| s.trim()).filter(|s| !s.is_empty()) {
        Some(s) => s.parse::<f64>().ok(),
        None => default,
    };
    match x {
        Some(x) if x.is_finite() => {
            if x < lo || x > hi {
                Err(bad_input(&format!("{} out of range", name)))
            } else {
                Ok(x)
            }
        }
        _ => Err(bad_input(&format!("Invalid {}", name))),
    }
}

/// {op: {item: quality}} of a point: what could be built there (company.options_at)
fn options_at(lat: f64, lng: f64) -> Value {
    let w = world();
    let (found, sun, wind) = w.at(lat, lng);
    let mut out = serde_json::Map::new();
    for (op, items) in &w.ops {
        let mut m = serde_json::Map::new();
        for (item, _tier, _rate) in items {
            let q = if *item == w.energy {
                if op == "solar_farm" { sun } else { wind }
            } else {
                found.iter().find(|(i, _)| i == item).map(|(_, q)| *q).unwrap_or(0)
            };
            if q > 0 {
                m.insert(item.clone(), json!(q));
            }
        }
        if !m.is_empty() {
            out.insert(op.clone(), Value::Object(m));
        }
    }
    Value::Object(out)
}

fn quality_of(options: &Value, op: &str, item: &str) -> i64 {
    options[op][item].as_i64().unwrap_or(0)
}

async fn blocking<T: Send + 'static>(f: impl FnOnce() -> T + Send + 'static) -> T {
    tokio::task::spawn_blocking(f).await.unwrap()
}

pub async fn hex_info(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let lat = match float_arg(f.get("lat"), "lat", None, -90.0, 90.0) { Ok(v) => v, Err(e) => return e };
    let lng = match float_arg(f.get("lng"), "lng", None, -180.0, 180.0) { Ok(v) => v, Err(e) => return e };
    let options = blocking(move || options_at(lat, lng)).await;
    let terrain = json!({"options": options}).to_string();
    match call(cfg, &shard_db(cfg, hid), "hex_info", false, &[("hid", hid.to_string()), ("terrain", terrain)], None).await {
        Some(v) => v.to_string(),
        None => upstream(),
    }
}

fn err_of(v: &Value) -> bool {
    v["err"].as_i64().unwrap_or(1) != 0
}

/// the other world databases that own a 0.1 degree cell within `metres` of the spot: their nearby hexes, for the overlap check
async fn neighbours(cfg: &Cfg, lat: f64, lng: f64, own: u64, metres: f64) -> Value {
    let dlat = metres / 111_320.0;
    let dlng = dlat / lat.to_radians().cos().max(0.01);
    let mut shards: Vec<u64> = [(lat - dlat, lng - dlng), (lat - dlat, lng + dlng), (lat + dlat, lng - dlng), (lat + dlat, lng + dlng)]
        .iter().map(|(a, b)| cell_shard(cell_of(*a, *b), cfg.world)).filter(|k| *k != own).collect();
    shards.sort();
    shards.dedup();
    let mut rows = vec![];
    for k in shards {
        if let Some(Value::Array(a)) = call(cfg, &format!("openres-w{}", k), "nearby", false, &[("lat", lat.to_string()), ("lng", lng.to_string()), ("m", metres.to_string())], None).await {
            rows.extend(a);
        }
    }
    Value::Array(rows)
}

fn now_param(cfg: &Cfg, f: &HashMap<String, String>) -> Vec<(&'static str, String)> {
    match (cfg.allow_now, f.get("now")) {
        (true, Some(n)) => vec![("now", n.clone())],
        _ => vec![],
    }
}

/// waits (at most 2.5 s, never fails) until the relay has copied this company's last change to the world databases: its row in
/// the player shard's outbox is behind the relay cursor again. Only a wait: nothing is written.
async fn wait_relayed(cfg: &Cfg, shard: &str, hid: &str) {
    let deadline = std::time::Instant::now() + std::time::Duration::from_millis(2500);
    loop {
        let Some(cur) = call(cfg, shard, "relay_cursor", true, &[], None).await.and_then(|v| v["cursor"].as_u64()) else { return };
        let Some(Value::Array(rows)) = call(cfg, shard, "outbox", false, &[("since", cur.to_string()), ("limit", "200".to_string())], None).await else { return };
        if !rows.iter().any(|r| r["hid"].as_str() == Some(hid)) || std::time::Instant::now() >= deadline {
            return;
        }
        tokio::time::sleep(std::time::Duration::from_millis(50)).await;
    }
}

pub async fn hex_build(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let lat = match float_arg(f.get("lat"), "lat", None, -90.0, 90.0) { Ok(v) => v, Err(e) => return e };
    let lng = match float_arg(f.get("lng"), "lng", None, -180.0, 180.0) { Ok(v) => v, Err(e) => return e };
    if let Err(e) = float_arg(f.get("plat"), "plat", None, -90.0, 90.0) { return e; }
    if let Err(e) = float_arg(f.get("plng"), "plng", None, -180.0, 180.0) { return e; }
    let op = f.get("op").map(|s| s.trim().to_string()).unwrap_or_default();
    let item = f.get("item").map(|s| s.trim().to_string()).unwrap_or_default();
    let valid = world().ops.iter().any(|(o, items)| *o == op && items.iter().any(|(i, _, _)| *i == item));
    let q = if valid {
        let (o2, i2) = (op.clone(), item.clone());
        blocking(move || quality_of(&options_at(lat, lng), &o2, &i2)).await
    } else {
        0
    };
    let mut params: Vec<(&str, String)> = vec![("hid", hid.to_string()), ("lat", lat.to_string()), ("lng", lng.to_string()),
        ("plat", f["plat"].trim().to_string()), ("plng", f["plng"].trim().to_string()), ("op", op.clone()), ("item", item.clone()), ("q", q.to_string())];
    params.extend(now_param(cfg, f));
    let db = shard_db(cfg, hid);
    // 1. the checks that come before the overlap check
    let mut p1 = params.clone();
    p1.push(("hex_id", "0".to_string()));
    let Some(r1) = call(cfg, &db, "hex_build", true, &p1, None).await else { return upstream() };
    if err_of(&r1) {
        return r1.to_string();
    }
    // 2. the spot is claimed in the world database that owns its cell (overlap check)
    let wk = cell_shard(cell_of(lat, lng), cfg.world);
    let wdb = format!("openres-w{}", wk);
    let others = neighbours(cfg, lat, lng, wk, 60.0).await;
    let mut cp = vec![("hid", hid.to_string()), ("lat", lat.to_string()), ("lng", lng.to_string()), ("op", op.clone()), ("others", others.to_string())];
    cp.extend(now_param(cfg, f));
    let Some(r2) = call(cfg, &wdb, "claim_hex", true, &cp, None).await else { return upstream() };
    if err_of(&r2) {
        return r2.to_string();
    }
    let id = r2["id"].as_u64().unwrap_or(0);
    // 3. the build in the player shard; when it refuses (credits) the claim is given back
    let mut p3 = params;
    p3.push(("hex_id", id.to_string()));
    let r3 = call(cfg, &db, "hex_build", true, &p3, None).await;
    match r3 {
        Some(v) if !err_of(&v) => {
            // the world database still holds the claim (no item, quality 0: drawn as a grey 0 percent hex) until the relay copies
            // the company over; the app asks for the map the moment this answer arrives, so it waits for the relay first
            wait_relayed(cfg, &db, hid).await;
            v.to_string()
        }
        other => {
            let _ = call(cfg, &wdb, "release_hex", true, &[("id", id.to_string())], None).await;
            other.map(|v| v.to_string()).unwrap_or_else(upstream)
        }
    }
}

pub async fn hex_switch(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let id = f.get("id").map(|s| s.trim().to_string()).unwrap_or_default();
    let Some(idn) = id.parse::<f64>().ok().filter(|x| x.is_finite()) else { return bad_input("Invalid id") };
    let item = f.get("item").map(|s| s.trim().to_string()).unwrap_or_default();
    let db = shard_db(cfg, hid);
    let pos = call(cfg, &db, "hex_pos", false, &[("hid", hid.to_string()), ("id", (idn as u64).to_string())], None).await;
    let mut q = 0;
    if let Some(p) = pos.as_ref().filter(|p| p.is_object()) {
        let (lat, lng) = (p["lat"].as_f64().unwrap_or(0.0), p["lng"].as_f64().unwrap_or(0.0));
        let op = p["op"].as_str().unwrap_or("").to_string();
        let it = item.clone();
        q = blocking(move || quality_of(&options_at(lat, lng), &op, &it)).await;
    }
    let mut params = vec![("hid", hid.to_string()), ("id", id), ("item", item), ("q", q.to_string())];
    params.extend(now_param(cfg, f));
    call(cfg, &db, "hex_switch", true, &params, None).await.map(|v| v.to_string()).unwrap_or_else(upstream)
}

/// the survey picture of the player's last survey
pub async fn survey_map(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let what = f.get("what").map(|s| s.trim().to_string()).filter(|s| !s.is_empty()).unwrap_or_else(|| "land".to_string());
    if !matches!(what.as_str(), "land" | "sun" | "wind") && !world().item_order.iter().any(|i| *i == what) {
        return json!({"err": 1, "code": "bad_input", "key": "unknown_resource", "msg": "Unknown resource"}).to_string();
    }
    let Some(row) = call(cfg, &shard_db(cfg, hid), "survey_row", false, &[("hid", hid.to_string())], None).await else { return upstream() };
    if row["survey_at"].is_null() {
        return json!({"err": 1, "code": "no_survey", "key": "order_a_survey_first", "msg": "Order a survey first"}).to_string();
    }
    let (lat, lng, r) = (row["lat"].as_f64().unwrap_or(0.0), row["lng"].as_f64().unwrap_or(0.0), row["r"].as_f64().unwrap_or(100.0));
    let full = f.get("full").map(|s| !s.is_empty()).unwrap_or(false);
    let w2 = what.clone();
    let (values, clat, clng, step, n) = blocking(move || world().survey_grid(&w2, lat, lng, r, w2 == "land" && !full)).await;
    let half_m = (n / 2) as f64 + 0.5;
    let half_m = half_m * step;
    let dlat = half_m / 111320.0;
    let dlng = half_m / (111320.0 * clat.to_radians().cos().abs().max(0.001));
    json!({"err": 0, "what": what, "n": n, "step": step, "south": clat - dlat, "west": clng - dlng, "north": clat + dlat, "east": clng + dlng,
           "lat": lat, "lng": lng, "radius": r, "values": STANDARD.encode(&values)}).to_string()
}

/// the company that owns a hex (asked when a player taps another company's hex)
pub async fn hex_owner(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let id = f.get("id").map(|s| s.trim().to_string()).unwrap_or_default();
    let Ok(idn) = id.parse::<u64>() else {
        return json!({"err": 1, "code": "bad_input", "key": "no_hex", "msg": "No hex"}).to_string();
    };
    let calls = (0..cfg.world).map(|k| async move { call(cfg, &format!("openres-w{}", k), "hex_owner", false, &[("id", idn.to_string())], None).await });
    let results = futures::future::join_all(calls).await;
    for r in results.into_iter().flatten() {
        if let Some(owner) = r["hid"].as_str() {
            if r["op"].as_str() != Some("campus") {
                let name = call(cfg, &shard_db(cfg, owner), "company_name", false, &[("hid", owner.to_string())], None).await;
                return json!({"err": 0, "name": name.as_ref().and_then(|v| v["name"].as_str()).unwrap_or(""), "own": owner == hid}).to_string();
            }
        }
    }
    json!({"err": 1, "code": "not_found", "key": "hex_not_found", "msg": "Hex not found"}).to_string()
}

/// requests that only pass to the player shard (post), with the listed form fields
pub async fn simple_post(cfg: &Cfg, hid: &str, route: &str, f: &HashMap<String, String>, keys: &[&str]) -> String {
    let mut params = vec![("hid", hid.to_string())];
    for k in keys {
        params.push((k, f.get(*k).cloned().unwrap_or_default()));
    }
    params.extend(now_param(cfg, f));
    call(cfg, &shard_db(cfg, hid), route, true, &params, None).await.map(|v| v.to_string()).unwrap_or_else(upstream)
}

// ---- the relay -----------------------------------------------------------------------------------------------------------------

fn tile(cfg: &Cfg, lat: f64, lng: f64) -> u64 {
    cell_shard(cell_of(lat, lng), cfg.world)
}

/// copy one company's map rows to the world databases (idempotent); returns false when something was unreachable
async fn relay_company(cfg: &Cfg, shard: &str, hid: &str, old_mask: u32) -> bool {
    let Some(snap) = call(cfg, shard, "map_snapshot", false, &[("hid", hid.to_string())], None).await else { return false };
    if snap.is_null() {
        // the company is gone (an account was deleted): what the world databases hold of it is removed, the clouds follow
        let mut cloud: BTreeMap<u64, Vec<Value>> = BTreeMap::new();
        for k in 0..cfg.world {
            if old_mask & (1 << k) == 0 {
                continue;
            }
            let doc = json!({"hid": hid, "name": "", "xp": 0, "created_at": "", "hexes": [], "campus": null, "move": null});
            let Some(deltas) = call(cfg, &format!("openres-w{}", k), "replace_company", true, &[], Some(doc.to_string())).await else { return false };
            for dl in deltas.as_array().cloned().unwrap_or_default() {
                let (lat, lng, sign) = (dl[0].as_f64().unwrap_or(0.0), dl[1].as_f64().unwrap_or(0.0), dl[2].as_i64().unwrap_or(0));
                for (level, size) in [0.002f64, 0.01, 0.05, 0.25, 1.0, 5.0].iter().enumerate() {
                    let (cy, cx) = ((lat / size).floor() as i64, (lng / size).floor() as i64);
                    let owner = tile(cfg, cy as f64 * size, cx as f64 * size);
                    cloud.entry(owner).or_default().push(json!([level, cy, cx, sign, sign as f64 * lat, sign as f64 * lng]));
                }
            }
        }
        for (owner, rows) in cloud {
            if call(cfg, &format!("openres-w{}", owner), "cloud_apply", true, &[], Some(Value::Array(rows).to_string())).await.is_none() {
                return false;
            }
        }
        let _ = call(cfg, shard, "outbox_mask", true, &[("hid", hid.to_string()), ("mask", "0".to_string())], None).await;
        return true;
    }
    let mut docs: BTreeMap<u64, Value> = BTreeMap::new();
    let base = |snap: &Value| json!({"hid": snap["hid"], "name": snap["name"], "xp": snap["xp"], "created_at": snap["created_at"], "hexes": [], "campus": null, "move": null});
    for k in 0..cfg.world {
        if old_mask & (1 << k) != 0 {
            docs.insert(k, base(&snap));
        }
    }
    for h in snap["hexes"].as_array().cloned().unwrap_or_default() {
        let k = tile(cfg, h["lat"].as_f64().unwrap_or(0.0), h["lng"].as_f64().unwrap_or(0.0));
        let d = docs.entry(k).or_insert_with(|| base(&snap));
        d["hexes"].as_array_mut().unwrap().push(h);
    }
    if snap["campus"].is_object() {
        let k = tile(cfg, snap["campus"]["lat"].as_f64().unwrap_or(0.0), snap["campus"]["lng"].as_f64().unwrap_or(0.0));
        docs.entry(k).or_insert_with(|| base(&snap))["campus"] = snap["campus"].clone();
    }
    if snap["move"].is_object() {
        let k = tile(cfg, snap["move"]["lat"].as_f64().unwrap_or(0.0), snap["move"]["lng"].as_f64().unwrap_or(0.0));
        docs.entry(k).or_insert_with(|| base(&snap))["move"] = snap["move"].clone();
    }
    let mut new_mask = 0u32;
    let mut cloud: BTreeMap<u64, Vec<Value>> = BTreeMap::new();
    for (k, d) in &docs {
        let has = !d["hexes"].as_array().unwrap().is_empty() || d["campus"].is_object() || d["move"].is_object();
        if has {
            new_mask |= 1 << k;
        }
        let Some(deltas) = call(cfg, &format!("openres-w{}", k), "replace_company", true, &[], Some(d.to_string())).await else { return false };
        for dl in deltas.as_array().cloned().unwrap_or_default() {
            let (lat, lng, sign) = (dl[0].as_f64().unwrap_or(0.0), dl[1].as_f64().unwrap_or(0.0), dl[2].as_i64().unwrap_or(0));
            for (level, size) in [0.002f64, 0.01, 0.05, 0.25, 1.0, 5.0].iter().enumerate() {
                let (cy, cx) = ((lat / size).floor() as i64, (lng / size).floor() as i64);
                let owner = tile(cfg, cy as f64 * size, cx as f64 * size);
                cloud.entry(owner).or_default().push(json!([level, cy, cx, sign, sign as f64 * lat, sign as f64 * lng]));
            }
        }
    }
    for (owner, rows) in cloud {
        if call(cfg, &format!("openres-w{}", owner), "cloud_apply", true, &[], Some(Value::Array(rows).to_string())).await.is_none() {
            return false;
        }
    }
    if new_mask != old_mask {
        let _ = call(cfg, shard, "outbox_mask", true, &[("hid", hid.to_string()), ("mask", new_mask.to_string())], None).await;
    }
    true
}

async fn relay_shard(cfg: Arc<Cfg>, k: u64) {
    let shard = format!("openres-s{}", k);
    let mut cursor: u64 = loop {
        match call(&cfg, &shard, "relay_cursor", true, &[], None).await {
            Some(v) => break v["cursor"].as_u64().unwrap_or(0),
            None => tokio::time::sleep(std::time::Duration::from_secs(1)).await,
        }
    };
    let mut idle: u64 = 0;
    loop {
        let rows = call(&cfg, &shard, "outbox", false, &[("since", cursor.to_string()), ("limit", "200".to_string())], None).await;
        let rows = rows.and_then(|v| v.as_array().cloned()).unwrap_or_default();
        if rows.is_empty() {
            idle += 1;
            tokio::time::sleep(std::time::Duration::from_millis((100 * idle).min(600))).await;
            continue;
        }
        idle = 0;
        let max_seq = rows.iter().filter_map(|r| r["seq"].as_u64()).max().unwrap_or(cursor);
        let results = futures::future::join_all(rows.iter().map(|r| {
            let (cfg, shard) = (cfg.clone(), shard.clone());
            let hid = r["hid"].as_str().unwrap_or("").to_string();
            let mask = r["mask"].as_u64().unwrap_or(0) as u32;
            async move { relay_company(&cfg, &shard, &hid, mask).await }
        })).await;
        if results.iter().all(|ok| *ok) {
            cursor = max_seq;
            let _ = call(&cfg, &shard, "relay_cursor", true, &[("set", cursor.to_string())], None).await;
        } else {
            tokio::time::sleep(std::time::Duration::from_millis(500)).await;
        }
    }
}

pub fn start_relay(cfg: Arc<Cfg>) {
    for k in 0..cfg.shards {
        tokio::spawn(relay_shard(cfg.clone(), k));
    }
}

/// how many player shards still have changes the relay has not copied (a test waits for 0)
/// the old rows of the player shards go (activity log 7 days, events 7 days, ledger 90 days ...): every hour, in slices so no shard is held for long
pub fn start_janitor(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        tokio::time::sleep(std::time::Duration::from_secs(180)).await;
        loop {
            for k in 0..cfg.shards {
                for _ in 0..200 {
                    let r = call(&cfg, &format!("openres-s{}", k), "prune_old", true, &[("limit", "2000".to_string())], None).await;
                    if r.and_then(|v| v["more"].as_bool()) != Some(true) {
                        break;
                    }
                    tokio::time::sleep(std::time::Duration::from_millis(50)).await;
                }
            }
            tokio::time::sleep(std::time::Duration::from_secs(3600)).await;
        }
    });
}

/// the clouds (hex counts per square) are rebuilt from the hexes themselves and corrected where they drifted (a relay step lost in a crash); only when the relay has
/// nothing waiting before and after, so no legitimate change is mistaken for a drift. Returns the number of squares fixed, or None when it was not safe to run.
pub async fn rebuild_clouds(cfg: &Cfg) -> Option<u64> {
    if relay_lag(cfg).await != 0 {
        return None;
    }
    let mut fixed = 0;
    let mut per_level: Vec<BTreeMap<u64, BTreeMap<(i64, i64), (i64, f64, f64)>>> = vec![];
    for level in 0..6usize {
        let size = [0.002f64, 0.01, 0.05, 0.25, 1.0, 5.0][level];
        let mut owners: BTreeMap<u64, BTreeMap<(i64, i64), (i64, f64, f64)>> = BTreeMap::new();
        for k in 0..cfg.world {
            let rows = call(cfg, &format!("openres-w{}", k), "cloud_truth", true, &[("level", level.to_string())], None).await?;
            for r in rows.as_array().cloned().unwrap_or_default() {
                let (cy, cx) = (r[0].as_i64().unwrap_or(0), r[1].as_i64().unwrap_or(0));
                let owner = tile(cfg, cy as f64 * size, cx as f64 * size);
                let e = owners.entry(owner).or_default().entry((cy, cx)).or_default();
                e.0 += r[2].as_i64().unwrap_or(0);
                e.1 += r[3].as_f64().unwrap_or(0.0);
                e.2 += r[4].as_f64().unwrap_or(0.0);
            }
        }
        per_level.push(owners);
    }
    if relay_lag(cfg).await != 0 {
        return None;
    }
    for (level, owners) in per_level.into_iter().enumerate() {
        for k in 0..cfg.world {
            let cells = owners.get(&k).cloned().unwrap_or_default();
            let body = Value::Array(cells.into_iter().map(|((cy, cx), (n, a, b))| json!([cy, cx, n, a, b])).collect());
            let r = call(cfg, &format!("openres-w{}", k), "cloud_reconcile", true, &[("level", level.to_string())], Some(body.to_string())).await?;
            fixed += r["fixed"].as_u64().unwrap_or(0);
        }
    }
    Some(fixed)
}

/// nightly at about 04:30 UTC
pub fn start_cloud_worker(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        let mut last_day = String::new();
        loop {
            tokio::time::sleep(std::time::Duration::from_secs(300)).await;
            let now = crate::identity::now_iso();
            let (day, hour) = (now[..10].to_string(), now[11..13].parse::<u32>().unwrap_or(0));
            if hour >= 4 && last_day != day {
                match rebuild_clouds(&cfg).await {
                    Some(n) => {
                        println!("clouds rebuilt: {} squares corrected", n);
                        last_day = day;
                    }
                    None => println!("clouds: not rebuilt (the relay was busy), tried again later"),
                }
            }
        }
    });
}

pub async fn relay_lag(cfg: &Cfg) -> u64 {
    let mut n = 0;
    n += market_lag(cfg).await;
    for k in 0..cfg.shards {
        let shard = format!("openres-s{}", k);
        let cur = call(cfg, &shard, "relay_cursor", true, &[], None).await.and_then(|v| v["cursor"].as_u64()).unwrap_or(0);
        let rows = call(cfg, &shard, "outbox", false, &[("since", cur.to_string()), ("limit", "1".to_string())], None).await;
        if rows.and_then(|v| v.as_array().map(|a| !a.is_empty())).unwrap_or(true) {
            n += 1;
        }
    }
    n
}

/// campus/place and campus/move: the checks, the claim of the 7 hexes in the world database, the commit (the claim is given back on a refusal)
pub async fn campus_start(cfg: &Cfg, hid: &str, f: &HashMap<String, String>, is_move: bool) -> String {
    let lat = match float_arg(f.get("lat"), "lat", None, -90.0, 90.0) { Ok(v) => v, Err(e) => return e };
    let lng = match float_arg(f.get("lng"), "lng", None, -180.0, 180.0) { Ok(v) => v, Err(e) => return e };
    if let Err(e) = float_arg(f.get("plat"), "plat", None, -90.0, 90.0) { return e; }
    if let Err(e) = float_arg(f.get("plng"), "plng", None, -180.0, 180.0) { return e; }
    let cc = blocking(move || world().country_at(lat, lng)).await;
    let route = if is_move { "campus_move" } else { "campus_place" };
    let mut params: Vec<(&str, String)> = vec![("hid", hid.to_string()), ("lat", lat.to_string()), ("lng", lng.to_string()),
        ("plat", f["plat"].trim().to_string()), ("plng", f["plng"].trim().to_string()), ("cc", cc)];
    params.extend(now_param(cfg, f));
    let db = shard_db(cfg, hid);
    let mut p1 = params.clone();
    p1.push(("ids", String::new()));
    let Some(r1) = call(cfg, &db, route, true, &p1, None).await else { return upstream() };
    if err_of(&r1) {
        return r1.to_string();
    }
    let wk = cell_shard(cell_of(lat, lng), cfg.world);
    let wdb = format!("openres-w{}", wk);
    let others = neighbours(cfg, lat, lng, wk, 90.0).await;
    let name = call(cfg, &db, "company_name", false, &[("hid", hid.to_string())], None).await.and_then(|v| v["name"].as_str().map(|s| s.to_string())).unwrap_or_default();
    let mut cp = vec![("hid", hid.to_string()), ("name", name), ("lat", lat.to_string()), ("lng", lng.to_string()), ("move", if is_move { "1" } else { "0" }.to_string()), ("others", others.to_string()), ("w", cfg.world.to_string())];
    cp.extend(now_param(cfg, f));
    let Some(r2) = call(cfg, &wdb, "claim_compound", true, &cp, None).await else { return upstream() };
    if err_of(&r2) {
        return r2.to_string();
    }
    let ids: Vec<String> = r2["ids"].as_array().map(|a| a.iter().filter_map(|x| x.as_u64()).map(|x| x.to_string()).collect()).unwrap_or_default();
    let mut p3 = params;
    p3.push(("ids", if is_move { "1".to_string() } else { ids.join(",") }));
    match call(cfg, &db, route, true, &p3, None).await {
        Some(v) if !err_of(&v) => v.to_string(),
        other => {
            let _ = call(cfg, &wdb, "release_compound", true, &[("hid", hid.to_string()), ("ids", ids.join(",")), ("move", if is_move { "1" } else { "0" }.to_string())], None).await;
            other.map(|v| v.to_string()).unwrap_or_else(upstream)
        }
    }
}

/// luxury: the player's own numbers from the shard, the record holder from every shard
pub async fn luxury(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let mut params = vec![("hid", hid.to_string())];
    params.extend(now_param(cfg, f));
    let Some(mut own) = call(cfg, &shard_db(cfg, hid), "luxury", true, &params, None).await else { return upstream() };
    if err_of(&own) {
        return own.to_string();
    }
    let tops = futures::future::join_all((0..cfg.shards).map(|k| async move { call(cfg, &format!("openres-s{}", k), "luxury_top", false, &[], None).await })).await;
    let mut best: Option<Value> = None;
    for t in tops.into_iter().flatten() {
        if t.is_object() && best.as_ref().map(|b| t["mg"].as_f64() > b["mg"].as_f64()).unwrap_or(true) {
            best = Some(t);
        }
    }
    own.as_object_mut().unwrap().remove("top_local");
    own["top"] = match best {
        Some(b) => json!([{"name": b["name"], "mg": b["mg"], "you": b["hid"].as_str() == Some(hid)}]),
        None => json!([]),
    };
    own.to_string()
}

// ---- market writes (sagas over the market database and the player shards) ----------------------------------------------------

static ID_COUNTER: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(1);

fn new_order_id(hid: &str, part: u64) -> String {
    let nanos = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map(|d| d.as_nanos() as u64).unwrap_or(0);
    let c = ID_COUNTER.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
    format!("m{:x}{:015x}{:016x}", part, (nanos ^ fnv1a(hid).rotate_left(17)) & 0xfffffffffffffff, fnv1a(&format!("{}{}{}", hid, nanos, c)))
}

/// the market is split by item: database k holds the orders, trades and tax of the items whose name hashes to k
pub fn mdb(p: u64) -> String {
    format!("openres-m{}", p)
}

pub fn part_of(cfg: &Cfg, item: &str) -> u64 {
    fnv1a(item.trim()) % cfg.mparts
}

/// the same call to every market database (a company's orders can be in any of them); the answers, or None when one failed
pub async fn market_each(cfg: &Cfg, route: &str, post: bool, params: &[(&str, String)]) -> Option<Vec<Value>> {
    let rs = futures::future::join_all((0..cfg.mparts).map(|p| async move { call(cfg, &mdb(p), route, post, params, None).await })).await;
    rs.into_iter().collect()
}

/// the day's sales tax follows the best seller over ALL market databases: before the first market call of a day the gateway collects the sales of every
/// database and tells each one the best (the databases make their rates only after that)
pub async fn ensure_tax(cfg: &Cfg, f: &HashMap<String, String>) {
    static DAY: std::sync::OnceLock<tokio::sync::Mutex<String>> = std::sync::OnceLock::new();
    let day = match (cfg.allow_now, f.get("now")) {
        (true, Some(n)) if n.len() >= 10 => n[..10].to_string(),
        _ => crate::identity::today_utc(),
    };
    let lock = DAY.get_or_init(|| tokio::sync::Mutex::new(String::new()));
    let mut last = lock.lock().await;
    if *last == day {
        return;
    }
    let p = now_param(cfg, f);
    let Some(rs) = market_each(cfg, "m_sales", true, &p).await else { return };
    let mut top: f64 = 0.0;
    for r in &rs {
        if r["done"].as_bool() != Some(true) {
            for (item, v) in r["sold"].as_object().cloned().unwrap_or_default() {
                if item != "ta180m" {
                    top = top.max(v.as_f64().unwrap_or(0.0));
                }
            }
        }
    }
    let mut p2 = vec![("top", top.to_string())];
    p2.extend(p);
    if market_each(cfg, "m_set_top", true, &p2).await.is_some() {
        *last = day;
    }
}

/// the database of an order: new ids start with m<k>, ids that came from the old server are looked up (and remembered)
async fn order_part(cfg: &Cfg, order_id: &str) -> u64 {
    if order_id.len() == 34 && order_id.starts_with('m') {
        if let Some(d) = order_id[1..2].chars().next().and_then(|c| c.to_digit(16)) {
            if (d as u64) < cfg.mparts {
                return d as u64;
            }
        }
    }
    static SEEN: std::sync::OnceLock<Mutex<HashMap<String, u64>>> = std::sync::OnceLock::new();
    let seen = SEEN.get_or_init(|| Mutex::new(HashMap::new()));
    if let Some(p) = seen.lock().unwrap().get(order_id) {
        return *p;
    }
    for p in 0..cfg.mparts {
        if call(cfg, &mdb(p), "m_has_order", false, &[("order_id", order_id.to_string())], None).await.and_then(|v| v["has"].as_bool()) == Some(true) {
            seen.lock().unwrap().insert(order_id.to_string(), p);
            return p;
        }
    }
    0
}

fn form_str(f: &HashMap<String, String>, k: &str) -> String {
    f.get(k).map(|s| s.trim().to_string()).unwrap_or_default()
}

async fn once_begin(cfg: &Cfg, db: &str, scope: &str, hid: &str, rid: &str, f: &HashMap<String, String>) -> Result<(), String> {
    let mut p = vec![("hid", hid.to_string()), ("scope", scope.to_string()), ("rid", rid.to_string())];
    p.extend(now_param(cfg, f));
    let Some(r) = call(cfg, db, "once_begin", true, &p, None).await else { return Err(upstream()) };
    match r["state"].as_str() {
        Some("done") => Err(r["answer"].to_string()),
        Some("busy") => Err(json!({"err": 1, "code": "busy", "key": "busy", "msg": "Still working on this request. Try again in a moment."}).to_string()),
        _ => Ok(()),
    }
}

async fn once_clear(cfg: &Cfg, db: &str, scope: &str, hid: &str, rid: &str) {
    let _ = call(cfg, db, "once_clear", true, &[("hid", hid.to_string()), ("scope", scope.to_string()), ("rid", rid.to_string())], None).await;
}

async fn once_finish(cfg: &Cfg, db: &str, scope: &str, hid: &str, rid: &str, answer: &Value, events: Value, f: &HashMap<String, String>) {
    let mut p = vec![("hid", hid.to_string()), ("scope", scope.to_string()), ("rid", rid.to_string())];
    p.extend(now_param(cfg, f));
    let _ = call(cfg, db, "once_finish", true, &p, Some(json!({"answer": answer, "events": events}).to_string())).await;
}

fn rid_of(f: &HashMap<String, String>) -> String {
    form_str(f, "rid").chars().take(64).collect()
}

async fn market_args(cfg: &Cfg, kind: &str, f: &HashMap<String, String>, f_now: &HashMap<String, String>) -> Result<Value, String> {
    let mut p = vec![("kind", kind.to_string()), ("item", form_str(f, "item")), ("qty", form_str(f, "qty")), ("price", form_str(f, "price"))];
    if let Some(s) = f.get("side") {
        p.push(("side", s.clone()));
    }
    p.extend(now_param(cfg, f_now));
    match call(cfg, &mdb(0), "m_order_args", true, &p, None).await {
        Some(v) if !err_of(&v) => Ok(v),
        Some(v) => Err(v.to_string()),
        None => Err(upstream()),
    }
}

/// market/order: a buy order
pub async fn market_place(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let a = match market_args(cfg, "place", f, f).await { Ok(v) => v, Err(e) => return e };
    let (item, qty, price) = (a["item"].as_str().unwrap_or("").to_string(), a["qty"].as_i64().unwrap_or(0), a["price"].as_f64().unwrap_or(0.0));
    let db = shard_db(cfg, hid);
    let rid = rid_of(f);
    if let Err(e) = once_begin(cfg, &db, "market_order", hid, &rid, f).await { return e; }
    let mp = mdb(part_of(cfg, &item));
    let order_id = new_order_id(hid, part_of(cfg, &item));
    let name = call(cfg, &db, "company_name", false, &[("hid", hid.to_string())], None).await.and_then(|v| v["name"].as_str().map(|s| s.to_string())).unwrap_or_default();
    let mut p = vec![("hid", hid.to_string()), ("name", name), ("item", item.clone()), ("qty", qty.to_string()), ("price", price.to_string()), ("order_id", order_id.clone())];
    p.extend(now_param(cfg, f));
    let Some(r1) = call(cfg, &mp, "m_place_pre", true, &p, None).await else { once_clear(cfg, &db, "market_order", hid, &rid).await; return upstream() };
    if err_of(&r1) {
        once_clear(cfg, &db, "market_order", hid, &rid).await;
        return r1.to_string();
    }
    let mut p2 = vec![("hid", hid.to_string()), ("item", item.clone()), ("qty", qty.to_string()), ("price", price.to_string()), ("held", r1["held"].as_f64().unwrap_or(0.0).to_string())];
    p2.extend(now_param(cfg, f));
    let r2 = call(cfg, &db, "order_hold", true, &p2, None).await;
    let Some(r2) = r2.clone().filter(|v| !err_of(v)) else {
        let _ = call(cfg, &mp, "m_place_drop", true, &[("order_id", order_id.clone())], None).await;
        once_clear(cfg, &db, "market_order", hid, &rid).await;
        return r2.map(|v| v.to_string()).unwrap_or_else(upstream);
    };
    let escrow = r2["escrow"].as_i64().unwrap_or(0);
    let _ = call(cfg, &mp, "m_place_activate", true, &[("order_id", order_id.clone()), ("escrow", escrow.to_string())], None).await;
    let answer = json!({"err": 0, "orderID": order_id, "escrow": escrow, "tax": escrow - r2["value"].as_i64().unwrap_or(0)});
    once_finish(cfg, &db, "market_order", hid, &rid, &answer, json!([{"type": "market_order", "data": {"item": item}}]), f).await;
    answer.to_string()
}

/// market/edit
pub async fn market_edit(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let order_id = form_str(f, "orderID");
    let a = match market_args(cfg, "edit", f, f).await { Ok(v) => v, Err(e) => return e };
    let mp = mdb(order_part(cfg, &order_id).await);
    let (qty, price) = (a["qty"].as_i64().unwrap_or(0), a["price"].as_f64().unwrap_or(0.0));
    let db = shard_db(cfg, hid);
    let rid = rid_of(f);
    if let Err(e) = once_begin(cfg, &db, "market_edit", hid, &rid, f).await { return e; }
    let mut p = vec![("hid", hid.to_string()), ("order_id", order_id.clone()), ("price", price.to_string())];
    p.extend(now_param(cfg, f));
    let Some(r1) = call(cfg, &mp, "m_edit_lock", true, &p, None).await else { once_clear(cfg, &db, "market_edit", hid, &rid).await; return upstream() };
    if err_of(&r1) {
        once_clear(cfg, &db, "market_edit", hid, &rid).await;
        return r1.to_string();
    }
    let mut p2 = vec![("hid", hid.to_string()), ("item", r1["item"].as_str().unwrap_or("").to_string()), ("qty", qty.to_string()), ("price", price.to_string()),
        ("held", r1["held"].as_f64().unwrap_or(0.0).to_string()), ("old_escrow", r1["old_escrow"].as_f64().unwrap_or(0.0).to_string())];
    p2.extend(now_param(cfg, f));
    let r2 = call(cfg, &db, "order_rehold", true, &p2, None).await;
    let Some(r2) = r2.clone().filter(|v| !err_of(v)) else {
        let _ = call(cfg, &mp, "m_edit_abort", true, &[("order_id", order_id.clone())], None).await;
        once_clear(cfg, &db, "market_edit", hid, &rid).await;
        return r2.map(|v| v.to_string()).unwrap_or_else(upstream);
    };
    let escrow = r2["escrow"].as_i64().unwrap_or(0);
    let mut p3 = vec![("order_id", order_id.clone()), ("price", price.to_string()), ("qty", qty.to_string()), ("escrow", escrow.to_string())];
    p3.extend(now_param(cfg, f));
    let _ = call(cfg, &mp, "m_edit_commit", true, &p3, None).await;
    let answer = json!({"err": 0, "orderID": order_id, "escrow": escrow, "tax": escrow - r2["value"].as_i64().unwrap_or(0)});
    once_finish(cfg, &db, "market_edit", hid, &rid, &answer, json!([]), f).await;
    answer.to_string()
}

/// market/cancel: one market transaction; the refund reaches the shard by delivery
pub async fn market_cancel(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let p = vec![("hid", hid.to_string()), ("order_id", form_str(f, "orderID"))];
    let mp = mdb(order_part(cfg, &form_str(f, "orderID")).await);
    call(cfg, &mp, "m_cancel", true, &p, None).await.map(|v| v.to_string()).unwrap_or_else(upstream)
}

/// market/take: sell into one buy order
pub async fn market_take(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let order_id = form_str(f, "orderID");
    // qty is checked before anything else (int_arg)
    let qv = form_str(f, "qty");
    match qv.parse::<f64>().ok().filter(|x| x.is_finite()) {
        None => return bad_input("Invalid qty"),
        Some(x) if (x as i64) < 0 || (x as i64) > 1_000_000_000_000 => return bad_input("qty out of range"),
        _ => {}
    }
    let db = shard_db(cfg, hid);
    let mp = mdb(order_part(cfg, &order_id).await);
    let rid = rid_of(f);
    if let Err(e) = once_begin(cfg, &db, "market_take", hid, &rid, f).await { return e; }
    let mut p = vec![("hid", hid.to_string()), ("order_id", order_id), ("qty", qv)];
    p.extend(now_param(cfg, f));
    let Some(r1) = call(cfg, &mp, "m_take", true, &p, None).await else { once_clear(cfg, &db, "market_take", hid, &rid).await; return upstream() };
    if err_of(&r1) {
        once_clear(cfg, &db, "market_take", hid, &rid).await;
        return r1.to_string();
    }
    let fill = r1["fill"].clone();
    let fid = fill["fill_id"].as_str().unwrap_or("").to_string();
    let mut p2 = vec![("hid", hid.to_string())];
    p2.extend(now_param(cfg, f));
    let r2 = call(cfg, &db, "take_commit", true, &p2, Some(fill.to_string())).await;
    let Some(r2) = r2.clone().filter(|v| !err_of(v)) else {
        let _ = call(cfg, &mp, "m_cancel_fills", true, &[("ids", fid)], None).await;
        once_clear(cfg, &db, "market_take", hid, &rid).await;
        return r2.map(|v| v.to_string()).unwrap_or_else(upstream);
    };
    let _ = call(cfg, &mp, "m_confirm", true, &[("ids", fid)], None).await;
    once_finish(cfg, &db, "market_take", hid, &rid, &r2, json!([]), f).await;
    r2.to_string()
}

/// market/system: sell to the system at 100 % or buy from it at 150 %
pub async fn market_system(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let side = f.get("side").cloned().unwrap_or_default();
    let a = match market_args(cfg, "system", f, f).await { Ok(v) => v, Err(e) => return e };
    let (item, qty) = (a["item"].as_str().unwrap_or("").to_string(), a["qty"].as_i64().unwrap_or(0));
    let db = shard_db(cfg, hid);
    let rid = rid_of(f);
    if let Err(e) = once_begin(cfg, &db, "market_system", hid, &rid, f).await { return e; }
    let mut rate = 0.0;
    if side == "sell" {
        let mut p = vec![("item", item.clone())];
        p.extend(now_param(cfg, f));
        rate = call(cfg, &mdb(part_of(cfg, &item)), "m_tax_rate", true, &p, None).await.and_then(|v| v["rate"].as_f64()).unwrap_or(0.0);
    }
    let mut p = vec![("hid", hid.to_string()), ("side", side), ("item", item), ("qty", qty.to_string()), ("fit", if form_str(f, "fit") == "1" { "1" } else { "0" }.to_string()), ("rate", rate.to_string())];
    p.extend(now_param(cfg, f));
    let r = call(cfg, &db, "system_trade", true, &p, None).await;
    match r {
        Some(v) if !err_of(&v) => {
            once_finish(cfg, &db, "market_system", hid, &rid, &v, json!([]), f).await;
            v.to_string()
        }
        other => {
            once_clear(cfg, &db, "market_system", hid, &rid).await;
            other.map(|v| v.to_string()).unwrap_or_else(upstream)
        }
    }
}

/// v3/sell: into the best buy orders first, the rest to the system
pub async fn sell(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let db = shard_db(cfg, hid);
    let item = form_str(f, "item");
    let minp = form_str(f, "minPrice");
    let mut p = vec![("hid", hid.to_string()), ("item", item.clone()), ("qty", f.get("qty").cloned().unwrap_or_default()), ("min_price", minp.clone())];
    p.extend(now_param(cfg, f));
    let Some(r1) = call(cfg, &db, "sell_begin", true, &p, None).await else { return upstream() };
    if err_of(&r1) {
        return r1.to_string();
    }
    let qty = r1["qty"].as_f64().unwrap_or(0.0);
    let min_price = minp.parse::<f64>().unwrap_or(0.0);
    let mut pm = vec![("hid", hid.to_string()), ("item", item.clone()), ("min_price", min_price.to_string()), ("left", qty.to_string())];
    pm.extend(now_param(cfg, f));
    let mp = mdb(part_of(cfg, &item));
    let Some(m) = call(cfg, &mp, "m_sell_match", true, &pm, None).await else { return upstream() };
    let fills = m["fills"].clone();
    let ids: Vec<String> = fills.as_array().map(|a| a.iter().filter_map(|x| x["fill_id"].as_str().map(|s| s.to_string())).collect()).unwrap_or_default();
    let mut pc = vec![("hid", hid.to_string()), ("item", item), ("qty", qty.to_string()), ("min_price", min_price.to_string()), ("left", m["left"].as_f64().unwrap_or(0.0).to_string()), ("rate", m["rate"].as_f64().unwrap_or(0.0).to_string())];
    pc.extend(now_param(cfg, f));
    let r = call(cfg, &db, "sell_commit", true, &pc, Some(fills.to_string())).await;
    match r {
        Some(v) if !err_of(&v) => {
            if !ids.is_empty() {
                let _ = call(cfg, &mp, "m_confirm", true, &[("ids", ids.join(","))], None).await;
            }
            v.to_string()
        }
        other => {
            if !ids.is_empty() {
                let _ = call(cfg, &mp, "m_cancel_fills", true, &[("ids", ids.join(","))], None).await;
            }
            other.map(|v| v.to_string()).unwrap_or_else(upstream)
        }
    }
}

// ---- workers: deliveries to the shards, trade records to the market, stuck fills --------------------------------------------------

async fn deliveries_once(cfg: &Cfg, part: u64) -> usize {
    let mp = mdb(part);
    let Some(Value::Array(rows)) = call(cfg, &mp, "m_deliveries", false, &[("limit", "200".to_string())], None).await else { return 0 };
    let n = rows.len();
    futures::future::join_all(rows.into_iter().map(|d| { let mp = mp.clone(); async move {
        let hid = d["hid"].as_str().unwrap_or("").to_string();
        let id = d["id"].as_u64().unwrap_or(0);
        let body = json!({"id": if part == 0 { format!("d{}", id) } else { format!("d{}-{}", part, id) }, "hid": hid, "kind": d["kind"], "data": d["data"]});
        let ok = call(cfg, &shard_db(cfg, &hid), "apply_delivery", true, &[], Some(body.to_string())).await;
        if ok.is_some() {
            let _ = call(cfg, &mp, "m_delivery_done", true, &[("id", id.to_string())], None).await;
        }
    }})).await;
    n
}

async fn msgs_once(cfg: &Cfg, k: u64) -> usize {
    let shard = format!("openres-s{}", k);
    let Some(Value::Array(rows)) = call(cfg, &shard, "market_msgs", false, &[("limit", "200".to_string())], None).await else { return 0 };
    let mut upto = 0;
    for m in &rows {
        let id = m["id"].as_u64().unwrap_or(0);
        let ok = call(cfg, &mdb(part_of(cfg, m["data"]["item"].as_str().unwrap_or(""))), "m_record_trade", true, &[("key", format!("s{}-{}", k, id))], Some(m["data"].to_string())).await;
        if ok.is_none() {
            break;
        }
        upto = id;
    }
    if upto > 0 {
        let _ = call(cfg, &shard, "market_msgs_ack", true, &[("upto", upto.to_string())], None).await;
    }
    rows.len()
}

async fn stuck_once(cfg: &Cfg, part: u64) {
    let mp = mdb(part);
    let Some(Value::Array(rows)) = call(cfg, &mp, "m_stuck_fills", false, &[], None).await else { return };
    for r in rows {
        let (id, seller) = (r["id"].as_str().unwrap_or("").to_string(), r["seller"].as_str().unwrap_or("").to_string());
        let applied = call(cfg, &shard_db(cfg, &seller), "fill_applied", false, &[("fill_id", id.clone())], None).await.and_then(|v| v["applied"].as_bool());
        match applied {
            Some(true) => { let _ = call(cfg, &mp, "m_confirm", true, &[("ids", id)], None).await; }
            Some(false) => { let _ = call(cfg, &mp, "m_cancel_fills", true, &[("ids", id)], None).await; }
            None => {}
        }
    }
}

pub fn start_market_workers(cfg: Arc<Cfg>) {
    let c = cfg.clone();
    tokio::spawn(async move {
        let mut idle: u64 = 0;
        loop {
            let mut n = 0;
            for p in 0..c.mparts {
                n += deliveries_once(&c, p).await;
            }
            if n == 0 {
                idle += 1;
                tokio::time::sleep(std::time::Duration::from_millis((100 * idle).min(600))).await;
            } else {
                idle = 0;
            }
        }
    });
    let c = cfg.clone();
    tokio::spawn(async move {
        let mut idle: u64 = 0;
        loop {
            let mut n = 0;
            for k in 0..c.shards {
                n += msgs_once(&c, k).await;
            }
            if n == 0 {
                idle += 1;
                tokio::time::sleep(std::time::Duration::from_millis((200 * idle).min(800))).await;
            } else {
                idle = 0;
            }
        }
    });
    let c = cfg;
    tokio::spawn(async move {
        let mut round = 0u64;
        loop {
            tokio::time::sleep(std::time::Duration::from_secs(10)).await;
            for p in 0..c.mparts {
                stuck_once(&c, p).await;
            }
            round += 1;
            if round % 6 == 0 {
                // orders past their expiry give their escrow back even when nobody trades
                for p in 0..c.mparts {
                    let _ = call(&c, &mdb(p), "m_expire", true, &[], None).await;
                }
            }
        }
    });
}

/// how many market items are still waiting to be delivered (a test waits for 0)
pub async fn market_lag(cfg: &Cfg) -> u64 {
    let mut n = 0;
    for p in 0..cfg.mparts {
        n += call(cfg, &mdb(p), "m_deliveries", false, &[("limit", "1".to_string())], None).await.and_then(|v| v.as_array().map(|a| a.len() as u64)).unwrap_or(1);
    }
    for k in 0..cfg.shards {
        n += call(cfg, &format!("openres-s{}", k), "market_msgs", false, &[("limit", "1".to_string())], None).await.and_then(|v| v.as_array().map(|a| a.len() as u64)).unwrap_or(1);
    }
    n
}

/// achievements: the own page from the player's shard; with pid= another player's public page (the hidden ones only if the viewer earned them too)
pub async fn achievements(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let mut p = vec![("hid", hid.to_string())];
    if let Some(a) = f.get("ach") {
        p.push(("ach", a.clone()));
    }
    p.extend(now_param(cfg, f));
    let pid = form_str(f, "pid");
    if pid.is_empty() {
        return call(cfg, &shard_db(cfg, hid), "achievements", false, &p, None).await.map(|v| v.to_string()).unwrap_or_else(upstream);
    }
    let Some(target) = hid_of_pid(cfg, &pid).await else {
        return json!({"err": 1, "code": "no_player", "key": "player_not_found", "msg": "Player not found"}).to_string();
    };
    if target == hid {
        return call(cfg, &shard_db(cfg, hid), "achievements", false, &p, None).await.map(|v| v.to_string()).unwrap_or_else(upstream);
    }
    let codes = call(cfg, &shard_db(cfg, hid), "ach_codes", false, &[("hid", hid.to_string())], None).await.and_then(|v| v.as_array().map(|a| a.iter().filter_map(|x| x.as_str()).collect::<Vec<_>>().join(","))).unwrap_or_default();
    let mut p2 = vec![("hid", target.clone()), ("viewer", codes)];
    if let Some(a) = f.get("ach") {
        p2.push(("ach", a.clone()));
    }
    p2.extend(now_param(cfg, f));
    call(cfg, &shard_db(cfg, &target), "achievements", false, &p2, None).await.map(|v| v.to_string()).unwrap_or_else(upstream)
}

/// the company behind a public id (the public ids are not tied to a shard, so every shard is asked)
pub async fn hid_of_pid(cfg: &Cfg, pid: &str) -> Option<String> {
    let rs = futures::future::join_all((0..cfg.shards).map(|k| async move { call(cfg, &format!("openres-s{}", k), "hid_of_pid", false, &[("pid", pid.to_string())], None).await })).await;
    rs.into_iter().flatten().find_map(|v| v["hid"].as_str().map(|s| s.to_string()))
}

/// market/history: the 100 latest trades of the company over all market databases
pub async fn market_history(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let mut p = vec![("hid", hid.to_string())];
    p.extend(now_param(cfg, f));
    let Some(rs) = market_each(cfg, "m_history", true, &p).await else { return upstream() };
    let mut trades: Vec<Value> = rs.iter().flat_map(|r| r["trades"].as_array().cloned().unwrap_or_default()).collect();
    trades.sort_by(|a, b| b["ts"].as_str().unwrap_or("").cmp(a["ts"].as_str().unwrap_or("")));
    trades.truncate(100);
    json!({"err": 0, "trades": trades}).to_string()
}

/// market/quote: the database of the item answers
pub async fn market_quote(cfg: &Cfg, hid: &str, f: &HashMap<String, String>) -> String {
    let mut p = vec![("hid", hid.to_string())];
    for k in ["action", "item", "qty", "price"] {
        p.push((k, f.get(k).cloned().unwrap_or_default()));
    }
    p.extend(now_param(cfg, f));
    call(cfg, &mdb(part_of(cfg, f.get("item").map(|s| s.as_str()).unwrap_or(""))), "m_quote", true, &p, None).await.map(|v| v.to_string()).unwrap_or_else(upstream)
}

/// the key the old server expects on its internal calls (derived from the shared session secret)
pub fn internal_key(cfg: &Cfg) -> String {
    use hmac::{Hmac, Mac};
    use sha2::Sha256;
    let mut m = Hmac::<Sha256>::new_from_slice(&cfg.secret).unwrap();
    m.update(b"openres-internal");
    m.finalize().into_bytes().iter().map(|b| format!("{:02x}", b)).collect()
}

// ---- the old server's calls into the core (internal) and the company row of a new player --------------------------------------------

use std::collections::HashSet;
use std::sync::Mutex;

fn known_players() -> &'static Mutex<HashSet<String>> {
    static K: std::sync::OnceLock<Mutex<HashSet<String>>> = std::sync::OnceLock::new();
    K.get_or_init(|| Mutex::new(HashSet::new()))
}

pub const STARTING_CREDITS: i64 = 250_000;

/// a new company starts in its shard (the name and the day come from the identity database)
pub async fn create_company_shard(cfg: &Cfg, hid: &str, name: &str, created_at: &str) -> bool {
    let p = vec![("hid", hid.to_string()), ("name", name.to_string()), ("country", String::new()), ("created_at", created_at.to_string()), ("credits", STARTING_CREDITS.to_string())];
    call(cfg, &shard_db(cfg, hid), "create_player", true, &p, None).await.is_some()
}

pub fn forget_player(hid: &str) {
    known_players().lock().unwrap().remove(hid);
}

/// a company that exists as an account but has no row in its shard yet (the call between the two failed, or an account that was imported) gets it
pub async fn ensure_player(cfg: &Cfg, hid: &str) {
    if known_players().lock().unwrap().contains(hid) {
        return;
    }
    let db = shard_db(cfg, hid);
    let has = call(cfg, &db, "has_player", false, &[("hid", hid.to_string())], None).await.and_then(|v| v["has"].as_bool());
    if has == Some(false) {
        let a = crate::identity::id(cfg, json!({"op": "account", "hid": hid})).await;
        if a["err"].as_i64().unwrap_or(1) != 0 {
            return;
        }
        if !create_company_shard(cfg, hid, a["name"].as_str().unwrap_or(""), a["created_at"].as_str().unwrap_or("")).await {
            return;
        }
    }
    if has.is_some() {
        known_players().lock().unwrap().insert(hid.to_string());
    }
}


/// claims that stayed pending (the gateway died between the steps, or a build was refused after the claim and the release was lost):
/// a hex that exists gets its company snapshot sent again (the relay turns the claim into the real row), the others are released
async fn pending_sweep(cfg: &Cfg) {
    for k in 0..cfg.world {
        let wdb = format!("openres-w{}", k);
        let Some(Value::Array(rows)) = call(cfg, &wdb, "pending_stale", false, &[("secs", "90".to_string())], None).await else { continue };
        for r in rows {
            let (hid, id) = (r["hid"].as_str().unwrap_or("").to_string(), r["id"].as_u64().unwrap_or(0));
            let has = call(cfg, &shard_db(cfg, &hid), "hex_exists", true, &[("hid", hid.clone()), ("id", id.to_string())], None).await.and_then(|v| v["has"].as_bool());
            if has == Some(false) {
                let _ = call(cfg, &wdb, "release_hex", true, &[("id", id.to_string())], None).await;
            }
        }
    }
}

pub fn start_pending_sweeper(cfg: Arc<Cfg>) {
    tokio::spawn(async move {
        loop {
            tokio::time::sleep(std::time::Duration::from_secs(30)).await;
            pending_sweep(&cfg).await;
        }
    });
}

/// a GET with the internal key (the old server's internal API)
pub async fn call_url(cfg: &Cfg, url: &str, key: &str) -> Option<Value> {
    let r = cfg.client.get(url).header("x-internal", key).timeout(std::time::Duration::from_secs(5)).send().await.ok()?;
    if !r.status().is_success() {
        return None;
    }
    serde_json::from_str(&r.text().await.ok()?).ok()
}
