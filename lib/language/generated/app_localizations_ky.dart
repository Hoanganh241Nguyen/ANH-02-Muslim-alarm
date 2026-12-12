// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kirghiz Kyrgyz (`ky`).
class AppLocalizationsKy extends AppLocalizations {
  AppLocalizationsKy([String locale = 'ky']) : super(locale);

  @override
  String get week => 'Апта';

  @override
  String get month => 'Ай';

  @override
  String get lifetime => 'Бардык убакыт';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ишиңизден бир аз тыныгып, Аллах үчүн убакыт бөлүңүз.';

  @override
  String get prayerAlarmDefaultName => 'Намаз';

  @override
  String productUnavailable(Object id) {
    return '$id товары сатып алууга жеткиликсиз.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId сатып алынды!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId сатып алуусу калыбына келтирилди!';
  }

  @override
  String daysCount(Object count) {
    return '$count күн';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'КИЙИНКИ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Меккеге чейинки аралык: $distance км';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes мүнөттөн кийин эскертүү';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName намазынын убактысы келди';
  }

  @override
  String roundValue(Object round) {
    return 'Айлампа: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language тандалды';
  }

  @override
  String juzNumber(Object juz) {
    return '$juz-жуз';
  }

  @override
  String pageNumber(Object page) {
    return '$page-бет';
  }

  @override
  String hizbNumber(Object hizb) {
    return '$hizb-хизб';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: $verse-аят';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count аят';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Аят номери: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total аяттын $current-и';
  }

  @override
  String get selectSurah => 'Сүрөнү тандаңыз';

  @override
  String get meccan => 'МЕККЕЛИК';

  @override
  String get medinan => 'МАДИНАЛЫК';

  @override
  String levelNumber(Object level) {
    return '$level-ДЕҢГЭЭЛ';
  }

  @override
  String get surahAlBaqarah2238 => '(Бакара сүрөсү 2:238)';

  @override
  String get text1juz => '1 жуз';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 бет';

  @override
  String get text100dhikr => '100 зикир';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 бет';

  @override
  String get text28cclearsky => '28°C - Ачык асман';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 бет';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Тиркеме жөнүндө';

  @override
  String get aboutQuranPro => 'Quran Pro жөнүндө';

  @override
  String get activity => 'Активдүүлүк';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Жарнама жүктөлүүдө. Бир аздан кийин кайра аракет кылыңыз.';

  @override
  String get addCustomDhikr => 'Өз зикириңизди кошуу';

  @override
  String get addCustomDhikr2 => 'Өз зикириңизди кошуу';

  @override
  String get addDhikr => 'Зикир кошуу';

  @override
  String get adjustPosition => 'ОРДУН ТУУРАЛОО';

  @override
  String get afternoon => 'ТҮШТӨН КИЙИН';

  @override
  String get alMasjidAlHaram => 'Аль-Масжид аль-Харам';

  @override
  String get alhamdulillahiRabbilAlamin => 'Алхамдулиллахи Раббиль Аламин';

  @override
  String get alignedToQibla => 'КЫБЫЛАГА БАГЫТТАЛДЫ';

  @override
  String get allPraiseIsDueToAllah => 'Бардык мактоо Аллахка таандык';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Бардык премиум мүмкүнчүлүктөр арзандатылган баада';

  @override
  String get allInOneQuranApp => 'Баары бириккен Куран тиркемеси';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Аллах мага жетиштүү; Андан башка кудай жок';

  @override
  String get allahIsTheGreatest => 'Аллах — эң Улуу';

  @override
  String get allahuAkbar => 'Аллаху Акбар';

  @override
  String get allahummaSalliAlaMuhammad => 'Аллахумма салли аля Мухаммад';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Жайгашууга уруксат бериңиз же камдык графикти колдонуу үчүн «Кайталоо» баскычын басыңыз.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Намаз убактыларын жана күнүмдүк эскертүүлөрдү алуу үчүн билдирмелерге уруксат бериңиз.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Тиркемеге фондо иштөөгө уруксат бериңиз';

  @override
  String get app => 'Тиркеме';

  @override
  String get arabic => 'Арабча';

  @override
  String get asr => 'Аср';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Аузу билляхи мин аш-шайтани р-ражим';

  @override
  String get avg => 'Орт.';

  @override
  String get ayah => 'Аят';

  @override
  String get batteryOptimization => 'Батареяны оптималдаштыруу';

  @override
  String get beautifulWidgets => 'Кооз виджеттер';

  @override
  String get bestValue => 'ЭҢ ПАЙДАЛУУ';

  @override
  String get blackOnyx => 'Кара оникс';

  @override
  String get bookmarks => 'Кыстармалар';

  @override
  String get brightIvoryInterface => 'Ачык пил сөөгү түсүндөгү интерфейс';

  @override
  String get calculatingDistance => 'Аралык эсептелүүдө...';

  @override
  String get calibrateYourDirection => 'Багытыңызды тууралаңыз';

  @override
  String get cancel => 'Жокко чыгаруу';

  @override
  String get change => 'Өзгөртүү';

  @override
  String get changeTasbihMode => 'Тасбих режимин өзгөртөсүзбү?';

  @override
  String get chooseDhikr => 'Зикирди тандаңыз';

  @override
  String get chooseDisplayLanguage => 'Интерфейс тилин тандаңыз';

  @override
  String get chooseTheme => 'Теманы тандаңыз';

  @override
  String get chooseYourPreferredLanguage => 'Өзүңүзгө ыңгайлуу тилди тандаңыз';

  @override
  String get clickOrSwipeToCount => 'Саноо үчүн басыңыз же сыдырыңыз';

  @override
  String get close => 'Жабуу';

  @override
  String get closeCustomGoal => 'Өзүмдүк максатты жабуу';

  @override
  String get completeAtLeast33Dhikr => 'Кеминде 33 зикир аткарыңыз';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Жүрөгүңүздү Ыйык Куран менен байланыштырыңыз.';

  @override
  String get continueReading => 'Окууну улантуу';

  @override
  String get countsPerRound => 'Бир айлампадагы саны';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Чебер жасалган руханий асыл таштар менен коллекцияңызды толуктаңыз.';

  @override
  String get current => 'УЧУРДАГЫ';

  @override
  String get current2 => 'Учурдагы';

  @override
  String get currentLocationToMecca => 'Учурдагы жайгашуудан Меккеге чейин';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Жаңы режимде учурдагы прогресс нөлгө түшөт.';

  @override
  String get currentStreak => 'Учурдагы серия';

