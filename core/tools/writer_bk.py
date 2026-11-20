import httpx, time, threading, sys, json
tok=open(r"C:\Users\ivrabac\AppData\Local\Temp\bk_token.txt").read().strip() if False else sys.argv[1]
H={"Authorization":"Bearer "+tok}
url="http://127.0.0.1:3500"
hids=[r[0] for r in httpx.post(f"{url}/v1/database/openres-s0/sql",headers=H,content="SELECT hid FROM players",timeout=60).json()[0]["rows"]][:50]
stop=time.time()+float(sys.argv[2]); n=[0]
def run(k):
    cl=httpx.Client(timeout=30)
    i=0
    while time.time()<stop:
        h=hids[(i*7+k)%len(hids)]; i+=1
        r=cl.post(f"{url}/v1/database/openres-s0/route/system_trade",params={"hid":h,"side":"buy","item":"phones","qty":1,"fit":1,"rate":0.1},headers=H)
        if r.status_code==200: n[0]+=1
ts=[threading.Thread(target=run,args=(k,)) for k in range(8)]
[t.start() for t in ts]; [t.join() for t in ts]
print("writes done",n[0])
