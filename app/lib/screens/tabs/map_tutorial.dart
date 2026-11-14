// Part of the map tab.
part of 'map_tab.dart';

/// Credits when the Storage card showed: selling makes them grow, which ends that card.
double _sellBase = 0;

/// The tutorial (owner 2026-11-03). Guided, the first time: the player does each task for real (survey,
/// build, appoint, sell, buy books, train), with sugar beet as the resource, and can't skip or go back.
/// From Settings the same cards only explain, and can be skipped.
extension _MapTutorial on _MapTabState {
  List<Hex> get _myHexes => (context.read<PlayerProvider>().mines ?? const <Hex>[]).where((m) => m.op != 'campus').toList();

  void _loadHexes() => context.read<PlayerProvider>().loadMines();

  List<TutorialStep> _tutorialSteps({required bool guided, required bool welcome}) => [
        if (welcome) ...[
          TutorialStep(context.l10n.welcomeToOpenres,
              context.l10n.theRealWorldIsYourMap),
          TutorialStep(context.l10n.placeYourCampus,
              context.l10n.yourCampusIsYourHomeOn,
              target: _surveyBtnKey, done: () => _co.hasCampus),
        ],
        TutorialStep(context.l10n.sugarBeet,
            context.l10n.thisIsWhatYourHexesProduce,
            target: _resourceBtnKey),
        TutorialStep(context.l10n.findTheBestSpot,
            context.l10n.slideToSurveyTheLandAround,
            target: _surveyBtnKey, area: _bottomPanelKey, done: () => _survey != null),
        TutorialStep(context.l10n.theMapButtons,
            context.l10n.alongTheTopTheSatelliteHides,
            target: _topBarKey, flush: true),
        TutorialStep(context.l10n.buildYourFirstHex,
            context.l10n.dragTheMapUntilTheCrosshair,
            target: _buildBtnKey, area: _bottomPanelKey, done: () => _myHexes.isNotEmpty, poll: _loadHexes),
        if (!guided)
          TutorialStep(context.l10n.isItWorthIt,
              context.l10n.beforeYouBuildYouSeeThe(_worthText)),
        TutorialStep(context.l10n.tabHexes,
            context.l10n.everythingYouLeaseIsHereA,
            target: tutorialHexesKey, tab: GameTabId.mines,
            done: () => _myHexes.any((m) => m.edu != null), poll: _loadHexes),
        TutorialStep(context.l10n.storage,
            context.l10n.yourHexesFillCentralStorageAround,
            target: tutorialStorageKey, tab: GameTabId.warehouse,
            enter: () => _sellBase = _co.credits.toDouble(), done: () => _co.credits > _sellBase, poll: _co.refresh),
        TutorialStep(context.l10n.market,
            context.l10n.hereYouBuyWhatYouNeed,
            target: tutorialBooksKey, tab: GameTabId.market,
            done: () => ((_co.stock['books'] as num?) ?? 0) >= 10, poll: _co.refresh),
        TutorialStep(context.l10n.tabCampus,
            context.l10n.yourCampusHas50LevelsEach, tab: GameTabId.specialBuildings),
        TutorialStep(context.l10n.trainASupervisor,
            context.l10n.everyCampusLevelGives10Supervisors,
            target: campusTrainKey, tab: GameTabId.specialBuildings, done: () => campusEducated.value > 0),
        TutorialStep(context.l10n.theEducationQueue,
            context.l10n.oneSupervisorTrainsInTheTraining,
            target: campusQueueKey, tab: GameTabId.specialBuildings, enter: () => campusQueueSeen.value = false,
            done: () => campusQueueSeen.value),
        TutorialStep(context.l10n.tabProduction,
            context.l10n.plantsSitInsideYourCampusAnd, tab: GameTabId.factories),
        TutorialStep(context.l10n.tabRewards,
            context.l10n.claimTheDailyRewardEveryDay,
            tab: GameTabId.quests),
        TutorialStep(context.l10n.more,
            context.l10n.theMoreTabHoldsEveryOther, more: true),
      ];

  /// Settings › Tutorial: the cards only, to read; they can be skipped.
  void _onTutorialStart() {
    if (!mounted || tutorialRun.value != null || !_co.hasCampus) return;
    tutorialRun.value = TutorialRun(_tutorialSteps(guided: false, welcome: false), () => tutorialRun.value = null);
  }

  Future<void> _maybeTutorial() async {
    if (!mounted || tutorialRun.value != null) return;
    if (_co.state.isEmpty) {                   // not known yet whether there is a Campus
      Future.delayed(const Duration(milliseconds: 200), _maybeTutorial);
      return;
    }
    // the saved progress lives on the server with the company (owner 2026-11-14): it follows the player
    final t = (_co.state['tutorial'] as Map?) ?? const {};
    final seen = (t['seen'] as num?)?.toInt() ?? 0;
    final at = t['at'] as String?;
    if (!mounted || tutorialRun.value != null) return;
    // the first-time tour is finished for good (the server remembers it): nothing shows at log-in.
    // The skippable tutorial in Settings is separate and stays as it is.
    if (seen >= 2) return;
    // the guided first-time tour, from the card the server saved (a player with a Campus resumes it too)
    _update(() {                             // the tutorial's resource
      _category = 'Agriculture';
      _selectedMineType = 'sugar_beet';
      _rebuildHeatmapOverlays();
    });
    final steps = _tutorialSteps(guided: true, welcome: true);
    final start = at == null ? -1 : steps.indexWhere((s) => s.title == at);
    tutorialRun.value = TutorialRun(steps, _tutorialDone, guided: true, changes: _co, start: start < 0 ? 0 : start,
        onShow: (s) => _saveTutorial(1, s.title));
  }

  /// seen: 1 while the guided tour runs (at = the card), 2 when finished. Kept on the server.
  void _saveTutorial(int seen, String? at) => _co.call('/api/v3/tutorial', {'seen': seen, 'at': at ?? ''});

  void _tutorialDone() {
    _saveTutorial(2, null);
    tutorialRun.value = null;
  }
}

/// Is it worth it? In the build sheet while the tutorial waits for the first hex, and on its card from Settings.
String get _worthText => tr.worthHelp;
