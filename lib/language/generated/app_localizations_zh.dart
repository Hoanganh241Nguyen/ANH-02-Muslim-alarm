// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get week => '周';

  @override
  String get month => '月';

  @override
  String get lifetime => '总计';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote => '暂停手中的工作，为安拉留出时间。';

  @override
  String get prayerAlarmDefaultName => '礼拜';

  @override
  String productUnavailable(Object id) {
    return '商品 $id 暂不可购买。';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId 购买成功！';
  }

  @override
  String purchaseRestored(Object productId) {
    return '已恢复 $productId 的购买！';
  }

  @override
  String daysCount(Object count) {
    return '$count 天';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return '即将到来：$prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return '距麦加：$distance 公里';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes 分钟后提醒我';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName 的时间到了';
  }

  @override
  String roundValue(Object round) {
    return '轮次：$round';
  }

  @override
  String selectedLanguage(Object language) {
    return '已选择$language';
  }

  @override
  String juzNumber(Object juz) {
    return '第 $juz 卷';
  }

  @override
  String pageNumber(Object page) {
    return '第 $page 页';
  }

  @override
  String hizbNumber(Object hizb) {
    return '第 $hizb 希兹布';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName：第 $verse 节';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count 节';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah 编号：$ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total 段 Ayah';
  }

  @override
  String get selectSurah => '选择章节';

  @override
  String get meccan => '麦加章';

  @override
  String get medinan => '麦地那章';

  @override
  String levelNumber(Object level) {
    return '等级 $level';
  }

  @override
  String get surahAlBaqarah2238 => '（黄牛章 2:238）';

  @override
  String get text1juz => '1 卷';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 页';

  @override
  String get text100dhikr => '100 次齐克尔';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 页';

  @override
  String get text28cclearsky => '28°C - 晴朗';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 页';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => '关于';

  @override
  String get aboutQuranPro => '关于 Quran Pro';

  @override
  String get activity => '活动';

  @override
  String get adIsLoadingPleaseTryAgainSoon => '广告加载中，请稍后再试。';

  @override
  String get addCustomDhikr => '添加自定义齐克尔';

  @override
  String get addCustomDhikr2 => '添加自定义齐克尔';

  @override
  String get addDhikr => '添加齐克尔';

  @override
  String get adjustPosition => '调整位置';

  @override
  String get afternoon => '下午';

  @override
  String get alMasjidAlHaram => '禁寺';

  @override
  String get alhamdulillahiRabbilAlamin => '艾利哈姆杜·利拉希·拉比勒·阿莱敏';

  @override
  String get alignedToQibla => '已对准朝向';

  @override
  String get allPraiseIsDueToAllah => '一切赞颂全归安拉';

  @override
  String get allPremiumFeaturesAtADiscountedPrice => '以优惠价获得全部高级功能';

  @override
  String get allInOneQuranApp => '一站式《古兰经》应用';

  @override
  String get allahIsSufficientForMeThereIsNo => '安拉于我已足够，除他外别无主宰';

  @override
  String get allahIsTheGreatest => '安拉至大';

  @override
  String get allahuAkbar => '安拉乎·艾克拜尔';

  @override
  String get allahummaSalliAlaMuhammad => '安拉乎曼·索里·阿俩·穆罕默德';

  @override
  String get allowLocationPermissionOrTapRetryToUse => '请允许定位权限，或点击重试以使用备用时间表。';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      '允许通知，以接收礼拜时间和每日提醒。';

  @override
  String get allowTheAppToRunInTheBackground => '允许应用在后台运行';

  @override
  String get app => '应用';

  @override
  String get arabic => '阿拉伯语';

  @override
  String get asr => '晡礼';

  @override
  String get auzuBillahiMinAshShaytanirRajim => '阿乌祖·比拉希·敏·舍团尼·拉吉姆';

  @override
  String get avg => '平均';

  @override
  String get ayah => '阿耶';

  @override
  String get batteryOptimization => '电池优化';

  @override
  String get beautifulWidgets => '精美小组件';

  @override
  String get bestValue => '最超值';

  @override
  String get blackOnyx => '黑玛瑙';

  @override
  String get bookmarks => '书签';

  @override
  String get brightIvoryInterface => '明亮的象牙白界面';

  @override
  String get calculatingDistance => '正在计算距离…';

  @override
  String get calibrateYourDirection => '校准你的方向';

  @override
  String get cancel => '取消';

  @override
  String get change => '更改';

  @override
  String get changeTasbihMode => '更改泰斯比哈模式？';

  @override
  String get chooseDhikr => '选择齐克尔';

  @override
  String get chooseDisplayLanguage => '选择显示语言';

  @override
  String get chooseTheme => '选择主题';

  @override
  String get chooseYourPreferredLanguage => '选择你偏好的语言';

  @override
  String get clickOrSwipeToCount => '点击或滑动计数';

  @override
  String get close => '关闭';

  @override
  String get closeCustomGoal => '关闭自定义目标';

  @override
  String get completeAtLeast33Dhikr => '至少完成 33 次齐克尔';

  @override
  String get connectYourHeartWithTheHolyQuran => '让你的心与《古兰经》相连。';

  @override
  String get continueReading => '继续阅读';

  @override
  String get countsPerRound => '每轮计数';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      '用精工雕琢的灵性宝石打造你的收藏。';

  @override
  String get current => '当前';

  @override
  String get current2 => '当前';

  @override
  String get currentLocationToMecca => '当前位置到麦加';

  @override
  String get currentProgressWillResetForTheNewMode => '当前进度将为新模式重置。';

  @override
  String get currentStreak => '当前连续天数';

  @override
  String get custom => '自定义';

  @override
  String get customDhikr => '自定义齐克尔';

  @override
  String get customGoal => '自定义目标';

  @override
  String get customPrayerSounds => '自定义礼拜提示音';

  @override
  String get dailyGoal => '每日目标';

  @override
  String get dailyQuests => '每日任务';

  @override
  String get dailyQuranReminder => '每日《古兰经》提醒';

  @override
  String get dailyReminders => '每日提醒';

  @override
  String get dailyTasbih => '每日泰斯比哈';

  @override
  String get dark => '深色';

  @override
  String get dawn => '黎明';

  @override
  String get debug => '调试';

  @override
  String get dhikr => '齐克尔';

  @override
  String get dhikrActivity => '齐克尔活动';

  @override
  String get dhuAlHijjah => '都尔黑哲';

  @override
  String get dhuAlQadah => '都尔喀尔德';

  @override
  String get dhuhr => '晌礼';

  @override
  String get direction => '方向';

  @override
  String get disableBatteryOptimization => '关闭电池优化';

  @override
  String get disableOptimization => '关闭优化';

  @override
  String get distance => '距离';

  @override
  String get e => '东';

  @override
  String get eGHasbunallah => '例如：哈斯本安拉';

  @override
  String get east => '东';

  @override
  String get enableAutoStart => '开启自启动';

  @override
  String get enableNotifications => '开启通知';

  @override
  String get notificationsEnabled => '通知已开启';

  @override
  String get enableReminders => '开启提醒';

  @override
  String get english => '英语';

  @override
  String get enterYourName => '输入你的名字';

  @override
  String get equipped => '已装备';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      '为更好的《古兰经》体验，提供你所需的一切。';

  @override
  String get fajr => '晨礼';

  @override
  String get feedback => '反馈';

  @override
  String get first => '首次';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      '为获得最准确的结果，请将手机放平并远离磁性物体。';

  @override
  String get free => '免费';

  @override
  String get fullBundle => '完整套装';

  @override
  String get getAnAdFreeExperienceForever => '永久享受无广告体验';

  @override
  String get getRemindedToReadAndStayConsistent => '获得诵读提醒，坚持不间断。';

  @override
  String get getStarted => '开始使用';

  @override
  String get gloryAndPraiseBeToAllah => '赞主清净，赞颂归主';

  @override
  String get gloryBeToAllah => '赞主清净';

  @override
  String get gloryBeToAllahTheMagnificent => '赞伟大的安拉清净';

  @override
  String get goToHome => '返回首页';

  @override
  String get goldenEngraved => '金雕';

  @override
  String get greenJade => '绿翡翠';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => '越南河内';

  @override
  String get haptic => '触感振动';

  @override
  String get hasanatHub => '善功中心';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => '哈斯比安拉乎·俩伊俩罕·印拉·胡瓦';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => '首页';

  @override
  String get howYourDataIsHandled => '你的数据如何被处理';

  @override
  String get iSeekForgivenessFromAllah => '我向安拉求恕饶';

  @override
  String get iSeekRefugeInAllahFromTheAccursed => '我求安拉护佑，远离被弃绝的恶魔';

  @override
  String get immediateAlerts => '即时提醒';

  @override
  String get inTheNameOfAllah => '奉安拉之名';

  @override
  String get indeedWeBelongToAllahAndToHim => '我们确是安拉的，我们必将归于他';

  @override
  String get innaLillahiWaInnaIlayhiRajiun => '印那·利拉希·瓦印那·伊莱希·拉吉温';

  @override
  String get isha => '宵礼';

  @override
  String get jumadaAlAwwal => '主马达·敖外鲁';

  @override
  String get jumadaAlThani => '主马达·阿黑尔';

  @override
  String get juz => '卷';

  @override
  String get juz2 => '卷';

  @override
  String get keepAdhanAlarmsReliable => '让邦克提醒保持可靠';

  @override
  String get keepItUpYouReDoingGreat => '继续保持！你做得很棒。';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp => '即使应用已关闭，邦克提醒依然准时可靠。';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => '俩豪来·瓦俩·顾瓦泰·印俩·比拉希';

  @override
  String get laIlahaIllallah => '俩伊俩罕·印兰拉乎';

  @override
  String get language => '语言';

  @override
  String get lapisLazuli => '青金石';

  @override
  String get last7Days => '最近 7 天';

  @override
  String get later => '稍后';

  @override
  String get letSBeginYourBeautifulJourneyWithThe => '让我们开启与《古兰经》的美好旅程。';

  @override
  String get letSPersonalizeYourExperience => '让我们个性化\n你的体验';

  @override
  String get light => '浅色';

  @override
  String get lightMode => '浅色模式';

  @override
  String get listenToOrReadAnyAyahToday => '今天聆听或诵读任意一节阿耶';

  @override
  String get locating => '正在定位…';

  @override
  String get location => '位置';

  @override
  String get locationPermissionsAreDenied => '定位权限被拒绝';

  @override
  String get locationPermissionsArePermanentlyDenied => '定位权限已被永久拒绝。';

  @override
  String get locationServicesAreDisabled => '定位服务已关闭。';

  @override
  String get longestStreak => '最长连续天数';

  @override
  String get maghrib => '昏礼';

  @override
  String get maybeLater => '以后再说';

  @override
  String get meccaSaudiArabia => '沙特阿拉伯麦加';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => '我的主啊，求你恕饶与慈悯';

  @override
  String get myLordIAmInNeedOfWhatever => '我的主啊，你降下的任何福泽，我都需要';

  @override
  String get myLordIncreaseMeInKnowledge => '我的主啊，求你增加我的知识';

  @override
  String get myLordMakeItEasyAndDoNot => '我的主啊，求你使它容易，不要使它艰难';

  @override
  String get n => '北';

  @override
  String get nameOptional => '名字（可选）';

  @override
  String get next => '下一步';

  @override
  String get nextDhikr => '下一个齐克尔';

  @override
  String get nextPrayer => '下一次礼拜';

  @override
  String get night => '夜间';

  @override
  String get nightEmeraldInterface => '夜间翡翠绿界面';

  @override
  String get noBookmarksYet => '还没有书签';

  @override
  String get noon => '正午';

  @override
  String get north => '北';

  @override
  String get northeast => '东北';

  @override
  String get northwest => '西北';

  @override
  String get notificationsAlarm => '通知与闹钟';

  @override
  String get notificationsForPrayerTimes => '礼拜时间的通知';

  @override
  String get oAllahSendBlessingsUponMuhammad => '主啊，求你赐福于穆罕默德';

  @override
  String get oEverLivingOSustainer => '永活的主啊，维护万物的主啊';

  @override
  String get openAutoStart => '打开自启动';

  @override
  String get optimizeAdhanPerformance => '优化邦克播报性能';

  @override
  String get ourLordGrantUsGoodInThisWorld => '我们的主啊，求你在今世赏赐我们美好';

  @override
  String get page => '页';

  @override
  String get pearl => '珍珠';

  @override
  String get personalizeYourAdhanNotifications => '个性化你的邦克通知';

  @override
  String get praiseBeToAllahLordOfTheWorlds => '一切赞颂全归安拉，众世界的主';

  @override
  String get prayerAlarms => '礼拜闹钟';

  @override
  String get prayerSchedule => '礼拜时间表';

  @override
  String get prayerTimeNotifications => '礼拜时间通知';

  @override
  String get prayerTimesAreLoading => '正在加载礼拜时间';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      '礼拜时间、朝向、诵读《古兰经》与泰斯比哈，尽在一个每日伴侣。';

  @override
  String get prayerQuranQibla => '礼拜 • 古兰经 • 朝向';

  @override
  String get premiumThemes => '高级主题';

  @override
  String get preparingYourSpiritualJourney => '正在准备你的心灵之旅…';

  @override
  String get previousDhikr => '上一个齐克尔';

  @override
  String get privacyChoices => '隐私选项';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get qibla => '朝向';

  @override
  String get qiblaFinder => '朝向查找';

  @override
  String get qiblaMap => '朝向地图';

  @override
  String get quran => '古兰经';

  @override
  String get quranPlayback => '《古兰经》播放';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro 将礼拜时间、朝向、诵读《古兰经》与泰斯比哈汇聚于一个简洁的每日伴侣。';

  @override
  String get quranProPreferences => 'Quran Pro 偏好设置';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro 将引导设置与进度偏好保存在本设备上。我们可能使用分析数据来提升稳定性与质量。';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro 将你的泰斯比哈进度保存在本设备上。我们可能使用分析数据来提升应用稳定性与产品质量。';

  @override
  String get quranRecitation => '《古兰经》诵读';

  @override
  String get rabbanaAtinaFidDunyaHasanah => '拉巴纳·阿提那·菲敦亚·哈桑奈';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      '拉比·因尼·利马·安宰勒塔·伊莱亚·敏·海林·法基尔';

  @override
  String get rabbiYassirWaLaTuassir => '拉比·雅西尔·瓦俩·图阿西尔';

  @override
  String get rabbiZidniIlma => '拉比·齐德尼·伊勒曼';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin => '拉比格菲尔·瓦尔罕·瓦安塔·海鲁尔·拉希敏';

  @override
  String get rabiAlAwwal => '赖比尔·敖外鲁';

  @override
  String get rabiAlThani => '赖比尔·阿黑尔';

  @override
  String get rateApp => '评价应用';

  @override
  String get rateQuranPro => '评价 Quran Pro';

  @override
  String get readListen => '阅读与聆听';

  @override
  String get readTheQuranWithBeautifulRecitations => '在优美的诵读声中研读《古兰经》。';

  @override
  String get recent => '最近';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei => '推荐小米、OPPO、vivo 和华为用户开启';

  @override
  String get redCarnelian => '红玉髓';

  @override
  String get remindMeAt => '提醒时间';

  @override
  String get removeAds => '去除广告';

  @override
  String get requestingLocationPermission => '正在请求定位权限…';

  @override
  String get reset => '重置';

  @override
  String get retry => '重试';

  @override
  String get returnToCompass => '返回指南针';

  @override
  String get s => '南';

  @override
  String get save => '保存';

  @override
  String get saveGoal => '保存目标';

  @override
  String get searchSurahNumberArabic => '搜索苏拉、编号、阿拉伯文…';

  @override
  String get searchSurah => '搜索苏拉…';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get selectTheThemeYouLike => '选择你喜欢的主题';

  @override
  String get selectYourBead => '选择你的念珠';

  @override
  String get shop => '商店';

  @override
  String get shopCustomization => '商店与个性化';

  @override
  String get sound => '声音';

  @override
  String get south => '南';

  @override
  String get southeast => '东南';

  @override
  String get southwest => '西南';

  @override
  String get specialOccasionsAndMore => '特殊节日及更多';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction => '正式版上架后将开放商店评分。';

  @override
  String get subhanallahiWaBihamdihi => '苏布哈南拉希·瓦比哈姆迪希';

  @override
  String get subhanallahilAzim => '苏布哈南拉希·阿最姆';

  @override
  String get sunset => '日落';

  @override
  String get supportQuranProOnTheStore => '在商店中支持 Quran Pro';

  @override
  String get surah => '苏拉';

  @override
  String get tasbih => '念珠';

  @override
  String get tasbihSettings => '泰斯比哈设置';

  @override
  String get tellUsWhatToImprove => '告诉我们需要改进什么';

  @override
  String get termsOfUse => '使用条款';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      '感谢你使用 Quran Pro。正式版上架后将开放商店评分。';

  @override
  String get thereIsNoDeityExceptAllah => '万物非主，唯有安拉';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough => '无能无力，全凭安拉';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour => '这有助于我们定制提醒并记录你的进度。';

  @override
  String get tigerSEye => '虎眼石';

  @override
  String get today => '今天';

  @override
  String get total => '总计';

  @override
  String get totalHasanat => '善功总计';

  @override
  String get trackProgress => '记录进度';

  @override
  String get trackYourReadingAndAchievements => '记录你的诵读与成就。';

  @override
  String get tryAgain => '重试';

  @override
  String get undo => '撤销';

  @override
  String get unlockAllAppThemesAndCustomizations => '解锁全部应用主题与个性化选项';

  @override
  String get usageGuidelines => '使用准则';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      '请怀着敬意使用 Quran Pro，用于个人功修、学习和每日的伊斯兰生活。';

  @override
  String get viewAll => '查看全部';

  @override
  String get w => '西';

  @override
  String get welcome => '欢迎';

  @override
  String get west => '西';

  @override
  String get yaHayyuYaQayyum => '雅·哈伊尤·雅·盖尤姆';

  @override
  String get youReAllSet => '一切就绪！';

  @override
  String get yourProgress => '你的进度';

  @override
  String get continueLabel => '继续';

  @override
  String get amethyst => '紫水晶';

  @override
  String get indonesian => '印尼语';

  @override
  String get turkish => '土耳其语';

  @override
  String get vietnamese => '越南语';

  @override
  String get turquoise => '绿松石';

  @override
  String get wood => '木质';

  @override
  String get left => '剩余';

  @override
  String get stayInspiredOnYourHomeScreen => '在主屏幕上获得灵感。';

  @override
  String get settings => '设置';

  @override
  String get rounds => '轮';

  @override
  String get prayerRemindersFullScreenAlarm => '礼拜提醒和全屏闹钟';

  @override
  String get holyMessage => '每日提醒';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => '所有应用设置集中在此';

  @override
  String get aboutQuranProDescription => '礼拜时间、朝向、Quran 阅读与 Tasbih，一个应用陪伴每一天。';

  @override
  String get feedbackDescription =>
      '请将反馈发送至 support@quranpro.app。您的建议有助于改进礼拜、Quran、朝向和 Tasbih。';

  @override
  String get stopAudio => '停止音频';

  @override
  String get previousAyah => '上一节 Ayah';

  @override
  String get nextAyah => '下一节 Ayah';

  @override
  String get reminderRing => '开启声音';

  @override
  String get reminderVibrate => '仅振动';

  @override
  String get reminderSilent => '关闭';

  @override
  String get darkMode => '深色模式';

  @override
  String get unlimited => '无限制';

  @override
  String get skip => '跳过';

  @override
  String get productUnavailableFriendly => '该商品暂时不可用，请稍后重试。';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get calibratingCompass => '正在校准… 请将手机画 8 字';

  @override
  String get estimatedLocation => '估计位置';

  @override
  String get exploreMore => '探索';

  @override
  String get dailyToolkit => '每日伊斯兰工具';

  @override
  String get toolkitMore => '更多';

  @override
  String get toolDescQibla => 'Find the exact Qibla direction anywhere';

  @override
  String get toolDescNames => 'Learn the 99 beautiful names and their meanings';

  @override
  String get toolDescQuran => 'Read, listen and reflect on the Quran every day';

  @override
  String get toolDescCalendar => 'Hijri dates and Islamic events at a glance';

  @override
  String get toolDescTasbih => 'Count your daily dhikr with ease';

  @override
  String get toolDescMessage => 'Open today\'s sacred message and reminder';

  @override
  String get toolDescGallery => 'Beautiful Islamic cards to save and share';

  @override
  String get toolDescAzkar => 'Morning and evening remembrance';

  @override
  String get toolDescKhatm => 'Plan and finish a complete Quran reading';

  @override
  String get toolDescZakat => 'Calculate the zakat you owe in seconds';

  @override
  String get toolDescGuide => 'Step-by-step wudu and prayer guide';

  @override
  String get toolDescQada => 'Track and make up missed prayers';

  @override
  String get toolDescRamadan => 'Suhoor, iftar and your Ramadan days';

  @override
  String get toolDescFasting => 'Track voluntary and obligatory fasts';

  @override
  String get toolGroupPrayer => 'Prayer';

  @override
  String get toolGroupQuran => 'Quran';

  @override
  String get toolGroupDaily => 'Daily';

  @override
  String get toolGroupUtilities => 'Utilities';

  @override
  String get namesOfAllah => '真主的 99 个尊名';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => '搜索名称或含义';

  @override
  String get noNamesFound => '未找到名称';

  @override
  String get islamicCalendar => '伊斯兰历';

  @override
  String get hijriCalendarSubtitle => 'Hijri 日期与伊斯兰节日';

  @override
  String get upcomingIslamicEvents => '即将到来的节日';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天后',
      one: '明天',
      zero: '今天',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => '伊斯兰新年';

  @override
  String get eventAshura => '阿舒拉日';

  @override
  String get eventMawlid => '圣纪节';

  @override
  String get eventIsraMiraj => '夜行与登霄节';

  @override
  String get eventMidShaban => '沙阿班月中夜';

  @override
  String get eventRamadanStart => 'Ramadan 开始';

  @override
  String get eventLaylatAlQadr => '功德夜（Laylat al-Qadr）';

  @override
  String get eventEidAlFitr => '开斋节';

  @override
  String get eventArafah => '阿拉法特日';

  @override
  String get eventEidAlAdha => '宰牲节';

  @override
  String get hijriDateNote => 'Hijri 日期为推算所得（乌姆库拉历），可能与您当地的见月结果相差一天。';

  @override
  String get calendarHijri => '伊斯兰历';

  @override
  String get calendarGregorian => '公历';

  @override
  String get holyMessageText1 => '你们中最优秀的人，是品行和性情最好的人。（Sahih Bukhari）';

  @override
  String get holyMessageText2 => '真主不看你们的外貌和财产，而是看你们的内心和行为。（Muslim）';

  @override
  String get holyMessageText3 => '真主最喜爱的功修，是最持之以恒的，即使很少。（Bukhari）';

  @override
  String get holyMessageText4 => '仁慈是信仰的标志，不仁慈的人没有信仰。（Muslim）';

  @override
  String get holyMessageText5 => '要么说好话，要么保持沉默。（Bukhari）';

  @override
  String get aboutTagline => '您每日的礼拜、Quran 与记念真主的伴侣。';

  @override
  String get aboutFeaturesTitle => '功能一览';

  @override
  String get aboutFeaturePrayerTitle => '礼拜时间与 Adhan';

  @override
  String get aboutFeaturePrayerBody => '根据您的位置提供准确时间，并有全屏 Adhan 闹钟。';

  @override
  String get aboutFeatureQiblaTitle => '朝向指引';

  @override
  String get aboutFeatureQiblaBody => '无论身在何处，指南针都指向天房。';

  @override
  String get aboutFeatureQuranTitle => '阅读 Quran';

  @override
  String get aboutFeatureQuranBody => '全部 114 章，并有书签方便您从上次读到的地方继续。';

  @override
  String get aboutFeatureTasbihTitle => '数字 Tasbih';

  @override
  String get aboutFeatureTasbihBody => '轻点一下即可计数您的赞念。';

  @override
  String get aboutFeatureNamesTitle => '99 个尊名与伊斯兰历';

  @override
  String get aboutFeatureNamesBody => 'Asma ul-Husna、Hijri 日期与伊斯兰节日。';

  @override
  String get aboutFeatureReminderTitle => '每日提醒与连续记录';

  @override
  String get aboutFeatureReminderBody => '每天一段圣训，连续记录帮助您持之以恒。';

  @override
  String get prayerTracker => '礼拜记录';

  @override
  String get prayerTrackerSubtitle => '礼完拜后标记';

  @override
  String prayedToday(int count) {
    return '今日已礼 $count/5 次';
  }

  @override
  String markAsPrayed(String prayer) {
    return '将 $prayer 标记为已礼';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer 时间未到';
  }

  @override
  String get tapTimelineToMark => '点击上方的礼拜时间进行标记';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer 已标记为已礼（+10 hasanat）';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续 $count 天',
      one: '连续 1 天',
      zero: '暂无连续记录',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => '完成率';

  @override
  String get totalPrayersLogged => '已记录礼拜';

  @override
  String get todayPrayers => '今天';

  @override
  String get fullDayStreakHint => '五次礼拜全部标记的日子才计入连续记录。';

  @override
  String get paywallTitle => 'Quran Pro 高级版';

  @override
  String get paywallSubtitle => '没有广告干扰，专心于您的敬拜。';

  @override
  String get paywallChoosePlan => '选择您的方案';

  @override
  String paywallContinue(String price) {
    return '继续 · $price';
  }

  @override
  String get paywallOneTimeNote => '一次性付款，非订阅。';

  @override
  String get paywallBenefitNoAds => '所有页面无广告';

  @override
  String get paywallBenefitFocus => '不受打扰地阅读 Quran 和礼拜';

  @override
  String get paywallBenefitLifetime => '一次付费，永久使用';

  @override
  String get paywallBenefitSupport => '支持 Quran Pro 的后续更新';

  @override
  String get paywallLifetime => '终身';

  @override
  String get periodModeTitle => '经期模式';

  @override
  String get periodModeOff => '在不礼拜的日子暂停记录，连续记录会保留。';

  @override
  String periodModeOn(String date) {
    return '自 $date 起开启。这些日子不会中断连续记录。';
  }

  @override
  String get periodExcusedDay => '免礼';

  @override
  String get periodLongPressHint => '长按日期可将其标记为免礼日。';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody => '今天是星期五：准备好参加 Jumu\'ah，并诵读 Surah Al-Kahf。';

  @override
  String get fridayReminderSetting => '星期五提醒';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah 与 Surah Al-Kahf，星期五 10:00';

  @override
  String get azkarMorning => '早晨 Azkar';

  @override
  String get azkarEvening => '傍晚 Azkar';

  @override
  String get azkarMorningReminderBody => '以早晨的赞念开启新的一天。';

  @override
  String get azkarEveningReminderBody => '傍晚赞念的时间到了。';

  @override
  String get azkarReminderSetting => 'Azkar 提醒';

  @override
  String get azkarReminderSettingSubtitle => '早晨 7:00 和傍晚 17:00';

  @override
  String get islamicRemindersChannel => '伊斯兰提醒';

  @override
  String get addHomeWidget => '添加主屏幕小部件';

  @override
  String get addHomeWidgetSubtitle => '下一次礼拜与倒计时一目了然';

  @override
  String get addHomeWidgetUnsupported =>
      '您的桌面不支持从应用内添加小部件。请长按主屏幕，打开小部件并选择 Quran Pro。';

  @override
  String get countdownNotification => '通知栏倒计时';

  @override
  String get countdownNotificationSubtitle => '在通知栏中显示下一次礼拜和剩余时间';

  @override
  String get azkarTitle => 'Duas 与 Azkar';

  @override
  String get azkarSubtitle => '来自 Hisn al-Muslim 的每日赞念';

  @override
  String azkarCount(int count) {
    return '$count 条 azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '重复 $count×';
  }

  @override
  String get azkarTapToCount => '点击卡片计数';

  @override
  String get azkarDone => '完成';

  @override
  String get azkarAllDone => '全部完成。愿真主接受您的功修。';

  @override
  String get azkarReset => '重新开始';

  @override
  String azkarSource(String source) {
    return '出处：$source';
  }

  @override
  String get azkarCatMorning => '早晨';

  @override
  String get azkarCatEvening => '傍晚';

  @override
  String get azkarCatAfterPrayer => '礼拜后';

  @override
  String get azkarCatSleep => '睡前';

  @override
  String get azkarCatWaking => '醒来时';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => '清真寺';

  @override
  String get azkarCatHome => '出门与回家';

  @override
  String get azkarCatFood => '用餐';

  @override
  String get azkarCatTravel => '旅行';

  @override
  String get azkarCatDistress => '忧虑与困难';

  @override
  String get azkarCatForgiveness => '求饶恕';

  @override
  String get azkarCatPraise => '赞颂真主';

  @override
  String get widgetPromptTitle => '在主屏幕查看礼拜时间';

  @override
  String get widgetPromptBody => '无需打开应用，即可查看下一次礼拜和实时倒计时。';

  @override
  String get widgetPromptAdd => '添加小部件';

  @override
  String get widgetPromptLater => '以后再说';

  @override
  String get khatmTitle => 'Khatm 计划';

  @override
  String get khatmSubtitle => '按计划读完整部 Quran';

  @override
  String get khatmChoosePlan => '读完 Quran 的天数';

  @override
  String khatmDays(int days) {
    return '$days 天';
  }

  @override
  String get khatmStart => '开始计划';

  @override
  String get khatmToday => '今日阅读';

  @override
  String khatmPages(int from, int to) {
    return '第 $from – $to 页';
  }

  @override
  String get khatmMarkDone => '我已读完今日部分';

  @override
  String get khatmTodayDone => '今日部分已完成';

  @override
  String khatmProgress(int page) {
    return '$page / 604 页';
  }

  @override
  String khatmDaysLeft(int days) {
    return '还剩 $days 天';
  }

  @override
  String get khatmCurrentPage => '已读页数';

  @override
  String get khatmFinished => '您读完了 Quran！愿真主接受。';

  @override
  String get khatmStartAgain => '开始新的 Khatm';

  @override
  String khatmCompleted(int count) {
    return '已完成 Khatm：$count';
  }

  @override
  String get khatmChangePlan => '更改计划';

  @override
  String get qadaTitle => 'Qada 礼拜';

  @override
  String get qadaSubtitle => '记录需要补礼的漏礼';

  @override
  String qadaOwedTotal(int count) {
    return '需补礼 $count 次';
  }

  @override
  String qadaMadeUp(int count) {
    return '已补 $count 次';
  }

  @override
  String get qadaMakeUp => '补了一次';

  @override
  String get qadaEstimate => '添加漏礼天数';

  @override
  String get qadaEstimateHint => '每天添加每种礼拜各一次';

  @override
  String get qadaDaysField => '天数';

  @override
  String get qadaAdd => '添加';

  @override
  String khatmPerDay(int pages) {
    return '每天约 $pages 页';
  }

  @override
  String get zakatTitle => 'Zakat 计算器';

  @override
  String get zakatSubtitle => '超过 nisab 的储蓄的 2.5%';

  @override
  String get zakatAssets => '您的资产';

  @override
  String get zakatCash => '现金与银行存款';

  @override
  String get zakatGoldGrams => '黄金（克）';

  @override
  String get zakatSilverGrams => '白银（克）';

  @override
  String get zakatInvestments => '投资与商品';

  @override
  String get zakatReceivables => '他人欠您的钱';

  @override
  String get zakatDebts => '当前到期债务';

  @override
  String get zakatPrices => '今日价格（每克）';

  @override
  String get zakatGoldPrice => '黄金价格';

  @override
  String get zakatSilverPrice => '白银价格';

  @override
  String get zakatNisabBasis => 'Nisab 依据';

  @override
  String get zakatGoldNisab => '黄金（85 克）';

  @override
  String get zakatSilverNisab => '白银（595 克）';

  @override
  String get zakatNetWealth => '应课 Zakat 财富';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => '应缴 Zakat';

  @override
  String get zakatBelowNisab => '低于 nisab：无需缴纳 zakat。';

  @override
  String get zakatNeedPrice => '请输入黄金或白银价格以计算 nisab。';

  @override
  String get zakatDisclaimer => 'Zakat 针对持有满一个太阴年的财富。特殊情况请咨询学者。';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor、Iftar 与您的斋戒';

  @override
  String ramadanDaysUntil(int days) {
    return '距离 Ramadan 还有 $days 天';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan 第 $day 天';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor 结束';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => '距 Iftar';

  @override
  String get ramadanUntilSuhoor => '距 Suhoor 结束';

  @override
  String get ramadanFastLog => '我的斋戒';

  @override
  String ramadanFastCount(int count, int total) {
    return '已斋戒 $count / $total 天';
  }

  @override
  String get ramadanFastHint => '点击某一天将其标记为已斋戒。';

  @override
  String get ramadanSuhoorReminder => 'Suhoor 提醒';

  @override
  String get ramadanSuhoorReminderSubtitle => 'Ramadan 期间 Fajr 前 45 分钟';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor 时间到了';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr 时间为 $time。请在此之前饮食。';
  }

  @override
  String get ramadanNeedLocation => 'Suhoor 和 Iftar 需要礼拜时间。';

  @override
  String get ramadanDuaIftar => 'Iftar 时的 Dua';

  @override
  String get azkarCatIftar => '开斋';

  @override
  String get azkarCatQForgiveness => 'Forgiveness';

  @override
  String get azkarCatQRepentance => 'Repentance';

  @override
  String get azkarCatQMercy => 'Mercy';

  @override
  String get azkarCatQReverence => 'Steadfast faith';

  @override
  String get azkarCatQFamily => 'Spouse & children';

  @override
  String get azkarCatQParents => 'Parents';

  @override
  String get azkarCatQPatience => 'Patience & hardship';

  @override
  String get azkarCatQJustice => 'Justice & protection';

  @override
  String get azkarCatQRizq => 'Provision (rizq)';

  @override
  String get azkarCatQKnowledge => 'Knowledge';

  @override
  String get azkarCatQDaily => 'Everyday duas';

  @override
  String get azkarQuranDuas => 'Duas from the Quran';

  @override
  String get azkarQuranDuasNote =>
      'Supplications of the prophets and believers, word for word from the Quran.';

  @override
  String get verseOfTheDay => '每日 Ayah';

  @override
  String get shortcutsNow => '现在';

  @override
  String get shortcutKhatmToday => '今日 Quran 阅读';

  @override
  String get shortcutStartKhatm => '规划 Khatm';

  @override
  String get hifzTitle => '背诵';

  @override
  String get hifzSubtitle => '重复 Ayah，直到记住为止';

  @override
  String hifzRange(int from, int to) {
    return '第 $from – $to 节 Ayah';
  }

  @override
  String get hifzRepeatEach => '重复每节 Ayah';

  @override
  String get hifzRounds => '重复整个范围';

  @override
  String get hifzEndless => '直到我停止';

  @override
  String get hifzHideText => '隐藏阿拉伯文';

  @override
  String get hifzHideTextHint => '点击 Ayah 自我检查';

  @override
  String get hifzStart => '开始背诵';

  @override
  String get hifzStop => '停止';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · 第 $round 轮';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu 与礼拜指南';

  @override
  String get guideSubtitle => '一步一步来';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => '礼拜';

  @override
  String get guideNote => '遵循常见的逊尼派做法。各学派在细节上有所不同，请遵循您所学的方法。';

  @override
  String guideStep(int n) {
    return '第 $n 步';
  }

  @override
  String get wudu1T => '意念与 Bismillah';

  @override
  String get wudu1B => '在心中立意做 wudu，然后念 Bismillah。';

  @override
  String get wudu2T => '洗双手';

  @override
  String get wudu2B => '将双手洗至手腕，共三次，指缝也要洗到。';

  @override
  String get wudu3T => '漱口';

  @override
  String get wudu3B => '将水含入口中，漱动后吐出，共三次。';

  @override
  String get wudu4T => '清洗鼻腔';

  @override
  String get wudu4B => '用右手吸水入鼻，用左手擤出，共三次。';

  @override
  String get wudu5T => '洗脸';

  @override
  String get wudu5B => '洗整个脸，从发际到下巴、从一耳到另一耳，共三次。';

  @override
  String get wudu6T => '洗双臂';

  @override
  String get wudu6B => '先洗右臂，从指尖洗至肘部（含肘），共三次，再洗左臂。';

  @override
  String get wudu7T => '抹头';

  @override
  String get wudu7B => '用湿手从前向后抹头，再抹回来，一次。';

  @override
  String get wudu8T => '抹耳';

  @override
  String get wudu8B => '用食指抹耳内，用拇指抹耳背，一次。';

  @override
  String get wudu9T => '洗双脚';

  @override
  String get wudu9B => '先洗右脚至脚踝（含脚踝），共三次，趾缝也要洗到，再洗左脚。';

  @override
  String get wudu10T => 'Wudu 后的 Dua';

  @override
  String get wudu10B => '作证词，并祈求真主使您洁净。';

  @override
  String get salah1T => '面向朝向';

  @override
  String get salah1B => '带着 wudu 面向天房站立，并在心中立下礼拜的意念。';

  @override
  String get salah2T => '开拜大赞';

  @override
  String get salah2B => '举起双手，念 Allahu Akbar 开始礼拜。';

  @override
  String get salah3T => '站立与诵读';

  @override
  String get salah3B => '右手放在左手上。诵读 Surah Al-Fatiha，然后诵读另一章或几节 Ayah。';

  @override
  String get salah4T => '鞠躬（rukoo）';

  @override
  String get salah4B => '念 Allahu Akbar 并鞠躬，背部挺直，双手扶膝。';

  @override
  String get salah5T => '从 rukoo 起身';

  @override
  String get salah5B => '起身站直时念第一句，站直后再念第二句。';

  @override
  String get salah6T => '叩头（sujood）';

  @override
  String get salah6B => '念 Allahu Akbar 并叩头，额头和鼻子、双掌、双膝和脚趾着地。';

  @override
  String get salah7T => '两次叩头之间的坐姿';

  @override
  String get salah7B =>
      '念 Allahu Akbar，稍坐起，然后以同样方式做第二次 sujood。这样完成一拜（rak\'ah）。';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => '每两拜之后坐下，诵读 tashahhud。';

  @override
  String get salah9T => '为先知祝福';

  @override
  String get salah9B => '在最后一次坐姿中，诵读 tashahhud 后，为先知ﷺ祝福。';

  @override
  String get salah10T => '结束的 salam';

  @override
  String get salah10B => '先向右再向左转头，每次说 As-salamu alaykum wa rahmatullah。';

  @override
  String get salahRakahs =>
      '主命拜数：Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer已完成';
  }

  @override
  String get prayerDoneAccept => '愿真主接受你的礼拜';

  @override
  String prayerDoneToday(int count) {
    return '今日：$count/5 次礼拜';
  }

  @override
  String get prayerDoneAllFive => '今日五次礼拜已全部完成！';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count 哈桑奈提（善功）';
  }

  @override
  String get prayerDoneContinue => '继续';

  @override
  String get prayerDoneDouble => 'x2 · 观看广告';

  @override
  String get prayerDoneDoubled => '已翻倍！';

  @override
  String get alarmStop => '停止';

  @override
  String get alarmSwipeHint => '向上或向下滑动即可停止';

  @override
  String get alarmOpenApp => '打开应用';

  @override
  String get alarmPrayNow => 'Pray now';

  @override
  String get alarmReadQuran => 'Quran';

  @override
  String get alarmQiblaDirection => 'Qibla direction';

  @override
  String get alarmMute => 'Mute athan';

  @override
  String get alarmUnmute => 'Unmute athan';

  @override
  String get splashAdsNotice => '此操作可能包含广告';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr后和$asr后';
  }

  @override
  String get azkarDoneToday => '今日已完成';

  @override
  String get skinsTitle => '主题';

  @override
  String get skinsSettingsSubtitle => '应用主题与念珠';

  @override
  String get skinsTabApp => '应用主题';

  @override
  String get skinsTabBeads => '念珠';

  @override
  String get skinEmerald => '祖母绿';

  @override
  String get skinEmeraldDesc => '深邃祖母绿配柔和金色';

  @override
  String get skinDesert => '沙漠黄昏';

  @override
  String get skinDesertDesc => '温暖的沙、琥珀色光芒、沙丘';

  @override
  String get skinMedina => '麦地那之夜';

  @override
  String get skinMedinaDesc => '午夜靛蓝、新月与星辰';

  @override
  String get skinAndalus => '安达卢斯红宝石';

  @override
  String get skinAndalusDesc => '马蹄形拱门下的酒红与玫瑰金';

  @override
  String get skinIsfahan => '伊斯法罕瓷砖';

  @override
  String get skinIsfahanDesc => '绿松石色瓷砖与八角星';

  @override
  String get skinAmethyst => '紫水晶';

  @override
  String get skinAmethystDesc => '紫色夜空与交织的圆环';

  @override
  String get skinOnyxGold => '缟玛瑙与黄金';

  @override
  String get skinOnyxGoldDesc => '漆黑底色，纯金格栅与边框';

  @override
  String get skinRamadan => '斋月之夜';

  @override
  String get skinRamadanDesc => '宝蓝色、金色灯笼、穹顶与新月';

  @override
  String get beadWood => '沉香木';

  @override
  String get beadJade => '绿翡翠';

  @override
  String get beadOnyx => '黑玛瑙';

  @override
  String get beadLapis => '青金石';

  @override
  String get beadCarnelian => '红玉髓';

  @override
  String get beadPearl => '珍珠';

  @override
  String get beadAmethyst => '紫水晶';

  @override
  String get beadTurquoise => '绿松石';

  @override
  String get beadTigersEye => '虎眼石';

  @override
  String get beadGolden => '金丝镂花';

  @override
  String get skinInUse => '使用中';

  @override
  String get skinApply => '应用';

  @override
  String get skinFree => '免费';

  @override
  String get skinLocked => '未解锁';

  @override
  String skinUnlockHasanat(String count) {
    return '达到 $count 哈萨纳特';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '达到 $count 次赞念';
  }

  @override
  String get skinWatchAd => '观看广告：试用 3 天';

  @override
  String get skinPremiumOnly => '仅限 Premium';

  @override
  String get skinGetPremium => '通过 Premium 永久解锁';

  @override
  String get skinAdNotReady => '广告尚未准备好，请稍后再试。';

  @override
  String skinUnlockedToast(String name) {
    return '已解锁 $name！';
  }

  @override
  String skinYourHasanat(String count) {
    return '你的哈萨纳特：$count';
  }

  @override
  String beadYourDhikr(String count) {
    return '你的赞念：$count';
  }

  @override
  String get skinChooseBeads => '选择念珠';

  @override
  String skinTrialLeft(String time) {
    return '试用 · 剩余 $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 已解锁 3 天';
  }

  @override
  String get skinRamadanFreeHint => '每个斋月免费';

  @override
  String get skinsTabFrames => '边框';

  @override
  String get frameHint => '章节标题周围的边框。全部免费。';

  @override
  String get skinsTabCompass => 'Compass';

  @override
  String get compassFollowTheme => 'Match theme';

  @override
  String get compassHint => 'Premium compasses with live effects';

  @override
  String get compassChange => 'Change compass';

  @override
  String get compassCrystalEmerald => 'Crystal Emerald';

  @override
  String get compassBrassFiligree => 'Brass Filigree';

  @override
  String get compassMalachite => 'Golden Malachite';

  @override
  String get compassIvoryEbony => 'Ivory & Ebony';

  @override
  String get compassStainedGlass => 'Stained Glass';

  @override
  String get compassAstrolabe => 'Astrolabe';

  @override
  String get frameNone => '无边框';

  @override
  String get frameCartouche => '涡卷纹章框';

  @override
  String get frameClassic => '经典金色';

  @override
  String get frameMihrab => '米哈拉布拱门';

  @override
  String get frameOttoman => '奥斯曼风格';

  @override
  String get frameStar => '星形两端';

  @override
  String get frameVine => '藤蔓卷纹';

  @override
  String get frameBeads => '珍珠边框';

  @override
  String get frameRoyal => '王室皇冠';

  @override
  String get notificationPermissionNeeded => '请在设置中允许通知，以接收此提醒。';

  @override
  String skinLaunchTrialBanner(String time) {
    return '全新主题和念珠：所有内容免费试用 7 天。剩余 $time';
  }

  @override
  String get newBadge => '新';

  @override
  String get iapSuccessTitle => '购买成功';

  @override
  String iapSuccessBody(String product) {
    return '已解锁$product。感谢您对应用的支持！';
  }

  @override
  String get iapRestoredTitle => '购买已恢复';

  @override
  String iapRestoredBody(String product) {
    return '$product已在此设备上重新生效。';
  }

  @override
  String get iapFailedTitle => '购买未成功';

  @override
  String get iapFailedBody => '您未被扣费。请检查网络连接和支付方式，然后重试。';

  @override
  String get iapUnlockSkins => '所有主题和念珠样式已解锁';

  @override
  String get iapChooseTheme => '选择主题';

  @override
  String get hifzGuide => '点按此处背诵：重复聆听经文，并隐藏文字来检验自己';

  @override
  String get gotIt => '知道了';

  @override
  String skinWatchAdDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Watch an ad: try it for $days days',
      one: 'Watch an ad: try it for 1 day',
    );
    return '$_temp0';
  }

  @override
  String skinWatchAdHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Watch an ad: try it for $hours hours',
      one: 'Watch an ad: try it for 1 hour',
    );
    return '$_temp0';
  }

  @override
  String skinTrialToastDays(String name, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$name unlocked for $days days',
      one: '$name unlocked for 1 day',
    );
    return '$_temp0';
  }

  @override
  String skinTrialToastHours(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$name unlocked for $hours hours',
      one: '$name unlocked for 1 hour',
    );
    return '$_temp0';
  }

  @override
  String get skinUnlockButton => 'Unlock';

  @override
  String get offlineDownloads => 'Offline downloads';

  @override
  String get offlineDownloadsSubtitle =>
      'Read and listen to the Quran without internet';

  @override
  String get offlineTranslationTitle => 'Quran translation';

  @override
  String offlineTranslationSaved(int saved) {
    return '$saved of 114 surahs saved';
  }

  @override
  String get offlineTranslationBuiltIn =>
      'The Arabic text and English translation are built in and always work offline.';

  @override
  String get offlineDownloadAll => 'Download all';

  @override
  String get offlineAudioTitle => 'Recitation audio';

  @override
  String offlineAudioUsed(String reciter, String size) {
    return '$reciter · $size on this device';
  }

  @override
  String offlineAudioFreeLimit(int count) {
    return 'Free: keep up to $count surahs offline. Premium: unlimited, and download the whole Quran in one tap.';
  }

  @override
  String get offlineAudioDownloadQuran => 'Download the whole Quran';

  @override
  String get offlineDownloadFailed =>
      'Download stopped. Check your connection and try again.';

  @override
  String get offlineRemoveDownload => 'Remove download';

  @override
  String get offlineLimitTitle => 'Free download limit reached';

  @override
  String offlineLimitBody(int count) {
    return 'You can keep $count surahs offline for free. Remove one, or go Premium for unlimited offline audio.';
  }

  @override
  String get offlineGoPremium => 'Go Premium';

  @override
  String get offlineDownloadAudio => 'Download audio';

  @override
  String get offlineAvailable => 'Available offline';

  @override
  String get premiumYearlyTitle => 'Premium · Yearly';

  @override
  String get premiumYearlyDesc =>
      'No ads, all themes, unlimited offline Quran audio';

  @override
  String get premiumLifetimeTitle => 'Premium · Lifetime';

  @override
  String get premiumLifetimeDesc => 'Everything in Premium, pay once';

  @override
  String get paywallBenefitOfflineAudio => 'Listen to the whole Quran offline';

  @override
  String get paywallSubscriptionNote =>
      'Renews every year. Cancel anytime in Google Play.';

  @override
  String get premiumMonthlyTitle => 'Premium · Monthly';

  @override
  String get premiumMonthlyDesc => 'Everything in Premium, billed monthly';

  @override
  String paywallFreeTrialDays(int days) {
    return '$days-day free trial';
  }

  @override
  String paywallStartTrial(int days) {
    return 'Start $days-day free trial';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return 'Free for $days days, then $price/year. Cancel anytime in Google Play.';
  }

  @override
  String paywallTrialNoteMonthly(int days, String price) {
    return 'Free for $days days, then $price/month. Cancel anytime in Google Play.';
  }

  @override
  String get paywallMonthlyNote =>
      'Renews every month. Cancel anytime in Google Play.';

  @override
  String get skinPrayerTime => 'Prayer Times';

  @override
  String get skinPrayerTimeDesc =>
      'Changes with each prayer: Fajr, Dhuhr, Asr, Maghrib, Isha';

  @override
  String get skinRamadanPremiumNote => 'Premium · Free during Ramadan';

  @override
  String get skinRamadanFreeBadge => 'Free in Ramadan';

  @override
  String get skinPrayerTimeBadge => 'Auto';

  @override
  String pointsBalance(int points) {
    return '$points pts';
  }

  @override
  String get pointsTasksTitle => 'Today\'s tasks';

  @override
  String get pointsTasksSubtitle =>
      'Earn points to unlock skins and beads forever';

  @override
  String get pointsTaskPrayers => 'Mark all 5 prayers';

  @override
  String get pointsTaskQuran => 'Read the Quran for 2 minutes';

  @override
  String get pointsTaskTasbih => 'Tasbih 100 times';

  @override
  String get pointsTaskAzkar => 'Finish one azkar';

  @override
  String pointsTaskWatchAd(int done, int total) {
    return 'Watch a short ad ($done/$total)';
  }

  @override
  String pointsRedeem(int points) {
    return 'Use $points points · unlock forever';
  }

  @override
  String pointsNeedMore(int points) {
    return '$points more points needed';
  }

  @override
  String pointsUnlockedToast(String name) {
    return '$name unlocked forever';
  }

  @override
  String pointsEarnedToast(int points) {
    return '+$points points';
  }

  @override
  String get pointsTasksButton => 'Tasks';

  @override
  String get reciterTitle => 'Reciter';

  @override
  String get reciterSubtitle =>
      'Tap play to hear any reciter. Alafasy is free; the others open with a short ad or Premium.';

  @override
  String get reciterStyleMurattal => 'Murattal';

  @override
  String get reciterStyleMujawwad => 'Mujawwad';

  @override
  String get reciterStyleMuallim => 'Muallim (teaching)';

  @override
  String get reciterWordHighlight => 'Word-by-word highlight';

  @override
  String reciterDownloaded(int count) {
    return '$count surahs downloaded';
  }

  @override
  String get reciterPreview => 'Preview';

  @override
  String get reciterChange => 'Change';

  @override
  String reciterChanged(String name) {
    return 'Now reciting: $name';
  }

  @override
  String reciterLockedTitle(String name) {
    return 'Recite with $name';
  }

  @override
  String reciterLockedBody(int hours) {
    return 'Previews are free. Watch a short ad to recite with this reciter for $hours hours, or get Premium for every reciter.';
  }

  @override
  String reciterWatchAd(int hours) {
    return 'Watch an ad · $hours hours';
  }

  @override
  String get reciterUnlockAll => 'Every reciter with Premium';

  @override
  String reciterHoursLeft(int hours) {
    return '$hours h left';
  }

  @override
  String reciterExpired(String name, String free) {
    return 'Your time with $name has ended. Now reciting: $free';
  }

  @override
  String get paywallBenefitReciters => 'Every Quran reciter, no ads to unlock';

  @override
  String get galleryTitle => 'Islamic Gallery';

  @override
  String get galleryTabAll => 'All';

  @override
  String get galleryRamadan => 'Ramadan';

  @override
  String get galleryJumma => 'Jumma';

  @override
  String get galleryHajj => 'Hajj';

  @override
  String get galleryEidAdha => 'Eid Al Adha';

  @override
  String get galleryEidFitr => 'Eid Al Fitr';

  @override
  String get galleryLoadError =>
      'Couldn\'t load cards. Check your connection and try again.';

  @override
  String get galleryEmpty => 'No cards here yet.';

  @override
  String get galleryPremiumHint =>
      'Premium artwork · watch a short ad to download or share it';

  @override
  String get galleryAdSkipped => 'Watch the whole ad to unlock this artwork';

  @override
  String get toolkitKhatm => 'Khatm';

  @override
  String get toolkitZakat => 'Zakat';

  @override
  String get toolkitGuide => 'Wudu & Salah';

  @override
  String get toolkitQada => 'Qada prayers';

  @override
  String get toolkitFasting => 'Fasting';

  @override
  String get fastingTitle => 'Fasting tracker';

  @override
  String get fastingSubtitle => 'Sunnah fasts, make-up days and your log';

  @override
  String get fastingToday => 'Today';

  @override
  String get fastDayEid => 'Eid: fasting is not allowed';

  @override
  String get fastDayTashreeq => 'Days of Tashreeq: fasting is not allowed';

  @override
  String get fastDayRamadan => 'Ramadan: obligatory fast';

  @override
  String get fastDayArafah => 'Day of Arafah';

  @override
  String get fastDayAshura => 'Ashura (10 Muharram)';

  @override
  String get fastDayTasua => 'Tasu\'a (9 Muharram)';

  @override
  String get fastDayDhulHijjah => 'First days of Dhu al-Hijjah';

  @override
  String get fastDayWhiteDays => 'White days (13–15)';

  @override
  String get fastDayMonday => 'Monday fast';

  @override
  String get fastDayThursday => 'Thursday fast';

  @override
  String get fastDayShawwal => 'Six days of Shawwal';

  @override
  String get fastDayOrdinary => 'No special fast today';

  @override
  String get fastingSunnahTag => 'Sunnah';

  @override
  String get fastingMarkToday => 'I\'m fasting today';

  @override
  String get fastingMarkedToday => 'Fasting today';

  @override
  String get fastingQadaTitle => 'Ramadan days to make up';

  @override
  String fastingQadaOwed(int count) {
    return '$count left';
  }

  @override
  String fastingQadaDone(int count) {
    return '$count made up';
  }

  @override
  String get fastingLogAsSunnah => 'Sunnah or voluntary fast';

  @override
  String get fastingLogAsQada => 'Making up a Ramadan day';

  @override
  String get fastingClear => 'Not fasted';

  @override
  String fastingThisMonth(int count) {
    return '$count days fasted this month';
  }

  @override
  String get fastingUpcoming => 'Upcoming Sunnah fasts';

  @override
  String fastingInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get fastingLegendFasted => 'Fasted';

  @override
  String get fastingLegendForbidden => 'No fasting';

  @override
  String get fastingFutureDay => 'You can log a day once it comes.';

  @override
  String get fastingForbiddenDay => 'Fasting is not allowed on this day.';

  @override
  String get galleryDownload => 'Download';

  @override
  String get galleryShare => 'Share';

  @override
  String galleryDownloading(int percent) {
    return 'Downloading $percent%';
  }

  @override
  String get galleryPreparing => 'Preparing…';

  @override
  String get gallerySaved => 'Saved to Photos';

  @override
  String get gallerySaveFailed => 'Couldn\'t save the image. Try again.';

  @override
  String get galleryShareFailed => 'Couldn\'t share the image. Try again.';

  @override
  String get galleryPermissionTitle => 'Allow photo access';

  @override
  String galleryPermissionBody(String app) {
    return 'To save cards, allow $app to add photos in Settings.';
  }

  @override
  String get galleryOpenSettings => 'Open Settings';

  @override
  String galleryShareText(String app) {
    return 'Sent from $app';
  }

  @override
  String get galleryQuotes => 'Quotes';

  @override
  String get shareImageTitle => 'Share as image';

  @override
  String get shareImageShare => 'Share';

  @override
  String get shareImageTranslation => 'Translation';

  @override
  String get shareImageTransliteration => 'Transliteration';

  @override
  String get shareAsImage => 'Share as image';

  @override
  String get ayahSearchHint => 'Search verses: words, Arabic or 2:255';

  @override
  String get ayahSearchTip =>
      'Search Arabic (harakat optional), transliteration or translation';

  @override
  String ayahSearchCount(int count) {
    return '$count verses';
  }

  @override
  String get ayahSearchEmpty =>
      'No verse matches. Try fewer words or another spelling.';

  @override
  String get ayahSearchAll => 'All';

  @override
  String get ayahSearchOpen => 'Search inside verses';

  @override
  String ayahSearchFor(String query) {
    return 'Search \"$query\" in verses';
  }

  @override
  String get locationPickerTitle => 'Location';

  @override
  String get locationUseDevice => 'Use my current location';

  @override
  String get locationDeviceNow => 'Prayer times follow your device location';

  @override
  String locationManualNow(String place) {
    return 'Now: $place';
  }

  @override
  String get locationManual => 'Location (set manually)';

  @override
  String get locationSearchHint => 'Search a country or city';

  @override
  String get locationSearchCityHint => 'Search a city';

  @override
  String get locationCities => 'Cities';

  @override
  String get locationCountries => 'Countries';

  @override
  String get locationNoMatch => 'No match';

  @override
  String prePrayerTitle(String prayer, int minutes) {
    return '$prayer in $minutes min';
  }

  @override
  String get prePrayerBody =>
      'Time to get ready: make wudu and prepare for prayer.';

  @override
  String get prePrayerSetting => 'Reminder before prayer';

  @override
  String get prePrayerOff => 'Off: no notification before prayer times';

  @override
  String prePrayerOn(int minutes) {
    return '$minutes min before each prayer';
  }

  @override
  String prePrayerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get adhanBackgroundTitle => 'Adhan screen background';

  @override
  String get adhanBackgroundSubtitle =>
      'Pick the picture behind the full-screen adhan';

  @override
  String get adhanPreview => 'Preview';

  @override
  String get adhanPreviewQuote =>
      'Pause your work and give this time to Allah.';

  @override
  String get audioSettingsTitle => 'Playback settings';

  @override
  String get audioSeek => 'Seek';

  @override
  String get audioRestartAyah => 'Play this ayah from the start';

  @override
  String get audioSpeed => 'Speed';

  @override
  String get audioRepeat => 'Repeat';

  @override
  String get audioRepeatHifzNote =>
      'Memorisation sets its own repeats while it runs.';

  @override
  String get audioLoopOff => 'Off';

  @override
  String get audioLoopAyah => 'This ayah';

  @override
  String audioLoopSurahTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more times',
      one: '1 more time',
    );
    return 'Surah $_temp0';
  }

  @override
  String get audioLoopInfinite => 'Forever';

  @override
  String audioLoopsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The surah plays $count more times',
      one: 'The surah plays 1 more time',
      zero: 'Last time through the surah',
    );
    return '$_temp0';
  }

  @override
  String get offlineTranslationAdSkipped =>
      'Watch the whole ad to save the translation for offline reading.';

  @override
  String get alarmDisplayPromptTitle => 'Show the adhan on screen';

  @override
  String get alarmDisplayPromptBody =>
      'So the adhan screen opens by itself at prayer time, even while you use another app or the phone is locked, allow two settings next: full-screen alarms and display over other apps.';

  @override
  String get alarmDisplayPromptAllow => 'Allow';

  @override
  String get alarmDisplayPromptLater => 'Later';

  @override
  String ramadanStartsOn(String date) {
    return 'starts around $date';
  }

  @override
  String get ramadanTimesVoluntary => 'Today\'s times, for a voluntary fast';

  @override
  String get ramadanSuhoorReminderLater =>
      '45 min before Fajr, once Ramadan begins';

  @override
  String ramadanLogLocked(String date) {
    return 'The fasting log opens when Ramadan begins (around $date).';
  }

  @override
  String ramadanDayNotYet(int day) {
    return 'Day $day of Ramadan has not come yet.';
  }

  @override
  String ramadanLastYear(int year, int count, int total) {
    return 'Ramadan $year AH: you fasted $count of $total days';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/month';
  }

  @override
  String paywallSavePercent(int percent) {
    return 'Save $percent%';
  }

  @override
  String pointsGainToast(int points, int total) {
    return '+$points points · Total $total';
  }

  @override
  String get pointsUnit => 'points';

  @override
  String get pointsCelebrateTitle => 'Points earned!';

  @override
  String pointsCelebrateTotal(int points) {
    return 'Total: $points points';
  }

  @override
  String get pointsCelebrateHint => 'Tap to continue';

  @override
  String get appUpdateTitle => 'A new version is available';

  @override
  String get appUpdateBody =>
      'Update Quran Pro to get the latest features, better performance and a smoother experience.';

  @override
  String get appUpdateNow => 'Update now';

  @override
  String get appUpdateLater => 'Later';

  @override
  String get offlineTitle => 'You\'re offline';

  @override
  String get offlineBody =>
      'This feature needs an internet connection. Turn on Wi-Fi or mobile data and it will open by itself.';

  @override
  String get offlineStillWorks => 'Still available offline';

  @override
  String get offlineDownloadedAudio => 'Downloaded audio';

  @override
  String get offlinePrayerTimes => 'Prayer times & adhan';

  @override
  String get offlineRetry => 'Try again';

  @override
  String get offlineStill => 'Still no connection';

  @override
  String get offlineBanner =>
      'Offline · Only the Quran and prayer times work. Turn on internet for every feature';

  @override
  String get offlineDialogBody =>
      'Without internet only the Quran, downloaded audio and prayer times with the adhan work. Turn on Wi-Fi or mobile data to use Qibla, Tasbih, Azkar and every other feature.';

  @override
  String get offlineContinue => 'Continue offline';

  @override
  String get offlineTurnOn => 'Turn on internet';

  @override
  String get skinsTabAdhan => 'Adhan';

  @override
  String get adOpening => 'Loading ad…';

  @override
  String get skinRamadanFreeLine => '🌙 Free all month during Ramadan';

  @override
  String get skinRamadanFreeNow => '🌙 Free now, all of Ramadan';

  @override
  String get alarmVibrateOnly => '此次礼拜仅振动';

  @override
  String get prayerAlertQuestion => '礼拜时间如何提醒您？';

  @override
  String get prayerAlertAdhan => '宣礼';

  @override
  String get prayerAlertChangeLater => '您可以在首页为每次礼拜单独更改。';

  @override
  String get inviteFriends => '邀请好友';

  @override
  String inviteFriendsSubtitle(int points) {
    return '每天邀请可得 $points 积分';
  }

  @override
  String get inviteSheetTitle => '邀请好友，赚取积分';

  @override
  String get inviteRewardYou => '你：每天一次';

  @override
  String get inviteRewardFriend => '好友：安装后';

  @override
  String get inviteDoneToday => '今日已领取，明天再来';

  @override
  String get inviteSheetBody => '分享 Quran Pro，让好友不再错过任何一次礼拜。积分可解锁主题和念珠样式。';

  @override
  String get inviteShareButton => '分享邀请链接';

  @override
  String inviteShareMessage(int points, String link) {
    return '色俩目！我用 Quran Pro 查看礼拜时间，有邦克提醒、朝向和《古兰经》。通过我的链接安装，即可免费获得 $points 积分：$link';
  }

  @override
  String get inviteWelcomeTitle => '来自好友的欢迎礼物';

  @override
  String get pointsTaskInvite => '邀请一位好友';

  @override
  String get appNewsSetting => '应用消息';

  @override
  String get appNewsSettingSubtitle => '应用更新和不定期提醒';

  @override
  String get dailyGiftTitle => 'Daily gift';

  @override
  String get dailyGiftHint => 'Miss a day? You carry on where you left off.';

  @override
  String dailyGiftDay(int day) {
    return 'Day $day';
  }

  @override
  String dailyGiftClaim(int points) {
    return 'Claim +$points';
  }

  @override
  String get giftWheelTitle => 'Gift wheel';

  @override
  String giftWheelSubtitleSpins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spins ready',
      one: '1 spin ready',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelSubtitleAd => 'Watch an ad for another spin';

  @override
  String get giftWheelDone => 'No spins left today. Come back tomorrow!';

  @override
  String get giftWheelSpin => 'Spin';

  @override
  String giftWheelWatchAd(int points) {
    return 'Watch an ad: +$points points, +1 spin';
  }

  @override
  String giftWheelAdsLeft(int left, int total) {
    return '$left of $total ads left today';
  }

  @override
  String giftWheelAdEarned(int points) {
    return '+$points points and 1 spin added';
  }

  @override
  String giftWheelWon(int points) {
    return 'You got $points points';
  }

  @override
  String get giftWheelOdds => 'Chances on each spin';

  @override
  String giftWheelNote(int points) {
    return 'Every spin wins. The slices look the same size, but the chances are the ones shown here. If every skin or bead is already open, you get $points points instead.';
  }

  @override
  String get discoverMorning =>
      'Start your morning with the remembrance of Allah';

  @override
  String get discoverEvening =>
      'Close your day in peace with the evening azkar';

  @override
  String get discoverSleep => 'A few duas before you sleep';

  @override
  String get discoverLateNight =>
      'The night is quiet: a few verses of the Quran before Fajr';

  @override
  String get discoverFriday => 'It is Friday: take a moment for Surah Al-Kahf';

  @override
  String discoverBeforePrayer(String prayer) {
    return '$prayer is close. Find the Qibla and get ready';
  }

  @override
  String discoverAfterPrayer(String prayer) {
    return 'After $prayer, stay a moment for tasbih';
  }

  @override
  String get discoverRamadan =>
      'Suhoor, iftar and duas: everything for today\'s fast';

  @override
  String get discoverFastMonday =>
      'Tomorrow is Monday, a day many choose to fast';

  @override
  String get discoverFastThursday =>
      'Tomorrow is Thursday, a day many choose to fast';

  @override
  String get discoverQuran =>
      'A page of the Quran a day, with translation and recitation';

  @override
  String get discoverNames => 'Learn the 99 Names of Allah, one at a time';

  @override
  String get discoverTasbih =>
      'Count your dhikr anywhere with the digital tasbih';

  @override
  String get discoverKhatm =>
      'Plan your Khatm and finish the Quran at your own pace';

  @override
  String get discoverGallery =>
      'Beautiful Islamic cards to share with those you love';

  @override
  String get discoverCalendar =>
      'See the Hijri date and the days that matter ahead';

  @override
  String get prayerAlertNotify => 'Notification';

  @override
  String prayerAlertAppliesTo(String prayer) {
    return 'Applies every day at $prayer.';
  }

  @override
  String get prayerAlertVibrate => 'Vibration';

  @override
  String get prayerAlertVibrateNote =>
      'Your phone vibrates when the time comes.';

  @override
  String get prayerAlertModeMute => 'Silent';

  @override
  String get prayerAlertModeDing => 'Ding';

  @override
  String get prayerAlertModeChime => 'Chime';

  @override
  String get prayerAlertModeAdhan => 'Adhan';

  @override
  String get prayerAlertMute => 'No sound';

  @override
  String get prayerAlertDing => 'Default sound';

  @override
  String get prayerAlertDingNote => 'A single short \"ding\".';

  @override
  String get prayerAlertMedina => 'Adhan – Prophet\'s Mosque';

  @override
  String get prayerAlertChime => 'Gentle chime';

  @override
  String get prayerAlertChimeNote =>
      'A soft melody, repeated until you stop it.';

  @override
  String get prayerAlertShort => 'Short adhan, repeated until you stop it.';

  @override
  String prayerAlertFullFajr(String length) {
    return 'Full Fajr adhan · $length';
  }

  @override
  String prayerAlertFull(String length) {
    return 'Full adhan · $length';
  }

  @override
  String get discoverLater => 'Later';

  @override
  String get prayerAlertTitle => 'Prayer alerts';

  @override
  String get sunriseShort => 'Sunrise';

  @override
  String get prayerAlertSunrise => 'Sunrise';

  @override
  String get prayerAlertSunriseTitle => 'The sun has risen';

  @override
  String get prayerAlertSunriseBody => 'The time for Fajr has ended.';

  @override
  String get prayerAlertOn => 'On';

  @override
  String get prayerAlertOff => 'Off';

  @override
  String get giftWheelWelcomeHeading => 'Welcome gift';

  @override
  String giftWheelWelcomeTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count lucky spins',
      one: 'You have 1 lucky spin',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelWelcomeBody =>
      'Every spin wins something: points, skins or tasbih beads. These spins are for today.';

  @override
  String get giftWheelDailyHeading => 'Today\'s gift';

  @override
  String giftWheelDailyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You got $count more spins',
      one: 'You got 1 more spin',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelDailyBody => 'Open the app each day for a free spin.';

  @override
  String get giftWheelOpen => 'Spin now';

  @override
  String get giftWheelLater => 'Later';

  @override
  String giftWheelSpinUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'spins',
      one: 'spin',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelMoreSpins => 'Spin again!';

  @override
  String giftWheelPrizePoints(int count) {
    return '$count points';
  }

  @override
  String giftWheelPrizeSpins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more spins',
      one: '1 more spin',
    );
    return '$_temp0';
  }

  @override
  String giftWheelPrizeSkin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A premium skin, free for $count days',
      one: 'A premium skin, free for 1 day',
    );
    return '$_temp0';
  }

  @override
  String giftWheelPrizeBead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Premium beads, free for $count days',
      one: 'Premium beads, free for 1 day',
    );
    return '$_temp0';
  }

  @override
  String giftWheelWonItem(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'free for $count days',
      one: 'free for 1 day',
    );
    return '$name: $_temp0';
  }

  @override
  String get giftWheelSkinWon => 'A new skin for your app';

  @override
  String get giftWheelBeadWon => 'New beads for your tasbih';

  @override
  String get giftWheelItemBody =>
      'Open now. You can also switch later in Skins.';

  @override
  String get giftWheelUseNow => 'Use now';

  @override
  String get troubleshootTitle => 'Troubleshooting';

  @override
  String get troubleshootSubtitle => 'Check that the adhan rings on time';

  @override
  String troubleshootIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problems to fix',
      one: '1 problem to fix',
    );
    return '$_temp0';
  }

  @override
  String get troubleshootIssuesBody => 'The adhan may come late or not show.';

  @override
  String get troubleshootAllGood => 'All good';

  @override
  String get troubleshootAllGoodBody =>
      'Nothing on this phone is holding the adhan back.';

  @override
  String get troubleshootTurnOn => 'Turn on';

  @override
  String get troubleshootFix => 'Fix now';

  @override
  String get troubleshootAdhanOk => 'Adhan alerts are on';

  @override
  String get troubleshootAdhanIssue => 'Adhan alerts are off';

  @override
  String get troubleshootAdhanWhy =>
      'All five prayers are turned off, so nothing will ring.';

  @override
  String get troubleshootTimesOk => 'Prayer times are loaded';

  @override
  String get troubleshootTimesIssue => 'Prayer times are missing';

  @override
  String get troubleshootTimesWhy =>
      'The app needs your location to work out prayer times.';

  @override
  String get troubleshootNotificationsOk => 'Notifications are allowed';

  @override
  String get troubleshootNotificationsIssue => 'Notifications are blocked';

  @override
  String get troubleshootNotificationsWhy =>
      'Without them you won\'t see adhan alerts and reminders.';

  @override
  String get troubleshootExactOk => 'Rings at the exact minute';

  @override
  String get troubleshootExactIssue => 'Exact alarms are off';

  @override
  String get troubleshootExactWhy =>
      'The phone may delay the adhan by up to an hour.';

  @override
  String get troubleshootFullScreenOk => 'Adhan shows full screen when locked';

  @override
  String get troubleshootFullScreenIssue => 'Full-screen adhan is off';

  @override
  String get troubleshootFullScreenWhy =>
      'When the phone is locked, the adhan screen won\'t open by itself.';

  @override
  String get troubleshootOverlayOk => 'Adhan shows over other apps';

  @override
  String get troubleshootOverlayIssue => 'Adhan can\'t show over other apps';

  @override
  String get troubleshootOverlayWhy =>
      'While you use another app, the adhan screen won\'t open by itself.';

  @override
  String get troubleshootBatteryOk => 'Battery saving won\'t stop the adhan';

  @override
  String get troubleshootBatteryIssue => 'Battery saving may stop the adhan';

  @override
  String get troubleshootBatteryWhy =>
      'Let the app run in the background so the phone doesn\'t close it.';
}
