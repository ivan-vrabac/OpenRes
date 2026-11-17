"""Notifications of things that happen on the clock: education, leases, a Campus move, full storage
(systems/notify.py game_sweep). Each is sent once, and each respects the player's settings."""
import datetime

import econ
import gamedata as g
import main
from helpers import call, client, new_player


def _inbox(hid):
    with main.get_db() as conn:
        return [r[0] for r in conn.execute("SELECT kind FROM notif_inbox WHERE hid=? ORDER BY id", (hid,))]


def _sweep():
    with main.get_db() as conn:
        return main.SYSTEM_HELPERS.game_sweep(conn)


def test_clock_notifications_are_sent_once():
    hid, sid, _ = new_player("nsw")
    call("/api/v3/state", sid)
    now = econ.utcnow()
    with main.get_db() as conn:
        conn.execute("UPDATE co_state SET campus_level=1 WHERE hid=?", (hid,))
        conn.execute("INSERT INTO co_education(hid, sup_id, to_step, finish_at) VALUES(?,?,?,?)",
                     (hid, 1, 1, (now - datetime.timedelta(minutes=5)).isoformat()))
        conn.execute("INSERT INTO co_hexes(hid, lat, lng, op, item, quality, built_at, lease_until) VALUES(?,?,?,?,?,?,?,?)",
                     (hid, 33.0, 33.0, "logging_camp", "wood", 80, now.isoformat(),
                      (now + datetime.timedelta(days=2)).isoformat()))
        conn.execute("INSERT INTO co_moves(hid, lat, lng, started_at) VALUES(?,?,?,?)",
                     (hid, 33.1, 33.1, (now - datetime.timedelta(hours=g.MOVE_HOURS, minutes=5)).isoformat()))
        conn.execute("INSERT INTO co_stock(hid, item, qty) VALUES(?,?,?) ON CONFLICT(hid, item) DO UPDATE SET qty=excluded.qty",
                     (hid, "wood", g.storage_capacity(1)))
        conn.commit()
    _sweep()
    assert sorted(_inbox(hid)) == ["campus_arrived", "education_done", "lease_ending", "storage_full"]
    _sweep()
    assert len(_inbox(hid)) == 4                       # never twice


def test_switched_off_kind_is_not_sent():
    hid, sid, _ = new_player("nsw2")
    call("/api/v3/state", sid)
    assert call("/api/v1/notify/set", sid, kind="storage_full", enabled=0, maxPerDay=3)["err"] == 0
    with main.get_db() as conn:
        conn.execute("INSERT INTO co_stock(hid, item, qty) VALUES(?,?,?) ON CONFLICT(hid, item) DO UPDATE SET qty=excluded.qty",
                     (hid, "clay", g.storage_capacity(1)))
        conn.commit()
    _sweep()
    assert "storage_full" not in _inbox(hid)
    kinds = {k["kind"] for k in call("/api/v1/notify/prefs", sid)["kinds"]}
    assert kinds >= {"order_filled", "education_done", "lease_ending", "campus_arrived", "storage_full"}


def _fill(hid, share):
    with main.get_db() as conn:
        conn.execute("INSERT INTO co_stock(hid, item, qty) VALUES(?,?,?) ON CONFLICT(hid, item) DO UPDATE SET qty=excluded.qty",
                     (hid, "clay", g.storage_capacity(1) * share))
        conn.commit()


def test_storage_high_follows_the_players_threshold():
    hid, sid, _ = new_player("nsw3")
    call("/api/v3/state", sid)
    prefs = call("/api/v1/notify/prefs", sid)
    assert prefs["storageHigh"] == 75 and 90 in prefs["thresholds"]
    _fill(hid, 0.70)
    _sweep()
    assert "storage_high" not in _inbox(hid)           # below the default 75 %
    assert call("/api/v1/notify/storage_high", sid, percent=60)["storageHigh"] == 60
    _sweep()
    assert _inbox(hid).count("storage_high") == 1
    _sweep()
    assert _inbox(hid).count("storage_high") == 1      # once a day
    assert call("/api/v1/notify/storage_high", sid, percent=61)["err"] == 1


def test_a_full_storage_sends_only_the_full_notice():
    hid, sid, _ = new_player("nsw4")
    call("/api/v3/state", sid)
    _fill(hid, 1)
    _sweep()
    assert "storage_full" in _inbox(hid) and "storage_high" not in _inbox(hid)


