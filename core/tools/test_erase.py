"""Erasure on request: the moderator's "delete all data" removes a company everywhere (shard, market, identity), keeps no trace of its name in the moderators' log and
removes its contact messages.
  python test_erase.py <gateway url> <stdb url>   (gateway: start_id_test_gw.sh, MOD_PASSWORD=modpw; the identity database loaded)"""
import hashlib
import hmac
import json
import sqlite3
import sys
import time
import zlib

import httpx

sys.path.insert(0, "P:/OpenRes/repo-oss/server")
sys.path.insert(0, "P:/OpenRes/spike-stdb/tools")
import auth  # noqa: E402
from stdb_import import fnv1a  # noqa: E402

gw, stdb = sys.argv[1], sys.argv[2]
auth._secret = b"loadtest-only-secret"
IH = {"x-internal": hmac.new(b"loadtest-only-secret", b"openres-internal", hashlib.sha256).hexdigest()}
cl = httpx.Client(timeout=60)
c = sqlite3.connect("file:P:/OpenRes/loadtest/seeded_write.db?mode=ro", uri=True)
hid, name = c.execute("SELECT s.hid, p.company_name FROM co_state s JOIN players p ON p.hID = s.hid WHERE s.campus_lat IS NOT NULL AND s.hid IN (SELECT hid FROM proto_log) "
                      "AND s.hid IN (SELECT hid FROM player_devices) ORDER BY s.hid LIMIT 1 OFFSET 3").fetchone()
sid = auth.make_session(hid)
ok = True


def check(label, cond, info=""):
    global ok
    ok &= bool(cond)
    print(("PASS " if cond else "FAIL ") + label, "" if cond else info)


def dec(r):
    return json.loads(zlib.decompress(r.content))


def mod(path, **f):
    return dec(cl.post(gw + path, data={"mod_password": "modpw", **{k: str(v) for k, v in f.items()}}))


def ident(body):
    return cl.post(f"{stdb}/v1/database/openres-identity/route/id", headers=IH, content=json.dumps(body)).json()


pid = dec(cl.post(gw + "/api/v1/social/profile", data={"sid": sid}))["profile"]["pid"]
# traces of the company: a contact message from it, a moderator action that names it, a flag
cl.post(gw + "/api/v1/contact", data={"topic": "t", "message": "please look at my account", "company": name})
mod("/api/v1/mod/act", action="ban", pid=pid, hours=1, reason=f"test {name}")
mod("/api/v1/mod/act", action="unban", pid=pid)
cl.post(gw + "/api/v3/campus/visit", data={"sid": sid, "lat": 10.0, "lng": 10.0})
log_before = mod("/api/v1/mod/reports")["log"]
check("the moderators' log names the company before", any(name in (l["target"] + " " + l["detail"]) for l in log_before))

wrong = mod("/api/v1/mod/act", action="delete_all", pid=pid, confirm="nope")
check("a wrong confirmation refuses", wrong.get("err") == 1, str(wrong))
check("nothing was deleted by the refusal", ident({"op": "account", "hid": hid}).get("err") == 0)
r = mod("/api/v1/mod/act", action="delete_all", pid=pid, confirm=name)
check("the erasure answers ok", r.get("err") == 0, str(r))
time.sleep(1)
check("the account is gone", ident({"op": "account", "hid": hid}).get("err") == 1)
check("the company row in its shard is gone", cl.get(f"{stdb}/v1/database/openres-s{fnv1a(hid) % 16}/route/has_player", params={"hid": hid}, headers=IH).json()["has"] is False)
check("its public id does not resolve any more", mod("/api/v1/mod/company", pid=pid).get("err") == 1)
check("no devices, flags or reports of it remain", ident({"op": "mod_flags", "days": 400, "q": name}).get("total") == 0 and ident({"op": "pw_hash", "hid": hid}).get("exists") is False)
log = mod("/api/v1/mod/reports")
text = json.dumps(log["log"]) + json.dumps(log["contact"]) + json.dumps(log["doneContact"])
check("the moderators' log and contact list keep no trace of the name", name not in text, name)
check("the erasure itself is logged without the name", any(l["action"] == "delete_all" and l["detail"] == "all data deleted on request" for l in log["log"]), str(log["log"][:2]))
print("ALL PASS" if ok else "SOME FAILED")
