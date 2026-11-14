"""The sign-in log: the address comes from Cloudflare when it is there, and marked as direct when not."""
import datetime
import sqlite3
import types

from systems import signin_log


class Req:
    def __init__(self, headers, host="172.18.0.1"):
        self.headers = headers
        self.client = types.SimpleNamespace(host=host)


def conn():
    c = sqlite3.connect(":memory:")
    return c


def test_cloudflare_address_is_the_player():
    c = conn()
    now = datetime.datetime(2026, 11, 14, 12, 0, tzinfo=datetime.timezone.utc)
    signin_log.record(c, "/api/v1/auth/google", {"err": 0, "hID": "h1"},
                      Req({"cf-connecting-ip": "203.0.113.7", "cf-ipcountry": "HR"}), now)
    row = c.execute("SELECT hid, ok, ip, ip_source, country FROM sign_ins").fetchone()
    assert row == ("h1", 1, "203.0.113.7", "cloudflare", "HR")


def test_direct_connection_is_marked_and_failures_are_kept():
    c = conn()
    now = datetime.datetime(2026, 11, 14, 12, 0, tzinfo=datetime.timezone.utc)
    signin_log.record(c, "/api/v1/auth/apple", {"err": 1, "code": "x"}, Req({}), now)
    row = c.execute("SELECT hid, ok, ip, ip_source FROM sign_ins").fetchone()
    assert row == (None, 0, "172.18.0.1", "direct")


def test_old_entries_are_removed():
    c = conn()
    old = datetime.datetime(2026, 1, 1, tzinfo=datetime.timezone.utc)
    new = datetime.datetime(2026, 11, 14, tzinfo=datetime.timezone.utc)
    signin_log.record(c, "/api/v1/auth/google", {"err": 0, "hID": "a"}, Req({}), old)
    signin_log.record(c, "/api/v1/auth/google", {"err": 0, "hID": "b"}, Req({}), new)
    assert signin_log.prune(c, new) == 1
    assert c.execute("SELECT hid FROM sign_ins").fetchall() == [("b",)]
