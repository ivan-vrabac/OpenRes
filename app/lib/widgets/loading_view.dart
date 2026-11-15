import 'package:flutter/material.dart';

import '../branding.dart';
import 'picture_cache.dart';

/// The one loading look (owner 2026-11-15): a black screen with the logo exactly in the middle, always the
/// same size, and the bar under it. The start screen and the loading screen shown on a return to the app both
/// use it, so one cannot be told from the other. [below] replaces the bar (the start screen's "no connection").
class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.below});
  final Widget? below;

  static const double logoSize = 96;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: Colors.black,
        child: Stack(children: [
          if (Branding.logoAsset.isNotEmpty)
            const Center(child: Image(image: AssetImage(Branding.logoAsset), width: logoSize, height: logoSize)),
          // under the logo, without moving it: the logo stays in the exact middle
          Center(child: Padding(
            padding: const EdgeInsets.only(top: logoSize + 2 * 150),
            child: SizedBox(height: 150, child: Align(alignment: Alignment.topCenter, child: below ?? const _Bar())),
          )),
        ]),
      );
}

class _Bar extends StatelessWidget {
  const _Bar();
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<double>(
        valueListenable: picturesProgress,
        // only while something is loading (owner 2026-11-15): with everything there (the check on a return to the
        // app, and the last moment of the start) the screen is the logo alone, never a bar at 100 %
        builder: (_, done, __) => done >= 1 ? const SizedBox.shrink() : Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(width: 220, child: ClipRRect(borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: done <= 0 ? null : done, minHeight: 6))),
          const SizedBox(height: 8),
          Text('${(done * 100).round()}%',
              // nothing inherited: the start screen sits inside a page and the loading screen above the pages, and
              // inherited styles made the same number look different in the two (owner 2026-11-15)
              textScaler: TextScaler.noScaling,
              style: const TextStyle(inherit: false, fontFamily: 'NotoSans', fontSize: 13, height: 1.2,
                  letterSpacing: 0, color: Colors.white70, fontWeight: FontWeight.w400,
                  decoration: TextDecoration.none)),
        ]),
      );
}
