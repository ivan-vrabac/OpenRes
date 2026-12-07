import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('hr'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ru'),
    Locale('sr'),
    Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Cyrl'),
    Locale('tr'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')
  ];

  /// No description provided for @aHexWhoseLeaseRunsOut.
  ///
  /// In en, this message translates to:
  /// **'A hex whose lease runs out is lost. Renewing sets it back to 90 days.'**
  String get aHexWhoseLeaseRunsOut;

  /// No description provided for @aSupervisorOnAHexMakes2.
  ///
  /// In en, this message translates to:
  /// **'A supervisor on a hex makes it produce more, and education makes them better. Every Campus level brings 10 more. Education needs books and credits, and each step starts from the one before.'**
  String get aSupervisorOnAHexMakes2;

  /// No description provided for @aSupervisorRunsAHexBetter.
  ///
  /// In en, this message translates to:
  /// **'A supervisor runs a hex better, so it makes more: +25 % even untrained, up to +200 % with a Master\'s. Tap Appoint: it always sends your best free supervisor.'**
  String get aSupervisorRunsAHexBetter;

  /// No description provided for @above.
  ///
  /// In en, this message translates to:
  /// **'Above: '**
  String get above;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @achievementsOutOf.
  ///
  /// In en, this message translates to:
  /// **'Achievements: {p1} out of {p2}'**
  String achievementsOutOf(Object p1, Object p2);

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get active;

  /// No description provided for @activityLog.
  ///
  /// In en, this message translates to:
  /// **'Activity log'**
  String get activityLog;

  /// No description provided for @addsOfValuePerHour.
  ///
  /// In en, this message translates to:
  /// **'Adds ꞓ{p1} of value per hour'**
  String addsOfValuePerHour(Object p1);

  /// No description provided for @addsOfValuePerHourAt.
  ///
  /// In en, this message translates to:
  /// **'Adds ꞓ{p1} of value per hour at level 1'**
  String addsOfValuePerHourAt(Object p1);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @allLevels.
  ///
  /// In en, this message translates to:
  /// **'All levels'**
  String get allLevels;

  /// No description provided for @allowLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get allowLocation;

  /// No description provided for @allowPreciseLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow precise location'**
  String get allowPreciseLocation;

  /// No description provided for @alongTheTopTheSatelliteHides.
  ///
  /// In en, this message translates to:
  /// **'Along the top: the satellite hides or shows the survey colours, and the hexagon hides or shows hexes and Campuses. On the right: back to your location, zoom in and zoom out. Two fingers zoom too.'**
  String get alongTheTopTheSatelliteHides;

  /// No description provided for @alreadyHere.
  ///
  /// In en, this message translates to:
  /// **'Already here'**
  String get alreadyHere;

  /// No description provided for @alwaysPresent.
  ///
  /// In en, this message translates to:
  /// **'Always present'**
  String get alwaysPresent;

  /// No description provided for @anHour.
  ///
  /// In en, this message translates to:
  /// **'ꞓ{p1} an hour'**
  String anHour(Object p1);

  /// No description provided for @anotherCompany.
  ///
  /// In en, this message translates to:
  /// **'another company'**
  String get anotherCompany;

  /// No description provided for @appAppearance.
  ///
  /// In en, this message translates to:
  /// **'App Appearance'**
  String get appAppearance;

  /// No description provided for @appleIsLinkedOnAnIphone.
  ///
  /// In en, this message translates to:
  /// **'Apple is linked on an iPhone. Sign in with Google here instead.'**
  String get appleIsLinkedOnAnIphone;

  /// No description provided for @appoint.
  ///
  /// In en, this message translates to:
  /// **'Appoint'**
  String get appoint;

  /// No description provided for @appointed.
  ///
  /// In en, this message translates to:
  /// **'Appointed'**
  String get appointed;

  /// No description provided for @atTheBestPrice.
  ///
  /// In en, this message translates to:
  /// **'At the best price'**
  String get atTheBestPrice;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @backToHexes.
  ///
  /// In en, this message translates to:
  /// **'Back to Hexes'**
  String get backToHexes;

  /// No description provided for @backgroundColour.
  ///
  /// In en, this message translates to:
  /// **'Background Colour'**
  String get backgroundColour;

  /// No description provided for @beforeYouBuildYouSeeThe.
  ///
  /// In en, this message translates to:
  /// **'Before you build you see the quality, the Value / h, the build price and the 90 day lease. {p1}'**
  String beforeYouBuildYouSeeThe(Object p1);

  /// No description provided for @beforeYouPlay.
  ///
  /// In en, this message translates to:
  /// **'Before you play'**
  String get beforeYouPlay;

  /// No description provided for @bestPriceBuys.
  ///
  /// In en, this message translates to:
  /// **'Best price {p1}{p2}: {p3} buys {p4}'**
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4);

  /// No description provided for @blackTrueBlackScreensSavesBattery.
  ///
  /// In en, this message translates to:
  /// **'Black: true black screens (saves battery on OLED displays).'**
  String get blackTrueBlackScreensSavesBattery;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'{p1} · {p2} books · {p3}'**
  String books(Object p1, Object p2, Object p3);

  /// No description provided for @books2.
  ///
  /// In en, this message translates to:
  /// **'+{p1} books'**
  String books2(Object p1);

  /// No description provided for @booksOnAHex.
  ///
  /// In en, this message translates to:
  /// **'{p1} · {p2} books · {p3} · +{p4} % on a hex'**
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4);

  /// No description provided for @bottomBar.
  ///
  /// In en, this message translates to:
  /// **'Bottom bar'**
  String get bottomBar;

  /// No description provided for @boughtQtyName.
  ///
  /// In en, this message translates to:
  /// **'Bought {qty} × {name}'**
  String boughtQtyName(Object name, Object qty);

  /// No description provided for @build.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get build;

  /// No description provided for @buildAPlant.
  ///
  /// In en, this message translates to:
  /// **'Build a plant'**
  String get buildAPlant;

  /// No description provided for @buildFailed.
  ///
  /// In en, this message translates to:
  /// **'Build failed'**
  String get buildFailed;

  /// No description provided for @buildHere.
  ///
  /// In en, this message translates to:
  /// **'Build here'**
  String get buildHere;

  /// No description provided for @buildYourFirstHex.
  ///
  /// In en, this message translates to:
  /// **'Build your first hex'**
  String get buildYourFirstHex;

  /// No description provided for @buildingFailedTheHexIsOut.
  ///
  /// In en, this message translates to:
  /// **'Building failed: the hex is out of range.'**
  String get buildingFailedTheHexIsOut;

  /// No description provided for @built.
  ///
  /// In en, this message translates to:
  /// **'{p1} built!'**
  String built(Object p1);

  /// No description provided for @buyOrder.
  ///
  /// In en, this message translates to:
  /// **'Buy order'**
  String get buyOrder;

  /// No description provided for @byTappingIAgreeYouAccept.
  ///
  /// In en, this message translates to:
  /// **'By tapping \"I agree\" you accept the Terms of use and the Privacy policy.'**
  String get byTappingIAgreeYouAccept;

  /// No description provided for @campus.
  ///
  /// In en, this message translates to:
  /// **'Campus'**
  String get campus;

  /// No description provided for @campus2.
  ///
  /// In en, this message translates to:
  /// **'Campus {p1}'**
  String campus2(Object p1);

  /// No description provided for @campusLevel.
  ///
  /// In en, this message translates to:
  /// **'{p1} · Campus level {p2}'**
  String campusLevel(Object p1, Object p2);

  /// No description provided for @campusLevelNum.
  ///
  /// In en, this message translates to:
  /// **'Campus {level}'**
  String campusLevelNum(Object level);

  /// No description provided for @campusLevelShort.
  ///
  /// In en, this message translates to:
  /// **'Level {lv}'**
  String campusLevelShort(Object lv);

  /// No description provided for @campusLevels.
  ///
  /// In en, this message translates to:
  /// **'Campus levels'**
  String get campusLevels;

  /// No description provided for @campusMoveStarted24Hours.
  ///
  /// In en, this message translates to:
  /// **'Campus move started: 24 hours'**
  String get campusMoveStarted24Hours;

  /// No description provided for @campusMovingHere.
  ///
  /// In en, this message translates to:
  /// **'{p1} · Campus moving here'**
  String campusMovingHere(Object p1);

  /// No description provided for @campusPlacedWelcomeToOpenres.
  ///
  /// In en, this message translates to:
  /// **'Campus placed. Welcome to OpenRes!'**
  String get campusPlacedWelcomeToOpenres;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelFullRefund.
  ///
  /// In en, this message translates to:
  /// **'Cancel, full refund'**
  String get cancelFullRefund;

  /// No description provided for @cancelLease.
  ///
  /// In en, this message translates to:
  /// **'Cancel lease?'**
  String get cancelLease;

  /// No description provided for @cancelLease2.
  ///
  /// In en, this message translates to:
  /// **'Cancel lease'**
  String get cancelLease2;

  /// No description provided for @cancelMove.
  ///
  /// In en, this message translates to:
  /// **'Cancel move'**
  String get cancelMove;

  /// No description provided for @cancelledBooksAndBack.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: {p1} books and {p2} back'**
  String cancelledBooksAndBack(Object p1, Object p2);

  /// No description provided for @centralStorage.
  ///
  /// In en, this message translates to:
  /// **'Central Storage'**
  String get centralStorage;

  /// No description provided for @centralStorageIsEmptyBuildHexes.
  ///
  /// In en, this message translates to:
  /// **'Central Storage is empty.\nBuild hexes on the map to produce raw materials.'**
  String get centralStorageIsEmptyBuildHexes;

  /// No description provided for @centralStorageLevel.
  ///
  /// In en, this message translates to:
  /// **'Central Storage level {p1}'**
  String centralStorageLevel(Object p1);

  /// No description provided for @changeCompanyName.
  ///
  /// In en, this message translates to:
  /// **'Change company name'**
  String get changeCompanyName;

  /// No description provided for @changeName.
  ///
  /// In en, this message translates to:
  /// **'Change name'**
  String get changeName;

  /// No description provided for @cheatingNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Cheating Not Allowed'**
  String get cheatingNotAllowed;

  /// No description provided for @checkYourInternetConnectionAndTry.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get checkYourInternetConnectionAndTry;

  /// No description provided for @choosePlace.
  ///
  /// In en, this message translates to:
  /// **'Choose place'**
  String get choosePlace;

  /// No description provided for @claim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claim;

  /// No description provided for @claimOnceADayTheReward2.
  ///
  /// In en, this message translates to:
  /// **'Claim once a day. The reward grows on days 7, 14 and 30, with a bonus every 7th and 30th day. One missed day is forgiven, two in a row start again from day 1.'**
  String get claimOnceADayTheReward2;

  /// No description provided for @claimTheDailyRewardEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Claim the daily reward every day for a streak: it grows, with a bonus every 7th and 30th day. One missed day is forgiven, two start it again. Below it are 3 quests a day, each paid when done; one is always quick.'**
  String get claimTheDailyRewardEveryDay;

  /// No description provided for @claimTodaySReward.
  ///
  /// In en, this message translates to:
  /// **'Claim today\'s reward'**
  String get claimTodaySReward;

  /// No description provided for @clockBatteryAndNotificationIconsSwipe.
  ///
  /// In en, this message translates to:
  /// **'Clock, battery and notification icons. Swipe down from the top edge to see them.'**
  String get clockBatteryAndNotificationIconsSwipe;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @colorPalette.
  ///
  /// In en, this message translates to:
  /// **'Color Palette'**
  String get colorPalette;

  /// No description provided for @colorsMapPanelsFullScreen.
  ///
  /// In en, this message translates to:
  /// **'Colors · map panels · full screen'**
  String get colorsMapPanelsFullScreen;

  /// No description provided for @comeWithin200MOnceA2.
  ///
  /// In en, this message translates to:
  /// **'Come within 200 m once a week. Every missed week costs 10 % of everything your company makes (never below 30 %).'**
  String get comeWithin200MOnceA2;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon!'**
  String get comingSoon;

  /// No description provided for @companies.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get companies;

  /// No description provided for @companiesThatBuildWithin30S.
  ///
  /// In en, this message translates to:
  /// **'Companies that build within 30 s of each other share a hex.'**
  String get companiesThatBuildWithin30S;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @companyName.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get companyName;

  /// No description provided for @companyNameCampusLevelAndCredits.
  ///
  /// In en, this message translates to:
  /// **'Company name, Campus level and credits'**
  String get companyNameCampusLevelAndCredits;

  /// No description provided for @companyNameConnectedAccountsDelete.
  ///
  /// In en, this message translates to:
  /// **'Company name · connected accounts · delete'**
  String get companyNameConnectedAccountsDelete;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @connectedAccounts.
  ///
  /// In en, this message translates to:
  /// **'Connected accounts'**
  String get connectedAccounts;

  /// No description provided for @connectedTapToUnlink.
  ///
  /// In en, this message translates to:
  /// **'Connected. Tap to unlink'**
  String get connectedTapToUnlink;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @couldNotCancel.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel. Try again.'**
  String get couldNotCancel;

  /// No description provided for @couldNotClaim.
  ///
  /// In en, this message translates to:
  /// **'Could not claim'**
  String get couldNotClaim;

  /// No description provided for @couldNotClaimTheRewardTry.
  ///
  /// In en, this message translates to:
  /// **'Could not claim the reward. Try again.'**
  String get couldNotClaimTheRewardTry;

  /// No description provided for @couldNotDoThatCheckYour.
  ///
  /// In en, this message translates to:
  /// **'Could not do that. Check your connection and try again.'**
  String get couldNotDoThatCheckYour;

  /// No description provided for @couldNotGetYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Could not get your location'**
  String get couldNotGetYourLocation;

  /// No description provided for @couldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load'**
  String get couldNotLoad;

  /// No description provided for @couldNotLoadThePrices.
  ///
  /// In en, this message translates to:
  /// **'Could not load the prices'**
  String get couldNotLoadThePrices;

  /// No description provided for @couldNotLoadYourPlants.
  ///
  /// In en, this message translates to:
  /// **'Could not load your plants.'**
  String get couldNotLoadYourPlants;

  /// No description provided for @couldNotMoveItTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not move it. Try again.'**
  String get couldNotMoveItTryAgain;

  /// No description provided for @couldNotPlaceIt.
  ///
  /// In en, this message translates to:
  /// **'Could not place it'**
  String get couldNotPlaceIt;

  /// No description provided for @couldNotReachTheServer.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server.'**
  String get couldNotReachTheServer;

  /// No description provided for @couldNotRenew.
  ///
  /// In en, this message translates to:
  /// **'Could not renew'**
  String get couldNotRenew;

  /// No description provided for @couldNotSell.
  ///
  /// In en, this message translates to:
  /// **'Could not sell'**
  String get couldNotSell;

  /// No description provided for @couldNotSendTheReport.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report'**
  String get couldNotSendTheReport;

  /// No description provided for @couldNotShipTheGoodsTry.
  ///
  /// In en, this message translates to:
  /// **'Could not ship the goods. Try again.'**
  String get couldNotShipTheGoodsTry;

  /// No description provided for @couldNotSupplyThatTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not supply that. Try again.'**
  String get couldNotSupplyThatTryAgain;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @credits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get credits;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @dLeft.
  ///
  /// In en, this message translates to:
  /// **'{p1} d left'**
  String dLeft(Object p1);

  /// No description provided for @dailyReward.
  ///
  /// In en, this message translates to:
  /// **'Daily reward'**
  String get dailyReward;

  /// No description provided for @darkMatter.
  ///
  /// In en, this message translates to:
  /// **'Dark matter'**
  String get darkMatter;

  /// No description provided for @darker.
  ///
  /// In en, this message translates to:
  /// **'Darker'**
  String get darker;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day {p1}'**
  String day(Object p1);

  /// No description provided for @dayAdded.
  ///
  /// In en, this message translates to:
  /// **'Day {p1}: ꞓ{p2} added'**
  String dayAdded(Object p1, Object p2);

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deliver.
  ///
  /// In en, this message translates to:
  /// **'Deliver {p1} {p2}'**
  String deliver(Object p1, Object p2);

  /// No description provided for @deliveredAmount.
  ///
  /// In en, this message translates to:
  /// **'Delivered: {amount}'**
  String deliveredAmount(Object amount);

  /// No description provided for @deliveryQuests.
  ///
  /// In en, this message translates to:
  /// **'DELIVERY QUESTS'**
  String get deliveryQuests;

  /// No description provided for @deliveryQuestsOpenAtCampusLevel.
  ///
  /// In en, this message translates to:
  /// **'Delivery quests open at Campus level {p1}'**
  String deliveryQuestsOpenAtCampusLevel(Object p1);

  /// No description provided for @display.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get display;

  /// No description provided for @dragTheMapUntilTheCrosshair.
  ///
  /// In en, this message translates to:
  /// **'Drag the map until the crosshair is on a hot spot inside the circle around you. This button lights up when the hex is in range: tap it.'**
  String get dragTheMapUntilTheCrosshair;

  /// No description provided for @dueNow.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get dueNow;

  /// No description provided for @eachKindCanBeSwitchedOff.
  ///
  /// In en, this message translates to:
  /// **'Each kind can be switched off and limited per day (or Unlimited).'**
  String get eachKindCanBeSwitchedOff;

  /// No description provided for @editMyOrder.
  ///
  /// In en, this message translates to:
  /// **'Edit my order'**
  String get editMyOrder;

  /// No description provided for @educationLabel.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get educationLabel;

  /// No description provided for @educationQueue.
  ///
  /// In en, this message translates to:
  /// **'Education queue'**
  String get educationQueue;

  /// No description provided for @efficiency.
  ///
  /// In en, this message translates to:
  /// **'Efficiency'**
  String get efficiency;

  /// No description provided for @efficiency2.
  ///
  /// In en, this message translates to:
  /// **'+{p1} % Efficiency'**
  String efficiency2(Object p1);

  /// No description provided for @empty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get empty;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get enableNotifications;

  /// No description provided for @enterCompanyName.
  ///
  /// In en, this message translates to:
  /// **'Enter your company name'**
  String get enterCompanyName;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter a password'**
  String get enterPassword;

  /// No description provided for @errorWith.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWith(Object error);

  /// No description provided for @eventTypes.
  ///
  /// In en, this message translates to:
  /// **'Event Types'**
  String get eventTypes;

  /// No description provided for @everyCampusLevelGives10Supervisors.
  ///
  /// In en, this message translates to:
  /// **'Every Campus level gives 10 supervisors. Send one to a Course with your books: tap Train. Higher steps give a bigger boost. A supervisor in training keeps working on its hex at its old level, and gets the new boost when it finishes. Appoint always sends the best free one, so recall and appoint again to put a newly trained one on a hex.'**
  String get everyCampusLevelGives10Supervisors;

  /// No description provided for @everyoneHasTheHighestEducation.
  ///
  /// In en, this message translates to:
  /// **'Everyone has the highest education.'**
  String get everyoneHasTheHighestEducation;

  /// No description provided for @everyoneQueued.
  ///
  /// In en, this message translates to:
  /// **'Everyone who can be trained is already in the queue'**
  String get everyoneQueued;

  /// No description provided for @everythingACompanyMakesInAn.
  ///
  /// In en, this message translates to:
  /// **'Everything a company makes in an hour (hexes and plants), valued at market prices.'**
  String get everythingACompanyMakesInAn;

  /// No description provided for @everythingYouLeaseIsHereA.
  ///
  /// In en, this message translates to:
  /// **'Everything you lease is here. A lease lasts 90 days: renew it in time, or the hex is gone. New hexes are cheap at first and reach the full price at Campus 10, so build plenty early.\n\nA supervisor runs a hex better, so it makes more: +25 % even untrained, up to +200 % with a Master\'s. Tap your sugar beet to appoint one.'**
  String get everythingYouLeaseIsHereA;

  /// No description provided for @findAPictureOrAuthor.
  ///
  /// In en, this message translates to:
  /// **'Find a picture or author'**
  String get findAPictureOrAuthor;

  /// No description provided for @findAnItem.
  ///
  /// In en, this message translates to:
  /// **'Find an item'**
  String get findAnItem;

  /// No description provided for @findTheBestSpot.
  ///
  /// In en, this message translates to:
  /// **'Find the best spot'**
  String get findTheBestSpot;

  /// No description provided for @findingYou.
  ///
  /// In en, this message translates to:
  /// **'Finding you'**
  String get findingYou;

  /// No description provided for @finishedANewQuestComesTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Finished. A new quest comes tomorrow.'**
  String get finishedANewQuestComesTomorrow;

  /// No description provided for @firstChangeFreeThenCredits.
  ///
  /// In en, this message translates to:
  /// **'First change free, then credits'**
  String get firstChangeFreeThenCredits;

  /// No description provided for @firstNameChangeFree.
  ///
  /// In en, this message translates to:
  /// **'Your first name change is free.'**
  String get firstNameChangeFree;

  /// No description provided for @frameRateGps.
  ///
  /// In en, this message translates to:
  /// **'Frame rate · GPS'**
  String get frameRateGps;

  /// No description provided for @freePlace.
  ///
  /// In en, this message translates to:
  /// **'Free place'**
  String get freePlace;

  /// No description provided for @freeStartATrainingOnThe.
  ///
  /// In en, this message translates to:
  /// **'Free: start a training on the Campus page'**
  String get freeStartATrainingOnThe;

  /// No description provided for @full.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get full;

  /// No description provided for @fullGame.
  ///
  /// In en, this message translates to:
  /// **'Full game'**
  String get fullGame;

  /// No description provided for @fullGameBenefit.
  ///
  /// In en, this message translates to:
  /// **'Hold up to {full} hexes instead of {free}, and grow your Campus past level 5 up to level 50.'**
  String fullGameBenefit(Object free, Object full);

  /// No description provided for @fullGameBuy.
  ///
  /// In en, this message translates to:
  /// **'Unlock for {price}'**
  String fullGameBuy(Object price);

  /// No description provided for @fullGameFreeCode.
  ///
  /// In en, this message translates to:
  /// **'Can\'t pay right now? Write to us at support@vrabac.eu and we will send you a free code for the store.'**
  String get fullGameFreeCode;

  /// No description provided for @fullGamePending.
  ///
  /// In en, this message translates to:
  /// **'The payment is not finished yet. The game unlocks as soon as it is.'**
  String get fullGamePending;

  /// No description provided for @fullGameRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get fullGameRestore;

  /// No description provided for @fullGameSupport.
  ///
  /// In en, this message translates to:
  /// **'Game development and upkeep cost money. Support the game and unlock the full game: this one purchase keeps us running. Thank you!'**
  String get fullGameSupport;

  /// No description provided for @fullGameThanks.
  ///
  /// In en, this message translates to:
  /// **'You have the full game. Thank you for supporting OpenRes!'**
  String get fullGameThanks;

  /// No description provided for @fullGameUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The store is not available right now. Try again later.'**
  String get fullGameUnavailable;

  /// No description provided for @fullScreen.
  ///
  /// In en, this message translates to:
  /// **'Full Screen'**
  String get fullScreen;

  /// No description provided for @game.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get game;

  /// No description provided for @goodsComeFromCentralStorageAny2.
  ///
  /// In en, this message translates to:
  /// **'Goods come from Central Storage. Any of a need\'s goods fill its bar, by their value; what does not fit stays in storage.'**
  String get goodsComeFromCentralStorageAny2;

  /// No description provided for @gps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get gps;

  /// No description provided for @gpsEmulatorWarning.
  ///
  /// In en, this message translates to:
  /// **'A GPS emulator or location spoofer has been detected.\n\nTurn it off and the game opens again.'**
  String get gpsEmulatorWarning;

  /// No description provided for @gpsRefreshInterval.
  ///
  /// In en, this message translates to:
  /// **'GPS refresh interval'**
  String get gpsRefreshInterval;

  /// No description provided for @grossProfitH.
  ///
  /// In en, this message translates to:
  /// **'Gross profit / h'**
  String get grossProfitH;

  /// No description provided for @hexesLeased.
  ///
  /// In en, this message translates to:
  /// **'Hexes leased'**
  String get hexesLeased;

  /// No description provided for @hLeft.
  ///
  /// In en, this message translates to:
  /// **'{p1} h left'**
  String hLeft(Object p1);

  /// No description provided for @hMin.
  ///
  /// In en, this message translates to:
  /// **'{p1} h {p2} min'**
  String hMin(Object p1, Object p2);

  /// No description provided for @heatmap.
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get heatmap;

  /// No description provided for @hereYouBuyWhatYouNeed.
  ///
  /// In en, this message translates to:
  /// **'Here you buy what you need and sell what you make. Buying is tax-free; sellers pay 5 to 25 % sales tax, lowest on items few companies make. You can also place buy orders and let other companies sell to you.\n\nSupervisors learn from books. Tap Books to buy some.'**
  String get hereYouBuyWhatYouNeed;

  /// No description provided for @hexNotFound.
  ///
  /// In en, this message translates to:
  /// **'Hex not found'**
  String get hexNotFound;

  /// No description provided for @hexes.
  ///
  /// In en, this message translates to:
  /// **'Hexes'**
  String get hexes;

  /// No description provided for @hexesAndCampuses.
  ///
  /// In en, this message translates to:
  /// **'Hexes and Campuses'**
  String get hexesAndCampuses;

  /// No description provided for @hexesOnThisSpot.
  ///
  /// In en, this message translates to:
  /// **'Hexes on this spot'**
  String get hexesOnThisSpot;

  /// No description provided for @hidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hidden;

  /// No description provided for @hiddenYourCreditsShowInThe.
  ///
  /// In en, this message translates to:
  /// **'Hidden: your credits show in the middle of the map buttons'**
  String get hiddenYourCreditsShowInThe;

  /// No description provided for @hideBalance.
  ///
  /// In en, this message translates to:
  /// **'Hide balance'**
  String get hideBalance;

  /// No description provided for @hideNavigationBar.
  ///
  /// In en, this message translates to:
  /// **'Hide navigation bar'**
  String get hideNavigationBar;

  /// No description provided for @hideStatusBar.
  ///
  /// In en, this message translates to:
  /// **'Hide status bar'**
  String get hideStatusBar;

  /// No description provided for @hold5SToDelete.
  ///
  /// In en, this message translates to:
  /// **'Hold 5 s to delete'**
  String get hold5SToDelete;

  /// No description provided for @holdToSelect.
  ///
  /// In en, this message translates to:
  /// **'Hold to select'**
  String get holdToSelect;

  /// No description provided for @howOftenThePhoneReadsYour.
  ///
  /// In en, this message translates to:
  /// **'How often the phone reads your location (GPS, Wi-Fi, cell towers and motion sensors combined, like Google Maps). 1 s is the most precise and uses the most battery; longer saves battery, the dot still glides in between. No GPS at all while the app is in the background. For the best fix keep Google Location Accuracy and Wi-Fi scanning on.'**
  String get howOftenThePhoneReadsYour;

  /// No description provided for @howSeeThroughThePanelsOver.
  ///
  /// In en, this message translates to:
  /// **'How see-through the panels over the map are (survey buttons, resource picker, top bar). At 100% the panels match the bottom navigation bar exactly.'**
  String get howSeeThroughThePanelsOver;

  /// No description provided for @howSupervisorsWork.
  ///
  /// In en, this message translates to:
  /// **'How supervisors work'**
  String get howSupervisorsWork;

  /// No description provided for @iAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get iAgree;

  /// No description provided for @iconSymbolColour.
  ///
  /// In en, this message translates to:
  /// **'Icon & Symbol Colour'**
  String get iconSymbolColour;

  /// No description provided for @iconsButtonsSlidersAndHighlights.
  ///
  /// In en, this message translates to:
  /// **'Icons, buttons, sliders and highlights.'**
  String get iconsButtonsSlidersAndHighlights;

  /// No description provided for @idle.
  ///
  /// In en, this message translates to:
  /// **'IDLE'**
  String get idle;

  /// No description provided for @imageCredits.
  ///
  /// In en, this message translates to:
  /// **'Image credits'**
  String get imageCredits;

  /// No description provided for @inH.
  ///
  /// In en, this message translates to:
  /// **'In {p1} h'**
  String inH(Object p1);

  /// No description provided for @inResearch.
  ///
  /// In en, this message translates to:
  /// **'In research'**
  String get inResearch;

  /// No description provided for @inTheAppSSettingsOpen.
  ///
  /// In en, this message translates to:
  /// **'In the app\'s settings, open Permissions, Location, choose Allow only while using the app and turn on Use precise location.'**
  String get inTheAppSSettingsOpen;

  /// No description provided for @inTraining.
  ///
  /// In en, this message translates to:
  /// **'In training'**
  String get inTraining;

  /// No description provided for @inTraining2.
  ///
  /// In en, this message translates to:
  /// **'In training · {p1}'**
  String inTraining2(Object p1);

  /// No description provided for @interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interface;

  /// No description provided for @intlWaters.
  ///
  /// In en, this message translates to:
  /// **'Intl. waters'**
  String get intlWaters;

  /// No description provided for @isItWorthIt.
  ///
  /// In en, this message translates to:
  /// **'Is it worth it?'**
  String get isItWorthIt;

  /// No description provided for @itemOfAnotherCompany.
  ///
  /// In en, this message translates to:
  /// **'{item} of another company'**
  String itemOfAnotherCompany(Object item);

  /// No description provided for @itemOpOfAnotherCompany.
  ///
  /// In en, this message translates to:
  /// **'{item} · {op} of another company'**
  String itemOpOfAnotherCompany(Object item, Object op);

  /// No description provided for @keepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get keepIt;

  /// No description provided for @kwhMakingH.
  ///
  /// In en, this message translates to:
  /// **'kWh making / h'**
  String get kwhMakingH;

  /// No description provided for @kwhUsingH.
  ///
  /// In en, this message translates to:
  /// **'kWh using / h'**
  String get kwhUsingH;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageDevice.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get languageDevice;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @laterWithABiggerCampus.
  ///
  /// In en, this message translates to:
  /// **'Later, with a bigger Campus'**
  String get laterWithABiggerCampus;

  /// No description provided for @leaseExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Lease expires in: {p1}'**
  String leaseExpiresIn(Object p1);

  /// No description provided for @leaseNinetyRenew.
  ///
  /// In en, this message translates to:
  /// **'Lease 90 days, renew'**
  String get leaseNinetyRenew;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level {p1}'**
  String level(Object p1);

  /// No description provided for @levelOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Level {lv} / {total}'**
  String levelOfTotal(Object lv, Object total);

  /// No description provided for @levelShort.
  ///
  /// In en, this message translates to:
  /// **'Lv {level}'**
  String levelShort(Object level);

  /// No description provided for @lighter.
  ///
  /// In en, this message translates to:
  /// **'Lighter'**
  String get lighter;

  /// No description provided for @linkAppleAccount.
  ///
  /// In en, this message translates to:
  /// **'Link your Apple account on an iPhone'**
  String get linkAppleAccount;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// No description provided for @linkGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'Link your Google account'**
  String get linkGoogleAccount;

  /// No description provided for @linkedYouCanSignInWith.
  ///
  /// In en, this message translates to:
  /// **'Linked: you can sign in with this account now.'**
  String get linkedYouCanSignInWith;

  /// No description provided for @linkingDidNotWorkPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Linking did not work. Please try again.'**
  String get linkingDidNotWorkPleaseTry;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @logABuyer.
  ///
  /// In en, this message translates to:
  /// **'a buyer'**
  String get logABuyer;

  /// No description provided for @logBought.
  ///
  /// In en, this message translates to:
  /// **'Bought {qty} {name} for {cost}'**
  String logBought(Object cost, Object name, Object qty);

  /// No description provided for @logBoughtFrom.
  ///
  /// In en, this message translates to:
  /// **'Bought {qty} {name} for {cost} from {seller}'**
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller);

  /// No description provided for @logBuiltHex.
  ///
  /// In en, this message translates to:
  /// **'Built a {name} hex (quality {quality}) for {cost}'**
  String logBuiltHex(Object cost, Object name, Object quality);

  /// No description provided for @logCampusMove.
  ///
  /// In en, this message translates to:
  /// **'Campus move started'**
  String get logCampusMove;

  /// No description provided for @logCampusMoveCancelled.
  ///
  /// In en, this message translates to:
  /// **'Campus move cancelled'**
  String get logCampusMoveCancelled;

  /// No description provided for @logCampusMoved.
  ///
  /// In en, this message translates to:
  /// **'Campus moved'**
  String get logCampusMoved;

  /// No description provided for @logCampusPlaced.
  ///
  /// In en, this message translates to:
  /// **'Campus placed'**
  String get logCampusPlaced;

  /// No description provided for @logCampusUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Campus level {level} for {cost}'**
  String logCampusUpgrade(Object cost, Object level);

  /// No description provided for @logCampusVisit.
  ///
  /// In en, this message translates to:
  /// **'Campus visited'**
  String get logCampusVisit;

  /// No description provided for @logDailyReward.
  ///
  /// In en, this message translates to:
  /// **'Daily reward, day {day}: {credits}'**
  String logDailyReward(Object credits, Object day);

  /// No description provided for @logDarkMatter.
  ///
  /// In en, this message translates to:
  /// **'Dark matter research level {level}'**
  String logDarkMatter(Object level);

  /// No description provided for @logEducation.
  ///
  /// In en, this message translates to:
  /// **'A supervisor started a {step} ({cost}, {books} books)'**
  String logEducation(Object books, Object cost, Object step);

  /// No description provided for @logGaveUpHex.
  ///
  /// In en, this message translates to:
  /// **'Gave up a {name} hex ({refund} back)'**
  String logGaveUpHex(Object name, Object refund);

  /// No description provided for @logGaveUpHexes.
  ///
  /// In en, this message translates to:
  /// **'Gave up {n} hexes ({refund} back)'**
  String logGaveUpHexes(Object n, Object refund);

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logPlantFirst.
  ///
  /// In en, this message translates to:
  /// **'Built a {name} for {cost}'**
  String logPlantFirst(Object cost, Object name);

  /// No description provided for @logPlantLevel.
  ///
  /// In en, this message translates to:
  /// **'{name} level {level} for {cost}'**
  String logPlantLevel(Object cost, Object level, Object name);

  /// No description provided for @logRename.
  ///
  /// In en, this message translates to:
  /// **'Renamed the company to {name}'**
  String logRename(Object name);

  /// No description provided for @logRenewedHex.
  ///
  /// In en, this message translates to:
  /// **'Renewed the lease of a {name} hex for {cost}'**
  String logRenewedHex(Object cost, Object name);

  /// No description provided for @logRenewedLeases.
  ///
  /// In en, this message translates to:
  /// **'Renewed {n} leases for {cost}'**
  String logRenewedLeases(Object cost, Object n);

  /// No description provided for @logSold.
  ///
  /// In en, this message translates to:
  /// **'Sold {qty}{unit} {name} for {credits}'**
  String logSold(Object credits, Object name, Object qty, Object unit);

  /// No description provided for @logSoldTo.
  ///
  /// In en, this message translates to:
  /// **'Sold {qty} {name} to {buyer} for {earned}'**
  String logSoldTo(Object buyer, Object earned, Object name, Object qty);

  /// No description provided for @logStorageUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Central Storage level {level} for {cost}'**
  String logStorageUpgrade(Object cost, Object level);

  /// No description provided for @logSurvey.
  ///
  /// In en, this message translates to:
  /// **'Government survey, {radius} m, for {cost}'**
  String logSurvey(Object cost, Object radius);

  /// No description provided for @logSwitchedHex.
  ///
  /// In en, this message translates to:
  /// **'Switched a hex to {name} (quality {quality}) for {cost}'**
  String logSwitchedHex(Object cost, Object name, Object quality);

  /// No description provided for @logToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get logToday;

  /// No description provided for @logYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get logYesterday;

  /// No description provided for @look.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get look;

  /// No description provided for @lv.
  ///
  /// In en, this message translates to:
  /// **'Lv {p1}'**
  String lv(Object p1);

  /// No description provided for @makeTheGoodsInYourPlants2.
  ///
  /// In en, this message translates to:
  /// **'Make the goods in your plants or buy them on the Market, then ship them from Central Storage. A delivery pays 10 to 50 % more than the goods are worth. A finished quest is followed by a new one the next day.'**
  String get makeTheGoodsInYourPlants2;

  /// No description provided for @makesHour.
  ///
  /// In en, this message translates to:
  /// **'Makes / hour'**
  String get makesHour;

  /// No description provided for @mapBehindTheStatusBar.
  ///
  /// In en, this message translates to:
  /// **'Map behind the status bar'**
  String get mapBehindTheStatusBar;

  /// No description provided for @mapPanels.
  ///
  /// In en, this message translates to:
  /// **'Map Panels'**
  String get mapPanels;

  /// No description provided for @market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get market;

  /// No description provided for @marketAboveAsk.
  ///
  /// In en, this message translates to:
  /// **'Above the system ASK price.'**
  String get marketAboveAsk;

  /// No description provided for @marketAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Authorization: {amount}'**
  String marketAuthorization(Object amount);

  /// No description provided for @marketAuthorizationLabel.
  ///
  /// In en, this message translates to:
  /// **'Authorization:'**
  String get marketAuthorizationLabel;

  /// No description provided for @marketBackToMarket.
  ///
  /// In en, this message translates to:
  /// **'Back to the Market'**
  String get marketBackToMarket;

  /// No description provided for @marketBelowBid.
  ///
  /// In en, this message translates to:
  /// **'Below the system BID price.'**
  String get marketBelowBid;

  /// No description provided for @marketBuyFromSystem.
  ///
  /// In en, this message translates to:
  /// **'Buy from the system'**
  String get marketBuyFromSystem;

  /// No description provided for @marketBuyOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Buy order placed'**
  String get marketBuyOrderPlaced;

  /// No description provided for @marketBuyOrderUpdated.
  ///
  /// In en, this message translates to:
  /// **'Buy order updated'**
  String get marketBuyOrderUpdated;

  /// No description provided for @marketBuyOrders.
  ///
  /// In en, this message translates to:
  /// **'Buy orders'**
  String get marketBuyOrders;

  /// No description provided for @marketEditBuyOrder.
  ///
  /// In en, this message translates to:
  /// **'Edit buy order'**
  String get marketEditBuyOrder;

  /// No description provided for @marketEscrowNote.
  ///
  /// In en, this message translates to:
  /// **'Authorization reserves that amount for filling the market order, like escrow. Unfilled quantity is refunded on cancel or after 2 days. Editing the price puts the order behind older ones at the same price.'**
  String get marketEscrowNote;

  /// No description provided for @marketNoBuyOrders.
  ///
  /// In en, this message translates to:
  /// **'No buy orders from players yet.'**
  String get marketNoBuyOrders;

  /// No description provided for @marketNoneInStorage.
  ///
  /// In en, this message translates to:
  /// **'None in storage'**
  String get marketNoneInStorage;

  /// No description provided for @marketNoneToSell.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any to sell.'**
  String get marketNoneToSell;

  /// No description provided for @marketNotEnoughCreditsOrRoom.
  ///
  /// In en, this message translates to:
  /// **'Not enough credits or room in Central Storage.'**
  String get marketNotEnoughCreditsOrRoom;

  /// No description provided for @marketNothingToSell.
  ///
  /// In en, this message translates to:
  /// **'Nothing to sell'**
  String get marketNothingToSell;

  /// No description provided for @marketOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled, credits returned'**
  String get marketOrderCancelled;

  /// No description provided for @marketOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'The order did not go through. Try again.'**
  String get marketOrderFailed;

  /// No description provided for @marketPlaceBuyOrder.
  ///
  /// In en, this message translates to:
  /// **'Place buy order'**
  String get marketPlaceBuyOrder;

  /// No description provided for @marketPlayerPays.
  ///
  /// In en, this message translates to:
  /// **'a player pays'**
  String get marketPlayerPays;

  /// No description provided for @marketPricePerUnit.
  ///
  /// In en, this message translates to:
  /// **'Price per unit'**
  String get marketPricePerUnit;

  /// No description provided for @marketQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity: {qty}'**
  String marketQuantity(Object qty);

  /// No description provided for @marketSalesTax.
  ///
  /// In en, this message translates to:
  /// **'Sales tax'**
  String get marketSalesTax;

  /// No description provided for @marketSellUpTo.
  ///
  /// In en, this message translates to:
  /// **'Sell · up to {amount}'**
  String marketSellUpTo(Object amount);

  /// No description provided for @marketSellingFills.
  ///
  /// In en, this message translates to:
  /// **'Selling fills the best orders first, then the system. The seller pays the sales tax; buying is tax-free. At equal prices the older order is served first.'**
  String get marketSellingFills;

  /// No description provided for @marketSortAtoZ.
  ///
  /// In en, this message translates to:
  /// **'A to Z'**
  String get marketSortAtoZ;

  /// No description provided for @marketSortLowestTax.
  ///
  /// In en, this message translates to:
  /// **'Lowest tax'**
  String get marketSortLowestTax;

  /// No description provided for @marketSortYouOwn.
  ///
  /// In en, this message translates to:
  /// **'You own'**
  String get marketSortYouOwn;

  /// No description provided for @marketSystemPays.
  ///
  /// In en, this message translates to:
  /// **'the system pays'**
  String get marketSystemPays;

  /// No description provided for @marketTaxNote.
  ///
  /// In en, this message translates to:
  /// **'Sellers pay a sales tax of {minPct} to {maxPct} %, lowest on items few companies make. Buying is tax-free.'**
  String marketTaxNote(Object maxPct, Object minPct);

  /// No description provided for @marketTaxShort.
  ///
  /// In en, this message translates to:
  /// **'tax'**
  String get marketTaxShort;

  /// No description provided for @marketTheSystem.
  ///
  /// In en, this message translates to:
  /// **'The system'**
  String get marketTheSystem;

  /// No description provided for @marketTutBuyBody.
  ///
  /// In en, this message translates to:
  /// **'The system always sells at this price, and buying is tax-free. Tap here and buy the 10 books your first Course needs.'**
  String get marketTutBuyBody;

  /// No description provided for @marketYouHave.
  ///
  /// In en, this message translates to:
  /// **'You have {amount}'**
  String marketYouHave(Object amount);

  /// No description provided for @marketYouHaveRoom.
  ///
  /// In en, this message translates to:
  /// **'You have {owned} · room for {space}{unit}'**
  String marketYouHaveRoom(Object owned, Object space, Object unit);

  /// No description provided for @marketYourBuyOrder.
  ///
  /// In en, this message translates to:
  /// **'Your buy order: {qty} at {price}'**
  String marketYourBuyOrder(Object price, Object qty);

  /// No description provided for @marketYourBuyOrders.
  ///
  /// In en, this message translates to:
  /// **'Your buy orders'**
  String get marketYourBuyOrders;

  /// No description provided for @masterOnOffForAllGame.
  ///
  /// In en, this message translates to:
  /// **'Master on/off for all game alerts'**
  String get masterOnOffForAllGame;

  /// No description provided for @maximumHelper.
  ///
  /// In en, this message translates to:
  /// **'Maximum: {max}'**
  String maximumHelper(Object max);

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {p1}'**
  String memberSince(Object p1);

  /// No description provided for @minLeft.
  ///
  /// In en, this message translates to:
  /// **'{p1} min left'**
  String minLeft(Object p1);

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @moreOverflow.
  ///
  /// In en, this message translates to:
  /// **'More / overflow'**
  String get moreOverflow;

  /// No description provided for @moreWaiting.
  ///
  /// In en, this message translates to:
  /// **'{p1} more waiting'**
  String moreWaiting(Object p1);

  /// No description provided for @moreWith.
  ///
  /// In en, this message translates to:
  /// **'+{p1} % more with {p2}'**
  String moreWith(Object p1, Object p2);

  /// No description provided for @mostEverMade.
  ///
  /// In en, this message translates to:
  /// **'Most ever made'**
  String get mostEverMade;

  /// No description provided for @moveHere.
  ///
  /// In en, this message translates to:
  /// **'Move here'**
  String get moveHere;

  /// No description provided for @moveYourCampus.
  ///
  /// In en, this message translates to:
  /// **'Move your Campus'**
  String get moveYourCampus;

  /// No description provided for @moveYourCampusHere.
  ///
  /// In en, this message translates to:
  /// **'Move your Campus here?'**
  String get moveYourCampusHere;

  /// No description provided for @movedInYourPlantsPauseUntil.
  ///
  /// In en, this message translates to:
  /// **'Moved in {p1}. Your plants pause until then.'**
  String movedInYourPlantsPauseUntil(Object p1);

  /// No description provided for @myCountry.
  ///
  /// In en, this message translates to:
  /// **'My country'**
  String get myCountry;

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @nameMustBe20CharactersOr.
  ///
  /// In en, this message translates to:
  /// **'Name must be 20 characters or less'**
  String get nameMustBe20CharactersOr;

  /// No description provided for @nameYourCompany.
  ///
  /// In en, this message translates to:
  /// **'Name your company'**
  String get nameYourCompany;

  /// No description provided for @needsBooksYouHave.
  ///
  /// In en, this message translates to:
  /// **'Needs {p1} books, you have {p2}'**
  String needsBooksYouHave(Object p1, Object p2);

  /// No description provided for @needsCredits.
  ///
  /// In en, this message translates to:
  /// **'Needs {amount}'**
  String needsCredits(Object amount);

  /// No description provided for @netProfitH.
  ///
  /// In en, this message translates to:
  /// **'Net profit / h'**
  String get netProfitH;

  /// No description provided for @newCompanyName.
  ///
  /// In en, this message translates to:
  /// **'New company name'**
  String get newCompanyName;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @nextBonusOnDay.
  ///
  /// In en, this message translates to:
  /// **'Next bonus on day {p1}'**
  String nextBonusOnDay(Object p1);

  /// No description provided for @nextLevel.
  ///
  /// In en, this message translates to:
  /// **'Next level'**
  String get nextLevel;

  /// No description provided for @noAtThisSpot.
  ///
  /// In en, this message translates to:
  /// **'No {p1} at this spot.'**
  String noAtThisSpot(Object p1);

  /// No description provided for @noCampusYet.
  ///
  /// In en, this message translates to:
  /// **'No Campus yet'**
  String get noCampusYet;

  /// No description provided for @noFpsLimit.
  ///
  /// In en, this message translates to:
  /// **'No FPS limit'**
  String get noFpsLimit;

  /// No description provided for @noHexesLeftHere.
  ///
  /// In en, this message translates to:
  /// **'No hexes left here.'**
  String get noHexesLeftHere;

  /// No description provided for @noHexesYetSurveyOnThe.
  ///
  /// In en, this message translates to:
  /// **'No hexes yet. Survey on the map, then build where the colours are hot.'**
  String get noHexesYetSurveyOnThe;

  /// No description provided for @noLocationYet.
  ///
  /// In en, this message translates to:
  /// **'No location yet'**
  String get noLocationYet;

  /// No description provided for @noOneHasMadeAnyYet.
  ///
  /// In en, this message translates to:
  /// **'No one has made any yet. Be the first.'**
  String get noOneHasMadeAnyYet;

  /// No description provided for @noPriceData.
  ///
  /// In en, this message translates to:
  /// **'No price data'**
  String get noPriceData;

  /// No description provided for @noQuestsRightNow.
  ///
  /// In en, this message translates to:
  /// **'No quests right now'**
  String get noQuestsRightNow;

  /// No description provided for @noSupervisor.
  ///
  /// In en, this message translates to:
  /// **'No supervisor'**
  String get noSupervisor;

  /// No description provided for @noTabsPinnedAllAppearIn.
  ///
  /// In en, this message translates to:
  /// **'No tabs pinned: all appear in More'**
  String get noTabsPinnedAllAppearIn;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailable;

  /// No description provided for @notEnoughCredits.
  ///
  /// In en, this message translates to:
  /// **'Not enough credits'**
  String get notEnoughCredits;

  /// No description provided for @notEnoughCreditsYet.
  ///
  /// In en, this message translates to:
  /// **'Not enough credits yet'**
  String get notEnoughCreditsYet;

  /// No description provided for @notEnoughYet.
  ///
  /// In en, this message translates to:
  /// **'Not enough yet'**
  String get notEnoughYet;

  /// No description provided for @notForSaleForDarkMatter.
  ///
  /// In en, this message translates to:
  /// **'Not for sale: for dark matter research'**
  String get notForSaleForDarkMatter;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get nothingFound;

  /// No description provided for @nothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get nothingYet;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @nowYouHaveOf.
  ///
  /// In en, this message translates to:
  /// **'Now +{p1} % · you have {p2} of {p3}'**
  String nowYouHaveOf(Object p1, Object p2, Object p3);

  /// No description provided for @ofDone.
  ///
  /// In en, this message translates to:
  /// **'{p1} of {p2} done'**
  String ofDone(Object p1, Object p2);

  /// No description provided for @ofInStorage.
  ///
  /// In en, this message translates to:
  /// **'{p1} of {p2} in storage · {p3}'**
  String ofInStorage(Object p1, Object p2, Object p3);

  /// No description provided for @ofStars.
  ///
  /// In en, this message translates to:
  /// **'{p1} of {p2} stars'**
  String ofStars(Object p1, Object p2);

  /// No description provided for @ofUnits.
  ///
  /// In en, this message translates to:
  /// **'{p1} of {p2} units ({p3} %)'**
  String ofUnits(Object p1, Object p2, Object p3);

  /// No description provided for @onceAMonthLikePlacingA.
  ///
  /// In en, this message translates to:
  /// **'Once a month, like placing a hex: within 100 m of you. Takes 24 hours.'**
  String get onceAMonthLikePlacingA;

  /// No description provided for @oneLevel.
  ///
  /// In en, this message translates to:
  /// **'1 level'**
  String get oneLevel;

  /// No description provided for @onePlaceInClass.
  ///
  /// In en, this message translates to:
  /// **'one more place in class'**
  String get onePlaceInClass;

  /// No description provided for @oneSupervisorTrainsInTheTraining.
  ///
  /// In en, this message translates to:
  /// **'One supervisor trains in the training slot, the others wait in the queue; more queue places come with Campus levels. Drag the waiting ones to change their order, and cancel one to get everything back. Tap here to see yours.'**
  String get oneSupervisorTrainsInTheTraining;

  /// No description provided for @oneTrainsInTheTrainingSlot2.
  ///
  /// In en, this message translates to:
  /// **'One trains in the training slot, the others wait in the queue; more queue places come with the Campus level. Drag to change the order; cancelling a waiting one gives back everything. The one in training can\'t be cancelled.'**
  String get oneTrainsInTheTrainingSlot2;

  /// No description provided for @onlyLettersAllowed.
  ///
  /// In en, this message translates to:
  /// **'Only letters, digits, spaces and . , [ ] ( ) - allowed'**
  String get onlyLettersAllowed;

  /// No description provided for @opOwnerLine.
  ///
  /// In en, this message translates to:
  /// **'{op} · {owner}'**
  String opOwnerLine(Object op, Object owner);

  /// No description provided for @opacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get opacity;

  /// No description provided for @opacityPalette.
  ///
  /// In en, this message translates to:
  /// **'Opacity · palette'**
  String get opacityPalette;

  /// No description provided for @openAppSettings.
  ///
  /// In en, this message translates to:
  /// **'Open app settings'**
  String get openAppSettings;

  /// No description provided for @openLocationSettings.
  ///
  /// In en, this message translates to:
  /// **'Open location settings'**
  String get openLocationSettings;

  /// No description provided for @openresIsPlayedOnAReal.
  ///
  /// In en, this message translates to:
  /// **'OpenRes is played on a real map, so it uses your location while the app is open: to show the map around you and to check distances when you survey, build or visit your Campus.\n\nYour position is sent to the game server only with those actions. It is never used for ads or sold, and it is not collected while the app is closed. Other players see only the hexes and campuses you place, not where you are.\n\nMore in More › Privacy policy.'**
  String get openresIsPlayedOnAReal;

  /// No description provided for @openresIsPlayedOnTheReal.
  ///
  /// In en, this message translates to:
  /// **'OpenRes is played on the real map, so the phone\'s location has to be on.'**
  String get openresIsPlayedOnTheReal;

  /// No description provided for @openresIsPlayedOnTheReal2.
  ///
  /// In en, this message translates to:
  /// **'OpenRes is played on the real map, so it needs your exact position while the app is open.'**
  String get openresIsPlayedOnTheReal2;

  /// No description provided for @openresNeedsYourExactPositionHexes.
  ///
  /// In en, this message translates to:
  /// **'OpenRes needs your exact position: hexes and surveys depend on where you really stand. Approximate location can be kilometres off.'**
  String get openresNeedsYourExactPositionHexes;

  /// No description provided for @opensAtCampusLevel.
  ///
  /// In en, this message translates to:
  /// **'Opens at Campus level {p1}'**
  String opensAtCampusLevel(Object p1);

  /// No description provided for @openstreetmapContributors.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get openstreetmapContributors;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @outOfEfficiency.
  ///
  /// In en, this message translates to:
  /// **'+{p1} % out of +{p2} % Efficiency'**
  String outOfEfficiency(Object p1, Object p2);

  /// No description provided for @overall.
  ///
  /// In en, this message translates to:
  /// **'Overall'**
  String get overall;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'Per day: '**
  String get perDay;

  /// No description provided for @perUnit.
  ///
  /// In en, this message translates to:
  /// **'{p1} per unit{p2}'**
  String perUnit(String p1, String p2);

  /// No description provided for @perUnitInclTax.
  ///
  /// In en, this message translates to:
  /// **'{p1} per unit incl. {p2}% tax'**
  String perUnitInclTax(Object p1, Object p2);

  /// No description provided for @performance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performance;

  /// No description provided for @pinToBar.
  ///
  /// In en, this message translates to:
  /// **'Pin to bar'**
  String get pinToBar;

  /// No description provided for @pinnedTabsDragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Pinned tabs (drag to reorder)'**
  String get pinnedTabsDragToReorder;

  /// No description provided for @placeHere.
  ///
  /// In en, this message translates to:
  /// **'Place here'**
  String get placeHere;

  /// No description provided for @placeIt.
  ///
  /// In en, this message translates to:
  /// **'Place it'**
  String get placeIt;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place order'**
  String get placeOrder;

  /// No description provided for @placeYourCampus.
  ///
  /// In en, this message translates to:
  /// **'Place your Campus'**
  String get placeYourCampus;

  /// No description provided for @placeYourCampusHere.
  ///
  /// In en, this message translates to:
  /// **'Place your Campus here?'**
  String get placeYourCampusHere;

  /// No description provided for @placeYourCampusOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Place your Campus on the map first: the plants are built inside it.'**
  String get placeYourCampusOnTheMap;

  /// No description provided for @plants.
  ///
  /// In en, this message translates to:
  /// **'Plants'**
  String get plants;

  /// No description provided for @plantsSitInsideYourCampusAnd.
  ///
  /// In en, this message translates to:
  /// **'Plants sit inside your Campus and turn raw materials into goods worth more, like wood into lumber into furniture. They need their inputs and electricity in Storage, so make power with solar farms, wind farms or a power plant.'**
  String get plantsSitInsideYourCampusAnd;

  /// No description provided for @playGamesFailed.
  ///
  /// In en, this message translates to:
  /// **'Play Games sign-in did not work. Please use Sign in with Google.'**
  String get playGamesFailed;

  /// No description provided for @player.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get player;

  /// No description provided for @playersPaidDailyAverageDashed.
  ///
  /// In en, this message translates to:
  /// **'Players paid (daily average, dashed)'**
  String get playersPaidDailyAverageDashed;

  /// No description provided for @pleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get pleaseTryAgain;

  /// No description provided for @powerSupply.
  ///
  /// In en, this message translates to:
  /// **'Power supply'**
  String get powerSupply;

  /// No description provided for @powerSupplyInfo.
  ///
  /// In en, this message translates to:
  /// **'The percentage shows how much of the electricity your running plants need is made right now: 0 % no power, 100 % exactly enough, over 100 % more than needed. Red up to 50 %, orange up to 75 %, green above.'**
  String get powerSupplyInfo;

  /// No description provided for @priceHistory.
  ///
  /// In en, this message translates to:
  /// **'Price history'**
  String get priceHistory;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @production.
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get production;

  /// No description provided for @productionLabel.
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get productionLabel;

  /// No description provided for @profileSettingsOverflow.
  ///
  /// In en, this message translates to:
  /// **'Profile, settings & overflow'**
  String get profileSettingsOverflow;

  /// No description provided for @progressOf.
  ///
  /// In en, this message translates to:
  /// **'{p1} of {p2} · {p3}'**
  String progressOf(Object p1, Object p2, Object p3);

  /// No description provided for @providerApple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get providerApple;

  /// No description provided for @providerGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get providerGoogle;

  /// No description provided for @purchaseFullGame.
  ///
  /// In en, this message translates to:
  /// **'Purchase full game'**
  String get purchaseFullGame;

  /// No description provided for @putTantalum180mIntoResearchEvery.
  ///
  /// In en, this message translates to:
  /// **'Put Tantalum-180m into research: every level adds 1 % to everything your company makes, for good.'**
  String get putTantalum180mIntoResearchEvery;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// No description provided for @quality2.
  ///
  /// In en, this message translates to:
  /// **'{p1} · quality {p2} %'**
  String quality2(Object p1, Object p2);

  /// No description provided for @qualityIsLow.
  ///
  /// In en, this message translates to:
  /// **'Quality is low. Check the survey: hotter colours are better.'**
  String get qualityIsLow;

  /// No description provided for @qualityLease.
  ///
  /// In en, this message translates to:
  /// **'Quality {quality} % · {lease}'**
  String qualityLease(Object lease, Object quality);

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @questsAreExtraEachOnePays2.
  ///
  /// In en, this message translates to:
  /// **'Quests are extra: each one pays when you finish it, and one is always quick. They end at midnight (UTC) and new ones come every day. They don\'t affect your streak.'**
  String get questsAreExtraEachOnePays2;

  /// No description provided for @queue.
  ///
  /// In en, this message translates to:
  /// **'Queue:'**
  String get queue;

  /// No description provided for @radiusM.
  ///
  /// In en, this message translates to:
  /// **'Radius: {p1} m'**
  String radiusM(Object p1);

  /// No description provided for @rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rank;

  /// No description provided for @rankedByCampusLevel.
  ///
  /// In en, this message translates to:
  /// **'Ranked by Campus level.'**
  String get rankedByCampusLevel;

  /// No description provided for @reachCampusLevelToSeeWhat.
  ///
  /// In en, this message translates to:
  /// **'Reach Campus level {p1} to see what comes next'**
  String reachCampusLevelToSeeWhat(Object p1);

  /// No description provided for @recall.
  ///
  /// In en, this message translates to:
  /// **'Recall'**
  String get recall;

  /// No description provided for @removeFromBar.
  ///
  /// In en, this message translates to:
  /// **'Remove from bar'**
  String get removeFromBar;

  /// No description provided for @removeThisCompanyAndAllIts.
  ///
  /// In en, this message translates to:
  /// **'Remove this company and all its data'**
  String get removeThisCompanyAndAllIts;

  /// No description provided for @renew.
  ///
  /// In en, this message translates to:
  /// **'Renew {p1}'**
  String renew(Object p1);

  /// No description provided for @renew2.
  ///
  /// In en, this message translates to:
  /// **'Renew ꞓ{p1}'**
  String renew2(Object p1);

  /// No description provided for @renew3.
  ///
  /// In en, this message translates to:
  /// **'Renew: {p1}'**
  String renew3(Object p1);

  /// No description provided for @renewAll.
  ///
  /// In en, this message translates to:
  /// **'Renew all {p1}'**
  String renewAll(Object p1);

  /// No description provided for @renewAllALeaseCanBe.
  ///
  /// In en, this message translates to:
  /// **'Renew all: a lease can be renewed a day after it was built or last renewed (next in {p1} h).'**
  String renewAllALeaseCanBe(Object p1);

  /// No description provided for @renewableInH.
  ///
  /// In en, this message translates to:
  /// **'Renewable in {p1} h'**
  String renewableInH(Object p1);

  /// No description provided for @renewingSetsItBackTo902.
  ///
  /// In en, this message translates to:
  /// **'Renewing sets it back to 90 days. The price grows with the days used, full from day 30: renewing near the end gives more days for the same price.'**
  String get renewingSetsItBackTo902;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reportThisCompany.
  ///
  /// In en, this message translates to:
  /// **'Report this company'**
  String get reportThisCompany;

  /// No description provided for @research.
  ///
  /// In en, this message translates to:
  /// **'Research'**
  String get research;

  /// No description provided for @resetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get resetToDefault;

  /// No description provided for @resetToDefault2.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get resetToDefault2;

  /// No description provided for @resources.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get resources;

  /// No description provided for @resourcesLabel.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get resourcesLabel;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @rewardAmount.
  ///
  /// In en, this message translates to:
  /// **'Reward: {amount}'**
  String rewardAmount(Object amount);

  /// No description provided for @roomForUnitsInAllElectricity.
  ///
  /// In en, this message translates to:
  /// **'Room for {p1} units in all. Electricity counts per kWh.'**
  String roomForUnitsInAllElectricity(Object p1);

  /// No description provided for @salesTax.
  ///
  /// In en, this message translates to:
  /// **'sales tax'**
  String get salesTax;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @scoreYourCompanyValueCreditsStorage.
  ///
  /// In en, this message translates to:
  /// **'Score: your company value (credits, storage and everything built).'**
  String get scoreYourCompanyValueCreditsStorage;

  /// No description provided for @seeTheFirstStepsAgain.
  ///
  /// In en, this message translates to:
  /// **'See the first steps again'**
  String get seeTheFirstStepsAgain;

  /// No description provided for @seeThroughTabBarOnThe.
  ///
  /// In en, this message translates to:
  /// **'See-through tab bar on the map'**
  String get seeThroughTabBarOnThe;

  /// No description provided for @sell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get sell;

  /// No description provided for @sellItem.
  ///
  /// In en, this message translates to:
  /// **'Sell {item}'**
  String sellItem(Object item);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @ship.
  ///
  /// In en, this message translates to:
  /// **'Ship'**
  String get ship;

  /// No description provided for @showOlder.
  ///
  /// In en, this message translates to:
  /// **'Show older'**
  String get showOlder;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithPlayGames.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Play Games'**
  String get signInWithPlayGames;

  /// No description provided for @signInWithYourGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Google account to play. New here? You choose a company name next.'**
  String get signInWithYourGoogleAccount;

  /// No description provided for @skipTutorial.
  ///
  /// In en, this message translates to:
  /// **'Skip tutorial'**
  String get skipTutorial;

  /// No description provided for @slideToInvest.
  ///
  /// In en, this message translates to:
  /// **'Slide to invest'**
  String get slideToInvest;

  /// No description provided for @slideToSurveyTheLandAround.
  ///
  /// In en, this message translates to:
  /// **'Slide to survey the land around the crosshair. The map fills with colours: hotter colours mean better sugar beet. Drag the map to look around.'**
  String get slideToSurveyTheLandAround;

  /// No description provided for @slideToUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Slide to upgrade'**
  String get slideToUpgrade;

  /// No description provided for @soldFor.
  ///
  /// In en, this message translates to:
  /// **'Sold for ꞓ{p1}{p2}'**
  String soldFor(Object p1, Object p2);

  /// No description provided for @soldQtyName.
  ///
  /// In en, this message translates to:
  /// **'Sold {qty} × {name}'**
  String soldQtyName(Object name, Object qty);

  /// No description provided for @somethingWentWrongHereTapTo.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong here. Tap to reload.'**
  String get somethingWentWrongHereTapTo;

  /// No description provided for @sortLease.
  ///
  /// In en, this message translates to:
  /// **'Lease'**
  String get sortLease;

  /// No description provided for @sortOutput.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get sortOutput;

  /// No description provided for @sortQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get sortQuality;

  /// No description provided for @staffSupplies.
  ///
  /// In en, this message translates to:
  /// **'Staff supplies'**
  String get staffSupplies;

  /// No description provided for @staffWhoAreLookedAfterMake.
  ///
  /// In en, this message translates to:
  /// **'Staff who are looked after make more of everything: +{p1} % for each need you keep supplied. A full bar lasts {p2} days and the whole boost holds while it is at least half full. A new need opens as your Campus grows.'**
  String staffWhoAreLookedAfterMake(Object p1, Object p2);

  /// No description provided for @stageAtLevel.
  ///
  /// In en, this message translates to:
  /// **'{name} at level {level}'**
  String stageAtLevel(Object level, Object name);

  /// No description provided for @standby.
  ///
  /// In en, this message translates to:
  /// **'STANDBY'**
  String get standby;

  /// No description provided for @staysInStorage.
  ///
  /// In en, this message translates to:
  /// **'{p1}{p2} stays in storage'**
  String staysInStorage(Object p1, Object p2);

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @storageIsFullHexesAndPlants.
  ///
  /// In en, this message translates to:
  /// **'Storage is full: hexes and plants stop adding to it'**
  String get storageIsFullHexesAndPlants;

  /// No description provided for @strong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get strong;

  /// No description provided for @subtle.
  ///
  /// In en, this message translates to:
  /// **'Subtle'**
  String get subtle;

  /// No description provided for @sugarBeet.
  ///
  /// In en, this message translates to:
  /// **'Sugar beet'**
  String get sugarBeet;

  /// No description provided for @supervisor.
  ///
  /// In en, this message translates to:
  /// **'Supervisor'**
  String get supervisor;

  /// No description provided for @supervisor2.
  ///
  /// In en, this message translates to:
  /// **'Supervisor: {p1} (+{p2} %)'**
  String supervisor2(Object p1, Object p2);

  /// No description provided for @supervisors.
  ///
  /// In en, this message translates to:
  /// **'Supervisors'**
  String get supervisors;

  /// No description provided for @supervisorsAppointed.
  ///
  /// In en, this message translates to:
  /// **'supervisors / {p1} appointed'**
  String supervisorsAppointed(Object p1);

  /// No description provided for @supplied.
  ///
  /// In en, this message translates to:
  /// **'Supplied {p1} {p2}'**
  String supplied(Object p1, Object p2);

  /// No description provided for @supplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get supplies;

  /// No description provided for @supply.
  ///
  /// In en, this message translates to:
  /// **'Supply'**
  String get supply;

  /// No description provided for @supplyQty.
  ///
  /// In en, this message translates to:
  /// **'Supply {qty}'**
  String supplyQty(Object qty);

  /// No description provided for @surveyFailed.
  ///
  /// In en, this message translates to:
  /// **'Survey failed'**
  String get surveyFailed;

  /// No description provided for @surveyHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Survey Heatmap'**
  String get surveyHeatmap;

  /// No description provided for @surveyHere.
  ///
  /// In en, this message translates to:
  /// **'Survey here'**
  String get surveyHere;

  /// No description provided for @surveySettings.
  ///
  /// In en, this message translates to:
  /// **'Survey settings'**
  String get surveySettings;

  /// No description provided for @surveyTax.
  ///
  /// In en, this message translates to:
  /// **'Survey tax: ꞓ{p1}'**
  String surveyTax(Object p1);

  /// No description provided for @surveysAreMadeByTheGovernment2.
  ///
  /// In en, this message translates to:
  /// **'Surveys are made by the Government. It looks at how advanced your company is and allows bigger surveys as you grow; oddly enough, what it looks at is your Campus.'**
  String get surveysAreMadeByTheGovernment2;

  /// No description provided for @switchProduct.
  ///
  /// In en, this message translates to:
  /// **'Switch product'**
  String get switchProduct;

  /// No description provided for @switchProductCostsOneLeaseRenewal.
  ///
  /// In en, this message translates to:
  /// **'Switch product (costs one lease renewal)'**
  String get switchProductCostsOneLeaseRenewal;

  /// No description provided for @switchedOffSwitchItOnTo.
  ///
  /// In en, this message translates to:
  /// **'Switched off. Switch it on to work.'**
  String get switchedOffSwitchItOnTo;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @systemBuysAtBid.
  ///
  /// In en, this message translates to:
  /// **'System buys at (BID)'**
  String get systemBuysAtBid;

  /// No description provided for @systemPriceNoBuyOrdersAbove.
  ///
  /// In en, this message translates to:
  /// **'System price {p1}{p2} (no buy orders above it)'**
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2);

  /// No description provided for @systemSellsAtAsk.
  ///
  /// In en, this message translates to:
  /// **'System sells at (ASK)'**
  String get systemSellsAtAsk;

  /// No description provided for @t30D.
  ///
  /// In en, this message translates to:
  /// **'30 d'**
  String get t30D;

  /// No description provided for @t325LettersDigitsSpacesAnd.
  ///
  /// In en, this message translates to:
  /// **'3-25 letters, digits, spaces and . , [ ] ( ) -'**
  String get t325LettersDigitsSpacesAnd;

  /// No description provided for @t365D.
  ///
  /// In en, this message translates to:
  /// **'365 d'**
  String get t365D;

  /// No description provided for @t7D.
  ///
  /// In en, this message translates to:
  /// **'7 d'**
  String get t7D;

  /// No description provided for @tContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tContinue;

  /// No description provided for @tRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get tRequired;

  /// No description provided for @ta.
  ///
  /// In en, this message translates to:
  /// **'Ta'**
  String get ta;

  /// No description provided for @tabCampus.
  ///
  /// In en, this message translates to:
  /// **'Campus'**
  String get tabCampus;

  /// No description provided for @tabCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get tabCompany;

  /// No description provided for @tabCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get tabCountries;

  /// No description provided for @tabHexes.
  ///
  /// In en, this message translates to:
  /// **'Hexes'**
  String get tabHexes;

  /// No description provided for @tabLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get tabLeaderboard;

  /// No description provided for @tabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// No description provided for @tabMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get tabMarket;

  /// No description provided for @tabProduction.
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get tabProduction;

  /// No description provided for @tabRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get tabRewards;

  /// No description provided for @tabStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get tabStorage;

  /// No description provided for @tabTantalum.
  ///
  /// In en, this message translates to:
  /// **'Tantalum'**
  String get tabTantalum;

  /// No description provided for @tantalum.
  ///
  /// In en, this message translates to:
  /// **'Tantalum'**
  String get tantalum;

  /// No description provided for @tantalum180m.
  ///
  /// In en, this message translates to:
  /// **'Tantalum-180m'**
  String get tantalum180m;

  /// No description provided for @tantalumRank.
  ///
  /// In en, this message translates to:
  /// **'Tantalum rank'**
  String get tantalumRank;

  /// No description provided for @tapTheTopBarToOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap the top bar to open Company'**
  String get tapTheTopBarToOpen;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'{p1} %'**
  String text(Object p1);

  /// No description provided for @textColour.
  ///
  /// In en, this message translates to:
  /// **'Text Colour'**
  String get textColour;

  /// No description provided for @thankYouAModeratorWillLook.
  ///
  /// In en, this message translates to:
  /// **'Thank you. A moderator will look at it.'**
  String get thankYouAModeratorWillLook;

  /// No description provided for @theCampusPicturesAndTheSmall2.
  ///
  /// In en, this message translates to:
  /// **'The Campus pictures and the small icons were drawn for this game. The other pictures are photos used under the licenses below (cropped and resized). Tap one to copy its source link.'**
  String get theCampusPicturesAndTheSmall2;

  /// No description provided for @theEducationQueue.
  ///
  /// In en, this message translates to:
  /// **'The education queue'**
  String get theEducationQueue;

  /// No description provided for @theGesturePillOrTheBack.
  ///
  /// In en, this message translates to:
  /// **'The gesture pill or the back/home buttons. Swipe up from the bottom edge to use them.'**
  String get theGesturePillOrTheBack;

  /// No description provided for @theHexIsDestroyedAndThe.
  ///
  /// In en, this message translates to:
  /// **'The hex is destroyed and the spot becomes free. You get back 30 % of the remaining lease: {p1}.'**
  String theHexIsDestroyedAndThe(Object p1);

  /// No description provided for @theHexIsMAwayBuild.
  ///
  /// In en, this message translates to:
  /// **'The hex is {p1} m away: build within 100 m.'**
  String theHexIsMAwayBuild(Object p1);

  /// No description provided for @theHexesAreGivenBackAnd.
  ///
  /// In en, this message translates to:
  /// **'The hexes are given back and anyone can build there. You get ꞓ{p1} back (30 % of what is left of their leases).'**
  String theHexesAreGivenBackAnd(Object p1);

  /// No description provided for @theLast7DaysTapA.
  ///
  /// In en, this message translates to:
  /// **'The last 7 days. Tap a place to see it on the map.'**
  String get theLast7DaysTapA;

  /// No description provided for @theMapButtons.
  ///
  /// In en, this message translates to:
  /// **'The map buttons'**
  String get theMapButtons;

  /// No description provided for @theMapShowsUnderTheBottom.
  ///
  /// In en, this message translates to:
  /// **'The map shows under the bottom tabs; other pages bring their own background'**
  String get theMapShowsUnderTheBottom;

  /// No description provided for @theMoreTabHoldsEveryOther.
  ///
  /// In en, this message translates to:
  /// **'The More tab holds every other page, plus Settings. In Settings you can pin your favourite tabs to the bottom bar. You can see this tutorial again any time: More › Settings › Game › Tutorial.'**
  String get theMoreTabHoldsEveryOther;

  /// No description provided for @theOneCompanyThatMadeThe.
  ///
  /// In en, this message translates to:
  /// **'The one company that made the most. The Tantalum leaderboard ranks what companies put into research.'**
  String get theOneCompanyThatMadeThe;

  /// No description provided for @theOverallScoresOfEveryCompany.
  ///
  /// In en, this message translates to:
  /// **'The overall scores of every company of a country added up.'**
  String get theOverallScoresOfEveryCompany;

  /// No description provided for @theQueueIsFullWaitFor.
  ///
  /// In en, this message translates to:
  /// **'The queue is full: wait for a place'**
  String get theQueueIsFullWaitFor;

  /// No description provided for @theRarestNaturalIsotopeWeKnow2.
  ///
  /// In en, this message translates to:
  /// **'The rarest natural isotope we know: no one has ever seen it decay. Your isotope lab makes it from tantalum and supercomputers. It can\'t be sold, only made, and put into dark matter research on the Campus: every level adds 1 % to everything your company makes. Research opens once all 500 supervisors are educated to Master\'s (Campus level 50).'**
  String get theRarestNaturalIsotopeWeKnow2;

  /// No description provided for @theRealWorldIsYourMap.
  ///
  /// In en, this message translates to:
  /// **'The real world is your map. You run a company: find good land, lease hexes on it and sell what they make.\n\nYou can see this tutorial again any time in More › Settings › Game › Tutorial.'**
  String get theRealWorldIsYourMap;

  /// No description provided for @thenSlideToBuild.
  ///
  /// In en, this message translates to:
  /// **'{p1} Then slide to build.'**
  String thenSlideToBuild(Object p1);

  /// No description provided for @thisBuildHasNoThirdParty.
  ///
  /// In en, this message translates to:
  /// **'This build has no third-party pictures.'**
  String get thisBuildHasNoThirdParty;

  /// No description provided for @thisChangeCostsYouHaveEvery.
  ///
  /// In en, this message translates to:
  /// **'This change costs ꞓ{p1} (you have ꞓ{p2}). Every further change costs ꞓ{p3} more.'**
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3);

  /// No description provided for @thisIsWhatYourHexesProduce.
  ///
  /// In en, this message translates to:
  /// **'This is what your hexes produce. For a start it is sugar beet: it grows well almost everywhere and every company can use it. Later you pick other resources here, and other categories right next to it.'**
  String get thisIsWhatYourHexesProduce;

  /// No description provided for @thisNeedsPreciseLocation.
  ///
  /// In en, this message translates to:
  /// **'This needs precise location'**
  String get thisNeedsPreciseLocation;

  /// No description provided for @toReachItCentralStorageLevel.
  ///
  /// In en, this message translates to:
  /// **'To reach it: ꞓ{p1}{p2}, Central Storage level {p3}'**
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3);

  /// No description provided for @todaySRewardIsYoursCome.
  ///
  /// In en, this message translates to:
  /// **'Today\'s reward is yours. Come back tomorrow.'**
  String get todaySRewardIsYoursCome;

  /// No description provided for @todayYouGet.
  ///
  /// In en, this message translates to:
  /// **'Today you get'**
  String get todayYouGet;

  /// No description provided for @tooFar.
  ///
  /// In en, this message translates to:
  /// **'Too far'**
  String get tooFar;

  /// No description provided for @topBar.
  ///
  /// In en, this message translates to:
  /// **'Top bar'**
  String get topBar;

  /// No description provided for @topUpdates.
  ///
  /// In en, this message translates to:
  /// **'Top {top} · updates every 5 minutes'**
  String topUpdates(Object top);

  /// No description provided for @topUpdatesEvery5Minutes.
  ///
  /// In en, this message translates to:
  /// **'Top {p1} · updates every 5 minutes'**
  String topUpdatesEvery5Minutes(Object p1);

  /// No description provided for @train.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get train;

  /// No description provided for @trainASupervisor.
  ///
  /// In en, this message translates to:
  /// **'Train a supervisor'**
  String get trainASupervisor;

  /// No description provided for @trainingFor.
  ///
  /// In en, this message translates to:
  /// **'Training for {p1}'**
  String trainingFor(Object p1);

  /// No description provided for @trainingSlot.
  ///
  /// In en, this message translates to:
  /// **'Training slot:'**
  String get trainingSlot;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @turnOnLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on location'**
  String get turnOnLocation;

  /// No description provided for @turnOnPreciseLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on precise location'**
  String get turnOnPreciseLocation;

  /// No description provided for @tutorial.
  ///
  /// In en, this message translates to:
  /// **'Tutorial'**
  String get tutorial;

  /// No description provided for @unitKwh.
  ///
  /// In en, this message translates to:
  /// **'kWh'**
  String get unitKwh;

  /// No description provided for @unitKwhSpaced.
  ///
  /// In en, this message translates to:
  /// **' kWh'**
  String get unitKwhSpaced;

  /// No description provided for @unitQa.
  ///
  /// In en, this message translates to:
  /// **'Qa'**
  String get unitQa;

  /// No description provided for @unitQi.
  ///
  /// In en, this message translates to:
  /// **'Qi'**
  String get unitQi;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @unlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get unlink;

  /// No description provided for @unlink2.
  ///
  /// In en, this message translates to:
  /// **'Unlink {p1}?'**
  String unlink2(Object p1);

  /// No description provided for @unlinked.
  ///
  /// In en, this message translates to:
  /// **'{p1} unlinked.'**
  String unlinked(Object p1);

  /// No description provided for @unlockedAtCampusLevel.
  ///
  /// In en, this message translates to:
  /// **'Unlocked at Campus level {p1}'**
  String unlockedAtCampusLevel(Object p1);

  /// No description provided for @unlockFullGame.
  ///
  /// In en, this message translates to:
  /// **'Unlock full game'**
  String get unlockFullGame;

  /// No description provided for @unlocks.
  ///
  /// In en, this message translates to:
  /// **'Unlocks'**
  String get unlocks;

  /// No description provided for @unlocksAtCampus.
  ///
  /// In en, this message translates to:
  /// **'Unlocks at Campus {p1}'**
  String unlocksAtCampus(Object p1);

  /// No description provided for @upToWithEveryNeedCovered.
  ///
  /// In en, this message translates to:
  /// **'Up to +{p1} % with every need covered'**
  String upToWithEveryNeedCovered(Object p1);

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @updatedTerms.
  ///
  /// In en, this message translates to:
  /// **'Updated terms'**
  String get updatedTerms;

  /// No description provided for @updatesTheCurrentHeatmapImmediately.
  ///
  /// In en, this message translates to:
  /// **'Updates the current heatmap immediately.'**
  String get updatesTheCurrentHeatmapImmediately;

  /// No description provided for @upgradeFailed.
  ///
  /// In en, this message translates to:
  /// **'Upgrade failed'**
  String get upgradeFailed;

  /// No description provided for @upgradeToLevel.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to level {level}'**
  String upgradeToLevel(Object level);

  /// No description provided for @usePreciseLocation.
  ///
  /// In en, this message translates to:
  /// **'Use precise location'**
  String get usePreciseLocation;

  /// No description provided for @outputH.
  ///
  /// In en, this message translates to:
  /// **'Output / h'**
  String get outputH;

  /// No description provided for @valueH.
  ///
  /// In en, this message translates to:
  /// **'Value / h'**
  String get valueH;

  /// No description provided for @valuePerHourWithout.
  ///
  /// In en, this message translates to:
  /// **'Value / h: {value} without a supervisor'**
  String valuePerHourWithout(Object value);

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @visit.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get visit;

  /// No description provided for @visitDone.
  ///
  /// In en, this message translates to:
  /// **'Visit done: your company works at full speed this week'**
  String get visitDone;

  /// No description provided for @visitToGetBackTo100.
  ///
  /// In en, this message translates to:
  /// **'Visit to get back to 100 %'**
  String get visitToGetBackTo100;

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get waiting;

  /// No description provided for @waitingForInCentralStorage.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {p1} in Central Storage.'**
  String waitingForInCentralStorage(Object p1);

  /// No description provided for @waitingForLocation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your location…'**
  String get waitingForLocation;

  /// No description provided for @waitingReadyIn.
  ///
  /// In en, this message translates to:
  /// **'Waiting · ready in {p1}'**
  String waitingReadyIn(Object p1);

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'## WARNING'**
  String get warning;

  /// No description provided for @weeklyVisit.
  ///
  /// In en, this message translates to:
  /// **'Weekly visit'**
  String get weeklyVisit;

  /// No description provided for @welcomeBackTheDeletionOfYour.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! The deletion of your company was cancelled.'**
  String get welcomeBackTheDeletionOfYour;

  /// No description provided for @welcomeName.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}!'**
  String welcomeName(Object name);

  /// No description provided for @welcomeToOpenres.
  ///
  /// In en, this message translates to:
  /// **'Welcome to OpenRes'**
  String get welcomeToOpenres;

  /// No description provided for @whatTheGameTellsYouAbout.
  ///
  /// In en, this message translates to:
  /// **'What the game tells you about'**
  String get whatTheGameTellsYouAbout;

  /// No description provided for @whenTheStatusBarShowsThe.
  ///
  /// In en, this message translates to:
  /// **'When the status bar shows, the map runs behind it instead of a solid strip.'**
  String get whenTheStatusBarShowsThe;

  /// No description provided for @whyAreYouReportingItA.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting it? A moderator will take a look, and the company is not told who reported it.'**
  String get whyAreYouReportingItA;

  /// No description provided for @workingItTakesItsInputsFrom.
  ///
  /// In en, this message translates to:
  /// **'Working: it takes its inputs from Central Storage and puts what it makes back.'**
  String get workingItTakesItsInputsFrom;

  /// No description provided for @worth.
  ///
  /// In en, this message translates to:
  /// **'Worth {p1}'**
  String worth(Object p1);

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @youAreUsingMoreElectricityThan.
  ///
  /// In en, this message translates to:
  /// **'You are using more electricity than you produce'**
  String get youAreUsingMoreElectricityThan;

  /// No description provided for @youCanLinkItAgainLater.
  ///
  /// In en, this message translates to:
  /// **'You can link it again later. The company must keep another way to sign in.'**
  String get youCanLinkItAgainLater;

  /// No description provided for @youCanMoveAgainOn.
  ///
  /// In en, this message translates to:
  /// **'You can move again on {p1}.'**
  String youCanMoveAgainOn(Object p1);

  /// No description provided for @youGotToday.
  ///
  /// In en, this message translates to:
  /// **'You got today'**
  String get youGotToday;

  /// No description provided for @youHave.
  ///
  /// In en, this message translates to:
  /// **'You have'**
  String get youHave;

  /// No description provided for @youHave2.
  ///
  /// In en, this message translates to:
  /// **'You have {p1}{p2}'**
  String youHave2(Object p1, Object p2);

  /// No description provided for @youHaveNoEligibleSupervisorsFor.
  ///
  /// In en, this message translates to:
  /// **'You have no eligible supervisors for this training'**
  String get youHaveNoEligibleSupervisorsFor;

  /// No description provided for @youMissedYesterdayYourStreakIs.
  ///
  /// In en, this message translates to:
  /// **'You missed yesterday, your streak is still alive. Claim today to keep it.'**
  String get youMissedYesterdayYourStreakIs;

  /// No description provided for @youWillPay.
  ///
  /// In en, this message translates to:
  /// **'You will pay:'**
  String get youWillPay;

  /// No description provided for @youWillReceive.
  ///
  /// In en, this message translates to:
  /// **'You will receive:'**
  String get youWillReceive;

  /// No description provided for @yourCampusAllowsUpToM.
  ///
  /// In en, this message translates to:
  /// **'Your Campus allows up to {p1} m: 100 m for every Campus level (5 km at Campus 50).'**
  String yourCampusAllowsUpToM(Object p1);

  /// No description provided for @yourCampusHas50LevelsEach.
  ///
  /// In en, this message translates to:
  /// **'Your Campus has 50 levels. Each one costs credits and materials from Storage, and unlocks new resources and plants. Visit it once a week, standing within 200 m: every missed week lowers your output by 10 %, down to 30 %.'**
  String get yourCampusHas50LevelsEach;

  /// No description provided for @yourCampusHighest.
  ///
  /// In en, this message translates to:
  /// **'Your Campus is at the highest level'**
  String get yourCampusHighest;

  /// No description provided for @yourCampusIsYourCompanyS2.
  ///
  /// In en, this message translates to:
  /// **'Your Campus is your company\'s home: 7 hexes that grow from a camp of tents into a corporate campus. Open the map and place it like a hex, within 100 m of you.'**
  String get yourCampusIsYourCompanyS2;

  /// No description provided for @yourCampusIsYourHomeOn.
  ///
  /// In en, this message translates to:
  /// **'Your Campus is your home on the map. Move the map until the crosshair is where you want it, inside the circle around you, then slide here to place it.'**
  String get yourCampusIsYourHomeOn;

  /// No description provided for @yourCampusMovesToThese72.
  ///
  /// In en, this message translates to:
  /// **'Your Campus moves to these 7 hexes. The move takes 24 hours. Plants pause until it is finished, hexes keep producing, and you can cancel it at any time before then. The next move is possible 30 days after this one is finished.'**
  String get yourCampusMovesToThese72;

  /// No description provided for @yourCampusTakesThese7Hexes.
  ///
  /// In en, this message translates to:
  /// **'Your Campus takes these 7 hexes. You can move it once a month.'**
  String get yourCampusTakesThese7Hexes;

  /// No description provided for @yourCompanyAndAllItsData.
  ///
  /// In en, this message translates to:
  /// **'Your company and all its data (Campus, hexes, plants, storage) will be deleted in {p1} days. Signing in during that time cancels the deletion. The company name becomes free again.'**
  String yourCompanyAndAllItsData(Object p1);

  /// No description provided for @yourCompanyAndAllItsData2.
  ///
  /// In en, this message translates to:
  /// **'Your company and all its data (Campus, hexes, plants, storage) will be deleted now. This cannot be undone. The company name becomes free again.'**
  String get yourCompanyAndAllItsData2;

  /// No description provided for @yourCompanyCardWithItsStats.
  ///
  /// In en, this message translates to:
  /// **'Your company card with its stats'**
  String get yourCompanyCardWithItsStats;

  /// No description provided for @yourCompanyIsAlreadyScheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Your company is already scheduled for deletion on {p1}. Signing in again cancels it.'**
  String yourCompanyIsAlreadyScheduledFor(Object p1);

  /// No description provided for @yourCompanyIsNowCalled.
  ///
  /// In en, this message translates to:
  /// **'Your company is now called {p1}'**
  String yourCompanyIsNowCalled(Object p1);

  /// No description provided for @yourCompanyWillBeDeletedOn.
  ///
  /// In en, this message translates to:
  /// **'Your company will be deleted on {p1}. Sign in before then to cancel.'**
  String yourCompanyWillBeDeletedOn(Object p1);

  /// No description provided for @yourCreditsAreNotShownOn.
  ///
  /// In en, this message translates to:
  /// **'Your credits are not shown on the top bar or the map'**
  String get yourCreditsAreNotShownOn;

  /// No description provided for @yourHexesFillCentralStorageAround.
  ///
  /// In en, this message translates to:
  /// **'Your hexes fill Central Storage around the clock. Tap your sugar beet and sell some. Storage has one total for all items and production stops when it is full, so upgrade it as you grow.'**
  String get yourHexesFillCentralStorageAround;

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get yourLocation;

  /// No description provided for @yourPassword.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get yourPassword;

  /// No description provided for @yourPlants.
  ///
  /// In en, this message translates to:
  /// **'Your plants'**
  String get yourPlants;

  /// No description provided for @yours.
  ///
  /// In en, this message translates to:
  /// **'yours'**
  String get yours;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @nextVisitWithin.
  ///
  /// In en, this message translates to:
  /// **'Next visit within {duration}'**
  String nextVisitWithin(String duration);

  /// No description provided for @requiredAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} required'**
  String requiredAmount(String amount);

  /// No description provided for @achievementsOf.
  ///
  /// In en, this message translates to:
  /// **'{name}: achievements'**
  String achievementsOf(String name);

  /// No description provided for @levelsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} levels'**
  String levelsCount(String count);

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @daysShort.
  ///
  /// In en, this message translates to:
  /// **'{n} d'**
  String daysShort(String n);

  /// No description provided for @overallRank.
  ///
  /// In en, this message translates to:
  /// **'Overall rank'**
  String get overallRank;

  /// No description provided for @hexesRank.
  ///
  /// In en, this message translates to:
  /// **'Hexes rank'**
  String get hexesRank;

  /// No description provided for @qualityShort.
  ///
  /// In en, this message translates to:
  /// **'Q {q}%'**
  String qualityShort(String q);

  /// No description provided for @newUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'New update available'**
  String get newUpdateAvailable;

  /// No description provided for @fastestRefreshRate.
  ///
  /// In en, this message translates to:
  /// **'Run at the fastest refresh rate of the screen{hz}. Smoother, uses more battery.'**
  String fastestRefreshRate(String hz);

  /// No description provided for @newVersionReady.
  ///
  /// In en, this message translates to:
  /// **'A new version of {app} is ready on Google Play. Update now for the latest fixes and features.'**
  String newVersionReady(String app);

  /// No description provided for @best.
  ///
  /// In en, this message translates to:
  /// **'best'**
  String get best;

  /// No description provided for @thirtyDayBonus.
  ///
  /// In en, this message translates to:
  /// **'30 day bonus'**
  String get thirtyDayBonus;

  /// No description provided for @unlocksAtCampusLevel.
  ///
  /// In en, this message translates to:
  /// **'Unlocks at Campus level {level}'**
  String unlocksAtCampusLevel(String level);

  /// No description provided for @sevenDayBonus.
  ///
  /// In en, this message translates to:
  /// **'7 day bonus'**
  String get sevenDayBonus;

  /// No description provided for @notifOrderFilled.
  ///
  /// In en, this message translates to:
  /// **'Buy order filled'**
  String get notifOrderFilled;

  /// No description provided for @notifEducationDone.
  ///
  /// In en, this message translates to:
  /// **'Education finished'**
  String get notifEducationDone;

  /// No description provided for @notifLeasesEnding.
  ///
  /// In en, this message translates to:
  /// **'Leases ending within 3 days'**
  String get notifLeasesEnding;

  /// No description provided for @notifCampusMoved.
  ///
  /// In en, this message translates to:
  /// **'Campus moved'**
  String get notifCampusMoved;

  /// No description provided for @notifStorageFilling.
  ///
  /// In en, this message translates to:
  /// **'Central Storage filling up'**
  String get notifStorageFilling;

  /// No description provided for @notifStorageFull.
  ///
  /// In en, this message translates to:
  /// **'Central Storage full'**
  String get notifStorageFull;

  /// No description provided for @bestPriceOnly.
  ///
  /// In en, this message translates to:
  /// **'Best price only'**
  String get bestPriceOnly;

  /// No description provided for @upToPercentLess.
  ///
  /// In en, this message translates to:
  /// **'Up to {pct} % less'**
  String upToPercentLess(Object pct);

  /// No description provided for @googleNotSetUpVersion.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in is not set up for this version of the app yet (error 10).'**
  String get googleNotSetUpVersion;

  /// No description provided for @noConnectionGoogle.
  ///
  /// In en, this message translates to:
  /// **'No connection to Google. Check your internet and try again.'**
  String get noConnectionGoogle;

  /// No description provided for @googleSignInFailedCode.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed ({code}). Please try again.'**
  String googleSignInFailedCode(String code);

  /// No description provided for @appleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple failed. Please try again.'**
  String get appleSignInFailed;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed'**
  String get signInFailed;

  /// No description provided for @couldNotReachServer.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your connection.'**
  String get couldNotReachServer;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error ({code})'**
  String serverError(String code);

  /// No description provided for @couldNotDoThat.
  ///
  /// In en, this message translates to:
  /// **'Could not do that. Try again.'**
  String get couldNotDoThat;

  /// No description provided for @downToSystemPrice.
  ///
  /// In en, this message translates to:
  /// **'Down to system price'**
  String get downToSystemPrice;

  /// No description provided for @reportReasonInsults.
  ///
  /// In en, this message translates to:
  /// **'Insults, hate speech, bad words, mocking other people, sexualised words or propaganda'**
  String get reportReasonInsults;

  /// No description provided for @gameAlerts.
  ///
  /// In en, this message translates to:
  /// **'Game alerts'**
  String get gameAlerts;

  /// No description provided for @solarFarm.
  ///
  /// In en, this message translates to:
  /// **'Solar farm'**
  String get solarFarm;

  /// No description provided for @windFarm.
  ///
  /// In en, this message translates to:
  /// **'Wind farm'**
  String get windFarm;

  /// No description provided for @reasonOffensiveName.
  ///
  /// In en, this message translates to:
  /// **'Offensive company name'**
  String get reasonOffensiveName;

  /// No description provided for @reasonCheating.
  ///
  /// In en, this message translates to:
  /// **'Cheating'**
  String get reasonCheating;

  /// No description provided for @reasonCheatingDetail.
  ///
  /// In en, this message translates to:
  /// **'Faked location, bots or several companies'**
  String get reasonCheatingDetail;

  /// No description provided for @reasonSomethingElse.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reasonSomethingElse;

  /// No description provided for @reasonSomethingElseDetail.
  ///
  /// In en, this message translates to:
  /// **'Anything else a moderator should look at'**
  String get reasonSomethingElseDetail;

  /// No description provided for @renewedLeases.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Renewed 1 lease: 90 days each} other{Renewed {count} leases: 90 days each}}'**
  String renewedLeases(int count);

  /// No description provided for @cancelLeases.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cancel 1 lease} other{Cancel {count} leases}}'**
  String cancelLeases(int count);

  /// No description provided for @cancelledLeases.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cancelled 1 lease: {refund} back} other{Cancelled {count} leases: {refund} back}}'**
  String cancelledLeases(int count, String refund);

  /// No description provided for @unknownAuthor.
  ///
  /// In en, this message translates to:
  /// **'Unknown author'**
  String get unknownAuthor;

  /// No description provided for @gpsPrivacyText.
  ///
  /// In en, this message translates to:
  /// **'OpenRes is played on a real map, so it uses your location while the app is open: to show the map around you and to check distances when you survey, build or visit your Campus.\n\nYour position is sent to the game server only with those actions. It is never used for ads or sold, and it is not collected while the app is closed. Other players see only the hexes and campuses you place, not where you are.\n\nMore in More › Privacy policy.'**
  String get gpsPrivacyText;

  /// No description provided for @noSupervisorBase.
  ///
  /// In en, this message translates to:
  /// **'No supervisor: this hex makes the base amount'**
  String get noSupervisorBase;

  /// No description provided for @supervisorAppointed.
  ///
  /// In en, this message translates to:
  /// **'Supervisor appointed'**
  String get supervisorAppointed;

  /// No description provided for @supervisorWentBack.
  ///
  /// In en, this message translates to:
  /// **'The supervisor went back to the Campus'**
  String get supervisorWentBack;

  /// No description provided for @startPlaying.
  ///
  /// In en, this message translates to:
  /// **'Start playing'**
  String get startPlaying;

  /// No description provided for @nothingHereYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get nothingHereYet;

  /// No description provided for @heatmapClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get heatmapClassic;

  /// No description provided for @heatmapCold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get heatmapCold;

  /// No description provided for @heatmapContrast.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get heatmapContrast;

  /// No description provided for @suffixDc.
  ///
  /// In en, this message translates to:
  /// **'Dc'**
  String get suffixDc;

  /// No description provided for @suffixNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get suffixNo;

  /// No description provided for @suffixOc.
  ///
  /// In en, this message translates to:
  /// **'Oc'**
  String get suffixOc;

  /// No description provided for @suffixSp.
  ///
  /// In en, this message translates to:
  /// **'Sp'**
  String get suffixSp;

  /// No description provided for @suffixSx.
  ///
  /// In en, this message translates to:
  /// **'Sx'**
  String get suffixSx;

  /// No description provided for @suffixQi.
  ///
  /// In en, this message translates to:
  /// **'Qi'**
  String get suffixQi;

  /// No description provided for @suffixQ.
  ///
  /// In en, this message translates to:
  /// **'Q'**
  String get suffixQ;

  /// No description provided for @suffixT.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get suffixT;

  /// No description provided for @suffixB.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get suffixB;

  /// No description provided for @suffixM.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get suffixM;

  /// No description provided for @suffixK.
  ///
  /// In en, this message translates to:
  /// **'K'**
  String get suffixK;

  /// No description provided for @worthHelp.
  ///
  /// In en, this message translates to:
  /// **'Add the build price and the lease, then divide by Value / h: that is how many hours it takes to earn it back. A lease lasts 2,160 hours, so aim well below that, because sales tax takes a part when you sell.'**
  String get worthHelp;

  /// No description provided for @catRawOres.
  ///
  /// In en, this message translates to:
  /// **'Raw ores'**
  String get catRawOres;

  /// No description provided for @catForestry.
  ///
  /// In en, this message translates to:
  /// **'Forestry'**
  String get catForestry;

  /// No description provided for @catAgriculture.
  ///
  /// In en, this message translates to:
  /// **'Agriculture'**
  String get catAgriculture;

  /// No description provided for @catLivestock.
  ///
  /// In en, this message translates to:
  /// **'Livestock'**
  String get catLivestock;

  /// No description provided for @catFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get catFish;

  /// No description provided for @catPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get catPower;

  /// No description provided for @groupRawMaterials.
  ///
  /// In en, this message translates to:
  /// **'Raw materials'**
  String get groupRawMaterials;

  /// No description provided for @groupProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get groupProducts;

  /// No description provided for @groupSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special'**
  String get groupSpecial;

  /// No description provided for @achTitleCampus.
  ///
  /// In en, this message translates to:
  /// **'Campus'**
  String get achTitleCampus;

  /// No description provided for @achTitleAge.
  ///
  /// In en, this message translates to:
  /// **'Veteran'**
  String get achTitleAge;

  /// No description provided for @achTitleBalance.
  ///
  /// In en, this message translates to:
  /// **'Tycoon'**
  String get achTitleBalance;

  /// No description provided for @achTitleValue.
  ///
  /// In en, this message translates to:
  /// **'High score'**
  String get achTitleValue;

  /// No description provided for @achTitleHexes.
  ///
  /// In en, this message translates to:
  /// **'Landowner'**
  String get achTitleHexes;

  /// No description provided for @achTitlePlants.
  ///
  /// In en, this message translates to:
  /// **'Industrialist'**
  String get achTitlePlants;

  /// No description provided for @achTitleMasters.
  ///
  /// In en, this message translates to:
  /// **'Academy'**
  String get achTitleMasters;

  /// No description provided for @achTitleTantalum.
  ///
  /// In en, this message translates to:
  /// **'Isotope hunter'**
  String get achTitleTantalum;

  /// No description provided for @achTitleDarkMatter.
  ///
  /// In en, this message translates to:
  /// **'Dark matter'**
  String get achTitleDarkMatter;

  /// No description provided for @achTitleSurveys.
  ///
  /// In en, this message translates to:
  /// **'Surveyor'**
  String get achTitleSurveys;

  /// No description provided for @achTitleTrader.
  ///
  /// In en, this message translates to:
  /// **'Trader'**
  String get achTitleTrader;

  /// No description provided for @achTitleStorage.
  ///
  /// In en, this message translates to:
  /// **'Storekeeper'**
  String get achTitleStorage;

  /// No description provided for @achTitleStreak.
  ///
  /// In en, this message translates to:
  /// **'Loyal'**
  String get achTitleStreak;

  /// No description provided for @achDescCampus.
  ///
  /// In en, this message translates to:
  /// **'Reach Campus level'**
  String get achDescCampus;

  /// No description provided for @achDescAge.
  ///
  /// In en, this message translates to:
  /// **'Account age'**
  String get achDescAge;

  /// No description provided for @achDescBalance.
  ///
  /// In en, this message translates to:
  /// **'Account balance'**
  String get achDescBalance;

  /// No description provided for @achDescValue.
  ///
  /// In en, this message translates to:
  /// **'Company value'**
  String get achDescValue;

  /// No description provided for @achDescHexes.
  ///
  /// In en, this message translates to:
  /// **'Hexes leased'**
  String get achDescHexes;

  /// No description provided for @achDescPlants.
  ///
  /// In en, this message translates to:
  /// **'Total plant levels'**
  String get achDescPlants;

  /// No description provided for @achDescMasters.
  ///
  /// In en, this message translates to:
  /// **'Supervisors with a Master\'s'**
  String get achDescMasters;

  /// No description provided for @achDescTantalum.
  ///
  /// In en, this message translates to:
  /// **'Tantalum-180m made'**
  String get achDescTantalum;

  /// No description provided for @achDescDarkMatter.
  ///
  /// In en, this message translates to:
  /// **'Dark matter research level'**
  String get achDescDarkMatter;

  /// No description provided for @achDescSurveys.
  ///
  /// In en, this message translates to:
  /// **'Government surveys'**
  String get achDescSurveys;

  /// No description provided for @achDescTrader.
  ///
  /// In en, this message translates to:
  /// **'Market trades'**
  String get achDescTrader;

  /// No description provided for @achDescStorage.
  ///
  /// In en, this message translates to:
  /// **'Central Storage level'**
  String get achDescStorage;

  /// No description provided for @achDescStreak.
  ///
  /// In en, this message translates to:
  /// **'Daily reward streak'**
  String get achDescStreak;

  /// No description provided for @achLabelCampus.
  ///
  /// In en, this message translates to:
  /// **'Campus level'**
  String get achLabelCampus;

  /// No description provided for @achLabelAge.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get achLabelAge;

  /// No description provided for @achLabelBalance.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get achLabelBalance;

  /// No description provided for @achLabelValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get achLabelValue;

  /// No description provided for @achLabelHexes.
  ///
  /// In en, this message translates to:
  /// **'Hexes'**
  String get achLabelHexes;

  /// No description provided for @achLabelPlants.
  ///
  /// In en, this message translates to:
  /// **'Plant levels'**
  String get achLabelPlants;

  /// No description provided for @achLabelMasters.
  ///
  /// In en, this message translates to:
  /// **'Master\'s'**
  String get achLabelMasters;

  /// No description provided for @achLabelTantalum.
  ///
  /// In en, this message translates to:
  /// **'mg'**
  String get achLabelTantalum;

  /// No description provided for @achLabelDarkMatter.
  ///
  /// In en, this message translates to:
  /// **'Research level'**
  String get achLabelDarkMatter;

  /// No description provided for @achLabelSurveys.
  ///
  /// In en, this message translates to:
  /// **'Surveys'**
  String get achLabelSurveys;

  /// No description provided for @achLabelTrader.
  ///
  /// In en, this message translates to:
  /// **'Trades'**
  String get achLabelTrader;

  /// No description provided for @achLabelStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage level'**
  String get achLabelStorage;

  /// No description provided for @achLabelStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak days'**
  String get achLabelStreak;

  /// No description provided for @achTitleQuests.
  ///
  /// In en, this message translates to:
  /// **'Taskmaster'**
  String get achTitleQuests;

  /// No description provided for @achDescQuests.
  ///
  /// In en, this message translates to:
  /// **'Daily quests completed'**
  String get achDescQuests;

  /// No description provided for @achLabelQuests.
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get achLabelQuests;

  /// No description provided for @achTitleDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get achTitleDeliveries;

  /// No description provided for @achDescDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries made'**
  String get achDescDeliveries;

  /// No description provided for @achLabelDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get achLabelDeliveries;

  /// No description provided for @achTitleSupplies.
  ///
  /// In en, this message translates to:
  /// **'Caretaker'**
  String get achTitleSupplies;

  /// No description provided for @achDescSupplies.
  ///
  /// In en, this message translates to:
  /// **'Staff supplied, every full bar'**
  String get achDescSupplies;

  /// No description provided for @achLabelSupplies.
  ///
  /// In en, this message translates to:
  /// **'Bars filled'**
  String get achLabelSupplies;

  /// No description provided for @achTitleMoves.
  ///
  /// In en, this message translates to:
  /// **'Nomad'**
  String get achTitleMoves;

  /// No description provided for @achDescMoves.
  ///
  /// In en, this message translates to:
  /// **'Campus moves'**
  String get achDescMoves;

  /// No description provided for @achLabelMoves.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get achLabelMoves;

  /// No description provided for @achTitleBeta.
  ///
  /// In en, this message translates to:
  /// **'Closed beta tester'**
  String get achTitleBeta;

  /// No description provided for @achDescBeta.
  ///
  /// In en, this message translates to:
  /// **'Played in the closed test'**
  String get achDescBeta;

  /// No description provided for @achTitleCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits roll'**
  String get achTitleCredits;

  /// No description provided for @achDescCredits.
  ///
  /// In en, this message translates to:
  /// **'Looked at the picture credits'**
  String get achDescCredits;

  /// No description provided for @achTitleLegal.
  ///
  /// In en, this message translates to:
  /// **'Fine print'**
  String get achTitleLegal;

  /// No description provided for @achDescLegal.
  ///
  /// In en, this message translates to:
  /// **'Read the terms of use and the privacy policy'**
  String get achDescLegal;

  /// No description provided for @achTitlePolyglot.
  ///
  /// In en, this message translates to:
  /// **'Polyglot'**
  String get achTitlePolyglot;

  /// No description provided for @achDescPolyglot.
  ///
  /// In en, this message translates to:
  /// **'Played the game in every language'**
  String get achDescPolyglot;

  /// No description provided for @achHiddenLabel.
  ///
  /// In en, this message translates to:
  /// **'Hidden achievement'**
  String get achHiddenLabel;

  /// No description provided for @achBetaThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for playing in the closed test and helping to build OpenRes!'**
  String get achBetaThanks;

  /// No description provided for @highestLevel.
  ///
  /// In en, this message translates to:
  /// **' (highest)'**
  String get highestLevel;

  /// No description provided for @creditGroupFlags.
  ///
  /// In en, this message translates to:
  /// **'Flags and app icons'**
  String get creditGroupFlags;

  /// No description provided for @creditGroupMapData.
  ///
  /// In en, this message translates to:
  /// **'Map data'**
  String get creditGroupMapData;

  /// No description provided for @publicDomain.
  ///
  /// In en, this message translates to:
  /// **'Public domain'**
  String get publicDomain;

  /// No description provided for @durExpired.
  ///
  /// In en, this message translates to:
  /// **'expired'**
  String get durExpired;

  /// No description provided for @durDaysHours.
  ///
  /// In en, this message translates to:
  /// **'{days} days {hours} h'**
  String durDaysHours(String days, String hours);

  /// No description provided for @durDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String durDays(String days);

  /// No description provided for @durMinSec.
  ///
  /// In en, this message translates to:
  /// **'{min} min {sec} s'**
  String durMinSec(String min, String sec);

  /// No description provided for @durSec.
  ///
  /// In en, this message translates to:
  /// **'{sec} s'**
  String durSec(String sec);

  /// No description provided for @leaseDH.
  ///
  /// In en, this message translates to:
  /// **'{days} d {hours} h'**
  String leaseDH(String days, String hours);

  /// No description provided for @leaseH.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String leaseH(String hours);

  /// No description provided for @durMin.
  ///
  /// In en, this message translates to:
  /// **'{min} min'**
  String durMin(String min);

  /// No description provided for @durHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String durHours(String hours);

  /// No description provided for @leaseRenewed90.
  ///
  /// In en, this message translates to:
  /// **'Lease renewed: 90 days'**
  String get leaseRenewed90;

  /// No description provided for @buyFromSystemAt.
  ///
  /// In en, this message translates to:
  /// **'Buy from the system at {price}'**
  String buyFromSystemAt(String price);

  /// No description provided for @creditGroupItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get creditGroupItems;

  /// No description provided for @creditGroupPlants.
  ///
  /// In en, this message translates to:
  /// **'Plants'**
  String get creditGroupPlants;

  /// No description provided for @creditGroupOperations.
  ///
  /// In en, this message translates to:
  /// **'Operations'**
  String get creditGroupOperations;

  /// No description provided for @creditGroupLand.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get creditGroupLand;

  /// No description provided for @todaysQuests.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S QUESTS'**
  String get todaysQuests;

  /// No description provided for @deliveredOfCount.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} delivered'**
  String deliveredOfCount(String done, String total);

  /// No description provided for @campusSupervisorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} supervisors'**
  String campusSupervisorsCount(String count);

  /// No description provided for @educationSlots.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 education slot} other{{count} education slots}}'**
  String educationSlots(int count);

  /// No description provided for @trainOneFor.
  ///
  /// In en, this message translates to:
  /// **'Train one for {name}'**
  String trainOneFor(String name);

  /// No description provided for @tabsPinned.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tab pinned} other{{count} tabs pinned}}'**
  String tabsPinned(int count);

  /// No description provided for @gpsSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} second} other{{count} seconds}}'**
  String gpsSeconds(int count);

  /// No description provided for @leasesEndWithin.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lease ends within {days} days} other{{count} leases end within {days} days}}'**
  String leasesEndWithin(int count, int days);

  /// No description provided for @chosenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} chosen'**
  String chosenCount(String count);

  /// No description provided for @hexesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hex} other{{count} hexes}}'**
  String hexesCount(int count);

  /// No description provided for @perHourAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} per hour'**
  String perHourAmount(String amount);

  /// No description provided for @iDontAgree.
  ///
  /// In en, this message translates to:
  /// **'I don\'t agree'**
  String get iDontAgree;

  /// No description provided for @streakAmount.
  ///
  /// In en, this message translates to:
  /// **' · Streak: {amount}'**
  String streakAmount(String amount);

  /// No description provided for @questBuildHexes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Lease 1 new hex} other{Lease {count} new hexes}}'**
  String questBuildHexes(int count);

  /// No description provided for @questSurvey.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Make 1 government survey} other{Make {count} government surveys}}'**
  String questSurvey(int count);

  /// No description provided for @questPlant.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Build or upgrade 1 plant} other{Build or upgrade {count} plants}}'**
  String questPlant(int count);

  /// No description provided for @questEducate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Send 1 supervisor to education} other{Send {count} supervisors to education}}'**
  String questEducate(int count);

  /// No description provided for @questTrade.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Make 1 market trade} other{Make {count} market trades}}'**
  String questTrade(int count);

  /// No description provided for @questRenew.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Renew 1 hex lease} other{Renew {count} hex leases}}'**
  String questRenew(int count);

  /// No description provided for @questVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit your Campus'**
  String get questVisit;

  /// No description provided for @questAppoint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Appoint 1 supervisor to a hex} other{Appoint {count} supervisors to hexes}}'**
  String questAppoint(int count);

  /// No description provided for @questBuyOrder.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Place a buy order on the Market} other{Place {count} buy orders on the Market}}'**
  String questBuyOrder(int count);

  /// No description provided for @questExplore.
  ///
  /// In en, this message translates to:
  /// **'Survey at least 1 km away from your Campus'**
  String get questExplore;

  /// No description provided for @questPlaceCampus.
  ///
  /// In en, this message translates to:
  /// **'Place your Campus'**
  String get questPlaceCampus;

  /// No description provided for @surveysDist.
  ///
  /// In en, this message translates to:
  /// **'Surveys {dist}'**
  String surveysDist(String dist);

  /// No description provided for @campusLevelReached.
  ///
  /// In en, this message translates to:
  /// **'Campus level {level}!'**
  String campusLevelReached(String level);

  /// No description provided for @rewardBooksSuffix.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{ and 1 book} other{ and {count} books}}'**
  String rewardBooksSuffix(int count);

  /// No description provided for @perUnitSuffix.
  ///
  /// In en, this message translates to:
  /// **' per {unit}'**
  String perUnitSuffix(String unit);

  /// No description provided for @restartForLanguage.
  ///
  /// In en, this message translates to:
  /// **'Please restart the app for the language change to take effect.'**
  String get restartForLanguage;

  /// No description provided for @legalYourLanguage.
  ///
  /// In en, this message translates to:
  /// **'Your language'**
  String get legalYourLanguage;

  /// No description provided for @legalEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get legalEnglish;

  /// No description provided for @legalEnglishNotice.
  ///
  /// In en, this message translates to:
  /// **'The English text is the legally binding version. Translations are for convenience only.'**
  String get legalEnglishNotice;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'cs',
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'hr',
        'it',
        'ja',
        'ko',
        'nl',
        'pl',
        'pt',
        'ru',
        'sr',
        'tr',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'sr':
      {
        switch (locale.scriptCode) {
          case 'Cyrl':
            return AppLocalizationsSrCyrl();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sr':
      return AppLocalizationsSr();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
