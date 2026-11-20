import json, time, urllib.request
U = 'http://127.0.0.1:3300'
tok = open('P:/OpenRes/spike-stdb/stdb2_token.txt').read().strip()
tot = 0.0
worst = 0.0
for k in range(16):
    t = time.time()
    r = urllib.request.Request(f'{U}/v1/database/scale-s{k}/sql', data=b"SELECT hid, credits FROM players WHERE hid = 's%d-0000005'" % k, headers={'Authorization': 'Bearer ' + tok})
    rows = json.loads(urllib.request.urlopen(r, timeout=1200).read())[0]['rows']
    d = time.time() - t
    tot += d
    worst = max(worst, d)
    assert rows, 'data missing in ' + str(k)
print(f'all 16 databases answered a query with their data intact: total {tot:.1f} s, slowest {worst:.1f} s')
