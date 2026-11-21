//! The world database side of the writes: the overlap check and claim of a spot (place_check of company.py) and the replacement of a
//! company's map rows that the relay sends from the player shards (hexes, Campus, move, map versions, cloud counters).
use crate::game::*;
use crate::hexes::*;
use crate::map::cell_of;
use crate::world::*;
use crate::writes::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

pub const CLOUD_SIZES: [f64; 6] = [0.002, 0.01, 0.05, 0.25, 1.0, 5.0];

pub struct Near {
    pub hid: String,
    pub lat: f64,
    pub lng: f64,
    pub op: String,
    pub built_at: String,
}

fn hex_min_dist(lat1: f64, lng1: f64, lat2: f64, lng2: f64) -> f64 {
    let dlat = (lat2 - lat1) * 111_320.0;
    let dlng = (lng2 - lng1) * 111_320.0 * ((lat1 + lat2) / 2.0).to_radians().cos();
    let two_pi = 2.0 * std::f64::consts::PI;
    let b = dlng.atan2(dlat);
    let bearing = b - two_pi * (b / two_pi).floor(); // Python's % with a positive modulus
    let third = std::f64::consts::PI / 3.0;
    let phi = (bearing - (bearing / third).round_ties_even() * third).abs();
    HEX_R * 3f64.sqrt() / phi.min(std::f64::consts::PI / 6.0 - 0.001).cos()
}

pub fn compound_cells(lat: f64, lng: f64) -> Vec<(f64, f64)> {
    let mut cells = vec![(lat, lng)];
    let d = HEX_R * 3f64.sqrt();
    for k in 0..6 {
        let a = ((60 * k) as f64).to_radians();
        cells.push((lat + d * a.cos() / 111_320.0, lng + d * a.sin() / (111_320.0 * lat.to_radians().cos().max(0.01))));
    }
    cells
}

/// GameError if a hex at (lat, lng) would overlap another; sharing a hex is allowed briefly (company.place_check)
pub fn place_check(near: &[Near], hid: &str, lat: f64, lng: f64, allow_shared: bool, ignore_own_campus: bool, now: i64) -> Result<(), Value> {
    let mut stack: Vec<&Near> = vec![];
    for r in near {
        if ignore_own_campus && r.hid == hid && r.op == "campus" {
            continue;
        }
        let d = dist_m(lat, lng, r.lat, r.lng);
        if d < SHARED_HEX_M {
            stack.push(r);
        } else if d < hex_min_dist(lat, lng, r.lat, r.lng) - 0.1 {
            return Err(err("overlap", "This spot overlaps another hex. Move to a free hex.", "this_spot_overlaps_another_hex_move_to_a_free_hex", json!({})));
        }
    }
    if !stack.is_empty() {
        if !allow_shared || stack.iter().any(|r| r.op == "campus") {
            return Err(err("overlap", "This hex is taken.", "this_hex_is_taken", json!({})));
        }
        if stack.iter().any(|r| r.hid == hid) {
            return Err(err("overlap", "You already have a hex here.", "you_already_have_a_hex_here", json!({})));
        }
        let first = stack.iter().filter_map(|r| parse_iso(&r.built_at)).min().unwrap_or(now);
        if (now - first) as f64 / 1e6 > SHARED_HEX_S as f64 {
            return Err(err("overlap", &format!("A hex can be shared only within {} s of the first one on it.", SHARED_HEX_S), "hex_share_window", json!({"seconds": SHARED_HEX_S})));
        }
    }
    Ok(())
}

/// the hexes (and the cells of Campuses that are moving) within reach of a spot, as far as this database owns their 0.1 degree cells
pub fn nearby_local(db: &Local, lat: f64, lng: f64) -> Vec<Near> {
    nearby_m(db, lat, lng, 60.0)
}