  @override
  String get custom => 'Өзүмдүк';

  @override
  String get customDhikr => 'Өзүмдүк зикир';

  @override
  String get customGoal => 'Өзүмдүк максат';

  @override
  String get customPrayerSounds => 'Өз намаз үндөрүңүз';

  @override
  String get dailyGoal => 'Күндүк максат';

  @override
  String get dailyQuests => 'Күндүк тапшырмалар';

  @override
  String get dailyQuranReminder => 'Күнүмдүк Куран эскертүүсү';

  @override
  String get dailyReminders => 'Күнүмдүк эскертүүлөр';

  @override
  String get dailyTasbih => 'Күндүк тасбих';

  @override
  String get dark => 'Караңгы';

  @override
  String get dawn => 'ТАҢ';

  @override
  String get debug => 'Мүчүлүштүктөрдү оңдоо';

  @override
  String get dhikr => 'Зикир';

  @override
  String get dhikrActivity => 'Зикир активдүүлүгү';

  @override
  String get dhuAlHijjah => 'Зулхижжа';

  @override
  String get dhuAlQadah => 'Зулкада';

  @override
  String get dhuhr => 'Бешим';

  @override
  String get direction => 'БАГЫТ';

  @override
  String get disableBatteryOptimization => 'Батареяны оптималдаштырууну өчүрүү';

  @override
  String get disableOptimization => 'ОПТИМАЛДАШТЫРУУНУ ӨЧҮРҮҮ';

  @override
  String get distance => 'АРАЛЫК';

  @override
  String get e => 'Ч';

  @override
  String get eGHasbunallah => 'мис. ХасбунАллах';

  @override
  String get east => 'Чыгыш';

  @override
  String get enableAutoStart => 'Автостартты күйгүзүү';

  @override
  String get enableNotifications => 'Билдирмелерди күйгүзүү';

  @override
  String get notificationsEnabled => 'Билдирмелер күйгүзүлгөн';

  @override
  String get enableReminders => 'Эскертүүлөрдү күйгүзүү';

  @override
  String get english => 'Англисче';

  @override
  String get enterYourName => 'Атыңызды жазыңыз';

  @override
  String get equipped => 'ТАНДАЛГАН';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Куран окууну жагымдуу кылган бардык нерсе.';

  @override
  String get fajr => 'Багымдат';

  @override
  String get feedback => 'Пикир';

  @override
  String get first => 'Биринчи';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Так натыйжа үчүн телефонду тегиз кармаңыз жана магниттик буюмдардан алыс болуңуз.';

  @override
  String get free => 'Эркин';

  @override
  String get fullBundle => 'Толук топтом';

  @override
  String get getAnAdFreeExperienceForever =>
      'Жарнамасыз колдонууну түбөлүккө алыңыз';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Эскертүү алып, окууну үзгүлтүксүз улантыңыз.';

  @override
  String get getStarted => 'Баштоо';

  @override
  String get gloryAndPraiseBeToAllah => 'Аллах пак жана Ага мактоо болсун';

  @override
  String get gloryBeToAllah => 'Аллах бардык кемчиликтен пак';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Улуу Аллах бардык кемчиликтен пак';

  @override
  String get goToHome => 'Башкы бетке өтүү';

  @override
  String get goldenEngraved => 'Алтын оюмдуу';

  @override
  String get greenJade => 'Жашыл нефрит';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ханой, Вьетнам';

  @override
  String get haptic => 'Дирилдөө';

  @override
  String get hasanatHub => 'Хасанат борбору';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Хасбияллаху ля иляха илля Хува';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Башкы бет';

  @override
  String get howYourDataIsHandled => 'Маалыматыңыз кандай иштетилет';

  @override
  String get iSeekForgivenessFromAllah => 'Аллахтан кечирим сурайм';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Каргышка калган шайтандан Аллахка сыйынам';

  @override
  String get immediateAlerts => 'Дароо эскертүүлөр';

  @override
  String get inTheNameOfAllah => 'Аллахтын ысымы менен';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Чындыгында биз Аллахка таандыкпыз жана Ага кайтабыз';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Инна лилляхи ва инна иляйхи ражиун';

  @override
  String get isha => 'Куптан';

  @override
  String get jumadaAlAwwal => 'Жумада аль-Аввал';

  @override
  String get jumadaAlThani => 'Жумада ас-Сани';

  @override
  String get juz => 'ЖУЗ';

  @override
  String get juz2 => 'Жуз';

  @override
  String get keepAdhanAlarmsReliable => 'Азан сигналдары ишенимдүү болсун';

  @override
  String get keepItUpYouReDoingGreat =>
      'Ушундай улантыңыз! Сонун жасап жатасыз.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Тиркеме жабылса да, азан өз убагында угулат.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Ля хаула ва ля куввата илля биллях';

  @override
  String get laIlahaIllallah => 'Ля иляха иллаллах';

  @override
  String get language => 'Тил';

  @override
  String get lapisLazuli => 'Лазурит';

  @override
  String get last7Days => 'Акыркы 7 күн';

  @override
  String get later => 'КИЙИНЧЕРЭЭК';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Куран менен кооз сапарыңызды баштайлы.';

  @override
  String get letSPersonalizeYourExperience =>
      'Тиркемени өзүңүзгө\nыңгайлаштыралы';

  @override
  String get light => 'Жарык';

  @override
  String get lightMode => 'Жарык режим';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Бүгүн каалаган аятты угуңуз же окуңуз';

  @override
  String get locating => 'Жайгашуу аныкталууда...';

  @override
  String get location => 'Жайгашуу';

  @override
  String get locationPermissionsAreDenied => 'Жайгашууга уруксат берилген жок';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Жайгашууга уруксат биротоло тыюу салынган.';

  @override
  String get locationServicesAreDisabled => 'Жайгашуу кызматтары өчүрүлгөн.';

  @override
  String get longestStreak => 'Эң узун серия';

  @override
  String get maghrib => 'Шам';

  @override
  String get maybeLater => 'Балким кийинчерээк';

  @override
  String get meccaSaudiArabia => 'Мекке, Сауд Арабиясы';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Раббим, кечир жана ырайым кыл';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Раббим, Сен түшүргөн ар бир жакшылыкка муктажмын';

  @override
  String get myLordIncreaseMeInKnowledge => 'Раббим, илимимди арттыр';

  @override
  String get myLordMakeItEasyAndDoNot => 'Раббим, жеңилдет, кыйындатпа';

  @override
  String get n => 'Т';

