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
# every test signs in from the same test address: the per-minute cap (90) is for real players, not for the whole
# suite in one minute (CI failed with rate_limited, 2026-11-12). test_reqstats sets its own small cap.
os.environ.setdefault("CAP_PER_MINUTE", "1000000")
os.environ.setdefault("MAP_CAP_PER_MINUTE", "1000000")
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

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
