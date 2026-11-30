"""Names keep their capitals (owner 2026-10-24) but sign-in and uniqueness ignore case."""
import json
import zlib

from helpers import client, call
import main

PW = "Secret-pass-123"


def session(name, mode=""):
    with main.get_db() as conn:
        taken = conn.execute("SELECT 1 FROM players WHERE lower(company_name)=lower(?)", (name,)).fetchone()
    if mode == "register" and not taken:
        from helpers import password_company
        r = password_company(name, PW)
    else:
        r = client.post("/api/v1/auth/session", data={"name": name, "password": PW, "mode": mode})
    return r.json()


def test_name_keeps_capitals_but_is_case_insensitive():
    a = session("BigMine Co", "register")
    assert "sid" in a
    data = json.loads(zlib.decompress(client.post("/api/v3/me", data={"sid": a["sid"]}).content))
    assert data["name"] == "BigMine Co"
    assert session("bigmine co", "login")["hID"] == a["hID"]            # any case signs in
    assert session("BIGMINE CO", "register")["error"] == "name_taken"  # no second account in other case
    r = call("/api/v1/account/rename", a["sid"], name="BIGMINE CO")    # only the capitals: free
    assert r["err"] == 0 and r["name"] == "BIGMINE CO" and r["cost"] == 0