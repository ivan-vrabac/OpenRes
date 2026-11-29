//! /api/v3/map: everything on the map in an area (a port of company.py map_view, map_sig, clouds, compound_cells).
use crate::game::*;
use crate::world::*;
use serde_json::{json, Value};
use spacetimedb::{Local, Table};

const MAP_CAMPUSES: usize = 500;
const MAP_HEXES: usize = 5000;
const MAP_DOTS: usize = 50000;
const MAP_CLOUDS: usize = 20000;
const SHARED_HEX_S: f64 = 60.0;   // owner 2026-11-29: 30 to 60 (keep equal to hexes.rs)
const LEASE_CRITICAL_DAYS: f64 = 30.0;
const HEX_R: f64 = 15.0;
const CLOUD_SIZES: [f64; 6] = [0.002, 0.01, 0.05, 0.25, 1.0, 5.0];

fn floor10(v: f64) -> i64 {
    (v * 10.0).floor() as i64
}

pub fn cell_of(lat: f64, lng: f64) -> i64 {
    (floor10(lat) + 900) * 4000 + floor10(lng) + 1800
}

fn compound_cells(lat: f64, lng: f64) -> Vec<(f64, f64)> {
    let mut cells = vec![(lat, lng)];
    let d = HEX_R * 3f64.sqrt();
    for k in 0..6 {
        let a = (60.0 * k as f64).to_radians();
        cells.push((lat + d * a.cos() / 111_320.0, lng + d * a.sin() / (111_320.0 * (lat.to_radians().cos()).max(0.01))));
    }
    cells
}

fn r6(x: f64) -> f64 {
    // Python's round(x, 6): the fast way unless x is close to a tie (then the exact decimal rounding)
    let y = x * 1e6;
    let fl = y.floor();
    if ((y - fl) - 0.5).abs() > 1e-6 && y.abs() < 1e15 {
        return y.round() / 1e6;
    }
    round(x, 6)
}

/// the cells (as ranges per row of 0.1 degrees) of a box
fn cell_rows(s: f64, w: f64, n: f64, e: f64) -> Vec<(i64, i64)> {
    let (c0, c1) = (floor10(w) + 1800, floor10(e) + 1800);
    (floor10(s)..=floor10(n)).map(|r| ((r + 900) * 4000 + c0, (r + 900) * 4000 + c1)).collect()
}

fn map_sig(db: &Local, s: f64, w: f64, n: f64, e: f64) -> String {
    let rows = floor10(n) - floor10(s) + 1;
    let (c0, c1) = (floor10(w) + 1800, floor10(e) + 1800);
    let v = if rows * (c1 - c0 + 1) > 400 {
        db.map_ver().iter().map(|m| m.ver).max().unwrap_or(0)
    } else {
        let mut best = 0;
        for (a, b) in cell_rows(s, w, n, e) {
            for cell in a..=b {
                if let Some(m) = db.map_ver().cell().find(&cell) {
                    best = best.max(m.ver);
                }
            }
        }
        best
    };
    v.to_string()
}

fn clouds(db: &Local, level: usize, s: f64, w: f64, n: f64, e: f64) -> Vec<f64> {
    let z = CLOUD_SIZES[level];
    let (cy0, cy1) = ((s / z).floor() as i64, (n / z).floor() as i64);
    let (cx0, cx1) = ((w / z).floor() as i64, (e / z).floor() as i64);
    let mut rows: Vec<HexGrid> = vec![];
    for cy in cy0..=cy1 {
        let key = level as i64 * 1_000_000 + cy + 500_000;
        for r in db.hex_grid().lcy().filter(&key) {
            if r.cx >= cx0 && r.cx <= cx1 {
                rows.push(r);
            }
        }
    }
    rows.sort_by_key(|r| (r.cy, r.cx));
    rows.truncate(MAP_CLOUDS);
    let mut out = vec![];
    for r in rows {
        out.push(r6(r.slat / r.n as f64));
        out.push(r6(r.slng / r.n as f64));
        out.push(r.n as f64);
    }
    out
}

pub struct Q {
    pub hid: String,
    pub s: f64,
    pub w: f64,
    pub n: f64,
    pub e: f64,
    pub detail: String,
    pub cloud: Option<i64>,
    pub sig: Option<String>,
    pub merge: bool,
    /// only the signature (the gateway asks every database of a view this first, and fetches the full answers only when it changed)
    pub probe: bool,
}

