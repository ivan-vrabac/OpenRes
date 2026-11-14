import 'package:flutter/material.dart';

import '../v3/company.dart';
import '../widgets/popups.dart';
import 'app_global.dart';

import 'app_language.dart';
import 'l10n_ext.dart';

/// Settings › Language: the phone's language (the default) or one of the languages we ship.
/// Picking one shows a spinner while its texts load, then the app is shown in that language.
Future<void> showLanguageSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheet) => ValueListenableBuilder<String?>(
      valueListenable: languageChoice,
      builder: (_, chosen, __) => SafeArea(
        child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(8, 12, 8, 16), children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Text(sheet.l10n.language, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: const Icon(Icons.phone_iphone),
            title: Text(sheet.l10n.languageDevice),
            selected: chosen == null,
            trailing: chosen == null ? const Icon(Icons.check) : null,
            onTap: () => _pick(sheet, null),
          ),
          for (final (code, name, _) in kLanguages)
            ListTile(
              title: Text(name),
              selected: chosen == code,
              trailing: chosen == code ? const Icon(Icons.check) : null,
              onTap: () => _pick(sheet, code),
            ),
        ]),
      ),
    ),
  );
}

/// Tells the player to restart the app: the language is saved and the new text shows at once; the server's
/// names follow at the next start (owner 2026-11-14: the restart popup stays).
Future<void> showRestartNotice(BuildContext context) {
  return showAppDialog<void>(
    context: context,
    builder: (d) => AlertDialog(
      content: Text(d.l10n.restartForLanguage),
      actions: [TextButton(onPressed: () => Navigator.of(d).pop(), child: Text(d.l10n.close))],
    ),
  );
}

Future<void> _pick(BuildContext sheet, String? code) async {
  final nav = Navigator.of(sheet);
  // saves the choice and applies it
  await setAppLanguage(code);
  if (nav.canPop()) nav.pop();   // the sheet
  // only in the game: the sign-in page loads the server's names after the player logs in (owner 2026-11-14)
  final ctx = appNavKey.currentContext;
  if (Company.active.value != null && ctx != null && ctx.mounted) await showRestartNotice(ctx);
}

/// The language choice on the Terms of Use and Privacy Policy screens: a short list in a dialog (owner 2026-11-14).
Future<void> showLegalLanguageDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (d) => ValueListenableBuilder<String?>(
      valueListenable: languageChoice,
      builder: (_, chosen, __) => AlertDialog(
        title: Text('${d.l10n.termsOfUse} / ${d.l10n.privacyPolicy}', style: const TextStyle(fontSize: 17)),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(shrinkWrap: true, children: [
            for (final (code, name, _) in kLanguages)
              ListTile(
                dense: true,
                title: Text(name),
                selected: chosen == code,
                trailing: chosen == code ? const Icon(Icons.check) : null,
                onTap: () async {
                  await setAppLanguage(code);
                  if (d.mounted) Navigator.of(d).pop();
                },
              ),
          ]),
        ),
      ),
    ),
  );
}