def test_changing_the_limit_keeps_the_threshold():
    hid, sid, _ = new_player("nsw5")
    call("/api/v3/state", sid)
    call("/api/v1/notify/storage_high", sid, percent=90)
    assert call("/api/v1/notify/set", sid, kind="storage_high", enabled=1, maxPerDay=5)["storageHigh"] == 90


def test_a_push_carries_no_text():
    msg = main.fcm_message("tok")["message"]
    assert msg["data"] == {"poll": "1"} and msg["token"] == "tok" and "notification" not in msg
    assert msg["android"]["priority"] == "HIGH"


def test_every_new_notification_wakes_the_phone_and_a_dead_token_is_dropped(monkeypatch):
    hid, sid, _ = new_player("nsw6")
    sent = []
    monkeypatch.setattr(main, "_send_fcm", lambda t, platform="android", title="", body="": sent.append(t) or ("gone" if t == "old" else "ok"))
    with main.get_db() as conn:
        for t in ("old", "new"):
            conn.execute("INSERT INTO fcm_tokens(hid, token, platform, updated_at) VALUES(?,?,?,?)",
                         (hid, t, "android", econ.utcnow_iso()))
        conn.commit()
        main._push_to_player(conn, hid, "t", "b")
        left = [r[0] for r in conn.execute("SELECT token FROM fcm_tokens WHERE hid=?", (hid,))]
    assert sorted(sent) == ["new", "old"] and left == ["new"]


def test_an_iphone_gets_a_visible_generic_alert_and_no_game_text(monkeypatch):
    ios = main.fcm_message("tok", "ios")["message"]
    assert ios["data"] == {"poll": "1"}
    assert ios["apns"]["payload"]["aps"]["alert"] == {"title": "OpenRes", "body": "You have a new notification"}
    assert ios["apns"]["payload"]["aps"]["content-available"] == 1     # wakes the app to fetch the real text
    # the switch (owner decision): the push carries the notification's own words
    monkeypatch.setenv("IOS_PUSH_TEXT", "on")
    real = main.fcm_message("tok", "ios", "Education finished", "Your course is done")["message"]
    assert real["apns"]["payload"]["aps"]["alert"] == {"title": "Education finished", "body": "Your course is done"}
    assert "apns" not in main.fcm_message("tok", "android", "t", "b")["message"]
    monkeypatch.delenv("IOS_PUSH_TEXT")
    assert main.fcm_message("tok", "ios", "t", "b")["message"]["apns"]["payload"]["aps"]["alert"]["body"] == "You have a new notification"
    assert "apns" not in main.fcm_message("tok")["message"]


def test_only_real_push_tokens_are_kept():
    """Builds 0.7.5 and 0.7.6 send diagnostic lines to the token endpoint (platform '...-diag'): dropped."""
    hid, sid, _ = new_player("nsw9")
    client.post("/api/game/push/register", data={"sid": sid, "token": "diag|x|app start", "platform": "ios-diag"})
    client.post("/api/game/push/register", data={"sid": sid, "token": "real-token", "platform": "ios"})
    with main.get_db() as conn:
        rows = [tuple(r) for r in conn.execute("SELECT token, platform FROM fcm_tokens WHERE hid=?", (hid,))]
    assert rows == [("real-token", "ios")]


def test_an_android_phone_that_can_take_it_gets_the_text_in_the_push(monkeypatch):
    """owner 2026-11-16: on Android a notification only came while the app was open. With ANDROID_PUSH_TEXT on, a
    phone whose app registered with text=1 gets the title and text in the push, so Android shows it by itself;
    its inbox answer says so (the app then does not show the copy again). Older apps keep the plain wake-up."""
    hid, sid, _ = new_player("nsw10")
    client.post("/api/game/push/register", data={"sid": sid, "token": "old-app", "platform": "android"})
    client.post("/api/game/push/register", data={"sid": sid, "token": "new-app", "platform": "android", "text": "1"})
    client.post("/api/game/push/register", data={"sid": sid, "token": "iphone", "platform": "ios", "text": "1"})
    with main.get_db() as conn:
        assert dict(conn.execute("SELECT token, text FROM fcm_tokens WHERE hid=?", (hid,)).fetchall()) == {
            "old-app": 0, "new-app": 1, "iphone": 0}
    poll = lambda: client.post("/api/v1/notify/poll", data={"sid": sid, "after": "-1"}).json()
    # switch off: nobody gets the text, whatever the app said
    assert "notification" not in main.fcm_message("t", "android", "Title", "Body", True)["message"]["android"]
    assert poll()["androidText"] is False
    monkeypatch.setenv("ANDROID_PUSH_TEXT", "on")
    note = main.fcm_message("t", "android", "Title", "Body", True)["message"]["android"]
    assert note["priority"] == "HIGH" and note["notification"]["title"] == "Title" and note["notification"]["body"] == "Body"
    assert note["notification"]["channel_id"] == "openres_alerts"
    assert "notification" not in main.fcm_message("t", "android", "Title", "Body")["message"]["android"]     # an older app
    assert main.fcm_message("t", "android", "Title", "Body", True)["message"]["data"] == {"poll": "1"}
    assert poll()["androidText"] is True
    # each phone gets what its app can take
    sent = {}
    monkeypatch.setattr(main, "_send_fcm", lambda t, platform="android", title="", body="", text=False:
                        sent.__setitem__(t, text) or "ok")
    with main.get_db() as conn:
        main._push_to_player(conn, hid, "Title", "Body")
    assert sent == {"old-app": False, "new-app": True, "iphone": False}
    # the app is downgraded or signs in again without saying it: back to the plain wake-up
    client.post("/api/game/push/register", data={"sid": sid, "token": "new-app", "platform": "android"})
    assert poll()["androidText"] is False


