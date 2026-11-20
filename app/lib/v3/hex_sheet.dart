import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../widgets/popups.dart';
import '../widgets/top_banner.dart';
import 'company.dart';
import '../widgets/async_view.dart' show GamePicture;
import '../constants.dart' show fmtNum;
import '../l10n/l10n_ext.dart';
import '../l10n/app_global.dart';

/// One of your hexes: product, quality, supervisor, lease (renew, cancel), switching product.
Future<void> showHexSheet(BuildContext context, int id) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ChangeNotifierProvider.value(value: context.read<Company>(), child: _HexSheet(id: id)),
    );

class _HexSheet extends StatefulWidget {
  const _HexSheet({required this.id});
  final int id;
  @override
  State<_HexSheet> createState() => _HexSheetState();
}

class _HexSheetState extends State<_HexSheet> {
  Map<String, dynamic>? _hex;
  bool _busy = false;

  Company get co => context.read<Company>();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final r = await co.call('/api/v3/hex/detail', {'id': widget.id});
    if (!mounted) return;
    if (!r.ok) {
      popIfCurrent(context);
      return AppNotify.show(context, r.message ?? context.l10n.hexNotFound, isError: true);
    }
    setState(() => _hex = (r.data['hex'] as Map).cast<String, dynamic>());
  }

  Future<void> _do(String path, Map<String, Object?> params, String done) async {
    setState(() => _busy = true);
    final r = await co.call(path, params);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!r.ok) return AppNotify.show(context, r.message ?? context.l10n.couldNotDoThatCheckYour, isError: true);
    AppNotify.show(context, done);
    await co.refresh();
    if (path == '/api/v3/hex/cancel') {
      if (mounted) popIfCurrent(context);
    } else {
      _load();
    }
  }

  Future<void> _cancel() async {
    final h = _hex!;
    final ok = await showAppDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.cancelLease),
        content: Text(context.l10n.theHexIsDestroyedAndThe(fmtNum(h['cancelRefund'] as num))),
        actions: [
          TextButton(onPressed: () => popIfCurrent(ctx, false), child: Text(context.l10n.keepIt)),
          FilledButton(onPressed: () => popIfCurrent(ctx, true), child: Text(context.l10n.cancelLease2)),
        ],
      ),
    );
    if (ok == true) _do('/api/v3/hex/cancel', {'ids': widget.id}, 'Lease cancelled');
  }

  Future<void> _switch() async {
    final h = _hex!;
    final r = await co.call('/api/v3/hex/info', {'lat': h['lat'], 'lng': h['lng']});
    if (!mounted || !r.ok) return;
    final opts = ((r.data['options'] as Map)[h['op']] as Map? ?? const {}).cast<String, dynamic>();
    final pick = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(child: ListView(shrinkWrap: true, children: [
        ListTile(title: Text(context.l10n.switchProductCostsOneLeaseRenewal)),
        for (final e in opts.entries)
          if (e.key != h['item'])
            ListTile(
              enabled: e.value['unlocked'] == true,
              leading: GamePicture(itemPictureOrEnergy(h['op'] as String, e.key), width: 36, height: 36),
              title: Text(co.itemName(e.key)),
              subtitle: Text(context.l10n.qualityLease(fmtNum(e.value['lease'] as num), '${e.value['quality']}')),
              onTap: () => popIfCurrent(ctx, e.key),
            ),
      ])),
    );
    if (pick != null) _do('/api/v3/hex/switch', {'id': widget.id, 'item': pick}, 'Now producing ${co.itemName(pick)}');
  }

  @override
  Widget build(BuildContext context) {
    final h = _hex;
    if (h == null) return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
    final days = (h['leaseDays'] as num).toDouble();
    final renewIn = (h['renewInHours'] as num).toDouble();
    final edu = h['edu'] as num?;
    final steps = (co.catalog['education'] as List?) ?? const [];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            ClipRRect(borderRadius: BorderRadius.circular(8),
                child: GamePicture(itemPictureOrEnergy(h['op'] as String, h['item'] as String), width: 56, height: 56)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(co.itemName(h['item'] as String), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(context.l10n.quality2(co.opName(h['op'] as String), '${h['quality']}'), style: TextStyle(color: AppColors.t70)),
              // owner 2026-11-16: what the hex makes in an hour (with its supervisor), not its value; owner 2026-11-20: with the visit, research and supplies too, like the overview
              Text('${context.l10n.outputH}: ${fmtNum(((h['ratePerHour'] as num?) ?? 0) * co.outputFactor / (h['item'] == 'electricity' ? 1000 : 1))}'
                  '${h['item'] == 'electricity' ? ' ${tr.unitKwh}' : ''}',
                  style: TextStyle(color: AppColors.t54, fontSize: 12)),
            ])),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: Text(edu == null ? tr.noSupervisorBase
                : context.l10n.supervisor2('${steps.length > edu ? stepName(steps[edu.toInt()]) : edu}', '${((steps.length > edu ? steps[edu.toInt()]['boost'] : 0) * 100).round()}'))),
            TextButton(
              onPressed: _busy ? null : () => edu == null
                  ? _do('/api/v3/supervisors/assign', {'hex': widget.id}, tr.supervisorAppointed)
                  : _do('/api/v3/supervisors/unassign', {'hex': widget.id}, tr.supervisorWentBack),
              child: Text(edu == null ? context.l10n.appoint : context.l10n.recall),
            ),
          ]),
          const SizedBox(height: 8),
          Text(context.l10n.leaseExpiresIn(fmtDuration(days)),
              style: TextStyle(color: days < 30 ? Colors.redAccent : null, fontWeight: FontWeight.bold)),
          Text(context.l10n.renewingSetsItBackTo902,
              style: TextStyle(color: AppColors.t54, fontSize: 12)),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: FilledButton(
              onPressed: _busy || renewIn > 0 ? null : () => _do('/api/v3/hex/renew', {'ids': widget.id}, 'Lease renewed'),
              child: Text(renewIn > 0 ? context.l10n.renewableInH('${renewIn.ceil()}') : context.l10n.renew3(fmtNum(h['renewPrice'] as num))),
            )),
            const SizedBox(width: 8),
            OutlinedButton(onPressed: _busy ? null : _cancel, child: Text(context.l10n.cancelLease2)),
          ]),
          if (h['op'] != 'mine' && h['op'] != 'oil_well')
            TextButton.icon(onPressed: _busy ? null : _switch, icon: const Icon(Icons.swap_horiz), label: Text(context.l10n.switchProduct)),
        ]),
      ),
    );
  }
}
