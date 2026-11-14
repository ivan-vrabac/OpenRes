"""Game systems added after the core game (the 0.2.3 company and production, profiles, market,
quests, rankings, achievements).

Each module exposes `install(api: Api)`. Endpoints are plain functions `fn(conn, hid, form) -> dict`
registered with `api.endpoint(path)`; the framework authenticates the session, opens a DB
connection in a worker thread, converts `econ.GameError` into an error response and compresses
the result like the legacy endpoints (zlib JSON).
"""
from __future__ import annotations

import asyncio
import logging
import os
import sqlite3
import threading
import time
import types
import weakref

import anyio
from fastapi import Request

from auth import session_due_renewal as _session_due
from . import app_attest

import procs
import reqstats

import econ
import gamedata as g

from . import integrity


# Actions that change the game: at most N per player in a window of S seconds (a script can't hammer
# them; a person never gets near). path: (N, S)
LIMITS = {
    "/api/v3/survey": (40, 60), "/api/v3/hex/build": (30, 60), "/api/v3/hex/renew": (30, 60),
    "/api/v3/hex/cancel": (20, 60), "/api/v3/hex/switch": (30, 60), "/api/v3/sell": (30, 60),
    "/api/v1/market/order": (20, 60), "/api/v1/market/edit": (20, 60), "/api/v1/market/take": (30, 60),
    "/api/v1/market/system": (30, 60), "/api/v1/market/cancel": (20, 60),
    "/api/v3/plants/build": (20, 60), "/api/v3/plants/upgrade": (60, 60), "/api/v3/plants/run": (60, 60),
    "/api/v3/plants/recipe": (30, 60), "/api/v3/supervisors/assign": (60, 60),
    "/api/v3/supervisors/unassign": (60, 60), "/api/v3/education/start": (30, 60), "/api/v3/education/cancel": (30, 60), "/api/v3/education/order": (30, 60),
    "/api/v3/campus/upgrade": (20, 60), "/api/v3/storage/upgrade": (20, 60),
    "/api/v1/quests/claim": (20, 60), "/api/v1/account/rename": (5, 3600),
    "/api/v3/integrity/report": (6, 3600),
}
_countries: dict = {}                     # hid: the country last saved, so a request only reads it


def see_country(conn, hid: str, header: str | None) -> None:
    """Cloudflare says where a request comes from (CF-IPCountry, from the IP address): that is the company's
    country until it has a Campus (then the Campus's place decides, owner 2026-11-06). XX is unknown, T1 is
    Tor; without the header (dev server, tests) what is saved stays."""
    cc = (header or "").strip().lower()
    if not hid or len(cc) != 2 or not cc.isalpha() or cc in ("xx", "t1") or _countries.get(hid) == cc:
        return
    try:
        conn.execute("UPDATE players SET country_code=? WHERE hID=? AND COALESCE(country_code,'')!=? AND NOT EXISTS("
                     "SELECT 1 FROM co_state WHERE hid=? AND campus_cc IS NOT NULL)", (cc, hid, cc, hid))
        conn.commit()
        _countries[hid] = cc
    except sqlite3.OperationalError:              # busy: the next request tries again
        conn.rollback()


# The general cap (owner 2026-11-07): every request counts, per player (or per address before sign-in), per clock
# minute. A player sends about 10 a minute; the map, which asks again as the view moves, has its own allowance.
CAP_PER_MINUTE = int(os.environ.get("CAP_PER_MINUTE", "90"))
MAP_CAP_PER_MINUTE = int(os.environ.get("MAP_CAP_PER_MINUTE", "240"))
_MAP_PATHS = {"/api/v3/map", "/api/v3/campuses/top"}


def over_cap(who: str, path: str, now: float | None = None) -> bool:
    if path in _MAP_PATHS:
        return procs.over_cap(f"map:{who}", MAP_CAP_PER_MINUTE, now)
    return procs.over_cap(who, CAP_PER_MINUTE, now)


