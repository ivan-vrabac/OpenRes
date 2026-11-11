import 'package:flutter_test/flutter_test.dart';
import 'package:openres/services/mock_guard.dart';

void main() {
  setUp(MockGuard.reset);

  test('one simulated fix never locks anybody', () {
    final t = DateTime(2026, 11, 11, 12);
    expect(MockGuard.fix(mock: true, reviewer: false, now: t), isFalse);
    expect(MockGuard.detected.value, isFalse);
  });

  test('a lock needs three simulated fixes over thirty seconds', () {
    final t = DateTime(2026, 11, 11, 12);
    MockGuard.fix(mock: true, reviewer: false, now: t);
    MockGuard.fix(mock: true, reviewer: false, now: t.add(const Duration(seconds: 10)));
    expect(MockGuard.fix(mock: true, reviewer: false, now: t.add(const Duration(seconds: 20))), isFalse,
        reason: 'three fixes but not thirty seconds yet');
    expect(MockGuard.fix(mock: true, reviewer: false, now: t.add(const Duration(seconds: 31))), isTrue);
    expect(MockGuard.detected.value, isTrue);
  });

  test('the lock clears on the first real fix', () {
    final t = DateTime(2026, 11, 11, 12);
    for (var i = 0; i < 4; i++) {
      MockGuard.fix(mock: true, reviewer: false, now: t.add(Duration(seconds: 10 * i)));
    }
    expect(MockGuard.detected.value, isTrue);
    MockGuard.fix(mock: false, reviewer: false, now: t.add(const Duration(seconds: 60)));
    expect(MockGuard.detected.value, isFalse);
  });

  test('the store reviewers are never locked', () {
    final t = DateTime(2026, 11, 11, 12);
    for (var i = 0; i < 10; i++) {
      MockGuard.fix(mock: true, reviewer: true, now: t.add(Duration(seconds: 10 * i)));
    }
    expect(MockGuard.detected.value, isFalse);
    expect(kReviewAccounts, containsAll(<String>['PlayReview', 'AppleReview']));
  });
}