def test_a_training_that_ends_is_sent_the_moment_it_ends_without_the_rest():
    """owner 2026-11-16: no waiting for the next round. The sweeper knows when the next training or Campus move
    ends (next_timed) and then sends just those (timed_only); leases and storage keep their own round."""
    from systems import notify
    hid, sid, _ = new_player("nsw11")
    call("/api/v3/state", sid)
    now = econ.utcnow()
    ends = now + datetime.timedelta(seconds=40)
    with main.get_db() as conn:
        conn.execute("DELETE FROM co_education")
        conn.execute("DELETE FROM co_moves")
        conn.execute("UPDATE co_state SET campus_level=1 WHERE hid=?", (hid,))
        conn.execute("INSERT INTO co_education(hid, sup_id, to_step, finish_at) VALUES(?,?,?,?)",
                     (hid, 1, 1, ends.isoformat()))
        conn.execute("INSERT INTO co_education(hid, sup_id, to_step, finish_at) VALUES(?,?,?,?)",
                     (hid, 2, 1, (now + datetime.timedelta(hours=3)).isoformat()))
        moved = now - datetime.timedelta(hours=g.MOVE_HOURS) + datetime.timedelta(minutes=10)
        conn.execute("INSERT INTO co_moves(hid, lat, lng, started_at) VALUES(?,?,?,?)", (hid, 33.1, 33.1, moved.isoformat()))
        conn.execute("INSERT INTO co_stock(hid, item, qty) VALUES(?,?,?) ON CONFLICT(hid, item) DO UPDATE SET qty=excluded.qty",
                     (hid, "wood", g.storage_capacity(1)))             # storage full: not a timed thing
        conn.commit()
        # the sweeper wakes no later than the nearest end (earlier only for another known moment: a lease, a storage)
        assert notify.next_timed(conn, now) <= ends + datetime.timedelta(seconds=1)
        conn.execute("UPDATE notif_storage_eta SET at=NULL")           # (other tests' storages are not this test's)
        sweep = main.SYSTEM_HELPERS.game_sweep
        assert sweep(conn, now, timed_only=True) == 0 and _inbox(hid) == []       # not yet
        after = ends + datetime.timedelta(seconds=1)
        assert sweep(conn, after, timed_only=True) == 1
        assert _inbox(hid) == ["education_done"]                       # only that one, storage was not looked at
        assert sweep(conn, after, timed_only=True) == 0                # and only once
        nxt = notify.next_timed(conn, after)                           # now the Campus move, in 10 minutes, at the latest
        assert after < nxt <= moved + datetime.timedelta(hours=g.MOVE_HOURS, seconds=1)
        sweep(conn, after)                                             # the full round brings the rest
    assert sorted(_inbox(hid)) == ["education_done", "storage_full"]


def _wait_inbox(hid, kind, seconds=5.0):
    """The notification is stored on its own thread, a moment after the request: wait for it."""
    import time
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        if kind in _inbox(hid):
            return True
        time.sleep(0.05)
    return False


def _wood_company(prefix, at):
    """A company with one wood hex (so its storage gains something every hour)."""
    from test_company import find, setup_hq
    spot = find("wood", near=at)
    hid, sid = setup_hq(prefix, at=(spot[0] + 0.01, spot[1]))
    r = call("/api/v3/hex/build", sid, lat=spot[0], lng=spot[1], plat=spot[0], plng=spot[1], op="logging_camp", item="wood")
    assert r["err"] == 0, r
    return hid, sid