pub fn nearby_m(db: &Local, lat: f64, lng: f64, metres: f64) -> Vec<Near> {
    let dlat = metres / 111_320.0;
    let dlng = dlat / lat.to_radians().cos().max(0.01);
    let mut cells = vec![cell_of(lat - dlat, lng - dlng), cell_of(lat - dlat, lng + dlng), cell_of(lat + dlat, lng - dlng), cell_of(lat + dlat, lng + dlng)];
    cells.sort();
    cells.dedup();
    let mut out = vec![];
    for c in cells {
        for h in crate::hexstore::w_cell(db, c) {
            if h.lat >= lat - dlat && h.lat <= lat + dlat && h.lng >= lng - dlng && h.lng <= lng + dlng {
                out.push(Near { hid: h.hid, lat: h.lat, lng: h.lng, op: h.op, built_at: h.built_at });
            }
        }
    }
    let (mlat, mlng) = (dlat + 60.0 / 111_320.0, dlng + 60.0 / 111_320.0 / lat.to_radians().cos().max(0.01));
    for m in db.w_move().iter() {
        if m.lat >= lat - mlat && m.lat <= lat + mlat && m.lng >= lng - mlng && m.lng <= lng + mlng {
            for (a, b) in compound_cells(m.lat, m.lng) {
                out.push(Near { hid: m.hid.clone(), lat: a, lng: b, op: "campus".to_string(), built_at: String::new() });
            }
        }
    }
    out
}

pub fn near_json(rows: &[Near]) -> Value {
    Value::Array(rows.iter().map(|r| json!({"hid": r.hid, "lat": r.lat, "lng": r.lng, "op": r.op, "built_at": r.built_at})).collect())
}

pub fn near_from_json(v: &Value) -> Vec<Near> {
    v.as_array().map(|a| a.iter().map(|x| Near {
        hid: x["hid"].as_str().unwrap_or("").to_string(), lat: x["lat"].as_f64().unwrap_or(0.0), lng: x["lng"].as_f64().unwrap_or(0.0),
        op: x["op"].as_str().unwrap_or("").to_string(), built_at: x["built_at"].as_str().unwrap_or("").to_string(),
    }).collect()).unwrap_or_default()
}

fn next_map_ver(db: &Local) -> i64 {
    match db.id_seq().name().find(&"mapver".to_string()) {
        Some(mut r) => {
            let n = r.next;
            r.next += 1;
            db.id_seq().name().update(r);
            n as i64
        }
        None => {
            let max = db.map_ver().iter().map(|v| v.ver).max().unwrap_or(0);
            db.id_seq().insert(IdSeq { name: "mapver".to_string(), next: (max + 2) as u64 });
            max + 1
        }
    }
}

/// "nothing changed here" version of the 0.1 degree square of a point
pub fn bump(db: &Local, lat: f64, lng: f64) {
    let cell = cell_of(lat, lng);
    let ver = next_map_ver(db);
    match db.map_ver().cell().find(&cell) {
        Some(mut r) => {
            r.ver = ver;
            db.map_ver().cell().update(r);
        }
        None => {
            db.map_ver().insert(MapVer { cell, ver });
        }
    }
}

/// claim a spot: the overlap check against what this database knows plus `others` (rows of the neighbouring cell databases), then a
/// pending hex row with a new id; the player shard makes it real (or the gateway releases it)
pub fn claim_hex(db: &Local, hid: &str, lat: f64, lng: f64, op: &str, others: &Value, now: i64) -> Result<Value, Value> {
    let mut near = nearby_local(db, lat, lng);
    near.extend(near_from_json(others));
    place_check(&near, hid, lat, lng, true, false, now)?;
    let id = next_id(db, "hex");
    crate::hexstore::w_insert(db, WHex { id, hid: hid.to_string(), lat, lng, op: op.to_string(), item: None, quality: 0, lease_until: None, built_at: iso(now), cell: cell_of(lat, lng), edu: -1, pending_at: Some(iso(now)) });
    Ok(json!({"err": 0, "id": id}))
}

pub fn release_hex(db: &Local, id: u64) {
    if let Some(h) = crate::hexstore::w_find(db, id) {
        if h.pending_at.is_some() {
            crate::hexstore::w_delete(db, id);
        }
    }
}

fn cloud_cell(lat: f64, lng: f64, level: usize) -> (i64, i64) {
    ((lat / CLOUD_SIZES[level]).floor() as i64, (lng / CLOUD_SIZES[level]).floor() as i64)
}

