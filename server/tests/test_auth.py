import base64
import json
import zlib

from fastapi.testclient import TestClient

import auth
import main
from helpers import new_player

client = TestClient(main.app)


def signin(name, password, **extra):
    return client.post("/api/v1/auth/session", data={"name": name, "password": password, **extra})


def reviewer(monkeypatch, name, password):
    """A company with a preset password that may sign in with it (the store reviewer accounts)."""
    with main.get_db() as conn:
        hid = main.create_company(conn, name)
        auth.set_password(conn, hid, password)
        conn.commit()
    monkeypatch.setattr(auth, "LEGACY_HIDS", {hid})
    return hid


def forged_sid(hid: str) -> str:
    return base64.b64encode(json.dumps({"hID": hid}).encode()).decode().rstrip("=")


def player_data(sid: str):
    return json.loads(zlib.decompress(client.post("/api/v3/me", data={"sid": sid}).content))


def test_reviewer_signs_in_with_preset_password(monkeypatch):
    hid = reviewer(monkeypatch, "Alpha Review", "hunter22")
    r = signin("alpha review", "hunter22")  # names are case-insensitive
    assert r.status_code == 200 and r.json()["created"] is False
    assert r.json()["hID"] == hid
    assert player_data(r.json()["sid"])["hID"] == hid


def test_reviewer_wrong_password_rejected(monkeypatch):
    reviewer(monkeypatch, "Beta Review", "correct-horse")
    r = signin("Beta Review", "wrong-horse")
    assert r.status_code == 401
    assert "sid" not in r.json()


def test_ordinary_company_cannot_sign_in_with_password(monkeypatch):
    hid, _, _ = new_player("ord")
    with main.get_db() as conn:
        conn.execute("UPDATE players SET company_name='Ordinary Co' WHERE hID=?", (hid,))
        conn.commit()
    monkeypatch.setattr(auth, "LEGACY_HIDS", set())
    r = signin("Ordinary Co", "password1")
    assert r.json()["error"] == "use_google"
    assert "sid" not in r.json()


def test_new_company_cannot_register_with_password():
    assert signin("Gamma Newco", "password1").json()["error"] == "use_google"
    assert signin("Gamma Newco", "password1", mode="register").json()["error"] == "use_google"
    with main.get_db() as conn:
        assert conn.execute("SELECT 1 FROM players WHERE company_name='Gamma Newco'").fetchone() is None


def test_password_strength_rule():
    assert auth.password_problem("123")
    assert auth.password_problem("long-enough-pass") is None


def test_invalid_name_rejected():
    assert signin("x" * 26, "longenough").json()["error"] == "invalid_name"
    assert "sid" not in signin("<script>", "longenough").json()


def test_password_change_refused_for_everyone(monkeypatch):
    reviewer(monkeypatch, "Kappa Review", "old-password")
    sid = signin("Kappa Review", "old-password").json()["sid"]
    r = client.post("/api/v1/auth/password", data={"sid": sid, "old_password": "old-password",
                                                   "new_password": "new-password"})
    assert r.json()["error"] == "not_available"
    assert signin("Kappa Review", "old-password").status_code == 200
    assert signin("Kappa Review", "new-password").status_code == 401


def test_forged_unsigned_sid_rejected():
    hid, _, _ = new_player("dlt")
    assert player_data(forged_sid(hid))["code"] == "auth"


def test_tampered_signature_rejected(monkeypatch):
    reviewer(monkeypatch, "Epsilon Review", "password1")
    sid = signin("Epsilon Review", "password1").json()["sid"]
    data = json.loads(base64.b64decode(sid + "=" * (-len(sid) % 4)))
    data["hID"] = "0" * 32
    tampered = base64.b64encode(json.dumps(data).encode()).decode().rstrip("=")
    assert auth.hid_from_sid(tampered) == ""


def test_expired_session_rejected(monkeypatch):
    reviewer(monkeypatch, "Zeta Review", "password1")
    sid = signin("Zeta Review", "password1").json()["sid"]
    assert auth.hid_from_sid(sid)
    monkeypatch.setattr(auth, "SESSION_TTL_S", -1)
    assert auth.hid_from_sid(sid) == ""


def test_rate_limit_after_repeated_failures(monkeypatch):
    reviewer(monkeypatch, "Iota Review", "password1")
    for _ in range(auth.limiter.limit):
        signin("Iota Review", "nope-nope")
    assert signin("Iota Review", "password1").status_code == 429  # even the right password is blocked for now
    auth.limiter.reset("name:iota review", "ip:testclient")


def test_unsigned_sessions_only_for_reviewers(monkeypatch):
    other, _, _ = new_player("unsigned")
    hid = reviewer(monkeypatch, "Lambda Review", "password1")
    monkeypatch.setattr(auth, "AUTH_MODE", "mixed")
    assert auth.hid_from_sid(forged_sid(hid)) == hid
    assert auth.hid_from_sid(forged_sid(other)) == ""


def test_legacy_name_only_claim_is_off(monkeypatch):
    with main.get_db() as conn:
        conn.execute("INSERT INTO players(hID, company_name) VALUES('legacyhid0000000000000000000001', 'old co')")
        conn.commit()
    monkeypatch.setattr(auth, "LEGACY_CLAIM", False)
    monkeypatch.setattr(auth, "LEGACY_HIDS", set())
    r = signin("Old Co", "password1")
    assert r.json()["error"] == "use_google"
    assert "sid" not in r.json()


def test_other_players_internal_ids_not_exposed():
    _, a_sid, _ = new_player("omi")
    _, b_sid, _ = new_player("pi")
    call = lambda path, sid, **f: json.loads(zlib.decompress(client.post(path, data={"sid": sid, **f}).content))  # noqa: E731
    assert call("/api/v3/campus/place", a_sid, lat=10.0, lng=10.0, plat=10.0, plng=10.0)["err"] == 0
    box = dict(south=9.999, west=9.999, north=10.001, east=10.001)
    hexes = call("/api/v3/map", b_sid, **box)
    assert hexes["hexes"] and not any(h["own"] for h in hexes["hexes"])


def test_password_hash_roundtrip():
    h = auth.hash_password("s3cret!")
    assert h.startswith("scrypt$") and "s3cret" not in h
    assert auth.verify_password("s3cret!", h)
    assert not auth.verify_password("s3cret?", h)
