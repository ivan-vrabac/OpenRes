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

## Backups (live since 2026-11-20; script P:\OpenRes\privateackup.ps1, Task Scheduler "OpenRes Backup", every 10 minutes)
* Incremental: rsync of the volume `openres_core_data` into `productionackups\core\mirror` (only changes are copied, 100 s per run); every file that changed or was deleted goes to `history\<time>` (48 hours), so any run's state can be rebuilt (mirror, then history folders back to that time). The same mirror and history are synced to Google Drive `openres-core-backups` (rclone remote "eDemokracija GDrive").
* Daily at 04:00 or the first run after: a COLD consistent copy (openres_core stops about 15 s): `daily\core_<date>.tar.gz`, kept 30 days here and on Drive (the privacy policy promise); older copies are deleted for good.
* Power loss: the databases recover from their commit log prefix; the containers restart with Docker. The hot mirror may differ between databases by seconds (market steps heal through the sweepers); the daily cold copy has no skew.
* Restore: `docker stop openres_gateway openres_core`; empty the volume (`docker run --rm -v openres_core_data:/d alpine sh -c "rm -rf /d/*"`); then either extract a daily (`tar xzf core_<date>.tar.gz -C /d`, with the openres-backup-tools image) or copy the mirror in; `docker start openres_core openres_gateway`. For a point in time: take the mirror, then copy the `history\<time>` folders back over it, newest first, down to the wanted time. Drill done 2026-11-20: a daily tar restored into a second instance answered the same credits for real accounts.
* The owner identity (needed to publish module updates) lives inside the volume, so a restore keeps it; `private\prod_stdb_token.txt` is only a copy.

## Never
* publish port 3000 of stdb; run two gateways with RELAY=1; delete a database; build production with DEV=1.