  @override
  String get nameOptional => 'Аты (милдеттүү эмес)';

  @override
  String get next => 'Кийинки';

  @override
  String get nextDhikr => 'Кийинки зикир';

  @override
  String get nextPrayer => 'КИЙИНКИ НАМАЗ';

  @override
  String get night => 'ТҮН';

  @override
  String get nightEmeraldInterface => 'Түнкү изумруд интерфейс';

  @override
  String get noBookmarksYet => 'Азырынча кыстармалар жок';

  @override
  String get noon => 'ТҮШ';

  @override
  String get north => 'Түндүк';

  @override
  String get northeast => 'Түндүк-чыгыш';

  @override
  String get northwest => 'Түндүк-батыш';

  @override
  String get notificationsAlarm => 'Билдирмелер жана ойготкуч';

  @override
  String get notificationsForPrayerTimes => 'Намаз убактылары үчүн билдирмелер';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Оо Аллах, Мухаммадга салават бере көр';

  @override
  String get oEverLivingOSustainer => 'Оо Тирүү Зат, оо Баарын Кармоочу';

  @override
  String get openAutoStart => 'АВТОСТАРТТЫ АЧУУ';

  @override
  String get optimizeAdhanPerformance => 'Азандын иштешин жакшыртуу';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Раббибиз, бизге бул дүйнөдө жакшылык бере көр';

  @override
  String get page => 'БЕТ';

  @override
  String get pearl => 'Бермет';

  @override
  String get personalizeYourAdhanNotifications =>
      'Азан билдирмелерин ыңгайлаштырыңыз';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Ааламдардын Раббиси Аллахка мактоо болсун';

  @override
  String get prayerAlarms => 'Намаз ойготкучтары';

  @override
  String get prayerSchedule => 'Намаз убактылары';

  @override
  String get prayerTimeNotifications => 'Намаз убактысынын билдирмелери';

  @override
  String get prayerTimesAreLoading => 'Намаз убактылары жүктөлүүдө';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Намаз убактылары, кыбыла, Куран окуу жана тасбих — бир күнүмдүк жолдошто.';

  @override
  String get prayerQuranQibla => 'НАМАЗ • КУРАН • КЫБЫЛА';

  @override
  String get premiumThemes => 'Премиум темалар';

  @override
  String get preparingYourSpiritualJourney =>
      'Руханий сапарыңыз даярдалууда...';

  @override
  String get previousDhikr => 'Мурунку зикир';

  @override
  String get privacyChoices => 'Купуялык тандоолору';

  @override
  String get privacyPolicy => 'Купуялык саясаты';

  @override
  String get qibla => 'Кыбыла';

  @override
  String get qiblaFinder => 'Кыбыланы табуу';

  @override
  String get qiblaMap => 'Кыбыла картасы';

  @override
  String get quran => 'Куран';

  @override
  String get quranPlayback => 'Куранды ойнотуу';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro намаз убактыларын, кыбыланы, Куран окууну жана тасбихти бир жөнөкөй күнүмдүк жолдошко бириктирет.';

  @override
  String get quranProPreferences => 'Quran Pro жөндөөлөрү';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro таанышуу жана прогресс жөндөөлөрүн ушул түзмөктө сактайт. Аналитика туруктуулукту жана сапатты жакшыртуу үчүн колдонулушу мүмкүн.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro тасбих прогрессиңизди ушул түзмөктө сактайт. Аналитика тиркеменин туруктуулугун жана сапатын жакшыртуу үчүн колдонулушу мүмкүн.';

  @override
  String get quranRecitation => 'Куран кырааты';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Раббана атина фид-дунья хасана';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Рабби инни лима анзальта иляйя мин хайрин факир';

  @override
  String get rabbiYassirWaLaTuassir => 'Рабби яссир ва ля туассир';

  @override
  String get rabbiZidniIlma => 'Рабби зидни ильма';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Раббигфир вархам ва анта хайрур-рахимин';

  @override
  String get rabiAlAwwal => 'Раби аль-Аввал';

  @override
  String get rabiAlThani => 'Раби ас-Сани';

  @override
  String get rateApp => 'Тиркемени баалоо';

  @override
  String get rateQuranPro => 'Quran Pro\'ну баалоо';

  @override
  String get readListen => 'Окуу жана угуу';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Куранды кооз кыраат менен окуңуз.';

  @override
  String get recent => 'Акыркылар';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo жана Huawei үчүн сунушталат';

  @override
  String get redCarnelian => 'Кызыл акык';

  @override
  String get remindMeAt => 'Эскертүү убактысы';

  @override
  String get removeAds => 'Жарнаманы өчүрүү';

  @override
  String get requestingLocationPermission => 'Жайгашууга уруксат суралууда...';

  @override
  String get reset => 'Тазалоо';

  @override
  String get retry => 'Кайталоо';

  @override
  String get returnToCompass => 'Компаска кайтуу';

  @override
  String get s => 'Тү';

  @override
  String get save => 'Сактоо';

  @override
  String get saveGoal => 'Максатты сактоо';

  @override
  String get searchSurahNumberArabic => 'Сүрө, номер, арабча издөө...';

  @override
  String get searchSurah => 'Сүрө издөө...';

  @override
  String get selectLanguage => 'Тилди тандаңыз';

  @override
  String get selectTheThemeYouLike => 'Жаккан теманы тандаңыз';

  @override
  String get selectYourBead => 'Тасбих данегин тандаңыз';

  @override
  String get shop => 'Дүкөн';

  @override
  String get shopCustomization => 'Дүкөн жана жасалгалоо';

  @override
  String get sound => 'Үн';

  @override
  String get south => 'Түштүк';

  @override
  String get southeast => 'Түштүк-чыгыш';

  @override
  String get southwest => 'Түштүк-батыш';

  @override
  String get specialOccasionsAndMore => 'Өзгөчө күндөр жана башкалар';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Дүкөндөгү баалоо тиркеменин барагы жарыялангандан кийин иштейт.';

  @override
  String get subhanallahiWaBihamdihi => 'СубханАллахи ва бихамдихи';

  @override
  String get subhanallahilAzim => 'СубханАллахиль Азим';

  @override
  String get sunset => 'КҮН БАТЫШЫ';

  @override
  String get supportQuranProOnTheStore => 'Quran Pro\'ну дүкөндө колдоңуз';

  @override
  String get surah => 'Сүрө';

  @override
  String get tasbih => 'Тасбих';

  @override
  String get tasbihSettings => 'Тасбих жөндөөлөрү';

