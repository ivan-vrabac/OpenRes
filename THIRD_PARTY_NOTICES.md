# Third-party notices

The OpenRes source code is licensed under CC BY-NC 4.0 (see `LICENSE`). The land and lake
maps used by the servers (`server/data/`, also read by the gateway in `core/`) come from Natural
Earth (public domain). OpenRes depends on the third-party software below, each under its own
license. Release builds of the Flutter app embed the full license texts of the Dart and Flutter
packages automatically (Flutter's `LicenseRegistry`, shown via `showLicensePage`).

Audited 2026-11-30 (version 1.0.3) against `app/pubspec.lock`, `core/gateway/Cargo.lock`,
`core/module/Cargo.lock` and `server/requirements.txt`. The licenses were read from the packages'
own license files (Dart), from crates.io (Rust) and from PyPI (Python). No GPL, LGPL or AGPL
dependency is used under a copyleft license (the few that name LGPL or a Boost license only do so
as one choice among permissive ones, see the notes below). One program is not open source: the
SpacetimeDB database server, see "SpacetimeDB" below.

## Flutter app: direct dependencies

| Package | Version | License |
|---|---|---|
| crypto | 3.0.8 | BSD-3-Clause |
| firebase_core | 3.15.2 | BSD-3-Clause |
| firebase_messaging | 15.2.10 | BSD-3-Clause |
| flutter_local_notifications | 23.0.1 | BSD-3-Clause |
| flutter_map | 8.3.2 | BSD-3-Clause |
| geolocator | 13.0.4 | MIT |
| google_sign_in | 6.2.2 | BSD-3-Clause |
| http | 1.6.0 | BSD-3-Clause |
| in_app_update | 5.0.0 | MIT |
| intl | 0.20.2 | BSD-3-Clause |
| latlong2 | 0.9.1 | Apache-2.0 |
| provider | 6.1.5+1 | MIT |
| shared_preferences | 2.5.6 | BSD-3-Clause |
| sign_in_with_apple | 8.2.0 | MIT |
| timezone | 0.11.2 | BSD-2-Clause |
| flutter_lints (dev) | 4.0.0 | BSD-3-Clause |
| Flutter SDK (flutter, flutter_localizations, flutter_test, flutter_web_plugins, sky_engine) | 3.44 | BSD-3-Clause |

## Flutter app: transitive dependencies

**BSD-3-Clause**: _flutterfire_internals, args, async, boolean_selector, characters, code_assets, collection, dart_polylabel2, ffi, file, firebase_core_platform_interface, firebase_core_web, firebase_messaging_platform_interface, firebase_messaging_web, fixnum, flutter_local_notifications_linux, flutter_local_notifications_platform_interface, flutter_local_notifications_web, flutter_local_notifications_windows, google_identity_services_web, google_sign_in_android, google_sign_in_ios, google_sign_in_platform_interface, google_sign_in_web, hooks, http_parser, jni, jni_flutter, jni_util, leak_tracker, leak_tracker_flutter_testing, leak_tracker_testing, lints, logging, matcher, meta, objective_c, package_config, path, path_provider, path_provider_android, path_provider_foundation, path_provider_linux, path_provider_platform_interface, path_provider_windows, platform, plugin_platform_interface, pub_semver, record_use, shared_preferences_android, shared_preferences_foundation, shared_preferences_linux, shared_preferences_platform_interface, shared_preferences_web, shared_preferences_windows, simple_sparse_list, source_span, stack_trace, stream_channel, string_scanner, term_glyph, test_api, typed_data, unicode, vector_math, vm_service, web, xdg_directories.

**MIT**: archive, dart_earcut, geolocator_android, geolocator_apple, geolocator_platform_interface, geolocator_web, geolocator_windows, mgrs_dart, nested, petitparser, posix, proj4dart, sign_in_with_apple_platform_interface, sign_in_with_apple_web, uuid, wkt_parser, xml, yaml.

**Apache-2.0**: clock, fake_async, material_color_utilities.

**MPL-2.0** (used unmodified; file-level copyleft does not affect the rest of the project): dbus.

Android: `geolocator_android` uses Google Play services location, which is proprietary and governed by
the Android SDK / Google APIs terms. AndroidX libraries are Apache-2.0. `desugar_jdk_libs` is
GPL-2.0 with Classpath Exception (linking exception; no obligation on this project's code).

iPhone: the plugins pull in native CocoaPods libraries (Firebase, Google Sign-In) that Google
publishes under Apache-2.0 and similar permissive licenses; they were not re-audited here, so
check `app/ios/Podfile.lock` when you build the iPhone app yourself. Sign in with Apple, App Attest,
Game Center and the push service are Apple platform services under Apple's developer terms.

## Core server (Rust, `core/`)

The live game: a stateless gateway (`core/gateway`) and a SpacetimeDB module compiled to wasm
(`core/module`). 249 crates are locked in the two `Cargo.lock` files; 242 of them
are under MIT, Apache-2.0, BSD, ISC, Zlib, Unicode, CC0, Unlicense or similar permissive licenses
(many as "MIT OR Apache-2.0"). The other 7 are the `spacetimedb-*` crates (Apache-2.0, see below). Direct
dependencies:

**Gateway**

| Crate | Versions | License |
|---|---|---|
| axum | 0.7.9 | MIT |
| base64 | 0.22.1, 0.23.1 | MIT OR Apache-2.0 |
| ciborium | 0.2.2 | Apache-2.0 |
| flate2 | 1.1.11 | MIT OR Apache-2.0 |
| futures | 0.3.34 | MIT OR Apache-2.0 |
| hmac | 0.12.1 | MIT OR Apache-2.0 |
| jsonwebtoken | 9.3.1 | MIT |
| rand | 0.10.4, 0.8.8 | MIT OR Apache-2.0 |
| reqwest | 0.12.28 | MIT OR Apache-2.0 |
| ring | 0.17.14 | Apache-2.0 AND ISC |
| scrypt | 0.11.0 | MIT OR Apache-2.0 |
| serde_json | 1.0.154 | MIT OR Apache-2.0 |
| sha2 | 0.10.9 | MIT OR Apache-2.0 |
| tokio | 1.54.1 | MIT |
| x509-parser | 0.16.0 | MIT OR Apache-2.0 |

**Module**

| Crate | Versions | License |
|---|---|---|
| log | 0.4.35 | MIT OR Apache-2.0 |
| serde_json | 1.0.154 | MIT OR Apache-2.0 |
| sha2 | 0.10.9 | MIT OR Apache-2.0 |
| spacetimedb | 2.15.0 | Apache-2.0 (license file) |
| unicode-general-category | 1.1.0 | Apache-2.0 |
| unicode-normalization | 0.1.26 | (MIT OR Apache-2.0) AND Unicode-3.0 |

The module also links the other `spacetimedb-*` crates (`-bindings-macro`, `-bindings-sys`, `-lib`,
`-primitives`, `-query-builder`, `-sats`), all Apache-2.0 (Clockwork Labs, shipped as a license file).

Notes on single crates:

- `ring` (Apache-2.0 AND ISC): both licenses are permissive.
- `r-efi` (MIT OR Apache-2.0 OR LGPL-2.1-or-later): used under MIT or Apache-2.0.
- `ryu` (Apache-2.0 OR BSL-1.0): BSL-1.0 here is the Boost license, not the Business Source License.
- 18 crates (the `icu_*` and `unicode-*` family) are under the Unicode-3.0 license, which is permissive.

### SpacetimeDB (the database server)

The module runs inside the SpacetimeDB server (Docker image `clockworklabs/spacetime`). The server
is **not open source**: it is under the Business Source License 1.1 of Clockwork Laboratories, Inc.
(<https://github.com/clockworklabs/SpacetimeDB/blob/master/LICENSE.txt>), which becomes
AGPL-3.0 with a linking exception on the change date (2031-11-22 for the version checked). Its
Additional Use Grant allows production use as long as the application or service uses **no more
than one SpacetimeDB instance in production** and is not a "Database Service" (a commercial offering
where third parties create tables with schemas they control). The live game runs one instance
(one container holding all 41 databases) and is a game, not a database service. Anyone who
self-hosts the core must read that license and stay inside the same limits, or get a different
license from Clockwork Laboratories. This is a plain-language summary, not legal advice.

## Server (Python, `server/`)

The simple self-hosted server. It is not what the live game runs on.

| Package | Version | License |
|---|---|---|
| fastapi | 0.162.0 | MIT |
| uvicorn | 0.54.0 | BSD-3-Clause |
| httpx | 0.28.1 | BSD-3-Clause |
| python-multipart | 0.0.32 | Apache-2.0 |
| numpy | 2.5.4 | BSD-3-Clause (bundles 0BSD, MIT, Zlib, CC0 components) |
| google-auth | 2.62.0 | Apache-2.0 |
| requests | 2.32.3 | Apache-2.0 |
| shapely | 2.2.0 | BSD-3-Clause |
| rsa | 4.9.1 | Apache-2.0 |
| cryptography | 50.0.2 | Apache-2.0 OR BSD-3-Clause |

Transitive packages include starlette (BSD-3), pydantic / pydantic-core (MIT), anyio (MIT), h11 (MIT),
httpcore (BSD-3), idna (BSD-3), certifi (MPL-2.0, unmodified CA bundle), click (BSD-3), urllib3 (MIT),
charset-normalizer (MIT), pyasn1 / pyasn1-modules (BSD-2), cffi (MIT-0), pycparser (BSD-3),
typing-extensions (PSF-2.0), annotated-types (MIT), typing-inspection (MIT), opentelemetry-api (Apache-2.0).
The Docker image installs them from PyPI with their own license files. Dev only: pytest (MIT),
pluggy (MIT), iniconfig (MIT), packaging (Apache-2.0 OR BSD-2), Pygments (BSD-2), colorama (BSD-3).

## Data and services

- **Map tiles**: © OpenStreetMap contributors, data under the Open Database License
  (ODbL). Tiles are fetched from `tile.openstreetmap.org`, which is subject to the
  [OSM Tile Usage Policy](https://operations.osmfoundation.org/policies/tiles/)
  (visible attribution required, no heavy use, identifying User-Agent). Public
  deployments with many users should switch to a tile provider they have an
  agreement with.
- **Land, lake and country maps**: Natural Earth, public domain.
- **Firebase Cloud Messaging** (push notifications): Google APIs Terms of Service.
- **Sign-in and device checks**: Google Sign-In, Google Play Integrity, Sign in with Apple,
  Apple App Attest and Game Center, each under the provider's own terms.
- **Pictures**: see `COPYRIGHT.md` and `app/assets/credits/image_credits.csv`.