/// replace what the map knows about one company in this database with the snapshot (idempotent); returns the cloud changes
/// [lat, lng, +1 or -1] for the relay to send to the databases that own those cloud squares
pub fn replace_company(db: &Local, doc: &Value, now: i64) -> Value {
    let hid = doc["hid"].as_str().unwrap_or("").to_string();
    let name = doc["name"].as_str().unwrap_or("").to_string();
    let xp = doc["xp"].as_f64().unwrap_or(0.0);
    let created = doc["created_at"].as_str().unwrap_or("").to_string();
    let mut deltas: Vec<Value> = vec![];
    let old: Vec<WHex> = crate::hexstore::w_of(db, &hid);
    let new: Vec<&Value> = doc["hexes"].as_array().map(|a| a.iter().collect()).unwrap_or_default();
    let new_ids: Vec<u64> = new.iter().filter_map(|h| h["id"].as_u64()).collect();
    for o in &old {
        if new_ids.contains(&o.id) {
            continue;
        }
        if let Some(at) = &o.pending_at {
            let age = parse_iso(at).map(|t| (now - t) as f64 / 1e6).unwrap_or(1e9);
            if age < 60.0 {
                continue; // a claim whose build is still on its way
            }
            crate::hexstore::w_delete(db, o.id); // never became real: it is not in the clouds
            continue;
        }
        crate::hexstore::w_delete(db, o.id);
        bump(db, o.lat, o.lng);
        deltas.push(json!([o.lat, o.lng, -1]));
    }
    for h in new {
        let id = h["id"].as_u64().unwrap_or(0);
        let (lat, lng) = (h["lat"].as_f64().unwrap_or(0.0), h["lng"].as_f64().unwrap_or(0.0));
        let row = WHex {
            id, hid: hid.clone(), lat, lng, op: h["op"].as_str().unwrap_or("").to_string(), item: h["item"].as_str().map(|s| s.to_string()),
            quality: h["quality"].as_i64().unwrap_or(0), lease_until: h["lease_until"].as_str().map(|s| s.to_string()),
            built_at: h["built_at"].as_str().unwrap_or("").to_string(), cell: cell_of(lat, lng), edu: h["edu"].as_i64().unwrap_or(-1), pending_at: None,
        };
        match old.iter().find(|o| o.id == id) {
            Some(o) => {
                let same = o.pending_at.is_none() && o.lat == row.lat && o.lng == row.lng && o.op == row.op && o.item == row.item && o.quality == row.quality
                    && o.lease_until == row.lease_until && o.built_at == row.built_at && o.edu == row.edu;
                if !same {
                    crate::hexstore::w_update(db, row);
                    bump(db, lat, lng);
                    if o.pending_at.is_some() {
                        deltas.push(json!([lat, lng, 1]));
                    }
                }
            }
            None => {
                crate::hexstore::w_insert(db, row);
                bump(db, lat, lng);
                deltas.push(json!([lat, lng, 1]));
            }
        }
    }
    // the Campus (it counts only in the database that owns its cell: `campus` is null for the others)
    let oldc = db.w_campus().hid().find(&hid);
    match (&doc["campus"], oldc) {
        (c, Some(o)) if c.is_object() => {
            let (lat, lng, level) = (c["lat"].as_f64().unwrap_or(0.0), c["lng"].as_f64().unwrap_or(0.0), c["level"].as_i64().unwrap_or(0));
            let moved = o.lat != lat || o.lng != lng || o.level != level;
            if moved {
                bump(db, o.lat, o.lng);
                bump(db, lat, lng);
            }
            db.w_campus().hid().update(WCampus { hid: hid.clone(), cell: cell_of(lat, lng), level, lat, lng, name: name.clone(), xp, created_at: created.clone() });
        }
        (c, None) if c.is_object() => {
            let (lat, lng, level) = (c["lat"].as_f64().unwrap_or(0.0), c["lng"].as_f64().unwrap_or(0.0), c["level"].as_i64().unwrap_or(0));
            db.w_campus().insert(WCampus { hid: hid.clone(), cell: cell_of(lat, lng), level, lat, lng, name: name.clone(), xp, created_at: created.clone() });
            bump(db, lat, lng);
        }
        (_, Some(o)) => {
            db.w_campus().hid().delete(&hid);
            bump(db, o.lat, o.lng);
        }
        _ => {}
    }
    // a Campus on its way: its 7 hexes are taken (the cell versions change like the hexes do)
    let oldm = db.w_move().hid().find(&hid);
    match (&doc["move"], oldm) {
        (m, Some(o)) if m.is_object() => {
            let (lat, lng) = (m["lat"].as_f64().unwrap_or(0.0), m["lng"].as_f64().unwrap_or(0.0));
            if o.lat != lat || o.lng != lng {
                bump(db, o.lat, o.lng);
                bump(db, lat, lng);
            }
            db.w_move().hid().update(WMove { hid: hid.clone(), lat, lng, name: name.clone() });
        }
        (m, None) if m.is_object() => {
            let (lat, lng) = (m["lat"].as_f64().unwrap_or(0.0), m["lng"].as_f64().unwrap_or(0.0));
            db.w_move().insert(WMove { hid: hid.clone(), lat, lng, name: name.clone() });
            bump(db, lat, lng);
        }
        (_, Some(o)) => {
            db.w_move().hid().delete(&hid);
            bump(db, o.lat, o.lng);
        }
        _ => {}
    }
    Value::Array(deltas)
}

