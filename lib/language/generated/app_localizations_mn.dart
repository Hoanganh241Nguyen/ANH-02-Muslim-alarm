// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get week => 'Долоо хоног';

  @override
  String get month => 'Сар';

  @override
  String get lifetime => 'Бүх хугацаа';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ажлаасаа түр завсарлаж, Аллахад цаг гаргаарай.';

  @override
  String get prayerAlarmDefaultName => 'Намаз';

  @override
  String productUnavailable(Object id) {
    return '$id бүтээгдэхүүнийг худалдан авах боломжгүй.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId худалдан авалт амжилттай!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId худалдан авалт сэргээгдлээ!';
  }

  @override
  String daysCount(Object count) {
    return '$count өдөр';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'УДАХГҮЙ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Мекка хүртэлх зай: $distance км';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes минутын дараа сануулах';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName намазын цаг болов';
  }

  @override
  String roundValue(Object round) {
    return 'Тойрог: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language сонгогдлоо';
  }

  @override
  String juzNumber(Object juz) {
    return '$juz-р жуз';
  }

  @override
  String pageNumber(Object page) {
    return '$page-р хуудас';
  }

  @override
  String hizbNumber(Object hizb) {
    return '$hizb-р хизб';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: $verse-р аят';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count аят';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Аяа №: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total аяаас $current';
  }

  @override
  String get selectSurah => 'Сура сонгох';

  @override
  String get meccan => 'МЕККИЙН';

  @override
  String get medinan => 'МЕДИНИЙН';

  @override
  String levelNumber(Object level) {
    return '$level-Р ТҮВШИН';
  }

  @override
  String get surahAlBaqarah2238 => '(Аль-Бакара сура 2:238)';

  @override
  String get text1juz => '1 жуз';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 хуудас';

  @override
  String get text100dhikr => '100 зикр';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 хуудас';

  @override
  String get text28cclearsky => '28°C - Цэлмэг тэнгэр';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 хуудас';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Аппын тухай';

  @override
  String get aboutQuranPro => 'Quran Pro-гийн тухай';

  @override
  String get activity => 'Идэвх';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Сурталчилгаа ачаалж байна. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String get addCustomDhikr => 'Өөрийн зикр нэмэх';

  @override
  String get addCustomDhikr2 => 'Өөрийн зикр нэмэх';

  @override
  String get addDhikr => 'Зикр нэмэх';

  @override
  String get adjustPosition => 'БАЙРЛАЛЫГ ТОХИРУУЛАХ';

  @override
  String get afternoon => 'ҮДЭЭС ХОЙШ';

  @override
  String get alMasjidAlHaram => 'Аль-Масжид аль-Харам';

  @override
  String get alhamdulillahiRabbilAlamin => 'Альхамдулиллахи Раббиль Аламин';

  @override
  String get alignedToQibla => 'КИБЛА РУУ ЧИГЛЭВ';

  @override
  String get allPraiseIsDueToAllah => 'Бүх магтаал Аллахад буй';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Бүх премиум боломж хямдралтай үнээр';

  @override
  String get allInOneQuranApp => 'Бүгд нэг дор багтсан Коран апп';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Аллах надад хангалттай; Түүнээс өөр бурхан үгүй';

  @override
  String get allahIsTheGreatest => 'Аллах хамгийн Их';

  @override
  String get allahuAkbar => 'Аллаху Акбар';

  @override
  String get allahummaSalliAlaMuhammad => 'Аллахумма салли аля Мухаммад';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Байршлын зөвшөөрөл өгөх эсвэл нөөц хуваарийг ашиглахын тулд «Дахин оролдох» товчийг дарна уу.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Намазын цаг болон өдөр тутмын сануулга авахын тулд мэдэгдлийг зөвшөөрнө үү.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Аппыг ард ажиллахыг зөвшөөрнө үү';

  @override
  String get app => 'Апп';

  @override
  String get arabic => 'Араб';

  @override
  String get asr => 'Аср';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Аузу билляхи мин аш-шайтани р-ражим';

  @override
  String get avg => 'Дунд.';

  @override
  String get ayah => 'Аят';

  @override
  String get batteryOptimization => 'Батерейн оновчлол';

  @override
  String get beautifulWidgets => 'Гоё виджетүүд';

  @override
  String get bestValue => 'ХАМГИЙН АШИГТАЙ';

  @override
  String get blackOnyx => 'Хар оникс';

  @override
  String get bookmarks => 'Хавчуургууд';

  @override
  String get brightIvoryInterface => 'Цайвар зааны ясан өнгийн интерфейс';

  @override
  String get calculatingDistance => 'Зайг тооцоолж байна...';

  @override
  String get calibrateYourDirection => 'Чиглэлээ тохируулна уу';

  @override
  String get cancel => 'Цуцлах';

  @override
  String get change => 'Өөрчлөх';

  @override
  String get changeTasbihMode => 'Тасбихын горимыг өөрчлөх үү?';

  @override
  String get chooseDhikr => 'Зикр сонгох';

  @override
  String get chooseDisplayLanguage => 'Харагдах хэлээ сонгоно уу';

  @override
  String get chooseTheme => 'Загвар сонгох';

  @override
  String get chooseYourPreferredLanguage => 'Тохиромжтой хэлээ сонгоно уу';

  @override
  String get clickOrSwipeToCount => 'Тоолохын тулд дарах эсвэл шудрана уу';

  @override
  String get close => 'Хаах';

  @override
  String get closeCustomGoal => 'Өөрийн зорилгыг хаах';

  @override
  String get completeAtLeast33Dhikr => 'Дор хаяж 33 зикр хийнэ үү';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Зүрх сэтгэлээ Ариун Корантай холбоорой.';

  @override
  String get continueReading => 'Үргэлжлүүлэн унших';

  @override
  String get countsPerRound => 'Нэг тойрогт ногдох тоо';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Уран нарийн урласан сүнслэг эрдэнийн чулуугаар цуглуулгаа баяжуулаарай.';

  @override
  String get current => 'ОДООГИЙН';

  @override
  String get current2 => 'Одоогийн';

  @override
  String get currentLocationToMecca => 'Одоогийн байршлаас Мекка хүртэл';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Шинэ горимд одоогийн явц тэглэгдэнэ.';

  @override
  String get currentStreak => 'Одоогийн цуваа';

  @override
  String get custom => 'Өөрийн';

  @override
  String get customDhikr => 'Өөрийн зикр';

  @override
  String get customGoal => 'Өөрийн зорилго';

  @override
  String get customPrayerSounds => 'Намазын өөрийн дуу';

  @override
  String get dailyGoal => 'Өдрийн зорилго';

  @override
  String get dailyQuests => 'Өдөр тутмын даалгавар';

  @override
  String get dailyQuranReminder => 'Өдөр тутмын Коран сануулга';

  @override
  String get dailyReminders => 'Өдөр тутмын сануулга';

  @override
  String get dailyTasbih => 'Өдөр тутмын тасбих';

  @override
  String get dark => 'Харанхуй';

  @override
  String get dawn => 'ҮҮР ЦАЙХ';

  @override
  String get debug => 'Алдаа засах';

  @override
  String get dhikr => 'Зикр';

  @override
  String get dhikrActivity => 'Зикрийн идэвх';

  @override
  String get dhuAlHijjah => 'Зуль-Хижжа';

  @override
  String get dhuAlQadah => 'Зуль-Када';

  @override
  String get dhuhr => 'Зухр';

  @override
  String get direction => 'ЧИГЛЭЛ';

  @override
  String get disableBatteryOptimization => 'Батерейн оновчлолыг унтраах';

  @override
  String get disableOptimization => 'ОНОВЧЛОЛЫГ УНТРААХ';

  @override
  String get distance => 'ЗАЙ';

  @override
  String get e => 'З';

  @override
  String get eGHasbunallah => 'ж.нь ХасбунАллах';

  @override
  String get east => 'Зүүн';

  @override
  String get enableAutoStart => 'Автомат эхлүүлэлтийг идэвхжүүлэх';

  @override
  String get enableNotifications => 'Мэдэгдлийг идэвхжүүлэх';

  @override
  String get notificationsEnabled => 'Мэдэгдэл асаалттай';

  @override
  String get enableReminders => 'Сануулгыг идэвхжүүлэх';

  @override
  String get english => 'Англи';

  @override
  String get enterYourName => 'Нэрээ оруулна уу';

  @override
  String get equipped => 'СОНГОГДСОН';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Коран уншихад хэрэгтэй бүхэн энд байна.';

  @override
  String get fajr => 'Фажр';

  @override
  String get feedback => 'Санал хүсэлт';

  @override
  String get first => 'Эхний';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Хамгийн нарийн үр дүнд утсаа хэвтээ байрлалд, соронзон эд зүйлсээс хол байлгана уу.';

  @override
  String get free => 'Чөлөөт';

  @override
  String get fullBundle => 'Бүрэн багц';

  @override
  String get getAnAdFreeExperienceForever =>
      'Сурталчилгаагүй байдлыг үүрд аваарай';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Сануулга аван тогтмол уншаарай.';

  @override
  String get getStarted => 'Эхлэх';

  @override
  String get gloryAndPraiseBeToAllah => 'Аллах ариун бөгөөд Түүнд магтаал буй';

  @override
  String get gloryBeToAllah => 'Аллах ариун';

  @override
  String get gloryBeToAllahTheMagnificent => 'Агуу Аллах ариун';

  @override
  String get goToHome => 'Нүүр хуудас руу очих';

  @override
  String get goldenEngraved => 'Алтан сийлбэр';

  @override
  String get greenJade => 'Ногоон хаш';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ханой, Вьетнам';

  @override
  String get haptic => 'Чичиргээ';

  @override
  String get hasanatHub => 'Хасанат төв';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Хасбияллаху ля иляха илля Хуа';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Нүүр';

  @override
  String get howYourDataIsHandled => 'Таны мэдээллийг хэрхэн боловсруулдаг вэ';

  @override
  String get iSeekForgivenessFromAllah => 'Би Аллахаас өршөөл гуйя';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Хараагдсан шайтанаас Аллахад хоргодъё';

  @override
  String get immediateAlerts => 'Шуурхай мэдэгдэл';

  @override
  String get inTheNameOfAllah => 'Аллахын нэрээр';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Үнэхээр бид Аллахынх бөгөөд Түүн рүү буцна';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Инна лилляхи ва инна иляйхи ражиун';

  @override
  String get isha => 'Иша';

  @override
  String get jumadaAlAwwal => 'Жумада аль-Аввал';

  @override
  String get jumadaAlThani => 'Жумада ас-Сани';

  @override
  String get juz => 'ЖУЗ';

  @override
  String get juz2 => 'Жуз';

  @override
  String get keepAdhanAlarmsReliable => 'Азаны сэрүүлэг найдвартай ажиллана';

  @override
  String get keepItUpYouReDoingGreat => 'Ингэсээр бай! Та маш сайн байна.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Апп хаалттай үед ч азан цагтаа сонсогдоно.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Ля хаула ва ля куввата илля биллях';

  @override
  String get laIlahaIllallah => 'Ля иляха иллаллах';

  @override
  String get language => 'Хэл';

  @override
  String get lapisLazuli => 'Лазурит';

  @override
  String get last7Days => 'Сүүлийн 7 хоног';

  @override
  String get later => 'ДАРАА';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Корантай хамт сайхан аялалаа эхлүүлье.';

  @override
  String get letSPersonalizeYourExperience => 'Аппыг өөрт тань\nтохируулъя';

  @override
  String get light => 'Гэрэлтэй';

  @override
  String get lightMode => 'Гэрэлтэй горим';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Өнөөдөр дурын аятыг сонсох эсвэл унших';

  @override
  String get locating => 'Байршлыг тогтоож байна...';

  @override
  String get location => 'Байршил';

  @override
  String get locationPermissionsAreDenied => 'Байршлын зөвшөөрөл олгогдоогүй';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Байршлын зөвшөөрөл бүрмөсөн хаагдсан.';

  @override
  String get locationServicesAreDisabled =>
      'Байршлын үйлчилгээ унтраалттай байна.';

  @override
  String get longestStreak => 'Хамгийн урт цуваа';

  @override
  String get maghrib => 'Магриб';

  @override
  String get maybeLater => 'Дараа нь';

  @override
  String get meccaSaudiArabia => 'Мекка, Саудын Араб';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Эзэн минь, уучилж, өршөөгөөч';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Эзэн минь, Таны буулгах аливаа сайн сайханд би гачигдаж байна';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Эзэн минь, миний мэдлэгийг нэмэгдүүлээч';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Эзэн минь, хөнгөвчилж, хүндрүүлэхгүй байгаач';

  @override
  String get n => 'Х';

  @override
  String get nameOptional => 'Нэр (заавал бус)';

  @override
  String get next => 'Дараах';

  @override
  String get nextDhikr => 'Дараагийн зикр';

  @override
  String get nextPrayer => 'ДАРААГИЙН НАМАЗ';

  @override
  String get night => 'ШӨНӨ';

  @override
  String get nightEmeraldInterface => 'Шөнийн маргад ногоон интерфейс';

  @override
  String get noBookmarksYet => 'Одоогоор хавчуурга алга';

  @override
  String get noon => 'ҮД';

  @override
  String get north => 'Хойд';

  @override
  String get northeast => 'Зүүн хойд';

  @override
  String get northwest => 'Баруун хойд';

  @override
  String get notificationsAlarm => 'Мэдэгдэл ба сэрүүлэг';

  @override
  String get notificationsForPrayerTimes => 'Намазын цагийн мэдэгдэл';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Өө Аллах, Мухаммадад ерөөл хайрла';

  @override
  String get oEverLivingOSustainer => 'Өө Мөнх Амьд, Өө Тэтгэн Оршоогч';

  @override
  String get openAutoStart => 'АВТОМАТ ЭХЛҮҮЛЭЛТИЙГ НЭЭХ';

  @override
  String get optimizeAdhanPerformance => 'Азаны ажиллагааг сайжруулах';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Эзэн минь, бидэнд энэ хорвоод сайн сайхныг хайрлаач';

  @override
  String get page => 'ХУУДАС';

  @override
  String get pearl => 'Сувд';

  @override
  String get personalizeYourAdhanNotifications =>
      'Азаны мэдэгдлээ тохируулаарай';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Ертөнцүүдийн Эзэн Аллахад магтаал буй';

  @override
  String get prayerAlarms => 'Намазын сэрүүлэг';

  @override
  String get prayerSchedule => 'Намазын хуваарь';

  @override
  String get prayerTimeNotifications => 'Намазын цагийн мэдэгдлүүд';

  @override
  String get prayerTimesAreLoading => 'Намазын цаг ачаалж байна';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Намазын цаг, кибла, Коран унших, тасбих — өдөр тутмын нэг хамтрагчид.';

  @override
  String get prayerQuranQibla => 'НАМАЗ • КОРАН • КИБЛА';

  @override
  String get premiumThemes => 'Премиум загварууд';

  @override
  String get preparingYourSpiritualJourney =>
      'Сүнслэг аялалыг тань бэлдэж байна...';

  @override
  String get previousDhikr => 'Өмнөх зикр';

  @override
  String get privacyChoices => 'Нууцлалын сонголт';

  @override
  String get privacyPolicy => 'Нууцлалын бодлого';

  @override
  String get qibla => 'Кибла';

  @override
  String get qiblaFinder => 'Кибла хайгч';

  @override
  String get qiblaMap => 'Кибла газрын зураг';

  @override
  String get quran => 'Коран';

  @override
  String get quranPlayback => 'Коран тоглуулах';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro нь намазын цаг, кибла, Коран унших, тасбихыг өдөр тутмын нэг энгийн хамтрагчид нэгтгэдэг.';

  @override
  String get quranProPreferences => 'Quran Pro тохиргоо';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro танилцуулга болон явцын тохиргоог энэ төхөөрөмж дээр хадгалдаг. Тогтвортой байдал, чанарыг сайжруулахад аналитик ашиглаж болно.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro таны тасбихын явцыг энэ төхөөрөмж дээр хадгалдаг. Аппын тогтвортой байдал, бүтээгдэхүүний чанарыг сайжруулахад аналитик ашиглаж болно.';

  @override
  String get quranRecitation => 'Коран уншлага';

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
  String get rateApp => 'Аппыг үнэлэх';

  @override
  String get rateQuranPro => 'Quran Pro-г үнэлэх';

  @override
  String get readListen => 'Унших ба сонсох';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Коран судрыг сайхан уншлагатай уншаарай.';

  @override
  String get recent => 'Сүүлд';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo, Huawei-д зөвлөж байна';

  @override
  String get redCarnelian => 'Улаан сердолик';

  @override
  String get remindMeAt => 'Сануулах цаг';

  @override
  String get removeAds => 'Сурталчилгаа арилгах';

  @override
  String get requestingLocationPermission =>
      'Байршлын зөвшөөрөл хүсэж байна...';

  @override
  String get reset => 'Тэглэх';

  @override
  String get retry => 'Дахин оролдох';

  @override
  String get returnToCompass => 'Луужин руу буцах';

  @override
  String get s => 'У';

  @override
  String get save => 'Хадгалах';

  @override
  String get saveGoal => 'Зорилгыг хадгалах';

  @override
  String get searchSurahNumberArabic => 'Сура, дугаар, араб хайх...';

  @override
  String get searchSurah => 'Сура хайх...';

  @override
  String get selectLanguage => 'Хэл сонгох';

  @override
  String get selectTheThemeYouLike => 'Таалагдсан загвараа сонгоно уу';

  @override
  String get selectYourBead => 'Эрихийн сувсаа сонгоно уу';

  @override
  String get shop => 'Дэлгүүр';

  @override
  String get shopCustomization => 'Дэлгүүр ба тохируулга';

  @override
  String get sound => 'Дуу';

  @override
  String get south => 'Урд';

  @override
  String get southeast => 'Зүүн урд';

  @override
  String get southwest => 'Баруун урд';

  @override
  String get specialOccasionsAndMore => 'Онцгой өдрүүд ба бусад';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Дэлгүүрийн үнэлгээ нь аппын хуудас нийтлэгдсэний дараа холбогдоно.';

  @override
  String get subhanallahiWaBihamdihi => 'СубханАллахи ва бихамдихи';

  @override
  String get subhanallahilAzim => 'СубханАллахиль Азим';

  @override
  String get sunset => 'НАР ЖАРГАХ';

  @override
  String get supportQuranProOnTheStore => 'Дэлгүүрт Quran Pro-г дэмжээрэй';

  @override
  String get surah => 'Сура';

  @override
  String get tasbih => 'Тасбих';

  @override
  String get tasbihSettings => 'Тасбихын тохиргоо';

  @override
  String get tellUsWhatToImprove => 'Юуг сайжруулахыг бидэнд хэлээрэй';

  @override
  String get termsOfUse => 'Ашиглах нөхцөл';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro-г ашигласанд баярлалаа. Дэлгүүрийн үнэлгээ нь аппын хуудас нийтлэгдсэний дараа холбогдоно.';

  @override
  String get thereIsNoDeityExceptAllah => 'Аллахаас өөр бурхан үгүй';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Аллахаас өөр хүч ч, чадал ч үгүй';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Энэ нь сануулгыг тохируулж, таны явцыг хянахад тусална.';

  @override
  String get tigerSEye => 'Барын нүд';

  @override
  String get today => 'Өнөөдөр';

  @override
  String get total => 'Нийт';

  @override
  String get totalHasanat => 'НИЙТ ХАСАНАТ';

  @override
  String get trackProgress => 'Явцыг хянах';

  @override
  String get trackYourReadingAndAchievements => 'Уншлага, амжилтаа хянаарай.';

  @override
  String get tryAgain => 'Дахин оролдох';

  @override
  String get undo => 'Буцаах';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Бүх загвар, тохируулгыг нээх';

  @override
  String get usageGuidelines => 'Ашиглалтын журам';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro-г хувийн мөргөл, суралцахуй, өдөр тутмын Исламын зан үйлд хүндэтгэлтэйгээр ашиглана уу.';

  @override
  String get viewAll => 'Бүгдийг харах';

  @override
  String get w => 'Б';

  @override
  String get welcome => 'Тавтай морил';

  @override
  String get west => 'Баруун';

  @override
  String get yaHayyuYaQayyum => 'Я Хайю Я Кайюм';

  @override
  String get youReAllSet => 'Бүх зүйл бэлэн!';

  @override
  String get yourProgress => 'Таны явц';

  @override
  String get continueLabel => 'Үргэлжлүүлэх';

  @override
  String get amethyst => 'Аметист';

  @override
  String get indonesian => 'Индонези';

  @override
  String get turkish => 'Турк';

  @override
  String get vietnamese => 'Вьетнам';

  @override
  String get turquoise => 'Оюу';

  @override
  String get wood => 'Мод';

  @override
  String get left => 'үлдсэн';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Үндсэн дэлгэцэн дээрээ урам зориг аваарай.';

  @override
  String get settings => 'Тохиргоо';

  @override
  String get rounds => 'Тойрог';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Залбирлын сануулга ба бүтэн дэлгэцийн сэрүүлэг';

  @override
  String get holyMessage => 'Өдрийн сануулга';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Аппын бүх тохиргоо нэг дор';

  @override
  String get aboutQuranProDescription =>
      'Залбирлын цаг, Кибла, Quran унших, Tasbih нэг өдөр тутмын хамтрагчид.';

  @override
  String get feedbackDescription =>
      'support@quranpro.app хаяг руу санал хүсэлтээ илгээнэ үү. Таны саналууд Залбирал, Quran, Кибла, Tasbih-ийг сайжруулахад тусална.';

  @override
  String get stopAudio => 'Дууг зогсоох';

  @override
  String get previousAyah => 'Өмнөх аяа';

  @override
  String get nextAyah => 'Дараагийн аяа';

  @override
  String get reminderRing => 'Дуутай';

  @override
  String get reminderVibrate => 'Зөвхөн чичиргээ';

  @override
  String get reminderSilent => 'Унтраалттай';

  @override
  String get darkMode => 'Харанхуй горим';

  @override
  String get unlimited => 'Хязгааргүй';

  @override
  String get skip => 'Алгасах';

  @override
  String get productUnavailableFriendly =>
      'Энэ бүтээгдэхүүн одоогоор боломжгүй байна. Дараа дахин оролдоно уу.';

  @override
  String get restorePurchases => 'Худалдан авалт сэргээх';

  @override
  String get calibratingCompass =>
      'Тохируулж байна… утсаа 8 дүрсээр хөдөлгөнө үү';

  @override
  String get estimatedLocation => 'Ойролцоо байршил';

  @override
  String get exploreMore => 'Судлах';

  @override
  String get dailyToolkit => 'Өдөр тутмын исламын хэрэгслүүд';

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
  String get namesOfAllah => 'Allah-ын 99 нэр';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Нэр эсвэл утгаар хайх';

  @override
  String get noNamesFound => 'Нэр олдсонгүй';

  @override
  String get islamicCalendar => 'Исламын хуанли';

  @override
  String get hijriCalendarSubtitle => 'Hijri огноо ба Исламын үйл явдлууд';

  @override
  String get upcomingIslamicEvents => 'Удахгүй болох үйл явдлууд';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хоногийн дараа',
      one: 'Маргааш',
      zero: 'Өнөөдөр',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Исламын шинэ жил';

  @override
  String get eventAshura => 'Ashura өдөр';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra ба Mi\'raj';

  @override
  String get eventMidShaban => 'Sha\'ban-ы дунд';

  @override
  String get eventRamadanStart => 'Ramadan эхлэх';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Arafah өдөр';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri огноог тооцоолсон (Umm al-Qura) тул таны нутгийн сар харагдах ажиглалтаас нэг өдрөөр зөрж болно.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Та нарын хамгийн сайн нь хамгийн сайн зан чанар, төлөвтэй нь юм. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah таны гадаад төрх, эд хөрөнгийг харахгүй, харин зүрх сэтгэл, үйлсийг чинь хардаг. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Allah-д хамгийн хайртай үйл бол жижиг ч гэсэн тогтмол үргэлжлэх нь юм. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Эелдэг байдал бол итгэлийн шинж; эелдэггүй хүнд итгэл байхгүй. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Сайн үг хэл, үгүй бол чимээгүй бай. (Bukhari)';

  @override
  String get aboutTagline =>
      'Залбирал, Quran болон Allah-ыг дурсахад өдөр тутмын хамтрагч.';

  @override
  String get aboutFeaturesTitle => 'Дотор нь юу байна';

  @override
  String get aboutFeaturePrayerTitle => 'Залбирлын цаг ба Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Таны байршилд тохирсон нарийвчлалтай цаг, бүтэн дэлгэцийн Adhan сэрүүлэгтэй.';

  @override
  String get aboutFeatureQiblaTitle => 'Кибла чиглэл';

  @override
  String get aboutFeatureQiblaBody => 'Хаана ч байсан Кааба руу заасан луужин.';

  @override
  String get aboutFeatureQuranTitle => 'Quran унших';

  @override
  String get aboutFeatureQuranBody =>
      '114 сура бүгд, зогссон газраасаа үргэлжлүүлэх хавчуургатай.';

  @override
  String get aboutFeatureTasbihTitle => 'Дижитал Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Dhikr-ээ нэг товшилтоор тоол.';

  @override
  String get aboutFeatureNamesTitle => '99 нэр ба Исламын хуанли';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri огноо, Исламын баярууд.';

  @override
  String get aboutFeatureReminderTitle => 'Өдөр тутмын сануулга ба цуврал';

  @override
  String get aboutFeatureReminderBody =>
      'Өдөр бүр хадис, тогтмол байхад тусалдаг цуврал.';

  @override
  String get prayerTracker => 'Залбирлын тракер';

  @override
  String get prayerTrackerSubtitle => 'Залбирсан бол тэмдэглэ';

  @override
  String prayedToday(int count) {
    return 'Өнөөдөр $count/5 залбирсан';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer-ыг залбирсан гэж тэмдэглэх';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer хараахан эхлээгүй байна';
  }

  @override
  String get tapTimelineToMark =>
      'Тэмдэглэхийн тулд залбирлын цаг дээр дарна уу';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer залбирсан гэж тэмдэглэгдлээ (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count өдрийн цуврал',
      one: '1 өдрийн цуврал',
      zero: 'Цуврал хараахан алга',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Гүйцэтгэл';

  @override
  String get totalPrayersLogged => 'Бүртгэсэн залбирал';

  @override
  String get todayPrayers => 'Өнөөдөр';

  @override
  String get fullDayStreakHint =>
      'Цувралд таван залбирал бүгд тэмдэглэгдсэн өдрүүд тооцогдоно.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Зар сурталчилгаагүйгээр мөргөлдөө бүрэн анхаараарай.';

  @override
  String get paywallChoosePlan => 'Багцаа сонгоно уу';

  @override
  String paywallContinue(String price) {
    return 'Үргэлжлүүлэх · $price';
  }

  @override
  String get paywallOneTimeNote => 'Нэг удаагийн төлбөр. Захиалга биш.';

  @override
  String get paywallBenefitNoAds => 'Ямар ч дэлгэцэд зар байхгүй';

  @override
  String get paywallBenefitFocus => 'Quran унших, залбирахад саадгүй';

  @override
  String get paywallBenefitLifetime => 'Нэг удаа төлөөд үүрд эзэмш';

  @override
  String get paywallBenefitSupport => 'Quran Pro-ийн ирээдүйн шинэчлэлийг дэмж';

  @override
  String get paywallLifetime => 'Насан туршид';

  @override
  String get periodModeTitle => 'Сарын тэмдгийн горим';

  @override
  String get periodModeOff =>
      'Залбирдаггүй өдрүүдэд хяналтыг түр зогсооно. Таны цуврал хадгалагдана.';

  @override
  String periodModeOn(String date) {
    return '$date-аас хойш асаалттай. Эдгээр өдрүүд цувралыг тасалдуулахгүй.';
  }

  @override
  String get periodExcusedDay => 'Чөлөөлөгдсөн';

  @override
  String get periodLongPressHint =>
      'Огноог удаан дарж чөлөөлөгдсөн өдөр гэж тэмдэглэ.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Өнөөдөр Баасан: Jumu\'ah-д бэлдэж, Surah Al-Kahf уншаарай.';

  @override
  String get fridayReminderSetting => 'Баасан гарагийн сануулга';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah ба Surah Al-Kahf, Баасан 10:00';

  @override
  String get azkarMorning => 'Өглөөний Azkar';

  @override
  String get azkarEvening => 'Оройн Azkar';

  @override
  String get azkarMorningReminderBody => 'Өдрөө өглөөний дуртгалаар эхлээрэй.';

  @override
  String get azkarEveningReminderBody => 'Оройн дуртгалын цаг боллоо.';

  @override
  String get azkarReminderSetting => 'Azkar сануулга';

  @override
  String get azkarReminderSettingSubtitle => 'Өглөө 7:00 ба орой 17:00';

  @override
  String get islamicRemindersChannel => 'Исламын сануулга';

  @override
  String get addHomeWidget => 'Үндсэн дэлгэцэнд виджет нэмэх';

  @override
  String get addHomeWidgetSubtitle =>
      'Дараагийн залбирал ба тоолуур нэг харцаар';

  @override
  String get addHomeWidgetUnsupported =>
      'Таны launcher аппаас виджет нэмэх боломжгүй. Үндсэн дэлгэцийг удаан дарж, Виджет нээгээд Quran Pro-г сонгоно уу.';

  @override
  String get countdownNotification => 'Мэдэгдэл дэх тоолуур';

  @override
  String get countdownNotificationSubtitle =>
      'Дараагийн залбирал ба үлдсэн хугацааг мэдэгдлийн мөрөнд байлгах';

  @override
  String get azkarTitle => 'Duas ба Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim-ээс өдөр тутмын дуртгал';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× давт';
  }

  @override
  String get azkarTapToCount => 'Тоолохын тулд картыг товш';

  @override
  String get azkarDone => 'Дууссан';

  @override
  String get azkarAllDone =>
      'Бүгд дууслаа. Allah үүнийг чамаас хүлээн авах болтугай.';

  @override
  String get azkarReset => 'Дахин эхлэх';

  @override
  String azkarSource(String source) {
    return 'Эх сурвалж: $source';
  }

  @override
  String get azkarCatMorning => 'Өглөө';

  @override
  String get azkarCatEvening => 'Орой';

  @override
  String get azkarCatAfterPrayer => 'Залбирлын дараа';

  @override
  String get azkarCatSleep => 'Унтахын өмнө';

  @override
  String get azkarCatWaking => 'Сэрэхэд';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Сүм хийд';

  @override
  String get azkarCatHome => 'Гэрээс гарах ба орох';

  @override
  String get azkarCatFood => 'Хоол идэх';

  @override
  String get azkarCatTravel => 'Аялал';

  @override
  String get azkarCatDistress => 'Түгшүүр ба зовлон';

  @override
  String get azkarCatForgiveness => 'Өршөөл гуйх';

  @override
  String get azkarCatPraise => 'Allah-ыг алдаршуулах';

  @override
  String get widgetPromptTitle => 'Залбирлын цаг үндсэн дэлгэцэн дээр';

  @override
  String get widgetPromptBody =>
      'Аппыг нээлгүйгээр дараагийн залбирал ба шууд тоолуурыг хар.';

  @override
  String get widgetPromptAdd => 'Виджет нэмэх';

  @override
  String get widgetPromptLater => 'Дараа';

  @override
  String get khatmTitle => 'Khatm төлөвлөгч';

  @override
  String get khatmSubtitle => 'Quran-ыг бүхэлд нь хуваарийн дагуу дуусга';

  @override
  String get khatmChoosePlan => 'Quran-ыг дуусгах хугацаа';

  @override
  String khatmDays(int days) {
    return '$days хоног';
  }

  @override
  String get khatmStart => 'Төлөвлөгөө эхлэх';

  @override
  String get khatmToday => 'Өнөөдрийн уншлага';

  @override
  String khatmPages(int from, int to) {
    return '$from – $to хуудас';
  }

  @override
  String get khatmMarkDone => 'Өнөөдрийн хэсгийг уншлаа';

  @override
  String get khatmTodayDone => 'Өнөөдрийн хэсэг дууссан';

  @override
  String khatmProgress(int page) {
    return '$page / 604 хуудас';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days хоног үлдсэн';
  }

  @override
  String get khatmCurrentPage => 'Уншсан хуудас';

  @override
  String get khatmFinished =>
      'Та Quran-ыг дуусгалаа! Allah хүлээн авах болтугай.';

  @override
  String get khatmStartAgain => 'Шинэ Khatm эхлэх';

  @override
  String khatmCompleted(int count) {
    return 'Дууссан Khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Төлөвлөгөө солих';

  @override
  String get qadaTitle => 'Qada залбирал';

  @override
  String get qadaSubtitle => 'Алдсан залбирлаа нөхөхийн тулд хянах';

  @override
  String qadaOwedTotal(int count) {
    return '$count залбирал нөхөх';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count нөхсөн';
  }

  @override
  String get qadaMakeUp => 'Нэгийг нөхсөн';

  @override
  String get qadaEstimate => 'Алдсан өдрүүд нэмэх';

  @override
  String get qadaEstimateHint => 'Өдөрт залбирал бүрээс нэгийг нэмнэ';

  @override
  String get qadaDaysField => 'Өдөр';

  @override
  String get qadaAdd => 'Нэмэх';

  @override
  String khatmPerDay(int pages) {
    return 'Өдөрт ойролцоогоор $pages хуудас';
  }

  @override
  String get zakatTitle => 'Zakat тооцоолуур';

  @override
  String get zakatSubtitle => 'Nisab-аас дээш хуримтлалын 2.5%';

  @override
  String get zakatAssets => 'Таны эзэмшдэг зүйл';

  @override
  String get zakatCash => 'Бэлэн мөнгө ба банкны үлдэгдэл';

  @override
  String get zakatGoldGrams => 'Алт (грамм)';

  @override
  String get zakatSilverGrams => 'Мөнгө (грамм)';

  @override
  String get zakatInvestments => 'Хөрөнгө оруулалт ба худалдааны бараа';

  @override
  String get zakatReceivables => 'Танд өгөх ёстой мөнгө';

  @override
  String get zakatDebts => 'Одоо төлөх өр';

  @override
  String get zakatPrices => 'Өнөөдрийн үнэ (граммаар)';

  @override
  String get zakatGoldPrice => 'Алтны үнэ';

  @override
  String get zakatSilverPrice => 'Мөнгөний үнэ';

  @override
  String get zakatNisabBasis => 'Nisab-ын суурь';

  @override
  String get zakatGoldNisab => 'Алт (85 г)';

  @override
  String get zakatSilverNisab => 'Мөнгө (595 г)';

  @override
  String get zakatNetWealth => 'Zakat ногдох баялаг';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Төлөх Zakat';

  @override
  String get zakatBelowNisab => 'Nisab-аас доош: Zakat төлөх шаардлагагүй.';

  @override
  String get zakatNeedPrice =>
      'Nisab тооцоолохын тулд алт эсвэл мөнгөний үнийг оруулна уу.';

  @override
  String get zakatDisclaimer =>
      'Zakat нь сарын тооллоор бүтэн жил эзэмшсэн баялагт ногдоно. Онцгой тохиолдолд эрдэмтнээс асуугаарай.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar ба таны мацаг';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan хүртэл $days хоног';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan-ы $day-р өдөр';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor дуусах';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar хүртэл';

  @override
  String get ramadanUntilSuhoor => 'Suhoor дуустал';

  @override
  String get ramadanFastLog => 'Миний мацаг';

  @override
  String ramadanFastCount(int count, int total) {
    return '$total хоногоос $count хоног мацагласан';
  }

  @override
  String get ramadanFastHint => 'Өдрийг товшиж мацагласан гэж тэмдэглэ.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor сануулга';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramadan-д Fajr-аас 45 минутын өмнө';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor-ын цаг боллоо';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr $time цагт. Түүнээс өмнө идэж уугаарай.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor ба Iftar-д залбирлын цаг шаардлагатай.';

  @override
  String get ramadanDuaIftar => 'Iftar-ын Dua';

  @override
  String get azkarCatIftar => 'Мацаг тайлах';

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
  String get verseOfTheDay => 'Өдрийн аяа';

  @override
  String get shortcutsNow => 'Одоохондоо';

  @override
  String get shortcutKhatmToday => 'Өнөөдрийн Quran уншлага';

  @override
  String get shortcutStartKhatm => 'Khatm төлөвлөх';

  @override
  String get hifzTitle => 'Цээжлэх';

  @override
  String get hifzSubtitle => 'Аяаг цээжэлтэл давтана';

  @override
  String hifzRange(int from, int to) {
    return '$from – $to аяа';
  }

  @override
  String get hifzRepeatEach => 'Аяа бүрийг давтах';

  @override
  String get hifzRounds => 'Бүх мужийг давтах';

  @override
  String get hifzEndless => 'Би зогсоотол';

  @override
  String get hifzHideText => 'Араб текстийг нуух';

  @override
  String get hifzHideTextHint => 'Өөрийгөө шалгахын тулд аяаг товш';

  @override
  String get hifzStart => 'Цээжлэж эхлэх';

  @override
  String get hifzStop => 'Зогсоох';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Аяа $ayah · $rep/$reps · тойрог $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu ба Salah гарын авлага';

  @override
  String get guideSubtitle => 'Алхам алхмаар';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Сунни шашинтнуудын түгээмэл зан үйлийг дагана. Зарим нарийн ширийн зүйл мазхаб бүрт өөр; өөрт заасныг дага.';

  @override
  String guideStep(int n) {
    return 'Алхам $n';
  }

  @override
  String get wudu1T => 'Ният ба Bismillah';

  @override
  String get wudu1B =>
      'Wudu хийх ниятыг зүрхэндээ тогтоож, дараа нь Bismillah гэж хэл.';

  @override
  String get wudu2T => 'Гараа угаах';

  @override
  String get wudu2B =>
      'Хоёр гараа бугуй хүртэл гурван удаа угаа, хурууны завсруудыг ч бас.';

  @override
  String get wudu3T => 'Амаа зайлах';

  @override
  String get wudu3B =>
      'Амандаа ус аваад эргэлдүүлж, гадагш нулим, гурван удаа.';

  @override
  String get wudu4T => 'Хамраа зайлах';

  @override
  String get wudu4B =>
      'Баруун гараараа хамартаа ус татаж, зүүн гараараа цэвэрлэ, гурван удаа.';

  @override
  String get wudu5T => 'Нүүрээ угаах';

  @override
  String get wudu5B =>
      'Үсний захаас эрүү хүртэл, чихнээс чих хүртэл нүүрээ бүхэлд нь гурван удаа угаа.';

  @override
  String get wudu6T => 'Гараа тохой хүртэл угаах';

  @override
  String get wudu6B =>
      'Баруун гараа хурууны үзүүрээс тохой хүртэл оруулаад гурван удаа угаа, дараа нь зүүн гараа.';

  @override
  String get wudu7T => 'Толгойгоо илэх';

  @override
  String get wudu7B =>
      'Нойтон гараараа толгойгоо урдаас хойш, хойноос урагш нэг удаа ил.';

  @override
  String get wudu8T => 'Чихээ илэх';

  @override
  String get wudu8B =>
      'Чихний дотор талыг долоовор хуруугаараа, арын талыг эрхий хуруугаараа нэг удаа ил.';

  @override
  String get wudu9T => 'Хөлөө угаах';

  @override
  String get wudu9B =>
      'Баруун хөлөө шагай хүртэл оруулаад гурван удаа угаа, хөлийн хурууны завсруудыг ч бас, дараа нь зүүн хөлөө.';

  @override
  String get wudu10T => 'Wudu-ийн дараах Dua';

  @override
  String get wudu10B => 'Гэрчилж, Allah-аас өөрийг чинь ариусгахыг гуй.';

  @override
  String get salah1T => 'Кибла руу эргэх';

  @override
  String get salah1B =>
      'Wudu-тайгаа Кибла руу харж зогсоод, залбирлын ниятыг зүрхэндээ тогтоо.';

  @override
  String get salah2T => 'Эхлэх takbir';

  @override
  String get salah2B => 'Гараа өргөж эхлэхийн тулд Allahu Akbar гэж хэл.';

  @override
  String get salah3T => 'Зогсож уншихуй';

  @override
  String get salah3B =>
      'Баруун гараа зүүн гар дээрээ тавь. Surah Al-Fatiha, дараа нь өөр сура эсвэл хэдэн аяа унш.';

  @override
  String get salah4T => 'Бөхийх (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar гэж хэлээд нуруугаа шулуун, гараа өвдөг дээрээ тавьж бөхий.';

  @override
  String get salah5T => 'Rukoo-оос босох';

  @override
  String get salah5B =>
      'Эхний хэллэгийг хэлэх зуураа босч, бүрэн боссны дараа хоёр дахийг хэл.';

  @override
  String get salah6T => 'Сөгдөх (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar гэж хэлээд духаа, хамраа, хоёр алга, хоёр өвдөг, хөлийн хурууг газарт тавьж сөгд.';

  @override
  String get salah7T => 'Сөгдөлтүүдийн хоорондох суулт';

  @override
  String get salah7B =>
      'Allahu Akbar гэж хэлээд түр суугаад, дараа нь мөн ингэж хоёр дахь sujood хий. Ингэснээр нэг rak\'ah бүтнэ.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'Хоёр дахь rak\'ah бүрийн дараа суугаад tashahhud унш.';

  @override
  String get salah9T => 'Бошиглогчид ерөөл';

  @override
  String get salah9B =>
      'Сүүлийн суултад tashahhud-ын дараа Бошиглогч ﷺ-д ерөөл илгээ.';

  @override
  String get salah10T => 'Төгсгөлийн salam';

  @override
  String get salah10B =>
      'Нүүрээ баруун, дараа нь зүүн тийш эргүүлж, тухай бүрт As-salamu alaykum wa rahmatullah гэж хэл.';

  @override
  String get salahRakahs =>
      'Заавал rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer дууслаа';
  }

  @override
  String get prayerDoneAccept => 'Аллах таны залбирлыг хүлээн авах болтугай';

  @override
  String prayerDoneToday(int count) {
    return 'Өнөөдөр: $count/5 залбирал';
  }

  @override
  String get prayerDoneAllFive =>
      'Өнөөдрийн таван залбирлыг бүгдийг нь хийлээ!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count хасанат';
  }

  @override
  String get prayerDoneContinue => 'Үргэлжлүүлэх';

  @override
  String get prayerDoneDouble => 'x2 · Сурталчилгаа үзэх';

  @override
  String get prayerDoneDoubled => 'Хоёр дахин нэмэгдлээ!';

  @override
  String get alarmStop => 'ЗОГСООХ';

  @override
  String get alarmSwipeHint => 'Зогсоохын тулд дээш эсвэл доош шудрана уу';

  @override
  String get alarmOpenApp => 'Апп нээх';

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
  String get splashAdsNotice => 'Энэ үйлдэл сурталчилгаа агуулж магадгүй';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr-ын дараа болон $asr-ын дараа';
  }

  @override
  String get azkarDoneToday => 'Өнөөдөр хийсэн';

  @override
  String get skinsTitle => 'Загварууд';

  @override
  String get skinsSettingsSubtitle => 'Аппын загвар ба тасбих бөмбөлгүүд';

  @override
  String get skinsTabApp => 'Аппын загвар';

  @override
  String get skinsTabBeads => 'Тасбих бөмбөлөг';

  @override
  String get skinEmerald => 'Маргад';

  @override
  String get skinEmeraldDesc => 'Гүн маргад, зөөлөн алтлаг';

  @override
  String get skinDesert => 'Цөлийн бүрэнхий';

  @override
  String get skinDesertDesc => 'Дулаан элс, час улбар гэрэл, манхан';

  @override
  String get skinMedina => 'Мединагийн шөнө';

  @override
  String get skinMedinaDesc => 'Шөнө дундын индиго, сар ба одод';

  @override
  String get skinAndalus => 'Андалусын рубин';

  @override
  String get skinAndalusDesc =>
      'Морин тандалт нуман доорх бургунди ба ягаан алт';

  @override
  String get skinIsfahan => 'Исфаханы хавтан';

  @override
  String get skinIsfahanDesc => 'Найман хошуут оддоор чимсэн фируз хавтан';

  @override
  String get skinAmethyst => 'Аметист';

  @override
  String get skinAmethystDesc => 'Бие биедээ нийлсэн тойрогтой нил ягаан шөнө';

  @override
  String get skinOnyxGold => 'Оникс ба алт';

  @override
  String get skinOnyxGoldDesc => 'Хар хараан, цэвэр алтан торлог ба хүрээ';

  @override
  String get skinRamadan => 'Рамаданы шөнө';

  @override
  String get skinRamadanDesc => 'Хааны цэнхэр, алтан дэнлүү, бөмбөгөр ба сар';

  @override
  String get beadWood => 'Агар мод';

  @override
  String get beadJade => 'Ногоон нефрит';

  @override
  String get beadOnyx => 'Хар оникс';

  @override
  String get beadLapis => 'Лазурит';

  @override
  String get beadCarnelian => 'Улаан сердолик';

  @override
  String get beadPearl => 'Сувд';

  @override
  String get beadAmethyst => 'Аметист';

  @override
  String get beadTurquoise => 'Фируз';

  @override
  String get beadTigersEye => 'Бар нүд чулуу';

  @override
  String get beadGolden => 'Алтан филигран';

  @override
  String get skinInUse => 'Ашиглаж байна';

  @override
  String get skinApply => 'Ашиглах';

  @override
  String get skinFree => 'Үнэгүй';

  @override
  String get skinLocked => 'Түгжээтэй';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Hasanat цуглуул';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count зикр хий';
  }

  @override
  String get skinWatchAd => 'Сурталчилгаа үз: 3 хоногоор туршаарай';

  @override
  String get skinPremiumOnly => 'Зөвхөн Premium';

  @override
  String get skinGetPremium => 'Premium-аар мөнхөд нээх';

  @override
  String get skinAdNotReady =>
      'Сурталчилгаа бэлэн болоогүй байна. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String skinUnlockedToast(String name) {
    return '$name нээгдлээ!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Таны Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Таны зикр: $count';
  }

  @override
  String get skinChooseBeads => 'Бөмбөлөг сонгох';

  @override
  String skinTrialLeft(String time) {
    return 'Туршилт · $time үлдсэн';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 хоногийн турш нээгдлээ';
  }

  @override
  String get skinRamadanFreeHint => 'Рамадан бүрт үнэгүй';

  @override
  String get skinsTabFrames => 'Хүрээ';

  @override
  String get frameHint => 'Сурагийн гарчгийг хүрээлэх хүрээ. Бүгд үнэгүй.';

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
  String get frameNone => 'Хүрээгүй';

  @override
  String get frameCartouche => 'Картуш';

  @override
  String get frameClassic => 'Сонгодог алт';

  @override
  String get frameMihrab => 'Михраб нуман';

  @override
  String get frameOttoman => 'Османы';

  @override
  String get frameStar => 'Одон үзүүр';

  @override
  String get frameVine => 'Усан үзмийн мөчир';

  @override
  String get frameBeads => 'Сувдан хүрээ';

  @override
  String get frameRoyal => 'Хааны титэм';

  @override
  String get notificationPermissionNeeded =>
      'Энэ сануулгыг авахын тулд Тохиргоонд мэдэгдлийг зөвшөөрнө үү.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Шинэ загвар ба шүр: бүгдийг 7 хоног үнэгүй туршаарай. $time үлдсэн';
  }

  @override
  String get newBadge => 'ШИНЭ';

  @override
  String get iapSuccessTitle => 'Худалдан авалт дууслаа';

  @override
  String iapSuccessBody(String product) {
    return '$product одоо таных боллоо. Апп-ыг дэмжсэнд баярлалаа!';
  }

  @override
  String get iapRestoredTitle => 'Худалдан авалт сэргээгдлээ';

  @override
  String iapRestoredBody(String product) {
    return '$product энэ төхөөрөмж дээр дахин идэвхжлээ.';
  }

  @override
  String get iapFailedTitle => 'Худалдан авалт амжилтгүй боллоо';

  @override
  String get iapFailedBody =>
      'Таны данснаас мөнгө хасагдаагүй. Холболт болон төлбөрийн аргаа шалгаад дахин оролдоно уу.';

  @override
  String get iapUnlockSkins => 'Бүх сэдэв болон тасбихын бөмбөлөг нээгдлээ';

  @override
  String get iapChooseTheme => 'Сэдэв сонгох';

  @override
  String get hifzGuide =>
      'Цээжлэхийн тулд энд дарна уу: аятуудыг давтаж, өөрийгөө шалгахын тулд бичвэрийг нууна уу';

  @override
  String get gotIt => 'Ойлголоо';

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
  String get alarmVibrateOnly => 'Энэ залбиралд зөвхөн чичиргээ';

  @override
  String get prayerAlertQuestion => 'Залбирлын цагийг яаж мэдэгдэх вэ?';

  @override
  String get prayerAlertAdhan => 'Азан';

  @override
  String get prayerAlertChangeLater =>
      'Үүнийг нүүр хуудсанд залбирал бүрээр өөрчилж болно.';

  @override
  String get inviteFriends => 'Найзуудаа урих';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Урьсан өдөр бүр $points оноо аваарай';
  }

  @override
  String get inviteSheetTitle => 'Найзуудаа урьж, оноо цуглуул';

  @override
  String get inviteRewardYou => 'Та, өдөрт нэг удаа';

  @override
  String get inviteRewardFriend => 'Таны найз, суулгах үед';

  @override
  String get inviteDoneToday => 'Өнөөдөр авсан, маргааш дахин ирээрэй';

  @override
  String get inviteSheetBody =>
      'Найзууд тань намазаа алгасахгүйн тулд Quran Pro-г хуваалцаарай. Оноогоор загвар болон тасбихын сувд нээгдэнэ.';

  @override
  String get inviteShareButton => 'Урилгын холбоос хуваалцах';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ассаламу алейкум! Би намазын цаг, азан, кибла болон Коранд Quran Pro ашигладаг. Миний холбоосоор суулгаад $points үнэгүй оноо аваарай: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Найзаас тань ирсэн угтах бэлэг';

  @override
  String get pointsTaskInvite => 'Найзаа урих';

  @override
  String get appNewsSetting => 'Аппын мэдээ';

  @override
  String get appNewsSettingSubtitle => 'Аппын шинэчлэлт ба хааяа сануулга';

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
