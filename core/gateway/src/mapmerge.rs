//! The map is answered by the world databases: each owns the 0.1 degree cells whose hash falls to it. A request asks only the
//! databases whose cells overlap the box (usually one) and the answers are merged here.
use serde_json::{json, Value};
use std::collections::{BTreeSet, HashMap};

pub const CLOUD_SIZES: [f64; 6] = [0.002, 0.01, 0.05, 0.25, 1.0, 5.0];
const MAP_CAMPUSES: usize = 500;
const MAP_HEXES: usize = 5000;
const MAP_DOTS: usize = 50000;
const MAP_CLOUDS: usize = 20000;

pub fn fnv1a(s: &str) -> u64 {
    let mut h: u64 = 0xcbf29ce484222325;
    for b in s.bytes() {
        h = (h ^ b as u64).wrapping_mul(0x100000001b3);
    }
    h
}

fn floor10(v: f64) -> i64 {
    (v * 10.0).floor() as i64
}

pub fn cell_of(lat: f64, lng: f64) -> i64 {
    (floor10(lat) + 900) * 4000 + floor10(lng) + 1800
}

pub fn cell_shard(cell: i64, w: u64) -> u64 {
    fnv1a(&cell.to_string()) % w
}

fn num(f: &HashMap<String, String>, k: &str) -> Option<f64> {
    f.get(k)?.parse::<f64>().ok().filter(|v| v.is_finite())
}

/// the world databases that own the cells a request needs (None: the request is not valid, let a database say so)
pub fn shards_for(f: &HashMap<String, String>, w: u64) -> Option<Vec<u64>> {
    let (s, we, n, e) = (num(f, "south")?, num(f, "west")?, num(f, "north")?, num(f, "east")?);
    let all: Vec<u64> = (0..w).collect();
    let detail = f.get("detail").map(|d| d.as_str()).unwrap_or("1");
    let mut set = BTreeSet::new();
    // the Campuses and the map versions of the box live in the databases of its 0.1 degree cells, whatever the request is
    {
        let (r0, r1, c0, c1) = (floor10(s), floor10(n), floor10(we), floor10(e));
        if (r1 - r0 + 1) * (c1 - c0 + 1) > 20000 {
            return Some(all);
        }
        for r in r0..=r1 {
            for c in c0..=c1 {
                set.insert(cell_shard((r + 900) * 4000 + c + 1800, w));
            }
        }
    }
    if detail == "0" && f.contains_key("cloud") {
        // a cloud cell belongs to the 0.1 degree cell of its south west corner
        let level = f.get("cloud")?.parse::<i64>().ok()?.max(0).min(5) as usize;
        let z = CLOUD_SIZES[level];
        let (cy0, cy1, cx0, cx1) = ((s / z).floor() as i64, (n / z).floor() as i64, (we / z).floor() as i64, (e / z).floor() as i64);
        if (cy1 - cy0 + 1) * (cx1 - cx0 + 1) > 20000 {
            return Some(all);
        }
        for cy in cy0..=cy1 {
            for cx in cx0..=cx1 {
                set.insert(cell_shard(cell_of(cy as f64 * z, cx as f64 * z), w));
            }
        }
    } else {
        let (r0, r1, c0, c1) = (floor10(s), floor10(n), floor10(we), floor10(e));
        if (r1 - r0 + 1) * (c1 - c0 + 1) > 20000 {
            return Some(all);
        }
        for r in r0..=r1 {
            for c in c0..=c1 {
                set.insert(cell_shard((r + 900) * 4000 + c + 1800, w));
            }
        }
    }
    Some(set.into_iter().collect())
}

fn arr(v: &Value, k: &str) -> Vec<Value> {
    v.get(k).and_then(|x| x.as_array()).cloned().unwrap_or_default()
}

fn flag(v: &Value, k: &str) -> bool {
    v.get(k).and_then(|x| x.as_bool()).unwrap_or(false)
}

