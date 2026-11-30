"""Push notifications per kind with on/off and a daily maximum (owner 2026-10-23).

Kinds (0.2.3): a buy order filled, an education finished, leases ending soon, the Campus moved,
Central Storage above the player's chosen share, Central Storage full. Each player can switch a kind
off and choose how many per day (or unlimited, stored as 0). Things that happen on the clock (education, leases, a Campus move, storage) are found
by a sweep every SWEEP_S seconds (game_sweep); notif_once keeps each one from being sent twice. Sending happens on a background
thread with its own connection, so a slow push service never holds a game transaction.

Delivery (owner 2026-10-25: "actually notifies the user asap"): every push also lands in a
per-player inbox (`notif_inbox`) that the phone's background worker long-polls through
/api/v1/notify/poll; the request is held open until something arrives (no Firebase needed).
"""
from __future__ import annotations

import asyncio
import datetime

from . import notify_text
import os
import threading
import time

from fastapi import Request
from fastapi.responses import JSONResponse
from starlette.concurrency import run_in_threadpool

import econ
from . import int_arg, quests

KINDS = {
    # kind: (label, default max per day, 0 = unlimited[, on by default])
    # 0.2.3: chat, auctions, factories, accidents, mines and the warehouse are gone
    "order_filled": ("Buy order filled", 20),
    "education_done": ("Education finished", 0),
    "lease_ending": ("Leases ending within 3 days", 3),
    "campus_arrived": ("Campus moved", 0),
    "storage_high": ("Central Storage filling up", 3),
    "storage_full": ("Central Storage full", 3),
}
# How often the clock is checked for what is due (a training that ended, a lease about to end, ...). Owner
# 2026-11-16: the notification must come as soon as it is true, not up to 5 minutes later (it was 300).
SWEEP_S = 30
TIMED_LOOK_S = 5      # the sweeper looks this often for the next training or Campus move that ends (see sweeper)
LEASE_WARN_DAYS = 3
ONCE_KEEP_DAYS = 30
CHOICES = (1, 3, 5, 10, 20, 50, 0)
INBOX_KEEP = 200          # newest notifications kept per player for the phone to fetch
POLL_MAX_WAIT = 50        # seconds a poll may be held open
STORAGE_HIGH_DEFAULT = 75 # % of Central Storage used that sends storage_high
STORAGE_HIGH_CHOICES = tuple(range(50, 100, 5))


def default_on(kind) -> bool:
    return KINDS[kind][2] if len(KINDS[kind]) > 2 else True


def init_schema(conn) -> None:
    conn.executescript("""
        CREATE TABLE IF NOT EXISTS notif_kinds (
            hid      TEXT NOT NULL,
            kind     TEXT NOT NULL,
            enabled  INTEGER NOT NULL DEFAULT 1,
            max_day  INTEGER NOT NULL DEFAULT 0,
            threshold INTEGER,
            PRIMARY KEY (hid, kind)
        );
        CREATE TABLE IF NOT EXISTS notif_sent (
            hid   TEXT NOT NULL,
            kind  TEXT NOT NULL,
            day   TEXT NOT NULL,
            n     INTEGER NOT NULL DEFAULT 0,
            PRIMARY KEY (hid, kind, day)
        );
        CREATE TABLE IF NOT EXISTS notif_inbox (
            id    INTEGER PRIMARY KEY AUTOINCREMENT,
            hid   TEXT NOT NULL,
            kind  TEXT NOT NULL DEFAULT '',
            title TEXT NOT NULL,
            body  TEXT NOT NULL,
            tag   TEXT NOT NULL DEFAULT '',
            ts    TEXT NOT NULL
        );
        CREATE INDEX IF NOT EXISTS idx_notif_inbox ON notif_inbox(hid, id);
        CREATE TABLE IF NOT EXISTS notif_once (          -- what the sweep already sent
            key TEXT PRIMARY KEY,
            ts  TEXT NOT NULL
        );
        CREATE TABLE IF NOT EXISTS notif_storage_eta (   -- when a company's storage is looked at next (see storage_eta)
            hid  TEXT PRIMARY KEY,
            at   REAL,                                   -- unix time; NULL: nothing to wait for
            made REAL NOT NULL                           -- when this was worked out
        );
    """)
    if "threshold" not in {r[1] for r in conn.execute("PRAGMA table_info(notif_kinds)")}:
        conn.execute("ALTER TABLE notif_kinds ADD COLUMN threshold INTEGER")
    conn.commit()


