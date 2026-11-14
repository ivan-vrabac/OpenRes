import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_colors.dart';
import '../services/game_api.dart';
import '../widgets/popups.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/app_global.dart';
import '../l10n/language_sheet.dart';
import '../l10n/server_text.dart';

/// Terms of use and privacy policy (owner 2026-10-25). The texts come from the server
/// (server/legal/*.md) so they can change without an app update. When their version is new to
/// this phone, the app shows them on start: accept and play, or decline and the app closes.
class Legal {
  static Map<String, dynamic>? _doc;

  /// {version, terms, privacy}, or null when the server can't be reached.
  static Future<Map<String, dynamic>?> load() async {
    if (_doc != null) return _doc;
    final r = await GameApi.call('/api/v1/legal', '');
    if (r.ok) _doc = r.data;
    return _doc;
  }

  /// The translated text for the app's language (assets/legal/<kind>_<code>.md), or null: English then.
  static Future<String?> translated(String kind) async {
    final code = ServerText.code;
    if (code == 'en') return null;
    try {
      return await rootBundle.loadString('assets/legal/${kind}_$code.md');
    } catch (_) {
      return null;
    }
  }

  /// The placeholder values the server sent with the legal text (version, operator, contact).
  static Map<String, String> valuesOf(Map<String, dynamic> doc) {
    final v = (doc['values'] as Map?) ?? const {};
    return {
      'version': '${doc['version'] ?? ''}',
      'operator': '${v['operator'] ?? ''}',
      'contact': '${v['contact'] ?? ''}',
    };
  }

  static Future<String?> accepted() async => (await SharedPreferences.getInstance()).getString('legal_accepted');

  /// Let the server know this account accepted (kept as proof; harmless to repeat).
  static Future<void> report(String sid) async {
    final v = await accepted();
    if (v != null && sid.isNotEmpty) await GameApi.call('/api/v1/legal/accept', sid, {'version': v});
  }

  /// True when the player may go on (accepted now or before). Declining closes the app.
  static Future<bool> ensure(BuildContext context) async {
    final doc = await load();
    final had = await accepted();
    if (doc == null) return had != null;          // offline: whoever accepted before may play
    if (had == doc['version']) return true;
    if (!context.mounted) return false;
    final ok = await Navigator.of(context).push<bool>(MaterialPageRoute(
        fullscreenDialog: true, builder: (_) => _AcceptScreen(doc: doc, update: had != null)));
    if (ok == true) {
      await (await SharedPreferences.getInstance()).setString('legal_accepted', doc['version'] as String);
      return true;
    }
    await SystemNavigator.pop();                  // declined: the app closes
    return false;
  }

  /// More › Terms of use / Privacy policy.
  static Future<void> show(BuildContext context, {required bool privacy}) async {
    final doc = await load();
    if (!context.mounted) return;
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => Scaffold(
          appBar: AppBar(toolbarHeight: 36, title: Text(privacy ? context.l10n.privacyPolicy : context.l10n.termsOfUse),
              actions: [IconButton(icon: const Icon(Icons.language), onPressed: () => showLegalLanguageDialog(context))]),
          body: doc == null
              ? Center(child: Text(context.l10n.couldNotReachTheServer, style: TextStyle(color: AppColors.t54)))
              : LegalPane(kind: privacy ? 'privacy' : 'terms', english: doc[privacy ? 'privacy' : 'terms'] as String, values: Legal.valuesOf(doc)),
        )));
  }
}

class _AcceptScreen extends StatelessWidget {
  final Map<String, dynamic> doc;
  final bool update;
  const _AcceptScreen({required this.doc, required this.update});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(update ? context.l10n.updatedTerms : context.l10n.beforeYouPlay, style: const TextStyle(fontSize: 17)),
            // the language can be changed here too, before the player agrees (owner 2026-11-14)
            actions: [IconButton(icon: const Icon(Icons.language), onPressed: () => showLegalLanguageDialog(context))],
            bottom: TabBar(tabs: [Tab(text: context.l10n.termsOfUse), Tab(text: context.l10n.privacyPolicy)]),
          ),
          body: TabBarView(children: [
            LegalPane(kind: 'terms', english: doc['terms'] as String, values: Legal.valuesOf(doc)),
            LegalPane(kind: 'privacy', english: doc['privacy'] as String, values: Legal.valuesOf(doc)),
          ]),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(context.l10n.byTappingIAgreeYouAccept,
                    textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.t54)),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(child: OutlinedButton(
                      onPressed: () => popIfCurrent(context, false), child: Text(tr.iDontAgree))),
                  const SizedBox(width: 12),
                  Expanded(child: FilledButton(
                      onPressed: () => popIfCurrent(context, true), child: Text(context.l10n.iAgree))),
                ]),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// One legal text: the app's language when a translation exists, else English. The English text is the
