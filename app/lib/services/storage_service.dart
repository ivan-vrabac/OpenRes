import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _keyHid            = 'hid';
  static const _keySid            = 'sid';
  static const _keyMuted          = 'chat_muted_hids';
  static const _keyBlocked        = 'chat_blocked_hids';
  static const _keyCloudOpacity   = 'res_cloud_opacity';
  static const _keySignedOut      = 'signed_out';
  static const _keyTutorial       = 'tutorial_step';

  static Future<double> getCloudOpacity() async {
    final p = await SharedPreferences.getInstance();
    return (p.getDouble(_keyCloudOpacity) ?? 0.35).clamp(0.10, 0.90);
  }

  static Future<void> saveCloudOpacity(double v) async {
    final p = await SharedPreferences.getInstance();
    await p.setDouble(_keyCloudOpacity, v.clamp(0.10, 0.90));
  }

  /// Server-signed session token (see server/auth.py).
  static Future<String?> getSid() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_keySid);
  }

  /// A fresh session from the server (sliding window): the same player, a later date. Kept for the next start.
  static Future<void> renewSid(String sid) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_keySid, sid);
  }

  static Future<void> saveSession(String hid, String sid) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_keyHid, hid);
    await p.setString(_keySid, sid);
  }

  /// The tutorial: 0 not seen, 2 all of it (1: the old welcome only, the game part is still to come).
  static Future<int> getTutorial() async {
    final p = await SharedPreferences.getInstance();
    return p.getInt(_keyTutorial) ?? 0;
  }

  static Future<void> saveTutorial(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_keyTutorial, v);
  }

  /// The guided tutorial's checkpoint: the title of the card the player is on (null: not running).
  static Future<String?> getTutorialAt() async => (await SharedPreferences.getInstance()).getString('tutorial_at');

  static Future<void> saveTutorialAt(String? title) async {
    final p = await SharedPreferences.getInstance();
    title == null ? await p.remove('tutorial_at') : await p.setString('tutorial_at', title);
  }

  /// The player signed out: no sign-in without a tap until they sign in again.
  static Future<bool> getSignedOut() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_keySignedOut) ?? false;
  }

  static Future<void> saveSignedOut(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_keySignedOut, v);
  }

  /// Signs out: forgets both the player ID and the session.
  static Future<void> clearHid() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_keyHid);
    await p.remove(_keySid);
  }

  static Future<Set<String>> getMutedHids() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(_keyMuted) ?? []).toSet();
  }

  static Future<void> saveMutedHids(Set<String> hids) async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_keyMuted, hids.toList());
  }

  static Future<Set<String>> getBlockedHids() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(_keyBlocked) ?? []).toSet();
  }

  static Future<void> saveBlockedHids(Set<String> hids) async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_keyBlocked, hids.toList());
  }
}
