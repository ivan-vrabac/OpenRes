// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut => '租约到期的六边形地块将失去。续租后租期重置为90天。';

  @override
  String get aSupervisorOnAHexMakes2 =>
      '在地块上指派主管可提高产量，教育培训能进一步提升效果。园区每升一级可增加 10 名主管。培训需要书籍和积分，必须按顺序完成各阶段。';

  @override
  String get aSupervisorRunsAHexBetter =>
      '主管能提高地块产量：即使未受培训也可增加 25 %，获得硕士学位后最高可增加 200 %。点击“指派”，系统会派出最优秀的空闲主管。';

  @override
  String get above => '高于： ';

  @override
  String get account => '账户';

  @override
  String get achievements => '成就';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return '成就：$p1 / $p2';
  }

  @override
  String get active => '运行中';

  @override
  String get activityLog => '活动记录';

  @override
  String addsOfValuePerHour(Object p1) {
    return '每小时增加 ꞓ$p1 的价值';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return '1 级时每小时增加 ꞓ$p1 的价值';
  }

  @override
  String get all => '全部';

  @override
  String get allLevels => '所有等级';

  @override
  String get allowLocation => '允许访问位置';

  @override
  String get allowPreciseLocation => '允许访问精确位置';

  @override
  String get alongTheTopTheSatelliteHides =>
      '顶部的卫星图标可显示或隐藏勘探颜色，六边形图标可显示或隐藏地块和园区。右侧可返回当前位置、放大或缩小地图。也可用双指缩放。';

  @override
  String get alreadyHere => '已经在这里';

  @override
  String get alwaysPresent => '始终显示';

  @override
  String anHour(Object p1) {
    return '每小时 ꞓ$p1';
  }

  @override
  String get anotherCompany => '另一家公司';

  @override
  String get appAppearance => '应用外观';

  @override
  String get appleIsLinkedOnAnIphone => 'Apple 已在 iPhone 上绑定。请改用 Google 在此登录。';

  @override
  String get appoint => '指派';

  @override
  String get appointed => '已指派';

  @override
  String get atTheBestPrice => '以最优价格';

  @override
  String get back => '返回';

  @override
  String get backToHexes => '返回地块';

  @override
  String get backgroundColour => '背景颜色';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return '建造前可查看品质、每小时价值、建造价格和 90 天租约。$p1';
  }

  @override
  String get beforeYouPlay => '开始游戏前';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return '最优价格 $p1$p2：$p3 购买 $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery => '纯黑：使用纯黑背景（可节省 OLED 屏幕电量）。';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 本书 · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 本书';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 本书 · $p3 · 地块产量 +$p4 %';
  }

  @override
  String get bottomBar => '底部栏';

  @override
  String boughtQtyName(Object name, Object qty) {
    return '已购买 $qty × $name';
  }

  @override
  String get build => '建造';

  @override
  String get buildAPlant => '建造工厂';

  @override
  String get buildFailed => '建造失败';

  @override
  String get buildHere => '在此建造';

  @override
  String get buildYourFirstHex => '建造你的第一块六边形地块';

  @override
  String get buildingFailedTheHexIsOut => '建造失败：地块超出范围。';

  @override
  String built(Object p1) {
    return '$p1 建造完成！';
  }

  @override
  String get buyOrder => '买单';

  @override
  String get byTappingIAgreeYouAccept => '点击“我同意”即表示你接受使用条款和隐私政策。';

  @override
  String get campus => '园区';

  @override
  String campus2(Object p1) {
    return '园区 $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · 园区等级 $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return '园区 $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return '等级 $lv';
  }

  @override
  String get campusLevels => '园区等级';

  @override
  String get campusMoveStarted24Hours => '园区搬迁已开始：24 小时';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · 园区正在迁往此处';
  }

  @override
  String get campusPlacedWelcomeToOpenres => '园区已建成。欢迎来到 OpenRes！';

  @override
  String get cancel => '取消';

  @override
  String get cancelFullRefund => '取消并全额退款';

  @override
  String get cancelLease => '取消租约？';

  @override
  String get cancelLease2 => '取消租约';

  @override
  String get cancelMove => '取消搬迁';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return '已取消：返还 $p1 本书及 $p2';
  }

  @override
  String get centralStorage => '中央仓库';

  @override
  String get centralStorageIsEmptyBuildHexes => '中央仓库为空。\n在地图上建造地块以生产原材料。';

  @override
  String centralStorageLevel(Object p1) {
    return '中央仓库等级 $p1';
  }

  @override
  String get changeCompanyName => '修改公司名称';

  @override
  String get changeName => '修改名称';

  @override
  String get cheatingNotAllowed => '禁止作弊';

  @override
  String get checkYourInternetConnectionAndTry => '请检查网络连接后重试。';

  @override
  String get choosePlace => '选择地点';

  @override
  String get claim => '领取';

  @override
  String get claimOnceADayTheReward2 =>
      '每天领取一次奖励。第 7、14、30 天奖励提升，每逢第 7 天和第 30 天还有额外奖励。漏领一天不影响连续记录；连续漏领两天则从第 1 天重新开始。';

  @override
  String get claimTheDailyRewardEveryDay =>
      '每天领取奖励以维持连续记录：奖励逐步增加，每逢第 7 天和第 30 天还有额外奖励。漏领一天可以保留记录，漏领两天则重置。下方每天还有 3 个任务，完成后均可获得奖励，其中一个总是较快完成。';

  @override
  String get claimTodaySReward => '领取今日奖励';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      '时钟、电池和通知图标。从屏幕顶部向下滑动即可查看。';

  @override
  String get close => '关闭';

  @override
  String get colorPalette => '调色板';

  @override
  String get colorsMapPanelsFullScreen => '颜色 · 地图面板 · 全屏';

  @override
  String get comeWithin200MOnceA2 =>
      '每周至少一次走到园区 200 m 范围内。每漏访一周，公司总产量下降 10 %（最低为 30 %）。';

  @override
  String get comingSoon => '即将推出！';

  @override
  String get companies => '公司';

  @override
  String get companiesThatBuildWithin30S => '相隔不超过30 s建造的公司可共享同一地块。';

  @override
  String get company => '公司';

  @override
  String get companyName => '公司名称';

  @override
  String get companyNameCampusLevelAndCredits => '公司名称、园区等级与积分';

  @override
  String get companyNameConnectedAccountsDelete => '公司名称 · 已关联账户 · 删除';

  @override
  String get confirm => '确认';

  @override
  String get connected => '已连接';

  @override
  String get connectedAccounts => '已关联的账户';

  @override
  String get connectedTapToUnlink => '已连接。点击解除绑定。';

  @override
  String get copied => '已复制';

  @override
  String get couldNotCancel => '无法取消。请重试。';

  @override
  String get couldNotClaim => '无法领取';

  @override
  String get couldNotClaimTheRewardTry => '领取奖励失败，请重试。';

  @override
  String get couldNotDoThatCheckYour => '操作失败。请检查网络连接后重试。';

  @override
  String get couldNotGetYourLocation => '无法获取您的位置';

  @override
  String get couldNotLoad => '加载失败';

  @override
  String get couldNotLoadThePrices => '无法加载价格';

  @override
  String get couldNotLoadYourPlants => '无法加载你的工厂。';

  @override
  String get couldNotMoveItTryAgain => '移动失败，请重试。';

  @override
  String get couldNotPlaceIt => '放置失败';

  @override
  String get couldNotReachTheServer => '无法连接服务器。';

  @override
  String get couldNotRenew => '续租失败';

  @override
  String get couldNotSell => '出售失败';

  @override
  String get couldNotSendTheReport => '无法提交举报';

  @override
  String get couldNotShipTheGoodsTry => '无法发货，请重试。';

  @override
  String get couldNotSupplyThatTryAgain => '供应失败，请重试。';

  @override
  String get country => '国家';

  @override
  String get create => '创建';

  @override
  String get credits => '积分';

  @override
  String get currentPassword => '当前密码';

  @override
  String dLeft(Object p1) {
    return '剩余 $p1 天';
  }

  @override
  String get dailyReward => '每日奖励';

  @override
  String get darkMatter => '暗物质';

  @override
  String get darker => '更深';

  @override
  String day(Object p1) {
    return '第 $p1 天';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return '第 $p1 天：增加 ꞓ$p2';
  }

  @override
  String get deleteAccount => '删除账户';

  @override
  String deliver(Object p1, Object p2) {
    return '交付 $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return '已交付：$amount';
  }

  @override
  String get deliveryQuests => '配送任务';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return '交付任务在园区等级 $p1 解锁';
  }

  @override
  String get display => '显示';

  @override
  String get dragTheMapUntilTheCrosshair =>
      '拖动地图，让准星对准你周围圆圈内的高品质地点。当地块进入可建范围时，这个按钮会亮起，点击即可。';

  @override
  String get dueNow => '现在到期';

  @override
  String get eachKindCanBeSwitchedOff => '每种类型都可关闭或设置每日上限（也可设为无限）。';

  @override
  String get editMyOrder => '编辑我的订单';

  @override
  String get educationLabel => '教育';

  @override
  String get educationQueue => '教育队列';

  @override
  String get efficiency => '效率';

  @override
  String efficiency2(Object p1) {
    return '效率 +$p1 %';
  }

  @override
  String get empty => '空';

  @override
  String get enableNotifications => '启用通知';

  @override
  String get enterCompanyName => '输入公司名称';

  @override
  String get enterPassword => '输入密码';

  @override
  String errorWith(Object error) {
    return '错误：$error';
  }

  @override
  String get eventTypes => '事件类型';

  @override
  String get everyCampusLevelGives10Supervisors =>
      '园区每升一级可获得 10 名主管。使用书籍送一名主管参加课程：点击“培训”。更高级的教育带来更大加成。主管培训期间仍会按原有等级在地块上工作，培训结束才获得新加成。“指派”总会挑选最优秀的空闲主管，因此要让新培训完成的主管上岗，请先召回再指派。';

  @override
  String get everyoneHasTheHighestEducation => '所有人的教育等级均已达到最高。';

  @override
  String get everyoneQueued => '所有符合培训条件的主管都已进入队列';

  @override
  String get everythingACompanyMakesInAn => '公司一小时内的全部产出（地块与工厂），按市场价格估值。';

  @override
  String get everythingYouLeaseIsHereA =>
      '这里列出了你租用的全部地块。租约为期 90 天：务必按时续租，否则地块会丢失。新地块初期价格较低，到园区等级 10 才达到全价，因此建议尽早多建。\n\n主管可提高地块产量：未受培训时增加 25 %，获得硕士学位后最高增加 200 %。点击甜菜地块即可指派一名主管。';

  @override
  String get findAPictureOrAuthor => '查找图片或作者';

  @override
  String get findAnItem => '查找物品';

  @override
  String get findTheBestSpot => '找到最佳地点';

  @override
  String get findingYou => '正在定位';

  @override
  String get finishedANewQuestComesTomorrow => '已完成。新任务明天出现。';

  @override
  String get firstChangeFreeThenCredits => '首次修改免费，之后需要点数';

  @override
  String get firstNameChangeFree => '首次更名免费。';

  @override
  String get frameRateGps => '帧率 · GPS';

  @override
  String get freePlace => '空位';

  @override
  String get freeStartATrainingOnThe => '空闲：前往园区页面开始培训';

  @override
  String get full => '已满';

  @override
  String get fullGame => '完整版';

  @override
  String fullGameBenefit(Object free, Object full) {
    return '最多可拥有 $full 个地块（而不是 $free 个），并可将园区从 5 级升到 50 级。';
  }

  @override
  String fullGameBuy(Object price) {
    return '以 $price 解锁';
  }

  @override
  String get fullGameFreeCode =>
      '现在无法付款？请写信至 support@vrabac.eu，我们会给你一个免费的商店兑换码。';

  @override
  String get fullGamePending => '付款尚未完成。完成后游戏会立即解锁。';

  @override
  String get fullGameRestore => '恢复购买';

  @override
  String get fullGameSupport => '游戏的开发和维护需要费用。支持游戏并解锁完整版：这一次购买让我们得以继续运行。谢谢！';

  @override
  String get fullGameThanks => '你已拥有完整版。感谢支持 OpenRes！';

  @override
  String get fullGameUnavailable => '商店暂时不可用，请稍后再试。';

  @override
  String get fullScreen => '全屏';

  @override
  String get game => '游戏';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      '商品从中央仓库取出。符合某项需求的商品可按其价值填充需求进度条；放不下的商品仍保留在仓库。';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning => '检测到 GPS 模拟器或位置伪装工具。\n\n关闭后即可重新进入游戏。';

  @override
  String get gpsRefreshInterval => 'GPS 刷新间隔';

  @override
  String get grossProfitH => '毛利润 / h';

  @override
  String get hexesLeased => '租赁的地块';

  @override
  String hLeft(Object p1) {
    return '剩余 $p1 小时';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 小时 $p2 分钟';
  }

  @override
  String get heatmap => '热力图';

  @override
  String get hereYouBuyWhatYouNeed =>
      '在这里购买所需商品并出售产出。购买免税；卖方需要缴纳 5 至 25 % 的销售税，生产者越少的商品税率越低。你还可以挂出买单，让其他公司向你出售商品。\n\n主管需要通过书籍学习。点击“书籍”购买一些。';

  @override
  String get hexNotFound => '未找到地块';

  @override
  String get hexes => '六边形地块';

  @override
  String get hexesAndCampuses => '地块与园区';

  @override
  String get hexesOnThisSpot => '此位置的地块';

  @override
  String get hidden => '已隐藏';

  @override
  String get hiddenYourCreditsShowInThe => '已隐藏：积分显示在地图按钮中央';

  @override
  String get hideBalance => '隐藏余额';

  @override
  String get hideNavigationBar => '隐藏导航栏';

  @override
  String get hideStatusBar => '隐藏状态栏';

  @override
  String get hold5SToDelete => '长按5 s删除';

  @override
  String get holdToSelect => '长按选择';

  @override
  String get howOftenThePhoneReadsYour =>
      '手机读取位置的频率（综合 GPS、Wi-Fi、基站及运动传感器，与 Google Maps 类似）。1 s 最精确但最耗电；更长的间隔可省电，位置标记仍会在两次读取间平滑移动。应用在后台时完全不使用 GPS。为获得最佳精度，请开启 Google 位置精确度和 Wi-Fi 扫描。';

  @override
  String get howSeeThroughThePanelsOver =>
      '地图上方各面板的透明度（勘探按钮、资源选择器、顶部栏）。设为 100 % 时，面板外观与底部导航栏完全一致。';

  @override
  String get howSupervisorsWork => '主管如何工作';

  @override
  String get iAgree => '我同意';

  @override
  String get iconSymbolColour => '图标与符号颜色';

  @override
  String get iconsButtonsSlidersAndHighlights => '图标、按钮、滑块和高亮效果。';

  @override
  String get idle => '空闲';

  @override
  String get imageCredits => '图片署名';

  @override
  String inH(Object p1) {
    return '$p1 小时后';
  }

  @override
  String get inResearch => '研究中';

  @override
  String get inTheAppSSettingsOpen =>
      '在应用设置中打开“权限 › 位置”，选择“仅在使用应用时允许”，并启用“使用精确位置”。';

  @override
  String get inTraining => '培训中';

  @override
  String inTraining2(Object p1) {
    return '培训中 · $p1';
  }

  @override
  String get interface => '界面';

  @override
  String get intlWaters => '国际水域';

  @override
  String get isItWorthIt => '值得吗？';

  @override
  String itemOfAnotherCompany(Object item) {
    return '其他公司的 $item';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · 其他公司的 $op';
  }

  @override
  String get keepIt => '保留';

  @override
  String get kwhMakingH => '每小时发电 kWh';

  @override
  String get kwhUsingH => '每小时耗电 kWh';

  @override
  String get language => '语言';

  @override
  String get languageDevice => '设备语言';

  @override
  String get later => '稍后';

  @override
  String get laterWithABiggerCampus => '稍后，等园区规模更大时';

  @override
  String leaseExpiresIn(Object p1) {
    return '租约将在以下时间后到期：$p1';
  }

  @override
  String get leaseNinetyRenew => '90 天租约，续租';

  @override
  String level(Object p1) {
    return '等级 $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return '等级 $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return '等级 $level';
  }

  @override
  String get lighter => '更浅';

  @override
  String get linkAppleAccount => '在 iPhone 上绑定 Apple 账户';

  @override
  String get linkCopied => '链接已复制';

  @override
  String get linkGoogleAccount => '绑定 Google 账户';

  @override
  String get linkedYouCanSignInWith => '关联成功：现在可以用此账户登录。';

  @override
  String get linkingDidNotWorkPleaseTry => '绑定失败，请重试。';

  @override
  String get location => '位置';

  @override
  String get logABuyer => '一位买家';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return '以 $cost 购买了 $qty $name';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return '从 $seller 以 $cost 购买了 $qty $name';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return '以 $cost 建造了$name地块（品质 $quality）';
  }

  @override
  String get logCampusMove => '已开始搬迁园区';

  @override
  String get logCampusMoveCancelled => '已取消园区搬迁';

  @override
  String get logCampusMoved => '园区已搬迁';

  @override
  String get logCampusPlaced => '园区已放置';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return '以 $cost 将园区升级至 $level 级';
  }

  @override
  String get logCampusVisit => '已访问园区';

  @override
  String logDailyReward(Object credits, Object day) {
    return '每日奖励，第 $day 天：$credits';
  }

  @override
  String logDarkMatter(Object level) {
    return '暗物质研究等级 $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return '一名主管开始了$step培训（花费 $cost，$books 本书）';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return '放弃了$name地块（返还 $refund）';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return '放弃了 $n 个地块（返还 $refund）';
  }

  @override
  String get logIn => '登录';

  @override
  String get logOut => '退出登录';

  @override
  String logPlantFirst(Object cost, Object name) {
    return '以 $cost 建造了$name';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '以 $cost 将$name升级至 $level 级';
  }

  @override
  String logRename(Object name) {
    return '公司已更名为 $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return '以 $cost 续租了$name地块';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '以 $cost 续租了 $n 个地块';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return '以 $credits 出售了 $qty$unit $name';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return '向 $buyer 出售了 $qty $name，获得 $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return '以 $cost 将中央仓库升级至 $level 级';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return '政府勘探，$radius m，费用 $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return '以 $cost 将地块改为$name（品质 $quality）';
  }

  @override
  String get logToday => '今天';

  @override
  String get logYesterday => '昨天';

  @override
  String get look => '外观';

  @override
  String lv(Object p1) {
    return '等级 $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      '在工厂生产商品或从市场购买，然后从中央仓库交付。交付奖励比商品价值高 10 至 50 %。完成任务后的第二天会出现新任务。';

  @override
  String get makesHour => '每小时产量';

  @override
  String get mapBehindTheStatusBar => '状态栏后方显示地图';

  @override
  String get mapPanels => '地图面板';

  @override
  String get market => '市场';

  @override
  String get marketAboveAsk => '高于系统 ASK 价格。';

  @override
  String marketAuthorization(Object amount) {
    return '预留金额：$amount';
  }

  @override
  String get marketAuthorizationLabel => '预留金额：';

  @override
  String get marketBackToMarket => '返回市场';

  @override
  String get marketBelowBid => '低于系统 BID 价格。';

  @override
  String get marketBuyFromSystem => '从系统购买';

  @override
  String get marketBuyOrderPlaced => '已提交买单';

  @override
  String get marketBuyOrderUpdated => '已更新买单';

  @override
  String get marketBuyOrders => '买单';

  @override
  String get marketEditBuyOrder => '编辑买单';

  @override
  String get marketEscrowNote =>
      '预留金额会像托管资金一样用于履行市场订单。未成交数量在取消订单或2天后退款。修改价格会使订单排在同价位的旧订单之后。';

  @override
  String get marketNoBuyOrders => '暂无玩家买单。';

  @override
  String get marketNoneInStorage => '仓库中没有';

  @override
  String get marketNoneToSell => '你没有可出售的物品。';

  @override
  String get marketNotEnoughCreditsOrRoom => '点数不足或中央仓库空间不足。';

  @override
  String get marketNothingToSell => '无可出售物品';

  @override
  String get marketOrderCancelled => '订单已取消，点数已退还';

  @override
  String get marketOrderFailed => '订单未成功，请重试。';

  @override
  String get marketPlaceBuyOrder => '提交买单';

  @override
  String get marketPlayerPays => '玩家支付';

  @override
  String get marketPricePerUnit => '单价';

  @override
  String marketQuantity(Object qty) {
    return '数量：$qty';
  }

  @override
  String get marketSalesTax => '销售税';

  @override
  String marketSellUpTo(Object amount) {
    return '出售 · 最多$amount';
  }

  @override
  String get marketSellingFills => '出售时先匹配最优买单，再卖给系统。卖方支付销售税，买入免税。同价位下旧订单优先成交。';

  @override
  String get marketSortAtoZ => '从A到Z';

  @override
  String get marketSortLowestTax => '税率最低';

  @override
  String get marketSortYouOwn => '已拥有';

  @override
  String get marketSystemPays => '系统支付';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return '卖家需支付$minPct到$maxPct %的销售税。生产该物品的公司越少，税率越低。买入免税。';
  }

  @override
  String get marketTaxShort => '税';

  @override
  String get marketTheSystem => '系统';

  @override
  String get marketTutBuyBody => '系统始终按此价格出售，且购买免税。点击这里购买第一门课程所需的10本书。';

  @override
  String marketYouHave(Object amount) {
    return '你拥有$amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return '已拥有$owned · 剩余容量$space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return '你的买单：$qty，价格$price';
  }

  @override
  String get marketYourBuyOrders => '你的买单';

  @override
  String get masterOnOffForAllGame => '所有游戏提醒的总开关';

  @override
  String maximumHelper(Object max) {
    return '最大值：$max';
  }

  @override
  String memberSince(Object p1) {
    return '加入时间：$p1';
  }

  @override
  String minLeft(Object p1) {
    return '剩余 $p1 分钟';
  }

  @override
  String get more => '更多';

  @override
  String get moreOverflow => '更多 / 溢出';

  @override
  String moreWaiting(Object p1) {
    return '还有 $p1 名等待中';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '通过 $p2 再提高 $p1 %';
  }

  @override
  String get mostEverMade => '历史最高产量';

  @override
  String get moveHere => '移动到此处';

  @override
  String get moveYourCampus => '搬迁园区';

  @override
  String get moveYourCampusHere => '要把园区搬到这里吗？';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return '将在 $p1 后搬迁完成。工厂在此之前暂停。';
  }

  @override
  String get myCountry => '我的国家/地区';

  @override
  String get myLocation => '我的位置';

  @override
  String get nameMustBe20CharactersOr => '名称不得超过20个字符';

  @override
  String get nameYourCompany => '为公司命名';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return '需要 $p1 本书，你有 $p2 本';
  }

  @override
  String needsCredits(Object amount) {
    return '需要 $amount';
  }

  @override
  String get netProfitH => '净利润 / h';

  @override
  String get newCompanyName => '新公司名称';

  @override
  String get next => '下一步';

  @override
  String nextBonusOnDay(Object p1) {
    return '下次奖励在第 $p1 天';
  }

  @override
  String get nextLevel => '下一级';

  @override
  String noAtThisSpot(Object p1) {
    return '此处没有 $p1。';
  }

  @override
  String get noCampusYet => '尚未建立园区';

  @override
  String get noFpsLimit => '不限制 FPS';

  @override
  String get noHexesLeftHere => '此处已无空闲地块。';

  @override
  String get noHexesYetSurveyOnThe => '你还没有地块。先在地图上勘探，再到颜色较热的区域建造。';

  @override
  String get noLocationYet => '尚无位置';

  @override
  String get noOneHasMadeAnyYet => '还没有人生产过。成为第一个吧。';

  @override
  String get noPriceData => '暂无价格数据';

  @override
  String get noQuestsRightNow => '当前没有任务';

  @override
  String get noSupervisor => '无主管';

  @override
  String get noTabsPinnedAllAppearIn => '未固定任何标签：均可在“更多”中找到';

  @override
  String get notAvailable => '不适用';

  @override
  String get notEnoughCredits => '积分不足';

  @override
  String get notEnoughCreditsYet => '点数仍不足';

  @override
  String get notEnoughYet => '仍然不足';

  @override
  String get notForSaleForDarkMatter => '不可出售：用于暗物质研究';

  @override
  String get notNow => '现在不要';

  @override
  String get nothingFound => '未找到任何内容';

  @override
  String get nothingYet => '暂无内容';

  @override
  String get notifications => '通知';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return '现在 +$p1 % · 拥有 $p2 / $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '已完成 $p1 / $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '仓库内有 $p1 / $p2 · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 / $p2 颗星';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 / $p2 单位（$p3 %）';
  }

  @override
  String get onceAMonthLikePlacingA => '每月一次，和放置地块一样：必须在你周围 100 m 内。耗时 24 小时。';

  @override
  String get oneLevel => '1 级';

  @override
  String get onePlaceInClass => '增加一个培训名额';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      '一次只能培训一名主管，其余人在队列中等待；园区升级会增加队列名额。拖动等待中的主管可调整顺序，取消等待中的培训可全额退款。点击这里查看你的队列。';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      '一次培训一名主管，其他人等待；园区等级越高，队列名额越多。拖动可调整顺序，取消等待中的培训可全额退款。已经开始的培训无法取消。';

  @override
  String get onlyLettersAllowed => '仅允许字母、数字、空格及 . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => '不透明度';

  @override
  String get opacityPalette => '不透明度 · 调色板';

  @override
  String get openAppSettings => '打开应用设置';

  @override
  String get openLocationSettings => '打开位置设置';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes 在真实地图上进行，因此只在应用打开时使用位置信息：用于显示周边地图，并在勘探、建造或访问园区时核对距离。\n\n仅在执行这些操作时，位置才会发送到游戏服务器。位置数据绝不会用于广告或出售，应用关闭后也不会收集。其他玩家只能看到你放置的地块和园区，看不到你的实时位置。\n\n详情请见“更多 › 隐私政策”。';

  @override
  String get openresIsPlayedOnTheReal => 'OpenRes 在真实地图上进行，因此必须开启手机定位。';

  @override
  String get openresIsPlayedOnTheReal2 => 'OpenRes 在真实地图上进行，应用打开期间需要你的精确位置。';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes 需要你的精确位置：地块和勘探取决于你实际所处的位置。大致位置可能偏差数公里。';

  @override
  String opensAtCampusLevel(Object p1) {
    return '在园区等级 $p1 开放';
  }

  @override
  String get openstreetmapContributors => '© OpenStreetMap 贡献者';

  @override
  String get other => '其他';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '效率总加成 +$p2 %，当前 +$p1 %';
  }

  @override
  String get overall => '总体';

  @override
  String get password => '密码';

  @override
  String get perDay => '每天： ';

  @override
  String perUnit(String p1, String p2) {
    return '每单位 $p1$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '每单位 $p1，含 $p2% 税';
  }

  @override
  String get performance => '性能';

  @override
  String get pinToBar => '固定到栏位';

  @override
  String get pinnedTabsDragToReorder => '固定标签（拖动排序）';

  @override
  String get placeHere => '放置在此处';

  @override
  String get placeIt => '放置';

  @override
  String get placeOrder => '提交订单';

  @override
  String get placeYourCampus => '放置你的园区';

  @override
  String get placeYourCampusHere => '在这里建造园区？';

  @override
  String get placeYourCampusOnTheMap => '先在地图上放置园区：工厂建在园区内部。';

  @override
  String get plants => '工厂';

  @override
  String get plantsSitInsideYourCampusAnd =>
      '工厂建在园区内，可将原材料加工成更有价值的商品，例如把木材加工成板材，再制成家具。它们需要仓库里的原料与电力，因此请使用太阳能场、风电场或发电厂供电。';

  @override
  String get playGamesFailed => 'Play Games 登录失败。请改用 Google 登录。';

  @override
  String get player => '玩家';

  @override
  String get playersPaidDailyAverageDashed => '付费玩家（每日平均，虚线）';

  @override
  String get pleaseTryAgain => '请重试。';

  @override
  String get powerSupply => '电力供应';

  @override
  String get powerSupplyInfo =>
      '百分比显示你正在运行的工厂所需电力中当前产出的比例：0 % 没有电力，100 % 刚好够用，超过 100 % 多于所需。50 % 以下红色，75 % 以下橙色，以上绿色。';

  @override
  String get priceHistory => '价格历史';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get production => '生产';

  @override
  String get productionLabel => '生产';

  @override
  String get profileSettingsOverflow => '个人资料、设置和更多选项';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 / $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => '购买完整版';

  @override
  String get putTantalum180mIntoResearchEvery =>
      '将 钽-180m 投入研究：每升一级，公司的全部产量永久提高1 %。';

  @override
  String get quality => '品质';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · 品质 $p2 %';
  }

  @override
  String get qualityIsLow => '品质较低。查看勘探结果：颜色越热越好。';

  @override
  String qualityLease(Object lease, Object quality) {
    return '品质 $quality % · $lease';
  }

  @override
  String get quantity => '数量';

  @override
  String get questsAreExtraEachOnePays2 =>
      '任务属于额外活动：完成即可获得奖励，其中总有一个可以快速完成。任务在午夜（UTC）结束，每天都有新任务。任务不会影响连续签到记录。';

  @override
  String get queue => '队列：';

  @override
  String radiusM(Object p1) {
    return '半径：$p1 m';
  }

  @override
  String get rank => '排名';

  @override
  String get rankedByCampusLevel => '按园区等级排名。';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return '园区达到等级 $p1 后可查看后续内容';
  }

  @override
  String get recall => '召回';

  @override
  String get removeFromBar => '从栏位移除';

  @override
  String get removeThisCompanyAndAllIts => '删除这家公司及其全部数据';

  @override
  String renew(Object p1) {
    return '续租 $p1';
  }

  @override
  String renew2(Object p1) {
    return '支付 ꞓ$p1 续租';
  }

  @override
  String renew3(Object p1) {
    return '续租：$p1';
  }

  @override
  String renewAll(Object p1) {
    return '全部续租 $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return '全部续租：地块建成或上次续租满一天后才能再次续租（还需 $p1 h）。';
  }

  @override
  String renewableInH(Object p1) {
    return '$p1 小时后可续租';
  }

  @override
  String get renewingSetsItBackTo902 =>
      '续租后重新获得 90 天期限。价格随已使用天数增加，第 30 天起达到最高：临近到期续租能以同样价格获得更多天数。';

  @override
  String get report => '举报';

  @override
  String get reportThisCompany => '举报这家公司';

  @override
  String get research => '研究';

  @override
  String get resetToDefault => '恢复默认设置';

  @override
  String get resetToDefault2 => '恢复默认设置';

  @override
  String get resources => '资源';

  @override
  String get resourcesLabel => '资源';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get retry => '重试';

  @override
  String rewardAmount(Object amount) {
    return '奖励：$amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return '总容量为 $p1 单位。电力按 kWh 计算。';
  }

  @override
  String get salesTax => '销售税';

  @override
  String get save => '保存';

  @override
  String get score => '分数';

  @override
  String get scoreYourCompanyValueCreditsStorage => '分数：公司总价值（积分、仓库和全部建筑）。';

  @override
  String get seeTheFirstStepsAgain => '重新查看入门步骤';

  @override
  String get seeThroughTabBarOnThe => '地图上的透明标签栏';

  @override
  String get sell => '出售';

  @override
  String sellItem(Object item) {
    return '出售 $item';
  }

  @override
  String get settings => '设置';

  @override
  String get ship => '发货';

  @override
  String get showOlder => '显示更早内容';

  @override
  String get signInWithGoogle => '使用 Google 登录';

  @override
  String get signInWithPlayGames => '使用 Play Games 登录';

  @override
  String get signInWithYourGoogleAccount =>
      '使用 Google 账户登录即可游玩。第一次来？下一步选择公司名称。';

  @override
  String get skipTutorial => '跳过教程';

  @override
  String get slideToInvest => '滑动以投资';

  @override
  String get slideToSurveyTheLandAround =>
      '滑动以勘探准星周围的土地。地图会显示颜色：颜色越暖，甜菜品质越高。拖动地图查看其他区域。';

  @override
  String get slideToUpgrade => '滑动以升级';

  @override
  String soldFor(Object p1, Object p2) {
    return '已以 ꞓ$p1$p2 出售';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return '已出售 $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo => '出现问题。点击重新加载。';

  @override
  String get sortLease => '租约';

  @override
  String get sortOutput => '产量';

  @override
  String get sortQuality => '品质';

  @override
  String get staffSupplies => '员工用品';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return '得到良好照顾的员工会提高总产量：每满足一项需求就增加 $p1 %。满格进度条可维持 $p2 天，保持至少半满时整个加成仍有效。园区升级会解锁新的需求。';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name 达到等级 $level';
  }

  @override
  String get standby => '待机';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 仍保留在仓库中';
  }

  @override
  String get storage => '仓储';

  @override
  String get storageIsFullHexesAndPlants => '仓库已满：地块和工厂将停止存入产品';

  @override
  String get strong => '强';

  @override
  String get subtle => '柔和';

  @override
  String get sugarBeet => '甜菜';

  @override
  String get supervisor => '主管';

  @override
  String supervisor2(Object p1, Object p2) {
    return '主管：$p1（+$p2 %）';
  }

  @override
  String get supervisors => '主管';

  @override
  String supervisorsAppointed(Object p1) {
    return '主管 / 已指派 $p1 名';
  }

  @override
  String supplied(Object p1, Object p2) {
    return '已供应 $p1 $p2';
  }

  @override
  String get supplies => '补给';

  @override
  String get supply => '供应';

  @override
  String supplyQty(Object qty) {
    return '供应 $qty';
  }

  @override
  String get surveyFailed => '勘探失败';

  @override
  String get surveyHeatmap => '勘探热力图';

  @override
  String get surveyHere => '在此勘探';

  @override
  String get surveySettings => '勘探设置';

  @override
  String surveyTax(Object p1) {
    return '勘探税：ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      '勘探由政府执行。政府根据公司发展程度，允许更大范围的勘探；有趣的是，判断标准竟然是你的园区等级。';

  @override
  String get switchProduct => '切换产品';

  @override
  String get switchProductCostsOneLeaseRenewal => '切换产品（消耗一次续租费用）';

  @override
  String get switchedOffSwitchItOnTo => '已关闭。开启后才能工作。';

  @override
  String get system => '系统';

  @override
  String get systemBuysAtBid => '系统按（BID）价格收购';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return '系统价格 $p1$p2（没有更高买单）';
  }

  @override
  String get systemSellsAtAsk => '系统以（ASK）价格出售';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd => '3–25个字母、数字、空格及 . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => '继续';

  @override
  String get tRequired => '必填';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => '园区';

  @override
  String get tabCompany => '公司';

  @override
  String get tabCountries => '国家';

  @override
  String get tabHexes => '六边形地块';

  @override
  String get tabLeaderboard => '排行榜';

  @override
  String get tabMap => '地图';

  @override
  String get tabMarket => '市场';

  @override
  String get tabProduction => '生产';

  @override
  String get tabRewards => '奖励';

  @override
  String get tabStorage => '仓库';

  @override
  String get tabTantalum => '钽';

  @override
  String get tantalum => '钽';

  @override
  String get tantalum180m => '钽-180m';

  @override
  String get tantalumRank => '钽排名';

  @override
  String get tapTheTopBarToOpen => '点击顶部栏打开公司页面';

  @override
  String get termsOfUse => '使用条款';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => '文字颜色';

  @override
  String get thankYouAModeratorWillLook => '谢谢。管理员将进行审核。';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      '园区图片和小图标是专门为本游戏绘制的。其他图片是依照下列许可使用的照片（已裁剪和调整尺寸）。点击图片可复制来源链接。';

  @override
  String get theEducationQueue => '培训队列';

  @override
  String get theGesturePillOrTheBack => '手势提示条或返回/主页按钮。从屏幕底部向上滑动即可使用。';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return '地块被移除，位置重新开放。你将返还剩余租约价值的 30 %：$p1。';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return '地块距离 $p1 m：请在 100 m 内建造。';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return '地块被释放，任何人都可以在那里建造。你将收到 ꞓ$p1 退款（剩余租约价值的 30 %）。';
  }

  @override
  String get theLast7DaysTapA => '最近7天。点击地点可在地图上查看。';

  @override
  String get theMapButtons => '地图按钮';

  @override
  String get theMapShowsUnderTheBottom => '地图延伸到下方标签栏背后；其他页面使用各自的背景';

  @override
  String get theMoreTabHoldsEveryOther =>
      '“更多”标签包含其他全部页面及“设置”。你可在设置中将常用标签固定到底部栏。随时可通过 更多 › 设置 › 游戏 › 教程 再次查看本教程。';

  @override
  String get theOneCompanyThatMadeThe => '产量最高的公司。钽排行榜根据各公司投入研究的数量排名。';

  @override
  String get theOverallScoresOfEveryCompany => '一个国家内所有公司的总分之和。';

  @override
  String get theQueueIsFullWaitFor => '队列已满：请等待空位';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      '已知最稀有的天然同位素：从未有人观察到它衰变。你的同位素实验室利用钽和超级计算机制造它。它无法出售，只能生产并投入园区内的暗物质研究。每一级研究永久提高公司所有产量 1 %。当全部 500 名主管都取得硕士学位时解锁研究（园区等级 50）。';

  @override
  String get theRealWorldIsYourMap =>
      '现实世界就是你的地图。你经营一家公司：寻找优质土地、租用地块并出售产出。\n\n随时可在 更多 › 设置 › 游戏 › 教程 中再次查看本教程。';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 然后滑动开始建造。';
  }

  @override
  String get thisBuildHasNoThirdParty => '此版本不包含第三方图片。';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return '此次更改花费 ꞓ$p1（你拥有 ꞓ$p2）。此后每次更改都要多花 ꞓ$p3。';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      '这是你的地块生产的资源。初期是甜菜：几乎到处都长得好，每家公司都用得上。以后可以在这里选择其他资源，并在旁边切换其他类别。';

  @override
  String get thisNeedsPreciseLocation => '此操作需要精确位置';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return '达成要求：ꞓ$p1$p2，中央仓库等级 $p3';
  }

  @override
  String get todaySRewardIsYoursCome => '今天的奖励已领取。明天再来。';

  @override
  String get todayYouGet => '今天获得';

  @override
  String get tooFar => '太远了';

  @override
  String get topBar => '顶部栏';

  @override
  String topUpdates(Object top) {
    return '前 $top 名 · 每 5 分钟更新';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return '前 $p1 名 · 每 5 分钟更新';
  }

  @override
  String get train => '培训';

  @override
  String get trainASupervisor => '培训主管';

  @override
  String trainingFor(Object p1) {
    return '培训至 $p1';
  }

  @override
  String get trainingSlot => '培训名额：';

  @override
  String get tryAgain => '重试';

  @override
  String get turnOnLocation => '开启定位';

  @override
  String get turnOnPreciseLocation => '开启精确定位';

  @override
  String get tutorial => '教程';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => '无限制';

  @override
  String get unlink => '解除绑定';

  @override
  String unlink2(Object p1) {
    return '解除 $p1 的绑定？';
  }

  @override
  String unlinked(Object p1) {
    return '已解除 $p1 的绑定。';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return '在园区等级 $p1 解锁';
  }

  @override
  String get unlockFullGame => '解锁完整版';

  @override
  String get unlocks => '解锁';

  @override
  String unlocksAtCampus(Object p1) {
    return '在园区 $p1 解锁';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return '满足全部需求时最多增加 $p1 %';
  }

  @override
  String get update => '更新';

  @override
  String get updatedTerms => '更新后的条款';

  @override
  String get updatesTheCurrentHeatmapImmediately => '立即更新当前热力图。';

  @override
  String get upgradeFailed => '升级失败';

  @override
  String upgradeToLevel(Object level) {
    return '升级到等级 $level';
  }

  @override
  String get usePreciseLocation => '使用精确位置';

  @override
  String get outputH => '产量 / h';

  @override
  String get valueH => '价值 / h';

  @override
  String valuePerHourWithout(Object value) {
    return '每小时价值：$value（无主管）';
  }

  @override
  String get view => '查看';

  @override
  String get visit => '访问';

  @override
  String get visitDone => '访问完成：公司本周将以满效率运行';

  @override
  String get visitToGetBackTo100 => '前往访问以恢复至100 %';

  @override
  String get waiting => '等待中';

  @override
  String waitingForInCentralStorage(Object p1) {
    return '等待中央仓库中的 $p1。';
  }

  @override
  String get waitingForLocation => '正在等待您的位置…';

  @override
  String waitingReadyIn(Object p1) {
    return '等待中 · $p1 后准备好';
  }

  @override
  String get warning => '警告';

  @override
  String get weeklyVisit => '每周访问';

  @override
  String get welcomeBackTheDeletionOfYour => '欢迎回来！你的公司删除操作已取消。';

  @override
  String welcomeName(Object name) {
    return '欢迎，$name！';
  }

  @override
  String get welcomeToOpenres => '欢迎来到 OpenRes';

  @override
  String get whatTheGameTellsYouAbout => '游戏通知内容';

  @override
  String get whenTheStatusBarShowsThe => '显示状态栏时，地图会显示在它后面，而不是显示一条纯色区域。';

  @override
  String get whyAreYouReportingItA => '为什么举报这家公司？管理员会审核，且不会向该公司透露举报者身份。';

  @override
  String get workingItTakesItsInputsFrom => '运行中：从中央仓库取出原材料，并把产出的商品存回仓库。';

  @override
  String worth(Object p1) {
    return '价值 $p1';
  }

  @override
  String get you => '你';

  @override
  String get youAreUsingMoreElectricityThan => '你的耗电量超过了发电量';

  @override
  String get youCanLinkItAgainLater => '稍后可以重新绑定。公司必须保留另一种登录方式。';

  @override
  String youCanMoveAgainOn(Object p1) {
    return '你可以在 $p1 再次搬迁。';
  }

  @override
  String get youGotToday => '今日已获得';

  @override
  String get youHave => '你拥有';

  @override
  String youHave2(Object p1, Object p2) {
    return '你拥有 $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor => '你没有符合本次培训要求的主管';

  @override
  String get youMissedYesterdayYourStreakIs => '昨天虽然错过了，但连续签到仍有效。今天领取奖励即可保留。';

  @override
  String get youWillPay => '你将支付：';

  @override
  String get youWillReceive => '你将收到：';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return '园区允许的最大距离为 $p1 m：园区每升一级增加 100 m（园区 50 级为 5 km）。';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      '园区共有 50 级。每级升级都需要积分和仓库材料，并解锁新资源和工厂。每周至少一次进入 200 m 范围内访问园区：每漏访一周产量下降 10 %，最低保留 30 %。';

  @override
  String get yourCampusHighest => '你的园区已达到最高等级';

  @override
  String get yourCampusIsYourCompanyS2 =>
      '园区是公司的总部：由 7 个地块组成，从帐篷营地发展成企业园区。打开地图，在距离你 100 m 内像放置地块一样建造。';

  @override
  String get yourCampusIsYourHomeOn =>
      '园区是你在地图上的基地。移动地图，使准星停在你周围圆圈内想要的位置，然后滑动这里放置。';

  @override
  String get yourCampusMovesToThese72 =>
      '园区将迁往这 7 个地块。搬迁需要 24 小时。期间工厂暂停，地块继续生产；完成前随时可以取消。完成 30 天后才能再次搬迁。';

  @override
  String get yourCampusTakesThese7Hexes => '园区占用这 7 个地块。每月可搬迁一次。';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return '你的公司及全部数据（园区、地块、工厂、仓库）将在 $p1 天后删除。在此期间登录可取消删除。公司名称之后会重新开放注册。';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      '你的公司及全部数据（园区、地块、工厂、仓库）将立即删除。此操作无法撤销。公司名称之后会重新开放注册。';

  @override
  String get yourCompanyCardWithItsStats => '你的公司资料卡及统计信息';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return '你的公司已定于 $p1 删除。重新登录可取消删除。';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return '你的公司现已更名为 $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return '你的公司将在 $p1 删除。请在此前登录以取消删除。';
  }

  @override
  String get yourCreditsAreNotShownOn => '你的点数不会显示在顶部栏或地图上';

  @override
  String get yourHexesFillCentralStorageAround =>
      '你的地块会全天候向中央仓库输送资源。点击甜菜并出售一些。所有物品共用一个仓库容量，仓库满时生产停止，所以随着发展请及时升级。';

  @override
  String get yourLocation => '你的位置';

  @override
  String get yourPassword => '你的密码';

  @override
  String get yourPlants => '你的工厂';

  @override
  String get yours => '你的';

  @override
  String get zoomIn => '放大';

  @override
  String get zoomOut => '缩小';

  @override
  String nextVisitWithin(String duration) {
    return '下次访问需在 $duration 内完成';
  }

  @override
  String requiredAmount(String amount) {
    return '需要 $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name：成就';
  }

  @override
  String levelsCount(String count) {
    return '$count 个等级';
  }

  @override
  String get age => '年龄';

  @override
  String daysShort(String n) {
    return '$n 天';
  }

  @override
  String get overallRank => '总排名';

  @override
  String get hexesRank => '地块排名';

  @override
  String qualityShort(String q) {
    return '品 $q%';
  }

  @override
  String get newUpdateAvailable => '有新更新可用';

  @override
  String fastestRefreshRate(String hz) {
    return '以屏幕最高刷新率运行$hz。画面更流畅，但耗电更多。';
  }

  @override
  String newVersionReady(String app) {
    return 'Google Play 上已有新版 $app。立即更新，获取最新修复与功能。';
  }

  @override
  String get best => '最佳';

  @override
  String get thirtyDayBonus => '30 天奖励';

  @override
  String unlocksAtCampusLevel(String level) {
    return '在园区等级 $level 解锁';
  }

  @override
  String get sevenDayBonus => '7 天奖励';

  @override
  String get notifOrderFilled => '买单已成交';

  @override
  String get notifEducationDone => '培训完成';

  @override
  String get notifLeasesEnding => '租约将在 3 天内到期';

  @override
  String get notifCampusMoved => '园区已搬迁';

  @override
  String get notifStorageFilling => '中央仓库即将装满';

  @override
  String get notifStorageFull => '中央仓库已满';

  @override
  String get bestPriceOnly => '仅限最优价格';

  @override
  String upToPercentLess(Object pct) {
    return '最多减少 $pct %';
  }

  @override
  String get googleNotSetUpVersion => '当前应用版本尚未配置 Google 登录（错误 10）。';

  @override
  String get noConnectionGoogle => '无法连接 Google。请检查网络后重试。';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google 登录失败（$code），请重试。';
  }

  @override
  String get appleSignInFailed => '通过 Apple 登录失败。请重试。';

  @override
  String get signInFailed => '登录失败';

  @override
  String get couldNotReachServer => '无法连接服务器，请检查网络连接。';

  @override
  String serverError(String code) {
    return '服务器错误（$code）';
  }

  @override
  String get couldNotDoThat => '操作失败，请重试。';

  @override
  String get downToSystemPrice => '降至系统价格';

  @override
  String get reportReasonInsults => '侮辱、仇恨言论、脏话、嘲笑他人、色情用语或宣传言论';

  @override
  String get gameAlerts => '游戏提醒';

  @override
  String get solarFarm => '太阳能发电场';

  @override
  String get windFarm => '风力发电场';

  @override
  String get reasonOffensiveName => '冒犯性的公司名称';

  @override
  String get reasonCheating => '作弊';

  @override
  String get reasonCheatingDetail => '伪造位置、机器人或经营多家公司';

  @override
  String get reasonSomethingElse => '其他';

  @override
  String get reasonSomethingElseDetail => '需要管理员检查的其他问题';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已续租 $countString 份：每份 90 天',
      one: '已续租 1 份：每份 90 天',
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
      other: '取消 $countString 份租约',
      one: '取消 1 份租约',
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
      other: '已取消 $countString 份租约：返还 $refund',
      one: '已取消 1 份租约：返还 $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => '未知作者';

  @override
  String get gpsPrivacyText =>
      'OpenRes 在真实地图上进行，因此只在应用打开时使用位置信息：用于显示周边地图，并在勘探、建造或访问园区时核对距离。\n\n仅在执行这些操作时，位置才会发送到游戏服务器。位置数据绝不会用于广告或出售，应用关闭后也不会收集。其他玩家只能看到你放置的地块和园区，看不到你的实时位置。\n\n详情请见“更多 › 隐私政策”。';

  @override
  String get noSupervisorBase => '无主管：此地块按基础产量生产';

  @override
  String get supervisorAppointed => '已指派主管';

  @override
  String get supervisorWentBack => '主管已返回园区';

  @override
  String get startPlaying => '开始游戏';

  @override
  String get nothingHereYet => '这里暂时没有东西';

  @override
  String get heatmapClassic => '经典';

  @override
  String get heatmapCold => '冷色';

  @override
  String get heatmapContrast => '对比度';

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
      '将建造价格与租约费用相加，再除以每小时价值，即可计算回本所需时间。租约持续 2,160 小时，所以应争取远低于这一数字，因为出售商品还需缴税。';

  @override
  String get catRawOres => '原矿石';

  @override
  String get catForestry => '林业';

  @override
  String get catAgriculture => '农业';

  @override
  String get catLivestock => '畜牧业';

  @override
  String get catFish => '鱼类';

  @override
  String get catPower => '电力';

  @override
  String get groupRawMaterials => '原材料';

  @override
  String get groupProducts => '产品';

  @override
  String get groupSpecial => '特殊';

  @override
  String get achTitleCampus => '园区';

  @override
  String get achTitleAge => '老玩家';

  @override
  String get achTitleBalance => '大亨';

  @override
  String get achTitleValue => '最高分';

  @override
  String get achTitleHexes => '地主';

  @override
  String get achTitlePlants => '实业家';

  @override
  String get achTitleMasters => '学院';

  @override
  String get achTitleTantalum => '同位素猎人';

  @override
  String get achTitleDarkMatter => '暗物质';

  @override
  String get achTitleSurveys => '测量员';

  @override
  String get achTitleTrader => '商人';

  @override
  String get achTitleStorage => '仓库管理员';

  @override
  String get achTitleStreak => '忠实玩家';

  @override
  String get achDescCampus => '达到园区等级';

  @override
  String get achDescAge => '账号使用天数';

  @override
  String get achDescBalance => '账号余额';

  @override
  String get achDescValue => '公司价值';

  @override
  String get achDescHexes => '租赁的六边形地块';

  @override
  String get achDescPlants => '工厂总等级';

  @override
  String get achDescMasters => '拥有硕士学位的主管';

  @override
  String get achDescTantalum => '生产的钽-180m';

  @override
  String get achDescDarkMatter => '暗物质研究等级';

  @override
  String get achDescSurveys => '政府勘探次数';

  @override
  String get achDescTrader => '市场交易次数';

  @override
  String get achDescStorage => '中央仓库等级';

  @override
  String get achDescStreak => '每日奖励连续天数';

  @override
  String get achLabelCampus => '园区等级';

  @override
  String get achLabelAge => '天数';

  @override
  String get achLabelBalance => '信用点';

  @override
  String get achLabelValue => '价值';

  @override
  String get achLabelHexes => '六边形地块';

  @override
  String get achLabelPlants => '工厂等级';

  @override
  String get achLabelMasters => '硕士学位';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => '研究等级';

  @override
  String get achLabelSurveys => '勘探';

  @override
  String get achLabelTrader => '交易';

  @override
  String get achLabelStorage => '仓库等级';

  @override
  String get achLabelStreak => '连续天数';

  @override
  String get achTitleQuests => '任务达人';

  @override
  String get achDescQuests => '完成的每日任务';

  @override
  String get achLabelQuests => '任务';

  @override
  String get achTitleDeliveries => '快递员';

  @override
  String get achDescDeliveries => '完成的配送';

  @override
  String get achLabelDeliveries => '配送';

  @override
  String get achTitleSupplies => '照料者';

  @override
  String get achDescSupplies => '为员工补给,每填满一条进度条';

  @override
  String get achLabelSupplies => '填满的进度条';

  @override
  String get achTitleMoves => '游牧者';

  @override
  String get achDescMoves => '园区搬迁';

  @override
  String get achLabelMoves => '搬迁';

  @override
  String get achTitleBeta => '封闭测试玩家';

  @override
  String get achDescBeta => '参与过封闭测试';

  @override
  String get achTitleCredits => '片尾字幕';

  @override
  String get achDescCredits => '查看了图片致谢';

  @override
  String get achTitleLegal => '小字条款';

  @override
  String get achDescLegal => '阅读了使用条款和隐私政策';

  @override
  String get achTitlePolyglot => '多语言玩家';

  @override
  String get achDescPolyglot => '用游戏的每种语言玩过';

  @override
  String get achHiddenLabel => '隐藏成就';

  @override
  String get achBetaThanks => '感谢你参与封闭测试,帮助我们打造 OpenRes!';

  @override
  String get highestLevel => '（最高）';

  @override
  String get creditGroupFlags => '国旗和应用图标';

  @override
  String get creditGroupMapData => '地图数据';

  @override
  String get publicDomain => '公有领域';

  @override
  String get durExpired => '已到期';

  @override
  String durDaysHours(String days, String hours) {
    return '$days 天 $hours h';
  }

  @override
  String durDays(String days) {
    return '$days 天';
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
    return '$days 天 $hours 小时';
  }

  @override
  String leaseH(String hours) {
    return '$hours 小时';
  }

  @override
  String durMin(String min) {
    return '$min 分钟';
  }

  @override
  String durHours(String hours) {
    return '$hours 小时';
  }

  @override
  String get leaseRenewed90 => '租约已续期：90天';

  @override
  String buyFromSystemAt(String price) {
    return '以$price从系统购买';
  }

  @override
  String get creditGroupItems => '物品';

  @override
  String get creditGroupPlants => '工厂';

  @override
  String get creditGroupOperations => '业务';

  @override
  String get creditGroupLand => '土地';

  @override
  String get todaysQuests => '今日任务';

  @override
  String deliveredOfCount(String done, String total) {
    return '已交付 $done/$total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count 名主管';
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
      other: '$countString 个培训名额',
      one: '1 个培训名额',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return '为 $name 培训一名主管';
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
      other: '已固定 $countString 个标签页',
      one: '已固定 1 个标签页',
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
      other: '$countString 块租赁地将在 $days 天内到期',
      one: '1 块租赁地将在 $days 天内到期',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '已选择 $count 个';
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
      other: '$countString 个六边形地块',
      one: '1 个六边形地块',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '每小时 $amount';
  }

  @override
  String get iDontAgree => '我不同意';

  @override
  String streakAmount(String amount) {
    return ' · 连续天数：$amount';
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
      other: '租用 $countString 个新六边形地块',
      one: '租用 1 个新六边形地块',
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
      other: '进行 $countString 次政府勘测',
      one: '进行 1 次政府勘测',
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
      other: '建造或升级 $countString 座工厂',
      one: '建造或升级 1 座工厂',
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
      other: '派遣 $countString 名主管接受培训',
      one: '派遣 1 名主管接受培训',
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
      other: '在市场完成 $countString 笔交易',
      one: '在市场完成 1 笔交易',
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
      other: '续租 $countString 块六边形地块',
      one: '续租 1 块六边形地块',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => '访问你的园区';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '为地块指派 $countString 名主管',
      one: '为 1 块地块指派 1 名主管',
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
      other: '在市场发布 $countString 笔买单',
      one: '在市场发布 1 笔买单',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => '在距离园区至少 1 公里处进行勘测';

  @override
  String get questPlaceCampus => '放置你的园区';

  @override
  String surveysDist(String dist) {
    return '勘测 $dist';
  }

  @override
  String campusLevelReached(String level) {
    return '园区达到 $level 级！';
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
      other: ' 和$countString本书',
      one: ' 和1本书',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' / $unit';
  }

  @override
  String get restartForLanguage => '请重新启动应用，以使语言更改生效。';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get aHexWhoseLeaseRunsOut => '租约到期的六边形地块将失去。续租后租期重置为90天。';

  @override
  String get aSupervisorOnAHexMakes2 =>
      '在地块上指派主管可提高产量，教育培训能进一步提升效果。园区每升一级可增加 10 名主管。培训需要书籍和积分，必须按顺序完成各阶段。';

  @override
  String get aSupervisorRunsAHexBetter =>
      '主管能提高地块产量：即使未受培训也可增加 25 %，获得硕士学位后最高可增加 200 %。点击“指派”，系统会派出最优秀的空闲主管。';

  @override
  String get above => '高于： ';

  @override
  String get account => '账户';

  @override
  String get achievements => '成就';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return '成就：$p1 / $p2';
  }

  @override
  String get active => '运行中';

  @override
  String get activityLog => '活动记录';

  @override
  String addsOfValuePerHour(Object p1) {
    return '每小时增加 ꞓ$p1 的价值';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return '1 级时每小时增加 ꞓ$p1 的价值';
  }

  @override
  String get all => '全部';

  @override
  String get allLevels => '所有等级';

  @override
  String get allowLocation => '允许访问位置';

  @override
  String get allowPreciseLocation => '允许访问精确位置';

  @override
  String get alongTheTopTheSatelliteHides =>
      '顶部的卫星图标可显示或隐藏勘探颜色，六边形图标可显示或隐藏地块和园区。右侧可返回当前位置、放大或缩小地图。也可用双指缩放。';

  @override
  String get alreadyHere => '已经在这里';

  @override
  String get alwaysPresent => '始终显示';

  @override
  String anHour(Object p1) {
    return '每小时 ꞓ$p1';
  }

  @override
  String get anotherCompany => '另一家公司';

  @override
  String get appAppearance => '应用外观';

  @override
  String get appleIsLinkedOnAnIphone => 'Apple 已在 iPhone 上绑定。请改用 Google 在此登录。';

  @override
  String get appoint => '指派';

  @override
  String get appointed => '已指派';

  @override
  String get atTheBestPrice => '以最优价格';

  @override
  String get back => '返回';

  @override
  String get backToHexes => '返回地块';

  @override
  String get backgroundColour => '背景颜色';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return '建造前可查看品质、每小时价值、建造价格和 90 天租约。$p1';
  }

  @override
  String get beforeYouPlay => '开始游戏前';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return '最优价格 $p1$p2：$p3 购买 $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery => '纯黑：使用纯黑背景（可节省 OLED 屏幕电量）。';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 本书 · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 本书';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 本书 · $p3 · 地块产量 +$p4 %';
  }

  @override
  String get bottomBar => '底部栏';

  @override
  String boughtQtyName(Object name, Object qty) {
    return '已购买 $qty × $name';
  }

  @override
  String get build => '建造';

  @override
  String get buildAPlant => '建造工厂';

  @override
  String get buildFailed => '建造失败';

  @override
  String get buildHere => '在此建造';

  @override
  String get buildYourFirstHex => '建造你的第一块六边形地块';

  @override
  String get buildingFailedTheHexIsOut => '建造失败：地块超出范围。';

  @override
  String built(Object p1) {
    return '$p1 建造完成！';
  }

  @override
  String get buyOrder => '买单';

  @override
  String get byTappingIAgreeYouAccept => '点击“我同意”即表示你接受使用条款和隐私政策。';

  @override
  String get campus => '园区';

  @override
  String campus2(Object p1) {
    return '园区 $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · 园区等级 $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return '园区 $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return '等级 $lv';
  }

  @override
  String get campusLevels => '园区等级';

  @override
  String get campusMoveStarted24Hours => '园区搬迁已开始：24 小时';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · 园区正在迁往此处';
  }

  @override
  String get campusPlacedWelcomeToOpenres => '园区已建成。欢迎来到 OpenRes！';

  @override
  String get cancel => '取消';

  @override
  String get cancelFullRefund => '取消并全额退款';

  @override
  String get cancelLease => '取消租约？';

  @override
  String get cancelLease2 => '取消租约';

  @override
  String get cancelMove => '取消搬迁';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return '已取消：返还 $p1 本书及 $p2';
  }

  @override
  String get centralStorage => '中央仓库';

  @override
  String get centralStorageIsEmptyBuildHexes => '中央仓库为空。\n在地图上建造地块以生产原材料。';

  @override
  String centralStorageLevel(Object p1) {
    return '中央仓库等级 $p1';
  }

  @override
  String get changeCompanyName => '修改公司名称';

  @override
  String get changeName => '修改名称';

  @override
  String get cheatingNotAllowed => '禁止作弊';

  @override
  String get checkYourInternetConnectionAndTry => '请检查网络连接后重试。';

  @override
  String get choosePlace => '选择地点';

  @override
  String get claim => '领取';

  @override
  String get claimOnceADayTheReward2 =>
      '每天领取一次奖励。第 7、14、30 天奖励提升，每逢第 7 天和第 30 天还有额外奖励。漏领一天不影响连续记录；连续漏领两天则从第 1 天重新开始。';

  @override
  String get claimTheDailyRewardEveryDay =>
      '每天领取奖励以维持连续记录：奖励逐步增加，每逢第 7 天和第 30 天还有额外奖励。漏领一天可以保留记录，漏领两天则重置。下方每天还有 3 个任务，完成后均可获得奖励，其中一个总是较快完成。';

  @override
  String get claimTodaySReward => '领取今日奖励';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      '时钟、电池和通知图标。从屏幕顶部向下滑动即可查看。';

  @override
  String get close => '关闭';

  @override
  String get colorPalette => '调色板';

  @override
  String get colorsMapPanelsFullScreen => '颜色 · 地图面板 · 全屏';

  @override
  String get comeWithin200MOnceA2 =>
      '每周至少一次走到园区 200 m 范围内。每漏访一周，公司总产量下降 10 %（最低为 30 %）。';

  @override
  String get comingSoon => '即将推出！';

  @override
  String get companies => '公司';

  @override
  String get companiesThatBuildWithin30S => '相隔不超过30 s建造的公司可共享同一地块。';

  @override
  String get company => '公司';

  @override
  String get companyName => '公司名称';

  @override
  String get companyNameCampusLevelAndCredits => '公司名称、园区等级与积分';

  @override
  String get companyNameConnectedAccountsDelete => '公司名称 · 已关联账户 · 删除';

  @override
  String get confirm => '确认';

  @override
  String get connected => '已连接';

  @override
  String get connectedAccounts => '已关联的账户';

  @override
  String get connectedTapToUnlink => '已连接。点击解除绑定。';

  @override
  String get copied => '已复制';

  @override
  String get couldNotCancel => '无法取消。请重试。';

  @override
  String get couldNotClaim => '无法领取';

  @override
  String get couldNotClaimTheRewardTry => '领取奖励失败，请重试。';

  @override
  String get couldNotDoThatCheckYour => '操作失败。请检查网络连接后重试。';

  @override
  String get couldNotGetYourLocation => '无法获取您的位置';

  @override
  String get couldNotLoad => '加载失败';

  @override
  String get couldNotLoadThePrices => '无法加载价格';

  @override
  String get couldNotLoadYourPlants => '无法加载你的工厂。';

  @override
  String get couldNotMoveItTryAgain => '移动失败，请重试。';

  @override
  String get couldNotPlaceIt => '放置失败';

  @override
  String get couldNotReachTheServer => '无法连接服务器。';

  @override
  String get couldNotRenew => '续租失败';

  @override
  String get couldNotSell => '出售失败';

  @override
  String get couldNotSendTheReport => '无法提交举报';

  @override
  String get couldNotShipTheGoodsTry => '无法发货，请重试。';

  @override
  String get couldNotSupplyThatTryAgain => '供应失败，请重试。';

  @override
  String get country => '国家';

  @override
  String get create => '创建';

  @override
  String get credits => '积分';

  @override
  String get currentPassword => '当前密码';

  @override
  String dLeft(Object p1) {
    return '剩余 $p1 天';
  }

  @override
  String get dailyReward => '每日奖励';

  @override
  String get darkMatter => '暗物质';

  @override
  String get darker => '更深';

  @override
  String day(Object p1) {
    return '第 $p1 天';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return '第 $p1 天：增加 ꞓ$p2';
  }

  @override
  String get deleteAccount => '删除账户';

  @override
  String deliver(Object p1, Object p2) {
    return '交付 $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return '已交付：$amount';
  }

  @override
  String get deliveryQuests => '配送任务';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return '交付任务在园区等级 $p1 解锁';
  }

  @override
  String get display => '显示';

  @override
  String get dragTheMapUntilTheCrosshair =>
      '拖动地图，让准星对准你周围圆圈内的高品质地点。当地块进入可建范围时，这个按钮会亮起，点击即可。';

  @override
  String get dueNow => '现在到期';

  @override
  String get eachKindCanBeSwitchedOff => '每种类型都可关闭或设置每日上限（也可设为无限）。';

  @override
  String get editMyOrder => '编辑我的订单';

  @override
  String get educationLabel => '教育';

  @override
  String get educationQueue => '教育队列';

  @override
  String get efficiency => '效率';

  @override
  String efficiency2(Object p1) {
    return '效率 +$p1 %';
  }

  @override
  String get empty => '空';

  @override
  String get enableNotifications => '启用通知';

  @override
  String get enterCompanyName => '输入公司名称';

  @override
  String get enterPassword => '输入密码';

  @override
  String errorWith(Object error) {
    return '错误：$error';
  }

  @override
  String get eventTypes => '事件类型';

  @override
  String get everyCampusLevelGives10Supervisors =>
      '园区每升一级可获得 10 名主管。使用书籍送一名主管参加课程：点击“培训”。更高级的教育带来更大加成。主管培训期间仍会按原有等级在地块上工作，培训结束才获得新加成。“指派”总会挑选最优秀的空闲主管，因此要让新培训完成的主管上岗，请先召回再指派。';

  @override
  String get everyoneHasTheHighestEducation => '所有人的教育等级均已达到最高。';

  @override
  String get everyoneQueued => '所有符合培训条件的主管都已进入队列';

  @override
  String get everythingACompanyMakesInAn => '公司一小时内的全部产出（地块与工厂），按市场价格估值。';

  @override
  String get everythingYouLeaseIsHereA =>
      '这里列出了你租用的全部地块。租约为期 90 天：务必按时续租，否则地块会丢失。新地块初期价格较低，到园区等级 10 才达到全价，因此建议尽早多建。\n\n主管可提高地块产量：未受培训时增加 25 %，获得硕士学位后最高增加 200 %。点击甜菜地块即可指派一名主管。';

  @override
  String get findAPictureOrAuthor => '查找图片或作者';

  @override
  String get findAnItem => '查找物品';

  @override
  String get findTheBestSpot => '找到最佳地点';

  @override
  String get findingYou => '正在定位';

  @override
  String get finishedANewQuestComesTomorrow => '已完成。新任务明天出现。';

  @override
  String get firstChangeFreeThenCredits => '首次修改免费，之后需要点数';

  @override
  String get firstNameChangeFree => '首次更名免费。';

  @override
  String get frameRateGps => '帧率 · GPS';

  @override
  String get freePlace => '空位';

  @override
  String get freeStartATrainingOnThe => '空闲：前往园区页面开始培训';

  @override
  String get full => '已满';

  @override
  String get fullGame => '完整版';

  @override
  String fullGameBenefit(Object free, Object full) {
    return '最多可拥有 $full 个地块（而不是 $free 个），并可将园区从 5 级升到 50 级。';
  }

  @override
  String fullGameBuy(Object price) {
    return '以 $price 解锁';
  }

  @override
  String get fullGameFreeCode =>
      '现在无法付款？请写信至 support@vrabac.eu，我们会给你一个免费的商店兑换码。';

  @override
  String get fullGamePending => '付款尚未完成。完成后游戏会立即解锁。';

  @override
  String get fullGameRestore => '恢复购买';

  @override
  String get fullGameSupport => '游戏的开发和维护需要费用。支持游戏并解锁完整版：这一次购买让我们得以继续运行。谢谢！';

  @override
  String get fullGameThanks => '你已拥有完整版。感谢支持 OpenRes！';

  @override
  String get fullGameUnavailable => '商店暂时不可用，请稍后再试。';

  @override
  String get fullScreen => '全屏';

  @override
  String get game => '游戏';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      '商品从中央仓库取出。符合某项需求的商品可按其价值填充需求进度条；放不下的商品仍保留在仓库。';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning => '检测到 GPS 模拟器或位置伪装工具。\n\n关闭后即可重新进入游戏。';

  @override
  String get gpsRefreshInterval => 'GPS 刷新间隔';

  @override
  String get grossProfitH => '毛利润 / h';

  @override
  String get hexesLeased => '租赁的地块';

  @override
  String hLeft(Object p1) {
    return '剩余 $p1 小时';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 小时 $p2 分钟';
  }

  @override
  String get heatmap => '热力图';

  @override
  String get hereYouBuyWhatYouNeed =>
      '在这里购买所需商品并出售产出。购买免税；卖方需要缴纳 5 至 25 % 的销售税，生产者越少的商品税率越低。你还可以挂出买单，让其他公司向你出售商品。\n\n主管需要通过书籍学习。点击“书籍”购买一些。';

  @override
  String get hexNotFound => '未找到地块';

  @override
  String get hexes => '六边形地块';

  @override
  String get hexesAndCampuses => '地块与园区';

  @override
  String get hexesOnThisSpot => '此位置的地块';

  @override
  String get hidden => '已隐藏';

  @override
  String get hiddenYourCreditsShowInThe => '已隐藏：积分显示在地图按钮中央';

  @override
  String get hideBalance => '隐藏余额';

  @override
  String get hideNavigationBar => '隐藏导航栏';

  @override
  String get hideStatusBar => '隐藏状态栏';

  @override
  String get hold5SToDelete => '长按5 s删除';

  @override
  String get holdToSelect => '长按选择';

  @override
  String get howOftenThePhoneReadsYour =>
      '手机读取位置的频率（综合 GPS、Wi-Fi、基站及运动传感器，与 Google Maps 类似）。1 s 最精确但最耗电；更长的间隔可省电，位置标记仍会在两次读取间平滑移动。应用在后台时完全不使用 GPS。为获得最佳精度，请开启 Google 位置精确度和 Wi-Fi 扫描。';

  @override
  String get howSeeThroughThePanelsOver =>
      '地图上方各面板的透明度（勘探按钮、资源选择器、顶部栏）。设为 100 % 时，面板外观与底部导航栏完全一致。';

  @override
  String get howSupervisorsWork => '主管如何工作';

  @override
  String get iAgree => '我同意';

  @override
  String get iconSymbolColour => '图标与符号颜色';

  @override
  String get iconsButtonsSlidersAndHighlights => '图标、按钮、滑块和高亮效果。';

  @override
  String get idle => '空闲';

  @override
  String get imageCredits => '图片署名';

  @override
  String inH(Object p1) {
    return '$p1 小时后';
  }

  @override
  String get inResearch => '研究中';

  @override
  String get inTheAppSSettingsOpen =>
      '在应用设置中打开“权限 › 位置”，选择“仅在使用应用时允许”，并启用“使用精确位置”。';

  @override
  String get inTraining => '培训中';

  @override
  String inTraining2(Object p1) {
    return '培训中 · $p1';
  }

  @override
  String get interface => '界面';

  @override
  String get intlWaters => '国际水域';

  @override
  String get isItWorthIt => '值得吗？';

  @override
  String itemOfAnotherCompany(Object item) {
    return '其他公司的 $item';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · 其他公司的 $op';
  }

  @override
  String get keepIt => '保留';

  @override
  String get kwhMakingH => '每小时发电 kWh';

  @override
  String get kwhUsingH => '每小时耗电 kWh';

  @override
  String get language => '语言';

  @override
  String get languageDevice => '设备语言';

  @override
  String get later => '稍后';

  @override
  String get laterWithABiggerCampus => '稍后，等园区规模更大时';

  @override
  String leaseExpiresIn(Object p1) {
    return '租约将在以下时间后到期：$p1';
  }

  @override
  String get leaseNinetyRenew => '90 天租约，续租';

  @override
  String level(Object p1) {
    return '等级 $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return '等级 $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return '等级 $level';
  }

  @override
  String get lighter => '更浅';

  @override
  String get linkAppleAccount => '在 iPhone 上绑定 Apple 账户';

  @override
  String get linkCopied => '链接已复制';

  @override
  String get linkGoogleAccount => '绑定 Google 账户';

  @override
  String get linkedYouCanSignInWith => '关联成功：现在可以用此账户登录。';

  @override
  String get linkingDidNotWorkPleaseTry => '绑定失败，请重试。';

  @override
  String get location => '位置';

  @override
  String get logABuyer => '一位买家';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return '以 $cost 购买了 $qty $name';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return '从 $seller 以 $cost 购买了 $qty $name';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return '以 $cost 建造了$name地块（品质 $quality）';
  }

  @override
  String get logCampusMove => '已开始搬迁园区';

  @override
  String get logCampusMoveCancelled => '已取消园区搬迁';

  @override
  String get logCampusMoved => '园区已搬迁';

  @override
  String get logCampusPlaced => '园区已放置';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return '以 $cost 将园区升级至 $level 级';
  }

  @override
  String get logCampusVisit => '已访问园区';

  @override
  String logDailyReward(Object credits, Object day) {
    return '每日奖励，第 $day 天：$credits';
  }

  @override
  String logDarkMatter(Object level) {
    return '暗物质研究等级 $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return '一名主管开始了$step培训（花费 $cost，$books 本书）';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return '放弃了$name地块（返还 $refund）';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return '放弃了 $n 个地块（返还 $refund）';
  }

  @override
  String get logIn => '登录';

  @override
  String get logOut => '退出登录';

  @override
  String logPlantFirst(Object cost, Object name) {
    return '以 $cost 建造了$name';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '以 $cost 将$name升级至 $level 级';
  }

  @override
  String logRename(Object name) {
    return '公司已更名为 $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return '以 $cost 续租了$name地块';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '以 $cost 续租了 $n 个地块';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return '以 $credits 出售了 $qty$unit $name';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return '向 $buyer 出售了 $qty $name，获得 $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return '以 $cost 将中央仓库升级至 $level 级';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return '政府勘探，$radius m，费用 $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return '以 $cost 将地块改为$name（品质 $quality）';
  }

  @override
  String get logToday => '今天';

  @override
  String get logYesterday => '昨天';

  @override
  String get look => '外观';

  @override
  String lv(Object p1) {
    return '等级 $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      '在工厂生产商品或从市场购买，然后从中央仓库交付。交付奖励比商品价值高 10 至 50 %。完成任务后的第二天会出现新任务。';

  @override
  String get makesHour => '每小时产量';

  @override
  String get mapBehindTheStatusBar => '状态栏后方显示地图';

  @override
  String get mapPanels => '地图面板';

  @override
  String get market => '市场';

  @override
  String get marketAboveAsk => '高于系统 ASK 价格。';

  @override
  String marketAuthorization(Object amount) {
    return '预留金额：$amount';
  }

  @override
  String get marketAuthorizationLabel => '预留金额：';

  @override
  String get marketBackToMarket => '返回市场';

  @override
  String get marketBelowBid => '低于系统 BID 价格。';

  @override
  String get marketBuyFromSystem => '从系统购买';

  @override
  String get marketBuyOrderPlaced => '已提交买单';

  @override
  String get marketBuyOrderUpdated => '已更新买单';

  @override
  String get marketBuyOrders => '买单';

  @override
  String get marketEditBuyOrder => '编辑买单';

  @override
  String get marketEscrowNote =>
      '预留金额会像托管资金一样用于履行市场订单。未成交数量在取消订单或2天后退款。修改价格会使订单排在同价位的旧订单之后。';

  @override
  String get marketNoBuyOrders => '暂无玩家买单。';

  @override
  String get marketNoneInStorage => '仓库中没有';

  @override
  String get marketNoneToSell => '你没有可出售的物品。';

  @override
  String get marketNotEnoughCreditsOrRoom => '点数不足或中央仓库空间不足。';

  @override
  String get marketNothingToSell => '无可出售物品';

  @override
  String get marketOrderCancelled => '订单已取消，点数已退还';

  @override
  String get marketOrderFailed => '订单未成功，请重试。';

  @override
  String get marketPlaceBuyOrder => '提交买单';

  @override
  String get marketPlayerPays => '玩家支付';

  @override
  String get marketPricePerUnit => '单价';

  @override
  String marketQuantity(Object qty) {
    return '数量：$qty';
  }

  @override
  String get marketSalesTax => '销售税';

  @override
  String marketSellUpTo(Object amount) {
    return '出售 · 最多$amount';
  }

  @override
  String get marketSellingFills => '出售时先匹配最优买单，再卖给系统。卖方支付销售税，买入免税。同价位下旧订单优先成交。';

  @override
  String get marketSortAtoZ => '从A到Z';

  @override
  String get marketSortLowestTax => '税率最低';

  @override
  String get marketSortYouOwn => '已拥有';

  @override
  String get marketSystemPays => '系统支付';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return '卖家需支付$minPct到$maxPct %的销售税。生产该物品的公司越少，税率越低。买入免税。';
  }

  @override
  String get marketTaxShort => '税';

  @override
  String get marketTheSystem => '系统';

  @override
  String get marketTutBuyBody => '系统始终按此价格出售，且购买免税。点击这里购买第一门课程所需的10本书。';

  @override
  String marketYouHave(Object amount) {
    return '你拥有$amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return '已拥有$owned · 剩余容量$space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return '你的买单：$qty，价格$price';
  }

  @override
  String get marketYourBuyOrders => '你的买单';

  @override
  String get masterOnOffForAllGame => '所有游戏提醒的总开关';

  @override
  String maximumHelper(Object max) {
    return '最大值：$max';
  }

  @override
  String memberSince(Object p1) {
    return '加入时间：$p1';
  }

  @override
  String minLeft(Object p1) {
    return '剩余 $p1 分钟';
  }

  @override
  String get more => '更多';

  @override
  String get moreOverflow => '更多 / 溢出';

  @override
  String moreWaiting(Object p1) {
    return '还有 $p1 名等待中';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '通过 $p2 再提高 $p1 %';
  }

  @override
  String get mostEverMade => '历史最高产量';

  @override
  String get moveHere => '移动到此处';

  @override
  String get moveYourCampus => '搬迁园区';

  @override
  String get moveYourCampusHere => '要把园区搬到这里吗？';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return '将在 $p1 后搬迁完成。工厂在此之前暂停。';
  }

  @override
  String get myCountry => '我的国家/地区';

  @override
  String get myLocation => '我的位置';

  @override
  String get nameMustBe20CharactersOr => '名称不得超过20个字符';

  @override
  String get nameYourCompany => '为公司命名';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return '需要 $p1 本书，你有 $p2 本';
  }

  @override
  String needsCredits(Object amount) {
    return '需要 $amount';
  }

  @override
  String get netProfitH => '净利润 / h';

  @override
  String get newCompanyName => '新公司名称';

  @override
  String get next => '下一步';

  @override
  String nextBonusOnDay(Object p1) {
    return '下次奖励在第 $p1 天';
  }

  @override
  String get nextLevel => '下一级';

  @override
  String noAtThisSpot(Object p1) {
    return '此处没有 $p1。';
  }

  @override
  String get noCampusYet => '尚未建立园区';

  @override
  String get noFpsLimit => '不限制 FPS';

  @override
  String get noHexesLeftHere => '此处已无空闲地块。';

  @override
  String get noHexesYetSurveyOnThe => '你还没有地块。先在地图上勘探，再到颜色较热的区域建造。';

  @override
  String get noLocationYet => '尚无位置';

  @override
  String get noOneHasMadeAnyYet => '还没有人生产过。成为第一个吧。';

  @override
  String get noPriceData => '暂无价格数据';

  @override
  String get noQuestsRightNow => '当前没有任务';

  @override
  String get noSupervisor => '无主管';

  @override
  String get noTabsPinnedAllAppearIn => '未固定任何标签：均可在“更多”中找到';

  @override
  String get notAvailable => '不适用';

  @override
  String get notEnoughCredits => '积分不足';

  @override
  String get notEnoughCreditsYet => '点数仍不足';

  @override
  String get notEnoughYet => '仍然不足';

  @override
  String get notForSaleForDarkMatter => '不可出售：用于暗物质研究';

  @override
  String get notNow => '现在不要';

  @override
  String get nothingFound => '未找到任何内容';

  @override
  String get nothingYet => '暂无内容';

  @override
  String get notifications => '通知';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return '现在 +$p1 % · 拥有 $p2 / $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '已完成 $p1 / $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '仓库内有 $p1 / $p2 · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 / $p2 颗星';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 / $p2 单位（$p3 %）';
  }

  @override
  String get onceAMonthLikePlacingA => '每月一次，和放置地块一样：必须在你周围 100 m 内。耗时 24 小时。';

  @override
  String get oneLevel => '1 级';

  @override
  String get onePlaceInClass => '增加一个培训名额';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      '一次只能培训一名主管，其余人在队列中等待；园区升级会增加队列名额。拖动等待中的主管可调整顺序，取消等待中的培训可全额退款。点击这里查看你的队列。';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      '一次培训一名主管，其他人等待；园区等级越高，队列名额越多。拖动可调整顺序，取消等待中的培训可全额退款。已经开始的培训无法取消。';

  @override
  String get onlyLettersAllowed => '仅允许字母、数字、空格及 . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => '不透明度';

  @override
  String get opacityPalette => '不透明度 · 调色板';

  @override
  String get openAppSettings => '打开应用设置';

  @override
  String get openLocationSettings => '打开位置设置';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes 在真实地图上进行，因此只在应用打开时使用位置信息：用于显示周边地图，并在勘探、建造或访问园区时核对距离。\n\n仅在执行这些操作时，位置才会发送到游戏服务器。位置数据绝不会用于广告或出售，应用关闭后也不会收集。其他玩家只能看到你放置的地块和园区，看不到你的实时位置。\n\n详情请见“更多 › 隐私政策”。';

  @override
  String get openresIsPlayedOnTheReal => 'OpenRes 在真实地图上进行，因此必须开启手机定位。';

  @override
  String get openresIsPlayedOnTheReal2 => 'OpenRes 在真实地图上进行，应用打开期间需要你的精确位置。';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes 需要你的精确位置：地块和勘探取决于你实际所处的位置。大致位置可能偏差数公里。';

  @override
  String opensAtCampusLevel(Object p1) {
    return '在园区等级 $p1 开放';
  }

  @override
  String get openstreetmapContributors => '© OpenStreetMap 贡献者';

  @override
  String get other => '其他';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '效率总加成 +$p2 %，当前 +$p1 %';
  }

  @override
  String get overall => '总体';

  @override
  String get password => '密码';

  @override
  String get perDay => '每天： ';

  @override
  String perUnit(String p1, String p2) {
    return '每单位 $p1$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '每单位 $p1，含 $p2% 税';
  }

  @override
  String get performance => '性能';

  @override
  String get pinToBar => '固定到栏位';

  @override
  String get pinnedTabsDragToReorder => '固定标签（拖动排序）';

  @override
  String get placeHere => '放置在此处';

  @override
  String get placeIt => '放置';

  @override
  String get placeOrder => '提交订单';

  @override
  String get placeYourCampus => '放置你的园区';

  @override
  String get placeYourCampusHere => '在这里建造园区？';

  @override
  String get placeYourCampusOnTheMap => '先在地图上放置园区：工厂建在园区内部。';

  @override
  String get plants => '工厂';

  @override
  String get plantsSitInsideYourCampusAnd =>
      '工厂建在园区内，可将原材料加工成更有价值的商品，例如把木材加工成板材，再制成家具。它们需要仓库里的原料与电力，因此请使用太阳能场、风电场或发电厂供电。';

  @override
  String get playGamesFailed => 'Play Games 登录失败。请改用 Google 登录。';

  @override
  String get player => '玩家';

  @override
  String get playersPaidDailyAverageDashed => '付费玩家（每日平均，虚线）';

  @override
  String get pleaseTryAgain => '请重试。';

  @override
  String get powerSupply => '电力供应';

  @override
  String get powerSupplyInfo =>
      '百分比显示你正在运行的工厂所需电力中当前产出的比例：0 % 没有电力，100 % 刚好够用，超过 100 % 多于所需。50 % 以下红色，75 % 以下橙色，以上绿色。';

  @override
  String get priceHistory => '价格历史';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get production => '生产';

  @override
  String get productionLabel => '生产';

  @override
  String get profileSettingsOverflow => '个人资料、设置和更多选项';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 / $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => '购买完整版';

  @override
  String get putTantalum180mIntoResearchEvery =>
      '将 钽-180m 投入研究：每升一级，公司的全部产量永久提高1 %。';

  @override
  String get quality => '品质';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · 品质 $p2 %';
  }

  @override
  String get qualityIsLow => '品质较低。查看勘探结果：颜色越热越好。';

  @override
  String qualityLease(Object lease, Object quality) {
    return '品质 $quality % · $lease';
  }

  @override
  String get quantity => '数量';

  @override
  String get questsAreExtraEachOnePays2 =>
      '任务属于额外活动：完成即可获得奖励，其中总有一个可以快速完成。任务在午夜（UTC）结束，每天都有新任务。任务不会影响连续签到记录。';

  @override
  String get queue => '队列：';

  @override
  String radiusM(Object p1) {
    return '半径：$p1 m';
  }

  @override
  String get rank => '排名';

  @override
  String get rankedByCampusLevel => '按园区等级排名。';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return '园区达到等级 $p1 后可查看后续内容';
  }

  @override
  String get recall => '召回';

  @override
  String get removeFromBar => '从栏位移除';

  @override
  String get removeThisCompanyAndAllIts => '删除这家公司及其全部数据';

  @override
  String renew(Object p1) {
    return '续租 $p1';
  }

  @override
  String renew2(Object p1) {
    return '支付 ꞓ$p1 续租';
  }

  @override
  String renew3(Object p1) {
    return '续租：$p1';
  }

  @override
  String renewAll(Object p1) {
    return '全部续租 $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return '全部续租：地块建成或上次续租满一天后才能再次续租（还需 $p1 h）。';
  }

  @override
  String renewableInH(Object p1) {
    return '$p1 小时后可续租';
  }

  @override
  String get renewingSetsItBackTo902 =>
      '续租后重新获得 90 天期限。价格随已使用天数增加，第 30 天起达到最高：临近到期续租能以同样价格获得更多天数。';

  @override
  String get report => '举报';

  @override
  String get reportThisCompany => '举报这家公司';

  @override
  String get research => '研究';

  @override
  String get resetToDefault => '恢复默认设置';

  @override
  String get resetToDefault2 => '恢复默认设置';

  @override
  String get resources => '资源';

  @override
  String get resourcesLabel => '资源';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get retry => '重试';

  @override
  String rewardAmount(Object amount) {
    return '奖励：$amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return '总容量为 $p1 单位。电力按 kWh 计算。';
  }

  @override
  String get salesTax => '销售税';

  @override
  String get save => '保存';

  @override
  String get score => '分数';

  @override
  String get scoreYourCompanyValueCreditsStorage => '分数：公司总价值（积分、仓库和全部建筑）。';

  @override
  String get seeTheFirstStepsAgain => '重新查看入门步骤';

  @override
  String get seeThroughTabBarOnThe => '地图上的透明标签栏';

  @override
  String get sell => '出售';

  @override
  String sellItem(Object item) {
    return '出售 $item';
  }

  @override
  String get settings => '设置';

  @override
  String get ship => '发货';

  @override
  String get showOlder => '显示更早内容';

  @override
  String get signInWithGoogle => '使用 Google 登录';

  @override
  String get signInWithPlayGames => '使用 Play Games 登录';

  @override
  String get signInWithYourGoogleAccount =>
      '使用 Google 账户登录即可游玩。第一次来？下一步选择公司名称。';

  @override
  String get skipTutorial => '跳过教程';

  @override
  String get slideToInvest => '滑动以投资';

  @override
  String get slideToSurveyTheLandAround =>
      '滑动以勘探准星周围的土地。地图会显示颜色：颜色越暖，甜菜品质越高。拖动地图查看其他区域。';

  @override
  String get slideToUpgrade => '滑动以升级';

  @override
  String soldFor(Object p1, Object p2) {
    return '已以 ꞓ$p1$p2 出售';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return '已出售 $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo => '出现问题。点击重新加载。';

  @override
  String get sortLease => '租约';

  @override
  String get sortOutput => '产量';

  @override
  String get sortQuality => '品质';

  @override
  String get staffSupplies => '员工用品';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return '得到良好照顾的员工会提高总产量：每满足一项需求就增加 $p1 %。满格进度条可维持 $p2 天，保持至少半满时整个加成仍有效。园区升级会解锁新的需求。';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name 达到等级 $level';
  }

  @override
  String get standby => '待机';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 仍保留在仓库中';
  }

  @override
  String get storage => '仓储';

  @override
  String get storageIsFullHexesAndPlants => '仓库已满：地块和工厂将停止存入产品';

  @override
  String get strong => '强';

  @override
  String get subtle => '柔和';

  @override
  String get sugarBeet => '甜菜';

  @override
  String get supervisor => '主管';

  @override
  String supervisor2(Object p1, Object p2) {
    return '主管：$p1（+$p2 %）';
  }

  @override
  String get supervisors => '主管';

  @override
  String supervisorsAppointed(Object p1) {
    return '主管 / 已指派 $p1 名';
  }

  @override
  String supplied(Object p1, Object p2) {
    return '已供应 $p1 $p2';
  }

  @override
  String get supplies => '补给';

  @override
  String get supply => '供应';

  @override
  String supplyQty(Object qty) {
    return '供应 $qty';
  }

  @override
  String get surveyFailed => '勘探失败';

  @override
  String get surveyHeatmap => '勘探热力图';

  @override
  String get surveyHere => '在此勘探';

  @override
  String get surveySettings => '勘探设置';

  @override
  String surveyTax(Object p1) {
    return '勘探税：ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      '勘探由政府执行。政府根据公司发展程度，允许更大范围的勘探；有趣的是，判断标准竟然是你的园区等级。';

  @override
  String get switchProduct => '切换产品';

  @override
  String get switchProductCostsOneLeaseRenewal => '切换产品（消耗一次续租费用）';

  @override
  String get switchedOffSwitchItOnTo => '已关闭。开启后才能工作。';

  @override
  String get system => '系统';

  @override
  String get systemBuysAtBid => '系统按（BID）价格收购';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return '系统价格 $p1$p2（没有更高买单）';
  }

  @override
  String get systemSellsAtAsk => '系统以（ASK）价格出售';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd => '3–25个字母、数字、空格及 . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => '继续';

  @override
  String get tRequired => '必填';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => '园区';

  @override
  String get tabCompany => '公司';

  @override
  String get tabCountries => '国家';

  @override
  String get tabHexes => '六边形地块';

  @override
  String get tabLeaderboard => '排行榜';

  @override
  String get tabMap => '地图';

  @override
  String get tabMarket => '市场';

  @override
  String get tabProduction => '生产';

  @override
  String get tabRewards => '奖励';

  @override
  String get tabStorage => '仓库';

  @override
  String get tabTantalum => '钽';

  @override
  String get tantalum => '钽';

  @override
  String get tantalum180m => '钽-180m';

  @override
  String get tantalumRank => '钽排名';

  @override
  String get tapTheTopBarToOpen => '点击顶部栏打开公司页面';

  @override
  String get termsOfUse => '使用条款';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => '文字颜色';

  @override
  String get thankYouAModeratorWillLook => '谢谢。管理员将进行审核。';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      '园区图片和小图标是专门为本游戏绘制的。其他图片是依照下列许可使用的照片（已裁剪和调整尺寸）。点击图片可复制来源链接。';

  @override
  String get theEducationQueue => '培训队列';

  @override
  String get theGesturePillOrTheBack => '手势提示条或返回/主页按钮。从屏幕底部向上滑动即可使用。';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return '地块被移除，位置重新开放。你将返还剩余租约价值的 30 %：$p1。';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return '地块距离 $p1 m：请在 100 m 内建造。';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return '地块被释放，任何人都可以在那里建造。你将收到 ꞓ$p1 退款（剩余租约价值的 30 %）。';
  }

  @override
  String get theLast7DaysTapA => '最近7天。点击地点可在地图上查看。';

  @override
  String get theMapButtons => '地图按钮';

  @override
  String get theMapShowsUnderTheBottom => '地图延伸到下方标签栏背后；其他页面使用各自的背景';

  @override
  String get theMoreTabHoldsEveryOther =>
      '“更多”标签包含其他全部页面及“设置”。你可在设置中将常用标签固定到底部栏。随时可通过 更多 › 设置 › 游戏 › 教程 再次查看本教程。';

  @override
  String get theOneCompanyThatMadeThe => '产量最高的公司。钽排行榜根据各公司投入研究的数量排名。';

  @override
  String get theOverallScoresOfEveryCompany => '一个国家内所有公司的总分之和。';

  @override
  String get theQueueIsFullWaitFor => '队列已满：请等待空位';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      '已知最稀有的天然同位素：从未有人观察到它衰变。你的同位素实验室利用钽和超级计算机制造它。它无法出售，只能生产并投入园区内的暗物质研究。每一级研究永久提高公司所有产量 1 %。当全部 500 名主管都取得硕士学位时解锁研究（园区等级 50）。';

  @override
  String get theRealWorldIsYourMap =>
      '现实世界就是你的地图。你经营一家公司：寻找优质土地、租用地块并出售产出。\n\n随时可在 更多 › 设置 › 游戏 › 教程 中再次查看本教程。';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 然后滑动开始建造。';
  }

  @override
  String get thisBuildHasNoThirdParty => '此版本不包含第三方图片。';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return '此次更改花费 ꞓ$p1（你拥有 ꞓ$p2）。此后每次更改都要多花 ꞓ$p3。';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      '这是你的地块生产的资源。初期是甜菜：几乎到处都长得好，每家公司都用得上。以后可以在这里选择其他资源，并在旁边切换其他类别。';

  @override
  String get thisNeedsPreciseLocation => '此操作需要精确位置';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return '达成要求：ꞓ$p1$p2，中央仓库等级 $p3';
  }

  @override
  String get todaySRewardIsYoursCome => '今天的奖励已领取。明天再来。';

  @override
  String get todayYouGet => '今天获得';

  @override
  String get tooFar => '太远了';

  @override
  String get topBar => '顶部栏';

  @override
  String topUpdates(Object top) {
    return '前 $top 名 · 每 5 分钟更新';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return '前 $p1 名 · 每 5 分钟更新';
  }

  @override
  String get train => '培训';

  @override
  String get trainASupervisor => '培训主管';

  @override
  String trainingFor(Object p1) {
    return '培训至 $p1';
  }

  @override
  String get trainingSlot => '培训名额：';

  @override
  String get tryAgain => '重试';

  @override
  String get turnOnLocation => '开启定位';

  @override
  String get turnOnPreciseLocation => '开启精确定位';

  @override
  String get tutorial => '教程';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => '无限制';

  @override
  String get unlink => '解除绑定';

  @override
  String unlink2(Object p1) {
    return '解除 $p1 的绑定？';
  }

  @override
  String unlinked(Object p1) {
    return '已解除 $p1 的绑定。';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return '在园区等级 $p1 解锁';
  }

  @override
  String get unlockFullGame => '解锁完整版';

  @override
  String get unlocks => '解锁';

  @override
  String unlocksAtCampus(Object p1) {
    return '在园区 $p1 解锁';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return '满足全部需求时最多增加 $p1 %';
  }

  @override
  String get update => '更新';

  @override
  String get updatedTerms => '更新后的条款';

  @override
  String get updatesTheCurrentHeatmapImmediately => '立即更新当前热力图。';

  @override
  String get upgradeFailed => '升级失败';

  @override
  String upgradeToLevel(Object level) {
    return '升级到等级 $level';
  }

  @override
  String get usePreciseLocation => '使用精确位置';

  @override
  String get outputH => '产量 / h';

  @override
  String get valueH => '价值 / h';

  @override
  String valuePerHourWithout(Object value) {
    return '每小时价值：$value（无主管）';
  }

  @override
  String get view => '查看';

  @override
  String get visit => '访问';

  @override
  String get visitDone => '访问完成：公司本周将以满效率运行';

  @override
  String get visitToGetBackTo100 => '前往访问以恢复至100 %';

  @override
  String get waiting => '等待中';

  @override
  String waitingForInCentralStorage(Object p1) {
    return '等待中央仓库中的 $p1。';
  }

  @override
  String get waitingForLocation => '正在等待您的位置…';

  @override
  String waitingReadyIn(Object p1) {
    return '等待中 · $p1 后准备好';
  }

  @override
  String get warning => '警告';

  @override
  String get weeklyVisit => '每周访问';

  @override
  String get welcomeBackTheDeletionOfYour => '欢迎回来！你的公司删除操作已取消。';

  @override
  String welcomeName(Object name) {
    return '欢迎，$name！';
  }

  @override
  String get welcomeToOpenres => '欢迎来到 OpenRes';

  @override
  String get whatTheGameTellsYouAbout => '游戏通知内容';

  @override
  String get whenTheStatusBarShowsThe => '显示状态栏时，地图会显示在它后面，而不是显示一条纯色区域。';

  @override
  String get whyAreYouReportingItA => '为什么举报这家公司？管理员会审核，且不会向该公司透露举报者身份。';

  @override
  String get workingItTakesItsInputsFrom => '运行中：从中央仓库取出原材料，并把产出的商品存回仓库。';

  @override
  String worth(Object p1) {
    return '价值 $p1';
  }

  @override
  String get you => '你';

  @override
  String get youAreUsingMoreElectricityThan => '你的耗电量超过了发电量';

  @override
  String get youCanLinkItAgainLater => '稍后可以重新绑定。公司必须保留另一种登录方式。';

  @override
  String youCanMoveAgainOn(Object p1) {
    return '你可以在 $p1 再次搬迁。';
  }

  @override
  String get youGotToday => '今日已获得';

  @override
  String get youHave => '你拥有';

  @override
  String youHave2(Object p1, Object p2) {
    return '你拥有 $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor => '你没有符合本次培训要求的主管';

  @override
  String get youMissedYesterdayYourStreakIs => '昨天虽然错过了，但连续签到仍有效。今天领取奖励即可保留。';

  @override
  String get youWillPay => '你将支付：';

  @override
  String get youWillReceive => '你将收到：';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return '园区允许的最大距离为 $p1 m：园区每升一级增加 100 m（园区 50 级为 5 km）。';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      '园区共有 50 级。每级升级都需要积分和仓库材料，并解锁新资源和工厂。每周至少一次进入 200 m 范围内访问园区：每漏访一周产量下降 10 %，最低保留 30 %。';

  @override
  String get yourCampusHighest => '你的园区已达到最高等级';

  @override
  String get yourCampusIsYourCompanyS2 =>
      '园区是公司的总部：由 7 个地块组成，从帐篷营地发展成企业园区。打开地图，在距离你 100 m 内像放置地块一样建造。';

  @override
  String get yourCampusIsYourHomeOn =>
      '园区是你在地图上的基地。移动地图，使准星停在你周围圆圈内想要的位置，然后滑动这里放置。';

  @override
  String get yourCampusMovesToThese72 =>
      '园区将迁往这 7 个地块。搬迁需要 24 小时。期间工厂暂停，地块继续生产；完成前随时可以取消。完成 30 天后才能再次搬迁。';

  @override
  String get yourCampusTakesThese7Hexes => '园区占用这 7 个地块。每月可搬迁一次。';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return '你的公司及全部数据（园区、地块、工厂、仓库）将在 $p1 天后删除。在此期间登录可取消删除。公司名称之后会重新开放注册。';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      '你的公司及全部数据（园区、地块、工厂、仓库）将立即删除。此操作无法撤销。公司名称之后会重新开放注册。';

  @override
  String get yourCompanyCardWithItsStats => '你的公司资料卡及统计信息';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return '你的公司已定于 $p1 删除。重新登录可取消删除。';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return '你的公司现已更名为 $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return '你的公司将在 $p1 删除。请在此前登录以取消删除。';
  }

  @override
  String get yourCreditsAreNotShownOn => '你的点数不会显示在顶部栏或地图上';

  @override
  String get yourHexesFillCentralStorageAround =>
      '你的地块会全天候向中央仓库输送资源。点击甜菜并出售一些。所有物品共用一个仓库容量，仓库满时生产停止，所以随着发展请及时升级。';

  @override
  String get yourLocation => '你的位置';

  @override
  String get yourPassword => '你的密码';

  @override
  String get yourPlants => '你的工厂';

  @override
  String get yours => '你的';

  @override
  String get zoomIn => '放大';

  @override
  String get zoomOut => '缩小';

  @override
  String nextVisitWithin(String duration) {
    return '下次访问需在 $duration 内完成';
  }

  @override
  String requiredAmount(String amount) {
    return '需要 $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name：成就';
  }

  @override
  String levelsCount(String count) {
    return '$count 个等级';
  }

  @override
  String get age => '年龄';

  @override
  String daysShort(String n) {
    return '$n 天';
  }

  @override
  String get overallRank => '总排名';

  @override
  String get hexesRank => '地块排名';

  @override
  String qualityShort(String q) {
    return '品 $q%';
  }

  @override
  String get newUpdateAvailable => '有新更新可用';

  @override
  String fastestRefreshRate(String hz) {
    return '以屏幕最高刷新率运行$hz。画面更流畅，但耗电更多。';
  }

  @override
  String newVersionReady(String app) {
    return 'Google Play 上已有新版 $app。立即更新，获取最新修复与功能。';
  }

  @override
  String get best => '最佳';

  @override
  String get thirtyDayBonus => '30 天奖励';

  @override
  String unlocksAtCampusLevel(String level) {
    return '在园区等级 $level 解锁';
  }

  @override
  String get sevenDayBonus => '7 天奖励';

  @override
  String get notifOrderFilled => '买单已成交';

  @override
  String get notifEducationDone => '培训完成';

  @override
  String get notifLeasesEnding => '租约将在 3 天内到期';

  @override
  String get notifCampusMoved => '园区已搬迁';

  @override
  String get notifStorageFilling => '中央仓库即将装满';

  @override
  String get notifStorageFull => '中央仓库已满';

  @override
  String get bestPriceOnly => '仅限最优价格';

  @override
  String upToPercentLess(Object pct) {
    return '最多减少 $pct %';
  }

  @override
  String get googleNotSetUpVersion => '当前应用版本尚未配置 Google 登录（错误 10）。';

  @override
  String get noConnectionGoogle => '无法连接 Google。请检查网络后重试。';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google 登录失败（$code），请重试。';
  }

  @override
  String get appleSignInFailed => '通过 Apple 登录失败。请重试。';

  @override
  String get signInFailed => '登录失败';

  @override
  String get couldNotReachServer => '无法连接服务器，请检查网络连接。';

  @override
  String serverError(String code) {
    return '服务器错误（$code）';
  }

  @override
  String get couldNotDoThat => '操作失败，请重试。';

  @override
  String get downToSystemPrice => '降至系统价格';

  @override
  String get reportReasonInsults => '侮辱、仇恨言论、脏话、嘲笑他人、色情用语或宣传言论';

  @override
  String get gameAlerts => '游戏提醒';

  @override
  String get solarFarm => '太阳能发电场';

  @override
  String get windFarm => '风力发电场';

  @override
  String get reasonOffensiveName => '冒犯性的公司名称';

  @override
  String get reasonCheating => '作弊';

  @override
  String get reasonCheatingDetail => '伪造位置、机器人或经营多家公司';

  @override
  String get reasonSomethingElse => '其他';

  @override
  String get reasonSomethingElseDetail => '需要管理员检查的其他问题';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已续租 $countString 份：每份 90 天',
      one: '已续租 1 份：每份 90 天',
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
      other: '取消 $countString 份租约',
      one: '取消 1 份租约',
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
      other: '已取消 $countString 份租约：返还 $refund',
      one: '已取消 1 份租约：返还 $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => '未知作者';

  @override
  String get gpsPrivacyText =>
      'OpenRes 在真实地图上进行，因此只在应用打开时使用位置信息：用于显示周边地图，并在勘探、建造或访问园区时核对距离。\n\n仅在执行这些操作时，位置才会发送到游戏服务器。位置数据绝不会用于广告或出售，应用关闭后也不会收集。其他玩家只能看到你放置的地块和园区，看不到你的实时位置。\n\n详情请见“更多 › 隐私政策”。';

  @override
  String get noSupervisorBase => '无主管：此地块按基础产量生产';

  @override
  String get supervisorAppointed => '已指派主管';

  @override
  String get supervisorWentBack => '主管已返回园区';

  @override
  String get startPlaying => '开始游戏';

  @override
  String get nothingHereYet => '这里暂时没有东西';

  @override
  String get heatmapClassic => '经典';

  @override
  String get heatmapCold => '冷色';

  @override
  String get heatmapContrast => '对比度';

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
      '将建造价格与租约费用相加，再除以每小时价值，即可计算回本所需时间。租约持续 2,160 小时，所以应争取远低于这一数字，因为出售商品还需缴税。';

  @override
  String get catRawOres => '原矿石';

  @override
  String get catForestry => '林业';

  @override
  String get catAgriculture => '农业';

  @override
  String get catLivestock => '畜牧业';

  @override
  String get catFish => '鱼类';

  @override
  String get catPower => '电力';

  @override
  String get groupRawMaterials => '原材料';

  @override
  String get groupProducts => '产品';

  @override
  String get groupSpecial => '特殊';

  @override
  String get achTitleCampus => '园区';

  @override
  String get achTitleAge => '老玩家';

  @override
  String get achTitleBalance => '大亨';

  @override
  String get achTitleValue => '最高分';

  @override
  String get achTitleHexes => '地主';

  @override
  String get achTitlePlants => '实业家';

  @override
  String get achTitleMasters => '学院';

  @override
  String get achTitleTantalum => '同位素猎人';

  @override
  String get achTitleDarkMatter => '暗物质';

  @override
  String get achTitleSurveys => '测量员';

  @override
  String get achTitleTrader => '商人';

  @override
  String get achTitleStorage => '仓库管理员';

  @override
  String get achTitleStreak => '忠实玩家';

  @override
  String get achDescCampus => '达到园区等级';

  @override
  String get achDescAge => '账号使用天数';

  @override
  String get achDescBalance => '账号余额';

  @override
  String get achDescValue => '公司价值';

  @override
  String get achDescHexes => '租赁的六边形地块';

  @override
  String get achDescPlants => '工厂总等级';

  @override
  String get achDescMasters => '拥有硕士学位的主管';

  @override
  String get achDescTantalum => '生产的钽-180m';

  @override
  String get achDescDarkMatter => '暗物质研究等级';

  @override
  String get achDescSurveys => '政府勘探次数';

  @override
  String get achDescTrader => '市场交易次数';

  @override
  String get achDescStorage => '中央仓库等级';

  @override
  String get achDescStreak => '每日奖励连续天数';

  @override
  String get achLabelCampus => '园区等级';

  @override
  String get achLabelAge => '天数';

  @override
  String get achLabelBalance => '信用点';

  @override
  String get achLabelValue => '价值';

  @override
  String get achLabelHexes => '六边形地块';

  @override
  String get achLabelPlants => '工厂等级';

  @override
  String get achLabelMasters => '硕士学位';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => '研究等级';

  @override
  String get achLabelSurveys => '勘探';

  @override
  String get achLabelTrader => '交易';

  @override
  String get achLabelStorage => '仓库等级';

  @override
  String get achLabelStreak => '连续天数';

  @override
  String get achTitleQuests => '任务达人';

  @override
  String get achDescQuests => '完成的每日任务';

  @override
  String get achLabelQuests => '任务';

  @override
  String get achTitleDeliveries => '快递员';

  @override
  String get achDescDeliveries => '完成的配送';

  @override
  String get achLabelDeliveries => '配送';

  @override
  String get achTitleSupplies => '照料者';

  @override
  String get achDescSupplies => '为员工补给,每填满一条进度条';

  @override
  String get achLabelSupplies => '填满的进度条';

  @override
  String get achTitleMoves => '游牧者';

  @override
  String get achDescMoves => '园区搬迁';

  @override
  String get achLabelMoves => '搬迁';

  @override
  String get achTitleBeta => '封闭测试玩家';

  @override
  String get achDescBeta => '参与过封闭测试';

  @override
  String get achTitleCredits => '片尾字幕';

  @override
  String get achDescCredits => '查看了图片致谢';

  @override
  String get achTitleLegal => '小字条款';

  @override
  String get achDescLegal => '阅读了使用条款和隐私政策';

  @override
  String get achTitlePolyglot => '多语言玩家';

  @override
  String get achDescPolyglot => '用游戏的每种语言玩过';

  @override
  String get achHiddenLabel => '隐藏成就';

  @override
  String get achBetaThanks => '感谢你参与封闭测试,帮助我们打造 OpenRes!';

  @override
  String get highestLevel => '（最高）';

  @override
  String get creditGroupFlags => '国旗和应用图标';

  @override
  String get creditGroupMapData => '地图数据';

  @override
  String get publicDomain => '公有领域';

  @override
  String get durExpired => '已到期';

  @override
  String durDaysHours(String days, String hours) {
    return '$days 天 $hours h';
  }

  @override
  String durDays(String days) {
    return '$days 天';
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
    return '$days 天 $hours 小时';
  }

  @override
  String leaseH(String hours) {
    return '$hours 小时';
  }

  @override
  String durMin(String min) {
    return '$min 分钟';
  }

  @override
  String durHours(String hours) {
    return '$hours 小时';
  }

  @override
  String get leaseRenewed90 => '租约已续期：90天';

  @override
  String buyFromSystemAt(String price) {
    return '以$price从系统购买';
  }

  @override
  String get creditGroupItems => '物品';

  @override
  String get creditGroupPlants => '工厂';

  @override
  String get creditGroupOperations => '业务';

  @override
  String get creditGroupLand => '土地';

  @override
  String get todaysQuests => '今日任务';

  @override
  String deliveredOfCount(String done, String total) {
    return '已交付 $done/$total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count 名主管';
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
      other: '$countString 个培训名额',
      one: '1 个培训名额',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return '为 $name 培训一名主管';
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
      other: '已固定 $countString 个标签页',
      one: '已固定 1 个标签页',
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
      other: '$countString 块租赁地将在 $days 天内到期',
      one: '1 块租赁地将在 $days 天内到期',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '已选择 $count 个';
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
      other: '$countString 个六边形地块',
      one: '1 个六边形地块',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '每小时 $amount';
  }

  @override
  String get iDontAgree => '我不同意';

  @override
  String streakAmount(String amount) {
    return ' · 连续天数：$amount';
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
      other: '租用 $countString 个新六边形地块',
      one: '租用 1 个新六边形地块',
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
      other: '进行 $countString 次政府勘测',
      one: '进行 1 次政府勘测',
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
      other: '建造或升级 $countString 座工厂',
      one: '建造或升级 1 座工厂',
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
      other: '派遣 $countString 名主管接受培训',
      one: '派遣 1 名主管接受培训',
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
      other: '在市场完成 $countString 笔交易',
      one: '在市场完成 1 笔交易',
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
      other: '续租 $countString 块六边形地块',
      one: '续租 1 块六边形地块',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => '访问你的园区';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '为地块指派 $countString 名主管',
      one: '为 1 块地块指派 1 名主管',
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
      other: '在市场发布 $countString 笔买单',
      one: '在市场发布 1 笔买单',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => '在距离园区至少 1 公里处进行勘测';

  @override
  String get questPlaceCampus => '放置你的园区';

  @override
  String surveysDist(String dist) {
    return '勘测 $dist';
  }

  @override
  String campusLevelReached(String level) {
    return '园区达到 $level 级！';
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
      other: ' 和$countString本书',
      one: ' 和1本书',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' / $unit';
  }

  @override
  String get restartForLanguage => '请重新启动应用，以使语言更改生效。';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