/// cloud counter changes for the squares this database owns: [level, cy, cx, dn, dlat, dlng]
pub fn cloud_apply(db: &Local, rows: &Value) {
    for r in rows.as_array().map(|a| a.as_slice()).unwrap_or(&[]) {
        let (level, cy, cx) = (r[0].as_i64().unwrap_or(0), r[1].as_i64().unwrap_or(0), r[2].as_i64().unwrap_or(0));
        let (dn, dlat, dlng) = (r[3].as_i64().unwrap_or(0), r[4].as_f64().unwrap_or(0.0), r[5].as_f64().unwrap_or(0.0));
        let key = level * 1_000_000 + cy + 500_000;
        match db.hex_grid().lcy().filter(key).find(|g| g.cx == cx) {
            Some(mut g) => {
                g.n += dn;
                g.slat += dlat;
                g.slng += dlng;
                if g.n <= 0 {
                    db.hex_grid().id().delete(g.id);
                } else {
                    db.hex_grid().id().update(g);
                }
            }
            None => {
                if dn > 0 {
                    db.hex_grid().insert(HexGrid { id: 0, lcy: key, level, cy, cx, n: dn, slat: dlat, slng: dlng });
                }
            }
        }
    }
}

/// what the hexes of this database add to the clouds of one level: [[cy, cx, n, sum lat, sum lng]] (the hexes that really exist, not claims on their way)
pub fn cloud_truth(db: &Local, level: usize) -> Value {
    let mut m: std::collections::BTreeMap<(i64, i64), (i64, f64, f64)> = std::collections::BTreeMap::new();
    crate::hexstore::w_each_raw(db, |h| {
        if h.pending == 0 {
            let e = m.entry(cloud_cell(h.lat, h.lng, level)).or_default();
            e.0 += 1;
            e.1 += h.lat;
            e.2 += h.lng;
        }
    });
    Value::Array(m.into_iter().map(|((cy, cx), (n, a, b))| json!([cy, cx, n, a, b])).collect())
}