def next_timed(conn, now):
    """The next moment (after `now`) at which something with a known time ends: a supervisor's training, a Campus
    move. None when nothing is under way. The sweeper sleeps until then (owner 2026-11-16: send it the moment it
    is true, not at the next round of a fixed interval)."""
    import gamedata as g
    from . import company as co
    times = []
    row = conn.execute("SELECT MIN(finish_at) FROM co_education WHERE finish_at>?", (now.isoformat(),)).fetchone()
    if row and row[0]:
        times.append(co.parse(row[0]))
    for r in conn.execute("SELECT started_at FROM co_moves"):
        arrives = co.parse(r["started_at"]) + datetime.timedelta(hours=g.MOVE_HOURS)
        if arrives > now:
            times.append(arrives)
    # a lease enters its last LEASE_WARN_DAYS days; and at midnight (UTC) the daily lease reminder is due again
    warn = datetime.timedelta(days=LEASE_WARN_DAYS)
    row = conn.execute("SELECT MIN(lease_until) FROM co_hexes WHERE op!='campus' AND lease_until>?",
                       ((now + warn).isoformat(),)).fetchone()
    if row and row[0]:
        times.append(co.parse(row[0]) - warn)
    if conn.execute("SELECT 1 FROM co_hexes WHERE op!='campus' AND lease_until>? LIMIT 1", (now.isoformat(),)).fetchone():
        times.append((now + datetime.timedelta(days=1)).replace(hour=0, minute=0, second=0, microsecond=0))
    # a storage that is about to reach its warning level or to be full (storage_eta)
    row = conn.execute("SELECT MIN(at) FROM notif_storage_eta WHERE at IS NOT NULL").fetchone()
    if row and row[0] is not None:
        times.append(max(now, EPOCH + datetime.timedelta(seconds=row[0])))
    return min(times) if times else None


EPOCH = datetime.datetime(1970, 1, 1)
ETA_MIN_S = 20          # a storage is not looked at again sooner than this
ETA_MAX_S = 900         # nor later than this while it is filling: what plants make can change as inputs run out
ETA_FRESH_S = 60        # a request of the company itself works the moment out again at most this often
LOOK_COLLECT_MAX_S = 6 * 3600   # a look that only calculates still does a real collection when the last one is older
# how late a storage may be looked at again, by how long its owner has not played (a look costs the database a write;
# owner 2026-11-17: an active player 15 minutes as before, then 1 hour, then 6 hours)
CAPS_BY_IDLE = ((86400, ETA_MAX_S), (7 * 86400, 3600), (None, 6 * 3600))
STATS = {"looked": 0, "collected": 0, "secs": 0.0, "since": 0.0}


def eta_cap(played_at, now) -> float:
    """Seconds the next look of a storage may be away, from when its owner last played (played_at, ISO text or None)."""
    from . import company as co
    seen = co.parse(played_at)
    idle = (now - seen).total_seconds() if seen else 0.0       # unknown counts as active: never later than before
    for limit, cap in CAPS_BY_IDLE:
        if limit is None or idle < limit:
            return cap
    return ETA_MAX_S


def unix(now) -> float:
    """Seconds since 1970 of a UTC time without a zone (what econ.utcnow gives)."""
    return (now - EPOCH).total_seconds()


def storage_level(conn, hid, level: int):
    """(units used, capacity, the company's warning level in %)."""
    import gamedata as g
    used = conn.execute("SELECT SUM(CASE item WHEN 'electricity' THEN qty / 1000.0 WHEN 'ta180m' THEN 0 ELSE qty END) "
                        "FROM co_stock WHERE hid=?", (hid,)).fetchone()[0] or 0.0
    row = conn.execute("SELECT threshold FROM notif_kinds WHERE hid=? AND kind='storage_high' AND threshold IS NOT NULL",
                       (hid,)).fetchone()
    return used, g.storage_capacity(level), (row[0] if row else STORAGE_HIGH_DEFAULT)


