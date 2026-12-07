// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut => 'リース期限が切れたヘックスは失われます。更新すると期間が90日に戻ります。';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'ヘックスに監督者を配置すると生産量が増え、教育でさらに能力が向上します。キャンパスが1レベル上がるごとに監督者が10人増えます。教育には本とクレジットが必要で、各段階は前の段階を修了してから進めます。';

  @override
  String get aSupervisorRunsAHexBetter =>
      '監督者を配置するとヘックスの生産量が増えます。未教育でも+25 %、修士修了なら最大+200 %です。「配置」をタップすると、空いている中で最も優秀な監督者が送られます。';

  @override
  String get above => '上限超過： ';

  @override
  String get account => 'アカウント';

  @override
  String get achievements => '実績';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return '実績：$p1 / $p2';
  }

  @override
  String get active => '稼働中';

  @override
  String get activityLog => 'アクティビティ履歴';

  @override
  String addsOfValuePerHour(Object p1) {
    return '1時間あたりの価値がꞓ$p1増加';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'レベル1で1時間あたりの価値がꞓ$p1増加';
  }

  @override
  String get all => 'すべて';

  @override
  String get allLevels => 'すべてのレベル';

  @override
  String get allowLocation => '位置情報を許可';

  @override
  String get allowPreciseLocation => '正確な位置情報を許可';

  @override
  String get alongTheTopTheSatelliteHides =>
      '上部の衛星アイコンで調査の色を、六角形アイコンでヘックスとキャンパスを表示・非表示にできます。右側には現在地に戻るボタンと拡大・縮小ボタンがあります。2本指でもズームできます。';

  @override
  String get alreadyHere => 'すでにここにあります';

  @override
  String get alwaysPresent => '常に表示';

  @override
  String anHour(Object p1) {
    return '1時間あたりꞓ$p1';
  }

  @override
  String get anotherCompany => 'ほかの会社';

  @override
  String get appAppearance => 'アプリの外観';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple は iPhone で連携済みです。ここでは代わりに Google でログインしてください。';

  @override
  String get appoint => '任命';

  @override
  String get appointed => '配置済み';

  @override
  String get atTheBestPrice => '最良価格で';

  @override
  String get back => '戻る';

  @override
  String get backToHexes => 'ヘックスに戻る';

  @override
  String get backgroundColour => '背景色';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return '建設前に品質、価値 / h、建設費用、90日間のリースを確認できます。$p1';
  }

  @override
  String get beforeYouPlay => 'プレイする前に';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return '最良価格 $p1$p2：$p3 が $p4 を購入';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'ブラック：画面を完全な黒にします（OLED 画面では省電力になります）。';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · 本 $p2 冊 · $p3';
  }

  @override
  String books2(Object p1) {
    return '本 +$p1 冊';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · 本 $p2 冊 · $p3 · ヘックスで+$p4 %';
  }

  @override
  String get bottomBar => '下部バー';

  @override
  String boughtQtyName(Object name, Object qty) {
    return '$qty × $name を購入しました';
  }

  @override
  String get build => '建設';

  @override
  String get buildAPlant => '工場を建設';

  @override
  String get buildFailed => '建設に失敗しました';

  @override
  String get buildHere => 'ここに建設';

  @override
  String get buildYourFirstHex => '最初のヘックスを建設';

  @override
  String get buildingFailedTheHexIsOut => '建設失敗：ヘックスが範囲外です。';

  @override
  String built(Object p1) {
    return '$p1 を建設しました！';
  }

  @override
  String get buyOrder => '買い注文';

  @override
  String get byTappingIAgreeYouAccept =>
      '「同意する」をタップすると、利用規約とプライバシーポリシーに同意したことになります。';

  @override
  String get campus => 'キャンパス';

  @override
  String campus2(Object p1) {
    return 'キャンパス $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · キャンパスレベル $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'キャンパス $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'レベル $lv';
  }

  @override
  String get campusLevels => 'キャンパスレベル';

  @override
  String get campusMoveStarted24Hours => 'キャンパスの移転を開始：24時間';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · キャンパスがここへ移転中';
  }

  @override
  String get campusPlacedWelcomeToOpenres => 'キャンパスを設置しました。OpenResへようこそ！';

  @override
  String get cancel => 'キャンセル';

  @override
  String get cancelFullRefund => 'キャンセルして全額返金';

  @override
  String get cancelLease => 'リースを解約しますか？';

  @override
  String get cancelLease2 => 'リースを解約';

  @override
  String get cancelMove => '移転をキャンセル';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'キャンセルしました：本$p1冊と$p2を返却';
  }

  @override
  String get centralStorage => '中央倉庫';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      '中央倉庫は空です。\n原材料を生産するため、マップ上にヘックスを建設してください。';

  @override
  String centralStorageLevel(Object p1) {
    return '中央倉庫レベル $p1';
  }

  @override
  String get changeCompanyName => '会社名を変更';

  @override
  String get changeName => '名前を変更';

  @override
  String get cheatingNotAllowed => '不正行為は禁止です';

  @override
  String get checkYourInternetConnectionAndTry => 'インターネット接続を確認して、もう一度お試しください。';

  @override
  String get choosePlace => '場所を選択';

  @override
  String get claim => '受け取る';

  @override
  String get claimOnceADayTheReward2 =>
      '報酬は1日1回受け取れます。7日目、14日目、30日目に報酬が増え、7日ごとと30日ごとにボーナスがあります。1日だけ取り逃しても連続記録は続きますが、2日連続で逃すと1日目からやり直しです。';

  @override
  String get claimTheDailyRewardEveryDay =>
      '毎日報酬を受け取って連続記録を伸ばしましょう。7日ごとと30日ごとにボーナスがあります。1日逃しても記録は維持されますが、2日逃すとリセットされます。下には毎日3つのクエストがあり、達成するとそれぞれ報酬を獲得できます。1つは必ず短時間で終わります。';

  @override
  String get claimTodaySReward => '今日の報酬を受け取る';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      '時計、バッテリー、通知のアイコンです。画面上端から下にスワイプすると表示されます。';

  @override
  String get close => '閉じる';

  @override
  String get colorPalette => 'カラーパレット';

  @override
  String get colorsMapPanelsFullScreen => '色 · マップパネル · 全画面表示';

  @override
  String get comeWithin200MOnceA2 =>
      '週に1回、キャンパスの200 m以内まで近づいてください。訪問を逃すたびに会社全体の生産量が10 %減ります（最低30 %）。';

  @override
  String get comingSoon => '近日公開！';

  @override
  String get companies => '企業';

  @override
  String get companiesThatBuildWithin30S => '30 s以内の間隔で建設した会社は同じヘックスを共有します。';

  @override
  String get company => '会社';

  @override
  String get companyName => '会社名';

  @override
  String get companyNameCampusLevelAndCredits => '会社名、キャンパスレベル、クレジット';

  @override
  String get companyNameConnectedAccountsDelete => '会社名 · 連携アカウント · 削除';

  @override
  String get confirm => '確認';

  @override
  String get connected => '連携済み';

  @override
  String get connectedAccounts => '連携アカウント';

  @override
  String get connectedTapToUnlink => '連携済み。タップして解除します。';

  @override
  String get copied => 'コピーしました';

  @override
  String get couldNotCancel => 'キャンセルできませんでした。もう一度お試しください。';

  @override
  String get couldNotClaim => '受け取れませんでした';

  @override
  String get couldNotClaimTheRewardTry => '報酬を受け取れませんでした。もう一度お試しください。';

  @override
  String get couldNotDoThatCheckYour => '操作に失敗しました。接続を確認してもう一度お試しください。';

  @override
  String get couldNotGetYourLocation => '現在地を取得できませんでした';

  @override
  String get couldNotLoad => '読み込みに失敗';

  @override
  String get couldNotLoadThePrices => '価格を読み込めませんでした';

  @override
  String get couldNotLoadYourPlants => '工場を読み込めませんでした。';

  @override
  String get couldNotMoveItTryAgain => '移動に失敗しました。もう一度お試しください。';

  @override
  String get couldNotPlaceIt => '設置できませんでした';

  @override
  String get couldNotReachTheServer => 'サーバーに接続できませんでした。';

  @override
  String get couldNotRenew => '更新できませんでした';

  @override
  String get couldNotSell => '売却できませんでした';

  @override
  String get couldNotSendTheReport => '通報を送信できませんでした';

  @override
  String get couldNotShipTheGoodsTry => '商品を発送できませんでした。もう一度お試しください。';

  @override
  String get couldNotSupplyThatTryAgain => '補給できませんでした。もう一度お試しください。';

  @override
  String get country => '国';

  @override
  String get create => '作成';

  @override
  String get credits => 'クレジット';

  @override
  String get currentPassword => '現在のパスワード';

  @override
  String dLeft(Object p1) {
    return '残り$p1日';
  }

  @override
  String get dailyReward => 'デイリー報酬';

  @override
  String get darkMatter => 'ダークマター';

  @override
  String get darker => '暗く';

  @override
  String day(Object p1) {
    return '$p1日目';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return '$p1日目：ꞓ$p2を追加';
  }

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String deliver(Object p1, Object p2) {
    return '$p1 $p2 を納品';
  }

  @override
  String deliveredAmount(Object amount) {
    return '納品済み：$amount';
  }

  @override
  String get deliveryQuests => '配送クエスト';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return '納品クエストはキャンパスレベル$p1で解放されます';
  }

  @override
  String get display => '表示';

  @override
  String get dragTheMapUntilTheCrosshair =>
      '周囲の円の中にある好条件の場所へ十字カーソルが重なるようにマップを動かします。ヘックスが範囲内に入るとこのボタンが有効になるので、タップしてください。';

  @override
  String get dueNow => '今が期限';

  @override
  String get eachKindCanBeSwitchedOff =>
      '種類ごとに無効化したり、1日あたりの上限を設定したりできます（無制限も可）。';

  @override
  String get editMyOrder => '注文を編集';

  @override
  String get educationLabel => '教育';

  @override
  String get educationQueue => '教育待ち行列';

  @override
  String get efficiency => '効率';

  @override
  String efficiency2(Object p1) {
    return '効率+$p1 %';
  }

  @override
  String get empty => '空';

  @override
  String get enableNotifications => '通知を有効にする';

  @override
  String get enterCompanyName => '会社名を入力';

  @override
  String get enterPassword => 'パスワードを入力';

  @override
  String errorWith(Object error) {
    return 'エラー：$error';
  }

  @override
  String get eventTypes => 'イベントの種類';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'キャンパスが1レベル上がるごとに監督者を10人獲得します。本を使って1人をコースへ送るには「訓練」をタップします。上位の教育段階ほど効果が大きくなります。訓練中の監督者は従来のレベルでヘックスの作業を続け、修了後に新たな効果を得ます。「配置」は常に最も優秀な空き監督者を選ぶので、新たに教育した監督者を配置するには一度呼び戻してから再配置してください。';

  @override
  String get everyoneHasTheHighestEducation => '全員が最高の教育段階に達しています。';

  @override
  String get everyoneQueued => '訓練できる監督者は全員すでに待機列に入っています';

  @override
  String get everythingACompanyMakesInAn =>
      '会社が1時間に生産するすべて（ヘックスと工場）を市場価格で評価したものです。';

  @override
  String get everythingYouLeaseIsHereA =>
      '借りているすべての土地がここにあります。リースは90日間です。期限内に更新しないとヘックスを失います。新しいヘックスは初期費用が安く、キャンパスレベル10で通常価格になるため、早めに多く建てましょう。\n\n監督者は生産量を増やします。未教育でも+25 %、修士修了なら最大+200 %です。テンサイをタップして監督者を配置してください。';

  @override
  String get findAPictureOrAuthor => '画像または作者を探す';

  @override
  String get findAnItem => 'アイテムを探す';

  @override
  String get findTheBestSpot => '最適な場所を探す';

  @override
  String get findingYou => '現在地を検索中';

  @override
  String get finishedANewQuestComesTomorrow => '完了しました。新しいクエストは明日登場します。';

  @override
  String get firstChangeFreeThenCredits => '初回変更は無料、以降はクレジットが必要';

  @override
  String get firstNameChangeFree => '最初の名前変更は無料です。';

  @override
  String get frameRateGps => 'フレームレート · GPS';

  @override
  String get freePlace => '空き場所';

  @override
  String get freeStartATrainingOnThe => '空きあり：キャンパス画面から訓練を開始';

  @override
  String get full => '満杯';

  @override
  String get fullGame => 'フルゲーム';

  @override
  String fullGameBenefit(Object free, Object full) {
    return '$freeではなく最大$fullヘックスを保有でき、キャンパスをレベル5より先、レベル50まで成長させられます。';
  }

  @override
  String fullGameBuy(Object price) {
    return '$priceで解放';
  }

  @override
  String get fullGameFreeCode =>
      '今は支払えませんか？support@vrabac.eu までご連絡いただければ、ストアの無料コードをお送りします。';

  @override
  String get fullGamePending => '支払いはまだ完了していません。完了するとすぐに解放されます。';

  @override
  String get fullGameRestore => '購入を復元';

  @override
  String get fullGameSupport =>
      'ゲームの開発と運営には費用がかかります。ゲームを応援してフルゲームを解放してください。この1回の購入が私たちを支えます。ありがとうございます！';

  @override
  String get fullGameThanks => 'フルゲームをお持ちです。OpenResを応援していただきありがとうございます！';

  @override
  String get fullGameUnavailable => 'ストアは現在利用できません。後でもう一度お試しください。';

  @override
  String get fullScreen => '全画面';

  @override
  String get game => 'ゲーム';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      '商品は中央倉庫から取り出されます。条件に合う商品が価値に応じて必要量のゲージを満たし、入りきらない分は倉庫に残ります。';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'GPSエミュレーターまたは位置情報の偽装が検出されました。\n\n無効にするとゲームを再度開けます。';

  @override
  String get gpsRefreshInterval => 'GPS更新間隔';

  @override
  String get grossProfitH => '粗利益 / h';

  @override
  String get hexesLeased => 'リース中のヘックス';

  @override
  String hLeft(Object p1) {
    return '残り$p1時間';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1時間$p2分';
  }

  @override
  String get heatmap => 'ヒートマップ';

  @override
  String get hereYouBuyWhatYouNeed =>
      'ここで必要な商品を買い、生産した商品を売れます。購入は非課税で、販売者は5～25 %の販売税を支払います。生産する会社が少ない商品ほど税率は低くなります。買い注文を出して、他の会社から商品を売ってもらうこともできます。\n\n監督者の教育には本が必要です。「本」をタップして購入しましょう。';

  @override
  String get hexNotFound => 'ヘックスが見つかりません';

  @override
  String get hexes => 'ヘックス';

  @override
  String get hexesAndCampuses => 'ヘックスとキャンパス';

  @override
  String get hexesOnThisSpot => 'この場所のヘックス';

  @override
  String get hidden => '非表示';

  @override
  String get hiddenYourCreditsShowInThe => '非表示：クレジットはマップボタンの中央に表示されます';

  @override
  String get hideBalance => '残高を非表示';

  @override
  String get hideNavigationBar => 'ナビゲーションバーを非表示';

  @override
  String get hideStatusBar => 'ステータスバーを非表示';

  @override
  String get hold5SToDelete => '削除するには5 s長押し';

  @override
  String get holdToSelect => '長押しして選択';

  @override
  String get howOftenThePhoneReadsYour =>
      'スマートフォンが現在地を読み取る頻度です（GPS、Wi-Fi、携帯基地局、モーションセンサーをGoogle Mapsのように組み合わせます）。1 sが最も正確ですが電池消費も最大です。間隔を長くすると省電力になり、測位間もマーカーは滑らかに動きます。アプリがバックグラウンドの間はGPSを使いません。精度向上にはGoogle位置情報の精度とWi-Fiスキャンを有効にしてください。';

  @override
  String get howSeeThroughThePanelsOver =>
      'マップ上のパネル（調査ボタン、資源選択、上部バー）の透明度です。100 %では下部ナビゲーションバーと同じ見た目になります。';

  @override
  String get howSupervisorsWork => '監督者の仕組み';

  @override
  String get iAgree => '同意する';

  @override
  String get iconSymbolColour => 'アイコンと記号の色';

  @override
  String get iconsButtonsSlidersAndHighlights => 'アイコン、ボタン、スライダー、ハイライトです。';

  @override
  String get idle => '待機中';

  @override
  String get imageCredits => '画像クレジット';

  @override
  String inH(Object p1) {
    return '$p1時間後';
  }

  @override
  String get inResearch => '研究中';

  @override
  String get inTheAppSSettingsOpen =>
      'アプリの設定で「権限 › 位置情報」を開き、「アプリの使用中のみ許可」を選び、「正確な位置情報を使用」をオンにしてください。';

  @override
  String get inTraining => '訓練中';

  @override
  String inTraining2(Object p1) {
    return '訓練中 · $p1';
  }

  @override
  String get interface => 'インターフェース';

  @override
  String get intlWaters => '公海';

  @override
  String get isItWorthIt => 'それだけの価値はある？';

  @override
  String itemOfAnotherCompany(Object item) {
    return '他社の$item';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · 他社の$op';
  }

  @override
  String get keepIt => '残す';

  @override
  String get kwhMakingH => '発電量 kWh / h';

  @override
  String get kwhUsingH => '消費電力量 kWh / h';

  @override
  String get language => '言語';

  @override
  String get languageDevice => '端末の言語';

  @override
  String get later => '後で';

  @override
  String get laterWithABiggerCampus => 'キャンパスが大きくなってから';

  @override
  String leaseExpiresIn(Object p1) {
    return 'リース期限まで：$p1';
  }

  @override
  String get leaseNinetyRenew => '90日リース、更新';

  @override
  String level(Object p1) {
    return 'レベル $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'レベル $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'レベル $level';
  }

  @override
  String get lighter => '明るく';

  @override
  String get linkAppleAccount => 'iPhoneでAppleアカウントを連携';

  @override
  String get linkCopied => 'リンクをコピーしました';

  @override
  String get linkGoogleAccount => 'Googleアカウントを連携';

  @override
  String get linkedYouCanSignInWith => '連携済み：今後このアカウントでログインできます。';

  @override
  String get linkingDidNotWorkPleaseTry => '連携に失敗しました。もう一度お試しください。';

  @override
  String get location => '位置情報';

  @override
  String get logABuyer => '購入者';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return '$qty $nameを$costで購入しました';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return '$sellerから$qty $nameを$costで購入しました';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return '$nameのヘックス（品質$quality）を$costで建設しました';
  }

  @override
  String get logCampusMove => 'キャンパスの移転を開始しました';

  @override
  String get logCampusMoveCancelled => 'キャンパスの移転をキャンセルしました';

  @override
  String get logCampusMoved => 'キャンパスを移転しました';

  @override
  String get logCampusPlaced => 'キャンパスを設置しました';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'キャンパスを$costでレベル$levelにアップグレードしました';
  }

  @override
  String get logCampusVisit => 'キャンパスを訪問しました';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'デイリー報酬、$day日目：$credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'ダークマター研究レベル$level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'スーパーバイザーが$stepの研修を開始しました（$cost、本$books冊）';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return '$nameのヘックスを放棄しました（$refundを返金）';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return '$n個のヘックスを放棄しました（$refundを返金）';
  }

  @override
  String get logIn => 'ログイン';

  @override
  String get logOut => 'ログアウト';

  @override
  String logPlantFirst(Object cost, Object name) {
    return '$nameを$costで建設しました';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$nameを$costでレベル$levelにアップグレードしました';
  }

  @override
  String logRename(Object name) {
    return '会社名を$nameに変更しました';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return '$nameのヘックスのリースを$costで更新しました';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '$n件のリースを$costで更新しました';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return '$qty$unitの$nameを$creditsで売却しました';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return '$qtyの$nameを$buyerに$earnedで売却しました';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return '中央倉庫を$costでレベル$levelにアップグレードしました';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return '政府による調査、$radius m、費用$cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'ヘックスを$name（品質$quality）に$costで変更しました';
  }

  @override
  String get logToday => '今日';

  @override
  String get logYesterday => '昨日';

  @override
  String get look => '外観';

  @override
  String lv(Object p1) {
    return 'レベル $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      '工場で商品を製造するか市場で購入し、中央倉庫から納品してください。納品報酬は商品の価値より10～50 %高くなります。クエスト完了の翌日に新しいクエストが現れます。';

  @override
  String get makesHour => '1時間あたりの生産量';

  @override
  String get mapBehindTheStatusBar => 'ステータスバーの背後にマップを表示';

  @override
  String get mapPanels => 'マップパネル';

  @override
  String get market => '市場';

  @override
  String get marketAboveAsk => 'システムの ASK 価格より高いです。';

  @override
  String marketAuthorization(Object amount) {
    return '予約額：$amount';
  }

  @override
  String get marketAuthorizationLabel => '予約額：';

  @override
  String get marketBackToMarket => '市場に戻る';

  @override
  String get marketBelowBid => 'システムの BID 価格より低いです。';

  @override
  String get marketBuyFromSystem => 'システムから購入';

  @override
  String get marketBuyOrderPlaced => '買い注文を出しました';

  @override
  String get marketBuyOrderUpdated => '買い注文を更新しました';

  @override
  String get marketBuyOrders => '買い注文';

  @override
  String get marketEditBuyOrder => '買い注文を編集';

  @override
  String get marketEscrowNote =>
      '予約額はエスクローのように市場注文の成立に備えて確保されます。未成立分はキャンセル時または2日後に返金されます。価格を変更すると、同価格の古い注文より後ろに並びます。';

  @override
  String get marketNoBuyOrders => 'プレイヤーからの買い注文はまだありません。';

  @override
  String get marketNoneInStorage => '倉庫に在庫なし';

  @override
  String get marketNoneToSell => '売れるものがありません。';

  @override
  String get marketNotEnoughCreditsOrRoom => 'クレジットまたは中央倉庫の空き容量が不足しています。';

  @override
  String get marketNothingToSell => '売るものがありません';

  @override
  String get marketOrderCancelled => '注文をキャンセルし、クレジットを返金しました';

  @override
  String get marketOrderFailed => '注文に失敗しました。もう一度お試しください。';

  @override
  String get marketPlaceBuyOrder => '買い注文を出す';

  @override
  String get marketPlayerPays => 'プレイヤーが支払う';

  @override
  String get marketPricePerUnit => '単価';

  @override
  String marketQuantity(Object qty) {
    return '数量：$qty';
  }

  @override
  String get marketSalesTax => '売上税';

  @override
  String marketSellUpTo(Object amount) {
    return '売却 · 最大 $amount';
  }

  @override
  String get marketSellingFills =>
      '売却では条件の良い注文から先に成立し、その後システムに売却します。売上税は売り手が負担し、購入は非課税です。同価格では古い注文が優先されます。';

  @override
  String get marketSortAtoZ => 'AからZ';

  @override
  String get marketSortLowestTax => '税率の低い順';

  @override
  String get marketSortYouOwn => '所有中';

  @override
  String get marketSystemPays => 'システムが支払う';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return '売り手には$minPctから$maxPct %の売上税がかかります。生産する会社が少ない品目ほど税率は低くなります。購入は非課税です。';
  }

  @override
  String get marketTaxShort => '税';

  @override
  String get marketTheSystem => 'システム';

  @override
  String get marketTutBuyBody =>
      'システムは常にこの価格で販売し、購入は非課税です。ここをタップして最初の講習に必要な本を10冊購入してください。';

  @override
  String marketYouHave(Object amount) {
    return '所有数：$amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return '所有：$owned · 空き：$space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'あなたの買い注文：$qty、価格 $price';
  }

  @override
  String get marketYourBuyOrders => 'あなたの買い注文';

  @override
  String get masterOnOffForAllGame => 'すべてのゲーム通知の一括切り替え';

  @override
  String maximumHelper(Object max) {
    return '最大：$max';
  }

  @override
  String memberSince(Object p1) {
    return '参加日：$p1';
  }

  @override
  String minLeft(Object p1) {
    return '残り$p1分';
  }

  @override
  String get more => 'その他';

  @override
  String get moreOverflow => 'その他 / オーバーフロー';

  @override
  String moreWaiting(Object p1) {
    return 'さらに$p1人が待機中';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '$p2によってさらに+$p1 %';
  }

  @override
  String get mostEverMade => '過去最高の生産量';

  @override
  String get moveHere => 'ここに移動';

  @override
  String get moveYourCampus => 'キャンパスを移転';

  @override
  String get moveYourCampusHere => 'キャンパスをここへ移転しますか？';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return '$p1後に移転完了。工場はそれまで停止します。';
  }

  @override
  String get myCountry => '自分の国';

  @override
  String get myLocation => '現在地';

  @override
  String get nameMustBe20CharactersOr => '名前は20文字以内にしてください';

  @override
  String get nameYourCompany => '会社名を付ける';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return '本が$p1冊必要、所持数$p2冊';
  }

  @override
  String needsCredits(Object amount) {
    return '$amountが必要';
  }

  @override
  String get netProfitH => '純利益 / h';

  @override
  String get newCompanyName => '新しい会社名';

  @override
  String get next => '次へ';

  @override
  String nextBonusOnDay(Object p1) {
    return '次のボーナスは$p1日目';
  }

  @override
  String get nextLevel => '次のレベル';

  @override
  String noAtThisSpot(Object p1) {
    return 'この場所に$p1はありません。';
  }

  @override
  String get noCampusYet => 'キャンパスはまだありません';

  @override
  String get noFpsLimit => 'FPS制限なし';

  @override
  String get noHexesLeftHere => 'ここには空きヘックスがありません。';

  @override
  String get noHexesYetSurveyOnThe => 'まだヘックスがありません。マップで調査し、色の暖かい場所に建設してください。';

  @override
  String get noLocationYet => '位置情報がありません';

  @override
  String get noOneHasMadeAnyYet => 'まだ誰も生産していません。最初の一人になりましょう。';

  @override
  String get noPriceData => '価格データなし';

  @override
  String get noQuestsRightNow => '現在クエストはありません';

  @override
  String get noSupervisor => '監督者なし';

  @override
  String get noTabsPinnedAllAppearIn => '固定したタブはありません。すべて「その他」に表示されます';

  @override
  String get notAvailable => '該当なし';

  @override
  String get notEnoughCredits => 'クレジット不足';

  @override
  String get notEnoughCreditsYet => 'クレジットがまだ不足しています';

  @override
  String get notEnoughYet => 'まだ足りません';

  @override
  String get notForSaleForDarkMatter => '販売不可：ダークマター研究用';

  @override
  String get notNow => '今はしない';

  @override
  String get nothingFound => '見つかりませんでした';

  @override
  String get nothingYet => 'まだありません';

  @override
  String get notifications => '通知';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return '現在+$p1 % · $p3中$p2を所持';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p2中$p1完了';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '倉庫に$p1 / $p2 · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '星$p1 / $p2';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 / $p2単位（$p3 %）';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'ヘックスの設置と同様、月に1回、現在地から100 m以内で行えます。所要時間は24時間です。';

  @override
  String get oneLevel => '1レベル';

  @override
  String get onePlaceInClass => '訓練枠がさらに1つ';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      '一度に1人の監督者が訓練し、残りは待機列に入ります。キャンパスのレベルが上がると待機枠が増えます。待機中の監督者をドラッグして順番を変更でき、キャンセルするとすべて返却されます。ここをタップすると一覧を表示します。';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      '1人が訓練中で、残りは待機します。キャンパスのレベルが上がると枠が増えます。ドラッグして順番を変更できます。待機中の訓練を取り消すと全額返却されますが、開始済みの訓練は取り消せません。';

  @override
  String get onlyLettersAllowed => '使用できる文字は英数字、スペース、. , [ ] ( ) - のみです';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => '不透明度';

  @override
  String get opacityPalette => '不透明度 · パレット';

  @override
  String get openAppSettings => 'アプリ設定を開く';

  @override
  String get openLocationSettings => '位置情報設定を開く';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenResは現実の地図上で遊ぶゲームです。アプリを開いている間だけ位置情報を使い、周辺地図の表示や、調査・建設・キャンパス訪問時の距離確認を行います。\n\n位置情報がゲームサーバーに送信されるのは、これらの操作を実行したときだけです。広告に利用したり販売したりすることはなく、アプリを閉じている間は収集しません。他のプレイヤーには設置したヘックスとキャンパスだけが見え、現在地は表示されません。\n\n詳しくは「その他 › プライバシーポリシー」をご覧ください。';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenResは実際の地図で遊ぶため、スマートフォンの位置情報をオンにする必要があります。';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenResは実際の地図で遊ぶため、アプリを開いている間は正確な位置情報が必要です。';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenResでは正確な位置情報が必要です。ヘックスの設置と調査は実際にいる場所によって決まります。おおよその位置では数kmずれることがあります。';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'キャンパスレベル$p1で解放';
  }

  @override
  String get openstreetmapContributors => '© OpenStreetMap contributors';

  @override
  String get other => 'その他';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '効率最大+$p2 %のうち+$p1 %';
  }

  @override
  String get overall => '全体';

  @override
  String get password => 'パスワード';

  @override
  String get perDay => '1日あたり： ';

  @override
  String perUnit(String p1, String p2) {
    return '1単位あたり$p1$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '1単位あたり$p1（税$p2%込み）';
  }

  @override
  String get performance => 'パフォーマンス';

  @override
  String get pinToBar => 'バーに固定';

  @override
  String get pinnedTabsDragToReorder => '固定したタブ（ドラッグで並べ替え）';

  @override
  String get placeHere => 'ここに配置';

  @override
  String get placeIt => '設置する';

  @override
  String get placeOrder => '注文する';

  @override
  String get placeYourCampus => 'キャンパスを配置';

  @override
  String get placeYourCampusHere => 'ここにキャンパスを設置しますか？';

  @override
  String get placeYourCampusOnTheMap => '先にキャンパスをマップに設置してください。工場はその内部に建設されます。';

  @override
  String get plants => '工場';

  @override
  String get plantsSitInsideYourCampusAnd =>
      '工場はキャンパス内に建てられ、木材を製材し家具に加工するように、原材料をより価値の高い商品へ変えます。倉庫の材料と電力が必要です。太陽光発電所、風力発電所、火力発電所などで発電してください。';

  @override
  String get playGamesFailed => 'Play Gamesへのログインに失敗しました。Googleでログインを使用してください。';

  @override
  String get player => 'プレイヤー';

  @override
  String get playersPaidDailyAverageDashed => '課金プレイヤー数（日平均、破線）';

  @override
  String get pleaseTryAgain => 'もう一度お試しください。';

  @override
  String get powerSupply => '電力供給';

  @override
  String get powerSupplyInfo =>
      '稼働中の工場に必要な電力のうち、今どれだけ発電しているかを示します。0 % は電力なし、100 % はちょうど足りる、100 % 超は必要以上。50 % までは赤、75 % まではオレンジ、それ以上は緑。';

  @override
  String get priceHistory => '価格履歴';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get production => '生産';

  @override
  String get productionLabel => '生産';

  @override
  String get profileSettingsOverflow => 'プロフィール、設定、その他の操作';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 / $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'フルゲームを購入';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'タンタル-180mを研究に投入すると、レベルごとに会社の全生産量が永久に1 %増えます。';

  @override
  String get quality => '品質';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · 品質 $p2 %';
  }

  @override
  String get qualityIsLow => '品質が低いです。調査結果を確認してください。暖かい色ほど高品質です。';

  @override
  String qualityLease(Object lease, Object quality) {
    return '品質 $quality % · $lease';
  }

  @override
  String get quantity => '数量';

  @override
  String get questsAreExtraEachOnePays2 =>
      'クエストは追加の課題で、それぞれ完了時に報酬がもらえます。必ず1つは短時間で終わります。毎日深夜0時（UTC）に終了し、新しいクエストが登場します。連続受取記録には影響しません。';

  @override
  String get queue => 'キュー：';

  @override
  String radiusM(Object p1) {
    return '半径：$p1 m';
  }

  @override
  String get rank => '順位';

  @override
  String get rankedByCampusLevel => 'キャンパスレベル順にランキング。';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'キャンパスレベル$p1に達すると次の段階を確認できます';
  }

  @override
  String get recall => '召還';

  @override
  String get removeFromBar => 'バーから外す';

  @override
  String get removeThisCompanyAndAllIts => 'この会社とすべてのデータを削除';

  @override
  String renew(Object p1) {
    return '更新 $p1';
  }

  @override
  String renew2(Object p1) {
    return 'ꞓ$p1で更新';
  }

  @override
  String renew3(Object p1) {
    return '更新：$p1';
  }

  @override
  String renewAll(Object p1) {
    return 'すべて更新 $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return '一括更新：リースは建設または前回の更新から1日後に更新できます（あと$p1 h）。';
  }

  @override
  String renewableInH(Object p1) {
    return 'あと$p1時間で更新可能';
  }

  @override
  String get renewingSetsItBackTo902 =>
      '更新するとリース期間が90日に戻ります。費用は経過日数に応じて上がり、30日目から最大になります。期限直前に更新すると、同じ費用で多くの日数を得られます。';

  @override
  String get report => '通報';

  @override
  String get reportThisCompany => 'この会社を通報';

  @override
  String get research => '研究';

  @override
  String get resetToDefault => '初期設定に戻す';

  @override
  String get resetToDefault2 => '初期設定に戻す';

  @override
  String get resources => '資源';

  @override
  String get resourcesLabel => '資源';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get retry => '再試行';

  @override
  String rewardAmount(Object amount) {
    return '報酬：$amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return '合計$p1単位分の空きがあります。電力はkWh単位で計算します。';
  }

  @override
  String get salesTax => '売上税';

  @override
  String get save => '保存';

  @override
  String get score => 'スコア';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'スコア：会社の総資産価値（クレジット、倉庫、すべての建造物）。';

  @override
  String get seeTheFirstStepsAgain => '最初の手順をもう一度見る';

  @override
  String get seeThroughTabBarOnThe => 'マップの透明なタブバー';

  @override
  String get sell => '売却';

  @override
  String sellItem(Object item) {
    return '$itemを売却';
  }

  @override
  String get settings => '設定';

  @override
  String get ship => '出荷';

  @override
  String get showOlder => '古いものを表示';

  @override
  String get signInWithGoogle => 'Google でログイン';

  @override
  String get signInWithPlayGames => 'Play Games でログイン';

  @override
  String get signInWithYourGoogleAccount =>
      'Google アカウントでログインしてプレイしましょう。初めてですか？次に会社名を決めます。';

  @override
  String get skipTutorial => 'チュートリアルをスキップ';

  @override
  String get slideToInvest => 'スライドして投資';

  @override
  String get slideToSurveyTheLandAround =>
      'スライドして十字カーソル周辺の土地を調査します。マップに色が付いて、暖色ほどテンサイの品質が高くなります。マップをドラッグして周囲を確認してください。';

  @override
  String get slideToUpgrade => 'スライドしてアップグレード';

  @override
  String soldFor(Object p1, Object p2) {
    return 'ꞓ$p1$p2で売却';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return '$qty × $nameを売却';
  }

  @override
  String get somethingWentWrongHereTapTo => '問題が発生しました。タップして再読み込みしてください。';

  @override
  String get sortLease => 'リース';

  @override
  String get sortOutput => '生産量';

  @override
  String get sortQuality => '品質';

  @override
  String get staffSupplies => '従業員用物資';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return '十分に補給された従業員は全体の生産を増やします。満たした需要1つにつき+$p1 %です。満タンのゲージは$p2日間持続し、半分以上残っていればボーナスがすべて適用されます。キャンパスの発展に応じて新しい需要が解放されます。';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name レベル$level';
  }

  @override
  String get standby => 'スタンバイ';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2は倉庫に残ります';
  }

  @override
  String get storage => '倉庫';

  @override
  String get storageIsFullHexesAndPlants => '倉庫が満杯です：ヘックスと工場の生産物を追加できません';

  @override
  String get strong => '強い';

  @override
  String get subtle => '控えめ';

  @override
  String get sugarBeet => 'テンサイ';

  @override
  String get supervisor => '監督者';

  @override
  String supervisor2(Object p1, Object p2) {
    return '監督者：$p1（+$p2 %）';
  }

  @override
  String get supervisors => '監督者';

  @override
  String supervisorsAppointed(Object p1) {
    return '監督者 / $p1人配置済み';
  }

  @override
  String supplied(Object p1, Object p2) {
    return '補給済み：$p1 $p2';
  }

  @override
  String get supplies => '補給品';

  @override
  String get supply => '供給';

  @override
  String supplyQty(Object qty) {
    return '$qtyを補給';
  }

  @override
  String get surveyFailed => '調査に失敗しました';

  @override
  String get surveyHeatmap => '調査ヒートマップ';

  @override
  String get surveyHere => 'ここを調査';

  @override
  String get surveySettings => '調査設定';

  @override
  String surveyTax(Object p1) {
    return '調査税：ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      '調査は政府が実施します。会社の発展度に応じて、成長するほど広い調査を許可します。なぜか判断基準はキャンパスのレベルです。';

  @override
  String get switchProduct => '製品を切り替え';

  @override
  String get switchProductCostsOneLeaseRenewal => '製品を切り替え（リース更新1回分の費用）';

  @override
  String get switchedOffSwitchItOnTo => '停止中です。稼働するにはオンにしてください。';

  @override
  String get system => 'システム';

  @override
  String get systemBuysAtBid => 'システムの買値（BID）';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'システム価格$p1$p2（これより高い買い注文なし）';
  }

  @override
  String get systemSellsAtAsk => 'システムは（ASK）価格で販売';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd => '3–25文字の英字、数字、空白および . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => '続ける';

  @override
  String get tRequired => '必須';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'キャンパス';

  @override
  String get tabCompany => '会社';

  @override
  String get tabCountries => '国';

  @override
  String get tabHexes => 'ヘックス';

  @override
  String get tabLeaderboard => 'ランキング';

  @override
  String get tabMap => 'マップ';

  @override
  String get tabMarket => '市場';

  @override
  String get tabProduction => '生産';

  @override
  String get tabRewards => '報酬';

  @override
  String get tabStorage => '倉庫';

  @override
  String get tabTantalum => 'タンタル';

  @override
  String get tantalum => 'タンタル';

  @override
  String get tantalum180m => 'タンタル-180m';

  @override
  String get tantalumRank => 'タンタルランキング';

  @override
  String get tapTheTopBarToOpen => '上部バーをタップして会社を開く';

  @override
  String get termsOfUse => '利用規約';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => '文字色';

  @override
  String get thankYouAModeratorWillLook => 'ありがとうございます。モデレーターが確認します。';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'キャンパスの画像と小さなアイコンは、このゲームのために制作されたものです。それ以外の画像は下記のライセンスに基づく写真です（トリミングとサイズ変更済み）。タップすると出典リンクをコピーできます。';

  @override
  String get theEducationQueue => '教育待機列';

  @override
  String get theGesturePillOrTheBack =>
      'ジェスチャーバーまたは戻る・ホームボタンです。下端から上にスワイプして操作します。';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'ヘックスが撤去され、場所が空きます。残りのリース価値の30 %が返金されます：$p1。';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'ヘックスまで$p1 mあります。100 m以内で建設してください。';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'ヘックスが解放され、誰でも建設できるようになります。残りのリース価値の30 %にあたるꞓ$p1が返金されます。';
  }

  @override
  String get theLast7DaysTapA => '過去7日間です。場所をタップするとマップで確認できます。';

  @override
  String get theMapButtons => 'マップボタン';

  @override
  String get theMapShowsUnderTheBottom => 'マップは下部タブの背後に表示され、他の画面にはそれぞれ背景があります';

  @override
  String get theMoreTabHoldsEveryOther =>
      '「その他」タブには、ほかのすべてのページと「設定」があります。設定ではお気に入りのタブを下部バーに固定できます。このチュートリアルはいつでも「その他 › 設定 › ゲーム › チュートリアル」から見直せます。';

  @override
  String get theOneCompanyThatMadeThe =>
      '最も多く生産した会社です。タンタルランキングは各社が研究に投入した量で順位を決めます。';

  @override
  String get theOverallScoresOfEveryCompany => 'ある国に属するすべての会社の総合スコアを合計したものです。';

  @override
  String get theQueueIsFullWaitFor => 'キューが満杯です：空きを待ってください';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      '知られている中で最も希少な天然同位体です。崩壊が観測されたことはありません。同位体研究所でタンタルとスーパーコンピューターから製造します。売却はできず、生産してキャンパスの暗黒物質研究に投入することだけができます。研究レベルが1上がるごとに会社全体の生産量が永久に1 %増えます。500人の監督者全員が修士課程を修了すると研究が解放されます（キャンパスレベル50）。';

  @override
  String get theRealWorldIsYourMap =>
      '現実世界があなたのマップです。会社を経営し、良い土地を見つけ、ヘックスを借りて生産物を売りましょう。\n\nこのチュートリアルはいつでも「その他 › 設定 › ゲーム › チュートリアル」から見直せます。';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 続けてスライドして建設してください。';
  }

  @override
  String get thisBuildHasNoThirdParty => 'このビルドに第三者の画像はありません。';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'この変更にはꞓ$p1必要です（所持ꞓ$p2）。以降の変更では毎回さらにꞓ$p3かかります。';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'これはあなたのヘックスが生産する資源です。最初はテンサイです。ほぼどこでもよく育ち、どの会社でも利用できます。後から別の資源をここで選び、隣のカテゴリーも切り替えられます。';

  @override
  String get thisNeedsPreciseLocation => 'この操作には正確な位置情報が必要です';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return '到達条件：ꞓ$p1$p2、中央倉庫レベル$p3';
  }

  @override
  String get todaySRewardIsYoursCome => '今日の報酬を受け取りました。また明日お越しください。';

  @override
  String get todayYouGet => '本日の獲得報酬';

  @override
  String get tooFar => '遠すぎます';

  @override
  String get topBar => '上部バー';

  @override
  String topUpdates(Object top) {
    return '上位$top件 · 5分ごとに更新';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return '上位$p1件 · 5分ごとに更新';
  }

  @override
  String get train => '訓練';

  @override
  String get trainASupervisor => '監督者を訓練';

  @override
  String trainingFor(Object p1) {
    return '$p1の訓練';
  }

  @override
  String get trainingSlot => '訓練枠：';

  @override
  String get tryAgain => '再試行';

  @override
  String get turnOnLocation => '位置情報をオン';

  @override
  String get turnOnPreciseLocation => '正確な位置情報をオン';

  @override
  String get tutorial => 'チュートリアル';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => '無制限';

  @override
  String get unlink => '連携を解除';

  @override
  String unlink2(Object p1) {
    return '$p1の連携を解除しますか？';
  }

  @override
  String unlinked(Object p1) {
    return '$p1の連携を解除しました。';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'キャンパスレベル$p1で解放';
  }

  @override
  String get unlockFullGame => 'フルゲームを解放';

  @override
  String get unlocks => 'アンロック';

  @override
  String unlocksAtCampus(Object p1) {
    return 'キャンパス$p1で解放';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'すべての需要を満たすと最大+$p1 %';
  }

  @override
  String get update => '更新';

  @override
  String get updatedTerms => '更新された利用規約';

  @override
  String get updatesTheCurrentHeatmapImmediately => '現在のヒートマップを直ちに更新します。';

  @override
  String get upgradeFailed => 'アップグレードに失敗しました';

  @override
  String upgradeToLevel(Object level) {
    return 'レベル$levelにアップグレード';
  }

  @override
  String get usePreciseLocation => '正確な位置情報を使用';

  @override
  String get outputH => '生産量 / h';

  @override
  String get valueH => '価値 / h';

  @override
  String valuePerHourWithout(Object value) {
    return '価値 / h：監督者なしで$value';
  }

  @override
  String get view => '表示';

  @override
  String get visit => '訪問';

  @override
  String get visitDone => '訪問完了：今週は会社が最大効率で稼働します';

  @override
  String get visitToGetBackTo100 => '訪問すると100 %に戻ります';

  @override
  String get waiting => '待機中';

  @override
  String waitingForInCentralStorage(Object p1) {
    return '中央倉庫に$p1が届くのを待機中。';
  }

  @override
  String get waitingForLocation => '位置情報を待機中…';

  @override
  String waitingReadyIn(Object p1) {
    return '待機中 · あと$p1で準備完了';
  }

  @override
  String get warning => '警告';

  @override
  String get weeklyVisit => '毎週の訪問';

  @override
  String get welcomeBackTheDeletionOfYour => 'おかえりなさい！会社の削除がキャンセルされました。';

  @override
  String welcomeName(Object name) {
    return 'おかえりなさい、$name！';
  }

  @override
  String get welcomeToOpenres => 'OpenResへようこそ';

  @override
  String get whatTheGameTellsYouAbout => 'ゲームから通知する内容';

  @override
  String get whenTheStatusBarShowsThe =>
      'ステータスバーが表示されるとき、単色の帯ではなくその背後にマップが表示されます。';

  @override
  String get whyAreYouReportingItA =>
      'この会社を通報する理由は？モデレーターが確認しますが、通報者の情報は会社に伝わりません。';

  @override
  String get workingItTakesItsInputsFrom => '稼働中：中央倉庫から材料を取り出し、完成品を倉庫へ戻します。';

  @override
  String worth(Object p1) {
    return '価値 $p1';
  }

  @override
  String get you => 'あなた';

  @override
  String get youAreUsingMoreElectricityThan => '発電量より電力消費量が多くなっています';

  @override
  String get youCanLinkItAgainLater => '後で再び連携できます。会社には別のログイン方法が必要です。';

  @override
  String youCanMoveAgainOn(Object p1) {
    return '$p1から再び移転できます。';
  }

  @override
  String get youGotToday => '本日の受取分';

  @override
  String get youHave => '所持数';

  @override
  String youHave2(Object p1, Object p2) {
    return '所持数：$p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor => 'この訓練を受けられる監督者がいません';

  @override
  String get youMissedYesterdayYourStreakIs =>
      '昨日は逃しましたが、連続記録はまだ続いています。今日の報酬を受け取って維持しましょう。';

  @override
  String get youWillPay => '支払額：';

  @override
  String get youWillReceive => '受取額：';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'キャンパスで許可される距離は最大$p1 mです。1レベルにつき100 m増えます（レベル50で5 km）。';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'キャンパスは50レベルあります。アップグレードにはクレジットと倉庫の材料が必要で、新しい資源や工場が解放されます。週に1回、200 m以内で訪問してください。訪問を逃すたびに生産量が10 %減り、最低30 %になります。';

  @override
  String get yourCampusHighest => 'キャンパスは最高レベルです';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'キャンパスは会社の本拠地です。7つのヘックスで構成され、テントの野営地から企業施設へ発展します。マップを開き、現在地から100 m以内でヘックスと同じように設置してください。';

  @override
  String get yourCampusIsYourHomeOn =>
      'キャンパスはマップ上の本拠地です。周囲の円の中にある希望の場所へ十字カーソルを合わせ、ここをスライドして設置してください。';

  @override
  String get yourCampusMovesToThese72 =>
      'キャンパスはこの7つのヘックスへ移転します。所要時間は24時間です。移転完了まで工場は停止しますが、ヘックスは生産を続けます。完了前ならいつでも取り消せます。次の移転は完了30日後から可能です。';

  @override
  String get yourCampusTakesThese7Hexes => 'キャンパスはこの7つのヘックスを占有します。移転は月に1回可能です。';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return '会社とすべてのデータ（キャンパス、ヘックス、工場、倉庫）は$p1日後に削除されます。その期間中にログインすると削除がキャンセルされます。会社名は再び使用可能になります。';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      '会社とすべてのデータ（キャンパス、ヘックス、工場、倉庫）を今すぐ削除します。この操作は元に戻せません。会社名は再び使用可能になります。';

  @override
  String get yourCompanyCardWithItsStats => '会社の統計付きカード';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return '会社は$p1に削除予定です。再びログインするとキャンセルされます。';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return '会社名が$p1になりました';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return '会社は$p1に削除されます。キャンセルするにはそれまでにログインしてください。';
  }

  @override
  String get yourCreditsAreNotShownOn => 'クレジットは上部バーやマップに表示されません';

  @override
  String get yourHexesFillCentralStorageAround =>
      'ヘックスは24時間体制で中央倉庫を満たします。テンサイをタップして一部を売却しましょう。倉庫の容量はすべての商品で共通で、満杯になると生産が止まります。成長に合わせてアップグレードしてください。';

  @override
  String get yourLocation => '現在地';

  @override
  String get yourPassword => 'あなたのパスワード';

  @override
  String get yourPlants => 'あなたの工場';

  @override
  String get yours => 'あなたの';

  @override
  String get zoomIn => '拡大';

  @override
  String get zoomOut => '縮小';

  @override
  String nextVisitWithin(String duration) {
    return '次の訪問まで$duration';
  }

  @override
  String requiredAmount(String amount) {
    return '必要数：$amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name：実績';
  }

  @override
  String levelsCount(String count) {
    return '$countレベル';
  }

  @override
  String get age => '年齢';

  @override
  String daysShort(String n) {
    return '$n日';
  }

  @override
  String get overallRank => '総合ランキング';

  @override
  String get hexesRank => 'ヘックスランキング';

  @override
  String qualityShort(String q) {
    return '品 $q%';
  }

  @override
  String get newUpdateAvailable => '新しいアップデートがあります';

  @override
  String fastestRefreshRate(String hz) {
    return '画面の最大リフレッシュレートを使用$hz。滑らかになりますが、電池消費が増えます。';
  }

  @override
  String newVersionReady(String app) {
    return '$appの新しいバージョンがGoogle Playで公開されています。最新の修正と機能を利用するため更新してください。';
  }

  @override
  String get best => '最高';

  @override
  String get thirtyDayBonus => '30日ボーナス';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'キャンパスレベル$levelで解放';
  }

  @override
  String get sevenDayBonus => '7日ボーナス';

  @override
  String get notifOrderFilled => '買い注文が成立しました';

  @override
  String get notifEducationDone => '教育が完了しました';

  @override
  String get notifLeasesEnding => '3日以内に期限切れとなるリース';

  @override
  String get notifCampusMoved => 'キャンパスを移転しました';

  @override
  String get notifStorageFilling => '中央倉庫がいっぱいになりつつあります';

  @override
  String get notifStorageFull => '中央倉庫が満杯です';

  @override
  String get bestPriceOnly => '最良価格のみ';

  @override
  String upToPercentLess(Object pct) {
    return '最大$pct %減少';
  }

  @override
  String get googleNotSetUpVersion =>
      'このアプリのバージョンではGoogleログインがまだ設定されていません（エラー10）。';

  @override
  String get noConnectionGoogle => 'Googleに接続できません。インターネット接続を確認して再試行してください。';

  @override
  String googleSignInFailedCode(String code) {
    return 'Googleログインに失敗しました（$code）。もう一度お試しください。';
  }

  @override
  String get appleSignInFailed => 'Appleでのサインインに失敗しました。もう一度お試しください。';

  @override
  String get signInFailed => 'サインインに失敗しました';

  @override
  String get couldNotReachServer => 'サーバーに接続できません。通信状況を確認してください。';

  @override
  String serverError(String code) {
    return 'サーバーエラー（$code）';
  }

  @override
  String get couldNotDoThat => '操作に失敗しました。もう一度お試しください。';

  @override
  String get downToSystemPrice => 'システム価格まで';

  @override
  String get reportReasonInsults => '侮辱、ヘイトスピーチ、暴言、他人への嘲笑、性的な言葉、宣伝活動';

  @override
  String get gameAlerts => 'ゲーム通知';

  @override
  String get solarFarm => '太陽光発電所';

  @override
  String get windFarm => '風力発電所';

  @override
  String get reasonOffensiveName => '不適切な会社名';

  @override
  String get reasonCheating => '不正行為';

  @override
  String get reasonCheatingDetail => '位置情報の偽装、ボット、または複数会社の利用';

  @override
  String get reasonSomethingElse => 'その他';

  @override
  String get reasonSomethingElseDetail => 'モデレーターに確認してほしいその他の問題';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'リース$countString件を更新：各90日',
      one: 'リース1件を更新：各90日',
    );
    return '$_temp0';
  }

  @override
  String cancelLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'リース$countString件を解約',
      one: 'リース1件を解約',
    );
    return '$_temp0';
  }

  @override
  String cancelledLeases(int count, String refund) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'リース$countString件を解約：$refundを返金',
      one: 'リース1件を解約：$refundを返金',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => '作者不明';

  @override
  String get gpsPrivacyText =>
      'OpenResは現実の地図上で遊ぶゲームです。アプリを開いている間だけ位置情報を使い、周辺地図の表示や、調査・建設・キャンパス訪問時の距離確認を行います。\n\n位置情報がゲームサーバーに送信されるのは、これらの操作を実行したときだけです。広告に利用したり販売したりすることはなく、アプリを閉じている間は収集しません。他のプレイヤーには設置したヘックスとキャンパスだけが見え、現在地は表示されません。\n\n詳しくは「その他 › プライバシーポリシー」をご覧ください。';

  @override
  String get noSupervisorBase => '監督者なし：このヘックスの生産量は基本値です';

  @override
  String get supervisorAppointed => '監督者を配置しました';

  @override
  String get supervisorWentBack => '監督者はキャンパスに戻りました';

  @override
  String get startPlaying => 'プレイ開始';

  @override
  String get nothingHereYet => 'ここにはまだ何もありません';

  @override
  String get heatmapClassic => 'クラシック';

  @override
  String get heatmapCold => '寒色';

  @override
  String get heatmapContrast => 'コントラスト';

  @override
  String get suffixDc => 'Dc';

  @override
  String get suffixNo => 'No';

  @override
  String get suffixOc => 'Oc';

  @override
  String get suffixSp => 'Sp';

  @override
  String get suffixSx => 'Sx';

  @override
  String get suffixQi => 'Qi';

  @override
  String get suffixQ => 'Q';

  @override
  String get suffixT => 'T';

  @override
  String get suffixB => 'B';

  @override
  String get suffixM => 'M';

  @override
  String get suffixK => 'K';

  @override
  String get worthHelp =>
      '建設費とリース費用を合計し、価値 / hで割ると回収に必要な時間がわかります。リースは2,160時間なので、販売税で利益が減ることも考えて、十分短い回収時間を目指してください。';

  @override
  String get catRawOres => '原鉱石';

  @override
  String get catForestry => '林業';

  @override
  String get catAgriculture => '農業';

  @override
  String get catLivestock => '畜産';

  @override
  String get catFish => '魚';

  @override
  String get catPower => '電力';

  @override
  String get groupRawMaterials => '原材料';

  @override
  String get groupProducts => '製品';

  @override
  String get groupSpecial => '特別';

  @override
  String get achTitleCampus => 'キャンパス';

  @override
  String get achTitleAge => 'ベテラン';

  @override
  String get achTitleBalance => '大富豪';

  @override
  String get achTitleValue => 'ハイスコア';

  @override
  String get achTitleHexes => '地主';

  @override
  String get achTitlePlants => '実業家';

  @override
  String get achTitleMasters => 'アカデミー';

  @override
  String get achTitleTantalum => '同位体ハンター';

  @override
  String get achTitleDarkMatter => 'ダークマター';

  @override
  String get achTitleSurveys => '測量士';

  @override
  String get achTitleTrader => '商人';

  @override
  String get achTitleStorage => '倉庫管理者';

  @override
  String get achTitleStreak => '常連';

  @override
  String get achDescCampus => 'キャンパスレベルを達成';

  @override
  String get achDescAge => 'アカウント登録日数';

  @override
  String get achDescBalance => 'アカウント残高';

  @override
  String get achDescValue => '会社の価値';

  @override
  String get achDescHexes => '賃借したヘックス';

  @override
  String get achDescPlants => '工場レベルの合計';

  @override
  String get achDescMasters => '修士課程修了の監督者';

  @override
  String get achDescTantalum => '生産したタンタル180m';

  @override
  String get achDescDarkMatter => 'ダークマター研究レベル';

  @override
  String get achDescSurveys => '政府の調査回数';

  @override
  String get achDescTrader => '市場取引回数';

  @override
  String get achDescStorage => '中央倉庫レベル';

  @override
  String get achDescStreak => 'デイリー報酬の連続記録';

  @override
  String get achLabelCampus => 'キャンパスレベル';

  @override
  String get achLabelAge => '日数';

  @override
  String get achLabelBalance => 'クレジット';

  @override
  String get achLabelValue => '価値';

  @override
  String get achLabelHexes => 'ヘックス';

  @override
  String get achLabelPlants => '工場レベル';

  @override
  String get achLabelMasters => '修士号';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => '研究レベル';

  @override
  String get achLabelSurveys => '調査';

  @override
  String get achLabelTrader => '取引';

  @override
  String get achLabelStorage => '倉庫レベル';

  @override
  String get achLabelStreak => '連続日数';

  @override
  String get achTitleQuests => 'タスクマスター';

  @override
  String get achDescQuests => 'デイリークエスト達成数';

  @override
  String get achLabelQuests => 'クエスト';

  @override
  String get achTitleDeliveries => '配達員';

  @override
  String get achDescDeliveries => '完了した配達';

  @override
  String get achLabelDeliveries => '配達';

  @override
  String get achTitleSupplies => '世話係';

  @override
  String get achDescSupplies => 'スタッフへの補給(バーが満タンになるごと)';

  @override
  String get achLabelSupplies => '満タンにしたバー';

  @override
  String get achTitleMoves => '遊牧民';

  @override
  String get achDescMoves => 'キャンパスの移転';

  @override
  String get achLabelMoves => '移転';

  @override
  String get achTitleBeta => 'クローズドベータテスター';

  @override
  String get achDescBeta => 'クローズドテストに参加';

  @override
  String get achTitleCredits => 'エンドクレジット';

  @override
  String get achDescCredits => '画像クレジットを見た';

  @override
  String get achTitleLegal => '細かい文字';

  @override
  String get achDescLegal => '利用規約とプライバシーポリシーを読んだ';

  @override
  String get achTitlePolyglot => 'ポリグロット';

  @override
  String get achDescPolyglot => 'ゲームをすべての言語で遊んだ';

  @override
  String get achHiddenLabel => '隠し実績';

  @override
  String get achBetaThanks => 'クローズドテストに参加して OpenRes づくりに協力してくれてありがとう!';

  @override
  String get highestLevel => '（最高）';

  @override
  String get creditGroupFlags => '国旗とアプリアイコン';

  @override
  String get creditGroupMapData => '地図データ';

  @override
  String get publicDomain => 'パブリックドメイン';

  @override
  String get durExpired => '期限切れ';

  @override
  String durDaysHours(String days, String hours) {
    return '$days 日 $hours h';
  }

  @override
  String durDays(String days) {
    return '$days 日';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min 分 $sec 秒';
  }

  @override
  String durSec(String sec) {
    return '$sec 秒';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days 日 $hours 時間';
  }

  @override
  String leaseH(String hours) {
    return '$hours 時間';
  }

  @override
  String durMin(String min) {
    return '$min 分';
  }

  @override
  String durHours(String hours) {
    return '$hours 時間';
  }

  @override
  String get leaseRenewed90 => 'リース更新：90日';

  @override
  String buyFromSystemAt(String price) {
    return 'システムから$priceで購入';
  }

  @override
  String get creditGroupItems => 'アイテム';

  @override
  String get creditGroupPlants => '工場';

  @override
  String get creditGroupOperations => '事業';

  @override
  String get creditGroupLand => '土地';

  @override
  String get todaysQuests => '今日のクエスト';

  @override
  String deliveredOfCount(String done, String total) {
    return '配達済み $done/$total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '監督者 $count 人';
  }

  @override
  String educationSlots(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '訓練枠 $countString 件',
      one: '訓練枠 1 件',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return '$name に向けて1人を訓練';
  }

  @override
  String tabsPinned(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'タブを$countString個固定',
      one: 'タブを1つ固定',
    );
    return '$_temp0';
  }

  @override
  String gpsSeconds(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 秒',
      one: '$countString 秒',
    );
    return '$_temp0';
  }

  @override
  String leasesEndWithin(int count, int days) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'リース$countString件が$days日以内に期限切れ',
      one: 'リース1件が$days日以内に期限切れ',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count 件選択';
  }

  @override
  String hexesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ヘックス$countString個',
      one: 'ヘックス1個',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '1時間あたり $amount';
  }

  @override
  String get iDontAgree => '同意しない';

  @override
  String streakAmount(String amount) {
    return ' · 連続記録: $amount';
  }

  @override
  String questBuildHexes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいヘックスを$countString区画借りる',
      one: '新しいヘックスを1区画借りる',
    );
    return '$_temp0';
  }

  @override
  String questSurvey(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '政府調査を$countString回実施する',
      one: '政府調査を1回実施する',
    );
    return '$_temp0';
  }

  @override
  String questPlant(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '工場を$countStringつ建設またはアップグレードする',
      one: '工場を1つ建設またはアップグレードする',
    );
    return '$_temp0';
  }

  @override
  String questEducate(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '監督者を$countString人研修に送る',
      one: '監督者を1人研修に送る',
    );
    return '$_temp0';
  }

  @override
  String questTrade(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '市場で$countString回取引する',
      one: '市場で1回取引する',
    );
    return '$_temp0';
  }

  @override
  String questRenew(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ヘックス$countString区画の賃貸契約を更新する',
      one: 'ヘックス1区画の賃貸契約を更新する',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'キャンパスを訪れる';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ヘックスに監督者を$countString人配置する',
      one: 'ヘックスに監督者を1人配置する',
    );
    return '$_temp0';
  }

  @override
  String questBuyOrder(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '市場に買い注文を$countString件出す',
      one: '市場に買い注文を1件出す',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'キャンパスから1 km以上離れた場所で調査する';

  @override
  String get questPlaceCampus => 'キャンパスを設置する';

  @override
  String surveysDist(String dist) {
    return '調査 $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'キャンパスがレベル$levelに到達！';
  }

  @override
  String rewardBooksSuffix(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' と本$countString冊',
      one: ' と本1冊',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' / $unit';
  }

  @override
  String get restartForLanguage => '言語の変更を反映するには、アプリを再起動してください。';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
