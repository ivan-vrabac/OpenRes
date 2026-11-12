// End-to-end check of the client API against a running dev server. Skipped unless
// API_BASE_URL is passed, e.g.:
//   flutter test test/api_e2e_test.dart --dart-define=API_BASE_URL=http://127.0.0.1:8000
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:openres/services/api_service.dart';

const _server = String.fromEnvironment('API_BASE_URL');

void main() {
  // only digits the name filter doesn't read as letters (1 → i, 3 → e, ...), so it never spells a rude word
  final rnd = Random();
  final name = 'E2E ${List.generate(12, (_) => rnd.nextBool() ? '2' : '6').join()}';

  // owner 2026-11-12: players sign in with Google, Apple or Game Center only; a password sign-in is for the
  // two store reviewer accounts, so for anyone else it is refused, and so is creating a company with one
  test('password sign-in and registration are refused for players', () async {
    final unknown = await ApiService.signIn(name, 'e2e-password');
    expect(unknown.sid, isNull);
    expect(unknown.error, isNotNull);

    final register = await ApiService.signIn(name, 'e2e-password', register: true);
    expect(register.sid, isNull);
    expect(register.error, isNotNull);
  }, skip: _server.isEmpty ? 'set --dart-define=API_BASE_URL to run' : false);
}
