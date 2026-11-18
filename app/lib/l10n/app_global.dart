import 'package:flutter/widgets.dart';

import 'app_localizations.dart';
import 'app_language.dart';
import 'server_text.dart';

/// The app's navigator (main.dart uses this key), so text can be translated where no BuildContext is
/// in reach (static helpers, top-level functions, constants read at build time).
final GlobalKey<NavigatorState> appNavKey = GlobalKey<NavigatorState>();

/// Set by main: the session was refused, so the player goes back to the sign-in screen (owner 2026-11-14).
void Function()? sessionRefused;

/// The translations in the language now in use: `tr.someKey`. Prefer context.l10n inside widgets;
/// use tr where there is no context.
AppLocalizations get tr {
  final ctx = appNavKey.currentContext;
  if (ctx != null) return AppLocalizations.of(ctx)!;
  return lookupAppLocalizations(appLocale.value ?? const Locale('en'));
}

/// A map category, shown in the app's language (the English name is the id used by the game).
String catLabel(String c) => switch (c) {
      'Raw ores' => tr.catRawOres,
      'Forestry' => tr.catForestry,
      'Agriculture' => tr.catAgriculture,
      'Livestock' => tr.catLivestock,
      'Fish' => tr.catFish,
      'Power' => tr.catPower,
      _ => c,
    };

/// A warehouse group title, shown in the app's language.
String groupLabel(String k) => switch (k) {
      'Raw materials' => tr.groupRawMaterials,
      'Products' => tr.groupProducts,
      'Special' => tr.groupSpecial,
      _ => k,
    };

/// Achievement names, descriptions and labels by key (the server's English is only a fallback).
String achTitle(String k) => switch (k) {
      'campus' => tr.achTitleCampus, 'age' => tr.achTitleAge, 'balance' => tr.achTitleBalance,
      'value' => tr.achTitleValue, 'hexes' => tr.achTitleHexes, 'plants' => tr.achTitlePlants,
      'masters' => tr.achTitleMasters, 'tantalum' => tr.achTitleTantalum, 'dark_matter' => tr.achTitleDarkMatter,
      'surveys' => tr.achTitleSurveys, 'trader' => tr.achTitleTrader, 'storage' => tr.achTitleStorage,
      'streak' => tr.achTitleStreak,
      'quests' => tr.achTitleQuests, 'deliveries' => tr.achTitleDeliveries, 'supplies' => tr.achTitleSupplies, 'moves' => tr.achTitleMoves, 'beta' => tr.achTitleBeta, 'credits' => tr.achTitleCredits, 'legal' => tr.achTitleLegal, 'polyglot' => tr.achTitlePolyglot, _ => k,
    };

String achDesc(String k) => switch (k) {
      'campus' => tr.achDescCampus, 'age' => tr.achDescAge, 'balance' => tr.achDescBalance,
      'value' => tr.achDescValue, 'hexes' => tr.achDescHexes, 'plants' => tr.achDescPlants,
      'masters' => tr.achDescMasters, 'tantalum' => tr.achDescTantalum, 'dark_matter' => tr.achDescDarkMatter,
      'surveys' => tr.achDescSurveys, 'trader' => tr.achDescTrader, 'storage' => tr.achDescStorage,
      'streak' => tr.achDescStreak,
      'quests' => tr.achDescQuests, 'deliveries' => tr.achDescDeliveries, 'supplies' => tr.achDescSupplies, 'moves' => tr.achDescMoves, 'beta' => tr.achDescBeta, 'credits' => tr.achDescCredits, 'legal' => tr.achDescLegal, 'polyglot' => tr.achDescPolyglot, _ => k,
    };

String achLabel(String k) => switch (k) {
      'campus' => tr.achLabelCampus, 'age' => tr.achLabelAge, 'balance' => tr.achLabelBalance,
      'value' => tr.achLabelValue, 'hexes' => tr.achLabelHexes, 'plants' => tr.achLabelPlants,
      'masters' => tr.achLabelMasters, 'tantalum' => tr.achLabelTantalum, 'dark_matter' => tr.achLabelDarkMatter,
      'surveys' => tr.achLabelSurveys, 'trader' => tr.achLabelTrader, 'storage' => tr.achLabelStorage,
      'streak' => tr.achLabelStreak,
      'quests' => tr.achLabelQuests, 'deliveries' => tr.achLabelDeliveries, 'supplies' => tr.achLabelSupplies, 'moves' => tr.achLabelMoves, _ => k,
    };

/// A Campus stage name (the server sends the English name) in the app's language.
String stageLabel(String english) => switch (english) {
      'Temporary camp' => ServerText.term('campus_stages', '1', english),
      'Small business premises' => ServerText.term('campus_stages', '6', english),
      'Industrial yard' => ServerText.term('campus_stages', '16', english),
      'Industrial park' => ServerText.term('campus_stages', '26', english),
      'Corporate campus' => ServerText.term('campus_stages', '39', english),
      _ => english,
    };

/// An education step (Untrained, Course, Diploma, Degree, Master's) in the app's language.
String stepName(Map<String, dynamic> s) {
  // the step id: sent by the server, or found from the English name when an older server does not send it
  final id = s['id'] ?? switch (s['name']) { 'Untrained' => 0, 'Course' => 1, 'Diploma' => 2, 'Degree' => 3, "Master's" => 4, _ => null };
  return ServerText.term('education', '$id', '${s['name'] ?? ''}');
}

/// A picture-credit group heading in the app's language.
String creditGroupLabel(String k) => switch (k) {
      'Flags and app icons' => tr.creditGroupFlags,
      'Map data' => tr.creditGroupMapData,
      'Items' => tr.creditGroupItems,
      'Plants' => tr.creditGroupPlants,
      'Operations' => tr.creditGroupOperations,
      'Land' => tr.creditGroupLand,
      _ => k,
    };

/// A picture licence name in the app's language (proper licence codes like CC BY-SA stay as they are).
String licenseLabel(String l) => l == 'Public domain' ? tr.publicDomain : l;

/// A daily quest's title by its code and target (the server's English is only a fallback).
String questTitle(String code, int n, String english) => switch (code) {
      'build_hexes' => tr.questBuildHexes(n),
      'survey' => tr.questSurvey(n),
      'plant' => tr.questPlant(n),
      'educate' => tr.questEducate(n),
      'trade' => tr.questTrade(n),
      'renew' => tr.questRenew(n),
      'visit' => tr.questVisit,
      'appoint' => tr.questAppoint(n),
      'buy_order' => tr.questBuyOrder(n),
      'explore' => tr.questExplore,
      'place_campus' => tr.questPlaceCampus,
      _ => english,
    };
