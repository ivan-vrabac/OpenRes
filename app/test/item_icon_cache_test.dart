import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openres/widgets/async_view.dart';

/// The item icons must ask for the same decoded copy the preload keeps (widgets/picture_cache.dart pins the
/// pictures at kSmallPicturePx). Asked for at full size they were never the kept picture: Market and Storage
/// decoded them again after every return to the app (owner 2026-11-15).
void main() {
  for (final hex in [false, true]) {
    testWidgets('an item icon uses the small kept copy (hex: $hex)', (tester) async {
      await tester.pumpWidget(Directionality(
          textDirection: TextDirection.ltr, child: Center(child: GameItemIcon('wood', size: 44, hex: hex))));
      final image = tester.widget<Image>(find.byType(Image)).image;
      expect(image, isA<ResizeImage>());
      final resized = image as ResizeImage;
      expect(resized.width, kSmallPicturePx);
      expect(resized.height, isNull);
      expect(resized.imageProvider, const ExactAssetImage('assets/game/items/wood.png'));
    });
  }
}
