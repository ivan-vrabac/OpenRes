#!/bin/bash
# republishes the module to every player shard and imports the test data; usage: reload.sh [sqlite file]
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
DB=${1:-P:/OpenRes/loadtest/seeded_write.db}
U=http://192.168.100.254:3000; TOKEN=$(cat stdb_token.txt); WASM=module/target/wasm32-unknown-unknown/release/openres_module.wasm
for k in $(seq 0 15); do curl -s -m 60 -X DELETE "$U/v1/database/openres-s$k" -H "Authorization: Bearer $TOKEN" >/dev/null; curl -s -m 60 --fail-with-body -X PUT "$U/v1/database/openres-s$k?host_type=Wasm" -H "Authorization: Bearer $TOKEN" --data-binary @$WASM >/dev/null || echo "s$k failed"; done
python tools/stdb_import.py $DB $U $TOKEN 16 2>&1 | tail -1
