//! The world generator of the game, ported from server/world.py and countries.py: gradient noise fields (land, item qualities,
//! sun, wind), land and lake polygons, country lookup. The tables (permutations, offsets) are exported by tools/export_world.py
//! so the noise is the same as the Python server's; the differential test compares points and survey pictures.
use serde_json::Value;
use std::collections::HashMap;
use std::io::Read;
use std::sync::OnceLock;

const GRADS: [[f64; 3]; 12] = [
    [1., 1., 0.], [-1., 1., 0.], [1., -1., 0.], [-1., -1., 0.], [1., 0., 1.], [-1., 0., 1.],
    [1., 0., -1.], [-1., 0., -1.], [0., 1., 1.], [0., -1., 1.], [0., 1., -1.], [0., -1., -1.],
];

fn fade(t: f64) -> f64 {
    t * t * t * (t * (t * 6. - 15.) + 10.)
}

fn noise3(x: f64, y: f64, z: f64, perm: &[i64; 512]) -> f64 {
    let (fx, fy, fz) = (x.floor(), y.floor(), z.floor());
    let (xi, yi, zi) = ((fx as i64) & 255, (fy as i64) & 255, (fz as i64) & 255);
    let (xf, yf, zf) = (x - fx, y - fy, z - fz);
    let (u, v, w) = (fade(xf), fade(yf), fade(zf));
    let h = |a: i64, b: i64, c: i64| perm[(perm[(perm[(xi + a) as usize] + yi + b) as usize] + zi + c) as usize];
    let grad = |hh: i64, dx: f64, dy: f64, dz: f64| {
        let gv = GRADS[(hh % 12) as usize];
        gv[0] * dx + gv[1] * dy + gv[2] * dz
    };
    let n000 = grad(h(0, 0, 0), xf, yf, zf);
    let n100 = grad(h(1, 0, 0), xf - 1., yf, zf);
    let n010 = grad(h(0, 1, 0), xf, yf - 1., zf);
    let n110 = grad(h(1, 1, 0), xf - 1., yf - 1., zf);
    let n001 = grad(h(0, 0, 1), xf, yf, zf - 1.);
    let n101 = grad(h(1, 0, 1), xf - 1., yf, zf - 1.);
    let n011 = grad(h(0, 1, 1), xf, yf - 1., zf - 1.);
    let n111 = grad(h(1, 1, 1), xf - 1., yf - 1., zf - 1.);
    let x00 = n000 + u * (n100 - n000);
    let x10 = n010 + u * (n110 - n010);
    let x01 = n001 + u * (n101 - n001);
    let x11 = n011 + u * (n111 - n011);
    let y0 = x00 + v * (x10 - x00);
    let y1 = x01 + v * (x11 - x01);
    y0 + w * (y1 - y0)
}

pub struct Field {
    scale: f64,
    perms: Vec<[i64; 512]>,
    offsets: Vec<[f64; 3]>,
}

impl Field {
    fn from_json(v: &Value) -> Field {
        let perms = v["perms"].as_array().unwrap().iter().map(|p| {
            let mut a = [0i64; 512];
            for (i, x) in p.as_array().unwrap().iter().enumerate() {
                a[i] = x.as_i64().unwrap();
                a[i + 256] = a[i];
            }
            a
        }).collect();
        let offsets = v["offsets"].as_array().unwrap().iter().map(|o| {
            let o = o.as_array().unwrap();
            [o[0].as_f64().unwrap(), o[1].as_f64().unwrap(), o[2].as_f64().unwrap()]
        }).collect();
        Field { scale: v["scale"].as_f64().unwrap(), perms, offsets }
    }

    pub fn at(&self, lat: f64, lng: f64) -> f64 {
        let (la, lo) = (lat.to_radians(), lng.to_radians());
        let (cx, cy, cz) = (la.cos() * lo.cos(), la.cos() * lo.sin(), la.sin());
        let (mut total, mut amp, mut norm, mut freq) = (0.0f64, 1.0f64, 0.0f64, self.scale);
        for (perm, off) in self.perms.iter().zip(self.offsets.iter()) {
            total += amp * noise3(cx * freq + off[0], cy * freq + off[1], cz * freq + off[2], perm);
            norm += amp;
            amp *= 0.5;
            freq *= 2.0;
        }
        total / norm / 0.55
    }
}