def storage_net_per_hour(conn, hid, row) -> float:
    """Storage units per hour the company gains right now: what its hexes deliver, plus what its plants make less
    what they take, each plant at the part of its rate it really runs at."""
    from . import company as co, production as pr
    net = sum(co.stock_units(item, q) for item, q in co.income_per_hour(conn, hid, row).items())
    plants = {r["key"]: r for r in conn.execute("SELECT * FROM co_plants WHERE hid=?", (hid,))}
    if plants:
        eff = co.output_factor(conn, hid, row, co.utcnow())
        for key, parts in pr.running_parts(conn, hid, row, plants, co.stock(conn, hid)).items():
            mix = pr.mix_of(key, plants[key])
            for i, part in parts.items():
                inputs, (out, qty), hours, kwh = pr.batch(key, i)
                taken = sum(co.stock_units(n, pr.units(n, q)) for n, q in inputs.items()) + (kwh or 0)
                one = co.stock_units(out, pr.units(out, qty)) - taken
                net += one * plants[key]["level"] / hours * eff / len(mix) * part
    return net


def storage_eta(conn, hid, row, now, used, cap, pct, force: bool = False) -> None:
    """Works out when this company's storage will reach its warning level or be full, from what it gains per hour,
    and keeps that moment: the sweeper then collects the company exactly then, also when nobody plays (owner
    2026-11-16: every notification the moment it is true; before, a storage only "filled" when its owner made a
    request, so the warning came when it was least needed)."""
    ts = unix(now)
    if not force:
        old = conn.execute("SELECT made FROM notif_storage_eta WHERE hid=?", (hid,)).fetchone()
        if old and ts - old[0] < ETA_FRESH_S:
            return
    left = [x - used for x in (cap * pct / 100, cap - 0.5) if x - used > 0]
    at = None
    if left:
        net = storage_net_per_hour(conn, hid, row)
        if net > 1e-9:
            at = ts + max(ETA_MIN_S, min(min(left) / net * 3600 + 1, eta_cap(row["played_at"], now)))
    conn.execute("INSERT INTO notif_storage_eta(hid, at, made) VALUES(?,?,?) ON CONFLICT(hid) DO UPDATE SET "
                 "at=excluded.at, made=excluded.made", (hid, at, ts))


def storage_look(conn, hid, now) -> bool:
    """The cheap look at a storage that is due: works out from what the company gains per hour where its storage
    stands now and when it reaches its level, WITHOUT collecting (no write to the stock). True: a real collection is
    needed (the level is reached, nothing is gained, or the last collection is too old). False: the next look is set."""
    from . import company as co
    row = co.state_row(conn, hid)
    last = co.parse(row["last_collect"]) if row else None
    if last is None or (now - last).total_seconds() > LOOK_COLLECT_MAX_S:
        return True
    used, cap, pct = storage_level(conn, hid, row["storage_level"])
    net = storage_net_per_hour(conn, hid, row)
    if net <= 1e-9:
        return True                                    # the collection also ends this company's look (no next moment)
    used += net * (now - last).total_seconds() / 3600
    today = now.strftime("%Y-%m-%d")
    pending = []
    for kind, x in (("high", cap * pct / 100), ("full", cap - 0.5)):
        if x > used:
            pending.append(x)
        elif not conn.execute("SELECT 1 FROM notif_once WHERE key=?", (f"{kind}:{hid}:{today}",)).fetchone():
            return True                                # a level is reached and not yet told today: collect, the notification goes
    if not pending:
        return True                                    # both reached and told: the collection ends this company's look
    secs = (min(pending) - used) / net * 3600 + 1
    at = unix(now) + max(ETA_MIN_S, min(secs, eta_cap(row["played_at"], now)))
    conn.execute("UPDATE notif_storage_eta SET at=?, made=? WHERE hid=?", (at, unix(now), hid))
    return False


