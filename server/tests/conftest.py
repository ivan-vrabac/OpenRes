"""Point the server at a throwaway database before main.py is imported. Never use a real game.db."""
import os
import sys
import tempfile
from pathlib import Path

TMP = tempfile.mkdtemp(prefix="resources-test-")
os.environ["DB_PATH"] = os.path.join(TMP, "game.db")
os.environ["LOG_FILE"] = os.path.join(TMP, "requests.log")
os.environ.pop("UPSTREAM_PROXY_FROM", None)
os.environ.pop("UPSTREAM_PROXY_TO", None)
os.environ.pop("SESSION_SECRET", None)
os.environ["AUTH_MODE"] = "secure"
os.environ["WORLD_EVENTS_THREAD"] = "0"
# store proof (Play / App Store) is tested on its own in test_store_proof.py; the other tests sign in without it
os.environ["STORE_PROOF"] = "off"
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))


import pytest  # noqa: E402


@pytest.fixture(autouse=True)
def _fresh_request_counts():
    """Every test starts with empty request counters: the whole suite sends thousands of requests from one test
    address, and a minute's count left by earlier tests must not block the sign-ins of a later one (2026-11-13)."""
    import procs
    c = procs._rl_conn()
    c.execute("DELETE FROM caps")
    c.execute("DELETE FROM hits")
    yield


import pytest  # noqa: E402


class _EveryCompanyHasPassword:
    """Tests sign companies in with a password; in production only LEGACY_LOGIN_HIDS may (owner 2026-11-12)."""
    def __contains__(self, hid):
        return True


@pytest.fixture(autouse=True)
def _password_for_test_companies(monkeypatch, request):
    import auth
    if request.node.get_closest_marker("real_password_gate"):
        return
    monkeypatch.setattr(auth, "LEGACY_HIDS", _EveryCompanyHasPassword())
