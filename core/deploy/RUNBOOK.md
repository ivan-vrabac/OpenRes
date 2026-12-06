# Runbook: new core (SpacetimeDB + Rust gateway)

Status: DEV ONLY (identity, notifications and moderation are in the core too: nothing is forwarded to the old server any more). Nothing here has been run on production. Read plans/SPACETIMEDB_PORT_REPORT_2026-11-20.md first.

## Build
* module (wasm): `PROD=1 ./build_all.sh` for production (no fake-company reducer, no test clock); the plain `./build_all.sh` is the TEST build (features dev,testclock).
* gateway: `docker compose build gateway` (needs gateway/data/*.wkb.gz from server/data: land, lakes, countries).
* `python tools/export_gamedata.py` and `tools/export_world.py` first when game data changed (they write module/src/gamedata.json and gateway/src/worldgen.json + rankdata.json).

## First start
1. `docker compose up -d stdb`; get a token: `curl -X POST http://stdb:3000/v1/identity` (keep it: it is the OWNER identity of every database).
2. Publish the module to 16 player databases `openres-s0..15`, 16 world databases `openres-w0..15` `openres-market` and `openres-identity` (PUT /v1/database/<name>), then
   `POST /v1/database/<name>/call/set_internal_key` with `["<hmac_sha256(SESSION_SECRET, 'openres-internal')>"]` (tools/internal_key.py).
   Publish an UPDATE in place (never delete a database: its disk is not freed and its data is gone).
3. Import: `tools/stdb_import.py <sqlite> <url> <token> 16`, `tools/stdb_import_world.py ... 16`, `tools/stdb_import_market.py ...`, `tools/stdb_import_identity.py <sqlite> <url>` (accounts, links, password hashes, bans, reports, devices, signals, legal, integrity, App Attest keys, store proofs)
   (all take a COPY of the Python database), then schedule every company: for each shard `POST .../route/sched_check?all=1` (header x-internal).
4. `docker compose up -d gateway`.

## Hex rows (compact, live since 2026-11-21)
* A hex is stored in 50 bytes (was 455): tables `co_hex` (player shards) and `w_hexc` (world databases) hold numbers (company id as two u64 `ha`/`hb`, operation, item and quality as one byte, dates in microseconds, 0 = none). Code: `module/src/hexstore.rs`; the rest of the module still works with the readable structs.
* The old tables `co_hexes` and `w_hex` stay in the schema, EMPTY and unused (a published module cannot drop a table). All rows were moved on 2026-11-21; the code that moved them (migrate_company, the `/migrate_hexes` route) was removed on 2026-11-23 after a check of all 32 databases (0 left). The codes of operations and items in `hexstore.rs` are stored: only ever APPEND to the lists.
* ROLLBACK to an older module is no longer possible without restoring a backup: the old code does not know the compact rows. (The cold copy from before the change was deleted on 2026-11-23.)
* Tools: `export_to_sqlite.py` reads both tables; `hex_memory_bench.py` measured 455 to 50 bytes per hex.
* Hex cap per company is 5,000 (`MAX_HEXES`); gold and lithium are found at 15 % of spots, uranium 8 %, coltan 4 % (world.py TIER_CUT; nobody held such a hex when it changed).

## Checks before the switch
* tools/diff_*.py against the copy (answers of the core equal the Python server's); tools/check_export.py after an export.
* `GET /api/v1/metrics` (header x-internal): calls, average and slowest milliseconds per endpoint, relay lag.

## Switch (about 10 minutes of maintenance)
1. Maintenance page. Stop writes on the Python server. Copy its SQLite file.
2. Re-import into EMPTY databases (a fresh stdb volume), schedule, start the gateway.
3. Caddy: send the production host to the gateway. Stop the Python server (keep its container and the SQLite file for the rollback). Set a reviewer password with `tools/id_admin.py <url> set-password <name> <pw>` if needed (imported hashes already work).
4. Test with two accounts (play, build, trade, rename, notification); watch metrics and logs for an hour.

## Rollback
* `python tools/export_to_sqlite.py <copy of the Python db> <stdb url> <token>` writes the core's data back into the file (game data AND identity: accounts made after the switch, links, bans, reports); start the Python server on it (without NEWCORE_URL) and point Caddy back. Verify with tools/check_export.py.

## Backups (export since 2026-12-06; script P:\OpenRes\private\backup.ps1, Task Scheduler "OpenRes Backup", every 10 minutes)
* Every run: `private\backup_export.py` writes a compact logical export of all 41 databases (about 1 MB, 10 s) into `production\backups\export\current` after a health check (all databases, tables as before, core table counts not below the last good export, hashes), the first verified export from 04:00 is kept as `export\daily` (14 days), failed ones go to `export\quarantine`. The same files go to Google Drive `openres-core-backups\export\current|daily` (rclone remote "eDemokracija GDrive"); the upload is checked by hash before anything old is deleted. A lock file keeps two runs apart (in the exporter and in backup.ps1). At most 10 minutes of play are lost if the PC dies.
* Daily, first run at or after 04:00: the recovery kit (`private\recovery\make_kit.ps1`, encrypted with the public key, Drive `kit\` and `RESTORE\`). The raw mirror of the volume (4.7 GB) and the cold daily tar (930 MB, core stopped 15 s) were dropped on 2026-12-06: the state is small (about 1.2 MB compressed) and the commit log is only history.
* Power loss: the databases recover from their commit log prefix; the containers restart with Docker. An export is taken while the game runs, so the databases may differ by seconds (market steps heal through the sweepers).
* Restore: the section "Recovery from a logical export" below (the older tar and mirror restore no longer applies: neither exists any more).
* The owner identity (needed to publish module updates) lives inside the volume, so a restore keeps it; `private\prod_stdb_token.txt` is only a copy.

## Never
* publish port 3000 of stdb; run two gateways with RELAY=1; delete a database; build production with DEV=1.

## Recovery from a logical export (new, 2026-12-06, drilled the same day)
Used when the core volume is lost or corrupt (the only restore path now: there is no mirror and no cold tar any more). The exports (private\backup_export.py, about 1 MB, every 10 minutes, 14 dailies in production\backups\export and on Drive) hold every table of all 41 databases.
1. New core: `docker run -d --name openres_core ... fee387a5241c --root-dir /stdb start` (the same image as before), new volume. The core creates a NEW owner identity: `POST /v1/identity`, save the token to private\prod_stdb_token.txt (the old one is useless).
2. Publish the RESTORE module (spike-stdb\results\restore\openres_module_restore.wasm, build: feature `restore`, see context.txt) to openres-s0..s15, w0..w15, m0..m7 and openres-identity (names must be exactly these).
3. `python -I private\restore_import.py <export.tar.gz> --url http://127.0.0.1:3100 --token-file private\prod_stdb_token.txt --i-know-this-is-production`. It clears each table, advances the id counters, loads the rows and compares every table row by row (about 15 s).
4. Publish the production module (results\prod\openres_module_prodNN.wasm) over the same databases in place (the restore reducers disappear, the data stays), then `set_internal_key` on all 41 (key = tools\internal_key.py with the production SESSION_SECRET).
5. Start the gateway (RELAY=1 on one instance only). Check /api/v1/health and a company: route/me must equal the live answer.
Drill: `bash tools/restore_drill.sh` does steps 1 to 4 on a scratch core (port 3199, own docker network) and was run on 2026-12-06: 41,655 rows identical, 73 of 73 companies answered identically to live, gateway healthy. Not part of the drill: the Drive download and decryption.

## Commit log size (found and fixed 2026-12-06)
SpacetimeDB 2.15 keeps the FULL history of every database in its commit log (replicas/<n>/clog). With the default segment size of 1 GiB the log is one never closing segment per database: 4.6 GB at 73 players (the live state is 5 MB), growing with every player action; at 10,000 players the estimate is 10 GB or more per day (the 10,000 player load test filled the dev stack to 32 GB). What was done:
* config.toml in the data volume (`/stdb/data/config.toml`): `[commitlog] max-segment-size = 67108864` (64 MiB; a backup of the file: config.toml.bak-2026-12-06). With it a segment closes at 64 MiB and the server takes a snapshot at every rollover. A rebuilt core has the default again: set it (`sed` on the volume file, restart the core). backup.ps1 logs a WARNING every hour when the line is missing.
* Recovery of a database is: newest valid snapshot (state after transaction N) + the log from N+1. Segments whose transactions are all below the second newest snapshot are useless. `private\prune_commitlog.py` deletes them (and the older snapshots), `private\prune_commitlog.ps1` runs it with the gateway and the core stopped (about 30 seconds without the game) and checks that the identity database answers with the same number of accounts. backup.ps1 calls it every hour; it acts only when the logs are over 2 GB (04:00 to 06:00) or over 10 GB (any time); `-Force` for by hand.
* Tested on a copy of the production volume (the daily tar): after the prune, a restart, new writes and a second restart all 2,952 tables of the 41 databases were identical (hash per table). Done on production 2026-12-06 23:2x: logs 4,565 MB to 291 MB, all tables identical, gateway down about 30 seconds. The first prune used `--keep-snapshots 1` (the fresh core only had one new snapshot); the script keeps 2 from then on (a fallback if the newest snapshot were damaged).
* Worst case afterwards: about two segments per database (64 MiB each) between prunes, so about 5 GB for 41 databases however many players there are; the hourly check in backup.ps1 logs `commit logs <MB>` so growth is visible. Docker gives the freed space back to P: with the weekly "Docker Compact" task.
* The server also compressed old closed segments about 3 times on the scratch copy, but not reliably on production: do not count on it.