def due(conn, now, timed_only: bool = False) -> list:
    """What the clock brought since the last sweep: (key, hid, kind, title, body). Only things of the
    last day count, so a server that was down doesn't send a backlog.
    timed_only: the things with a known moment (a training or a Campus move that ends, a lease that enters its
    last days), which the sweeper sends at that moment. Storage is sent the moment a collection fills it
    (on_collected); the round every SWEEP_S seconds remains as a safety net for all of them."""
    import gamedata as g
    from . import company as co
    nowi, day_ago = now.isoformat(), (now - datetime.timedelta(days=1)).isoformat()
    today = now.strftime("%Y-%m-%d")
    out = []
    for r in conn.execute("SELECT id, hid, to_step FROM co_education WHERE finish_at<=? AND finish_at>?", (nowi, day_ago)):
        name = g.EDUCATION.get(r["to_step"], ("education",))[0]
        out.append((f"edu:{r['id']}", r["hid"], "education_done", "notifSupervisorTrainedTitle",
                    "notifSupervisorTrainedBody", {"education_id": r["to_step"]}))
    for r in conn.execute("SELECT hid, started_at FROM co_moves"):
        arrived = co.parse(r["started_at"]) + datetime.timedelta(hours=g.MOVE_HOURS)
        if now - datetime.timedelta(days=1) < arrived <= now:
            out.append((f"move:{r['hid']}:{r['started_at']}", r["hid"], "campus_arrived", "notifCampusMovedTitle",
                        "notifCampusMovedBody", {}))
    soon = (now + datetime.timedelta(days=LEASE_WARN_DAYS)).isoformat()
    for hid, n in conn.execute("SELECT hid, COUNT(*) FROM co_hexes WHERE op!='campus' AND lease_until>? AND lease_until<=? "
                               "GROUP BY hid", (nowi, soon)):
        out.append((f"lease:{hid}:{today}", hid, "lease_ending", "notifLeasesEndingTitle",
                    "notifLeasesEndingBody", {"count": n}))
    if timed_only:
        return out
    levels = dict(conn.execute("SELECT hid, storage_level FROM co_state"))
    high = dict(conn.execute("SELECT hid, threshold FROM notif_kinds WHERE kind='storage_high' AND threshold IS NOT NULL"))
    for hid, used in conn.execute("SELECT hid, SUM(CASE item WHEN 'electricity' THEN qty / 1000.0 WHEN 'ta180m' THEN 0 "
                                  "ELSE qty END) FROM co_stock GROUP BY hid"):
        if hid not in levels:
            continue
        cap = g.storage_capacity(levels[hid])
        if used >= cap - 0.5:
            out.append((f"full:{hid}:{today}", hid, "storage_full", "notifStorageFullTitle",
                        "notifStorageFullBody", {}))
        elif used >= cap * high.get(hid, STORAGE_HIGH_DEFAULT) / 100:
            out.append((f"high:{hid}:{today}", hid, "storage_high", "notifStorageHighTitle",
                        "notifStorageHighBody", {"percent": int(used * 100 / cap)}))
    return out


