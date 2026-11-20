import asyncio, json, time, httpx
U = 'http://127.0.0.1:3300'
WASM = 'P:/OpenRes/spike-stdb/module/target/wasm32-unknown-unknown/release/openres_module.wasm'
tok = httpx.post(U + '/v1/identity').json()['token']
open('P:/OpenRes/spike-stdb/stdb2_token.txt', 'w').write(tok)
H = {'Authorization': 'Bearer ' + tok}
wasm = open(WASM, 'rb').read()
for k in range(16):
    httpx.put(f'{U}/v1/database/scale-s{k}?host_type=Wasm', headers=H, content=wasm, timeout=60)
print('published 16 databases')
async def main():
    t = time.time()
    sem = asyncio.Semaphore(16)
    async with httpx.AsyncClient(timeout=300, limits=httpx.Limits(max_connections=32)) as cl:
        async def seed(k, frm):
            async with sem:
                r = await cl.post(f'{U}/v1/database/scale-s{k}/call/dev_seed', headers={**H, 'Content-Type': 'application/json'}, content=json.dumps([f's{k}-', frm, 100, 150]))
                if r.status_code != 200:
                    print('failed', k, frm, r.status_code, r.text[:100])
        await asyncio.gather(*[seed(k, f) for k in range(16) for f in range(0, 6300, 100)])
    print(f'seeded 16 x 6,300 = 100,800 companies x 150 hexes in {time.time()-t:.0f} s')
asyncio.run(main())
