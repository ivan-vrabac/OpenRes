//! The game's tables (a shard holds the players that hash to it). Names and columns follow the SQLite tables of the Python server.

#[spacetimedb::table(accessor = players, public)]
pub struct Players {
    #[primary_key]
    pub hid: String,
    pub company_name: String,
    pub credits: i64,
    pub xp: f64,
    pub level: i64,
    pub country_code: Option<String>,
    pub created_at: String,
    pub pos_lat: Option<f64>,
    pub pos_lng: Option<f64>,
    pub pos_at: Option<String>,
}

#[spacetimedb::table(accessor = co_state, public)]
#[derive(Clone)]
pub struct CoState {
    #[primary_key]
    pub hid: String,
    pub campus_level: i64,
    pub campus_lat: Option<f64>,
    pub campus_lng: Option<f64>,
    pub storage_level: i64,
    pub last_visit: Option<String>,
    pub last_collect: Option<String>,
    pub survey_lat: Option<f64>,
    pub survey_lng: Option<f64>,
    pub survey_r: Option<f64>,
    pub survey_at: Option<String>,
    pub survey_next: Option<String>,
    pub ta_mg: f64,
    pub dm_level: i64,
    pub streak_day: i64,
    pub streak_last: Option<String>,
    pub last_move: Option<String>,
    pub surveys: i64,
    pub visit_at: Option<String>,
    pub streak_best: i64,
    pub campus_cc: Option<String>,
    pub tutorial_seen: i64,
    pub tutorial_at: Option<String>,
    pub played_at: Option<String>,
    pub bulk_cancel: Option<String>,
}

#[spacetimedb::table(accessor = co_moves, public)]
#[derive(Clone)]
pub struct CoMoves {
    #[primary_key]
    pub hid: String,
    pub lat: f64,
    pub lng: f64,
    pub started_at: String,
    pub cc: Option<String>,  // the country of the new place (looked up by the gateway when the move starts)
    pub ids: String,         // the ids of the 7 new Campus hexes, made when the move starts
}

#[spacetimedb::table(accessor = co_hexes, public)]
#[derive(Clone)]
pub struct CoHexes {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub lat: f64,
    pub lng: f64,
    pub op: String,
    pub item: Option<String>,
    pub quality: i64,
    pub built_at: String,
    pub lease_until: Option<String>,
}

/// the compact form of a hex (hexstore.rs): the company id as two numbers, small codes, dates in microseconds (0: none)
#[spacetimedb::table(accessor = co_hex, public)]
#[derive(Clone)]
pub struct CoHexRow {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub ha: u64,
    pub hb: u64,
    pub lat: f64,
    pub lng: f64,
    pub op: u8,
    pub item: u8,
    pub quality: u8,
    pub built: i64,
    pub lease: i64,
}

#[spacetimedb::table(accessor = co_supervisors, public)]
#[derive(Clone)]
pub struct CoSupervisors {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub edu: i64,
    pub hex_id: Option<u64>,
}

#[spacetimedb::table(accessor = co_supplies, public)]
#[derive(Clone)]
pub struct CoSupplies {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub need: String,
    pub fill: f64,
    pub at: String,
}

#[spacetimedb::table(accessor = co_education, public)]
#[derive(Clone)]
pub struct CoEducation {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub sup_id: u64,
    pub to_step: i64,
    pub finish_at: String,
}

#[spacetimedb::table(accessor = co_stock, public)]
#[derive(Clone)]
pub struct CoStock {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub item: String,
    pub qty: f64,
}

#[spacetimedb::table(accessor = co_carry, public)]
#[derive(Clone)]
pub struct CoCarry {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub item: String,
    pub frac: f64,
}

#[spacetimedb::table(accessor = co_plants, public)]
#[derive(Clone)]
pub struct CoPlants {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub key: String,
    pub level: i64,
    pub recipe: i64,
    pub running: i64,
    pub mix: Option<String>,
}

#[spacetimedb::table(accessor = co_luxury, public)]
#[derive(Clone)]
pub struct CoLuxury {
    #[primary_key]
    pub hid: String,
    pub produced: f64,
    pub invested: f64,
}

/// the full game unlock of a company (owner 2026-12-07; see unlock.rs): one row per bought unlock, revoked by a refund
#[spacetimedb::table(accessor = co_unlock)]
#[derive(Clone)]
pub struct CoUnlock {
    #[primary_key]
    pub hid: String,
    pub source: String,
    pub txn: String,
    pub at: String,
    pub revoked: bool,
}
