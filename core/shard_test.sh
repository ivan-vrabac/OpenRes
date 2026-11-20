#!/bin/bash
# shard_test.sh <number of databases>: publish N copies of the module, seed 10,000 companies spread over them, run collect from the Mac
export MSYS_NO_PATHCONV=1
N=$1; U=http://192.168.100.254:3000
K="-i C:/Users/ivrabac/.ssh/openres_mac -o ConnectTimeout=10"; MAC=judithdeveloper@192.168.100.39
cd P:/OpenRes/spike-stdb
TOKEN=$(cat stdb_token.txt)
WASM=module/target/wasm32-unknown-unknown/release/openres_module.wasm
for k in $(seq 0 $((N-1))); do curl -s -m 60 -X DELETE "$U/v1/database/openres-s$k" -H "Authorization: Bearer $TOKEN" >/dev/null; done
S=$SECONDS
for k in $(seq 0 $((N-1))); do curl -s -m 60 --fail-with-body -X PUT "$U/v1/database/openres-s$k?host_type=Wasm" -H "Authorization: Bearer $TOKEN" --data-binary @$WASM >/dev/null || echo "publish $k failed"; done
echo "published $N databases in $((SECONDS-S)) s"
scp $K stdb_bench.py $MAC:openres-loadgen/ >/dev/null 2>&1
ssh $K $MAC "ulimit -n 10240; cd ~/openres-loadgen && ./venv/bin/python stdb_bench.py $U $TOKEN 10000 100 0 seed collect $N" 2>&1 | tail -1
( for i in 1 2 3 4 5 6; do sleep 3; docker stats --no-stream --format 'stdb cpu {{.CPUPerc}} mem {{.MemUsage}}' stdb; done > cpu-$N.txt & )
ssh $K $MAC "ulimit -n 10240; cd ~/openres-loadgen; for i in \$(seq 1 8); do ./venv/bin/python stdb_bench.py $U $TOKEN 10000 100 20 run ${RED:-collect} $N & done; wait" 2>&1 | grep calls/s > run-$N.txt; sleep 4
python - $N <<'EOF'
import re, sys
n = sys.argv[1]
t = 0; e = 0; p50 = []; p95 = []; p99 = []
for l in open(f'P:/OpenRes/spike-stdb/run-{n}.txt'):
    m = re.search(r'([\d.]+) calls/s, errors (\d+), p50 ([\d.]+) ms, p95 ([\d.]+) ms, p99 ([\d.]+) ms', l)
    t += float(m.group(1)); e += int(m.group(2)); p50.append(float(m.group(3))); p95.append(float(m.group(4))); p99.append(float(m.group(5)))
print(f"{n} databases, collect: total {t:.0f} calls/s, errors {e}, avg p50 {sum(p50)/len(p50):.1f} ms, p95 {sum(p95)/len(p95):.1f} ms, p99 {sum(p99)/len(p99):.1f} ms")
EOF
sort -t' ' -k3 -n cpu-$N.txt | tail -2
