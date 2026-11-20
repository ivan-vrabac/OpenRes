# OpenRes core

The server of OpenRes (private): a SpacetimeDB module (`module/`, Rust compiled to wasm) and a stateless Rust gateway (`gateway/`) that keeps the app's
protocol (form POST with `sid`, zlib JSON). It replaced the Python server on 2026-11-20.

* `module/`  the game on SpacetimeDB: 16 player shards `openres-s0..15`, 16 world databases `openres-w0..15`, 8 market databases `openres-m0..7`
  (by item), 1 identity database `openres-identity` (accounts, sign-in links, bans, reports, devices, integrity, App Attest keys).
* `gateway/` HTTP front door: sagas across databases, relay and workers (one instance holds a lease), sign-in crypto, Firebase push, moderation.
* `tools/`   importers from the old SQLite file, differential tests against the Python server (`diff_*.py`), migration and admin tools.
* `deploy/`  compose file and `RUNBOOK.md` (first start, switch, rollback, backups).

Build: `./build_all.sh` (test build) or `PROD=1 ./build_all.sh` (production, no test clock). The gateway also needs `gateway/data/*.wkb.gz`
(land, lakes, countries) from the old server's `server/data`; they are not in git. The differential tests need the Python server code (repo `OpenRes`, branch `main`).