def test_a_storage_that_fills_is_notified_from_that_very_request_and_once():
    """owner 2026-11-16: ALL notifications the moment they are true. A collection that fills the storage sends the
    notification itself; nothing waits for the sweeper's round."""
    from test_company import age, put
    hid, sid = _wood_company("nsw12", (45.47, 16.31))
    cap = g.storage_capacity(1)
    put(hid, "clay", cap * 0.5)
    age(hid, 0.01)
    call("/api/v3/state", sid)
    assert _inbox(hid) == []                                          # half full: nothing
    put(hid, "clay", cap * 0.80)                                      # over the warning level (75 %)
    age(hid, 0.01)
    call("/api/v3/state", sid)                                        # the request that collects
    assert _wait_inbox(hid, "storage_high")
    put(hid, "clay", cap)
    age(hid, 0.01)
    call("/api/v3/state", sid)
    assert _wait_inbox(hid, "storage_full")
    age(hid, 0.01)
    call("/api/v3/state", sid)
    _sweep()
    assert sorted(_inbox(hid)) == ["storage_full", "storage_high"]    # each once: not again, and not by the round


def test_a_storage_that_fills_while_nobody_plays_is_collected_and_notified_at_that_moment():
    """Before, storage only changed when its owner made a request, so "storage full" never came while away. Now each
    collection works out when the level will be reached, and the sweeper collects the company at that moment."""
    from systems import notify
    from test_company import age, put
    hid, sid = _wood_company("nsw13", (45.49, 16.33))
    cap = g.storage_capacity(1)
    put(hid, "clay", cap * 0.70)
    age(hid, 0.01)
    call("/api/v3/state", sid)                                        # the owner's last request
    now = econ.utcnow()
    with main.get_db() as conn:
        at, made = conn.execute("SELECT at, made FROM notif_storage_eta WHERE hid=?", (hid,)).fetchone()
        assert at is not None and notify.ETA_MIN_S <= at - made <= notify.ETA_MAX_S + 1     # a moment ahead
        assert notify.next_timed(conn, now) <= notify.EPOCH + datetime.timedelta(seconds=at + 1)   # the sweeper wakes for it
        assert main.SYSTEM_HELPERS.storage_sweep(conn, now) == 0 or _inbox(hid) == []       # not due yet: nothing
    assert _inbox(hid) == []
    # ...time passes with nobody playing: the storage is now over its warning level
    put(hid, "clay", cap * 0.80)
    age(hid, 1)
    with main.get_db() as conn:
        conn.execute("UPDATE notif_storage_eta SET at=? WHERE hid=?", (notify.unix(now) - 1, hid))
        conn.commit()
        assert main.SYSTEM_HELPERS.storage_sweep(conn) >= 1           # the sweeper collects it, no request from the owner
    assert _wait_inbox(hid, "storage_high")
    with main.get_db() as conn:
        at2 = conn.execute("SELECT at FROM notif_storage_eta WHERE hid=?", (hid,)).fetchone()[0]
        assert at2 is not None and at2 > notify.unix(econ.utcnow())    # next look: when it will be full
    # full: notified, and then there is nothing left to wait for
    put(hid, "clay", cap)
    age(hid, 1)
    with main.get_db() as conn:
        conn.execute("UPDATE notif_storage_eta SET at=? WHERE hid=?", (notify.unix(econ.utcnow()) - 1, hid))
        conn.commit()
        main.SYSTEM_HELPERS.storage_sweep(conn)
        assert conn.execute("SELECT at FROM notif_storage_eta WHERE hid=?", (hid,)).fetchone()[0] is None
    assert _wait_inbox(hid, "storage_full")


def test_a_lease_that_enters_its_last_days_is_notified_at_that_moment():
    from systems import notify
    hid, sid, _ = new_player("nsw14")
    call("/api/v3/state", sid)
    now = econ.utcnow()
    enters = now + datetime.timedelta(seconds=90)                     # 90 seconds from now it has 3 days left
    with main.get_db() as conn:
        conn.execute("INSERT INTO co_hexes(hid, lat, lng, op, item, quality, built_at, lease_until) VALUES(?,?,?,?,?,?,?,?)",
                     (hid, 34.0, 34.0, "logging_camp", "wood", 80, now.isoformat(),
                      (enters + datetime.timedelta(days=notify.LEASE_WARN_DAYS)).isoformat()))
        conn.commit()
        assert notify.next_timed(conn, now) <= enters + datetime.timedelta(seconds=1)    # the sweeper wakes for it
        sweep = main.SYSTEM_HELPERS.game_sweep
        sweep(conn, now, timed_only=True)
        assert "lease_ending" not in _inbox(hid)                      # not yet
        sweep(conn, enters + datetime.timedelta(seconds=1), timed_only=True)
    assert _inbox(hid) == ["lease_ending"]


