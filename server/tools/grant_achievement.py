"""Give the closed beta tester star (or another hidden achievement) by hand (owner 2026-11-18).

Inside the server container (back up the database first):
  python tools/grant_achievement.py beta <company name or hid> [more names or hids ...]
  python tools/grant_achievement.py beta --file names.txt        (one company name or hid per line)
Prints who got it, who had it already and names that were not found. Nothing is guessed: a name that matches two
companies is skipped.
"""
import os
import sqlite3
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))

from systems import achievements  # noqa: E402


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    key, args = argv[0], argv[1:]
    if key != "beta" and key not in achievements.HIDDEN:
        print("unknown achievement", key)
        return 2
    names = []
    if args and args[0] == "--file":
        names = [ln.strip() for ln in open(args[1], encoding="utf-8") if ln.strip()]
    else:
        names = args
    conn = sqlite3.connect(os.environ.get("DB_PATH", "/data/game.db"), timeout=30)
    conn.execute("PRAGMA busy_timeout=30000")
    new = had = 0
    for n in names:
        rows = conn.execute("SELECT hID, company_name FROM players WHERE hID=? OR company_name=?", (n, n)).fetchall()
        if len(rows) != 1:
            print("SKIPPED", n, "found" if rows else "not found", len(rows))
            continue
        hid, name = rows[0]
        if achievements.grant(conn, hid, key):
            new += 1
            print("given", name)
        else:
            had += 1
            print("had it", name)
    conn.commit()
    print(f"{new} given, {had} had it already, {len(names) - new - had} skipped")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
