import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../v3/company.dart';
import 'app_global.dart';
import 'language_sheet.dart';
import 'server_text.dart';
import '../services/seen.dart';

/// The language the app is shown in. null = the phone's language (the default; owner 2026-11-13).
final ValueNotifier<Locale?> appLocale = ValueNotifier<Locale?>(null);

/// The code the player picked (null = the phone's language). Shown as selected in the picker.
final ValueNotifier<String?> languageChoice = ValueNotifier<String?>(null);

const _prefKey = 'app_language';

/// Every language we ship: the code (in the file names), its own name, and the locale Flutter uses.
const kLanguages = <(String, String, Locale)>[
  ('en', 'English', Locale('en')),
  ('cs', 'Čeština', Locale('cs')),
  ('de', 'Deutsch', Locale('de')),
  ('es', 'Español', Locale('es')),
  ('fr', 'Français', Locale('fr')),
  ('hi', 'हिन्दी', Locale('hi')),
  ('hr', 'Hrvatski', Locale('hr')),
  ('it', 'Italiano', Locale('it')),
  ('ja', '日本語', Locale('ja')),
  ('ko', '한국어', Locale('ko')),
  ('nl', 'Nederlands', Locale('nl')),
  ('pl', 'Polski', Locale('pl')),
  ('pt-BR', 'Português (Brasil)', Locale('pt', 'BR')),
  ('ru', 'Русский', Locale('ru')),
  ('sr-Cyrl', 'Српски', Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Cyrl')),
  ('tr', 'Türkçe', Locale('tr')),
  ('zh-Hans', '简体中文', Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')),
];

/// The phone's language changed while the app runs. When the app follows the phone (no choice in the app),
/// the language follows it at once; the server's names follow at the next start (owner 2026-11-14).
class _PhoneLanguageWatch with WidgetsBindingObserver {
  @override
  void didChangeLocales(List<Locale>? locales) {
    if (languageChoice.value != null) return;                 // the player chose a language: nothing changes
    // close only when the phone's new language is a different one of ours (an unsupported one stays English)
    final now = ServerText.codeFor(PlatformDispatcher.instance.locale);
    if (now != ServerText.code) {
      ServerText.load(now);                                // the names follow the phone's language
      final ctx = appNavKey.currentContext;
      if (Company.active.value != null && ctx != null && ctx.mounted) showRestartNotice(ctx);
    }
  }
}

bool _watchingPhone = false;

/// Reads the saved choice at start-up (before the first screen). No choice saved = the phone's language.
Future<void> loadAppLanguage() async {
  if (!_watchingPhone) {
    _watchingPhone = true;
    WidgetsBinding.instance.addObserver(_PhoneLanguageWatch());
  }
  String? saved;
  try {
    saved = (await SharedPreferences.getInstance()).getString(_prefKey);
  } catch (_) {}
  languageChoice.value = saved;
  await _apply(saved);
}

/// Saves the choice and shows the app in that language. code null = the phone's language.
Future<void> setAppLanguage(String? code) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    if (code == null) {
      await prefs.remove(_prefKey);
    } else {
      await prefs.setString(_prefKey, code);
    }
  } catch (_) {}
  languageChoice.value = code;
  await _apply(code);
  Seen.report('lang:${ServerText.code}');          // every language of the game: a hidden achievement
}

Future<void> _apply(String? code) async {
  if (code == null) {
    // the phone's language, only when it is one of ours (ServerText and the strings use the same choice)
    final device = PlatformDispatcher.instance.locale;
    final shipped = ServerText.codeFor(device);
    await ServerText.load(shipped);
    appLocale.value = null;
    return;
  }
  final match = kLanguages.where((l) => l.$1 == code);
  await ServerText.load(code);
  appLocale.value = match.isEmpty ? null : match.first.$3;
}
