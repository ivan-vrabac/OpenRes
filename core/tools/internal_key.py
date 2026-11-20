"""The key the gateway shows on every call to the databases (from the session secret): python internal_key.py [secret]"""
import hashlib
import hmac
import sys

secret = (sys.argv[1] if len(sys.argv) > 1 else "loadtest-only-secret").encode()
print(hmac.new(secret, b"openres-internal", hashlib.sha256).hexdigest())
