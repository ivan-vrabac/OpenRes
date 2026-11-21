//! The world database: what the map needs (a read model kept next to the player shards).

#[spacetimedb::table(accessor = w_hex, public)]
#[derive(Clone)]
pub struct WHex {
    #[primary_key]
    pub id: u64,
    #[index(btree)]
    pub hid: String,
    pub lat: f64,
    pub lng: f64,
    pub op: String,
    pub item: Option<String>,
    pub quality: i64,
    pub lease_until: Option<String>,
    pub built_at: String,
    #[index(btree)]
    pub cell: i64,
    pub edu: i64, // education step of the supervisor on the hex, -1: none
    pub pending_at: Option<String>, // claimed, the player shard has not confirmed the build yet
}

/// the compact form of a world hex (hexstore.rs)
#[spacetimedb::table(accessor = w_hexc, public)]
#[derive(Clone)]
pub struct WHexRow {
    #[primary_key]
    pub id: u64,
    #[index(btree)]
    pub ha: u64,
    pub hb: u64,
    pub lat: f64,
    pub lng: f64,
    pub op: u8,
    pub item: u8,
    pub quality: u8,
    pub lease: i64,
    pub built: i64,
    #[index(btree)]
    pub cell: i64,
    pub edu: i8,
    pub pending: i64,
}

#[spacetimedb::table(accessor = w_campus, public)]
#[derive(Clone)]
pub struct WCampus {
    #[primary_key]
    pub hid: String,
    #[index(btree)]
    pub cell: i64,
    pub level: i64,
    pub lat: f64,
    pub lng: f64,
    pub name: String,
    pub xp: f64,
    pub created_at: String,
}

#[spacetimedb::table(accessor = w_move, public)]
#[derive(Clone)]
pub struct WMove {
    #[primary_key]
    pub hid: String,
    pub lat: f64,
    pub lng: f64,
    pub name: String,
}

#[spacetimedb::table(accessor = map_ver, public)]
#[derive(Clone)]
pub struct MapVer {
    #[primary_key]
    pub cell: i64,
    pub ver: i64,
}

#[spacetimedb::table(accessor = hex_grid, public)]
#[derive(Clone)]
pub struct HexGrid {
    #[primary_key]
    #[auto_inc]
    pub id: u64,
    #[index(btree)]
    pub lcy: i64, // level * 1_000_000 + cy + 500_000
    pub level: i64,
    pub cy: i64,
    pub cx: i64,
    pub n: i64,
    pub slat: f64,
    pub slng: f64,
}