/// the signature of the merged answer, from the answers (or probes) of the world databases of a view.
/// Every world database counts its own versions, so a maximum would hide a change in a database whose counter is lower than
/// another's (a friend's new hex never reached the others until a full reload). Counters only go up, so their sum goes up
/// whenever any database changed anything in the box.
pub fn merged_sig(results: &[Value], f: &HashMap<String, String>) -> String {
    let detail = f.get("detail").map(|d| d.as_str()).unwrap_or("1");
    let cloud = f.get("cloud").map(|c| c.as_str()).unwrap_or("");
    let ver: i64 = results.iter().filter_map(|r| r.get("sig")?.as_str()?.split('.').next()?.parse::<i64>().ok()).sum();
    format!("{}.{}.{}", ver, detail, cloud)
}

/// the answers of several world databases as one answer (what one database holding everything would have said)
pub fn merge(results: Vec<Value>, f: &HashMap<String, String>, hid: &str) -> Value {
    let _ = hid;
    if let Some(bad) = results.iter().find(|r| r.get("err").and_then(|x| x.as_i64()).unwrap_or(0) != 0) {
        return bad.clone();
    }
    let detail = f.get("detail").map(|d| d.as_str()).unwrap_or("1").to_string();
    let cloud = f.get("cloud").cloned().unwrap_or_default();
    let sig = merged_sig(&results, f);
    if f.get("sig").map(|x| x.as_str()) == Some(sig.as_str()) {
        return json!({"err": 0, "same": 1, "sig": sig});
    }
    let mut campuses: Vec<Value> = results.iter().flat_map(|r| arr(r, "campuses")).collect();
    campuses.sort_by(|a, b| {
        let key = |c: &Value| (!flag(c, "own"), -c["level"].as_i64().unwrap_or(0));
        key(a)
            .cmp(&key(b))
            .then(b["_xp"].as_f64().unwrap_or(0.0).partial_cmp(&a["_xp"].as_f64().unwrap_or(0.0)).unwrap_or(std::cmp::Ordering::Equal))
            .then(a["_ca"].as_str().unwrap_or("").cmp(b["_ca"].as_str().unwrap_or("")))
    });
    campuses.truncate(MAP_CAMPUSES);
    let mut more = campuses.len() == MAP_CAMPUSES || results.iter().any(|r| flag(r, "more"));
    for c in campuses.iter_mut() {
        if let Some(o) = c.as_object_mut() {
            o.remove("_xp");
            o.remove("_ca");
        }
    }
    let moves: Vec<Value> = results.iter().flat_map(|r| arr(r, "moves")).collect();
    let mut res = json!({"err": 0, "sig": sig, "campuses": campuses, "moves": moves});
    if detail == "0" && !cloud.is_empty() {
        let mut cl: Vec<Value> = results.iter().flat_map(|r| arr(r, "clouds")).collect();
        if cl.len() / 3 >= MAP_CLOUDS {
            more = true;
            cl.truncate(MAP_CLOUDS * 3);
        }
        res["clouds"] = Value::Array(cl);
    } else if detail == "0" {
        let mut dots: Vec<Value> = results.iter().flat_map(|r| arr(r, "dots")).collect();
        if dots.len() / 2 >= MAP_DOTS {
            more = true;
            dots.truncate(MAP_DOTS * 2);
        }
        res["dots"] = Value::Array(dots);
    } else {
        let (s, w, n, e) = (num(f, "south").unwrap_or(0.0), num(f, "west").unwrap_or(0.0), num(f, "north").unwrap_or(0.0), num(f, "east").unwrap_or(0.0));
        let (clat, clng) = ((s + n) / 2.0, (w + e) / 2.0);
        let (hh, hw) = (((n - s) / 2.0).max(1e-9), ((e - w) / 2.0).max(1e-9));
        let all: Vec<Value> = results.iter().flat_map(|r| arr(r, "hexes")).collect();
        let (mut real, sites): (Vec<Value>, Vec<Value>) = all.into_iter().partition(|h| !h["id"].is_null());
        let key = |h: &Value| ((h["lat"].as_f64().unwrap_or(0.0) - clat).abs() / hh).max((h["lng"].as_f64().unwrap_or(0.0) - clng).abs() / hw);
        real.sort_by(|a, b| key(a).partial_cmp(&key(b)).unwrap().then(a["id"].as_u64().cmp(&b["id"].as_u64())));
        if real.len() > MAP_HEXES {
            real.truncate(MAP_HEXES);
        }
        if real.len() == MAP_HEXES {
            more = true;
            let reach = real.iter().map(|h| key(h)).fold(0.0, f64::max);
            let k = (reach - 1e-9).max(0.0);
            res["cover"] = json!([clat - k * hh, clng - k * hw, clat + k * hh, clng + k * hw]);
            let cl: Vec<Value> = results.iter().flat_map(|r| arr(r, "clouds")).take(MAP_CLOUDS * 3).collect();
            res["clouds"] = Value::Array(cl);
        }
        real.extend(sites);
        res["hexes"] = Value::Array(real);
    }
    res["more"] = json!(more);
    res
}

