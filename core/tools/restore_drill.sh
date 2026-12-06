#!/bin/bash
# Restore drill (2026-12-06): fresh core on its own docker network, restore module, import the newest export (production/backups/export/current), production module in place, internal key. Afterwards compare route/me with live and start a gateway with RELAY=0 and no Firebase credentials. Usage: bash tools/restore_drill.sh
export MSYS_NO_PATHCONV=1
S=/p/OpenRes/loadtest   # scratch files (token, key); delete them after the drill
cd /p/OpenRes/spike-stdb
docker rm -f drill_gw openres_scratch >/dev/null 2>&1; docker volume rm openres_scratch_data >/dev/null 2>&1
docker network create drillnet >/dev/null 2>&1
docker run -d --name openres_scratch --network drillnet --user root --cpus 4 --memory 6g -p 127.0.0.1:3199:3000 -v openres_scratch_data:/stdb fee387a5241c --root-dir /stdb start --listen-addr 0.0.0.0:3000 >/dev/null
for i in $(seq 1 40); do curl -s -m 2 -o /dev/null -w "%{http_code}" http://127.0.0.1:3199/v1/ping 2>/dev/null | grep -q 200 && break; sleep 1; done
curl -s -X POST http://127.0.0.1:3199/v1/identity | python -I -c "import sys,json;print(json.load(sys.stdin)['token'])" > $S/scratch_token.txt
T=$(cat $S/scratch_token.txt)
DBS="$(for n in $(seq 0 15); do echo openres-s$n openres-w$n; done) $(for n in $(seq 0 7); do echo openres-m$n; done) openres-identity"
pub() { ok=0; for db in $DBS; do curl -s -m 120 --fail-with-body -X PUT "http://127.0.0.1:3199/v1/database/$db?host_type=Wasm" -H "Authorization: Bearer $T" --data-binary @$1 >/dev/null 2>&1 && ok=$((ok+1)); done; echo "$2: $ok of 41"; }
pub results/restore/openres_module_restore.wasm "1 restore module published"
cd /p/OpenRes/private
F=$(ls P:/OpenRes/production/backups/export/current/*.tar.gz | head -1)
python -I restore_import.py "$F" 2>&1 | tail -3 | cut -c1-200
cd /p/OpenRes/spike-stdb
pub results/prod/openres_module_prod15.wasm "3 production module prod15 published in place"
KEY=$(python -I tools/internal_key.py "$(grep '^SESSION_SECRET=' /p/OpenRes/private/gateway.env | cut -d= -f2- | tr -d '\r')")
echo "$KEY" > $S/internal_key.txt
ok=0; for db in $DBS; do curl -s -m 60 -X POST "http://127.0.0.1:3199/v1/database/$db/call/set_internal_key" -H "Authorization: Bearer $T" -H "Content-Type: application/json" -d "[\"$KEY\"]" -o /dev/null -w "%{http_code}\n" | grep -q 200 && ok=$((ok+1)); done; echo "4 internal key set: $ok of 41"