pub fn map_json(db: &Local, q: &Q, now: i64) -> Value {
    let (s, w, n, e) = (q.s, q.w, q.n, q.e);
    let sig = format!("{}.{}.{}", map_sig(db, s, w, n, e), q.detail, q.cloud.map(|c| c.to_string()).unwrap_or_default());
    if q.probe {
        return json!({"err": 0, "sig": sig, "probe": 1});
    }
    if q.sig.as_deref() == Some(sig.as_str()) {
        return json!({"err": 0, "same": 1, "sig": sig});
    }
    let mut campuses: Vec<WCampus> = vec![];
    for (a, b) in cell_rows(s, w, n, e) {
        for c in db.w_campus().cell().filter(a..=b) {
            if c.level > 0 && c.lat >= s && c.lat <= n && c.lng >= w && c.lng <= e {
                campuses.push(c);
            }
        }
    }
    // own first, then the highest level, then the one with more invested, then the older company
    campuses.sort_by(|x, y| {
        (y.hid == q.hid)
            .cmp(&(x.hid == q.hid))
            .then(y.level.cmp(&x.level))
            .then(y.xp.partial_cmp(&x.xp).unwrap_or(std::cmp::Ordering::Equal))
            .then(x.created_at.cmp(&y.created_at))
    });
    campuses.truncate(MAP_CAMPUSES);
    let more = campuses.len() == MAP_CAMPUSES;
    let camp_json: Vec<Value> = campuses
        .iter()
        .map(|c| {
            let mut v = json!({"own": c.hid == q.hid, "level": c.level, "lat": c.lat, "lng": c.lng, "name": c.name});
            if q.merge {
                v["_xp"] = json!(c.xp);
                v["_ca"] = json!(c.created_at);
            }
            v
        })
        .collect();
    let mut res = json!({"err": 0, "sig": sig, "more": more, "campuses": camp_json});
    let moves: Vec<WMove> = db.w_move().iter().filter(|m| m.lat >= s && m.lat <= n && m.lng >= w && m.lng <= e).collect();
    res["moves"] = Value::Array(moves.iter().map(|m| json!({"own": m.hid == q.hid, "lat": m.lat, "lng": m.lng, "name": m.name})).collect());
    let site_cells: Vec<(String, (f64, f64))> = moves.iter().flat_map(|m| compound_cells(m.lat, m.lng).into_iter().map(move |c| (m.hid.clone(), c))).collect();
    if q.detail == "0" && q.cloud.is_some() {
        let level = (q.cloud.unwrap().max(0) as usize).min(CLOUD_SIZES.len() - 1);
        let mut cl = clouds(db, level, s, w, n, e);
        let cut = cl.len() / 3 == MAP_CLOUDS;
        res["more"] = json!(more || cut);
        for (_, c) in &site_cells {
            cl.push(r6(c.0));
            cl.push(r6(c.1));
            cl.push(1.0);
        }
        res["clouds"] = json!(cl);
        return res;
    }
    // the hexes in the box (cell index first, then the exact box)
    let mut hexes: Vec<WHex> = vec![];
    let limit = if q.detail == "0" { MAP_DOTS } else { usize::MAX };
    'cells: for (a, b) in cell_rows(s, w, n, e) {
        for h in crate::hexstore::w_cells(db, a, b) {
            if h.lat >= s && h.lat <= n && h.lng >= w && h.lng <= e {
                hexes.push(h);
                if hexes.len() >= limit {
                    break 'cells;
                }
            }
        }
    }
    if q.detail == "0" {
        res["more"] = json!(more || hexes.len() == MAP_DOTS);
        let mut dots = vec![];
        for h in &hexes {
            dots.push(r6(h.lat));
            dots.push(r6(h.lng));
        }
        for (_, c) in &site_cells {
            dots.push(r6(c.0));
            dots.push(r6(c.1));
        }
        res["dots"] = json!(dots);
        return res;
    }
    if (n - s) * (e - w) > 0.05 {
        return json!({"err": 1, "code": "too_big", "key": "zoom_in_to_see_hexes", "msg": "Zoom in to see hexes"});
    }
    let (clat, clng) = ((s + n) / 2.0, (w + e) / 2.0);
    let (hh, hw) = (((n - s) / 2.0).max(1e-9), ((e - w) / 2.0).max(1e-9));
    hexes.sort_by(|a, b| {
        let ka = ((a.lat - clat).abs() / hh).max((a.lng - clng).abs() / hw);
        let kb = ((b.lat - clat).abs() / hh).max((b.lng - clng).abs() / hw);
        ka.partial_cmp(&kb).unwrap().then(a.id.cmp(&b.id))
    });
    hexes.truncate(MAP_HEXES);
    let mut reach: f64 = 0.0;
    let mut out: Vec<Value> = vec![];
    for r in &hexes {
        reach = reach.max((r.lat - clat).abs() / hh).max((r.lng - clng).abs() / hw);
        let mine = r.hid == q.hid;
        let mut hx = json!({"id": r.id, "lat": r.lat, "lng": r.lng, "op": r.op, "item": r.item, "own": mine});
        let age = secs(now, parse_iso(&r.built_at).unwrap_or(now));
        if r.op != "campus" && age < SHARED_HEX_S {
            hx["shareFor"] = json!(round(SHARED_HEX_S - age, 1));
        }
        if mine && r.op != "campus" {
            hx["quality"] = json!(r.quality);
            hx["edu"] = if r.edu >= 0 { json!(r.edu) } else { Value::Null };
            let days = secs(parse_iso(r.lease_until.as_deref().unwrap_or("")).unwrap_or(now), now) / 86400.0;
            if days < LEASE_CRITICAL_DAYS {
                hx["leaseDays"] = json!(round(days, 2));
            }
        }
        out.push(hx);
    }
    if out.len() == MAP_HEXES {
        res["more"] = json!(true);
        let k = (reach - 1e-9).max(0.0);
        res["cover"] = json!([clat - k * hh, clng - k * hw, clat + k * hh, clng + k * hw]);
        res["clouds"] = json!(clouds(db, 0, s, w, n, e));
    }
    for (owner, c) in &site_cells {
        out.push(json!({"id": Value::Null, "lat": c.0, "lng": c.1, "op": "campus", "item": Value::Null, "own": *owner == q.hid}));
    }
    res["hexes"] = Value::Array(out);
    res
}
