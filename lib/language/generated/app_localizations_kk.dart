// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get week => 'Апта';

  @override
  String get month => 'Ай';

  @override
  String get lifetime => 'Барлық уақыт';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Жұмысыңызды сәл қойып, Аллаһ үшін уақыт бөліңіз.';

  @override
  String get prayerAlarmDefaultName => 'Намаз';

  @override
  String productUnavailable(Object id) {
    return '$id өнімі сатып алуға қолжетімсіз.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId сатып алынды!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId сатып алуы қалпына келтірілді!';
  }

  @override
  String daysCount(Object count) {
    return '$count күн';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'КЕЛЕСІ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Меккеге дейінгі қашықтық: $distance км';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes минуттан кейін еске сал';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName намазының уақыты келді';
  }

  @override
  String roundValue(Object round) {
    return 'Айналым: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language таңдалды';
  }

  @override
  String juzNumber(Object juz) {
    return 'Жүз $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Бет $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Хизб $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: аят $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count аят';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Аят нөмірі: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total аяттың $current-і';
  }

  @override
  String get selectSurah => 'Сүре таңдау';

  @override
  String get meccan => 'МЕККЕЛІК';

  @override
  String get medinan => 'МӘДИНАЛЫҚ';

  @override
  String levelNumber(Object level) {
    return 'ДЕҢГЕЙ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Бақара сүресі 2:238)';

  @override
  String get text1juz => '1 жүз';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 бет';

  @override
  String get text100dhikr => '100 зікір';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 бет';

  @override
  String get text28cclearsky => '28°C - Ашық аспан';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 бет';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Қолданба туралы';

  @override
  String get aboutQuranPro => 'Quran Pro туралы';

  @override
  String get activity => 'Белсенділік';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Жарнама жүктелуде. Сәлден соң қайталап көріңіз.';

  @override
  String get addCustomDhikr => 'Жеке зікір қосу';

  @override
  String get addCustomDhikr2 => 'Жеке Зікір Қосу';

  @override
  String get addDhikr => 'Зікір қосу';

  @override
  String get adjustPosition => 'ОРНАЛАСУЫН РЕТТЕУ';

  @override
  String get afternoon => 'ТҮСТЕН КЕЙІН';

  @override
  String get alMasjidAlHaram => 'Әл-Мәсжид әл-Харам';

  @override
  String get alhamdulillahiRabbilAlamin => 'Әлхамдулиллаһи Раббил әләмин';

  @override
  String get alignedToQibla => 'ҚҰБЫЛАҒА БАҒЫТТАЛДЫ';

  @override
  String get allPraiseIsDueToAllah => 'Барлық мақтау Аллаһқа тән';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Барлық премиум мүмкіндік жеңілдікті бағамен';

  @override
  String get allInOneQuranApp => 'Бәрі бір жердегі Құран қолданбасы';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Маған Аллаһ жеткілікті; Одан басқа құдай жоқ';

  @override
  String get allahIsTheGreatest => 'Аллаһ — ең Ұлы';

  @override
  String get allahuAkbar => 'Аллаһу Акбар';

  @override
  String get allahummaSalliAlaMuhammad => 'Аллаһумма салли ала Мұхаммад';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Геолокацияға рұқсат беріңіз немесе қосалқы кестені пайдалану үшін «Қайталау» түймесін басыңыз.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Намаз уақыттары мен күнделікті еске салуларды алу үшін хабарландыруларға рұқсат беріңіз.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Қолданбаның фондық режимде жұмыс істеуіне рұқсат беріңіз';

  @override
  String get app => 'Қолданба';

  @override
  String get arabic => 'Араб тілі';

  @override
  String get asr => 'Екінті';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Ағузу билләһи мин аш-шайтанир ражим';

  @override
  String get avg => 'Орт.';

  @override
  String get ayah => 'Аят';

  @override
  String get batteryOptimization => 'Батареяны оңтайландыру';

  @override
  String get beautifulWidgets => 'Әдемі виджеттер';

  @override
  String get bestValue => 'ЕҢ ТИІМДІ';

  @override
  String get blackOnyx => 'Қара оникс';

  @override
  String get bookmarks => 'Бетбелгілер';

  @override
  String get brightIvoryInterface => 'Ашық піл сүйегі түсті интерфейс';

  @override
  String get calculatingDistance => 'Қашықтық есептелуде...';

  @override
  String get calibrateYourDirection => 'Бағытты калибрлеңіз';

  @override
  String get cancel => 'Болдырмау';

  @override
  String get change => 'Өзгерту';

  @override
  String get changeTasbihMode => 'Тәсбих режимі өзгертілсін бе?';

  @override
  String get chooseDhikr => 'Зікір таңдаңыз';

  @override
  String get chooseDisplayLanguage => 'Интерфейс тілін таңдаңыз';

  @override
  String get chooseTheme => 'Тақырып таңдаңыз';

  @override
  String get chooseYourPreferredLanguage => 'Қалаған тіліңізді таңдаңыз';

  @override
  String get clickOrSwipeToCount => 'Санау үшін басыңыз немесе сырғытыңыз';

  @override
  String get close => 'Жабу';

  @override
  String get closeCustomGoal => 'Жеке мақсатты жабу';

  @override
  String get completeAtLeast33Dhikr => 'Кемінде 33 зікір орындаңыз';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Жүрегіңізді Қасиетті Құранмен байланыстырыңыз.';

  @override
  String get continueReading => 'Оқуды жалғастыру';

  @override
  String get countsPerRound => 'Айналымдағы саны';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Жинағыңызды шебер жасалған рухани асыл тастармен толықтырыңыз.';

  @override
  String get current => 'АҒЫМДАҒЫ';

  @override
  String get current2 => 'Ағымдағы';

  @override
  String get currentLocationToMecca => 'Ағымдағы орыннан Меккеге дейін';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Жаңа режим үшін ағымдағы прогресс нөлденеді.';

  @override
  String get currentStreak => 'Ағымдағы серия';

  @override
  String get custom => 'Жеке';

  @override
  String get customDhikr => 'Жеке зікір';

  @override
  String get customGoal => 'Жеке мақсат';

  @override
  String get customPrayerSounds => 'Жеке намаз дыбыстары';

  @override
  String get dailyGoal => 'Күнделікті мақсат';

  @override
  String get dailyQuests => 'Күнделікті тапсырмалар';

  @override
  String get dailyQuranReminder => 'Күнделікті Құран еске салуы';

  @override
  String get dailyReminders => 'Күнделікті еске салулар';

  @override
  String get dailyTasbih => 'Күнделікті тәсбих';

  @override
  String get dark => 'Қараңғы';

  @override
  String get dawn => 'ТАҢ СӘРІ';

  @override
  String get debug => 'Жөндеу';

  @override
  String get dhikr => 'Зікір';

  @override
  String get dhikrActivity => 'Зікір белсенділігі';

  @override
  String get dhuAlHijjah => 'Зулхижжа';

  @override
  String get dhuAlQadah => 'Зулқағда';

  @override
  String get dhuhr => 'Бесін';

  @override
  String get direction => 'БАҒЫТ';

  @override
  String get disableBatteryOptimization => 'Батареяны оңтайландыруды өшіру';

  @override
  String get disableOptimization => 'ОҢТАЙЛАНДЫРУДЫ ӨШІРУ';

  @override
  String get distance => 'ҚАШЫҚТЫҚ';

  @override
  String get e => 'Ш';

  @override
  String get eGHasbunallah => 'мыс. ХасбунАллаһ';

  @override
  String get east => 'Шығыс';

  @override
  String get enableAutoStart => 'Автоқосуды қосу';

  @override
  String get enableNotifications => 'Хабарландыруларды қосу';

  @override
  String get notificationsEnabled => 'Хабарландырулар қосулы';

  @override
  String get enableReminders => 'Еске салуларды қосу';

  @override
  String get english => 'Ағылшын тілі';

  @override
  String get enterYourName => 'Атыңызды енгізіңіз';

  @override
  String get equipped => 'ТАҢДАЛҒАН';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Құранмен жақсырақ жұмыс істеу үшін қажеттінің бәрі.';

  @override
  String get fajr => 'Таң';

  @override
  String get feedback => 'Пікір';

  @override
  String get first => 'Бірінші';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Ең дәл нәтиже үшін телефонды тегіс ұстап, магнитті заттардан аулақ ұстаңыз.';

  @override
  String get free => 'Тегін';

  @override
  String get fullBundle => 'Толық жинақ';

  @override
  String get getAnAdFreeExperienceForever =>
      'Жарнамасыз қолданысты мәңгілікке алыңыз';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Еске салуларды алып, тұрақты оқыңыз.';

  @override
  String get getStarted => 'Бастау';

  @override
  String get gloryAndPraiseBeToAllah => 'Аллаһ пәк, Оған мақтау болсын';

  @override
  String get gloryBeToAllah => 'Аллаһ пәк';

  @override
  String get gloryBeToAllahTheMagnificent => 'Ұлы Аллаһ пәк';

  @override
  String get goToHome => 'Басты бетке өту';

  @override
  String get goldenEngraved => 'Алтын оюлы';

  @override
  String get greenJade => 'Жасыл нефрит';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ханой, Вьетнам';

  @override
  String get haptic => 'Діріл';

  @override
  String get hasanatHub => 'Хасанат орталығы';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Хасбияллаһу ла илаһа илла Һуа';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Басты бет';

  @override
  String get howYourDataIsHandled => 'Деректеріңіз қалай өңделеді';

  @override
  String get iSeekForgivenessFromAllah => 'Аллаһтан кешірім тілеймін';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Қуылған шайтаннан Аллаһқа сиынамын';

  @override
  String get immediateAlerts => 'Дереу ескертулер';

  @override
  String get inTheNameOfAllah => 'Аллаһтың атымен';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Шын мәнінде, біз Аллаһқа тәнбіз және Оған қайтамыз';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Инна лилләһи уа инна иләйһи ражиун';

  @override
  String get isha => 'Құптан';

  @override
  String get jumadaAlAwwal => 'Жұмадил-әууәл';

  @override
  String get jumadaAlThani => 'Жұмадис-сани';

  @override
  String get juz => 'ЖҮЗ';

  @override
  String get juz2 => 'Жүз';

  @override
  String get keepAdhanAlarmsReliable => 'Азан дабылдары сенімді болсын';

  @override
  String get keepItUpYouReDoingGreat =>
      'Осылай жалғастырыңыз! Тамаша үлгерудесіз.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Қолданба жабық болса да, азан хабарлары уақытында келсін.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Ла хаула уа ла қуввата илла билләһ';

  @override
  String get laIlahaIllallah => 'Ла илаһа иллаллаһ';

  @override
  String get language => 'Тіл';

  @override
  String get lapisLazuli => 'Лазурит';

  @override
  String get last7Days => 'Соңғы 7 күн';

  @override
  String get later => 'КЕЙІНІРЕК';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Құранмен әдемі сапарыңызды бастайық.';

  @override
  String get letSPersonalizeYourExperience => 'Қолданбаны\nөзіңізге бейімдейік';

  @override
  String get light => 'Ашық';

  @override
  String get lightMode => 'Ашық режим';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Бүгін кез келген аятты тыңдаңыз немесе оқыңыз';

  @override
  String get locating => 'Орын анықталуда...';

  @override
  String get location => 'Орналасқан жер';

  @override
  String get locationPermissionsAreDenied => 'Геолокацияға рұқсат берілмеген';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Геолокацияға рұқсат біржола берілмеген.';

  @override
  String get locationServicesAreDisabled => 'Геолокация қызметтері өшірулі.';

  @override
  String get longestStreak => 'Ең ұзақ серия';

  @override
  String get maghrib => 'Ақшам';

  @override
  String get maybeLater => 'Кейінірек';

  @override
  String get meccaSaudiArabia => 'Мекке, Сауд Арабиясы';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Раббым, кешір және рақым ет';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Раббым, маған түсіретін кез келген игілікке мұқтажбын';

  @override
  String get myLordIncreaseMeInKnowledge => 'Раббым, білімімді арттыр';

  @override
  String get myLordMakeItEasyAndDoNot => 'Раббым, оңайлат, қиындатпа';

  @override
  String get n => 'С';

  @override
  String get nameOptional => 'Аты (міндетті емес)';

  @override
  String get next => 'Келесі';

  @override
  String get nextDhikr => 'Келесі зікір';

  @override
  String get nextPrayer => 'КЕЛЕСІ НАМАЗ';

  @override
  String get night => 'ТҮН';

  @override
  String get nightEmeraldInterface => 'Түнгі зүмірет интерфейсі';

  @override
  String get noBookmarksYet => 'Әзірге бетбелгі жоқ';

  @override
  String get noon => 'ТҮС';

  @override
  String get north => 'Солтүстік';

  @override
  String get northeast => 'Солтүстік-шығыс';

  @override
  String get northwest => 'Солтүстік-батыс';

  @override
  String get notificationsAlarm => 'Хабарландырулар және дабыл';

  @override
  String get notificationsForPrayerTimes =>
      'Намаз уақыттары туралы хабарландырулар';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Аллаһым, Мұхаммедке салауат ет';

  @override
  String get oEverLivingOSustainer => 'Ей, Мәңгі Тірі, ей, Қамқоршы';

  @override
  String get openAutoStart => 'АВТОҚОСУДЫ АШУ';

  @override
  String get optimizeAdhanPerformance => 'Азан жұмысын оңтайландыру';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Раббымыз, бізге бұл дүниеде игілік бер';

  @override
  String get page => 'БЕТ';

  @override
  String get pearl => 'Інжу';

  @override
  String get personalizeYourAdhanNotifications =>
      'Азан хабарландыруларын өзіңізге бейімдеңіз';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Мақтау әлемдердің Раббысы Аллаһқа тән';

  @override
  String get prayerAlarms => 'Намаз дабылдары';

  @override
  String get prayerSchedule => 'Намаз кестесі';

  @override
  String get prayerTimeNotifications => 'Намаз уақыты хабарландырулары';

  @override
  String get prayerTimesAreLoading => 'Намаз уақыттары жүктелуде';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Намаз уақыттары, құбыла, Құран оқу және тәсбих — бір күнделікті серікте.';

  @override
  String get prayerQuranQibla => 'НАМАЗ • ҚҰРАН • ҚҰБЫЛА';

  @override
  String get premiumThemes => 'Премиум тақырыптар';

  @override
  String get preparingYourSpiritualJourney => 'Рухани сапарыңыз дайындалуда...';

  @override
  String get previousDhikr => 'Алдыңғы зікір';

  @override
  String get privacyChoices => 'Құпиялық таңдаулары';

  @override
  String get privacyPolicy => 'Құпиялық саясаты';

  @override
  String get qibla => 'Құбыла';

  @override
  String get qiblaFinder => 'Құбыла компасы';

  @override
  String get qiblaMap => 'Қибла картасы';

  @override
  String get quran => 'Құран';

  @override
  String get quranPlayback => 'Құран тыңдау';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro намаз уақыттары, құбыла, Құран оқу және тәсбихті бір қарапайым күнделікті серікке біріктіреді.';

  @override
  String get quranProPreferences => 'Quran Pro параметрлері';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro таныстыру және прогресс параметрлерін осы құрылғыда жергілікті сақтайды. Тұрақтылық пен сапаны жақсарту үшін аналитика қолданылуы мүмкін.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro тәсбих прогресіңізді осы құрылғыда жергілікті сақтайды. Қолданба тұрақтылығы мен өнім сапасын жақсарту үшін аналитика қолданылуы мүмкін.';

  @override
  String get quranRecitation => 'Құран оқылымы';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Раббана атина фид-дуния хасана';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Рабби инни лима анзалта иләйя мин хайрин фақир';

  @override
  String get rabbiYassirWaLaTuassir => 'Рабби яссир уа ла туассир';

  @override
  String get rabbiZidniIlma => 'Рабби зидни илма';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Раббиғфир уархам уа анта хайрур-рахимин';

  @override
  String get rabiAlAwwal => 'Рабиғул-әууәл';

  @override
  String get rabiAlThani => 'Рабиғус-сани';

  @override
  String get rateApp => 'Қолданбаны бағалау';

  @override
  String get rateQuranPro => 'Quran Pro-ны бағалау';

  @override
  String get readListen => 'Оқу және тыңдау';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Құранды әсем оқылымдармен оқыңыз.';

  @override
  String get recent => 'Соңғылары';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo және Huawei үшін ұсынылады';

  @override
  String get redCarnelian => 'Қызыл ақық';

  @override
  String get remindMeAt => 'Еске салу уақыты';

  @override
  String get removeAds => 'Жарнаманы өшіру';

  @override
  String get requestingLocationPermission => 'Геолокацияға рұқсат сұралуда...';

  @override
  String get reset => 'Нөлдеу';

  @override
  String get retry => 'Қайталау';

  @override
  String get returnToCompass => 'Компасқа оралу';

  @override
  String get s => 'О';

  @override
  String get save => 'Сақтау';

  @override
  String get saveGoal => 'Мақсатты сақтау';

  @override
  String get searchSurahNumberArabic => 'Сүре, нөмір, араб тілінде іздеу...';

  @override
  String get searchSurah => 'Сүре іздеу...';

  @override
  String get selectLanguage => 'Тілді таңдау';

  @override
  String get selectTheThemeYouLike => 'Ұнаған тақырыпты таңдаңыз';

  @override
  String get selectYourBead => 'Тәсбих моншағын таңдаңыз';

  @override
  String get shop => 'Дүкен';

  @override
  String get shopCustomization => 'Дүкен және безендіру';

  @override
  String get sound => 'Дыбыс';

  @override
  String get south => 'Оңтүстік';

  @override
  String get southeast => 'Оңтүстік-шығыс';

  @override
  String get southwest => 'Оңтүстік-батыс';

  @override
  String get specialOccasionsAndMore => 'Ерекше күндер және басқасы';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Дүкендегі бағалау өнім парақшасы дайын болғанда қосылады.';

  @override
  String get subhanallahiWaBihamdihi => 'СубханАллаһи уа бихамдиһи';

  @override
  String get subhanallahilAzim => 'СубханАллаһил Азым';

  @override
  String get sunset => 'КҮН БАТУ';

  @override
  String get supportQuranProOnTheStore => 'Quran Pro-ны дүкенде қолдаңыз';

  @override
  String get surah => 'Сүре';

  @override
  String get tasbih => 'Тәсбих';

  @override
  String get tasbihSettings => 'Тәсбих параметрлері';

  @override
  String get tellUsWhatToImprove => 'Нені жақсартуды айтыңыз';

  @override
  String get termsOfUse => 'Пайдалану шарттары';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro-ны пайдаланғаныңызға рақмет. Дүкендегі бағалау өнім парақшасы дайын болғанда қосылады.';

  @override
  String get thereIsNoDeityExceptAllah => 'Аллаһтан басқа құдай жоқ';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Аллаһтан басқа күш пен қуат жоқ';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Бұл еске салуларды бейімдеуге және прогресіңізді бақылауға көмектеседі.';

  @override
  String get tigerSEye => 'Жолбарыс көзі';

  @override
  String get today => 'Бүгін';

  @override
  String get total => 'Барлығы';

  @override
  String get totalHasanat => 'БАРЛЫҚ ХАСАНАТ';

  @override
  String get trackProgress => 'Прогресті бақылау';

  @override
  String get trackYourReadingAndAchievements =>
      'Оқуыңыз бен жетістіктеріңізді бақылаңыз.';

  @override
  String get tryAgain => 'Қайталап көріңіз';

  @override
  String get undo => 'Кері қайтару';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Барлық тақырып пен безендіруді ашыңыз';

  @override
  String get usageGuidelines => 'Пайдалану ережелері';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro-ны жеке ғибадат, білім алу және күнделікті исламдық амалдар үшін құрметпен пайдаланыңыз.';

  @override
  String get viewAll => 'Барлығын көру';

  @override
  String get w => 'Б';

  @override
  String get welcome => 'Қош келдіңіз';

  @override
  String get west => 'Батыс';

  @override
  String get yaHayyuYaQayyum => 'Йа Хайю Йа Қаййум';

  @override
  String get youReAllSet => 'Бәрі дайын!';

  @override
  String get yourProgress => 'Прогресіңіз';

  @override
  String get continueLabel => 'Жалғастыру';

  @override
  String get amethyst => 'Аметист';

  @override
  String get indonesian => 'Индонезия тілі';

  @override
  String get turkish => 'Түрік тілі';

  @override
  String get vietnamese => 'Вьетнам тілі';

  @override
  String get turquoise => 'Феруза';

  @override
  String get wood => 'Ағаш';

  @override
  String get left => 'қалды';

  @override
  String get stayInspiredOnYourHomeScreen => 'Басты экраныңызда шабыт алыңыз.';

  @override
  String get settings => 'Параметрлер';

  @override
  String get rounds => 'Айналымдар';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Намаз еске салғыштары және толық экранды оятқыш';

  @override
  String get holyMessage => 'Күнделікті еске салу';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Қолданбаның барлық параметрлері бір жерде';

  @override
  String get aboutQuranProDescription =>
      'Намаз уақыты, Қибла, Quran оқу және тәспіх — бір күнделікті серік.';

  @override
  String get feedbackDescription =>
      'Пікіріңізді support@quranpro.app мекенжайына жіберіңіз. Ұсыныстарыңыз намаз, Quran, Қибла және тәспіх бөлімдерін жақсартуға көмектеседі.';

  @override
  String get stopAudio => 'Дыбысты тоқтату';

  @override
  String get previousAyah => 'Алдыңғы аят';

  @override
  String get nextAyah => 'Келесі аят';

  @override
  String get reminderRing => 'Дыбыс қосулы';

  @override
  String get reminderVibrate => 'Тек діріл';

  @override
  String get reminderSilent => 'Өшірулі';

  @override
  String get darkMode => 'Қараңғы режим';

  @override
  String get unlimited => 'Шектеусіз';

  @override
  String get skip => 'Өткізу';

  @override
  String get productUnavailableFriendly =>
      'Бұл тауар қазір қолжетімсіз. Кейінірек қайталап көріңіз.';

  @override
  String get restorePurchases => 'Сатып алуларды қалпына келтіру';

  @override
  String get calibratingCompass =>
      'Калибрлеу… телефонды сегіз саны бойынша қозғаңыз';

  @override
  String get estimatedLocation => 'Болжамды орналасу';

  @override
  String get exploreMore => 'Толығырақ';

  @override
  String get dailyToolkit => 'Күнделікті исламдық құралдар';

  @override
  String get toolkitMore => 'More';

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
  String get namesOfAllah => 'Алланың 99 есімі';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Есім немесе мағына іздеу';

  @override
  String get noNamesFound => 'Есімдер табылмады';

  @override
  String get islamicCalendar => 'Ислам күнтізбесі';

  @override
  String get hijriCalendarSubtitle => 'Hijri күндері және ислам мерекелері';

  @override
  String get upcomingIslamicEvents => 'Алдағы оқиғалар';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count күннен кейін',
      one: 'Ертең',
      zero: 'Бүгін',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Ислам Жаңа жылы';

  @override
  String get eventAshura => 'Ашура күні';

  @override
  String get eventMawlid => 'Мәулид ан-Наби';

  @override
  String get eventIsraMiraj => 'Исра және Мирадж';

  @override
  String get eventMidShaban => 'Шағбан ортасы';

  @override
  String get eventRamadanStart => 'Ramadan басталуы';

  @override
  String get eventLaylatAlQadr => 'Қадір түні';

  @override
  String get eventEidAlFitr => 'Ораза айт';

  @override
  String get eventArafah => 'Арафат күні';

  @override
  String get eventEidAlAdha => 'Құрбан айт';

  @override
  String get hijriDateNote =>
      'Hijri күндері (Умм әл-Құра) есептеу арқылы алынады және сіздің жеріңіздегі айды бақылаудан бір күнге айырмашылығы болуы мүмкін.';

  @override
  String get calendarHijri => 'Хижра';

  @override
  String get calendarGregorian => 'Григориан';

  @override
  String get holyMessageText1 =>
      'Араларыңдағы ең жақсысы — мінезі мен ақлағы ең көркем адам. (Сахих Бухари)';

  @override
  String get holyMessageText2 =>
      'Алла сіздердің келбеттеріңізге де, мал-мүліктеріңізге де қарамайды, ол жүректеріңіз бен істеріңізге қарайды. (Муслим)';

  @override
  String get holyMessageText3 =>
      'Алла үшін ең сүйікті амал — аз болса да, ең тұрақты амал. (Бухари)';

  @override
  String get holyMessageText4 =>
      'Мейірімділік — иманның белгісі, мейірімсіздің иманы жоқ. (Муслим)';

  @override
  String get holyMessageText5 => 'Не жақсы сөз айт, не үндеме. (Бухари)';

  @override
  String get aboutTagline =>
      'Намаз, Quran және Аллаһты еске алудағы күнделікті серігіңіз.';

  @override
  String get aboutFeaturesTitle => 'Ішінде не бар';

  @override
  String get aboutFeaturePrayerTitle => 'Намаз уақыты және Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Орналасқан жеріңізге сай нақты уақыт және толық экранды Adhan оятқыштары.';

  @override
  String get aboutFeatureQiblaTitle => 'Қибла бағыты';

  @override
  String get aboutFeatureQiblaBody =>
      'Қайда болсаңыз да Қағбаны көрсететін компас.';

  @override
  String get aboutFeatureQuranTitle => 'Quran оқу';

  @override
  String get aboutFeatureQuranBody =>
      'Барлық 114 сүре, тоқтаған жеріңізден жалғастыруға арналған бетбелгілермен.';

  @override
  String get aboutFeatureTasbihTitle => 'Цифрлық тәспіх';

  @override
  String get aboutFeatureTasbihBody => 'Зікіріңізді бір түртумен санаңыз.';

  @override
  String get aboutFeatureNamesTitle => '99 есім және ислам күнтізбесі';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri күндері және ислам мерекелері.';

  @override
  String get aboutFeatureReminderTitle =>
      'Күнделікті еске салғыштар және серия';

  @override
  String get aboutFeatureReminderBody =>
      'Күн сайын бір хадис және тұрақты болуға көмектесетін серия.';

  @override
  String get prayerTracker => 'Намаз трекері';

  @override
  String get prayerTrackerSubtitle => 'Оқылған намаздарды белгілеңіз';

  @override
  String prayedToday(int count) {
    return 'Бүгін $count/5 намаз оқылды';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer намазын оқылды деп белгілеу';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer уақыты әлі кірген жоқ';
  }

  @override
  String get tapTimelineToMark => 'Белгілеу үшін намаз уақытын түртіңіз';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer оқылды деп белгіленді (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count күндік серия',
      one: '1 күндік серия',
      zero: 'Серия әлі жоқ',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Орындалуы';

  @override
  String get totalPrayersLogged => 'Тіркелген намаздар';

  @override
  String get todayPrayers => 'Бүгін';

  @override
  String get fullDayStreakHint =>
      'Серияға бес намаздың бәрі белгіленген күндер есептеледі.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => 'Жарнамасыз, ғибадатқа толық назар аударыңыз.';

  @override
  String get paywallChoosePlan => 'Тарифті таңдаңыз';

  @override
  String paywallContinue(String price) {
    return 'Жалғастыру · $price';
  }

  @override
  String get paywallOneTimeNote => 'Бір реттік төлем. Жазылым емес.';

  @override
  String get paywallBenefitNoAds => 'Ешбір экранда жарнама жоқ';

  @override
  String get paywallBenefitFocus =>
      'Quran оқыңыз және намаз оқыңыз, ешкім бөгемейді';

  @override
  String get paywallBenefitLifetime => 'Бір рет төлеңіз, мәңгі пайдаланыңыз';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro-ның болашақ жаңартуларын қолдаңыз';

  @override
  String get paywallLifetime => 'Өмір бойы';

  @override
  String get periodModeTitle => 'Етеккір режимі';

  @override
  String get periodModeOff =>
      'Намаз оқымайтын күндері бақылауды кідіртіңіз. Сериясы сақталады.';

  @override
  String periodModeOn(String date) {
    return '$date күнінен бері қосулы. Бұл күндер сериясын үзбейді.';
  }

  @override
  String get periodExcusedDay => 'Кешірімді күн';

  @override
  String get periodLongPressHint =>
      'Күнді кешірімді деп белгілеу үшін оны ұзақ басыңыз.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Бүгін жұма: Jumu\'ah-ға дайындалыңыз және Surah Al-Kahf оқыңыз.';

  @override
  String get fridayReminderSetting => 'Жұма еске салғышы';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah және Surah Al-Kahf, жұма 10:00';

  @override
  String get azkarMorning => 'Таңғы Azkar';

  @override
  String get azkarEvening => 'Кешкі Azkar';

  @override
  String get azkarMorningReminderBody => 'Күнді таңғы зікірмен бастаңыз.';

  @override
  String get azkarEveningReminderBody => 'Кешкі зікір уақыты.';

  @override
  String get azkarReminderSetting => 'Azkar еске салғыштары';

  @override
  String get azkarReminderSettingSubtitle => 'Таңертең 7:00 және кешке 17:00';

  @override
  String get islamicRemindersChannel => 'Ислами еске салғыштар';

  @override
  String get addHomeWidget => 'Басты экранға виджет қосу';

  @override
  String get addHomeWidgetSubtitle =>
      'Келесі намаз және кері санақ бір қарағанда';

  @override
  String get addHomeWidgetUnsupported =>
      'Лаунчеріңіз қолданбадан виджет қоса алмайды. Басты экранды ұзақ басып, Виджеттерді ашыңыз да, Quran Pro таңдаңыз.';

  @override
  String get countdownNotification => 'Хабарландырудағы кері санақ';

  @override
  String get countdownNotificationSubtitle =>
      'Келесі намаз және қалған уақытты хабарландыру тақтасында ұстау';

  @override
  String get azkarTitle => 'Dua және Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim-нен күнделікті зікір';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× қайталау';
  }

  @override
  String get azkarTapToCount => 'Санау үшін карточканы түртіңіз';

  @override
  String get azkarDone => 'Дайын';

  @override
  String get azkarAllDone => 'Барлығы аяқталды. Алла қабыл етсін.';

  @override
  String get azkarReset => 'Басынан бастау';

  @override
  String azkarSource(String source) {
    return 'Дереккөз: $source';
  }

  @override
  String get azkarCatMorning => 'Таң';

  @override
  String get azkarCatEvening => 'Кеш';

  @override
  String get azkarCatAfterPrayer => 'Намаздан кейін';

  @override
  String get azkarCatSleep => 'Ұйықтар алдында';

  @override
  String get azkarCatWaking => 'Оянғанда';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Мешіт';

  @override
  String get azkarCatHome => 'Үйден шығу және кіру';

  @override
  String get azkarCatFood => 'Тамақтану';

  @override
  String get azkarCatTravel => 'Саяхат';

  @override
  String get azkarCatDistress => 'Уайым және қиындық';

  @override
  String get azkarCatForgiveness => 'Кешірім сұрау';

  @override
  String get azkarCatPraise => 'Аллаһты мадақтау';

  @override
  String get widgetPromptTitle => 'Намаз уақыты басты экранда';

  @override
  String get widgetPromptBody =>
      'Қолданбаны ашпай-ақ келесі намазды және тікелей кері санақты көріңіз.';

  @override
  String get widgetPromptAdd => 'Виджет қосу';

  @override
  String get widgetPromptLater => 'Кейінірек';

  @override
  String get khatmTitle => 'Khatm жоспарлаушысы';

  @override
  String get khatmSubtitle => 'Бүкіл Quran-ды кесте бойынша аяқтаңыз';

  @override
  String get khatmChoosePlan => 'Quran-ды аяқтау мерзімі';

  @override
  String khatmDays(int days) {
    return '$days күн';
  }

  @override
  String get khatmStart => 'Жоспарды бастау';

  @override
  String get khatmToday => 'Бүгінгі оқу';

  @override
  String khatmPages(int from, int to) {
    return '$from – $to беттер';
  }

  @override
  String get khatmMarkDone => 'Бүгінгі бөлікті оқыдым';

  @override
  String get khatmTodayDone => 'Бүгінгі бөлік орындалды';

  @override
  String khatmProgress(int page) {
    return '$page / 604 бет';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days күн қалды';
  }

  @override
  String get khatmCurrentPage => 'Оқылған беттер';

  @override
  String get khatmFinished => 'Сіз Quran-ды аяқтадыңыз! Алла қабыл етсін.';

  @override
  String get khatmStartAgain => 'Жаңа khatm бастау';

  @override
  String khatmCompleted(int count) {
    return 'Аяқталған khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Жоспарды өзгерту';

  @override
  String get qadaTitle => 'Qada намаздары';

  @override
  String get qadaSubtitle => 'Қайтарылатын қаза намаздарды санаңыз';

  @override
  String qadaOwedTotal(int count) {
    return 'Қайтаруға $count намаз';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count қайтарылды';
  }

  @override
  String get qadaMakeUp => 'Біреуін қайтардым';

  @override
  String get qadaEstimate => 'Қаза күндерін қосу';

  @override
  String get qadaEstimateHint => 'Күніне әр намаздың біреуін қосады';

  @override
  String get qadaDaysField => 'Күндер';

  @override
  String get qadaAdd => 'Қосу';

  @override
  String khatmPerDay(int pages) {
    return 'Күніне шамамен $pages бет';
  }

  @override
  String get zakatTitle => 'Zakat калькуляторы';

  @override
  String get zakatSubtitle => 'Nisab-тан асатын жинақтың 2,5%-ы';

  @override
  String get zakatAssets => 'Сізде бар мүлік';

  @override
  String get zakatCash => 'Қолма-қол ақша және банк қалдығы';

  @override
  String get zakatGoldGrams => 'Алтын (грамм)';

  @override
  String get zakatSilverGrams => 'Күміс (грамм)';

  @override
  String get zakatInvestments => 'Инвестициялар және сауда тауарлары';

  @override
  String get zakatReceivables => 'Сізге қарыз ақша';

  @override
  String get zakatDebts => 'Қазір төлейтін қарыздар';

  @override
  String get zakatPrices => 'Бүгінгі бағалар (грамға)';

  @override
  String get zakatGoldPrice => 'Алтын бағасы';

  @override
  String get zakatSilverPrice => 'Күміс бағасы';

  @override
  String get zakatNisabBasis => 'Nisab негізі';

  @override
  String get zakatGoldNisab => 'Алтын (85 г)';

  @override
  String get zakatSilverNisab => 'Күміс (595 г)';

  @override
  String get zakatNetWealth => 'Zakat салынатын мүлік';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Төленетін Zakat';

  @override
  String get zakatBelowNisab => 'Nisab-тан төмен: Zakat міндетті емес.';

  @override
  String get zakatNeedPrice =>
      'Nisab есептеу үшін алтын немесе күміс бағасын енгізіңіз.';

  @override
  String get zakatDisclaimer =>
      'Zakat толық ай жылы бойы сақталған мүлікке міндетті. Ерекше жағдайларда ғалымнан сұраңыз.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar және ораза';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan-ға $days күн қалды';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan-ның $day-күні';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor аяқталады';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar-ға дейін';

  @override
  String get ramadanUntilSuhoor => 'Suhoor аяқталғанға дейін';

  @override
  String get ramadanFastLog => 'Менің оразаларым';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total күн ораза ұсталды';
  }

  @override
  String get ramadanFastHint => 'Оразалы деп белгілеу үшін күнді түртіңіз.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor еске салғышы';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramadan кезінде Fajr-дан 45 минут бұрын';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor уақыты';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr $time. Одан бұрын ішіп-жеп алыңыз.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor және Iftar үшін намаз уақыттары қажет.';

  @override
  String get ramadanDuaIftar => 'Iftar кезіндегі Dua';

  @override
  String get azkarCatIftar => 'Ауыз ашу';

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
  String get verseOfTheDay => 'Күннің Ayah-ы';

  @override
  String get shortcutsNow => 'Қазір';

  @override
  String get shortcutKhatmToday => 'Бүгінгі Quran оқу';

  @override
  String get shortcutStartKhatm => 'Khatm жоспарлау';

  @override
  String get hifzTitle => 'Жаттау';

  @override
  String get hifzSubtitle => 'Аяттарды жадыңызда қалғанша қайталаңыз';

  @override
  String hifzRange(int from, int to) {
    return 'Аяттар $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Әр аятты қайталау';

  @override
  String get hifzRounds => 'Бүкіл аралықты қайталау';

  @override
  String get hifzEndless => 'Тоқтатқанша';

  @override
  String get hifzHideText => 'Араб мәтінін жасыру';

  @override
  String get hifzHideTextHint => 'Өзіңізді тексеру үшін аятты түртіңіз';

  @override
  String get hifzStart => 'Жаттауды бастау';

  @override
  String get hifzStop => 'Тоқтату';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Аят $ayah · $rep/$reps · $round-айналым';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu және намаз нұсқаулығы';

  @override
  String get guideSubtitle => 'Қадамдап';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Намаз';

  @override
  String get guideNote =>
      'Сүнниттік кең таралған тәжірибеге сәйкес. Мәзһабтар арасында кейбір бөлшектер өзгеше; үйренгеніңізге сүйеніңіз.';

  @override
  String guideStep(int n) {
    return '$n-қадам';
  }

  @override
  String get wudu1T => 'Ниет және Bismillah';

  @override
  String get wudu1B => 'Жүрегіңізде wudu алуға ниет етіп, Bismillah айтыңыз.';

  @override
  String get wudu2T => 'Қолды жуу';

  @override
  String get wudu2B =>
      'Екі қолды білекке дейін үш рет жуыңыз, саусақ арасын да.';

  @override
  String get wudu3T => 'Ауызды шаю';

  @override
  String get wudu3B => 'Ауызға су алып, шайқап, түкіріп тастаңыз, үш рет.';

  @override
  String get wudu4T => 'Мұрынды шаю';

  @override
  String get wudu4B =>
      'Оң қолмен мұрынға су тартып, сол қолмен сіңбіріңіз, үш рет.';

  @override
  String get wudu5T => 'Бетті жуу';

  @override
  String get wudu5B =>
      'Бүкіл бетті, шаш өсетін жерден иекке дейін және құлақтан құлаққа дейін, үш рет жуыңыз.';

  @override
  String get wudu6T => 'Қолды шынтаққа дейін жуу';

  @override
  String get wudu6B =>
      'Оң қолды саусақ ұшынан шынтақты қоса үш рет жуыңыз, содан кейін сол қолды.';

  @override
  String get wudu7T => 'Басқа мәсіх тарту';

  @override
  String get wudu7B =>
      'Дымқыл қолмен басты алдынан артына, қайта алдына қарай бір рет сипаңыз.';

  @override
  String get wudu8T => 'Құлаққа мәсіх тарту';

  @override
  String get wudu8B =>
      'Сұқ саусақпен құлақтың ішін, бас бармақпен сыртын бір рет сипаңыз.';

  @override
  String get wudu9T => 'Аяқты жуу';

  @override
  String get wudu9B =>
      'Оң аяқты тобықты қоса үш рет жуыңыз, саусақ арасын да, содан кейін сол аяқты.';

  @override
  String get wudu10T => 'Wudu-дан кейінгі Dua';

  @override
  String get wudu10B => 'Куәлік беріп, Алладан тазартуын сұраңыз.';

  @override
  String get salah1T => 'Қибла жаққа бұрылу';

  @override
  String get salah1B =>
      'Wudu-мен Қиблаға қарап тұрып, жүрегіңізде намазға ниет етіңіз.';

  @override
  String get salah2T => 'Бастапқы takbir';

  @override
  String get salah2B => 'Қолыңызды көтеріп, бастау үшін Allahu Akbar айтыңыз.';

  @override
  String get salah3T => 'Тік тұру және оқу';

  @override
  String get salah3B =>
      'Оң қолды сол қолдың үстіне қойыңыз. Surah Al-Fatiha оқып, содан кейін басқа сүре немесе бірнеше аят оқыңыз.';

  @override
  String get salah4T => 'Иілу (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar айтып, арқаңызды түзу ұстап, қолдарыңызды тізеге қойып еңкейіңіз.';

  @override
  String get salah5T => 'Rukoo-дан тіктелу';

  @override
  String get salah5B =>
      'Бірінші сөзді айта отырып тіктеліңіз, түзу тұрғанда екіншісін айтыңыз.';

  @override
  String get salah6T => 'Сәждеге бару (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar айтып, маңдайыңызбен және мұрныңызбен, екі алақаныңызбен, екі тізеңізбен және аяқ саусақтарыңызбен сәждеге жығылыңыз.';

  @override
  String get salah7T => 'Екі sujood арасында отыру';

  @override
  String get salah7B =>
      'Allahu Akbar айтып, сәл отырыңыз, содан кейін екінші sujood-ты дәл солай жасаңыз. Бұл бір rak\'ah-ты аяқтайды.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'Әр екінші rak\'ah-тан кейін отырып, tashahhud оқыңыз.';

  @override
  String get salah9T => 'Пайғамбарға салауат';

  @override
  String get salah9B =>
      'Соңғы отырғанда tashahhud-тан кейін Пайғамбарымызға ﷺ салауат айтыңыз.';

  @override
  String get salah10T => 'Қорытынды salam';

  @override
  String get salah10B =>
      'Бетіңізді оңға, содан кейін солға бұрып, әр жолы As-salamu alaykum wa rahmatullah айтыңыз.';

  @override
  String get salahRakahs =>
      'Парыз rak\'ah-тар: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer оқылды';
  }

  @override
  String get prayerDoneAccept => 'Алла намазыңызды қабыл етсін';

  @override
  String prayerDoneToday(int count) {
    return 'Бүгін: $count/5 намаз';
  }

  @override
  String get prayerDoneAllFive => 'Бүгін бес уақыт намаз толық оқылды!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count сауап';
  }

  @override
  String get prayerDoneContinue => 'Жалғастыру';

  @override
  String get prayerDoneDouble => 'x2 · Жарнама көру';

  @override
  String get prayerDoneDoubled => 'Екі еселенді!';

  @override
  String get alarmStop => 'ТОҚТАТУ';

  @override
  String get alarmSwipeHint => 'Тоқтату үшін жоғары немесе төмен сырғытыңыз';

  @override
  String get alarmOpenApp => 'Қолданбаны ашу';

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
  String get splashAdsNotice => 'Бұл әрекетте жарнама болуы мүмкін';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr және $asr намазынан кейін';
  }

  @override
  String get azkarDoneToday => 'Бүгін орындалды';

  @override
  String get skinsTitle => 'Тақырыптар';

  @override
  String get skinsSettingsSubtitle =>
      'Қолданба тақырыптары мен тәсбих моншақтары';

  @override
  String get skinsTabApp => 'Қолданба тақырыбы';

  @override
  String get skinsTabBeads => 'Тәсбих моншақтары';

  @override
  String get skinEmerald => 'Зүмрет';

  @override
  String get skinEmeraldDesc => 'Терең зүмрет пен жұмсақ алтын';

  @override
  String get skinDesert => 'Шөл ымырты';

  @override
  String get skinDesertDesc => 'Жылы құм, кәріптас нұры, құмдақтар';

  @override
  String get skinMedina => 'Мәдина түні';

  @override
  String get skinMedinaDesc => 'Түн ортасы индигосы, ай мен жұлдыздар';

  @override
  String get skinAndalus => 'Андалусия лағылы';

  @override
  String get skinAndalusDesc =>
      'Тақа аркалар астындағы бордо мен қызғылт алтын';

  @override
  String get skinIsfahan => 'Исфахан тақтайшалары';

  @override
  String get skinIsfahanDesc => 'Сегіз бұрышты жұлдызды көгілдір тақтайшалар';

  @override
  String get skinAmethyst => 'Аметист';

  @override
  String get skinAmethystDesc => 'Өрілген шеңберлі күлгін түн';

  @override
  String get skinOnyxGold => 'Оникс пен алтын';

  @override
  String get skinOnyxGoldDesc => 'Қап-қара түс, таза алтын тор мен жиек';

  @override
  String get skinRamadan => 'Рамазан түні';

  @override
  String get skinRamadanDesc => 'Көк көк, алтын шамдар, күмбездер мен ай';

  @override
  String get beadWood => 'Агар ағашы';

  @override
  String get beadJade => 'Жасыл нефрит';

  @override
  String get beadOnyx => 'Қара оникс';

  @override
  String get beadLapis => 'Лазурит';

  @override
  String get beadCarnelian => 'Қызыл сердолик';

  @override
  String get beadPearl => 'Інжу';

  @override
  String get beadAmethyst => 'Аметист';

  @override
  String get beadTurquoise => 'Бирюза';

  @override
  String get beadTigersEye => 'Жолбарыс көзі';

  @override
  String get beadGolden => 'Алтын филигрань';

  @override
  String get skinInUse => 'Қолданылуда';

  @override
  String get skinApply => 'Қолдану';

  @override
  String get skinFree => 'Тегін';

  @override
  String get skinLocked => 'Құлыптаулы';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Хасанатқа жет';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count зікірге жет';
  }

  @override
  String get skinWatchAd => 'Жарнама көру: 3 күнге сынап көру';

  @override
  String get skinPremiumOnly => 'Тек Premium үшін';

  @override
  String get skinGetPremium => 'Premium арқылы мәңгіге ашу';

  @override
  String get skinAdNotReady =>
      'Жарнама әлі дайын емес. Біраздан кейін қайталап көріңіз.';

  @override
  String skinUnlockedToast(String name) {
    return '$name ашылды!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Хасанатыңыз: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Зікіріңіз: $count';
  }

  @override
  String get skinChooseBeads => 'Моншақ таңдау';

  @override
  String skinTrialLeft(String time) {
    return 'Сынақ · $time қалды';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 күнге ашылды';
  }

  @override
  String get skinRamadanFreeHint => 'Әр Рамазанда тегін';

  @override
  String get skinsTabFrames => 'Жиектер';

  @override
  String get frameHint => 'Сүре атауының айналасындағы жиек. Барлығы тегін.';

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
  String get frameNone => 'Жиексіз';

  @override
  String get frameCartouche => 'Картуш';

  @override
  String get frameClassic => 'Классикалық алтын';

  @override
  String get frameMihrab => 'Михраб аркасы';

  @override
  String get frameOttoman => 'Осман';

  @override
  String get frameStar => 'Жұлдызды ұштар';

  @override
  String get frameVine => 'Жүзім өрнегі';

  @override
  String get frameBeads => 'Інжу жиегі';

  @override
  String get frameRoyal => 'Патша тәжі';

  @override
  String get notificationPermissionNeeded =>
      'Бұл ескертуді алу үшін Параметрлерде хабарландыруларға рұқсат беріңіз.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Жаңа тақырыптар мен моншақтар: барлығын 7 күн тегін қолданып көріңіз. $time қалды';
  }

  @override
  String get newBadge => 'ЖАҢА';

  @override
  String get iapSuccessTitle => 'Сатып алу аяқталды';

  @override
  String iapSuccessBody(String product) {
    return '$product енді сізде. Қолданбаны қолдағаныңызға рахмет!';
  }

  @override
  String get iapRestoredTitle => 'Сатып алу қалпына келтірілді';

  @override
  String iapRestoredBody(String product) {
    return '$product осы құрылғыда қайта белсенді.';
  }

  @override
  String get iapFailedTitle => 'Сатып алу орындалмады';

  @override
  String get iapFailedBody =>
      'Ақшаңыз алынған жоқ. Байланысты және төлем әдісін тексеріп, қайталап көріңіз.';

  @override
  String get iapUnlockSkins => 'Барлық тақырыптар мен тасбих моншақтары ашылды';

  @override
  String get iapChooseTheme => 'Тақырыпты таңдаңыз';

  @override
  String get hifzGuide =>
      'Жаттау үшін осында түртіңіз: аяттарды қайталап, өзіңізді тексеру үшін мәтінді жасырыңыз';

  @override
  String get gotIt => 'Түсінікті';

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
  String get alarmVibrateOnly => 'Бұл намаз үшін тек діріл';

  @override
  String get prayerAlertQuestion => 'Намаз уақыты туралы қалай хабарласын?';

  @override
  String get prayerAlertAdhan => 'Азан';

  @override
  String get prayerAlertChangeLater =>
      'Мұны басты экранда әр намаз үшін өзгертуге болады.';

  @override
  String get inviteFriends => 'Достарды шақыру';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Шақырған әр күні $points ұпай алыңыз';
  }

  @override
  String get inviteSheetTitle => 'Достарды шақырып, ұпай жинаңыз';

  @override
  String get inviteRewardYou => 'Сіз, күніне бір рет';

  @override
  String get inviteRewardFriend => 'Досыңыз, орнатқанда';

  @override
  String get inviteDoneToday => 'Бүгін алынды, ертең қайта келіңіз';

  @override
  String get inviteSheetBody =>
      'Достарыңыз намазды өткізіп алмауы үшін Quran Pro-мен бөлісіңіз. Ұпайлар тақырыптар мен тәсбих моншақтарын ашады.';

  @override
  String get inviteShareButton => 'Шақыру сілтемесін бөлісу';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ассаламу алейкум! Мен намаз уақыттары, азан, құбыла және Құран үшін Quran Pro қолданамын. Менің сілтемем арқылы орнатып, $points тегін ұпай алыңыз: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Досыңыздан құттықтау сыйлығы';

  @override
  String get pointsTaskInvite => 'Досты шақыру';

  @override
  String get appNewsSetting => 'Қолданба жаңалықтары';

  @override
  String get appNewsSettingSubtitle =>
      'Қолданба жаңартулары және анда-санда еске салулар';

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
