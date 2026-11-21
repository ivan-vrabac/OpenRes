//! Compact storage of hexes (2026-11-20). A hex used to be a row of five strings and a 32 character company id, about 500 bytes of memory with
//! its index and its twin in the world database. The compact rows (co_hex in a player shard, w_hexc in a world database) hold small numbers:
//! the company id as two u64, operation and item as one byte each, quality as one byte, the dates as microseconds.
//! The rest of the module keeps working with the readable structs (CoHexes, WHex); this file turns them into rows and back.
//! The old tables (co_hexes, w_hex) stay in the schema, empty, because a published module cannot drop a table: they hold the rows of the
//! old format until `migrate_company` (called on every read of a company) or the `/migrate_hexes` route has moved them.
use crate::game::{iso, parse_iso};
use crate::tables::*;
use crate::world::*;
use spacetimedb::{Local, Table};

// The codes are stored: only ever append to these lists.
pub const OPS: [&str; 9] = ["campus", "mine", "oil_well", "logging_camp", "farm", "ranch", "fish_farm", "solar_farm", "wind_farm"];
pub const ITEMS: [&str; 33] = [
    "stone", "sand", "clay", "limestone", "coal", "iron_ore", "copper_ore", "bauxite", "gold_ore", "lithium_ore", "uranium_ore", "coltan", "crude_oil", "wood", "wheat",
    "potatoes", "corn", "tomatoes", "sugar_beet", "apples", "grapes", "cotton", "milk", "eggs", "wool", "honey", "beef", "pork", "chicken", "carp", "trout", "sardines",
    "electricity",
];

fn op_code(s: &str) -> u8 {
    OPS.iter().position(|o| *o == s).map(|i| i as u8 + 1).unwrap_or_else(|| panic!("hex operation not known: {}", s))
}

fn op_name(c: u8) -> String {
    OPS.get((c as usize).wrapping_sub(1)).copied().unwrap_or("").to_string()
}

fn item_code(s: &Option<String>) -> u8 {
    match s {
        None => 0,
        Some(s) => ITEMS.iter().position(|o| *o == s.as_str()).map(|i| i as u8 + 1).unwrap_or_else(|| panic!("hex item not known: {}", s)),
    }
}

fn item_name(c: u8) -> Option<String> {
    if c == 0 {
        None
    } else {
        ITEMS.get(c as usize - 1).map(|s| s.to_string())
    }
}

/// a company id is 32 hex digits: two numbers (the first is indexed, both are compared)
pub fn hk_opt(hid: &str) -> Option<(u64, u64)> {
    if hid.len() != 32 || !hid.is_ascii() {
        return None;
    }
    Some((u64::from_str_radix(&hid[..16], 16).ok()?, u64::from_str_radix(&hid[16..], 16).ok()?))
}

/// for writing: a company id that is not 32 hex digits cannot be stored (real ones always are)
pub fn hk(hid: &str) -> (u64, u64) {
    hk_opt(hid).unwrap_or_else(|| panic!("company id is not 32 hex digits: {}", hid))
}

pub fn hid_str(a: u64, b: u64) -> String {
    format!("{:016x}{:016x}", a, b)
}

fn us(s: &str) -> i64 {
    parse_iso(s).unwrap_or(0)
}

fn us_opt(s: &Option<String>) -> i64 {
    s.as_deref().map(us).unwrap_or(0)
}

fn iso_or_empty(v: i64) -> String {
    if v == 0 {
        String::new()
    } else {
        iso(v)
    }
}

fn iso_opt(v: i64) -> Option<String> {
    if v == 0 {
        None
    } else {
        Some(iso(v))
    }
}

fn enc(h: &CoHexes) -> CoHexRow {
    let (ha, hb) = hk(&h.hid);
    CoHexRow { id: h.id, ha, hb, lat: h.lat, lng: h.lng, op: op_code(&h.op), item: item_code(&h.item), quality: h.quality.clamp(0, 255) as u8, built: us(&h.built_at), lease: us_opt(&h.lease_until) }
}

fn dec(r: &CoHexRow) -> CoHexes {
    CoHexes { id: r.id, hid: hid_str(r.ha, r.hb), lat: r.lat, lng: r.lng, op: op_name(r.op), item: item_name(r.item), quality: r.quality as i64, built_at: iso_or_empty(r.built), lease_until: iso_opt(r.lease) }
}

/// move the old format rows of one company into the compact table (a no-op, and cheap, once everything has been moved)
pub fn migrate_company(db: &Local, hid: &str) {
    let old: Vec<CoHexes> = db.co_hexes().hid().filter(&hid.to_string()).collect();
    for h in old {
        db.co_hexes().id().delete(h.id);
        db.co_hex().insert(enc(&h));
    }
}

pub fn hexes_of(db: &Local, hid: &str) -> Vec<CoHexes> {
    migrate_company(db, hid);
    let Some((ha, hb)) = hk_opt(hid) else { return vec![] };
    db.co_hex().ha().filter(&ha).filter(|r| r.hb == hb).map(|r| dec(&r)).collect()
}

pub fn count_non_campus(db: &Local, hid: &str) -> usize {
    migrate_company(db, hid);
    let Some((ha, hb)) = hk_opt(hid) else { return 0 };
    db.co_hex().ha().filter(&ha).filter(|r| r.hb == hb && r.op != 1).count()
}

