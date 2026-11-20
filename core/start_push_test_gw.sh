#!/bin/bash
# gateway for the push test: a mock Firebase on the host (port 9100) and a throw-away service account
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
mkdir -p results/creds
python tools/make_sa.py
docker rm -f stdb-gw >/dev/null 2>&1
docker run -d --name stdb-gw --network stdbnet --ulimit nofile=1048576:1048576 -p 192.168.100.254:8002:8002 -v "P:/OpenRes/spike-stdb/gateway/target/release:/app:ro" -v "P:/OpenRes/spike-stdb/gateway/data:/data:ro" -v "P:/OpenRes/spike-stdb/results/creds:/creds:ro" \
  -e STDB=http://stdb:3000 -e MARKET_PARTS=8 -e SHARDS=16 -e WORLD_SHARDS=16 -e ZLIB_LEVEL=1 -e ALLOW_TEST_NOW=1 -e RELAY=1 -e BOARD_TTL=0 -e CAP_PER_MINUTE=100000 -e MAP_CAP_PER_MINUTE=100000 -e NO_ACTION_LIMITS=1 \
  -e SESSION_SECRET=loadtest-only-secret -e FIREBASE_PROJECT_ID=testproj -e GOOGLE_APPLICATION_CREDENTIALS=/creds/sa.json -e FCM_BASE_URL=http://192.168.100.254:9100 -e FCM_TOKEN_URL=http://192.168.100.254:9100/token \
  -e ANDROID_PUSH_TEXT=on -e IOS_PUSH_TEXT=on debian:bookworm-slim /app/gateway >/dev/null
sleep 3