  @override
  String get tellUsWhatToImprove => 'Эмнени жакшыртуу керектигин жазыңыз';

  @override
  String get termsOfUse => 'Колдонуу шарттары';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro\'ну колдонгонуңуз үчүн рахмат. Дүкөндөгү баалоо тиркеменин барагы жарыялангандан кийин иштейт.';

  @override
  String get thereIsNoDeityExceptAllah => 'Аллахтан башка кудай жок';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Аллахтан башка эч кимде күч да, кубат да жок';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Бул эскертүүлөрдү ыңгайлаштырууга жана прогрессиңизди көзөмөлдөөгө жардам берет.';

  @override
  String get tigerSEye => 'Жолборс көзү';

  @override
  String get today => 'Бүгүн';

  @override
  String get total => 'Баары';

  @override
  String get totalHasanat => 'БАРДЫК ХАСАНАТ';

  @override
  String get trackProgress => 'Прогрессти көзөмөлдөө';

  @override
  String get trackYourReadingAndAchievements =>
      'Окууңузду жана жетишкендиктериңизди көзөмөлдөңүз.';

  @override
  String get tryAgain => 'Кайра аракет кылуу';

  @override
  String get undo => 'Артка кайтаруу';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Бардык темаларды жана жасалгаларды ачыңыз';

  @override
  String get usageGuidelines => 'Колдонуу эрежелери';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro\'ну сый-урмат менен жеке ибадат, билим алуу жана күнүмдүк исламий адаттар үчүн колдонуңуз.';

  @override
  String get viewAll => 'Баарын көрүү';

  @override
  String get w => 'Б';

  @override
  String get welcome => 'Кош келиңиз';

  @override
  String get west => 'Батыш';

  @override
  String get yaHayyuYaQayyum => 'Я Хайю Я Кайюм';

  @override
  String get youReAllSet => 'Баары даяр!';

  @override
  String get yourProgress => 'Прогрессиңиз';

  @override
  String get continueLabel => 'Улантуу';

  @override
  String get amethyst => 'Аметист';

  @override
  String get indonesian => 'Индонезияча';

  @override
  String get turkish => 'Түркчө';

  @override
  String get vietnamese => 'Вьетнамча';

  @override
  String get turquoise => 'Фируза';

  @override
  String get wood => 'Жыгач';

  @override
  String get left => 'калды';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Башкы экраныңызда шыктанып жүрүңүз.';

  @override
  String get settings => 'Жөндөөлөр';

  @override
  String get rounds => 'Айлампалар';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Намаз эскертмелери жана толук экрандуу ойготкуч';

  @override
  String get holyMessage => 'Күнүмдүк эскертме';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Колдонмонун бардык жөндөөлөрү бир жерде';

  @override
  String get aboutQuranProDescription =>
      'Намаз убактысы, Кыбыла, Quran окуу жана тасбих — бир күнүмдүк жолдош.';

  @override
  String get feedbackDescription =>
      'Пикириңизди support@quranpro.app дарегине жөнөтүңүз. Сунуштарыңыз намаз, Quran, Кыбыла жана тасбих бөлүмдөрүн жакшыртууга жардам берет.';

  @override
  String get stopAudio => 'Үндү токтотуу';

  @override
  String get previousAyah => 'Мурунку аят';

  @override
  String get nextAyah => 'Кийинки аят';

  @override
  String get reminderRing => 'Үн күйүк';

  @override
  String get reminderVibrate => 'Титирөө гана';

  @override
  String get reminderSilent => 'Өчүк';

  @override
  String get darkMode => 'Караңгы режим';

  @override
  String get unlimited => 'Чексиз';

  @override
  String get skip => 'Өткөрүп жиберүү';

  @override
  String get productUnavailableFriendly =>
      'Бул продукт азыр жеткиликсиз. Кийинчерээк кайра аракет кылыңыз.';

  @override
  String get restorePurchases => 'Сатып алууларды калыбына келтирүү';

  @override
  String get calibratingCompass =>
      'Калибрлөө… телефонду сегиз сан боюнча кыймылдатыңыз';

  @override
  String get estimatedLocation => 'Болжолдуу жайгашуу';

  @override
  String get exploreMore => 'Көбүрөөк';

  @override
  String get dailyToolkit => 'Күнүмдүк ислам куралдары';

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
  String get namesOfAllah => 'Алланын 99 ысымы';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Ысым же мааниси боюнча издөө';

  @override
  String get noNamesFound => 'Ысымдар табылган жок';

  @override
  String get islamicCalendar => 'Ислам жылнаамасы';

  @override
  String get hijriCalendarSubtitle => 'Hijri күндөрү жана ислам майрамдары';

  @override
  String get upcomingIslamicEvents => 'Алдыдагы окуялар';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count күндөн кийин',
      one: 'Эртең',
      zero: 'Бүгүн',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Ислам Жаңы жылы';

  @override
  String get eventAshura => 'Ашура күнү';

  @override
  String get eventMawlid => 'Мавлид ан-Наби';

  @override
  String get eventIsraMiraj => 'Исра жана Миъраж';

  @override
  String get eventMidShaban => 'Шаабан ортосу';

  @override
  String get eventRamadanStart => 'Ramadan башталышы';

  @override
  String get eventLaylatAlQadr => 'Кадыр түнү';

  @override
  String get eventEidAlFitr => 'Орозо айт';

  @override
  String get eventArafah => 'Арафат күнү';

  @override
  String get eventEidAlAdha => 'Курман айт';

  @override
  String get hijriDateNote =>
      'Hijri күндөрү (Умм аль-Кура) эсептелет жана сиздин жериңиздеги айды байкоодон бир күнгө айырмалануусу мүмкүн.';

  @override
  String get calendarHijri => 'Хижра';

  @override
  String get calendarGregorian => 'Григориан';

  @override
  String get holyMessageText1 =>
      'Араңыздагы эң жакшысы — адеби жана мүнөзү эң көркөм адам. (Сахих Бухари)';

  @override
  String get holyMessageText2 =>
      'Алла силердин келбетиңерге жана мал-мүлкүңөргө карабайт, жүрөгүңөргө жана иштериңерге карайт. (Муслим)';

  @override
  String get holyMessageText3 =>
      'Алла үчүн эң сүйкүмдүү иш — аз болсо да, эң туруктуусу. (Бухари)';

  @override
  String get holyMessageText4 =>
      'Боорукерлик — ыймандын белгиси, боорукер эмеске ыйман жок. (Муслим)';