def test_the_cap_of_a_look_grows_with_the_time_the_owner_did_not_play():
    from systems import notify
    now = econ.utcnow()
    ago = lambda s: (now - datetime.timedelta(seconds=s)).isoformat()
    assert notify.eta_cap(None, now) == notify.ETA_MAX_S                      # unknown counts as active
    assert notify.eta_cap(ago(3600), now) == notify.ETA_MAX_S                 # played an hour ago
    assert notify.eta_cap(ago(3 * 86400), now) == 3600                        # 3 days
    assert notify.eta_cap(ago(30 * 86400), now) == 6 * 3600                   # 30 days


def test_a_look_does_not_collect_and_only_the_owners_own_request_sets_played_at():
    from systems import notify
    from systems import company as co
    from test_company import age, put
    hid, sid = _wood_company("nsw20", (45.50, 16.34))
    cap = g.storage_capacity(1)
    put(hid, "clay", cap * 0.10)                                              # far from any level
    age(hid, 0.01)
    call("/api/v3/state", sid)                                                # the owner's own request
    with main.get_db() as conn:
        played = conn.execute("SELECT played_at FROM co_state WHERE hid=?", (hid,)).fetchone()[0]
        assert played is not None
        conn.execute("UPDATE co_state SET played_at=? WHERE hid=?", ("2026-01-01T00:00:00", hid))
        conn.execute("UPDATE notif_storage_eta SET at=? WHERE hid=?", (notify.unix(econ.utcnow()) - 1, hid))
        conn.commit()
        last = conn.execute("SELECT last_collect FROM co_state WHERE hid=?", (hid,)).fetchone()[0]
        stock = conn.execute("SELECT SUM(qty) FROM co_stock WHERE hid=?", (hid,)).fetchone()[0]
        assert main.SYSTEM_HELPERS.storage_sweep(conn) >= 1                   # due: looked at
        # the cheap look changed nothing in the stock or the last collection, and set a later moment
        assert conn.execute("SELECT last_collect FROM co_state WHERE hid=?", (hid,)).fetchone()[0] == last
        assert conn.execute("SELECT SUM(qty) FROM co_stock WHERE hid=?", (hid,)).fetchone()[0] == stock
        at = conn.execute("SELECT at FROM notif_storage_eta WHERE hid=?", (hid,)).fetchone()[0]
        assert at > notify.unix(econ.utcnow())
        assert conn.execute("SELECT played_at FROM co_state WHERE hid=?", (hid,)).fetchone()[0] == "2026-01-01T00:00:00"
        # a collection by the sweeper or a trade (played=False) leaves played_at alone, the owner's own one sets it
        age(hid, 1)
        with econ.tx(conn):
            co.collect(conn, hid, played=False)
        assert conn.execute("SELECT played_at FROM co_state WHERE hid=?", (hid,)).fetchone()[0] == "2026-01-01T00:00:00"
        age(hid, 1)
    call("/api/v3/state", sid)
    with main.get_db() as conn:
        assert conn.execute("SELECT played_at FROM co_state WHERE hid=?", (hid,)).fetchone()[0] > "2026-11"


def test_a_pure_read_does_not_collect_a_company_that_was_collected_a_moment_ago():
    """Load test 2026-11-17: nearly every request was a write transaction. state, plants, supervisors, mines, streak and
    the market book only show: within 15 seconds of the last collection they write nothing."""
    from test_company import age
    hid, sid = _wood_company("nsw21", (45.51, 16.35))
    age(hid, 1)
    call("/api/v3/state", sid)                                        # old: collected
    with main.get_db() as conn:
        last = conn.execute("SELECT last_collect FROM co_state WHERE hid=?", (hid,)).fetchone()[0]
        total = conn.total_changes
    for path in ("/api/v3/state", "/api/v3/plants", "/api/v3/supervisors", "/api/v3/hex/list", "/api/v3/streak"):
        assert call(path, sid)["err"] == 0
    with main.get_db() as conn:
        assert conn.execute("SELECT last_collect FROM co_state WHERE hid=?", (hid,)).fetchone()[0] == last
    age(hid, 0.01)                                                    # 36 seconds ago: the next read collects again
    call("/api/v3/state", sid)
    with main.get_db() as conn:
        assert conn.execute("SELECT last_collect FROM co_state WHERE hid=?", (hid,)).fetchone()[0] > last
