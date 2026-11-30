import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;

/// Translations for what the server sends (T3) and the game's terms (T4). The files are bundled in
/// assets/i18n: server_<lang>.json (message keys) and glossary_<lang>.json (item, plant, operation,
/// education and campus names by id). English is the fallback: the server's own English text is
/// shown whenever a key has no translation.
class ServerText {
  ServerText._();

  /// The languages we ship a file for (the code in the file name).
  static const supported = ['cs', 'de', 'es', 'fr', 'hi', 'hr', 'it', 'ja', 'ko', 'nl', 'pl', 'pt-BR', 'ru',
      'sr-Cyrl', 'tr', 'zh-Hans'];

  static String _code = 'en';
  static String get code => _code;
  static Map<String, String> _messages = const {};
  static Map<String, dynamic> _glossary = const {};

  /// Pick the language for a device locale (en when none of ours matches).
  static String codeFor(Locale locale) {
    final lang = locale.languageCode;
    final script = locale.scriptCode;
    if (lang == 'pt') return 'pt-BR';
    if (lang == 'zh') return 'zh-Hans';
    if (lang == 'sr') return 'sr-Cyrl';
    if (supported.contains(lang)) return lang;
    if (script == 'Cyrl' && lang == 'sr') return 'sr-Cyrl';
    return 'en';
  }

  /// Loads one language. A missing or broken file leaves English in place, so this never fails.
  static Future<void> load(String code) async {
    _code = code;
    _messages = const {};
    _glossary = const {};
    if (code == 'en') return;
    try {
      final doc = jsonDecode(await rootBundle.loadString('assets/i18n/server_$code.json')) as Map<String, dynamic>;
      _messages = {for (final e in ((doc['entries'] as Map?) ?? const {}).entries) e.key: '${e.value}'};
    } catch (_) {}
    try {
      _glossary = jsonDecode(await rootBundle.loadString('assets/i18n/glossary_$code.json')) as Map<String, dynamic>;
    } catch (_) {}
  }

  /// The text for a server answer: the translation of its key with its values filled in, else the
  /// English text the server sent.
  static String message(Map<String, Object?> answer, String english) {
    final key = answer['key'];
    final template = key is String ? _messages[key] : null;
    if (template == null) return english;
    var text = template;
    final params = answer['params'];
    if (params is Map) {
      params.forEach((k, v) => text = text.replaceAll('{$k}', '$v'));
    }
    return text;
  }

  /// A game term by id, e.g. term('items', 'sugar_beet', 'Sugar beet'). English when untranslated.
  static String term(String section, String id, String english) {
    final part = _glossary[section];
    if (part is Map && part[id] is String) return part[id] as String;
    return english;
  }
}