  @override
  String get holyMessageText5 => 'Жакшы сөз айт же унчукпа. (Бухари)';

  @override
  String get aboutTagline =>
      'Намаз, Quran жана Аллахты эстөөдөгү күнүмдүк жолдошуңуз.';

  @override
  String get aboutFeaturesTitle => 'Ичинде эмне бар';

  @override
  String get aboutFeaturePrayerTitle => 'Намаз убактысы жана Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Жайгашкан жериңизге ылайык так убакыт жана толук экрандуу Adhan ойготкучтары.';

  @override
  String get aboutFeatureQiblaTitle => 'Кыбыла багыты';

  @override
  String get aboutFeatureQiblaBody =>
      'Кайда болбоңуз, Каабаны көрсөткөн компас.';

  @override
  String get aboutFeatureQuranTitle => 'Quran окуу';

  @override
  String get aboutFeatureQuranBody =>
      'Бардык 114 сүрө, токтогон жериңизден улантуу үчүн бетбелгилер менен.';

  @override
  String get aboutFeatureTasbihTitle => 'Санариптик тасбих';

  @override
  String get aboutFeatureTasbihBody => 'Зикириңизди бир басуу менен санаңыз.';

  @override
  String get aboutFeatureNamesTitle => '99 ысым жана ислам жылнаамасы';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri күндөрү жана ислам майрамдары.';

  @override
  String get aboutFeatureReminderTitle => 'Күнүмдүк эскертмелер жана серия';

  @override
  String get aboutFeatureReminderBody =>
      'Күн сайын бир хадис жана туруктуу болууга жардам берген серия.';

  @override
  String get prayerTracker => 'Намаз трекери';

  @override
  String get prayerTrackerSubtitle => 'Окулган намаздарды белгилеңиз';

  @override
  String prayedToday(int count) {
    return 'Бүгүн $count/5 намаз окулду';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer намазын окулду деп белгилөө';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer убактысы али киргени жок';
  }

  @override
  String get tapTimelineToMark => 'Белгилөө үчүн намаз убактысын басыңыз';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer окулду деп белгиленди (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count күндүк серия',
      one: '1 күндүк серия',
      zero: 'Серия али жок',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Аткарылышы';

  @override
  String get totalPrayersLogged => 'Катталган намаздар';

  @override
  String get todayPrayers => 'Бүгүн';

  @override
  String get fullDayStreakHint =>
      'Серияга беш намаздын баары белгиленген күндөр эсептелет.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => 'Жарнамасыз, ибадатка толук көңүл буруңуз.';

  @override
  String get paywallChoosePlan => 'Тарифти тандаңыз';

  @override
  String paywallContinue(String price) {
    return 'Улантуу · $price';
  }

  @override
  String get paywallOneTimeNote => 'Бир жолку төлөм. Жазылуу эмес.';

  @override
  String get paywallBenefitNoAds => 'Эч бир экранда жарнама жок';

  @override
  String get paywallBenefitFocus =>
      'Quran окуңуз жана намаз окуңуз, эч ким тоскоол болбойт';

  @override
  String get paywallBenefitLifetime => 'Бир жолу төлөңүз, түбөлүккө колдонуңуз';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro\'нун келечектеги жаңыртууларын колдоңуз';

  @override
  String get paywallLifetime => 'Өмүр бою';

  @override
  String get periodModeTitle => 'Айыз режими';

  @override
  String get periodModeOff =>
      'Намаз окулбаган күндөрү көзөмөлдү тындырыңыз. Сериясы сакталат.';

  @override
  String periodModeOn(String date) {
    return '$date күнүнөн бери күйүк. Бул күндөр сериясын үзбөйт.';
  }

  @override
  String get periodExcusedDay => 'Шарттуу күн';

  @override
  String get periodLongPressHint =>
      'Күндү шарттуу деп белгилөө үчүн аны узак басыңыз.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Бүгүн жума: Jumu\'ah\'ка даярданыңыз жана Surah Al-Kahf окуңуз.';

  @override
  String get fridayReminderSetting => 'Жума эскертмеси';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah жана Surah Al-Kahf, жума 10:00';

  @override
  String get azkarMorning => 'Таңкы Azkar';

  @override
  String get azkarEvening => 'Кечки Azkar';

  @override
  String get azkarMorningReminderBody => 'Күндү таңкы зикир менен баштаңыз.';

  @override
  String get azkarEveningReminderBody => 'Кечки зикир убактысы.';

  @override
  String get azkarReminderSetting => 'Azkar эскертмелери';

  @override
  String get azkarReminderSettingSubtitle =>
      'Эртең менен 7:00 жана кечинде 17:00';

  @override
  String get islamicRemindersChannel => 'Ислам эскертмелери';

  @override
  String get addHomeWidget => 'Башкы экранга виджет кошуу';

  @override
  String get addHomeWidgetSubtitle =>
      'Кийинки намаз жана кайра санак бир караганда';

  @override
  String get addHomeWidgetUnsupported =>
      'Лаунчериңиз колдонмодон виджет кошо албайт. Башкы экранды узак басып, Виджеттерди ачыңыз да, Quran Pro\'ну тандаңыз.';

  @override
  String get countdownNotification => 'Билдирмедеги кайра санак';

  @override
  String get countdownNotificationSubtitle =>
      'Кийинки намаз жана калган убакытты билдирме тилкесинде көрсөтүү';

  @override
  String get azkarTitle => 'Dua жана Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim\'ден күнүмдүк зикир';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× кайталоо';
  }

  @override
  String get azkarTapToCount => 'Саноо үчүн карточканы басыңыз';

  @override
  String get azkarDone => 'Даяр';

  @override
  String get azkarAllDone => 'Баары бүттү. Алла кабыл кылсын.';

  @override
  String get azkarReset => 'Кайра баштоо';

  @override
  String azkarSource(String source) {
    return 'Булак: $source';
  }

  @override
  String get azkarCatMorning => 'Таң';

  @override
  String get azkarCatEvening => 'Кеч';

  @override
  String get azkarCatAfterPrayer => 'Намаздан кийин';

  @override
  String get azkarCatSleep => 'Уктоодон мурун';

  @override
  String get azkarCatWaking => 'Ойгонгондо';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Мечит';

  @override
  String get azkarCatHome => 'Үйдөн чыгуу жана кирүү';

  @override
  String get azkarCatFood => 'Тамактануу';

  @override
  String get azkarCatTravel => 'Саякат';

  @override
  String get azkarCatDistress => 'Тынчсыздануу жана кыйынчылык';

