#!/bin/bash
# the whole differential suite of the write endpoints (reloads the data before each run); needs stdb and the gateway running
cd /p/OpenRes/spike-stdb
DB=P:/OpenRes/loadtest/seeded_write.db
GW=http://192.168.100.254:8002
for w in streak:60 storage:40 campus:40 supplies:60 supervisors:60 education:60 plants:60; do
  k=${w%%:*}; n=${w##*:}
  ./reload_all.sh >/dev/null 2>&1; docker restart stdb-gw >/dev/null; sleep 3
  python tools/diff_write.py $DB $GW $k $n 2>&1 | grep -v "Warning\|from starlette\|NOW =" | tail -8
done
./reload_all.sh >/dev/null 2>&1; docker restart stdb-gw >/dev/null; sleep 3
python tools/diff_hex.py $DB $GW http://192.168.100.254:3000 ${HEXN:-30} 2>&1 | grep -v "Warning\|from starlette\|NOW =" | tail -12
