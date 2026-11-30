import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../branding.dart';
import 'picture_cache.dart';

/// The one loading look (owner 2026-11-15): a black screen with the logo exactly in the middle of the DISPLAY,
/// always the same size. The start screen and the loading screen shown on a return to the app both use it, so
/// one cannot be told from the other. The bar and the percentage show under the logo only while something is
/// loading. [below] replaces the bar (the start screen's "no connection").
class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.below});
  final Widget? below;

  static const double logoSize = 96;
  static const double _room = 220;            // under (and, mirrored, over) the logo: the bar or the message

  @override
  Widget build(BuildContext context) {
    final view = View.of(context);
    final display = view.physicalSize / view.devicePixelRatio;
    return ColoredBox(
      color: Colors.black,
      // The logo is placed by the display, not by the box this screen gets: the start screen is a page, the
      // loading screen lies over the pages, and their boxes can differ by a system bar (owner 2026-11-15:
      // "no offset on any devices").
      child: _DisplayCentered(
        display: display,
        child: SizedBox(
          width: 320, height: logoSize + 2 * _room,
          child: Stack(alignment: Alignment.center, children: [
            if (Branding.logoAsset.isNotEmpty)
              const Image(image: AssetImage(Branding.logoAsset), width: logoSize, height: logoSize),
            Positioned(top: _room + logoSize + 72, left: 0, right: 0,
                child: Center(child: below ?? const _Bar())),
          ]),
        ),
      ),
    );
  }
}

/// Fills its box and paints its child so that the child's middle is the middle of the display.
class _DisplayCentered extends SingleChildRenderObjectWidget {
  const _DisplayCentered({required this.display, super.child});
  final Size display;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderDisplayCentered(display);

  @override
  void updateRenderObject(BuildContext context, covariant _RenderDisplayCentered renderObject) {
    renderObject.display = display;
  }
}

class _RenderDisplayCentered extends RenderShiftedBox {
  _RenderDisplayCentered(this._display) : super(null);

  Size _display;
  set display(Size value) {
    if (value == _display) return;
    _display = value;
    markNeedsLayout();
  }

  Offset _childOffset() {
    final c = child!;
    final origin = attached ? localToGlobal(Offset.zero) : Offset.zero;
    return Offset(_display.width / 2, _display.height / 2) - origin - c.size.center(Offset.zero);
  }

  @override
  void performLayout() {
    size = constraints.biggest;
    child?.layout(const BoxConstraints(), parentUsesSize: true);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final c = child;
    if (c == null) return;
    final at = _childOffset();
    (c.parentData! as BoxParentData).offset = at;       // taps (the "try again" button) land where it is drawn
    context.paintChild(c, offset + at);
  }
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
