#!/bin/bash
# (re)starts the stdb container and the gateway (test mode: ALLOW_TEST_NOW=1, relay on)
export MSYS_NO_PATHCONV=1
docker start stdb >/dev/null 2>&1; docker network connect stdbnet stdb 2>/dev/null
U=http://192.168.100.254:3000; for i in $(seq 1 120); do curl -s -m 2 -o /dev/null -w "%{http_code}" $U/v1/ping 2>/dev/null | grep -q 200 && break; sleep 1; done
docker stop -t 5 stdb-gw >/dev/null 2>&1; docker rm -f stdb-gw >/dev/null 2>&1
docker run -d --name stdb-gw --network stdbnet --ulimit nofile=1048576:1048576 -p 192.168.100.254:8002:8002 -v "P:/OpenRes/spike-stdb/gateway/target/release:/app:ro" -v "P:/OpenRes/spike-stdb/gateway/data:/data:ro" -e STDB=http://stdb:3000 -e MARKET_PARTS=8 -e SHARDS=16 -e WORLD_SHARDS=16 -e ZLIB_LEVEL=1 -e ALLOW_TEST_NOW=1 -e RELAY=${RELAY:-1} -e CLOUD_REBUILD=${CLOUD_REBUILD:-1} -e BOARD_TTL=${BOARD_TTL:-0} -e CAP_PER_MINUTE=${CAP:-100000} -e MAP_CAP_PER_MINUTE=${CAP:-100000} -e NO_ACTION_LIMITS=${NOLIMITS:-1} -e SESSION_SECRET=loadtest-only-secret debian:bookworm-slim /app/gateway >/dev/null
sleep 3
