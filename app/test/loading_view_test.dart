import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openres/widgets/loading_view.dart';

/// The logo is in the middle of the display whatever box the loading screen is given (owner 2026-11-15: the
/// start screen and the loading screen on a return must show it in exactly the same place).
void main() {
  Future<Offset> logoCentre(WidgetTester tester, EdgeInsets inset) async {
    await tester.pumpWidget(MaterialApp(home: Padding(padding: inset, child: const LoadingView())));
    await tester.pump();
    // the box that holds the logo in its middle (the logo's file is not set in tests)
    return tester.getCenter(find.descendant(of: find.byType(LoadingView), matching: find.byType(Stack)));
  }

  testWidgets('the logo does not move when the box is inset', (tester) async {
    final display = tester.view.physicalSize / tester.view.devicePixelRatio;
    final full = await logoCentre(tester, EdgeInsets.zero);
    final inset = await logoCentre(tester, const EdgeInsets.only(top: 31, bottom: 48, left: 7));
    expect(full, Offset(display.width / 2, display.height / 2));
    expect(inset, full);
  });
}
