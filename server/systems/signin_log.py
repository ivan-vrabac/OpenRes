"""The sign-in log (owner 2026-11-14): every sign-in attempt with its time, the account, the result, the player's
address and the country. The address comes from Cloudflare (CF-Connecting-IP); when a request reaches the server
without Cloudflare (USB, LAN) the address is the connection's own and is marked "direct", so the log says which
one it is. Kept SIGNIN_DAYS days."""
import datetime

import econ

SIGN_IN_PATHS = {
    "/api/v1/auth/google", "/api/v1/auth/google/link", "/api/v1/auth/apple", "/api/v1/auth/apple/link",
    "/api/v1/auth/play_games",
}
SIGNIN_DAYS = 90

SCHEMA = """CREATE TABLE IF NOT EXISTS sign_ins (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ts TEXT NOT NULL,
    path TEXT NOT NULL,
    hid TEXT,
    ok INTEGER NOT NULL,
    ip TEXT NOT NULL,
    ip_source TEXT NOT NULL,
    country TEXT
)"""


def record(conn, path: str, out: dict, request, now: datetime.datetime | None = None) -> None:
    """Write one sign-in attempt. `out` is the endpoint's answer, `request` the HTTP request."""
    now = now or datetime.datetime.now(datetime.timezone.utc)
    cf = (request.headers.get("cf-connecting-ip") or "").strip()
    ip = cf or (request.client.host if request.client else "?")
    with econ.tx(conn):
        conn.execute(SCHEMA)
        conn.execute("INSERT INTO sign_ins(ts, path, hid, ok, ip, ip_source, country) VALUES(?,?,?,?,?,?,?)",
                     (now.isoformat(), path, out.get("hID") or None, 0 if out.get("err") else 1, ip,
                      "cloudflare" if cf else "direct", request.headers.get("cf-ipcountry")))


def prune(conn, now: datetime.datetime | None = None) -> int:
    """Delete the entries older than SIGNIN_DAYS."""
    now = now or datetime.datetime.now(datetime.timezone.utc)
    conn.execute(SCHEMA)
    cutoff = (now - datetime.timedelta(days=SIGNIN_DAYS)).isoformat()
    with econ.tx(conn):
        return conn.execute("DELETE FROM sign_ins WHERE ts < ?", (cutoff,)).rowcount
