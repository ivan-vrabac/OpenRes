"""The owner's account tool for the new core (the old `admin.py` commands that matter):
  python id_admin.py <stdb url> set-password <company name> <password>     a store reviewer's password (scrypt hash, like the old server)
  python id_admin.py <stdb url> find <company name>                         the account id of a company
SESSION_SECRET must be set (it derives the key the database routes need)."""
import base64
import hashlib
import hmac
import json
import os
import secrets
import sys

import httpx

url, cmd = sys.argv[1], sys.argv[2]
secret = os.environ["SESSION_SECRET"].encode()
key = hmac.new(secret, b"openres-internal", hashlib.sha256).hexdigest()
cl = httpx.Client(timeout=60, headers={"x-internal": key})


def op(body):
    return cl.post(f"{url}/v1/database/openres-identity/route/id", content=json.dumps(body)).json()


def b64(b):
    return base64.urlsafe_b64encode(b).decode().rstrip("=")


def hash_password(password):
    salt = secrets.token_bytes(16)
    dk = hashlib.scrypt(password.encode(), salt=salt, n=2 ** 14, r=8, p=1, dklen=32)
    return f"scrypt${2 ** 14}$8$1${b64(salt)}${b64(dk)}"


if cmd == "find":
    print(op({"op": "find_name", "name": sys.argv[3]}))
elif cmd == "set-password":
    hid = op({"op": "find_name", "name": sys.argv[3]}).get("hid")
    if not hid:
        sys.exit("no company with that name")
    if len(sys.argv[4]) < 6:
        sys.exit("password too short (6 or more)")
    print(op({"op": "set_password", "hid": hid, "hash": hash_password(sys.argv[4])}))
else:
    sys.exit(__doc__)
