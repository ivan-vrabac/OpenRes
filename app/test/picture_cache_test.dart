import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openres/widgets/picture_cache.dart';

/// A small PNG made on the spot (a different colour per [seed]), standing in for a picture or a map tile.
Future<Uint8List> png(int seed) async {
  final rec = ui.PictureRecorder();
  Canvas(rec).drawRect(const Rect.fromLTWH(0, 0, 64, 64), Paint()..color = Color(0xFF000000 + seed * 9973));
  final img = await rec.endRecording().toImage(64, 64);
  return (await img.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
}

/// A screen shows [p] and is then left: the picture is decoded, used, and let go.
Future<void> showAndLeave(ImageProvider p) {
  final done = Completer<void>();
  final stream = p.resolve(ImageConfiguration.empty);
  late final ImageStreamListener l;
  l = ImageStreamListener((info, _) {
    info.dispose();
    stream.removeListener(l);
    done.complete();
  });
  stream.addListener(l);
  return done.future;
}

void main() {
  testWidgets('a pinned picture stays when the map tiles fill the cache, an ordinary one goes (owner 2026-11-06)',
      (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }));
    final cache = PaintingBinding.instance.imageCache;
    cache.clear();
    cache.maximumSizeBytes = 64 * 64 * 4 * 10;            // room for ten 64 x 64 pictures

    final pinned = MemoryImage(await tester.runAsync(() => png(1)) as Uint8List);
    final ordinary = MemoryImage(await tester.runAsync(() => png(2)) as Uint8List);
    await tester.runAsync(() async {
      await pinPicture(pinned, ctx);
      await showAndLeave(ordinary);
    });
    final pinnedKey = await pinned.obtainKey(ImageConfiguration.empty);
    final ordinaryKey = await ordinary.obtainKey(ImageConfiguration.empty);
    expect(cache.statusForKey(pinnedKey).live, isTrue);
    expect(cache.statusForKey(ordinaryKey).keepAlive, isTrue);   // still cached for now

    // scrolling the map: 40 tiles come through the same cache and are left again
    for (var i = 0; i < 40; i++) {
      final tile = MemoryImage(await tester.runAsync(() => png(100 + i)) as Uint8List);
      await tester.runAsync(() => showAndLeave(tile));
    }
    expect(cache.statusForKey(pinnedKey).live, isTrue, reason: 'the pinned picture is still there');
    expect(cache.statusForKey(ordinaryKey).untracked, isTrue, reason: 'an ordinary picture was pushed out');
    cache.maximumSizeBytes = 100 << 20;
  });

  testWidgets('a pinned picture survives the cache being emptied, and pinning it again changes nothing (2026-11-15)',
      (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }));
    final cache = PaintingBinding.instance.imageCache;
    final pinned = MemoryImage(await tester.runAsync(() => png(7)) as Uint8List);
    await tester.runAsync(() => pinPicture(pinned, ctx));
    final key = await pinned.obtainKey(ImageConfiguration.empty);
    expect(cache.statusForKey(key).live, isTrue);

    cache.clear();                                        // what the system's memory warning does
    expect(cache.statusForKey(key).live, isTrue, reason: 'still held by its pin');
    expect(cache.containsKey(key), isFalse, reason: 'alive, but no longer listed: a fast scroll would wait for it');
    await tester.runAsync(() => rewarmGamePictures(ctx));  // back in the app: nothing is let go
    expect(cache.containsKey(key), isTrue, reason: 'listed again, so a fast scroll shows it at once');
    await tester.runAsync(() => pinPicture(pinned, ctx));
    expect(cache.statusForKey(key).live, isTrue);
  });

  testWidgets('a picture that failed is decoded again when it is pinned again (2026-11-15)', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }));
    final good = await tester.runAsync(() => png(9)) as Uint8List;
    final flaky = _FlakyImage(good);
    await tester.runAsync(() => pinPicture(flaky, ctx));   // the first decode fails
    expect(flaky.loads, 1);
    await tester.runAsync(() => pinPicture(flaky, ctx));   // tried again, and now it is there
    expect(flaky.loads, 2);
    final key = await flaky.obtainKey(ImageConfiguration.empty);
    expect(PaintingBinding.instance.imageCache.statusForKey(key).live, isTrue);
    await tester.runAsync(() => pinPicture(flaky, ctx));   // kept: not decoded a third time
    expect(flaky.loads, 2);
  });
}

/// A picture whose first decode fails and whose later ones work.
class _FlakyImage extends ImageProvider<_FlakyImage> {
  _FlakyImage(this.bytes);
  final Uint8List bytes;
  int loads = 0;

  @override
  Future<_FlakyImage> obtainKey(ImageConfiguration configuration) async => this;

  @override
  ImageStreamCompleter loadImage(_FlakyImage key, ImageDecoderCallback decode) {
    loads++;
    final fail = loads == 1;
    return OneFrameImageStreamCompleter(() async {
      if (fail) throw StateError('decode failed');
      final codec = await decode(await ui.ImmutableBuffer.fromUint8List(bytes));
      return ImageInfo(image: (await codec.getNextFrame()).image);
    }());
  }
}
