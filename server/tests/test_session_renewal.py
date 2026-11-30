"""Sliding session: an older signed session asks for a fresh one; a new one does not."""
import base64
import json
import time

import auth


def _sid(iat):
    payload = {"hID": "abc", "iat": iat, "sig": "x"}
    return base64.b64encode(json.dumps(payload, separators=(",", ":")).encode()).decode().rstrip("=")


def test_old_session_is_renewed():
    old = int(time.time()) - (auth.RENEW_AFTER_S + 3600)
    assert auth.session_due_renewal(_sid(old)) is True


def test_new_session_is_not_renewed():
    assert auth.session_due_renewal(_sid(int(time.time()))) is False


def test_unreadable_session_is_not_renewed():
    assert auth.session_due_renewal("not-a-session") is False
