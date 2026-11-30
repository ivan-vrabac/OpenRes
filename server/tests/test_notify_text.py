"""Notification texts follow the player's language, with English as the fallback."""
from systems import notify_text as nt


def test_german_text_is_used_for_a_german_player():
    assert nt.render("de", "notifStorageHighTitle") == nt._T["de"]["notifStorageHighTitle"]
    assert nt.render("de", "notifStorageHighTitle") != nt._T["en"]["notifStorageHighTitle"]


def test_unknown_language_falls_back_to_english():
    assert nt.lang_for("xx") == "en"
    assert nt.render("en", "notifCampusMovedTitle") == "Your Campus has moved"


def test_values_are_filled_in():
    assert "75" in nt.render("en", "notifStorageHighBody", percent=75)
    assert "Sell" in nt.render("en", "notifStorageHighBody", percent=75)


def test_leases_plural_chooses_the_right_form():
    one = nt.render("en", "notifLeasesEndingBody", count=1)
    many = nt.render("en", "notifLeasesEndingBody", count=3)
    assert "1 hex lease ends" in one
    assert "3 hex leases end" in many
