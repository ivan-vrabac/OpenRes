import 'package:flutter/foundation.dart';

/// The store reviewers (owner 2026-11-11): they may use a simulated location, so the cheating screen never shows
/// for them. The same two names are excused from the server's travel check (econ.REVIEW_ACCOUNTS).
const kReviewAccounts = {'PlayReview', 'AppleReview'};

/// The "Cheating Not Allowed" lock (owner 2026-11-11): while it is on, the whole app is locked, the tutorial too.
///
/// False positives are never acceptable, so the lock needs proof: a position flagged as simulated on at least
/// [kMockFixesNeeded] fixes spread over [kMockSeconds] seconds. One odd fix never locks anybody, and the lock
/// clears on the first real fix (the phone's own GPS, not simulated).
class MockGuard {
  static const kMockFixesNeeded = 3;
  static const kMockSeconds = 30;
  static final detected = ValueNotifier<bool>(false);
  static int _fixes = 0;
  static DateTime? _since;

  /// Called for every position fix. [reviewer] = the signed-in company is a store reviewer account.
  /// Returns true when the lock was just switched on (so the server can be told once).
  static bool fix({required bool mock, required bool reviewer, DateTime? now}) {
    now ??= DateTime.now();
    if (reviewer) return false;
    if (!mock) {
      _fixes = 0;
      _since = null;
      detected.value = false;
      return false;
    }
    _since ??= now;
    _fixes++;
    if (!detected.value && _fixes >= kMockFixesNeeded && now.difference(_since!).inSeconds >= kMockSeconds) {
      detected.value = true;
      return true;
    }
    return false;
  }

  /// Tests and sign-out.
  static void reset() {
    _fixes = 0;
    _since = null;
    detected.value = false;
  }
}
