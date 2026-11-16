// Part of the map tab (split off map_tab.dart, 2026-11-01).
part of 'map_tab.dart';

/// The sheets the map opens: building a hex, and the hexes that share one spot.
extension _MapSheets on _MapTabState {
  // ── Build dialog ───────────────────────────────────────────────────────────

  Future<void> _showBuildDialog(Map<String, dynamic> r) async {
    final pos = _here;
    if (pos == null) { _snack(tr.waitingForLocation, error: true); return; }
    final target = _snapBuildPos(_mapCenter ?? pos);
    final distToTarget = _distM(pos, target);
    final res = await _co.call('/api/v3/hex/info', {'lat': target.latitude, 'lng': target.longitude});
    if (!mounted || !res.ok) return;
    final item = r['item'] as String, op = r['op'] as String;
    final here = ((res.data['options'] as Map)[op] as Map?)?[item] as Map?;
    final name = _co.itemName(item);
    if (here == null) {
      _snack(context.l10n.noAtThisSpot(name.toLowerCase()), error: true);
      return;
    }
    final quality = (here['quality'] as num).toInt();
    final cost = (here['build'] as num).toInt();
    final unlocked = here['unlocked'] == true;
    final qColor = quality > 70 ? Colors.greenAccent : quality > 40 ? Colors.amber : Colors.orange;
    final inLocalRange = distToTarget <= 100;
    final unit = item == 'electricity' ? ' ${tr.unitKwh}' : '';
    // the hex to build (owner 2026-10-31: the old text dialog looked like the original game): its
    // picture, quality bar, output and costs, and slide to build like the survey
    Widget tile(String label, String value, {Color? color}) => Expanded(
          child: Container(
            margin: const EdgeInsets.all(3),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(10)),
            child: Column(children: [
              FittedBox(fit: BoxFit.scaleDown, child: Text(value,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: color))),
              const SizedBox(height: 2),
              Text(label, style: TextStyle(fontSize: 10, color: AppColors.t54)),
            ]),
          ),
        );
    // the tutorial's first hex is built, not looked at and left (owner 2026-11-03), if it can be built here
    final forced = tutorialFocus.value == _buildBtnKey && inLocalRange && unlocked;
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      dismissible: !forced,
      // the back button can't close it either
      builder: (ctx) => PopScope(canPop: !forced, child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              HexPicture(_MapTabState._hexImage({'item': item, 'op': op}), size: 72),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(_co.opName(op), style: TextStyle(color: AppColors.t54, fontSize: 12)),
              ])),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              Text(context.l10n.quality, style: TextStyle(fontSize: 12, color: AppColors.t54)),
              const Spacer(),
              Text(context.l10n.text('$quality'), style: TextStyle(color: qColor, fontWeight: FontWeight.bold)),
            ]),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: quality / 100, minHeight: 8,
                  backgroundColor: Colors.white12, color: qColor),
            ),
            const SizedBox(height: 10),
            Row(children: [
              tile(context.l10n.makesHour, '${fmtNum(here['perHour'] as num? ?? 0)}$unit'),
              tile(context.l10n.valueH, 'ꞓ${fmtNum(here['valuePerHour'] as num? ?? 0)}', color: Colors.greenAccent),
            ]),
            Row(children: [
              tile(context.l10n.build, 'ꞓ${fmtNum(cost)}', color: Colors.amber),
              tile(tr.leaseNinetyRenew, 'ꞓ${fmtNum(here['lease'] as num)}'),
            ]),
            if (tutorialFocus.value == _buildBtnKey) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.accent.withValues(alpha: 0.5))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(context.l10n.isItWorthIt, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(context.l10n.thenSlideToBuild(_worthText), style: const TextStyle(fontSize: 13, height: 1.3)),
                ]),
              ),
            ],
            if (quality < 30)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(context.l10n.qualityIsLow,
                    textAlign: TextAlign.center, style: const TextStyle(color: Colors.orange, fontSize: 12)),
              ),
            if (!inLocalRange)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(context.l10n.theHexIsMAwayBuild('${distToTarget.round()}'), textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.redAccent, fontSize: 12)),
              ),
            if (!unlocked)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(context.l10n.unlockedAtCampusLevel('${here['unlockLevel']}'), textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.redAccent, fontSize: 12)),
              ),
            const SizedBox(height: 14),
            // half as wide, in the middle (owner 2026-11-01): a long swipe for every hex wears players out
            Center(child: FractionallySizedBox(widthFactor: 0.5, child: SlideToConfirm(
              label: context.l10n.buildHere,
              sublabel: 'ꞓ${fmtNum(cost)}',
              icon: Icons.construction,
              height: 60,
              radius: 14,
              enabled: inLocalRange && unlocked,
              onConfirm: () {
                popIfCurrent(ctx);
                final freshPos = _here;
                if (freshPos == null || !_inBuildRange(target)) {
                  _snack(context.l10n.buildingFailedTheHexIsOut, error: true);
                  return;
                }
                _buildMine({'item': item, 'op': op}, buildAt: target, curPos: freshPos);
              },
            ))),
            const SizedBox(height: 4),
            if (!forced) Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.cancel))),
          ]),
        ),
      )),
    );
  }

  /// The hexes sharing the spot under the tap; with more than one, a picker. True when it handled the tap.
  /// Another company's hex: says whose it is (owner 2026-11-15, like a Campus). The server answers one hex at a time.
  Future<void> _showHexOwner(Map<String, dynamic> m, {String? known}) async {
    final item = _co.itemName(m['item'] as String? ?? '');
    final op = _co.opName(m['op'] as String? ?? '');
    String? owner = known;
    final id = m['id'];
    if (owner == null && id != null) {
      final r = await _co.call('/api/v3/hex/owner', {'id': id});
      if (r.ok) owner = r.get<String>('name');
    }
    if (!mounted) return;
    _snack(owner == null ? context.l10n.itemOfAnotherCompany(item) : '$item · ${context.l10n.opOwnerLine(op, owner)}');
  }

  Future<bool> _pickFromStack(LatLng tapped) async {
    Map<String, dynamic>? nearest;
    double bestD = 15;
    for (final m in _world.hexes) {
      if (m['type'] != 'mine' || m['wip'] == true) continue;
      final d = _distM(tapped, LatLng((m['lat'] as num).toDouble(), (m['lng'] as num).toDouble()));
      if (d <= bestD) { bestD = d; nearest = m; }
    }
    if (nearest == null) return false;
    final stack = _world.hexes.where((m) =>
        m['type'] == 'mine' && m['wip'] != true &&
        _distM(LatLng((m['lat'] as num).toDouble(), (m['lng'] as num).toDouble()),
            LatLng((nearest!['lat'] as num).toDouble(), (nearest['lng'] as num).toDouble())) < 1).toList();
    if (stack.length < 2) return false;
    // owner 2026-11-16: each card says the company's name, not "another company" (asked for the few hexes here)
    final names = <Object?, String>{};
    await Future.wait(stack.where((m) => m['isMine'] != true && m['id'] != null).take(12).map((m) async {
      final r = await _co.call('/api/v3/hex/owner', {'id': m['id']});
      final n = r.ok ? r.get<String>('name') : null;
      if (n != null && n.isNotEmpty) names[m['id']] = n;
    }));
    if (!mounted) return true;
    // the hexes on one spot as cards with their hex pictures, like the build sheet (owner 2026-10-31)
    final picked = await showAppSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(context.l10n.hexesOnThisSpot, textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 4),
          Text(context.l10n.companiesThatBuildWithin30S, textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: AppColors.t54)),
          const SizedBox(height: 12),
          ...stack.map((m) {
            final own = m['isMine'] == true;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: own ? AppColors.accent.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => popIfCurrent(ctx, m),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(children: [
                      HexPicture(_MapTabState._hexImage(m), size: 48),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(_co.itemName(m['item'] as String? ?? ''),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(context.l10n.opOwnerLine(_co.opName(m['op'] as String? ?? ''), own ? context.l10n.yours : (names[m['id']] ?? context.l10n.anotherCompany)),
                            style: TextStyle(fontSize: 12, color: own ? AppColors.accent : AppColors.t54)),
                      ])),
                      if (own) Icon(Icons.chevron_right, color: AppColors.t54),
                    ]),
                  ),
                ),
              ),
            );
          }),
          Center(child: TextButton(onPressed: () => popIfCurrent(ctx), child: Text(context.l10n.close))),
        ]),
      )),
    );
    if (picked == null || !mounted) return true;
    if (picked['isMine'] == true && picked['id'] != null) {
      _openOwnHex((picked['id'] as num).toInt());
    } else {
      _showHexOwner(picked, known: names[picked['id']]);     // owner 2026-11-15: the company's name, asked only now
    }
    return true;
  }
}