// ---- polygons -----------------------------------------------------------------------------------------------------

struct Ring {
    pts: Vec<(f64, f64)>,
    ymin: f64,
    band_h: f64,
    bands: Vec<Vec<u32>>, // edges (index of the start point) per horizontal band
}

impl Ring {
    fn new(pts: Vec<(f64, f64)>) -> Ring {
        let ymin = pts.iter().map(|p| p.1).fold(f64::INFINITY, f64::min);
        let ymax = pts.iter().map(|p| p.1).fold(f64::NEG_INFINITY, f64::max);
        let n = pts.len().saturating_sub(1);
        let nb = (n / 6).clamp(1, 8192);
        let band_h = ((ymax - ymin) / nb as f64).max(1e-12);
        let mut bands: Vec<Vec<u32>> = vec![vec![]; nb];
        for i in 0..n {
            let (a, b) = (pts[i].1.min(pts[i + 1].1), pts[i].1.max(pts[i + 1].1));
            let b0 = (((a - ymin) / band_h) as usize).min(nb - 1);
            let b1 = (((b - ymin) / band_h) as usize).min(nb - 1);
            for k in b0..=b1 {
                bands[k].push(i as u32);
            }
        }
        Ring { pts, ymin, band_h, bands }
    }

    /// does a ray to the east from (x, y) cross this ring an odd number of times
    fn inside(&self, x: f64, y: f64) -> bool {
        let nb = self.bands.len();
        let k = ((y - self.ymin) / self.band_h).floor();
        if k < 0.0 || k >= nb as f64 + 1.0 {
            return false;
        }
        let k = (k as usize).min(nb - 1);
        let mut c = false;
        for &i in &self.bands[k] {
            let (x1, y1) = self.pts[i as usize];
            let (x2, y2) = self.pts[i as usize + 1];
            if (y1 > y) != (y2 > y) && x < (x2 - x1) * (y - y1) / (y2 - y1) + x1 {
                c = !c;
            }
        }
        c
    }

    fn area(&self) -> f64 {
        let mut s = 0.0;
        for w in self.pts.windows(2) {
            s += w[0].0 * w[1].1 - w[1].0 * w[0].1;
        }
        (s / 2.0).abs()
    }
}

pub struct Poly {
    rings: Vec<Ring>, // the first is the outside, the rest are holes
    bbox: (f64, f64, f64, f64),
    area: f64,
}

impl Poly {
    fn contains(&self, x: f64, y: f64) -> bool {
        if x < self.bbox.0 || x > self.bbox.2 || y < self.bbox.1 || y > self.bbox.3 {
            return false;
        }
        if !self.rings[0].inside(x, y) {
            return false;
        }
        !self.rings[1..].iter().any(|r| r.inside(x, y))
    }
}

pub struct Geom {
    polys: Vec<Poly>,
    codes: Vec<String>,
    cells: HashMap<(i32, i32), Vec<u32>>, // 1 degree cells: the polygons whose box touches them
}

fn rd_u32(b: &[u8], i: &mut usize) -> u32 {
    let v = u32::from_le_bytes([b[*i], b[*i + 1], b[*i + 2], b[*i + 3]]);
    *i += 4;
    v
}

fn rd_f64(b: &[u8], i: &mut usize) -> f64 {
    let mut a = [0u8; 8];
    a.copy_from_slice(&b[*i..*i + 8]);
    *i += 8;
    f64::from_le_bytes(a)
}

