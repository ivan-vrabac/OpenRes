import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

/// Runs before every test file: the app's `tr` getter reads the navigator key, which needs the widgets binding.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await testMain();
}
