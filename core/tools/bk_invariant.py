import sys, httpx
url, tok = sys.argv[1], sys.argv[2]
H = {"Authorization": "Bearer " + tok}
def q(sql):
    return httpx.post(f"{url}/v1/database/openres-s0/sql", headers=H, content=sql, timeout=120).json()[0]["rows"]
S = sum(r[0] for r in q("SELECT credits FROM players"))
L = sum(r[0] for r in q("SELECT credits FROM ledger"))
print("sum credits", S, "sum ledger", L, "diff", S - L, "ledger rows", len(q("SELECT id FROM ledger")))