/// a WKB MultiPolygon (or Polygon) into polygons
fn parse_wkb(b: &[u8]) -> Vec<Poly> {
    let mut i = 0;
    let mut out = vec![];
    fn polygon(b: &[u8], i: &mut usize, out: &mut Vec<Poly>) {
        *i += 1; // byte order
        let _t = rd_u32(b, i);
        let nrings = rd_u32(b, i) as usize;
        let mut rings = vec![];
        for _ in 0..nrings {
            let n = rd_u32(b, i) as usize;
            let mut pts = Vec::with_capacity(n);
            for _ in 0..n {
                let x = rd_f64(b, i);
                let y = rd_f64(b, i);
                pts.push((x, y));
            }
            rings.push(Ring::new(pts));
        }
        let (mut x0, mut y0, mut x1, mut y1) = (f64::INFINITY, f64::INFINITY, f64::NEG_INFINITY, f64::NEG_INFINITY);
        for p in &rings[0].pts {
            x0 = x0.min(p.0);
            x1 = x1.max(p.0);
            y0 = y0.min(p.1);
            y1 = y1.max(p.1);
        }
        let area = rings[0].area() - rings[1..].iter().map(|r| r.area()).sum::<f64>();
        out.push(Poly { rings, bbox: (x0, y0, x1, y1), area });
    }
    i += 1;
    let t = rd_u32(b, &mut i);
    if t == 3 {
        i = 0;
        polygon(b, &mut i, &mut out);
    } else {
        let n = rd_u32(b, &mut i) as usize;
        for _ in 0..n {
            polygon(b, &mut i, &mut out);
        }
    }
    out
}

impl Geom {
    fn index(polys: Vec<Poly>, codes: Vec<String>) -> Geom {
        let mut cells: HashMap<(i32, i32), Vec<u32>> = HashMap::new();
        for (k, p) in polys.iter().enumerate() {
            for cx in (p.bbox.0.floor() as i32)..=(p.bbox.2.floor() as i32) {
                for cy in (p.bbox.1.floor() as i32)..=(p.bbox.3.floor() as i32) {
                    cells.entry((cx, cy)).or_default().push(k as u32);
                }
            }
        }
        Geom { polys, codes, cells }
    }

    fn candidates(&self, x: f64, y: f64) -> &[u32] {
        self.cells.get(&(x.floor() as i32, y.floor() as i32)).map(|v| v.as_slice()).unwrap_or(&[])
    }

    pub fn contains(&self, x: f64, y: f64) -> bool {
        self.candidates(x, y).iter().any(|&k| self.polys[k as usize].contains(x, y))
    }
}

fn load_wkb_gz(path: &str) -> Vec<u8> {
    let raw = std::fs::read(path).unwrap_or_else(|e| panic!("{}: {}", path, e));
    let mut out = vec![];
    flate2::read::GzDecoder::new(&raw[..]).read_to_end(&mut out).expect("gunzip");
    out
}

// ---- the world ----------------------------------------------------------------------------------------------------

pub struct World {
    fields: HashMap<String, Field>,
    item_cut: HashMap<String, Option<f64>>,
    pub item_order: Vec<String>,
    gentle_min: f64,
    land: Geom,
    lakes: Geom,
    countries: OnceLock<Geom>,
    data_dir: String,
    pub ops: Vec<(String, Vec<(String, i64, f64)>)>, // op -> items (item, tier, rate)
    pub energy: String,
}

static WORLD: OnceLock<World> = OnceLock::new();

pub fn world() -> &'static World {
    WORLD.get_or_init(|| {
        let data_dir = std::env::var("WORLD_DATA").unwrap_or_else(|_| "/data".to_string());
        let j: Value = serde_json::from_str(include_str!("worldgen.json")).unwrap();
        let fields = j["fields"].as_object().unwrap().iter().map(|(k, v)| (k.clone(), Field::from_json(v))).collect();
        let item_cut = j["items"].as_object().unwrap().iter().map(|(k, v)| (k.clone(), v["cut"].as_f64())).collect();
        let item_order = j["item_order"].as_array().unwrap().iter().map(|v| v.as_str().unwrap().to_string()).collect();
        let ops = j["ops"].as_object().unwrap().iter().map(|(op, v)| {
            (op.clone(), v["items"].as_object().unwrap().iter().map(|(i, tr)| (i.clone(), tr[0].as_i64().unwrap_or(0), tr[1].as_f64().unwrap_or(0.0))).collect())
        }).collect();
        let land_polys = parse_wkb(&load_wkb_gz(&format!("{}/land.wkb.gz", data_dir)));
        let lake_polys = parse_wkb(&load_wkb_gz(&format!("{}/lakes.wkb.gz", data_dir)));
        World {
            fields,
            item_cut,
            item_order,
            gentle_min: j["gentle_min"].as_f64().unwrap(),
            land: Geom::index(land_polys, vec![]),
            lakes: Geom::index(lake_polys, vec![]),
            countries: OnceLock::new(),
            data_dir,
            ops,
            energy: j["energy"].as_str().unwrap().to_string(),
        }
    })
}