def client_ip(request) -> str:
    """The player's address: Cloudflare sends it in CF-Connecting-IP (the connection itself comes from Cloudflare
    and Caddy, so request.client is theirs, owner 2026-11-07)."""
    ip = request.headers.get("cf-connecting-ip") or ""
    if ip:
        return ip.strip()
    return request.client.host if request.client else "?"


def too_often(hid: str, path: str, now: float | None = None) -> bool:
    """True when `hid` already used `path` its LIMITS[path] times in the window (then not counted). Counted
    across all the server's processes (procs.too_often)."""
    lim = LIMITS.get(path)
    if not lim or not hid:
        return False
    return procs.too_often(hid, path, lim[0], lim[1], now)


# Database work runs in threads, at most DB_THREADS at once per process (owner 2026-11-06): Python runs one
# thread at a time, and many threads reading rows slow each other down badly; the CPUs are used by running
# many processes instead (serve.py).
DB_THREADS = int(os.environ.get("DB_THREADS", "4"))
# one limit per event loop: a limiter belongs to the loop that made it, and a request on another loop (tests
# call from several threads, each with its own loop) would wait on it for ever (CI hung on Linux, 2026-11-07)
_limiters: "weakref.WeakKeyDictionary" = weakref.WeakKeyDictionary()


def _db_limiter():
    loop = asyncio.get_running_loop()
    lim = _limiters.get(loop)
    if lim is None:
        lim = _limiters[loop] = anyio.CapacityLimiter(DB_THREADS)
    return lim


class Api:
    def __init__(self, app, helpers: types.SimpleNamespace):
        self.app = app
        self.h = helpers

    def endpoint(self, path: str, *, feature: str | None = None, auth: bool = True):
        h = self.h

        def deco(fn):
            async def handler(request: Request):
                # every answer is counted: calls and time per endpoint (reqstats, owner 2026-11-07)
                t0 = time.perf_counter()
                out = await answer(request)
                reqstats.record(path, (time.perf_counter() - t0) * 1000,
                                isinstance(out, dict) and bool(out.get("err")))
                return h.zlib_resp(out)

            async def answer(request: Request):
                _, form = await h.read_form(request)
                hid = h.hid_from_sid(form.get("sid", "")) if auth else ""
                if auth and not hid:
                    return {"err": 1, "code": "auth", "msg": "Please sign in again."}
                if feature and not econ.feature(feature):
                    return {"err": 1, "code": "disabled", "msg": "This feature is not enabled."}
                if over_cap(hid or f"ip:{client_ip(request)}", path):
                    return {"err": 1, "code": "rate_limited", "msg": "Slow down a little and try again."}
                if too_often(hid, path):
                    return {"err": 1, "code": "rate_limited", "msg": "Slow down a little and try again."}

                country = request.headers.get("cf-ipcountry")

                def work():
                    with h.get_db() as conn:
                        see_country(conn, hid, country)
                        try:
                            if hid:
                                integrity.refuse_locked(conn, hid, path)
                            if path in integrity.GUARDED:
                                integrity.require(conn, hid)
                            if hid and app_attest.unsigned_refused(conn, hid, path, form)                                     and os.environ.get("APP_ATTEST_ENFORCE", "off").strip().lower() == "on":
                                logging.getLogger("appattest").warning("unsigned refused: %s", path)
                                raise econ.GameError("assertion", "Please sign in again.", key="please_sign_in_again")
                            if hid and "assertion" in form:           # the iPhone's signed request (owner 2026-11-14)
                                signed_ok = app_attest.check_request(conn, hid, path, form,
                                                                     os.environ.get("APP_ATTEST_APP_ID", "").strip())
                                if not signed_ok:
                                    logging.getLogger("appattest").warning("signature refused: %s", path)
                                    if os.environ.get("APP_ATTEST_ENFORCE", "off").strip().lower() == "on":
                                        raise econ.GameError("assertion", "This copy of the app could not be verified.",
                                                             key="app_attest_failed")
                            out = fn(conn, hid, form)
                            if hid and path == "/api/v3/me" and form.get("lang"):
                                from . import notify_text
                                notify_text.set_lang(conn, hid, form.get("lang", ""))   # the player's language (owner 2026-11-14)
                            if conn.in_transaction:
                                conn.commit()
                            return out
                        except econ.GameError as e:
                            if conn.in_transaction:
                                conn.rollback()
                            sig = getattr(e, "signal", None)          # a refusal that is also a cheat signal
                            if sig and hid:
                                try:
                                    from . import moderation
                                    with econ.tx(conn):
                                        moderation.signal(conn, hid, *sig)
                                except Exception:
                                    pass
                            return e.resp()
                out = await anyio.to_thread.run_sync(work, limiter=_db_limiter())
                # sliding window (owner 2026-11-14): an older session gets a fresh one with a good answer
                if hid and isinstance(out, dict) and not out.get("err") and _session_due(form.get("sid", "")):
                    out["sid"] = h.make_sid(hid)
                return out
            handler.__name__ = fn.__name__
            self.app.add_api_route(path, handler, methods=["POST"])
            return fn
        return deco


