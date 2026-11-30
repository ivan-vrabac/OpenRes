"""Notification texts in the player's language (owner 2026-11-14). The texts are in notify_texts.json (English is the
fallback). The app sends its language with the start-up request, and it is kept for the company."""
import json
import re
import sqlite3
from pathlib import Path

_T = json.loads(Path(__file__).with_name("notify_texts.json").read_text(encoding="utf8"))
SUPPORTED = set(_T)
_G = json.loads(Path(__file__).with_name("glossary_terms.json").read_text(encoding="utf8"))
_PLURAL = re.compile(r"^\{count, plural, =1\{(.*?)\} other\{(.*)\}\}$", re.S)


def lang_for(code: str) -> str:
    return code if code in SUPPORTED else "en"


def term(lang: str, section: str, key: str) -> str:
    """A game name (item or education step) in the player's language, English when there is none."""
    return _G.get(lang, {}).get(section, {}).get(key) or _G["en"].get(section, {}).get(key) or key


def render(lang: str, key: str, **params) -> str:
    if "item_key" in params:
        params["item"] = term(lang, "items", params.pop("item_key"))
    if "education_id" in params:
        params["education"] = term(lang, "education", str(params.pop("education_id")))
    text = _T.get(lang, {}).get(key) or _T["en"][key]
    m = _PLURAL.match(text)
    if m:
        text = m.group(1) if int(params.get("count", 0)) == 1 else m.group(2)
    for name, value in params.items():
        text = text.replace("{%s}" % name, str(value))
    return text


def set_lang(conn, hid: str, code: str) -> None:
    conn.execute("CREATE TABLE IF NOT EXISTS player_lang(hid TEXT PRIMARY KEY, lang TEXT NOT NULL)")
    new = lang_for(code)
    old = conn.execute("SELECT lang FROM player_lang WHERE hid=?", (hid,)).fetchone()
    if old is None or old[0] != new:               # the app sends it with every start: write only a change
        conn.execute("INSERT OR REPLACE INTO player_lang(hid, lang) VALUES(?, ?)", (hid, new))


def lang_of(conn, hid: str) -> str:
    try:
        row = conn.execute("SELECT lang FROM player_lang WHERE hid=?", (hid,)).fetchone()
    except sqlite3.OperationalError:
        row = None
    return row[0] if row else "en"