def install(api) -> None:
    h = api.h
    with h.get_db() as conn:
        init_schema(conn)

    def prefs(conn, hid) -> dict:
        got = {r[0]: (bool(r[1]), int(r[2])) for r in conn.execute(
            "SELECT kind, enabled, max_day FROM notif_kinds WHERE hid=?", (hid,))}
        return {k: got.get(k, (default_on(k), v[1])) for k, v in KINDS.items()}

    latest = {}          # hid -> newest inbox id; held polls wake up when it grows
    fcm_push = h.push

    def _fcm(hid, title, body) -> None:
        try:
            with h.get_db() as c:
                fcm_push(c, hid, title, body)
        except Exception:
            pass

    def _store(conn, hid, kind, title, body, tag) -> None:
        """Into the inbox the phone polls (inside the caller's transaction)."""
        cur = conn.execute("INSERT INTO notif_inbox(hid, kind, title, body, tag, ts) VALUES(?,?,?,?,?,?)",
                           (hid, kind or "", title, body, tag or "", econ.utcnow_iso()))
        conn.execute("DELETE FROM notif_inbox WHERE hid=? AND id <= ?", (hid, cur.lastrowid - INBOX_KEEP))
        return cur.lastrowid

    def _stored(new_id, hid, title, body) -> None:
        latest[hid] = max(latest.get(hid, 0), new_id)
        threading.Thread(target=_fcm, args=(hid, title, body), daemon=True).start()   # slow network

    def _push_thread(hid, kind, title, body, tag) -> None:
        try:
            with h.get_db() as c:
                with econ.tx(c):
                    new_id = _store(c, hid, kind, title, body, tag)
            _stored(new_id, hid, title, body)
        except Exception:
            pass

    def push(conn, hid, title, body, kind="", tag="") -> None:
        """Deliver straight away, without settings (older callers). Stored on its own thread, so a
        caller still inside a write transaction never waits on itself."""
        threading.Thread(target=_push_thread, args=(hid, kind, title, body, tag), daemon=True).start()

    h.push = push

    def _deliver(conn, hid, kind, title, body, tag) -> None:
        """Settings, daily maximum and the inbox, in one short transaction on `conn`."""
        g = conn.execute("SELECT enabled FROM notif_prefs WHERE hid=?", (hid,)).fetchone()
        if g is not None and not g[0]:
            return                                  # all notifications off
        on, cap = prefs(conn, hid)[kind]
        if not on:
            return
        day = econ.utcnow().strftime("%Y-%m-%d")
        with econ.tx(conn):
            n = conn.execute("SELECT n FROM notif_sent WHERE hid=? AND kind=? AND day=?",
                             (hid, kind, day)).fetchone()
            if cap and n and n[0] >= cap:
                return
            conn.execute("INSERT INTO notif_sent(hid, kind, day, n) VALUES(?,?,?,1) ON CONFLICT(hid, kind, day) "
                         "DO UPDATE SET n=n+1", (hid, kind, day))
            new_id = _store(conn, hid, kind, title, body, tag)
        _stored(new_id, hid, title, body)

    def _send(hid, kind, title, body, tag="") -> None:
        try:
            with h.get_db() as conn:
                _deliver(conn, hid, kind, title, body, tag)
        except Exception:
            pass

    def notify(hid, kind, title, body, tag="", conn=None) -> None:
        """A push of `kind` for `hid` (respects the player's settings and daily maximum). `tag`
        groups them on the phone (one notification per conversation). With `conn` (a request whose
        own transaction is finished) it is written right there, with no second writer racing the
        next request; without it, on a background thread."""
        if kind not in KINDS or not hid:
            return
        if conn is not None:
            try:
                _deliver(conn, hid, kind, title, body, tag)
            except econ.GameError:
                raise
            except Exception:
                pass
            return
        threading.Thread(target=_send, args=(hid, kind, title, body, tag), daemon=True).start()

    h.notify = notify

    def game_sweep(conn, now=None, timed_only: bool = False) -> int:
        """Send what the clock brought (each once). Returns how many were new."""
        now = now or econ.utcnow()
        sent = 0
        for key, hid, kind, tkey, bkey, params in due(conn, now, timed_only):
            with econ.tx(conn):
                if conn.execute("INSERT OR IGNORE INTO notif_once(key, ts) VALUES(?,?)", (key, now.isoformat())).rowcount != 1:
                    continue
            lang = notify_text.lang_of(conn, hid)
            notify(hid, kind, notify_text.render(lang, tkey), notify_text.render(lang, bkey, **params), tag=kind, conn=conn)
            sent += 1
        if timed_only:
            return sent
        with econ.tx(conn):
            conn.execute("DELETE FROM notif_once WHERE ts < ?",
                         ((now - datetime.timedelta(days=ONCE_KEEP_DAYS)).isoformat(),))
        return sent

    h.game_sweep = game_sweep

    forced = threading.local()

    def on_collected(conn, hid, row, now) -> None:
        """Right after a collection changed a company's storage (inside that request's transaction): the storage
        notification is sent at once when it applies (each once a day, like the round does), and the moment
        of the next look is worked out."""
        used, cap, pct = storage_level(conn, hid, row["storage_level"])
        today = now.strftime("%Y-%m-%d")
        what = None
        if used >= cap - 0.5:
            what = (f"full:{hid}:{today}", "storage_full", "notifStorageFullTitle", "notifStorageFullBody", {})
        elif used >= cap * pct / 100:
            what = (f"high:{hid}:{today}", "storage_high", "notifStorageHighTitle", "notifStorageHighBody",
                    {"percent": int(used * 100 / cap)})
        if what and conn.execute("INSERT OR IGNORE INTO notif_once(key, ts) VALUES(?,?)",
                                 (what[0], now.isoformat())).rowcount == 1:
            lang = notify_text.lang_of(conn, hid)
            # on its own thread and connection: it waits until this request has committed
            notify(hid, what[1], notify_text.render(lang, what[2]), notify_text.render(lang, what[3], **what[4]),
                   tag=what[1])
        storage_eta(conn, hid, row, now, used, cap, pct, force=getattr(forced, "on", False))

    from . import company as _company
    _company.COLLECTED_HOOKS.append(on_collected)

    def storage_sweep(conn, now=None) -> int:
        """Collects the companies whose storage is due for a look (storage_eta), also when nobody plays: the
        collection adds what was made, and on_collected sends the notification if the level is reached and works
        out the next moment. Returns how many companies were looked at."""
        ts = unix(now or econ.utcnow())
        # a company that has never been looked at (it has not played since this exists) is looked at now
        with econ.tx(conn):
            conn.execute("INSERT OR IGNORE INTO notif_storage_eta(hid, at, made) SELECT hid, ?, ? FROM co_state", (ts, ts))
        hids = [r[0] for r in conn.execute("SELECT hid FROM notif_storage_eta WHERE at IS NOT NULL AND at<=? "
                                           "ORDER BY at LIMIT 200", (ts,))]
        t0 = time.monotonic()
        for hid in hids:
            STATS["looked"] += 1
            try:
                with econ.tx(conn):
                    cheap = not storage_look(conn, hid, econ.utcnow())
            except Exception:
                cheap = False
            if cheap:
                continue                                       # next look set, nothing collected
            STATS["collected"] += 1
            forced.on = True
            try:
                with econ.tx(conn):
                    _company.collect(conn, hid, played=False)
            except Exception:
                with econ.tx(conn):
                    conn.execute("UPDATE notif_storage_eta SET at=NULL WHERE hid=?", (hid,))
            finally:
                forced.on = False
            # nothing was collected (the company was collected a moment ago): look again a little later
            with econ.tx(conn):
                conn.execute("UPDATE notif_storage_eta SET at=? WHERE hid=? AND at IS NOT NULL AND at<=?",
                             (ts + ETA_MIN_S, hid, ts))
        STATS["secs"] += time.monotonic() - t0
        return len(hids)

    h.storage_sweep = storage_sweep

    def sweeper() -> None:
        """Owner 2026-11-16: a notification goes out the moment it is true, one at a time, not all together at the
        next round. The sweeper sleeps until the next known moment (next_timed: a training or a Campus move ends, a
        lease enters its last days, a storage is due to reach its level) and looks again every TIMED_LOOK_S seconds,
        since a new, nearer one may have come up. A storage that fills during its owner's own request is sent
        from that request (on_collected). The full round every SWEEP_S seconds is the safety net; quests every
        5 minutes."""
        turn = 0
        full_at = time.monotonic() + SWEEP_S
        while True:
            wait = min(TIMED_LOOK_S, max(0.0, full_at - time.monotonic()))
            try:
                with h.get_db() as conn:
                    nxt = next_timed(conn, econ.utcnow())
                if nxt is not None:
                    wait = min(wait, max(0.0, (nxt - econ.utcnow()).total_seconds()) + 0.2)
            except Exception:
                pass
            time.sleep(max(0.2, wait))
            full = time.monotonic() >= full_at
            try:
                with h.get_db() as conn:
                    storage_sweep(conn)            # storages that are due: collected, and notified if reached
            except Exception:
                pass
            if time.monotonic() - STATS["since"] >= 3600:      # once an hour: what the storage looks cost (to see when to scale)
                if STATS["since"]:
                    print(f"storage looks in the last hour: {STATS['looked']} looked at, {STATS['collected']} collected, "
                          f"{STATS['secs']:.1f} s in the database", flush=True)
                STATS.update(looked=0, collected=0, secs=0.0, since=time.monotonic())
            try:
                with h.get_db() as conn:
                    sent = game_sweep(conn, timed_only=not full)
            except Exception:
                sent = 0
            if not full and not sent:
                continue
            try:                                   # after the sweep above: it tells the owner about the arrival
                from . import company
                with h.get_db() as conn:
                    company.finish_due_moves(conn)
            except Exception:
                pass
            if not full:
                continue
            full_at = time.monotonic() + SWEEP_S
            turn += 1
            if turn % 10:
                continue                           # the quests are dealt every 5 minutes, as before
            try:
                with h.get_db() as conn:
                    quests.deal_all(conn)
            except Exception:
                pass

    if os.environ.get("WORLD_EVENTS_THREAD", "1") == "1":
        import procs
        procs.as_leader(sweeper, "notify-sweep")       # one process sends them, or players get each twice
    h.notify_enabled_for = lambda conn, kind: [r[0] for r in conn.execute(
        "SELECT hid FROM notif_kinds WHERE kind=? AND enabled=1", (kind,))]

    @api.app.post("/api/v1/notify/poll")
    async def poll(request: Request):
        """The phone's notification worker: notifications after `after` (-1 = just tell me where
        the inbox is now). With `wait` the request is held up to 50 s until one arrives. JSON."""
        _, form = await h.read_form(request)
        hid = h.hid_from_sid(form.get("sid", ""))
        if not hid:
            return JSONResponse({"err": 1, "code": "auth"})
        try:
            after = int(form.get("after", -1))
            wait = max(0, min(POLL_MAX_WAIT, int(form.get("wait", 0))))
        except (TypeError, ValueError):
            return JSONResponse({"err": 1, "code": "bad_input"})

        def fetch():
            with h.get_db() as c:
                if after < 0:
                    return [], c.execute("SELECT COALESCE(MAX(id),0) FROM notif_inbox WHERE hid=?", (hid,)).fetchone()[0]
                rows = c.execute("SELECT id, kind, title, body, tag, ts FROM notif_inbox WHERE hid=? AND id>? "
                                 "ORDER BY id LIMIT 20", (hid, after)).fetchall()
                return rows, (rows[-1][0] if rows else after)

        rows, nxt = await run_in_threadpool(fetch)
        deadline = time.monotonic() + wait
        while not rows and after >= 0 and time.monotonic() < deadline:
            await asyncio.sleep(1)
            if latest.get(hid, 0) > after:
                rows, nxt = await run_in_threadpool(fetch)
        # androidText: this company has an Android phone whose app leaves showing to Android, and the pushes carry
        # their text: that app then does not show the fetched copy while it is in the background (no doubles)
        def android_text():
            if not h.android_push_text():
                return False
            with h.get_db() as c:
                return c.execute("SELECT 1 FROM fcm_tokens WHERE hid=? AND platform='android' AND text=1 LIMIT 1",
                                 (hid,)).fetchone() is not None

        return JSONResponse({"err": 0, "next": nxt, "iosText": h.ios_push_text(),
                             "androidText": await run_in_threadpool(android_text), "items": [
            {"id": r[0], "kind": r[1], "title": r[2], "body": r[3], "tag": r[4], "ts": r[5]} for r in rows]})

    @api.endpoint("/api/v1/notify/prefs")
    def get_prefs(conn, hid, form):
        p = prefs(conn, hid)
        row = conn.execute("SELECT threshold FROM notif_kinds WHERE hid=? AND kind='storage_high'", (hid,)).fetchone()
        return {"err": 0, "choices": list(CHOICES), "thresholds": list(STORAGE_HIGH_CHOICES),
                "storageHigh": row[0] if row and row[0] else STORAGE_HIGH_DEFAULT,
                "kinds": [{"kind": k, "label": KINDS[k][0], "enabled": p[k][0], "maxPerDay": p[k][1],
                           "default": KINDS[k][1]} for k in KINDS]}

    @api.endpoint("/api/v1/notify/set")
    def set_pref(conn, hid, form):
        kind = (form.get("kind") or "").strip()
        if kind not in KINDS:
            raise econ.GameError("bad_input", "Unknown notification", key="unknown_notification")
        enabled = 1 if form.get("enabled", "1") in ("1", "true") else 0
        mx = int_arg(form, "maxPerDay", KINDS[kind][1], 0, 1000)
        if mx not in CHOICES:
            raise econ.GameError("bad_input", "Choose one of the offered limits", key="choose_one_of_the_offered_limits")
        with econ.tx(conn):
            conn.execute("INSERT INTO notif_kinds(hid, kind, enabled, max_day) VALUES(?,?,?,?) ON CONFLICT(hid, kind) "
                         "DO UPDATE SET enabled=excluded.enabled, max_day=excluded.max_day", (hid, kind, enabled, mx))
        return get_prefs(conn, hid, form)

    @api.endpoint("/api/v1/notify/storage_high")
    def set_storage_high(conn, hid, form):
        """How full Central Storage has to be for storage_high (% of the total)."""
        pct = int_arg(form, "percent", STORAGE_HIGH_DEFAULT, 0, 100)
        if pct not in STORAGE_HIGH_CHOICES:
            raise econ.GameError("bad_input", "Choose one of the offered levels", key="choose_one_of_the_offered_levels")
        on, mx = prefs(conn, hid)["storage_high"]
        with econ.tx(conn):
            conn.execute("INSERT INTO notif_kinds(hid, kind, enabled, max_day, threshold) VALUES(?,?,?,?,?) "
                         "ON CONFLICT(hid, kind) DO UPDATE SET threshold=excluded.threshold",
                         (hid, "storage_high", int(on), mx, pct))
        return get_prefs(conn, hid, form)
