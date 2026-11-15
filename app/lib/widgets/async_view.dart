import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../constants.dart' show suffixed, trimDec;
import 'hex_tiles.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/app_global.dart';

/// Clips to the flat-top hex of the map's hexes (centred; a square box shows it full width).
class HexClipper extends CustomClipper<Path> {
  const HexClipper();
  @override
  Path getClip(Size size) => HexTiles.hexPath(size.width / 2, size.height / 2, size.width / 2);
  @override
  bool shouldReclip(covariant CustomClipper<Path> _) => false;
}

/// Small pictures are decoded this wide (owner 2026-11-06: an icon is about 115 px on a phone; the
/// pictures are 256 px): a quarter of the memory, and the size widgets/picture_cache.dart keeps ready.
const kSmallPicturePx = 128;
/// The pictures shown large: the Production plant cards and the Tantalum picture (campuses use kCampusPicturePx).
const kBigPicturePx = 360;

/// [px] screen pixels wide: decode at [kSmallPicturePx] when that is enough, else at full size (null).
/// One of the game's pictures at a kept size. `ExactAssetImage` names the file itself, so finding the kept
/// copy never waits for Flutter's asset index: the system's memory warning empties that index, and with
/// `Image.asset` every icon then appeared a moment late after a return to the app (2026-11-15).
ImageProvider gamePictureProvider(String path, int cacheWidth) =>
    ResizeImage.resizeIfNeeded(cacheWidth, null, ExactAssetImage(path));

int? pictureCacheWidth(double px) => px <= kSmallPicturePx ? kSmallPicturePx : null;

/// One of the game's pictures (items, plants, operations, land), like `Image.asset`, but drawn small it uses
/// the small decoded copy (kSmallPicturePx) that widgets/picture_cache.dart keeps ready: it shows at once
/// and takes a quarter of the memory (owner 2026-11-06). Without a size it is decoded in full.
class GamePicture extends StatelessWidget {
  final String path;
  final double? width, height;
  final BoxFit? fit;
  final ImageErrorWidgetBuilder? errorBuilder;
  /// The decoded width: small for icons (the default), kBigPicturePx for the large ones. Each size is kept once.
  final int cacheWidth;
  const GamePicture(this.path, {super.key, this.width, this.height, this.fit, this.errorBuilder,
      this.cacheWidth = kSmallPicturePx});

  @override
  Widget build(BuildContext context) {
    // one decoded size per picture (owner 2026-11-14): the same size the preload keeps for it
    return Image(image: gamePictureProvider(path, cacheWidth), width: width, height: height, fit: fit,
        gaplessPlayback: true, errorBuilder: errorBuilder);
  }
}

/// A picture cut to the hex shape, like the hexes on the map (owner 2026-10-31: hex pictures
/// everywhere a hex is meant: picker, leaderboard, company sheet).
class HexPicture extends StatelessWidget {
  final String asset;
  final double size;
  const HexPicture(this.asset, {super.key, this.size = 28});

  @override
  Widget build(BuildContext context) => CustomPaint(
        foregroundPainter: const _HexOutline(),
        child: SizedBox(
        width: size, height: size * 0.866,
        child: ClipPath(
          clipper: const HexClipper(),
          // the small decoded copy the preload keeps (2026-11-15): at full size it was never the kept picture
          child: Transform.scale(scale: 1.1, child: Image(image: gamePictureProvider(asset, kSmallPicturePx),
              fit: BoxFit.cover, gaplessPlayback: true,
              errorBuilder: (_, __, ___) => Icon(Icons.hexagon_outlined, size: size * 0.8, color: AppColors.t38))),
        ),
      ),
      );
}
/// A thin edge around a hex: on a pure black background dark pictures would melt into it.
class _HexOutline extends CustomPainter {
  const _HexOutline();

  @override
  void paint(Canvas canvas, Size size) => canvas.drawPath(const HexClipper().getClip(size), Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1
    ..color = Colors.white30);

  @override
  bool shouldRepaint(_HexOutline old) => false;
}

/// Consistent loading / error / empty states for screens backed by a server call.
class AsyncView extends StatelessWidget {
  final bool loading;
  final String? error;
  final bool empty;
  final String emptyText;
  final IconData emptyIcon;
  final VoidCallback? onRetry;
  final Widget Function() builder;

