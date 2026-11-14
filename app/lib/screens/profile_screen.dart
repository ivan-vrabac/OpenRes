import '../widgets/glass.dart' show tabPadding;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/player_provider.dart';
import '../services/game_api.dart';
import '../widgets/async_view.dart';
import '../widgets/picture_cache.dart' show kFlagPicturePx;
import '../widgets/report.dart';
import 'achievements_screen.dart';
import 'luxury_screen.dart' show fmtMass;
import '../v3/company.dart';

import '../app_colors.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/app_global.dart';
import '../l10n/server_text.dart';
/// Public profile of a player ([pid]), or your own statistics when [pid] is null.
class ProfileScreen extends StatefulWidget {
  final String? pid;
  final bool embedded; // shown inside a tab (no app bar)
  const ProfileScreen({super.key, this.pid, this.embedded = false});

  static Future<void> open(BuildContext context, String pid) => Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProfileScreen(pid: pid)));

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _p;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    final r = await GameApi.call('/api/v1/social/profile', context.read<PlayerProvider>().sid,
        {'pid': widget.pid});
    if (!mounted) return;
    setState(() {
      _loading = false;
      if (r.ok) {
        _p = r.get<Map<String, dynamic>>('profile');
      } else {
        _error = r.message;
      }
    });
  }

  /// One stat tile; every tile has the same height, an icon and a one-line label (owner 2026-10-31:
  /// the tiles had different heights and gaps).
  Widget _stat(String label, String value, IconData? icon, {Widget? mark}) => Expanded(
        child: Container(
          height: 72,
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            mark ?? Icon(icon, size: 16, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 2),
            FittedBox(fit: BoxFit.scaleDown,
                child: Text(value, maxLines: 1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
            const SizedBox(height: 2),
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 10, color: AppColors.t54), textAlign: TextAlign.center),
          ]),
        ),
      );

  /// A rounded card around a section.
  Widget _card(Widget child, {String? title}) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
        child: title == null ? child : Column(children: [
          Text(title.toUpperCase(), style: TextStyle(fontSize: 11, color: AppColors.t38, letterSpacing: 1.2)),
          const SizedBox(height: 10),
          child,
        ]),
      );

  /// A small dark tag on a picture: "×12", "Lv 3".
  Widget _countTag(String text) => Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(8)),
        child: Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
      );

  /// A card with pictures in a centred grid, each with its name under it.
  Widget _gridSection(String title, dynamic list, Widget Function(Map<String, dynamic>) picture) {
    final items = (list as List? ?? const []).cast<Map<String, dynamic>>();
    if (items.isEmpty) return const SizedBox.shrink();
    return _card(title: title, Wrap(alignment: WrapAlignment.center, spacing: 12, runSpacing: 12, children: [
      for (final it in items)
        SizedBox(width: 72, child: Column(mainAxisSize: MainAxisSize.min, children: [
          picture(it),
          const SizedBox(height: 4),
          Text(ServerText.term(it.containsKey('key') ? 'plants' : 'items', '${it['key'] ?? it['item']}', it['name'] as String? ?? ''), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, color: AppColors.t70)),
        ])),
    ]));
  }

  @override
  Widget build(BuildContext context) {
    final body = AsyncView(
      loading: _loading,
      error: _error,
      onRetry: _load,
      builder: () {
        final p = _p!;
        final isMe = p['isMe'] == true;
        final ach = (p['achievements'] as List? ?? const []).cast<Map<String, dynamic>>();
        return RefreshIndicator(
          onRefresh: _load,
          child: ListView(padding: tabPadding(context, 12, underAppBar: !widget.embedded), children: [
            Row(children: [
              // country flag in place of an avatar (letter avatar only when no country is set)
              (p['country'] as String? ?? '').isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.asset('assets/images_countryflags/${(p['country'] as String).toLowerCase()}.png',
                          width: 52, height: 36, fit: BoxFit.cover, cacheWidth: kFlagPicturePx,
                          errorBuilder: (_, __, ___) => const Icon(Icons.flag_outlined, size: 36)),
                    )
                  : CircleAvatar(radius: 26, child: Text((p['name'] as String? ?? '?').characters.first.toUpperCase(),
                      style: const TextStyle(fontSize: 20))),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p['name'] as String? ?? '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(context.l10n.memberSince('${p['memberSince'] ?? '?'}'),
                    style: TextStyle(color: AppColors.t54, fontSize: 12)),
              ])),
              if (!isMe)
                IconButton(
                  tooltip: context.l10n.report,
                  icon: Icon(Icons.flag_outlined, color: AppColors.t38),
                  onPressed: () => reportPlayer(context, context.read<PlayerProvider>().sid, p['pid'] as String),
                ),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              _stat(context.l10n.campus, '${p['campusLevel'] ?? 0}', Icons.location_city),
              _stat(context.l10n.hexes, '${p['hexes'] ?? 0}', Icons.hexagon_outlined),
              _stat(tr.age, p['ageDays'] == null ? '?' : tr.daysShort('${p['ageDays']}'), Icons.cake_outlined),
            ]),
            Row(children: [
              _stat(context.l10n.valueH,'ꞓ${fmtQty(p['valuePerHour'] as num? ?? 0)}', Icons.trending_up),
              _stat(context.l10n.tantalum180m, fmtMass(p['tantalumMg'] as num? ?? 0), null,
                  mark: TaIcon(size: 16, color: Theme.of(context).colorScheme.primary)),
            ]),
            Row(children: [
              _stat(tr.overallRank, '#${p['rankPoints']}', Icons.emoji_events_outlined),
              _stat(tr.hexesRank, '#${p['rankHexes']}', Icons.leaderboard_outlined),
              _stat(context.l10n.tantalumRank, p['rankTantalum'] == null ? context.l10n.notAvailable : '#${p['rankTantalum']}',
                  Icons.workspace_premium_outlined),
            ]),
            // owner 2026-10-31: the Campus centred and bigger, hexes and plants as picture grids
            if (p['campusStage'] != null)
              _card(Column(children: [
                Image.asset(campusPicture((p['campusLevel'] as num).toInt()), width: 150, height: 156,
                    fit: BoxFit.contain, cacheWidth: 300),
                const SizedBox(height: 6),
                Text(context.l10n.campus2('${p['campusLevel']}'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                Text(stageLabel('${p['campusStage']}'), style: TextStyle(color: AppColors.t54, fontSize: 12)),
              ])),
            _gridSection(context.l10n.hexes, p['hexesByItem'], (it) => Stack(alignment: Alignment.bottomCenter, children: [
              HexPicture(itemPicture(it['item'] as String), size: 60),
              _countTag('×${it['count']}'),
            ])),
            _gridSection(context.l10n.plants, p['plants'], (it) => Stack(alignment: Alignment.bottomCenter, children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: GamePicture(plantPicture(it['key'] as String),
                  width: 60, height: 52, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(Icons.factory_outlined, size: 40, color: AppColors.t38))),
              _countTag(context.l10n.levelShort('${it['level']}')),
            ])),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.star, color: Colors.amber),
                title: Text(context.l10n.achievementsOutOf('${p['stars'] ?? ach.length}', '${p['maxStars'] ?? 39}')),
                trailing: FilledButton.tonal(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => AchievementsScreen(pid: isMe ? null : p['pid'] as String?,
                            name: isMe ? null : p['name'] as String?))),
                    child: Text(context.l10n.view)),
              ),
            ),
          ]),
        );
      },
    );
    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(toolbarHeight: 40, title: Text(context.l10n.company)),
      body: body,
    );
  }
}
