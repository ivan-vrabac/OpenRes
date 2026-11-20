"""Company name rules: names.name_problem of the old server equals the module's (identity op name_problem) on thousands of names.
  python diff_names.py <stdb url>"""
import hashlib
import hmac
import json
import os
import random
import sys

import httpx

sys.path.insert(0, "P:/OpenRes/repo-oss/server")
import names  # noqa: E402

url = sys.argv[1]
key = hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()
cl = httpx.Client(timeout=60, headers={"x-internal": key})
random.seed(7)
FIXED = ["Acme", "ab", "A" * 25, "A" * 26, "Rough Diamonds", "n1gg3r", "f.u.c.k", "fuuuck", "sh!t", "Scunthorpe", "Mod", "Admin", "Official Team", "GM", "kkk", "KKKing", "k k k",
         "  lead", "trail ", "dou  ble", "...", "a...b", "a..b", "(()))", "Привет", "Привет Hi", "Hello Привет", "Αθήνα", "Ζeus", "Zeus Ζ", "東京", "日本語会社", "한국", "ひらがな", "カタカナ",
         "भारत", "ไทย", "עברית", "عربى", "نقطة", "ÄÖÜ", "Ünal", "Çağ", "Straße", "O'Neil", "No_underscore", "emoji 😀", "tab\tname", "e\u0301cole", "école", "t\u0302\u0302\u0302\u0302est",
         "kur ac", "KURAC", "jebi se", "kreten", "System", "SERVER", "Null", "undefined", "none", "support team", "staff", "123", "1 2 3", "a1", "Zoë", "Mañana", "Fuck", "Cock Tails", "cumulus",
         "Assets", "Ass", "pass", "Hello World", "Ünïcödé", "ǅ", "ʰname", "name\u0670x", "عر\u0670ب", "日\u3099本", "ア\u3099ア", "ट्र", "ที่", "ก็", "Ωmega", "Ω Ο", "iiii", "heeello", "hee llo", "Rape", "Grape", "Therapist", "Sex", "Essex", "assassin"]
pool = list("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 .,[]()-_@$!|+ÄÖÜäöüéèçñßЖДЯжидяΑΒΓαβγ東京日本語한국ひカ") + ["\u0301", "\u0670", "😀", "\t", "  "]
rand = ["".join(random.choice(pool) for _ in range(random.randint(1, 30))) for _ in range(4000)]
words = ["fuck", "shit", "nazi", "hitler", "kys", "admin", "gm", "mod", "kkk", "porn", "idiot", "moron"]
rand += [random.choice(words) + "".join(random.choice("abc 1!") for _ in range(random.randint(0, 6))) for _ in range(600)]
rand += ["".join(random.choice(w) + random.choice("..-_ 1") for w in words[:2]) for _ in range(100)]
total = diffs = 0
for name in FIXED + rand:
    want = names.name_problem(name)
    got = cl.post(f"{url}/v1/database/openres-identity/route/id", content=json.dumps({"op": "name_problem", "name": name})).json()["problem"]
    total += 1
    if want != got:
        diffs += 1
        if diffs <= 15:
            print("DIFF", repr(name), "| python:", want, "| rust:", got)
print(f"names: {total} compared, differences: {diffs}")
