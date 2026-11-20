#!/bin/bash
# 10,000 player test through the gateway into SpacetimeDB, load from the Mac: stdb_load.sh <name> <ramp> <steady> [only] [think]
export MSYS_NO_PATHCONV=1
NAME=$1; RAMP=${2:-30}; STEADY=${3:-60}; ONLY=${4:-state,plants,me,catalog}; THINK=${5:-5}
K="-i C:/Users/ivrabac/.ssh/openres_mac -o ConnectTimeout=10"; MAC=judithdeveloper@192.168.100.39
cd P:/OpenRes/spike-stdb; mkdir -p results; rm -f results/$NAME-*
DUR=$((RAMP+STEADY+20))
( end=$((SECONDS+DUR)); while [ $SECONDS -lt $end ]; do echo "$(date +%T) $(docker stats --no-stream --format '{{.Name}}={{.CPUPerc}}/{{.MemUsage}}' stdb stdb-gw | tr '\n' ' ')" >> results/$NAME-cpu.txt; sleep 2; done & )
( typeperf "\Processor Information(_Total)\% Processor Utility" -si 2 -sc $((DUR/2)) -y > results/$NAME-host.csv 2>&1 & )
ssh $K $MAC "ulimit -n 10240; cd ~/openres-loadgen && ./venv/bin/python loadgen.py --players 10000 --ramp $RAMP --steady $STEADY --procs 16 --think $THINK --poll-share 0 --new-app --only $ONLY --target http://192.168.100.254:8002 --sids sids.json --out results/$NAME" > results/$NAME-gen.txt 2>&1
scp $K "$MAC:openres-loadgen/results/$NAME-report.txt" results/$NAME-report.txt >/dev/null 2>&1
sleep 3
head -3 results/$NAME-report.txt
python - $NAME <<'EOF'
import re, sys
n = sys.argv[1]
R = 'P:/OpenRes/spike-stdb/results/'
rep = open(R + n + '-report.txt', encoding='utf-8', errors='replace').read()
for l in rep.splitlines():
    if re.match(r'^(me|state|plants|catalog)\s', l):
        print(l[:100])
rows = []
for l in open(R + n + '-cpu.txt'):
    d = {}
    for m in re.finditer(r'(\S+)=([\d.]+)%/([\d.]+)(MiB|GiB)', l):
        d[m.group(1)] = (float(m.group(2)) / 100, float(m.group(3)) * (1024 if m.group(4) == 'GiB' else 1))
    rows.append(d)
busy = [d for d in rows if d.get('stdb-gw', (0, 0))[0] > 0.3]
if busy:
    print('stdb cores avg %.1f max %.1f, mem %.0f MB; gateway cores avg %.1f max %.1f, mem %.0f MB' % (
        sum(d['stdb'][0] for d in busy) / len(busy), max(d['stdb'][0] for d in busy), max(d['stdb'][1] for d in busy),
        sum(d['stdb-gw'][0] for d in busy) / len(busy), max(d['stdb-gw'][0] for d in busy), max(d['stdb-gw'][1] for d in busy)))
u = []
for l in open(R + n + '-host.csv', errors='replace'):
    p = l.strip().split('","')
    if len(p) == 2 and p[1].replace('"', '').replace('.', '').isdigit():
        u.append(float(p[1].replace('"', '')))
if u:
    print('PC total CPU utility %%: avg %.0f peak %.0f' % (sum(u) / len(u), max(u)))
EOF
