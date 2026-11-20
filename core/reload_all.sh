#!/bin/bash
# republishes the module to the player shards, the world databases and the market, and imports the test data
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
DB=${1:-P:/OpenRes/loadtest/seeded_write.db}
U=http://192.168.100.254:3000; TOKEN=$(cat stdb_token.txt); WASM=module/target/wasm32-unknown-unknown/release/openres_module.wasm
KEY=$(python tools/internal_key.py)
pub() { curl -s -m 120 -X DELETE "$U/v1/database/$1" -H "Authorization: Bearer $TOKEN" >/dev/null; curl -s -m 120 --fail-with-body -X PUT "$U/v1/database/$1?host_type=Wasm" -H "Authorization: Bearer $TOKEN" --data-binary @$WASM >/dev/null || echo "$1 failed"; curl -s -m 60 -X POST "$U/v1/database/$1/call/set_internal_key" -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -d "[\"$KEY\"]" >/dev/null; }
for k in $(seq 0 15); do pub openres-s$k; pub openres-w$k; done
for k in $(seq 0 7); do pub openres-m$k; done
pub openres-identity
python tools/stdb_import.py $DB $U $TOKEN 16 2>&1 | tail -1
python tools/stdb_import_world.py $DB $U $TOKEN 16 2>&1 | tail -1
python tools/stdb_import_market.py $DB $U $TOKEN 2>&1 | tail -1
python tools/stdb_import_identity.py $DB $U 2>&1 | tail -1