  const AsyncView({
    super.key,
    required this.loading,
    required this.builder,
    this.error,
    this.empty = false,
    this.emptyText = '',
    this.emptyIcon = Icons.inbox_outlined,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    if (error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
            const SizedBox(height: 12),
            Text(error!, textAlign: TextAlign.center, style: TextStyle(color: AppColors.t70)),
            if (onRetry != null) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh, size: 16),
                  label: Text(context.l10n.retry)),
            ],
          ]),
        ),
      );
    }
    if (empty) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(emptyIcon, color: Colors.white24, size: 48),
          const SizedBox(height: 12),
          Text(emptyText.isEmpty ? tr.nothingHereYet : emptyText, textAlign: TextAlign.center, style: TextStyle(color: AppColors.t54)),
        ]),
      );
    }
    return builder();
  }
}

/// Item image by item id (same asset convention as the rest of the app), with a fallback icon.
/// The picture of a 0.2.3 item (text key, app/assets/game/items).
/// The Tantalum-180m mark, written like the isotope: a small raised "180m" before "Ta" (owner
/// 2026-10-31: instead of the diamond icon). Sized like an Icon of [size].
class TaIcon extends StatelessWidget {
  final double size;
  final Color? color;
  const TaIcon({super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? AppColors.fg;
    return SizedBox(
      width: size * 1.3, height: size,
      child: FittedBox(
        child: Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Text('180m', style: TextStyle(fontSize: 8, height: 1, fontWeight: FontWeight.w700, color: c)),
          ),
          Text(context.l10n.ta, style: TextStyle(fontSize: 18, height: 1.1, fontWeight: FontWeight.w800, color: c)),
        ]),
      ),
    );
  }
}

class GameItemIcon extends StatelessWidget {
  final String item;
  final double size;
  final bool hex;           // cut to the hex shape (things made on hexes)
  const GameItemIcon(this.item, {super.key, this.size = 28, this.hex = false});

  @override
  Widget build(BuildContext context) => item == 'electricity'
      // electricity is a lightning bolt everywhere (owner 2026-10-31), not a picture
      ? SizedBox(width: size, height: size, child: Icon(Icons.bolt, size: size, color: Colors.amberAccent))
      // owner 2026-11-13: goods that are not made on hexes are squares with rounded edges (hexes stay hexes)
      : hex ? HexPicture('assets/game/items/$item.png', size: size) : ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: Image(
          image: gamePictureProvider('assets/game/items/$item.png', kSmallPicturePx),   // the copy the preload keeps
          width: size, height: size, fit: BoxFit.contain, gaplessPlayback: true,
          errorBuilder: (_, __, ___) => Icon(Icons.inventory_2_outlined, size: size * 0.8, color: AppColors.t38),
        ),
      );
}

/// The credits mark wherever credits are shown: a plain icon like the Campus one (owner 2026-10-31;
/// it was a drawn coin picture). Red when the player can't afford it.
class CreditsIcon extends StatelessWidget {
  final double size;
  final bool ok;
  final Color? color;
  const CreditsIcon({super.key, this.size = 16, this.ok = true, this.color});
  @override
  Widget build(BuildContext context) => Icon(Icons.toll, size: size,
      color: ok ? (color ?? AppColors.t54) : Colors.redAccent.withValues(alpha: 0.85));
}

String fmtCredits(num v) {
  if (!v.isFinite) return 'ꞓ${suffixed(v, 0)}';
  final a = v.abs();
  final s = a >= 1e6 ? suffixed(v, 2, from: 1e6)!
      : a >= 1e4 ? '${trimDec((v / 1e3).toStringAsFixed(1))}k'
      : v.round().toString();
  return 'ꞓ$s';
}

String fmtQty(num v) {
  if (!v.isFinite) return suffixed(v, 0)!;
  final a = v.abs();
  if (a >= 1e6) return suffixed(v, 2, from: 1e6)!;
  if (a >= 1e4) return '${trimDec((v / 1e3).toStringAsFixed(1))}k';
  return v == v.roundToDouble() ? v.round().toString() : trimDec(v.toStringAsFixed(2));
}