#[cfg(test)]
mod tests {
    use super::*;

    fn answer(ver: i64) -> Value {
        json!({"err": 0, "sig": format!("{}.1.", ver), "more": false, "campuses": [], "moves": [], "hexes": []})
    }

    fn sig_of(a: i64, b: i64) -> String {
        let f: HashMap<String, String> = [("detail".to_string(), "1".to_string())].into_iter().collect();
        merge(vec![answer(a), answer(b)], &f, "h")["sig"].as_str().unwrap().to_string()
    }

    /// a change in a world database whose counter is below another's must change the merged signature
    #[test]
    fn a_change_in_a_database_with_a_lower_counter_changes_the_signature() {
        assert_ne!(sig_of(5000, 300), sig_of(5000, 301));
        assert_ne!(sig_of(5000, 300), sig_of(5001, 300));
        assert_eq!(sig_of(5000, 300), sig_of(5000, 300));
    }

    /// the client's old signature answers "same" only while nothing changed
    #[test]
    fn same_only_while_nothing_changed() {
        let mut f: HashMap<String, String> = [("detail".to_string(), "1".to_string())].into_iter().collect();
        f.insert("sig".to_string(), sig_of(5000, 300));
        assert_eq!(merge(vec![answer(5000), answer(300)], &f, "h")["same"], json!(1));
        assert!(merge(vec![answer(5000), answer(301)], &f, "h").get("same").is_none());
    }
}

#[cfg(test)]
mod sig_tests {
    use super::*;

    /// what the gateway compares with the app's sig: the same number the full merge would have made
    #[test]
    fn probe_signature_equals_the_merged_signature() {
        let f: HashMap<String, String> = [("detail".to_string(), "1".to_string())].into_iter().collect();
        let probes = vec![json!({"err": 0, "sig": "5000.1.", "probe": 1}), json!({"err": 0, "sig": "300.1.", "probe": 1})];
        let full = vec![
            json!({"err": 0, "sig": "5000.1.", "more": false, "campuses": [], "moves": [], "hexes": []}),
            json!({"err": 0, "sig": "300.1.", "more": false, "campuses": [], "moves": [], "hexes": []}),
        ];
        assert_eq!(merged_sig(&probes, &f), merged_sig(&full, &f));
        assert_eq!(merged_sig(&probes, &f), "5300.1.");
        assert_eq!(merge(full, &f, "h")["sig"], json!("5300.1."));
    }

    #[test]
    fn cloud_level_is_part_of_the_signature() {
        let f: HashMap<String, String> = [("detail".to_string(), "0".to_string()), ("cloud".to_string(), "3".to_string())].into_iter().collect();
        assert_eq!(merged_sig(&[json!({"sig": "7.0.3"})], &f), "7.0.3");
    }
}
