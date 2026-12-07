part of 'map_tab.dart';

/// What a player does on the map: survey, build a hex, place the Campus.
extension _MapActions on _MapTabState {
  Future<void> _scan() async {
    if (_scanning) return;
    final scanCenter = _mapCenter ?? _pos;
    if (scanCenter == null) return;
    final radius = _surveyRadius.clamp(100.0, _co.surveyMaxRadius.toDouble());
    _scanInFlight = true; // blocks GPS camera follow until the overlay is ready
    _update(() => _scanning = true);
    final res = await _co.call('/api/v3/survey',
        {'lat': scanCenter.latitude, 'lng': scanCenter.longitude, 'radius': radius.round()});
    if (!mounted) { _scanInFlight = false; return; }
    if (!res.ok) {
      _scanInFlight = false;
      _update(() => _scanning = false);
      _snack(res.message ?? context.l10n.surveyFailed, error: true);
      return;
    }
    final old = Map<String, ui.Image>.from(_colorizedImages);
    _update(() => _colorizedImages = {});
    for (final img in old.values) {
      img.dispose();
    }
    try {
      await _co.refresh();
      await _loadSurvey();
      // the map may have started loading it first: the slider waits for the picture either way
      while (_surveyLoading && mounted) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
    } finally {
      _scanInFlight = false;
      if (mounted) _update(() => _scanning = false);   // only now the slider goes back
    }
    if (mounted) _refreshNearbyMines(scanCenter);
  }

  Future<void> _buildMine(Map<String, dynamic> r,
      {LatLng? buildAt, LatLng? curPos}) async {
    if (_building) return;
    final target = buildAt ?? _snapBuildPos(_mapCenter ?? _pos!);
    _update(() { _building = true; });
    final res = await _co.call('/api/v3/hex/build', {
      'lat': target.latitude, 'lng': target.longitude,
      'plat': (curPos ?? _here)?.latitude, 'plng': (curPos ?? _here)?.longitude,
      'op': r['op'], 'item': r['item'],
    });
    if (!mounted) return;
    _update(() { _building = false; });
    if (!res.ok) {
      _snack(res.message ?? context.l10n.buildFailed, error: true);
      // the free limit (owner 2026-12-07): the unlock sheet right where the player wants more
      if (res.code == 'free_hex_limit') showFullGameSheet(context);
    } else {
      _snack(context.l10n.built(_co.itemName(r['item'] as String)));
      _world.addLocal({'lat': target.latitude, 'lng': target.longitude, 'type': 'mine', 'isMine': true,
          'op': r['op'], 'item': r['item'], 'wip': true});
      _co.refresh();
      _world.refresh();
      context.read<PlayerProvider>().loadMines();    // the hexes lists (and the tutorial's Build card) at once
    }
  }

  /// The Campus goes on the ghost at the crosshair, like a hex.
  Future<void> _placeCampus() async {
    final me = _here, c = _mapCenter ?? _here;
    if (me == null || c == null) { _snack(tr.waitingForLocation, error: true); return; }
    final moving = _movingCampus;
    final ok = await showAppDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(moving ? context.l10n.moveYourCampusHere : context.l10n.placeYourCampusHere),
        actionsAlignment: MainAxisAlignment.center,
        content: Text(moving
            ? context.l10n.yourCampusMovesToThese72
            : context.l10n.yourCampusTakesThese7Hexes),
        actions: [
          TextButton(onPressed: () => popIfCurrent(ctx, false), child: Text(context.l10n.cancel)),
          FilledButton(onPressed: () => popIfCurrent(ctx, true), child: Text(moving ? context.l10n.moveHere : context.l10n.placeIt)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final at = _snapCampus(c);
    final r = await _co.call(moving ? '/api/v3/campus/move' : '/api/v3/campus/place',
        {'lat': at.latitude, 'lng': at.longitude, 'plat': me.latitude, 'plng': me.longitude});
    if (!mounted) return;
    if (!r.ok) { _snack(r.message ?? context.l10n.couldNotPlaceIt, error: true); return; }
    _snack(moving ? context.l10n.campusMoveStarted24Hours : context.l10n.campusPlacedWelcomeToOpenres);
    _update(() => _movingCampus = false);
    await _co.refresh();
    _world.refresh();
  }
}
