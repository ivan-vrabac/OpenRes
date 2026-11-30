# Changelog

## 1.0.3 (2026-11-30)

Android and iPhone carry the same version number.

- Friends' new hexes show on the map within about 5 seconds (the app asks for the map again when its copy is 4 seconds old; was 30).
- The share ring now drains over the full 60 second window (it was drawn against 30 seconds and sat full for the first half).
- Server: the share window for building on the same hex is 60 seconds (was 30); the map signature counts changes in every world database, so a new hex is never missed; a hex build waits until the relay has copied it, so it no longer shows gray at 0 percent; a cheap version check keeps the faster polling light.

- Documentation brought up to date: SECURITY.md (how the live game is secured), THIRD_PARTY_NOTICES.md (license audit of the app, the Rust core and the Python server, including the SpacetimeDB server license), install and Firebase guides (iPhone), contributing rules for `core/`.

## 1.0.1 (iPhone only)

- All 17 store languages declared; translated location permission texts on iPhone.

## 1.0.0

- Release on Google Play and the App Store. The game runs on the new core (SpacetimeDB module and Rust gateway, folder `core/`) since 2026-11-20.
- Publisher sentence in the in-app terms and privacy text (legal version 2026-11-23).
- Players sign in with Google, Apple or Game Center.

## 0.2.3

First public release of OpenRes: hexes and surveys on the real map, a Campus with 50 levels,
production chains, Central Storage, a player market with sales tax, daily quests, achievements,
leaderboards and Tantalum-180m.