pub fn find(db: &Local, id: u64) -> Option<CoHexes> {
    if let Some(r) = db.co_hex().id().find(&id) {
        return Some(dec(&r));
    }
    // a row not moved yet: move its company, then it is there
    let old = db.co_hexes().id().find(&id)?;
    migrate_company(db, &old.hid);
    db.co_hex().id().find(&id).map(|r| dec(&r))
}

/// does hex `id` belong to company `hid`
pub fn owned_by(db: &Local, hid: &str, id: u64) -> bool {
    find(db, id).map(|h| h.hid == hid).unwrap_or(false)
}

pub fn insert(db: &Local, h: CoHexes) -> CoHexes {
    let r = db.co_hex().insert(enc(&h));
    dec(&r)
}

pub fn update(db: &Local, h: &CoHexes) {
    db.co_hex().id().update(enc(h));
}

pub fn delete(db: &Local, id: u64) {
    db.co_hex().id().delete(id);
    db.co_hexes().id().delete(id);
}

/// all the hexes of a company go (account deletion, wipe): the compact rows and any old format rows; returns how many
pub fn wipe_company(db: &Local, hid: &str) -> i64 {
    let old: Vec<u64> = db.co_hexes().hid().filter(&hid.to_string()).map(|h| h.id).collect();
    let Some((ha, hb)) = hk_opt(hid) else { return 0 };
    let new: Vec<u64> = db.co_hex().ha().filter(&ha).filter(|r| r.hb == hb).map(|r| r.id).collect();
    for id in &old {
        db.co_hexes().id().delete(*id);
    }
    for id in &new {
        db.co_hex().id().delete(*id);
    }
    (old.len() + new.len()) as i64
}

/// every hex of the shard (boards): decoded one by one
pub fn each(db: &Local, mut f: impl FnMut(CoHexes)) {
    let t = db.co_hex();
    for r in t.iter() {
        f(dec(&r));
    }
}

/// move up to `limit` old rows of a player shard; returns how many are left
pub fn migrate_batch(db: &Local, limit: usize) -> usize {
    let old: Vec<CoHexes> = db.co_hexes().iter().take(limit).collect();
    for h in old {
        db.co_hexes().id().delete(h.id);
        db.co_hex().insert(enc(&h));
    }
    db.co_hexes().iter().count()
}

// ---- the world database --------------------------------------------------------------------------------------------------

fn w_enc(h: &WHex) -> WHexRow {
    let (ha, hb) = hk(&h.hid);
    WHexRow {
        id: h.id, ha, hb, lat: h.lat, lng: h.lng, op: op_code(&h.op), item: item_code(&h.item), quality: h.quality.clamp(0, 255) as u8, lease: us_opt(&h.lease_until),
        built: us(&h.built_at), cell: h.cell, edu: h.edu.clamp(-1, 100) as i8, pending: us_opt(&h.pending_at),
    }
}

fn w_dec(r: &WHexRow) -> WHex {
    WHex {
        id: r.id, hid: hid_str(r.ha, r.hb), lat: r.lat, lng: r.lng, op: op_name(r.op), item: item_name(r.item), quality: r.quality as i64, lease_until: iso_opt(r.lease),
        built_at: iso_or_empty(r.built), cell: r.cell, edu: r.edu as i64, pending_at: iso_opt(r.pending),
    }
}

pub fn w_insert(db: &Local, h: WHex) {
    db.w_hexc().insert(w_enc(&h));
}

pub fn w_update(db: &Local, h: WHex) {
    db.w_hexc().id().update(w_enc(&h));
}

pub fn w_find(db: &Local, id: u64) -> Option<WHex> {
    db.w_hexc().id().find(&id).map(|r| w_dec(&r))
}

pub fn w_delete(db: &Local, id: u64) {
    db.w_hexc().id().delete(id);
}

pub fn w_of(db: &Local, hid: &str) -> Vec<WHex> {
    let Some((ha, hb)) = hk_opt(hid) else { return vec![] };
    db.w_hexc().ha().filter(&ha).filter(|r| r.hb == hb).map(|r| w_dec(&r)).collect()
}

/// the rows of the cells in a range of cell numbers (one by one: the map stops early on a crowded box)
pub fn w_cells(db: &Local, a: i64, b: i64) -> impl Iterator<Item = WHex> + '_ {
    db.w_hexc().cell().filter(a..=b).map(|r| w_dec(&r))
}

pub fn w_cell(db: &Local, c: i64) -> impl Iterator<Item = WHex> + '_ {
    db.w_hexc().cell().filter(c).map(|r| w_dec(&r))
}

/// every row as it is stored (no decoding): for the clouds and the stale claims
pub fn w_each_raw(db: &Local, mut f: impl FnMut(&WHexRow)) {
    let t = db.w_hexc();
    for r in t.iter() {
        f(&r);
    }
}

/// move up to `limit` old rows of a world database; returns how many are left
pub fn w_migrate_batch(db: &Local, limit: usize) -> usize {
    let old: Vec<WHex> = db.w_hex().iter().take(limit).collect();
    for h in old {
        db.w_hex().id().delete(h.id);
        w_insert(db, h);
    }
    db.w_hex().iter().count()
}