  @override
  String get azkarCatForgiveness => 'Кечирим суроо';

  @override
  String get azkarCatPraise => 'Аллахты даңазалоо';

  @override
  String get widgetPromptTitle => 'Намаз убактысы башкы экранда';

  @override
  String get widgetPromptBody =>
      'Колдонмону ачпай эле кийинки намазды жана түз кайра санакты көрүңүз.';

  @override
  String get widgetPromptAdd => 'Виджет кошуу';

  @override
  String get widgetPromptLater => 'Кийинчерээк';

  @override
  String get khatmTitle => 'Khatm пландагычы';

  @override
  String get khatmSubtitle => 'Бүт Quran\'ды график боюнча бүтүрүңүз';

  @override
  String get khatmChoosePlan => 'Quran\'ды бүтүрүү мөөнөтү';

  @override
  String khatmDays(int days) {
    return '$days күн';
  }

  @override
  String get khatmStart => 'Планды баштоо';

  @override
  String get khatmToday => 'Бүгүнкү окуу';

  @override
  String khatmPages(int from, int to) {
    return '$from – $to беттер';
  }

  @override
  String get khatmMarkDone => 'Бүгүнкү бөлүктү окудум';

  @override
  String get khatmTodayDone => 'Бүгүнкү бөлүк аткарылды';

  @override
  String khatmProgress(int page) {
    return '$page / 604 бет';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days күн калды';
  }

  @override
  String get khatmCurrentPage => 'Окулган беттер';

  @override
  String get khatmFinished => 'Сиз Quran\'ды бүтүрдүңүз! Алла кабыл кылсын.';

  @override
  String get khatmStartAgain => 'Жаңы khatm баштоо';

  @override
  String khatmCompleted(int count) {
    return 'Бүткөн khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Планды өзгөртүү';

  @override
  String get qadaTitle => 'Qada намаздары';

  @override
  String get qadaSubtitle => 'Кайтарыла турган калган намаздарды эсептеңиз';

  @override
  String qadaOwedTotal(int count) {
    return 'Кайтарууга $count намаз';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count кайтарылды';
  }

  @override
  String get qadaMakeUp => 'Бирөөнү кайтардым';

  @override
  String get qadaEstimate => 'Калган күндөрдү кошуу';

  @override
  String get qadaEstimateHint => 'Күнүнө ар бир намаздан бирден кошот';

  @override
  String get qadaDaysField => 'Күндөр';

  @override
  String get qadaAdd => 'Кошуу';

  @override
  String khatmPerDay(int pages) {
    return 'Күнүнө болжолдуу $pages бет';
  }

  @override
  String get zakatTitle => 'Zakat калькулятору';

  @override
  String get zakatSubtitle => 'Nisab\'дан ашкан топтомдун 2,5%';

  @override
  String get zakatAssets => 'Сизде эмне бар';

  @override
  String get zakatCash => 'Накта акча жана банктагы калдык';

  @override
  String get zakatGoldGrams => 'Алтын (грамм)';

  @override
  String get zakatSilverGrams => 'Күмүш (грамм)';

  @override
  String get zakatInvestments => 'Инвестициялар жана соода товарлары';

  @override
  String get zakatReceivables => 'Сизге карыз акча';

  @override
  String get zakatDebts => 'Азыр төлөнүүчү карыздар';

  @override
  String get zakatPrices => 'Бүгүнкү баалар (граммына)';

  @override
  String get zakatGoldPrice => 'Алтындын баасы';

  @override
  String get zakatSilverPrice => 'Күмүштүн баасы';

  @override
  String get zakatNisabBasis => 'Nisab негизи';

  @override
  String get zakatGoldNisab => 'Алтын (85 г)';

  @override
  String get zakatSilverNisab => 'Күмүш (595 г)';

  @override
  String get zakatNetWealth => 'Zakat салынуучу мал-мүлк';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Төлөнүүчү Zakat';

  @override
  String get zakatBelowNisab => 'Nisab\'дан төмөн: Zakat милдеттүү эмес.';

  @override
  String get zakatNeedPrice =>
      'Nisab эсептөө үчүн алтын же күмүштүн баасын киргизиңиз.';

  @override
  String get zakatDisclaimer =>
      'Zakat толук ай жылы бою сакталган мал-мүлккө милдеттүү. Өзгөчө учурларда аалымдан сураңыз.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar жана орозо';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan\'га $days күн калды';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan\'дын $day-күнү';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor аяктайт';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar\'га чейин';

  @override
  String get ramadanUntilSuhoor => 'Suhoor аяктаганга чейин';

  @override
  String get ramadanFastLog => 'Менин орозолорум';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total күн орозо кармалды';
  }

  @override
  String get ramadanFastHint => 'Орозолуу деп белгилөө үчүн күндү басыңыз.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor эскертмеси';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramadan учурунда Fajr\'дан 45 мүнөт мурун';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor убактысы';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr саат $time. Ага чейин ичип-жеп алыңыз.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor жана Iftar үчүн намаз убактылары керек.';

  @override
  String get ramadanDuaIftar => 'Iftar\'дагы Dua';

  @override
  String get azkarCatIftar => 'Ооз ачуу';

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
  String get verseOfTheDay => 'Күндүн Ayah\'ы';

  @override
  String get shortcutsNow => 'Азыр';

  @override
  String get shortcutKhatmToday => 'Бүгүнкү Quran окуу';

  @override
  String get shortcutStartKhatm => 'Khatm пландоо';

  @override
  String get hifzTitle => 'Жаттоо';

  @override
  String get hifzSubtitle => 'Аяттарды эсиңизде калганча кайталаңыз';

