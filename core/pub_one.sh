#!/bin/bash
# republishes the module to one database: ./pub_one.sh openres-identity
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
U=http://192.168.100.254:3000; TOKEN=$(cat stdb_token.txt); WASM=module/target/wasm32-unknown-unknown/release/openres_module.wasm
KEY=$(python tools/internal_key.py)
curl -s -m 120 -X DELETE "$U/v1/database/$1" -H "Authorization: Bearer $TOKEN" >/dev/null
curl -s -m 120 --fail-with-body -X PUT "$U/v1/database/$1?host_type=Wasm" -H "Authorization: Bearer $TOKEN" --data-binary @$WASM >/dev/null || echo "$1 failed"
curl -s -m 60 -X POST "$U/v1/database/$1/call/set_internal_key" -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -d "[\"$KEY\"]" >/dev/null