/// binding one (owner 2026-11-14), so the player can always switch to it and the notice says so.
class LegalPane extends StatefulWidget {
  final String kind;
  final String english;
  final Map<String, String> values;     // {version, operator, contact}: the translations' placeholders
  const LegalPane({super.key, required this.kind, required this.english, required this.values});

  @override
  State<LegalPane> createState() => _LegalPaneState();
}

String _fill(String text, Map<String, String> v) => text
    .replaceAll('{version}', v['version'] ?? '')
    .replaceAll('{operator}', v['operator'] ?? '')
    .replaceAll('{contact}', v['contact'] ?? '');

class _LegalPaneState extends State<LegalPane> {
  late final Future<String?> _translation = Legal.translated(widget.kind);
  bool _english = false;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _translation,
      builder: (context, snap) {
        final tr = snap.data == null ? null : _fill(snap.data!, widget.values);
        final showEnglish = _english || tr == null;
        return Column(children: [
          if (tr != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: false, label: Text(context.l10n.legalYourLanguage)),
                  ButtonSegment(value: true, label: Text(context.l10n.legalEnglish)),
                ],
                selected: {showEnglish},
                onSelectionChanged: (s) => setState(() => _english = s.first),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(context.l10n.legalEnglishNotice,
                textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.t54)),
          ),
          Expanded(child: LegalText(showEnglish ? widget.english : tr)),
        ]);
      },
    );
  }
}

/// A small Markdown subset: # title, ## heading, "- " bullets, **bold**, paragraphs.
class LegalText extends StatelessWidget {
  final String md;
  const LegalText(this.md, {super.key});

  static List<TextSpan> _inline(String s, TextStyle base) {
    final out = <TextSpan>[];
    final parts = s.split('**');
    for (var i = 0; i < parts.length; i++) {
      if (parts[i].isEmpty) continue;
      out.add(TextSpan(text: parts[i], style: i.isOdd ? base.copyWith(fontWeight: FontWeight.bold) : base));
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final body = TextStyle(fontSize: 13.5, height: 1.45, color: AppColors.t70);
    final blocks = <Widget>[];
    for (final raw in md.split(RegExp(r'\n\s*\n'))) {
      final b = raw.trim();
      if (b.isEmpty) continue;
      if (b.startsWith('# ')) {
        blocks.add(Padding(padding: const EdgeInsets.only(bottom: 6),
            child: Text(b.substring(2), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))));
      } else if (b.startsWith(context.l10n.warning)) {
        // the real-world safety warning at the top of the terms (owner 2026-11-07): it must stand out
        blocks.add(Padding(padding: const EdgeInsets.only(top: 6, bottom: 6),
            child: Row(children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 24),
              const SizedBox(width: 8),
              Expanded(child: Text(b.substring(3), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                  color: Colors.amber))),
            ])));
      } else if (b.startsWith('## ')) {
        blocks.add(Padding(padding: const EdgeInsets.only(top: 10, bottom: 4),
            child: Text(b.substring(3), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold))));
      } else if (b.startsWith('- ')) {
        for (final item in b.split(RegExp(r'\n(?=- )'))) {
          blocks.add(Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('•  ', style: body),
              Expanded(child: Text.rich(TextSpan(children: _inline(item.substring(2).replaceAll('\n', ' '), body)))),
            ]),
          ));
        }
      } else {
        blocks.add(Padding(padding: const EdgeInsets.only(bottom: 8),
            child: Text.rich(TextSpan(children: _inline(b.replaceAll('\n', ' '), body)))));
      }
    }
    return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 24), children: blocks);
  }
}
