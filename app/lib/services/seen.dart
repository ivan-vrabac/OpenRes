import '../v3/company.dart';
import 'game_api.dart';

/// What the player has looked at, for the hidden achievements (owner 2026-11-18): the picture credits, the terms,
/// the privacy policy and every language of the game. The server keeps each once; here once per run is enough.
class Seen {
  static final _sent = <String>{};

  /// [what]: `credits`, `terms`, `privacy` or `lang:<code>`.
  static Future<void> report(String what) async {
    final sid = Company.active.value?.sid;
    if (sid == null || sid.isEmpty || !_sent.add('$sid|$what')) return;
    try {
      final r = await GameApi.call('/api/v3/achievements/seen', sid, {'what': what});
      if (!r.ok) _sent.remove('$sid|$what');
    } catch (_) {
      _sent.remove('$sid|$what');
    }
  }
}
