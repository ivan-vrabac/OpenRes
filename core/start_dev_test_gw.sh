#!/bin/bash
# gateway for the device tests (App Attest, store proof, Play Integrity): a test CA and mock Google/Apple services on the host (port 9100)
export MSYS_NO_PATHCONV=1
cd /p/OpenRes/spike-stdb
python tools/make_ca.py
SHA=$(cat results/creds/root_sha256.txt)
HID=$(python -c "
import sqlite3
c = sqlite3.connect('file:P:/OpenRes/loadtest/seeded_write.db?mode=ro', uri=True)
print(c.execute('SELECT hID FROM players ORDER BY hID LIMIT 1').fetchone()[0])")
docker rm -f stdb-gw >/dev/null 2>&1
docker run -d --name stdb-gw --network stdbnet --ulimit nofile=1048576:1048576 -p 192.168.100.254:8002:8002 -v "P:/OpenRes/spike-stdb/gateway/target/release:/app:ro" -v "P:/OpenRes/spike-stdb/gateway/data:/data:ro" -v "P:/OpenRes/spike-stdb/results/creds:/creds:ro" \
  -e STDB=http://stdb:3000 -e MARKET_PARTS=8 -e SHARDS=16 -e WORLD_SHARDS=16 -e ZLIB_LEVEL=1 -e ALLOW_TEST_NOW=1 -e RELAY=1 -e BOARD_TTL=0 -e CAP_PER_MINUTE=100000 -e MAP_CAP_PER_MINUTE=100000 -e NO_ACTION_LIMITS=1 \
  -e SESSION_SECRET=loadtest-only-secret -e GOOGLE_CLIENT_IDS=test-client -e GOOGLE_CERTS_URL=http://192.168.100.254:9100/google -e APPLE_KEYS_URL=http://192.168.100.254:9100/apple \
  -e LEGACY_LOGIN_HIDS=$HID -e STORE_PROOF=on -e STORE_PROOF_IOS=on -e STORE_PROOF_ANDROID=on -e APP_ATTEST_APP_ID=TEAM123.resources.vrabac.eu -e APP_ATTEST_ENFORCE=on \
  -e APP_ATTEST_ROOT_FILE=/creds/root.pem -e STORE_PROOF_ROOT_FILE=/creds/root.pem -e STORE_PROOF_ROOT_SHA256=$SHA -e STORE_PROOF_TESTING=1 \
  -e INTEGRITY_CREDENTIALS=/creds/sa.json -e PLAY_INTEGRITY_URL=http://192.168.100.254:9100 -e FCM_TOKEN_URL=http://192.168.100.254:9100/token -e INTEGRITY_ENFORCE=1 \
  debian:bookworm-slim /app/gateway >/dev/null
sleep 3