  @override
  String hifzRange(int from, int to) {
    return 'Аяттар $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Ар бир аятты кайталоо';

  @override
  String get hifzRounds => 'Бүт аралыкты кайталоо';

  @override
  String get hifzEndless => 'Токтотмоюнча';

  @override
  String get hifzHideText => 'Араб текстин жашыруу';

  @override
  String get hifzHideTextHint => 'Өзүңүздү текшерүү үчүн аятты басыңыз';

  @override
  String get hifzStart => 'Жаттоону баштоо';

  @override
  String get hifzStop => 'Токтотуу';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Аят $ayah · $rep/$reps · $round-айлампа';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu жана намаз колдонмосу';

  @override
  String get guideSubtitle => 'Кадам-кадам менен';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Намаз';

  @override
  String get guideNote =>
      'Сунниттик кеңири таралган практикага ылайык. Мазхабдар ортосунда айрым майда-чүйдөлөр айырмаланат; үйрөнгөнүңүзгө таяныңыз.';

  @override
  String guideStep(int n) {
    return '$n-кадам';
  }

  @override
  String get wudu1T => 'Ният жана Bismillah';

  @override
  String get wudu1B => 'Жүрөгүңүздө wudu алууга ният кылып, Bismillah айтыңыз.';

  @override
  String get wudu2T => 'Колду жуу';

  @override
  String get wudu2B =>
      'Эки колду билекке чейин үч жолу жуңуз, манжалардын арасын да.';

  @override
  String get wudu3T => 'Оозду чаюу';

  @override
  String get wudu3B =>
      'Ооздун ичине суу алып, чайкап, түкүрүп салыңыз, үч жолу.';

  @override
  String get wudu4T => 'Мурунду чаюу';

  @override
  String get wudu4B =>
      'Оң кол менен мурунга суу тартып, сол кол менен сыгыңыз, үч жолу.';

  @override
  String get wudu5T => 'Бетти жуу';

  @override
  String get wudu5B =>
      'Бүт бетти, чач өскөн жерден ээкке чейин жана кулактан кулакка чейин, үч жолу жуңуз.';

  @override
  String get wudu6T => 'Колдорду жуу';

  @override
  String get wudu6B =>
      'Оң колду манжанын учунан чыканакты кошо үч жолу жуңуз, андан кийин сол колду.';

  @override
  String get wudu7T => 'Башты сыйпоо';

  @override
  String get wudu7B =>
      'Нымдуу кол менен башты алдынан артына, кайра алдына карай бир жолу сыйпаңыз.';

  @override
  String get wudu8T => 'Кулактарды сыйпоо';

  @override
  String get wudu8B =>
      'Сөөмөй менен кулактын ичин, баш бармак менен сыртын бир жолу сыйпаңыз.';

  @override
  String get wudu9T => 'Буттарды жуу';

  @override
  String get wudu9B =>
      'Оң бутту ашыкты кошо үч жолу жуңуз, манжалардын арасын да, андан кийин сол бутту.';

  @override
  String get wudu10T => 'Wudu\'дан кийинки Dua';

  @override
  String get wudu10B => 'Күбөлүк айтып, Алладан тазалоону сураңыз.';

  @override
  String get salah1T => 'Кыбылага бурулуу';

  @override
  String get salah1B =>
      'Wudu менен Кыбылага карап туруп, жүрөгүңүздө намазга ният кылыңыз.';

  @override
  String get salah2T => 'Баштоочу takbir';

  @override
  String get salah2B =>
      'Колдоруңузду көтөрүп, баштоо үчүн Allahu Akbar айтыңыз.';

  @override
  String get salah3T => 'Түз туруу жана окуу';

  @override
  String get salah3B =>
      'Оң колду сол колдун үстүнө коюңуз. Surah Al-Fatiha окуп, андан кийин башка сүрө же бир нече аят окуңуз.';

  @override
  String get salah4T => 'Ийилүү (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar айтып, белиңизди түз кармап, колдоруңузду тизеге коюп ийилиңиз.';

  @override
  String get salah5T => 'Rukoo\'дан түзөлүү';

  @override
  String get salah5B =>
      'Биринчи сөздү айтып түзөлүңүз, түз турганда экинчисин айтыңыз.';

  @override
  String get salah6T => 'Сажда кылуу (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar айтып, мандайыңыз жана мурдуңуз, эки алакан, эки тизе жана бут манжаларыңыз менен сажда кылыңыз.';

  @override
  String get salah7T => 'Эки sujood ортосунда отуруу';

  @override
  String get salah7B =>
      'Allahu Akbar айтып, бир аз отуруңуз, андан кийин экинчи sujood\'ду ушундай эле кылыңыз. Бул бир rak\'ah\'ты аяктайт.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Ар бир экинчи rak\'ah\'тан кийин отуруп, tashahhud окуңуз.';

  @override
  String get salah9T => 'Пайгамбарга салават';

  @override
  String get salah9B =>
      'Акыркы отурганда tashahhud\'дан кийин Пайгамбарыбызга ﷺ салават айтыңыз.';

  @override
  String get salah10T => 'Жыйынтыктоочу salam';

  @override
  String get salah10B =>
      'Жүзүңүздү оңго, андан кийин солго буруп, ар жолу As-salamu alaykum wa rahmatullah айтыңыз.';

  @override
  String get salahRakahs =>
      'Парз rak\'ah\'тар: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer окулду';
  }

  @override
  String get prayerDoneAccept => 'Алла намазыңызды кабыл кылсын';

  @override
  String prayerDoneToday(int count) {
    return 'Бүгүн: $count/5 намаз';
  }

