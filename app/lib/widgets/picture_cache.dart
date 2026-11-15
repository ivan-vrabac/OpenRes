import 'dart:async';

import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show AssetManifest, rootBundle;

import '../branding.dart';
import 'async_view.dart' show kBigPicturePx, kSmallPicturePx;
import 'hex_tiles.dart';


/// The game's own pictures (items, plants, operations, land: 122 of them, decoded at the small icon size,
/// kSmallPicturePx: about 8 MB; the plants also in full for Production's big cards: about 9 MB) and
/// the leaderboard flags are decoded once, a moment after the game opens, and PINNED (owner 2026-11-06):
/// Market, Storage, Production, Hexes and the leaderboards show them at once, also right after the app was
/// closed. Only warming them was not enough: the map's tiles share the image cache, and scrolling the map
/// pushed the pictures out again. A pinned picture keeps a listener, so the cache never lets it go.
/// They are kept under the same key `Image.asset(path)` (and `cacheWidth`) uses.
const _folders = ['assets/game/items/', 'assets/game/plants/', 'assets/game/operations/', 'assets/game/land/',
    'assets/game/ui/', 'assets/game/campus/'];
/// Country flags: shown at 18 to 52 px, kept at this width (owner 2026-11-13).
const kFlagPicturePx = 128;
/// Campus pictures are 600 px tall in the file: kept at this width (owner 2026-11-13: all pictures preloaded at
/// start, the campus ones at a medium size so the memory stays low on older phones).
const kCampusPicturePx = 300;

/// One pinned picture: its stream and listener, and whether it is decoded, failed, or still on its way.
class _Pin {
  _Pin(this.provider);
  final ImageProvider provider;
  ImageStream? stream;
  ImageStreamListener? listener;
  bool loaded = false;
  bool failed = false;
  final started = DateTime.now();
  final done = Completer<void>();

  void drop() {
    final s = stream, l = listener;
    if (s != null && l != null) s.removeListener(l);
  }
}

final _pins = <Object, _Pin>{};

/// A pending picture older than this is taken as stuck (a decode started while the app went to the
/// background may never finish) and is started again.
const _stuckAfter = Duration(seconds: 5);

// `ResizeImage` has no equality of its own: the picture under it and the size identify it.
Object _keyOf(ImageProvider p) => p is ResizeImage ? (p.imageProvider, p.width, p.height) : p;

/// Decode [provider] and keep it in the cache for as long as the app runs. Asked again for a picture that is
/// already kept, it does nothing; a picture that failed or got stuck is decoded again (2026-11-15).
Future<void> pinPicture(ImageProvider provider, BuildContext context) => _pin(provider);

Future<void> _pin(ImageProvider provider) async {
  final key = _keyOf(provider);
  final old = _pins[key];
  if (old != null) {
    if (old.loaded) return;
    final stuck = !old.failed && DateTime.now().difference(old.started) > _stuckAfter;
    if (!old.failed && !stuck) return old.done.future;
    old.drop();
    _pins.remove(key);
    try {
      await provider.evict();                 // a failed or stuck entry stays in the cache until it is taken out
    } catch (_) {
      // nothing kept under that key: the new decode starts anyway
    }
  }
  final pin = _Pin(provider);
  _pins[key] = pin;
  // no BuildContext: the preload goes on even when the splash screen that started it has gone (owner 2026-11-13)
  final stream = provider.resolve(const ImageConfiguration());
  final listener = ImageStreamListener((_, __) {
    pin.loaded = true;
    pin.failed = false;
    if (!pin.done.isCompleted) pin.done.complete();
  }, onError: (_, __) {
    pin.failed = true;
    if (!pin.done.isCompleted) pin.done.complete();
  });
  pin.stream = stream;
  pin.listener = listener;
  stream.addListener(listener);
  return pin.done.future;
}

/// Every asset whose path starts with one of [folders].
Future<List<String>> assetsIn(List<String> folders) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  return manifest.listAssets().where((a) => folders.any(a.startsWith) && (a.endsWith('.png') || a.endsWith('.webp'))).toList();   // the campuses are .webp
}

/// True while pictures are loaded again after a return to the app: the app shows a loading screen meanwhile
/// (owner 2026-11-13).
final picturesLoading = ValueNotifier<bool>(false);

final _essential = Completer<void>();

/// Done when the pictures every screen needs at once (items, plants, operations, land, the logo) are decoded.
/// The start screen waits for this (2026-11-15); the campuses and the flags follow while the game is open.
Future<void> get essentialPicturesReady => _essential.future;

Timer? _relist;
int _essentialCount = 0;
List<String>? _hexPictures;        // the pictures the map's hexes are made of (widgets/hex_tiles.dart)
int _hexDone = 0;

/// How much of the start-up load is done, 0 to 1 (the start screen's bar, owner 2026-11-15).
final picturesProgress = ValueNotifier<double>(0);