/// the clouds of one level in this database are made to equal `rows` (what all databases' hexes add up to for the squares it owns); returns how many squares changed
pub fn cloud_reconcile(db: &Local, level: usize, rows: &Value) -> Value {
    let mut want: std::collections::BTreeMap<(i64, i64), (i64, f64, f64)> = std::collections::BTreeMap::new();
    for r in rows.as_array().map(|a| a.as_slice()).unwrap_or(&[]) {
        want.insert((r[0].as_i64().unwrap_or(0), r[1].as_i64().unwrap_or(0)), (r[2].as_i64().unwrap_or(0), r[3].as_f64().unwrap_or(0.0), r[4].as_f64().unwrap_or(0.0)));
    }
    let mut fixed = 0;
    let have: Vec<HexGrid> = db.hex_grid().iter().filter(|g| g.level == level as i64).collect();
    let mut seen = std::collections::HashSet::new();
    for g in have {
        seen.insert((g.cy, g.cx));
        match want.get(&(g.cy, g.cx)) {
            None => {
                db.hex_grid().id().delete(g.id);
                fixed += 1;
            }
            Some((n, a, b)) => {
                if g.n != *n || (g.slat - a).abs() > 1e-6 * a.abs().max(1.0) || (g.slng - b).abs() > 1e-6 * b.abs().max(1.0) {
                    let mut u = g.clone();
                    u.n = *n;
                    u.slat = *a;
                    u.slng = *b;
                    db.hex_grid().id().update(u);
                    fixed += 1;
                }
            }
        }
    }
    for ((cy, cx), (n, a, b)) in want {
        if !seen.contains(&(cy, cx)) && n > 0 {
            db.hex_grid().insert(HexGrid { id: 0, lcy: (level as i64) * 1_000_000 + cy + 500_000, level: level as i64, cy, cx, n, slat: a, slng: b });
            fixed += 1;
        }
    }
    json!({"err": 0, "fixed": fixed})
}

pub fn cloud_cells_of(lat: f64, lng: f64) -> Vec<(usize, i64, i64)> {
    (0..CLOUD_SIZES.len()).map(|l| {
        let (cy, cx) = cloud_cell(lat, lng, l);
        (l, cy, cx)
    }).collect()
}

/// claim the 7 hexes of a Campus (place: pending hex rows with new ids) or of a move (a move row): the overlap check for every cell
pub fn fnv1a(s: &str) -> u64 {
    let mut h: u64 = 0xcbf29ce484222325;
    for b in s.bytes() {
        h = (h ^ b as u64).wrapping_mul(0x100000001b3);
    }
    h
}

pub fn claim_compound(db: &Local, hid: &str, name: &str, lat: f64, lng: f64, is_move: bool, others: &Value, w: u64, now: i64) -> Result<Value, Value> {
    let mut near = nearby_m(db, lat, lng, 90.0);
    near.extend(near_from_json(others));
    let cells = compound_cells(lat, lng);
    for (clat, clng) in &cells {
        place_check(&near, hid, *clat, *clng, false, is_move, now)?;
    }
    if is_move {
        match db.w_move().hid().find(&hid.to_string()) {
            Some(_) => db.w_move().hid().update(WMove { hid: hid.to_string(), lat, lng, name: name.to_string() }),
            None => db.w_move().insert(WMove { hid: hid.to_string(), lat, lng, name: name.to_string() }),
        };
        return Ok(json!({"err": 0, "ids": []}));
    }
    let mut ids = vec![];
    let own = db.shard_info().k().find(&0).map(|s| s.no).unwrap_or(0);
    for (clat, clng) in cells {
        let id = next_id(db, "hex");
        // a cell that belongs to another world database is protected by the relay when the company's snapshot arrives (a pending row
        // here would stay: the company has nothing else in this database for the relay to clean up with)
        if w > 0 && fnv1a(&cell_of(clat, clng).to_string()) % w != own {
            ids.push(id);
            continue;
        }
        crate::hexstore::w_insert(db, WHex { id, hid: hid.to_string(), lat: clat, lng: clng, op: "campus".to_string(), item: None, quality: 0, lease_until: None, built_at: iso(now), cell: cell_of(clat, clng), edu: -1, pending_at: Some(iso(now)) });
        ids.push(id);
    }
    Ok(json!({"err": 0, "ids": ids}))
}

pub fn release_compound(db: &Local, hid: &str, ids: &[u64], is_move: bool) {
    if is_move {
        db.w_move().hid().delete(&hid.to_string());
    } else {
        for id in ids {
            release_hex(db, *id);
        }
    }
}

/// claims whose build never reached the player shard (or never confirmed): [{id, hid}] older than `secs`
pub fn pending_stale(db: &Local, secs: f64, now: i64) -> Value {
    let mut out = vec![];
    crate::hexstore::w_each_raw(db, |h| {
        if h.pending != 0 && (now - h.pending) as f64 / 1e6 > secs {
            out.push(json!({"id": h.id, "hid": crate::hexstore::hid_str(h.ha, h.hb)}));
        }
    });
    Value::Array(out)
}
