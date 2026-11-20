#!/bin/bash
# (re)creates the DEV SpacetimeDB container with a fresh data volume (the dev data is only test data and dead replicas pile up: 32 GB once),
# starts it, and writes a new owner token to stdb_token.txt. Then run ./reload_all.sh. Limits keep tests from starving the production core.
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
docker stop stdb-gw stdb >/dev/null 2>&1
docker rm stdb-gw stdb >/dev/null 2>&1
docker volume rm stdb_data >/dev/null 2>&1
docker network create stdbnet >/dev/null 2>&1
docker volume create stdb_data >/dev/null
docker run -d --name stdb --network stdbnet --user root --cpus 8 --memory 10g -p 192.168.100.254:3000:3000 -v stdb_data:/stdb clockworklabs/spacetime --root-dir /stdb start --listen-addr 0.0.0.0:3000 >/dev/null
for i in $(seq 1 60); do curl -s -m 2 -o /dev/null -w "%{http_code}" http://192.168.100.254:3000/v1/ping 2>/dev/null | grep -q 200 && break; sleep 1; done
curl -s -X POST http://192.168.100.254:3000/v1/identity | python -c "import sys,json;print(json.load(sys.stdin)['token'])" > stdb_token.txt
echo "dev stdb ready, token saved ($(wc -c < stdb_token.txt) bytes); now run ./reload_all.sh"