void _progress() {
  final total = (_wanted?.length ?? 0) + (_wantedBig?.length ?? 0) + (_hexPictures?.length ?? 0);
  if (total == 0) return;
  final done = [...?_wanted, ...?_wantedBig].where(_kept).length + _hexDone;
  final value = (done / total).clamp(0.0, 1.0);
  if (value > picturesProgress.value) picturesProgress.value = value;   // the bar never goes back
}
List<ImageProvider>? _wanted;      // every picture the game keeps: icons, campuses, flags, the logo
List<ImageProvider>? _wantedBig;   // the large plant copies (Production's cards)
Future<void>? _running;            // one load at a time; a second request joins the first

bool _kept(ImageProvider p) => _pins[_keyOf(p)]?.loaded ?? false;

/// Diagnostics (2026-11-15, temporary): what the preload and the image cache hold right now.
String pictureState() {
  final pins = _pins.values;
  final cache = PaintingBinding.instance.imageCache;
  final indexReady = AssetManifest.loadFromAssetBundle(rootBundle) is SynchronousFuture;
  return 'wanted ${[...?_wanted, ...?_wantedBig].length} missing ${missingGamePictures()} '
      'pins ${pins.length} ok ${pins.where((p) => p.loaded).length} failed ${pins.where((p) => p.failed).length} '
      'cache ${cache.currentSize} live ${cache.liveImageCount} pending ${cache.pendingImageCount} '
      '${cache.currentSizeBytes ~/ 1048576}MB indexReady $indexReady';
}

/// How many of the wanted pictures are not decoded (0 before the first load has listed them).
int missingGamePictures() => [...?_wanted, ...?_wantedBig].where((p) => !_kept(p)).length;

/// Puts the pinned pictures back into the ordinary image cache (2026-11-15). The system's memory warning
/// empties that cache. The pinned pictures stay alive, but Flutter's `Image` only shows a picture at once
/// during a fast scroll when the cache lists it (`ImageCache.containsKey` does not count pictures that are
/// merely alive): after a warning, scrolling Market quickly showed blanks until the scrolling slowed down.
/// Asking for a pinned picture again lists it again; nothing is decoded.
void recachePinnedPictures() {
  for (final pin in _pins.values.toList()) {
    if (pin.loaded) pin.provider.resolve(const ImageConfiguration());
  }
}

/// Back in the app, or the system asked for memory (2026-11-15). The pinned pictures stay where they are: a
/// pinned picture survives the cache being emptied. Only pictures that are missing (failed, stuck, or never
/// decoded) are decoded again, with the loading screen while that runs. Before, every picture was let go
/// and decoded again each time, partly while the app was in the background, and some never came back.
Future<void> rewarmGamePictures(BuildContext context, {bool screen = false}) async {
  recachePinnedPictures();
  final state = WidgetsBinding.instance.lifecycleState;
  if (state != null && state != AppLifecycleState.resumed) return;   // in the background nothing is decoded
  final running = _running;
  if (running != null) await running;         // the start-up load first: it has its own screen
  if (_wanted == null) return;
  if (!screen && missingGamePictures() == 0) return;
  // Back in the app (owner 2026-11-15): the loading screen is shown, everything is checked, and what is
  // missing is loaded like at a fresh start. The game shows again only when all of it is there.
  final shownAt = DateTime.now();
  _showProgress();
  _loading(true);
  try {
    for (var pass = 0; pass < 3 && _somethingMissing(); pass++) {
      if (pass > 0) await Future.delayed(const Duration(milliseconds: 500));
      await _warm().timeout(const Duration(seconds: 30), onTimeout: () {});
      _showProgress();
    }
    recachePinnedPictures();
    _showProgress();
    // long enough to be seen as a check, not a flicker
    final left = const Duration(milliseconds: 400) - DateTime.now().difference(shownAt);
    if (screen && left > Duration.zero) await Future.delayed(left);
    // the map refreshes on a return: its hexes are drawn again before the game shows
    if (screen) await _mapSettled(since: HexTiles.scenes.value, limit: const Duration(seconds: 3), needScene: false);
  } finally {
    _loading(false);
  }
}

bool _covered = false;

/// The app is no longer on screen (owner 2026-11-15): the loading screen goes over the game at once, so the
/// game is not drawn while nobody sees it and the first thing shown on a return is the logo, not an old frame.
void coverForBackground() {
  if (_covered || _wanted == null) return;    // not before the game has opened
  _covered = true;
  _loading(true);
}

/// Back in the app and checked: the cover goes (the loading screen fades out).
void uncoverAfterBackground() {
  if (!_covered) return;
  _covered = false;
  _loading(false);
}

int _holders = 0;

void _loading(bool on) {
  _holders += on ? 1 : -1;
  if (_holders < 0) _holders = 0;
  picturesLoading.value = _holders > 0;
}

/// Waits until the map has an answer from the server and its hex tiles are drawn, steady for a moment.
Future<void> _mapSettled({required int since, required Duration limit, required bool needScene}) async {
  final end = DateTime.now().add(limit);
  var steady = 0;
  while (DateTime.now().isBefore(end)) {
    await Future.delayed(const Duration(milliseconds: 100));
    final answered = !needScene || HexTiles.scenes.value > since;
    steady = answered && HexTiles.idle ? steady + 1 : 0;
    if (steady >= 4) return;                  // 400 ms with nothing left to draw
  }
}

