import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart' show AssetManifest, rootBundle;

import '../branding.dart';
import 'async_view.dart' show kBigPicturePx, kSmallPicturePx;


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
final _pinned = <(ImageStream, ImageStreamListener)>[];
var _warm = false;

/// Decode [provider] and keep it in the cache for as long as the app runs.
Future<void> pinPicture(ImageProvider provider, BuildContext context) {
  final done = Completer<void>();
  // no BuildContext: the preload goes on even when the splash screen that started it has gone (owner 2026-11-13)
  final stream = provider.resolve(const ImageConfiguration());
  final listener = ImageStreamListener((_, __) {
    if (!done.isCompleted) done.complete();
  }, onError: (_, __) {
    if (!done.isCompleted) done.complete();
  });
  stream.addListener(listener);
  _pinned.add((stream, listener));
  return done.future;
}

/// Every asset whose path starts with one of [folders].
Future<List<String>> assetsIn(List<String> folders) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  return manifest.listAssets().where((a) => folders.any(a.startsWith) && a.endsWith('.png')).toList();
}

// owner 2026-11-13: Android may clear the picture memory while the phone sleeps: preload again on resume
/// True while the pictures are loaded again: the app shows a loading screen meanwhile (owner 2026-11-13).
final picturesLoading = ValueNotifier<bool>(false);

Future<void> rewarmGamePictures(BuildContext context) async {
  picturesLoading.value = true;
  try {
    for (final (stream, listener) in _pinned) {
      stream.removeListener(listener);
    }
    _pinned.clear();
    _warm = false;
    await warmGamePictures(context);
  } finally {
    picturesLoading.value = false;
  }
}

const _group = 24;   // pictures loaded at the same time

/// The pictures that did not finish in time (their names are kept on the phone for a check).
final stuckPictures = <String>[];

/// The large plant copies (Production's cards): a group at a time, in the background, so the start does not wait.
Future<void> _loadBigPlants(List<(String, ImageProvider)> jobs, BuildContext context) async {
  for (var i = 0; i < jobs.length; i += _group) {
    await Future.wait([for (final (path, provider) in jobs.skip(i).take(_group)) _pinOrSkip(path, provider, context)]);
  }
}

/// One picture, but never longer than 3 seconds: a picture that does not finish must not hold up the others.
Future<void> _pinOrSkip(String path, ImageProvider provider, BuildContext context) async {
  final done = await pinPicture(provider, context).timeout(const Duration(seconds: 3), onTimeout: () {
    stuckPictures.add(path);
  }).then((_) => true, onError: (_) => true);
  if (!done) stuckPictures.add(path);
  if (stuckPictures.isNotEmpty) {
    SharedPreferences.getInstance().then((p) => p.setString('startup_stuck', stuckPictures.join(' ')));
  }
}

Future<void> warmGamePictures(BuildContext context) async {
  if (_warm) return;
  _warm = true;
  try {
    // a group at a time, all of a group at once: one picture after another took 20 s on the phone.
    // Each picture is kept at the size its widgets decode: small icons, the campuses at their size, and the
    // plants also large for the Production cards (owner 2026-11-14).
    final paths = await assetsIn(_folders);
    final jobs = <(String, ImageProvider)>[];
    final bigPlants = <(String, ImageProvider)>[];   // the large plant copies: loaded after the game opens
    for (final path in paths) {
      if (path.startsWith('assets/game/campus/')) {
        jobs.add((path, ResizeImage.resizeIfNeeded(kCampusPicturePx, null, AssetImage(path))));
      } else {
        jobs.add((path, ResizeImage.resizeIfNeeded(kSmallPicturePx, null, AssetImage(path))));
        if (path.startsWith('assets/game/plants/')) {
          bigPlants.add((path, ResizeImage.resizeIfNeeded(kBigPicturePx, null, AssetImage(path))));
        }
      }
    }
    if (!context.mounted) return;
    unawaited(_loadBigPlants(bigPlants, context));
    for (var i = 0; i < jobs.length; i += _group) {
      if (!context.mounted) return;
      await Future.wait([
        for (final (path, provider) in jobs.skip(i).take(_group)) _pinOrSkip(path, provider, context),
      ]);
    }
    final flags = await assetsIn(const ['assets/images_countryflags/']);
    for (var i = 0; i < flags.length; i += _group) {
      if (!context.mounted) return;
      await Future.wait([
        for (final path in flags.skip(i).take(_group))
          _pinOrSkip(path, ResizeImage.resizeIfNeeded(kFlagPicturePx, null, AssetImage(path)), context),
      ]);
    }
    if (!context.mounted) return;
    if (Branding.logoAsset.isNotEmpty) await pinPicture(const AssetImage(Branding.logoAsset), context);   // the logo on splash and login
  } catch (_) {
    _warm = false;                            // try again next time
  }
}