  @override
  String get prayerDoneAllFive => 'Бүгүн беш убак намаздын баары окулду!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count сооп';
  }

  @override
  String get prayerDoneContinue => 'Улантуу';

  @override
  String get prayerDoneDouble => 'x2 · Жарнама көрүү';

  @override
  String get prayerDoneDoubled => 'Эки эсе болду!';

  @override
  String get alarmStop => 'ТОКТОТУУ';

  @override
  String get alarmSwipeHint => 'Токтотуу үчүн өйдө же ылдый сүрүңүз';

  @override
  String get alarmOpenApp => 'Колдонмону ачуу';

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
  String get splashAdsNotice => 'Бул аракетте жарнама болушу мүмкүн';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr жана $asr намазынан кийин';
  }

  @override
  String get azkarDoneToday => 'Бүгүн аткарылды';

  @override
  String get skinsTitle => 'Темалар';

  @override
  String get skinsSettingsSubtitle =>
      'Колдонмо темалары жана тасбих мончоктору';

  @override
  String get skinsTabApp => 'Колдонмо темасы';

  @override
  String get skinsTabBeads => 'Тасбих мончоктору';

  @override
  String get skinEmerald => 'Зымырыт';

  @override
  String get skinEmeraldDesc => 'Терең зымырыт жана жумшак алтын';

  @override
  String get skinDesert => 'Чөл кечи';

  @override
  String get skinDesertDesc => 'Жылуу кум, янтарь жарык, дөбөлөр';

  @override
  String get skinMedina => 'Медина түнү';

  @override
  String get skinMedinaDesc => 'Түнкү индиго, айдын жаңысы жана жылдыздар';

  @override
  String get skinAndalus => 'Андалус лаалы';

  @override
  String get skinAndalusDesc => 'Така аркалар астындагы бордо жана роза алтын';

  @override
  String get skinIsfahan => 'Исфахан плиткалары';

  @override
  String get skinIsfahanDesc => 'Сегиз бурчтуу жылдыздуу көгүлтүр плиткалар';

  @override
  String get skinAmethyst => 'Аметист';

  @override
  String get skinAmethystDesc => 'Айкалышкан тегеректүү күлгүн түн';

  @override
  String get skinOnyxGold => 'Оникс жана алтын';

  @override
  String get skinOnyxGoldDesc => 'Кап-кара, таза алтын тор жана алкак';

  @override
  String get skinRamadan => 'Рамазан түнү';

  @override
  String get skinRamadanDesc =>
      'Падышалык көк, алтын чырактар, күмбөздөр жана ай';

  @override
  String get beadWood => 'Агар жыгачы';

  @override
  String get beadJade => 'Жашыл нефрит';

  @override
  String get beadOnyx => 'Кара оникс';

  @override
  String get beadLapis => 'Лазурит';

  @override
  String get beadCarnelian => 'Кызыл сердолик';

  @override
  String get beadPearl => 'Бермет';

  @override
  String get beadAmethyst => 'Аметист';

  @override
  String get beadTurquoise => 'Бирюза';

  @override
  String get beadTigersEye => 'Жолборс көзү';

  @override
  String get beadGolden => 'Алтын филигрань';

  @override
  String get skinInUse => 'Колдонулууда';

  @override
  String get skinApply => 'Колдонуу';

  @override
  String get skinFree => 'Акысыз';

  @override
  String get skinLocked => 'Кулпуланган';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Хасанатка жетиңиз';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count зикирге жетиңиз';
  }

  @override
  String get skinWatchAd => 'Жарнама көрүү: 3 күнгө сынап көрүү';

  @override
  String get skinPremiumOnly => 'Premium гана';

  @override
  String get skinGetPremium => 'Premium менен түбөлүккө ачуу';

  @override
  String get skinAdNotReady =>
      'Жарнама али даяр эмес. Бир аздан кийин кайра аракет кылыңыз.';

  @override
  String skinUnlockedToast(String name) {
    return '$name ачылды!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Хасанатыңыз: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Зикириңиз: $count';
  }

  @override
  String get skinChooseBeads => 'Мончок тандоо';

  @override
  String skinTrialLeft(String time) {
    return 'Сынак · $time калды';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 күнгө ачылды';
  }

  @override
  String get skinRamadanFreeHint => 'Ар бир Рамазанда акысыз';

  @override
  String get skinsTabFrames => 'Алкактар';

  @override
  String get frameHint =>
      'Сүрөнүн аталышынын тегерегиндеги алкак. Баары акысыз.';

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
  String get frameNone => 'Алкаксыз';

  @override
  String get frameCartouche => 'Картуш';

  @override
  String get frameClassic => 'Классикалык алтын';

  @override
  String get frameMihrab => 'Михраб аркасы';

  @override
  String get frameOttoman => 'Осмон';

  @override
  String get frameStar => 'Жылдыз учтар';

  @override
  String get frameVine => 'Жүзүм өрнөгү';

  @override
  String get frameBeads => 'Бермет кыры';

  @override
  String get frameRoyal => 'Падышалык таж';

  @override
  String get notificationPermissionNeeded =>
      'Бул эскертмени алуу үчүн Жөндөөлөрдөн билдирмелерге уруксат бериңиз.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Жаңы темалар жана мончоктор: баарын 7 күн акысыз колдонуп көрүңүз. $time калды';
  }

  @override
  String get newBadge => 'ЖАҢЫ';

  @override
  String get iapSuccessTitle => 'Сатып алуу аяктады';

  @override
  String iapSuccessBody(String product) {
    return '$product эми сизде. Колдонмону колдогонуңуз үчүн рахмат!';
  }

  @override
  String get iapRestoredTitle => 'Сатып алуу калыбына келтирилди';

  @override
  String iapRestoredBody(String product) {
    return '$product бул түзмөктө кайра иштеп жатат.';
  }

  @override
  String get iapFailedTitle => 'Сатып алуу ишке ашкан жок';

  @override
  String get iapFailedBody =>
      'Каражатыңыз алынган жок. Байланышты жана төлөм ыкмасын текшерип, кайра аракет кылыңыз.';

  @override
  String get iapUnlockSkins => 'Бардык темалар жана тасбих мончоктору ачылды';

  @override
  String get iapChooseTheme => 'Тема тандаңыз';

  @override
  String get hifzGuide =>
      'Жаттоо үчүн бул жерди басыңыз: аяттарды кайталап, өзүңүздү текшерүү үчүн текстти жашырыңыз';

  @override
  String get gotIt => 'Түшүндүм';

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
  String get alarmVibrateOnly => 'Бул намаз үчүн титирөө гана';

  @override
  String get prayerAlertQuestion => 'Намаз убактысы кантип эскертсин?';

  @override
  String get prayerAlertAdhan => 'Азан';

  @override
  String get prayerAlertChangeLater =>
      'Муну башкы экранда ар бир намаз үчүн өзгөртө аласыз.';

  @override
  String get inviteFriends => 'Досторду чакыруу';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Чакырган ар бир күнү $points упай алыңыз';
  }

  @override
  String get inviteSheetTitle => 'Досторду чакырып, упай топтоңуз';

  @override
  String get inviteRewardYou => 'Сиз, күнүнө бир жолу';

  @override
  String get inviteRewardFriend => 'Досуңуз, орноткондо';

  @override
  String get inviteDoneToday => 'Бүгүн алынды, эртең кайра келиңиз';

  @override
  String get inviteSheetBody =>
      'Досторуңуз намазды өткөрүп жибербеши үчүн Quran Pro менен бөлүшүңүз. Упайлар темаларды жана тасбих мончокторун ачат.';

  @override
  String get inviteShareButton => 'Чакыруу шилтемесин бөлүшүү';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ассаламу алейкум! Мен намаз убактылары, азан, кыбыла жана Куран үчүн Quran Pro колдоном. Менин шилтемем аркылуу орнотуп, $points акысыз упай алыңыз: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Досуңуздан куттуктоо белеги';

  @override
  String get pointsTaskInvite => 'Досту чакыруу';

  @override
  String get appNewsSetting => 'Колдонмо жаңылыктары';

  @override
  String get appNewsSettingSubtitle =>
      'Колдонмо жаңыртуулары жана анда-санда эскертмелер';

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