/// The start screen is over, but the game underneath is still fetching the map and drawing its hexes: the
/// loading screen stays on top until that is done (owner 2026-11-15: at 100 % the game must be complete).
/// At most [limit], so a phone with no connection or no position still gets into the game.
Future<void> holdUntilGameSettled({Duration limit = const Duration(seconds: 8)}) async {
  final since = HexTiles.scenes.value;
  _loading(true);
  try {
    await _mapSettled(since: since, limit: limit, needScene: true);
  } finally {
    _loading(false);
  }
}

bool _somethingMissing() => missingGamePictures() > 0 || _hexDone < (_hexPictures?.length ?? 0);

/// The bar on the loading screen: how much is there right now (it may be less than before).
void _showProgress() {
  final total = (_wanted?.length ?? 0) + (_wantedBig?.length ?? 0) + (_hexPictures?.length ?? 0);
  if (total == 0) return;
  final done = [...?_wanted, ...?_wantedBig].where(_kept).length + _hexDone;
  picturesProgress.value = (done / total).clamp(0.0, 1.0);
}

const _group = 24;   // pictures loaded at the same time

/// A group at a time, all of a group at once: one picture after another took 20 s on the phone.
Future<void> _pinGroups(List<ImageProvider> pictures) async {
  for (var i = 0; i < pictures.length; i += _group) {
    await Future.wait([for (final p in pictures.skip(i).take(_group)) _pinOrSkip(p)]);
  }
}

/// One picture, but never longer than 3 seconds: a picture that does not finish must not hold up the others
/// (it stays pinned and is there when its decode ends; a stuck one is started again at the next return).
Future<void> _pinOrSkip(ImageProvider provider) async {
  await _pin(provider).timeout(const Duration(seconds: 3), onTimeout: () {}).catchError((_) {});
  _progress();
}

/// Decodes and pins every game picture that is not kept yet. Safe to call at any time: with everything kept
/// it returns at once, and while a load runs a second call joins it.
Future<void> warmGamePictures(BuildContext context) => _warm();

Future<void> _warm() => _running ??= _warmAll().whenComplete(() => _running = null);

Future<void> _warmAll() async {
  try {
    if (_wanted == null) {
      // Each picture is kept at the size its widgets decode: small icons, the campuses at their size, and the
      // plants also large for the Production cards (owner 2026-11-14).
      final wanted = <ImageProvider>[];
      final later = <ImageProvider>[];           // the campuses (50 large files) and the flags: after the rest
      final big = <ImageProvider>[];
      final hex = <String>[];
      for (final path in await assetsIn(_folders)) {
        if (path.startsWith('assets/game/items/') || path.startsWith('assets/game/land/') ||
            path.startsWith('assets/game/operations/')) {
          hex.add(path);
        }
        if (path.startsWith('assets/game/campus/')) {
          later.add(ResizeImage.resizeIfNeeded(kCampusPicturePx, null, ExactAssetImage(path)));
        } else {
          wanted.add(ResizeImage.resizeIfNeeded(kSmallPicturePx, null, ExactAssetImage(path)));
          if (path.startsWith('assets/game/plants/')) {
            big.add(ResizeImage.resizeIfNeeded(kBigPicturePx, null, ExactAssetImage(path)));
          }
        }
      }
      for (final path in await assetsIn(const ['assets/images_countryflags/'])) {
        later.add(ResizeImage.resizeIfNeeded(kFlagPicturePx, null, ExactAssetImage(path)));
      }
      if (Branding.logoAsset.isNotEmpty) wanted.add(const AssetImage(Branding.logoAsset));   // the logo on splash and login
      _essentialCount = wanted.length;
      wanted.addAll(later);
      _hexPictures = hex;
      _wanted = wanted;
      _wantedBig = big;
    }
    // the large plant copies load beside the others, so the start does not wait for them
    await _pinGroups(_wanted!.sublist(0, _essentialCount));
    if (!_essential.isCompleted) _essential.complete();
    if (_hexDone < _hexPictures!.length) {
      _hexDone = 0;
      await HexTiles.warm(_hexPictures!, onOne: () {
        _hexDone++;
        _progress();
      }).timeout(const Duration(seconds: 15), onTimeout: () {});
    }
    final bigDone = _pinGroups(_wantedBig!);
    await _pinGroups(_wanted!.sublist(_essentialCount));
    await bigDone;
    picturesProgress.value = 1;
    // the map's tiles go through the same cache and can push the pinned pictures off its list: list them again
    // every 20 seconds (cheap: nothing is decoded)
    _relist ??= Timer.periodic(const Duration(seconds: 20), (_) => recachePinnedPictures());
  } catch (_) {
    // a failed load is tried again at the next call
  } finally {
    if (!_essential.isCompleted) _essential.complete();   // the start screen never waits for a failed load
  }
}
