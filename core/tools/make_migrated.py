"""Starts the real Python server once on a copy of the SQLite data so its start-up migrations run (the Campus compound hexes are
rewritten edge to edge, map versions bumped), and leaves the migrated file: python make_migrated.py <in> <out>"""
import os
import shutil
import sys
import tempfile

src, out = sys.argv[1], sys.argv[2]
tmp = tempfile.mkdtemp(prefix="migrate-")
work = os.path.join(tmp, "game.db")
shutil.copy(src, work)
os.environ.update({"DB_PATH": work, "LOG_FILE": os.path.join(tmp, "req.log"), "AUTH_MODE": "secure", "WORLD_EVENTS_THREAD": "0",
                   "STORE_PROOF": "off", "SESSION_SECRET": "diff-test-secret"})
sys.path.insert(0, "P:/OpenRes/repo-oss/server")
os.chdir("P:/OpenRes/repo-oss/server")
import main  # noqa: E402,F401  (the import runs init_db and the migrations)
import sqlite3  # noqa: E402

c = sqlite3.connect(work)
c.execute("PRAGMA wal_checkpoint(TRUNCATE)")
c.close()
shutil.copy(work, out)
print("migrated copy:", out, os.path.getsize(out), "bytes")
