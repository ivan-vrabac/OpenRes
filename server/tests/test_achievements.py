"""Achievements: tiers computed from real data, recorded once."""
import main
from helpers import call, new_player


def test_tiers_unlock_once_and_progress():
    hid, sid, _ = new_player("ach", level=25)
    call("/api/v3/state", sid)                                   # the company exists
    with main.get_db() as conn:
        conn.execute("UPDATE players SET credits=2000000000 WHERE hID=?", (hid,))
        conn.execute("INSERT INTO co_plants(hid, key, level) VALUES(?,?,?)", (hid, "sawmill", 12))
        conn.commit()
    r = call("/api/v1/achievements", sid)
    by = {a["key"]: a for a in r["achievements"]}
    assert by["balance"]["stars"] == 1 and by["balance"]["next"] == 10_000_000_000
    assert by["value"]["stars"] == 1 and by["plants"]["stars"] == 1 and by["plants"]["value"] == 12
    assert by["hexes"]["stars"] == 0 and by["hexes"]["value"] == 0
    assert {(n["key"], n["tier"]) for n in r["new"]} >= {("balance", 1), ("value", 1), ("plants", 1)}
    again = call("/api/v1/achievements", sid)
    assert again["new"] == [] and again["stars"] == r["stars"]
    assert len(r["achievements"]) == 13 and r["maxStars"] == 39
    assert len(r["earned"]) == r["stars"]


def test_new_achievements_only_for_apps_that_ask_and_count_real_data():
    hid, sid, _ = new_player("ach2", level=25)
    call("/api/v3/state", sid)
    with main.get_db() as conn:
        now = "2026-11-18T10:00:00"
        for i in range(10):
            conn.execute("INSERT INTO daily_quests(hid, day, code, assigned_at, expires_at, claimed_at, target) VALUES(?,?,?,?,?,?,?)",
                         (hid, f"2026-10-{10 + i}", "survey", now, now, now, 1))
        for i in range(3):
            conn.execute("INSERT INTO delivery_quests(hid, slot, item, qty, credits, books, created_at, expires_at, delivered_at) "
                         "VALUES(?,?,?,?,?,?,?,?,?)", (hid, i, "iron_ore", 1, 1, 1, now, now, now if i < 2 else None))
        for gain in (30.0, 20.0, 50.0):              # 100 % of bars in three feedings: one whole bar (one step), not 3 times
            conn.execute("INSERT INTO game_events(ts, type, hid, public, data) VALUES(?,?,?,?,?)",
                         (now, "staff_supplied", hid, 0, '{"gain": %s}' % gain))
        conn.execute("INSERT INTO game_events(ts, type, hid, public, data) VALUES(?,?,?,?,?)", (now, "campus_moved", hid, 0, "{}"))
        conn.commit()
    old = call("/api/v1/achievements", sid)                       # an older app: the 13 it knows
    assert len(old["achievements"]) == 13 and old["maxStars"] == 39
    assert "quests" not in {a["key"] for a in old["achievements"]}
    new = call("/api/v1/achievements", sid, ach=2)
    by = {a["key"]: a for a in new["achievements"]}
    assert len(new["achievements"]) == 17 and new["maxStars"] == 54       # 17 x 3, and the 3 hidden ones
    assert by["quests"]["value"] == 10 and by["quests"]["stars"] == 1 and by["quests"]["next"] == 100
    assert by["deliveries"]["value"] == 2 and by["deliveries"]["stars"] == 0
    assert by["supplies"]["value"] == 1 and by["supplies"]["stars"] == 1 and by["supplies"]["next"] == 5
    assert by["moves"]["value"] == 1 and by["moves"]["stars"] == 1
    assert "Taskmaster: First star" in new["earned"] and "Nomad: First star" in new["earned"]


def test_hidden_achievements_show_only_when_earned_and_pass_the_maximum():
    from systems import achievements, notify_text
    hid, sid, _ = new_player("ach3", level=25)
    call("/api/v3/state", sid)
    r = call("/api/v1/achievements", sid, ach=2)
    assert not any(a.get("hidden") for a in r["achievements"]) and r["beta"] is False   # nothing hidden before it is earned
    assert call("/api/v3/achievements/seen", sid, what="nonsense")["code"] == "bad_input"
    assert call("/api/v3/achievements/seen", sid, what="lang:xx")["code"] == "bad_input"
    assert call("/api/v3/achievements/seen", sid, what="credits")["new"][0]["key"] == "credits"
    assert call("/api/v3/achievements/seen", sid, what="credits")["new"] == []         # once
    assert call("/api/v3/achievements/seen", sid, what="terms")["new"] == []           # both are needed
    assert [n["key"] for n in call("/api/v3/achievements/seen", sid, what="privacy")["new"]] == ["legal"]
    codes = sorted(notify_text.SUPPORTED)
    for c in codes[:-1]:
        assert call("/api/v3/achievements/seen", sid, what=f"lang:{c}")["new"] == []
    assert [n["key"] for n in call("/api/v3/achievements/seen", sid, what=f"lang:{codes[-1]}")["new"]] == ["polyglot"]
    with main.get_db() as conn:                                              # the beta star is given by hand
        assert achievements.grant(conn, hid, "beta") is True
        assert achievements.grant(conn, hid, "beta") is False
        conn.commit()
    r = call("/api/v1/achievements", sid, ach=2)
    hidden = {a["key"]: a for a in r["achievements"] if a.get("hidden")}
    assert set(hidden) == {"credits", "legal", "polyglot"} and hidden["legal"]["tiers"] == [1]   # beta is not in the list
    assert r["beta"] is True and r["maxStars"] == 54 and r["stars"] == 4     # 3 hidden stars + the beta star above the maximum
    assert "Closed beta tester" in r["earned"] and "Polyglot" in r["earned"]
    old = call("/api/v1/achievements", sid)                                  # an older app does not see them in the list
    assert not any(a.get("hidden") for a in old["achievements"]) and old["maxStars"] == 39 and old["beta"] is True


def test_other_players_see_only_hidden_achievements_they_have_too():
    from systems import players as social
    hid, sid, _ = new_player("ach4", level=25)
    hid2, sid2, _ = new_player("ach5", level=25)
    call("/api/v3/state", sid)
    call("/api/v3/state", sid2)
    call("/api/v3/achievements/seen", sid, what="credits")
    with main.get_db() as conn:
        from systems import achievements
        achievements.grant(conn, hid, "beta")
        conn.commit()
        pid = social.pid_of(conn, hid)
        pid2 = social.pid_of(conn, hid2)
    r = call("/api/v1/achievements", sid2, ach=2, pid=pid)             # the viewer has no hidden achievement
    assert not any(a.get("hidden") for a in r["achievements"])
    assert r["beta"] is True and r["stars"] == 2                       # the stars stay: credits + beta
    call("/api/v3/achievements/seen", sid2, what="credits")
    r = call("/api/v1/achievements", sid2, ach=2, pid=pid)             # now both have "credits"
    assert [a["key"] for a in r["achievements"] if a.get("hidden")] == ["credits"]
    assert call("/api/v1/achievements", sid, ach=2, pid=pid2)["stars"] == 1