fn rint(x: f64) -> f64 {
    x.round_ties_even()
}

impl World {
    pub fn is_land(&self, lat: f64, lng: f64) -> bool {
        self.land.contains(lng, lat) && !self.lakes.contains(lng, lat)
    }

    pub fn land_code(&self, lat: f64, lng: f64) -> u8 {
        let m = self.fields["land-mineral"].at(lat, lng);
        let f = self.fields["land-forest"].at(lat, lng);
        let a = self.fields["land-agri"].at(lat, lng);
        let code = if m > 0.30 { 1 } else if f > 0.10 { 2 } else if a > -0.1 { 3 } else { 4 };
        if self.is_land(lat, lng) { code } else { 0 }
    }

    pub fn land_name(code: u8) -> &'static str {
        match code {
            1 => "mineral",
            2 => "forest",
            3 => "farmland",
            4 => "pasture",
            _ => "water",
        }
    }

    pub fn quality(&self, item: &str, lat: f64, lng: f64) -> i64 {
        let field = &self.fields[&format!("item-{}", item)];
        let n = field.at(lat, lng);
        match self.item_cut[item] {
            None => {
                let g01 = ((n + 0.5) / 1.0).clamp(0.0, 1.0);
                rint(self.gentle_min + (100.0 - self.gentle_min) * g01) as i64
            }
            Some(cut) => {
                let q = ((n - cut) / (1.0 - cut)).clamp(0.0, 1.0);
                rint(q * 100.0) as i64
            }
        }
    }

    pub fn sun(&self, lat: f64, lng: f64) -> i64 {
        let base = (lat.abs() - 15.0).clamp(0.0, 90.0).to_radians().cos().powf(1.5);
        rint((base * 85.0 + self.fields["sun"].at(lat, lng) * 15.0).clamp(5.0, 100.0)) as i64
    }

    pub fn wind(&self, lat: f64, lng: f64) -> i64 {
        rint((50.0 + self.fields["wind"].at(lat, lng) * 50.0).clamp(5.0, 100.0)) as i64
    }

    /// everything about one point: land and the qualities of the items found there (world.at)
    pub fn at(&self, lat: f64, lng: f64) -> (u8, Vec<(String, i64)>, i64, i64) {
        let mut found = vec![];
        for item in &self.item_order {
            let q = self.quality(item, lat, lng);
            if q > 0 {
                found.push((item.clone(), q));
            }
        }
        (self.land_code(lat, lng), found, self.sun(lat, lng), self.wind(lat, lng))
    }

    /// a survey picture (world.survey_grid): (values n x n rows north to south, centre lat, centre lng, step, n)
    pub fn survey_grid(&self, what: &str, lat: f64, lng: f64, radius_m: f64, geometry_only: bool) -> (Vec<u8>, f64, f64, f64, usize) {
        let max_n = 511.0;
        let step = (radius_m / (((max_n as i64 - 1) / 2) as f64)).max(4.0);
        let half = (radius_m / step).ceil() as i64;
        let n = (2 * half + 1) as usize;
        let c = lat.to_radians().cos().abs().max(0.001);
        let cy = rint(lat * 111320.0 / step) * step;
        let cx = rint(lng * 111320.0 * c / step) * step;
        if geometry_only {
            return (vec![0u8; n * n], cy / 111320.0, cx / (111320.0 * c), step, n);
        }
        let off: Vec<f64> = (0..n as i64).map(|i| (i - half) as f64 * step).collect();
        let mut v = vec![0u8; n * n];
        for (r, o_r) in off.iter().enumerate() {
            let la = (cy - o_r) / 111320.0;
            for (k, o_c) in off.iter().enumerate() {
                if o_r * o_r + o_c * o_c > radius_m * radius_m {
                    continue;
                }
                let lo = (cx + o_c) / (111320.0 * c);
                v[r * n + k] = match what {
                    "land" => self.land_code(la, lo),
                    "sun" => self.sun(la, lo) as u8,
                    "wind" => self.wind(la, lo) as u8,
                    item => self.quality(item, la, lo) as u8,
                };
            }
        }
        (v, cy / 111320.0, cx / (111320.0 * c), step, n)
    }

    fn countries(&self) -> &Geom {
        self.countries.get_or_init(|| {
            let raw = load_wkb_gz(&format!("{}/countries.wkb.gz", self.data_dir));
            let (mut polys, mut codes) = (vec![], vec![]);
            let mut i = 0;
            while i < raw.len() {
                let cc = String::from_utf8_lossy(&raw[i..i + 2]).to_string();
                let n = u32::from_le_bytes([raw[i + 2], raw[i + 3], raw[i + 4], raw[i + 5]]) as usize;
                for p in parse_wkb(&raw[i + 6..i + 6 + n]) {
                    polys.push(p);
                    codes.push(cc.clone());
                }
                i += 6 + n;
            }
            Geom::index(polys, codes)
        })
    }

    /// the two-letter country of a point ("zz" out at sea), countries.country_at
    pub fn country_at(&self, lat: f64, lng: f64) -> String {
        const SEA_KM: f64 = 370.0;
        let geo = self.countries();
        let mut best: Option<(f64, usize)> = None;
        for &k in geo.candidates(lng, lat) {
            let p = &geo.polys[k as usize];
            if p.contains(lng, lat) && best.map(|b| p.area < b.0).unwrap_or(true) {
                best = Some((p.area, k as usize));
            }
        }
        if let Some((_, k)) = best {
            return geo.codes[k].clone();
        }
        // at sea: the nearest coast within SEA_KM
        let dlat = SEA_KM / 111.32;
        let dlng = if lat.abs() + dlat >= 89.0 { 180.0 } else { (dlat / (lat.abs() + dlat).to_radians().cos()).min(180.0) };
        let (bx0, by0, bx1, by1) = (lng - dlng, (lat - dlat).max(-90.0), lng + dlng, (lat + dlat).min(90.0));
        let mut best_km = f64::INFINITY;
        let mut code = "zz".to_string();
        for (k, p) in geo.polys.iter().enumerate() {
            if p.bbox.2 < bx0 || p.bbox.0 > bx1 || p.bbox.3 < by0 || p.bbox.1 > by1 {
                continue;
            }
            let mut best_d = f64::INFINITY;
            let mut at = (0.0, 0.0);
            for r in &p.rings {
                for w in r.pts.windows(2) {
                    let (ax, ay, bx, by) = (w[0].0, w[0].1, w[1].0, w[1].1);
                    let (dx, dy) = (bx - ax, by - ay);
                    let l2 = dx * dx + dy * dy;
                    let t = if l2 == 0.0 { 0.0 } else { (((lng - ax) * dx + (lat - ay) * dy) / l2).clamp(0.0, 1.0) };
                    let (qx, qy) = (ax + t * dx, ay + t * dy);
                    let d = (qx - lng) * (qx - lng) + (qy - lat) * (qy - lat);
                    if d < best_d {
                        best_d = d;
                        at = (qx, qy);
                    }
                }
            }
            let km = km_between(lat, lng, at.1, at.0);
            if km < best_km {
                best_km = km;
                code = geo.codes[k].clone();
            }
        }
        if best_km <= SEA_KM { code } else { "zz".to_string() }
    }
}

fn km_between(lat1: f64, lng1: f64, lat2: f64, lng2: f64) -> f64 {
    let (p1, p2) = (lat1.to_radians(), lat2.to_radians());
    let a = ((p2 - p1) / 2.0).sin().powi(2) + p1.cos() * p2.cos() * ((lng2 - lng1).to_radians() / 2.0).sin().powi(2);
    2.0 * 6371.0 * a.sqrt().min(1.0).asin()
}
