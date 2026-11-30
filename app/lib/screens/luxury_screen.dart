import '../constants.dart' show fmtMass;
export '../constants.dart' show fmtMass;
import '../widgets/glass.dart' show tabPadding;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../models/player_provider.dart';
import '../services/kept.dart';
import '../v3/company.dart';
import '../widgets/async_view.dart' show TaIcon, kBigPicturePx;
import '../widgets/cards.dart';
import '../l10n/l10n_ext.dart';

/// Luxury: Tantalum-180m, the rarest material in the game (only produced, never sold), what the
/// company holds and has made, and the leaderboard of everything ever produced (/api/v3/luxury).
class LuxuryScreen extends StatefulWidget {
  const LuxuryScreen({super.key});
  @override
  State<LuxuryScreen> createState() => _LuxuryScreenState();
}

class _LuxuryScreenState extends State<LuxuryScreen> {
  Map<String, dynamic>? _data;
  String? _error;

  // the last answer, shown at once (owner 2026-11-07: the tab showed a spinner first)
  String get _keptKey => Kept.key(context.read<PlayerProvider>().player?.hid ?? '', 'luxury');

  @override
  void initState() {
    super.initState();
    _data = Kept.now(_keptKey);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_data == null) {
        final d = await Kept.fromDisk(_keptKey);
        if (mounted && d != null && _data == null) setState(() => _data = d);
      }
      if (mounted) _load();
    });
  }

  Future<void> _load() async {
    final r = await context.read<Company>().call('/api/v3/luxury');
    if (!mounted) return;
    if (r.ok) Kept.save(_keptKey, r.data);
    setState(() {
      if (r.ok) {
        _data = r.data;
        _error = null;
      } else {
        _error = r.message ?? context.l10n.couldNotLoad;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop == true;
    final d = _data;
    return Scaffold(
      appBar: canPop ? AppBar(toolbarHeight: 44, title: Text(context.l10n.tantalum)) : null,
      body: d == null
          ? Center(child: _error == null
              ? const CircularProgressIndicator()
              : Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(_error!, style: TextStyle(color: AppColors.t54)),
                  const SizedBox(height: 8),
                  FilledButton(onPressed: _load, child: Text(context.l10n.tryAgain)),
                ]))
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(padding: tabPadding(context, 12, underAppBar: canPop), children: [
                Center(child: Image.asset(itemPicture('ta180m'), height: 170, fit: BoxFit.contain, cacheWidth: kBigPicturePx,
                    errorBuilder: (_, __, ___) => TaIcon(size: 100, color: AppColors.accent))),
                const SizedBox(height: 8),
                Text(context.l10n.tantalum180m, textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(context.l10n.theRarestNaturalIsotopeWeKnow2,
                    textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.t60)),
                const SizedBox(height: 14),
                Row(children: [
                  StatTile(fmtMass(d['heldMg'] as num), context.l10n.youHave, color: AppColors.accent),
                  const SizedBox(width: 8),
                  // owner 2026-11-07: two tiles; what was made in total is the leaderboard's number below
                  StatTile(fmtMass(d['investedMg'] as num), context.l10n.inResearch),
                ]),
                const SizedBox(height: 18),
                Text(context.l10n.mostEverMade),
                if ((d['top'] as List).isEmpty)
                  Panel(child: Text(context.l10n.noOneHasMadeAnyYet,
                      textAlign: TextAlign.center, style: TextStyle(color: AppColors.t54)))
                else
                  RowGroup([
                    for (final t in (d['top'] as List).cast<Map<String, dynamic>>())
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Row(children: [
                          const Icon(Icons.emoji_events, color: Colors.amber, size: 24),   // the record holder
                          const SizedBox(width: 12),
                          Expanded(child: Text(t['name'] as String? ?? '', overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: t['you'] == true ? FontWeight.bold : FontWeight.normal,
                                  color: t['you'] == true ? AppColors.accent : null))),
                          Text(fmtMass(t['mg'] as num), style: const TextStyle(fontWeight: FontWeight.bold)),
                        ]),
                      ),
                  ]),
                const SizedBox(height: 8),
                Text(context.l10n.theOneCompanyThatMadeThe,
                    style: TextStyle(fontSize: 11, color: AppColors.t38)),
              ]),
            ),
    );
  }
}
