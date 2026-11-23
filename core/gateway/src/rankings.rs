//! The leaderboards, the biggest Campus of every country and the public company profile: ports of systems/rankings.py and
//! systems/players.py. Every shard sends the rows of its companies; this merges them, sorts them like the Python server does, caches the
//! boards for CACHE_S seconds, and adds the public references of the rows that are shown.
use super::Cfg;
use crate::orch::{call, shard_db};
use serde_json::{json, Value};
use std::collections::HashMap;
use std::sync::{Arc, Mutex, OnceLock};
use std::time::Instant;

const TOP: usize = 100;

fn cache() -> &'static Mutex<HashMap<String, (Instant, Arc<Vec<Value>>)>> {
    static C: OnceLock<Mutex<HashMap<String, (Instant, Arc<Vec<Value>>)>>> = OnceLock::new();
    C.get_or_init(|| Mutex::new(HashMap::new()))
}

fn rank_data() -> &'static Value {
    static D: OnceLock<Value> = OnceLock::new();
    D.get_or_init(|| serde_json::from_str(include_str!("rankdata.json")).unwrap())
}

fn s(v: &Value) -> &str {
    v.as_str().unwrap_or("")
}

fn f(v: &Value) -> f64 {
    v.as_f64().unwrap_or(0.0)
}

fn gates() -> &'static Mutex<HashMap<String, Arc<tokio::sync::Mutex<()>>>> {
    static G: OnceLock<Mutex<HashMap<String, Arc<tokio::sync::Mutex<()>>>>> = OnceLock::new();
    G.get_or_init(|| Mutex::new(HashMap::new()))
}

fn board_ttl() -> u64 {
    std::env::var("BOARD_TTL").ok().and_then(|v| v.parse::<u64>().ok()).unwrap_or(300)
}

/// the rows of a board when the cache holds them and they are younger than `ttl`
fn fresh(key: &str, ttl: u64) -> Option<Arc<Vec<Value>>> {
    cache().lock().unwrap().get(key).filter(|(at, _)| at.elapsed().as_secs() < ttl).map(|(_, rows)| rows.clone())
}