def install_all(app, helpers) -> list[str]:
    """Register every system's endpoints. Returns the module names installed."""
    import importlib
    api = Api(app, helpers)
    installed = []
    for name in SYSTEMS:
        mod = importlib.import_module(f"{__name__}.{name}")
        mod.install(api)
        installed.append(name)
    return installed


def rename_items(conn) -> None:
    """Item ids that changed (gamedata.ITEM_RENAMES): every stored copy gets the new id, once. Plain
    columns holding exactly the old id, and JSON text holding it as a quoted string. Done renames are
    remembered (item_renames), so a start after that costs nothing."""
    conn.execute("CREATE TABLE IF NOT EXISTS item_renames (old TEXT PRIMARY KEY, new TEXT NOT NULL, at TEXT)")
    done = {r[0] for r in conn.execute("SELECT old FROM item_renames")}
    todo = {o: n for o, n in g.ITEM_RENAMES.items() if o not in done}
    if not todo:
        return
    tables = [r[0] for r in conn.execute(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' AND name!='item_renames'")]
    for old, new in todo.items():
        for t in tables:
            for col in conn.execute(f'PRAGMA table_info("{t}")').fetchall():
                c, typ = col[1], (col[2] or "").upper()
                if typ and "TEXT" not in typ and "CHAR" not in typ:
                    continue
                conn.execute(f'UPDATE OR IGNORE "{t}" SET "{c}"=? WHERE "{c}"=?', (new, old))
                conn.execute(f'UPDATE "{t}" SET "{c}"=REPLACE("{c}", ?, ?) WHERE "{c}" LIKE ?',
                             (f'"{old}"', f'"{new}"', f'%"{old}"%'))
        conn.execute("INSERT INTO item_renames(old, new, at) VALUES (?, ?, datetime('now'))", (old, new))
    conn.commit()


# Order matters only for documentation; modules are independent.
SYSTEMS = ["legal", "identity", "store_proof", "integrity", "company", "production", "players", "notify", "moderation", "market", "quests", "rankings", "achievements", "account"]


def int_arg(form, name, default=None, lo=None, hi=None) -> int:
    try:
        v = int(float(form.get(name, default)))
    except (TypeError, ValueError):
        raise econ.GameError("bad_input", f"Invalid {name}")
    if lo is not None and v < lo or hi is not None and v > hi:
        raise econ.GameError("bad_input", f"{name} out of range")
    return v


def float_arg(form, name, default=None, lo=None, hi=None) -> float:
    try:
        v = float(form.get(name, default))
    except (TypeError, ValueError):
        raise econ.GameError("bad_input", f"Invalid {name}")
    if v != v or v in (float("inf"), float("-inf")):
        raise econ.GameError("bad_input", f"Invalid {name}")
    if lo is not None and v < lo or hi is not None and v > hi:
        raise econ.GameError("bad_input", f"{name} out of range")
    return v