/// the rows of a board, all shards merged and sorted (cached; the tests set BOARD_TTL=0). Only one request rebuilds a board at a time: while it
/// does, the others get the previous rows (or wait, when there are none yet, or when the ttl is 0 so a test always sees the newest rows).
async fn board(cfg: &Cfg, board: &str, item: &str, now: &[(&'static str, String)]) -> Arc<Vec<Value>> {
    let key = format!("{}:{}", board, item);
    let ttl = board_ttl();
    if let Some(rows) = fresh(&key, ttl) {
        return rows;
    }
    let gate = gates().lock().unwrap().entry(key.clone()).or_default().clone();
    let _turn = match gate.clone().try_lock_owned() {
        Ok(g) => g,
        Err(_) => {
            if ttl > 0 {
                if let Some((_, rows)) = cache().lock().unwrap().get(&key) {
                    return rows.clone();
                }
            }
            let g = gate.lock_owned().await;
            if let Some(rows) = fresh(&key, ttl) {
                return rows;
            }
            g
        }
    };
    let mut p = vec![("board", board.to_string()), ("item", item.to_string())];
    p.extend(now.iter().cloned());
    let parts = futures::future::join_all((0..cfg.shards).map(|k| {
        let p = p.clone();
        async move { call(cfg, &format!("openres-s{}", k), "rank_rows", false, &p, None).await }
    })).await;
    let mut rows: Vec<Value> = parts.into_iter().flatten().flat_map(|v| v.as_array().cloned().unwrap_or_default()).collect();
    match board {
        // [score, activity %, hid, value, country]: best score first
        "overall" => rows.sort_by(|a, b| f(&b[0]).partial_cmp(&f(&a[0])).unwrap().then(s(&a[2]).cmp(s(&b[2])))),
        // [level, activity %, hid, level, created, activity, ...]: level, then the more active, then the older company
        "campus" => rows.sort_by(|a, b| f(&b[0]).partial_cmp(&f(&a[0])).unwrap().then(f(&b[5]).partial_cmp(&f(&a[5])).unwrap()).then(s(&a[4]).cmp(s(&b[4]))).then(s(&a[2]).cmp(s(&b[2])))),
        // [invested, produced, hid, country]
        "tantalum" => rows.sort_by(|a, b| f(&b[0]).partial_cmp(&f(&a[0])).unwrap().then(s(&a[2]).cmp(s(&b[2])))),
        // [n, m, hid, country]: tuples, largest first
        _ => rows.sort_by(|a, b| f(&b[0]).partial_cmp(&f(&a[0])).unwrap().then(f(&b[1]).partial_cmp(&f(&a[1])).unwrap()).then(s(&b[2]).cmp(s(&a[2])))),
    }
    let rows = Arc::new(rows);
    cache().lock().unwrap().insert(key, (Instant::now(), rows.clone()));
    rows
}

fn country_rows(overall: &[Value]) -> Vec<(i64, i64, String)> {
    let mut acc: Vec<(String, i64, i64)> = vec![];
    for r in overall {
        let (score, cc) = (f(&r[0]) as i64, s(&r[4]));
        if !cc.is_empty() && cc != "zz" && score > 0 {
            match acc.iter_mut().find(|a| a.0 == cc) {
                Some(a) => {
                    a.1 += score;
                    a.2 += 1;
                }
                None => acc.push((cc.to_string(), score, 1)),
            }
        }
    }
    let mut out: Vec<(i64, i64, String)> = acc.into_iter().map(|(c, a, b)| (a, b, c)).collect();
    out.sort_by(|a, b| b.cmp(a));
    out
}

fn ref_cache() -> &'static Mutex<HashMap<String, (Instant, Value)>> {
    static C: OnceLock<Mutex<HashMap<String, (Instant, Value)>>> = OnceLock::new();
    C.get_or_init(|| Mutex::new(HashMap::new()))
}

/// the public references of the rows on a board: kept for a minute (never longer than the board itself, so BOARD_TTL=0 in the tests means no cache)
async fn refs(cfg: &Cfg, hids: &[String]) -> HashMap<String, Value> {
    let ttl = board_ttl().min(60);
    let mut out = HashMap::new();
    let mut missing: Vec<String> = vec![];
    {
        let c = ref_cache().lock().unwrap();
        for h in hids {
            match c.get(h) {
                Some((at, v)) if at.elapsed().as_secs() < ttl => {
                    out.insert(h.clone(), v.clone());
                }
                _ => missing.push(h.clone()),
            }
        }
    }
    if missing.is_empty() {
        return out;
    }
    let got = refs_fetch(cfg, &missing).await;
    if ttl > 0 {
        let mut c = ref_cache().lock().unwrap();
        if c.len() > 5000 {
            c.retain(|_, (at, _)| at.elapsed().as_secs() < ttl);
        }
        for (k, v) in &got {
            c.insert(k.clone(), (Instant::now(), v.clone()));
        }
    }
    out.extend(got);
    out
}

async fn refs_fetch(cfg: &Cfg, hids: &[String]) -> HashMap<String, Value> {
    let mut by_shard: HashMap<u64, Vec<String>> = HashMap::new();
    for h in hids {
        by_shard.entry(crate::fnv1a(h) % cfg.shards).or_default().push(h.clone());
    }
    let rs = futures::future::join_all(by_shard.into_iter().map(|(k, hs)| async move {
        call(cfg, &format!("openres-s{}", k), "public_refs", true, &[("hids", hs.join(","))], None).await
    })).await;
    let mut out = HashMap::new();
    for r in rs.into_iter().flatten() {
        if let Some(o) = r.as_object() {
            for (k, v) in o {
                out.insert(k.clone(), v.clone());
            }
        }
    }
    out
}

/// {"rank": n, **public reference, <the row's keys>}: the row's own keys win
fn ref_row(rf: Option<&Value>, row: Value) -> Value {
    let mut out = rf.cloned().unwrap_or(json!({}));
    if let (Some(o), Some(r)) = (out.as_object_mut(), row.as_object()) {
        for (k, v) in r {
            o.insert(k.clone(), v.clone());
        }
    }
    out
}

fn merge(mut base: Value, add: &Value) -> Value {
    if let (Some(b), Some(a)) = (base.as_object_mut(), add.as_object()) {
        for (k, v) in a {
            b.insert(k.clone(), v.clone());
        }
    }
    base
}

struct Page {
    part: Vec<(usize, usize)>, // (rank, index into the rows used)
    meta: serde_json::Map<String, Value>,
}

/// the viewer's own country (me route of the shard)
async fn my_country(cfg: &Cfg, hid: &str) -> String {
    call(cfg, &shard_db(cfg, hid), "country_of", false, &[("hid", hid.to_string())], None).await.and_then(|v| v["country"].as_str().map(|s| s.to_string())).unwrap_or_default()
}

fn page_of(rows: &[Value], hid: &str, country_filter: bool, mine_cc: &str, hid_at: usize, cc_at: usize, first: impl Fn(&Value) -> f64) -> (Vec<usize>, Page) {
    let idx: Vec<usize> = (0..rows.len()).filter(|i| !(country_filter && !mine_cc.is_empty()) || s(&rows[*i][cc_at]) == mine_cc).collect();
    let me = idx.iter().position(|i| s(&rows[*i][hid_at]) == hid);
    let mut part: Vec<(usize, usize)> = idx.iter().take(TOP).enumerate().map(|(n, i)| (n + 1, *i)).collect();
    if let Some(m) = me {
        if m >= TOP {
            part.push((m + 1, idx[m]));
        }
    }
    let gap = match me {
        Some(m) if m > 0 => json!(first(&rows[idx[m - 1]]) - first(&rows[idx[m]])),
        _ => Value::Null,
    };
    let mut meta = serde_json::Map::new();
    meta.insert("total".into(), json!(idx.len()));
    meta.insert("top".into(), json!(TOP));
    meta.insert("myRank".into(), me.map(|m| json!(m + 1)).unwrap_or(Value::Null));
    meta.insert("myCountry".into(), json!(mine_cc));
    meta.insert("gap".into(), gap);
    meta.insert("countryFilter".into(), json!(country_filter && !mine_cc.is_empty()));
    (idx, Page { part, meta })
}

/// your own row is always there: without a place on this board, rank None
async fn with_me(cfg: &Cfg, hid: &str, mut out: Vec<Value>, page: &Page, mine_cc: &str, zero: Value) -> Vec<Value> {
    if page.meta["myRank"].is_null() && !out.iter().any(|r| r["isMe"].as_bool().unwrap_or(false)) {
        if let Some(me) = refs_fetch(cfg, &[hid.to_string()]).await.get(hid) {
            let mut row = ref_row(Some(me), json!({"rank": null}));
            row = merge(row, &zero);
            row = merge(row, &json!({"country": mine_cc, "isMe": true}));
            out.push(row);
        }
    }
    out
}

fn now_p(cfg: &Cfg, form: &HashMap<String, String>) -> Vec<(&'static str, String)> {
    match (cfg.allow_now, form.get("now")) {
        (true, Some(n)) => vec![("now", n.clone())],
        _ => vec![],
    }
}

pub async fn rank(cfg: &Cfg, hid: &str, which: &str, form: &HashMap<String, String>) -> String {
    let np = now_p(cfg, form);
    let country = form.get("country").map(|c| c == "1").unwrap_or(false);
    let mine_cc = my_country(cfg, hid).await;
    match which {
        "players" => {
            let rows = board(cfg, "overall", "", &np).await;
            let (_, page) = page_of(&rows, hid, country, &mine_cc, 2, 4, |r| f(&r[0]));
            let hids: Vec<String> = page.part.iter().map(|(_, i)| s(&rows[*i][2]).to_string()).collect();
            let rf = refs(cfg, &hids).await;
            let out: Vec<Value> = page.part.iter().map(|(n, i)| {
                let r = &rows[*i];
                ref_row(rf.get(s(&r[2])), json!({"rank": n, "score": r[0], "country": s(&r[4]), "isMe": s(&r[2]) == hid}))
            }).collect();
            let out = with_me(cfg, hid, out, &page, &mine_cc, json!({"score": 0})).await;
            merge(json!({"err": 0, "rows": out}), &Value::Object(page.meta.clone())).to_string()
        }
        "campus" => {
            let rows = board(cfg, "campus", "", &np).await;
            let (_, page) = page_of(&rows, hid, country, &mine_cc, 2, 6, |r| f(&r[0]));
            let hids: Vec<String> = page.part.iter().map(|(_, i)| s(&rows[*i][2]).to_string()).collect();
            let rf = refs(cfg, &hids).await;
            let out: Vec<Value> = page.part.iter().map(|(n, i)| {
                let r = &rows[*i];
                ref_row(rf.get(s(&r[2])), json!({"rank": n, "score": r[0], "level": r[3], "country": s(&r[6]), "isMe": s(&r[2]) == hid}))
            }).collect();
            let out = with_me(cfg, hid, out, &page, &mine_cc, json!({"score": 0, "level": 0})).await;
            merge(json!({"err": 0, "rows": out}), &Value::Object(page.meta.clone())).to_string()
        }
        "hexes" => {
            let rows = board(cfg, "hexes", "", &np).await;
            let (_, page) = page_of(&rows, hid, country, &mine_cc, 2, 3, |r| f(&r[0]));
            let hids: Vec<String> = page.part.iter().map(|(_, i)| s(&rows[*i][2]).to_string()).collect();
            let rf = refs(cfg, &hids).await;
            let out: Vec<Value> = page.part.iter().map(|(n, i)| {
                let r = &rows[*i];
                ref_row(rf.get(s(&r[2])), json!({"rank": n, "hexes": r[0], "items": r[1], "country": s(&r[3]), "isMe": s(&r[2]) == hid}))
            }).collect();
            let out = with_me(cfg, hid, out, &page, &mine_cc, json!({"hexes": 0, "items": 0})).await;
            merge(json!({"err": 0, "rows": out}), &Value::Object(page.meta.clone())).to_string()
        }
        "countries" => {
            let overall = board(cfg, "overall", "", &np).await;
            let rows = country_rows(&overall);
            let me = rows.iter().position(|r| r.2 == mine_cc);
            let mut part: Vec<(usize, &(i64, i64, String))> = rows.iter().take(TOP).enumerate().collect();
            if let Some(m) = me {
                if m >= TOP {
                    part.push((m, &rows[m]));
                }
            }
            let mut out: Vec<Value> = part.iter().map(|(i, r)| json!({"rank": i + 1, "country": r.2, "score": r.0, "companies": r.1, "isMe": r.2 == mine_cc})).collect();
            if !mine_cc.is_empty() && me.is_none() {
                out.push(json!({"rank": null, "country": mine_cc, "score": 0, "companies": 0, "isMe": true}));
            }
            let gap = match me {
                Some(m) if m > 0 => json!(rows[m - 1].0 - rows[m].0),
                _ => Value::Null,
            };
            json!({"err": 0, "myCountry": mine_cc, "myRank": me.map(|m| json!(m + 1)).unwrap_or(Value::Null), "total": rows.len(), "top": TOP, "gap": gap, "rows": out}).to_string()
        }
        "tantalum" => {
            let rows = board(cfg, "tantalum", "", &np).await;
            let (_, page) = page_of(&rows, hid, country, &mine_cc, 2, 3, |r| f(&r[0]));
            let hids: Vec<String> = page.part.iter().map(|(_, i)| s(&rows[*i][2]).to_string()).collect();
            let rf = refs(cfg, &hids).await;
            let mine = call(cfg, &shard_db(cfg, hid), "my_invested", false, &[("hid", hid.to_string())], None).await.and_then(|v| v["invested"].as_f64());
            let out: Vec<Value> = page.part.iter().map(|(n, i)| {
                let r = &rows[*i];
                ref_row(rf.get(s(&r[2])), json!({"rank": n, "mg": r[0], "investedMg": r[0], "producedMg": r[1], "country": s(&r[3]), "isMe": s(&r[2]) == hid}))
            }).collect();
            let out = with_me(cfg, hid, out, &page, &mine_cc, json!({"mg": 0, "investedMg": 0, "producedMg": 0})).await;
            merge(json!({"err": 0, "myMg": mine.map(|m| json!(((m * 1000.0).round_ties_even()) / 1000.0)).unwrap_or(json!(0)), "rows": out}), &Value::Object(page.meta.clone())).to_string()
        }
        _ => resource(cfg, hid, form, &np, country, &mine_cc).await,
    }
}

async fn resource(cfg: &Cfg, hid: &str, form: &HashMap<String, String>, np: &[(&'static str, String)], country: bool, mine_cc: &str) -> String {
    let d = rank_data();
    let kind = form.get("kind").map(|k| k.trim().to_string()).filter(|k| !k.is_empty()).unwrap_or_else(|| "raw".to_string());
    let raw: Vec<String> = d["raw"].as_array().unwrap().iter().map(|x| s(x).to_string()).collect();
    let prods: Vec<String> = d["products"].as_array().unwrap().iter().map(|x| s(x).to_string()).collect();
    let options = json!({"raw": raw, "product": prods});
    let mut names = serde_json::Map::new();
    for i in raw.iter().chain(prods.iter()) {
        names.insert(i.clone(), d["names"][i].clone());
    }
    let (board_name, item, item_out) = if kind == "all" {
        ("all", String::new(), Value::Null)
    } else {
        if kind != "raw" && kind != "product" {
            return json!({"err": 1, "code": "bad_input", "key": "choose_raw_materials_or_products", "msg": "Choose raw materials or products"}).to_string();
        }
        let list = if kind == "raw" { &raw } else { &prods };
        let item = form.get("item").map(|i| i.trim().to_string()).filter(|i| !i.is_empty()).unwrap_or_else(|| list[0].clone());
        if !list.contains(&item) {
            return json!({"err": 1, "code": "bad_input", "key": "choose_an_item_from_the_list", "msg": "Choose an item from the list"}).to_string();
        }
        (if kind == "raw" { "raw" } else { "prod" }, item.clone(), json!(item))
    };
    let rows = board(cfg, board_name, &item, np).await;
    let (_, page) = page_of(&rows, hid, country, mine_cc, 2, 3, |r| f(&r[0]));
    let hids: Vec<String> = page.part.iter().map(|(_, i)| s(&rows[*i][2]).to_string()).collect();
    let rf = refs(cfg, &hids).await;
    let out: Vec<Value> = page.part.iter().map(|(n, i)| {
        let r = &rows[*i];
        ref_row(rf.get(s(&r[2])), json!({"rank": n, "perHour": r[0], "count": r[1], "country": s(&r[3]), "isMe": s(&r[2]) == hid}))
    }).collect();
    let out = with_me(cfg, hid, out, &page, mine_cc, json!({"perHour": 0, "count": 0})).await;
    merge(json!({"err": 0, "kind": kind, "item": item_out, "options": options, "names": Value::Object(names), "rows": out}), &Value::Object(page.meta.clone())).to_string()
}

/// the biggest Campus of every country, for the map zoomed far out
pub async fn campuses_top(cfg: &Cfg, hid: &str, form: &HashMap<String, String>) -> String {
    let np = now_p(cfg, form);
    let rows = board(cfg, "campus", "", &np).await;
    let mut best: Vec<Value> = vec![];
    let mut seen: Vec<String> = vec![];
    for r in rows.iter() {
        if r[7].is_null() || r[8].is_null() {
            continue;
        }
        let cc = match r[9].as_str().filter(|c| !c.is_empty()) {
            Some(c) => c.to_string(),
            None => {
                let (lat, lng) = (f(&r[7]), f(&r[8]));
                tokio::task::spawn_blocking(move || crate::worldgen::world().country_at(lat, lng)).await.unwrap()
            }
        };
        if seen.contains(&cc) {
            continue;
        }
        seen.push(cc.clone());
        best.push(json!({"country": cc, "own": s(&r[2]) == hid, "level": r[0], "lat": r[7], "lng": r[8], "name": r[10]}));
    }
    best.sort_by(|a, b| f(&b["level"]).partial_cmp(&f(&a["level"])).unwrap());
    json!({"err": 0, "campuses": best}).to_string()
}

/// a company's public profile (yours with private extras)
pub async fn profile(cfg: &Cfg, hid: &str, form: &HashMap<String, String>) -> String {
    let np = now_p(cfg, form);
    let pid = form.get("pid").map(|p| p.trim().to_string()).unwrap_or_default();
    let target = if pid.is_empty() {
        hid.to_string()
    } else {
        match crate::orch::hid_of_pid(cfg, &pid).await {
            Some(t) => t,
            None => return json!({"err": 1, "code": "no_player", "key": "player_not_found", "msg": "Player not found"}).to_string(),
        }
    };
    let mut p = vec![("hid", target.clone()), ("viewer", hid.to_string())];
    p.extend(np.iter().cloned());
    let Some(mut prof) = call(cfg, &shard_db(cfg, &target), "profile_data", true, &p, None).await else { return r#"{"err":1,"code":"upstream"}"#.to_string() };
    if prof["err"].as_i64().unwrap_or(0) != 0 {
        return prof.to_string();
    }
    let overall = board(cfg, "overall", "", &np).await;
    let rank_points = overall.iter().position(|r| s(&r[2]) == target).map(|i| i + 1).unwrap_or(overall.len() + 1);
    let hex_board = board(cfg, "hexes", "", &np).await;
    let mine = prof["hexes"].as_f64().unwrap_or(0.0);
    let rank_hexes = hex_board.iter().filter(|r| f(&r[0]) > mine).count() + 1;
    let ta = prof["_ta_raw"].as_f64().unwrap_or(0.0);
    let rank_ta = if ta > 0.0 {
        let cnt = futures::future::join_all((0..cfg.shards).map(|k| {
            let q = vec![("x", ta.to_string())];
            async move { call(cfg, &format!("openres-s{}", k), "lux_rank", false, &q, None).await.and_then(|v| v["n"].as_i64()).unwrap_or(0) }
        })).await.into_iter().sum::<i64>();
        json!(cnt + 1)
    } else {
        Value::Null
    };
    let o = prof.as_object_mut().unwrap();
    o.remove("_ta_raw");
    o.insert("rankPoints".into(), json!(rank_points));
    o.insert("rankHexes".into(), json!(rank_hexes));
    o.insert("rankTantalum".into(), rank_ta);
    json!({"err": 0, "profile": prof}).to_string()
}
