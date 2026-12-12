// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get week => 'Тыдзень';

  @override
  String get month => 'Месяц';

  @override
  String get lifetime => 'За ўвесь час';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Зрабіце паўзу ў справах і знайдзіце час для Алаха.';

  @override
  String get prayerAlarmDefaultName => 'Намаз';

  @override
  String productUnavailable(Object id) {
    return 'Тавар $id недаступны для куплі.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Пакупка $productId завершана!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Пакупка $productId адноўлена!';
  }

  @override
  String daysCount(Object count) {
    return '$count дзён';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'НЕЎЗАБАВЕ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Адлегласць да Мекі: $distance км';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Нагадаць праз $minutes хв.';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Надышоў час намазу $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Кола: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Выбрана мова: $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Джуз $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Старонка $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Хізб $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: аят $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count аятаў';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Нумар аята: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current з $total аятаў';
  }

  @override
  String get selectSurah => 'Абраць суру';

  @override
  String get meccan => 'МЕККАНСКАЯ';

  @override
  String get medinan => 'МЕДЫНСКАЯ';

  @override
  String levelNumber(Object level) {
    return 'УЗРОВЕНЬ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Сура Аль-Бакара 2:238)';

  @override
  String get text1juz => '1 джуз';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 старонак';

  @override
  String get text100dhikr => '100 зікраў';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 старонак';

  @override
  String get text28cclearsky => '28°C - Яснае неба';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 старонак';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Пра праграму';

  @override
  String get aboutQuranPro => 'Пра Quran Pro';

  @override
  String get activity => 'Актыўнасць';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Рэклама загружаецца. Паспрабуйце крыху пазней.';

  @override
  String get addCustomDhikr => 'Дадаць свой зікр';

  @override
  String get addCustomDhikr2 => 'Дадаць свой зікр';

  @override
  String get addDhikr => 'Дадаць зікр';

  @override
  String get adjustPosition => 'НАЛАДЗІЦЬ ПАЛАЖЭННЕ';

  @override
  String get afternoon => 'ДЗЕНЬ';

  @override
  String get alMasjidAlHaram => 'Аль-Масджыд аль-Харам';

  @override
  String get alhamdulillahiRabbilAlamin => 'Альхамдуліляхі Рабіль Алямін';

  @override
  String get alignedToQibla => 'НАКІРАВАНА НА КІБЛУ';

  @override
  String get allPraiseIsDueToAllah => 'Уся хвала належыць Алаху';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Усе прэміум-функцыі па зніжанай цане';

  @override
  String get allInOneQuranApp => 'Усё для Карана ў адной праграме';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Мне дастаткова Алаха; няма бажаства, акрамя Яго';

  @override
  String get allahIsTheGreatest => 'Алах Найвялікшы';

  @override
  String get allahuAkbar => 'Алаху Акбар';

  @override
  String get allahummaSalliAlaMuhammad => 'Алахума салі аля Мухамад';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Дазвольце доступ да месцазнаходжання або націсніце «Паўтарыць», каб выкарыстаць рэзервовы расклад.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Дазвольце апавяшчэнні, каб атрымліваць час намазаў і штодзённыя нагадванні.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Дазвольце праграме працаваць у фоне';

  @override
  String get app => 'Праграма';

  @override
  String get arabic => 'Арабская';

  @override
  String get asr => 'Аср';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Аўзу біляхі мін аш-шайтані р-раджым';

  @override
  String get avg => 'Сяр.';

  @override
  String get ayah => 'Аят';

  @override
  String get batteryOptimization => 'Аптымізацыя батарэі';

  @override
  String get beautifulWidgets => 'Прыгожыя віджэты';

  @override
  String get bestValue => 'ЛЕПШАЯ ЦАНА';

  @override
  String get blackOnyx => 'Чорны анікс';

  @override
  String get bookmarks => 'Закладкі';

  @override
  String get brightIvoryInterface => 'Светлы інтэрфейс колеру слановай косці';

  @override
  String get calculatingDistance => 'Разлік адлегласці...';

  @override
  String get calibrateYourDirection => 'Адкалібруйце напрамак';

  @override
  String get cancel => 'Скасаваць';

  @override
  String get change => 'Змяніць';

  @override
  String get changeTasbihMode => 'Змяніць рэжым тасбіху?';

  @override
  String get chooseDhikr => 'Выберыце зікр';

  @override
  String get chooseDisplayLanguage => 'Выберыце мову інтэрфейсу';

  @override
  String get chooseTheme => 'Выберыце тэму';

  @override
  String get chooseYourPreferredLanguage => 'Выберыце зручную мову';

  @override
  String get clickOrSwipeToCount => 'Націскайце або праводзьце, каб лічыць';

  @override
  String get close => 'Закрыць';

  @override
  String get closeCustomGoal => 'Закрыць сваю мэту';

  @override
  String get completeAtLeast33Dhikr => 'Зрабіце не менш за 33 зікры';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Злучыце сэрца са Свяшчэнным Каранам.';

  @override
  String get continueReading => 'Працягнуць чытанне';

  @override
  String get countsPerRound => 'Паўтораў у коле';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Збірайце калекцыю з майстэрску створаных духоўных самацветаў.';

  @override
  String get current => 'БЯГУЧЫ';

  @override
  String get current2 => 'Бягучы';

  @override
  String get currentLocationToMecca => 'Ад вашага месца да Мекі';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Бягучы прагрэс скінецца для новага рэжыму.';

  @override
  String get currentStreak => 'Бягучая серыя';

  @override
  String get custom => 'Свой';

  @override
  String get customDhikr => 'Свой зікр';

  @override
  String get customGoal => 'Свая мэта';

  @override
  String get customPrayerSounds => 'Свае гукі для намазаў';

  @override
  String get dailyGoal => 'Штодзённая мэта';

  @override
  String get dailyQuests => 'Штодзённыя заданні';

  @override
  String get dailyQuranReminder => 'Штодзённае нагадванне пра Каран';

  @override
  String get dailyReminders => 'Штодзённыя нагадванні';

  @override
  String get dailyTasbih => 'Штодзённы тасбіх';

  @override
  String get dark => 'Цёмная';

  @override
  String get dawn => 'СВІТАНАК';

  @override
  String get debug => 'Адладка';

  @override
  String get dhikr => 'Зікр';

  @override
  String get dhikrActivity => 'Актыўнасць зікру';

  @override
  String get dhuAlHijjah => 'Зуль-Хіджа';

  @override
  String get dhuAlQadah => 'Зуль-Када';

  @override
  String get dhuhr => 'Зухр';

  @override
  String get direction => 'НАПРАМАК';

  @override
  String get disableBatteryOptimization => 'Адключыць аптымізацыю батарэі';

  @override
  String get disableOptimization => 'АДКЛЮЧЫЦЬ АПТЫМІЗАЦЫЮ';

  @override
  String get distance => 'АДЛЕГЛАСЦЬ';

  @override
  String get e => 'У';

  @override
  String get eGHasbunallah => 'напр. ХасбунАлах';

  @override
  String get east => 'Усход';

  @override
  String get enableAutoStart => 'Уключыць аўтазапуск';

  @override
  String get enableNotifications => 'Уключыць апавяшчэнні';

  @override
  String get notificationsEnabled => 'Апавяшчэнні ўключаны';

  @override
  String get enableReminders => 'Уключыць нагадванні';

  @override
  String get english => 'Англійская';

  @override
  String get enterYourName => 'Увядзіце імя';

  @override
  String get equipped => 'АБРАНА';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Усё патрэбнае для зручнага чытання Карана.';

  @override
  String get fajr => 'Фаджр';

  @override
  String get feedback => 'Водгук';

  @override
  String get first => 'Першы';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Для найбольшай дакладнасці трымайце тэлефон роўна і далей ад магнітных прадметаў.';

  @override
  String get free => 'Бясплатна';

  @override
  String get fullBundle => 'Поўны набор';

  @override
  String get getAnAdFreeExperienceForever => 'Назаўсёды прыбярыце рэкламу';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Атрымлівайце нагадванні і чытайце рэгулярна.';

  @override
  String get getStarted => 'Пачаць';

  @override
  String get gloryAndPraiseBeToAllah => 'Прачысты Алах і хвала Яму';

  @override
  String get gloryBeToAllah => 'Прачысты Алах';

  @override
  String get gloryBeToAllahTheMagnificent => 'Прачысты Алах Вялікі';

  @override
  String get goToHome => 'На галоўную';

  @override
  String get goldenEngraved => 'Залатая гравіроўка';

  @override
  String get greenJade => 'Зялёны нефрыт';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ханой, В\'етнам';

  @override
  String get haptic => 'Вібрацыя';

  @override
  String get hasanatHub => 'Цэнтр хасанат';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Хасбіялаху ля іляха іля Хува';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Галоўная';

  @override
  String get howYourDataIsHandled => 'Як апрацоўваюцца вашы даныя';

  @override
  String get iSeekForgivenessFromAllah => 'Прашу прабачэння ў Алаха';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Прыбягаю да Алаха ад праклятага шайтана';

  @override
  String get immediateAlerts => 'Імгненныя апавяшчэнні';

  @override
  String get inTheNameOfAllah => 'З імем Алаха';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Сапраўды, мы належым Алаху і да Яго вяртаемся';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Іна ліляхі ва іна іляйхі раджыун';

  @override
  String get isha => 'Іша';

  @override
  String get jumadaAlAwwal => 'Джумада аль-Аваль';

  @override
  String get jumadaAlThani => 'Джумада ас-Сані';

  @override
  String get juz => 'ДЖУЗ';

  @override
  String get juz2 => 'Джуз';

  @override
  String get keepAdhanAlarmsReliable => 'Каб азан гучаў своечасова';

  @override
  String get keepItUpYouReDoingGreat =>
      'Так трымаць! У вас выдатна атрымліваецца.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Азан прагучыць своечасова, нават калі праграма закрыта.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'Ля хаўля ва ля кувата іля білях';

  @override
  String get laIlahaIllallah => 'Ля іляха ілялах';

  @override
  String get language => 'Мова';

  @override
  String get lapisLazuli => 'Лазурыт';

  @override
  String get last7Days => 'Апошнія 7 дзён';

  @override
  String get later => 'ПАЗНЕЙ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Пачнём ваш цудоўны шлях з Каранам.';

  @override
  String get letSPersonalizeYourExperience => 'Наладзім праграму\nпад вас';

  @override
  String get light => 'Светлая';

  @override
  String get lightMode => 'Светлая тэма';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Паслухайце або прачытайце любы аят сёння';

  @override
  String get locating => 'Вызначэнне месца...';

  @override
  String get location => 'Месцазнаходжанне';

  @override
  String get locationPermissionsAreDenied =>
      'Доступ да месцазнаходжання забаронены';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Доступ да месцазнаходжання забаронены назаўсёды.';

  @override
  String get locationServicesAreDisabled =>
      'Службы месцазнаходжання адключаны.';

  @override
  String get longestStreak => 'Найлепшая серыя';

  @override
  String get maghrib => 'Магрыб';

  @override
  String get maybeLater => 'Магчыма, пазней';

  @override
  String get meccaSaudiArabia => 'Мека, Саудаўская Аравія';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Госпадзе мой, прабач і памілуй';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Госпадзе мой, я маю патрэбу ў любым дабры, якое Ты нізашлеш';

  @override
  String get myLordIncreaseMeInKnowledge => 'Госпадзе мой, памножы мае веды';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Госпадзе мой, палегчы і не абцяжарвай';

  @override
  String get n => 'Пн';

  @override
  String get nameOptional => 'Імя (неабавязкова)';

  @override
  String get next => 'Далей';

  @override
  String get nextDhikr => 'Наступны зікр';

  @override
  String get nextPrayer => 'НАСТУПНЫ НАМАЗ';

  @override
  String get night => 'НОЧ';

  @override
  String get nightEmeraldInterface => 'Начны смарагдавы інтэрфейс';

  @override
  String get noBookmarksYet => 'Закладак пакуль няма';

  @override
  String get noon => 'ПОЎДЗЕНЬ';

  @override
  String get north => 'Поўнач';

  @override
  String get northeast => 'Паўночны ўсход';

  @override
  String get northwest => 'Паўночны захад';

  @override
  String get notificationsAlarm => 'Апавяшчэнні і будзільнік';

  @override
  String get notificationsForPrayerTimes => 'Апавяшчэнні пра час намазаў';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'О Алах, благаславі Мухамада';

  @override
  String get oEverLivingOSustainer => 'О Жывы, О Уседзяржыцель';

  @override
  String get openAutoStart => 'АДКРЫЦЬ АЎТАЗАПУСК';

  @override
  String get optimizeAdhanPerformance => 'Аптымізаваць працу азана';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Госпадзе наш, даруй нам дабро ў гэтым свеце';

  @override
  String get page => 'СТАРОНКА';

  @override
  String get pearl => 'Жэмчуг';

  @override
  String get personalizeYourAdhanNotifications => 'Наладзьце апавяшчэнні азана';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'Хвала Алаху, Госпаду светаў';

  @override
  String get prayerAlarms => 'Будзільнікі намазаў';

  @override
  String get prayerSchedule => 'Расклад намазаў';

  @override
  String get prayerTimeNotifications => 'Апавяшчэнні пра час намазаў';

  @override
  String get prayerTimesAreLoading => 'Час намазаў загружаецца';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Час намазаў, кібла, чытанне Карана і тасбіх у адным штодзённым спадарожніку.';

  @override
  String get prayerQuranQibla => 'НАМАЗ • КАРАН • КІБЛА';

  @override
  String get premiumThemes => 'Прэміум-тэмы';

  @override
  String get preparingYourSpiritualJourney => 'Рыхтуем ваш духоўны шлях...';

  @override
  String get previousDhikr => 'Папярэдні зікр';

  @override
  String get privacyChoices => 'Налады прыватнасці';

  @override
  String get privacyPolicy => 'Палітыка прыватнасці';

  @override
  String get qibla => 'Кібла';

  @override
  String get qiblaFinder => 'Пошук кіблы';

  @override
  String get qiblaMap => 'Карта кіблы';

  @override
  String get quran => 'Каран';

  @override
  String get quranPlayback => 'Прайграванне Карана';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro аб\'ядноўвае час намазаў, кіблу, чытанне Карана і тасбіх у адным простым штодзённым спадарожніку.';

  @override
  String get quranProPreferences => 'Налады Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro захоўвае налады знаёмства і прагрэсу лакальна на гэтай прыладзе. Аналітыка можа выкарыстоўвацца для паляпшэння стабільнасці і якасці.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro захоўвае ваш прагрэс тасбіху лакальна на гэтай прыладзе. Аналітыка можа выкарыстоўвацца для паляпшэння стабільнасці праграмы і якасці прадукту.';

  @override
  String get quranRecitation => 'Рэцытацыя Карана';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Рабана аціна фід-дунья хасана';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Рабі іні ліма анзальта іляйя мін хайрын факір';

  @override
  String get rabbiYassirWaLaTuassir => 'Рабі ясір ва ля туасір';

  @override
  String get rabbiZidniIlma => 'Рабі зідні ільма';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Рабігфір вархам ва анта хайрур-рахімін';

  @override
  String get rabiAlAwwal => 'Рабі аль-Аваль';

  @override
  String get rabiAlThani => 'Рабі ас-Сані';

  @override
  String get rateApp => 'Ацаніць праграму';

  @override
  String get rateQuranPro => 'Ацаніць Quran Pro';

  @override
  String get readListen => 'Чытанне і аўдыя';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Чытайце Каран у цудоўным выкананні чытальнікаў.';

  @override
  String get recent => 'Нядаўнія';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Рэкамендуецца для Xiaomi, Oppo, Vivo і Huawei';

  @override
  String get redCarnelian => 'Чырвоны сердалік';

  @override
  String get remindMeAt => 'Нагадаць у';

  @override
  String get removeAds => 'Прыбраць рэкламу';

  @override
  String get requestingLocationPermission =>
      'Запыт доступу да месцазнаходжання...';

  @override
  String get reset => 'Скінуць';

  @override
  String get retry => 'Паўтарыць';

  @override
  String get returnToCompass => 'Вярнуцца да компаса';

  @override
  String get s => 'Пд';

  @override
  String get save => 'Захаваць';

  @override
  String get saveGoal => 'Захаваць мэту';

  @override
  String get searchSurahNumberArabic => 'Пошук: сура, нумар, арабская...';

  @override
  String get searchSurah => 'Пошук суры...';

  @override
  String get selectLanguage => 'Выберыце мову';

  @override
  String get selectTheThemeYouLike => 'Выберыце тэму, якая падабаецца';

  @override
  String get selectYourBead => 'Выберыце пацеркі';

  @override
  String get shop => 'Крама';

  @override
  String get shopCustomization => 'Крама і афармленне';

  @override
  String get sound => 'Гук';

  @override
  String get south => 'Поўдзень';

  @override
  String get southeast => 'Паўднёвы ўсход';

  @override
  String get southwest => 'Паўднёвы захад';

  @override
  String get specialOccasionsAndMore => 'Асаблівыя даты і не толькі';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Ацэнка ў краме стане даступнай, калі старонка праграмы будзе апублікавана.';

  @override
  String get subhanallahiWaBihamdihi => 'СубханАлахі ва біхамдзіхі';

  @override
  String get subhanallahilAzim => 'СубханАлахіль Азым';

  @override
  String get sunset => 'ЗАХАД СОНЦА';

  @override
  String get supportQuranProOnTheStore => 'Падтрымайце Quran Pro у краме';

  @override
  String get surah => 'Сура';

  @override
  String get tasbih => 'Тасбіх';

  @override
  String get tasbihSettings => 'Налады тасбіху';

  @override
  String get tellUsWhatToImprove => 'Раскажыце, што палепшыць';

  @override
  String get termsOfUse => 'Умовы выкарыстання';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Дзякуй, што карыстаецеся Quran Pro. Ацэнка ў краме стане даступнай, калі старонка праграмы будзе апублікавана.';

  @override
  String get thereIsNoDeityExceptAllah => 'Няма бажаства, акрамя Алаха';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Няма моцы і сілы ні ў кога, акрамя Алаха';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Гэта дапаможа наладзіць нагадванні і сачыць за вашым прагрэсам.';

  @override
  String get tigerSEye => 'Тыгровае вока';

  @override
  String get today => 'Сёння';

  @override
  String get total => 'Усяго';

  @override
  String get totalHasanat => 'УСЯГО ХАСАНАТ';

  @override
  String get trackProgress => 'Адсочванне прагрэсу';

  @override
  String get trackYourReadingAndAchievements =>
      'Сачыце за чытаннем і дасягненнямі.';

  @override
  String get tryAgain => 'Паўтарыць';

  @override
  String get undo => 'Адмяніць';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Адкрыйце ўсе тэмы і налады афармлення';

  @override
  String get usageGuidelines => 'Правілы выкарыстання';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Карыстайцеся Quran Pro з павагай — для асабістага пакланення, навучання і штодзённых ісламскіх практык.';

  @override
  String get viewAll => 'Паказаць усе';

  @override
  String get w => 'З';

  @override
  String get welcome => 'Вітаем';

  @override
  String get west => 'Захад';

  @override
  String get yaHayyuYaQayyum => 'Я Хайю Я Каюм';

  @override
  String get youReAllSet => 'Усё гатова!';

  @override
  String get yourProgress => 'Ваш прагрэс';

  @override
  String get continueLabel => 'Працягнуць';

  @override
  String get amethyst => 'Аметыст';

  @override
  String get indonesian => 'Інданезійская';

  @override
  String get turkish => 'Турэцкая';

  @override
  String get vietnamese => 'В\'етнамская';

  @override
  String get turquoise => 'Біруза';

  @override
  String get wood => 'Дрэва';

  @override
  String get left => 'засталося';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Заставайцеся натхнёнымі на галоўным экране.';

  @override
  String get settings => 'Налады';

  @override
  String get rounds => 'Колы';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Напамінкі пра намаз і поўнаэкранны будзільнік';

  @override
  String get holyMessage => 'Штодзённы напамін';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Усе налады праграмы ў адным месцы';

  @override
  String get aboutQuranProDescription =>
      'Час намазу, кібла, чытанне Quran і тасбіх у адным штодзённым памочніку.';

  @override
  String get feedbackDescription =>
      'Дашліце водгук на support@quranpro.app. Вашы прапановы дапамагаюць палепшыць Намаз, Quran, Кіблу і Тасбіх.';

  @override
  String get stopAudio => 'Спыніць аўдыё';

  @override
  String get previousAyah => 'Папярэдні аят';

  @override
  String get nextAyah => 'Наступны аят';

  @override
  String get reminderRing => 'Гук уключаны';

  @override
  String get reminderVibrate => 'Толькі вібрацыя';

  @override
  String get reminderSilent => 'Выключана';

  @override
  String get darkMode => 'Цёмны рэжым';

  @override
  String get unlimited => 'Без абмежаванняў';

  @override
  String get skip => 'Прапусціць';

  @override
  String get productUnavailableFriendly =>
      'Гэты тавар зараз недаступны. Паспрабуйце пазней.';

  @override
  String get restorePurchases => 'Аднавіць пакупкі';

  @override
  String get calibratingCompass =>
      'Каліброўка… рухайце тэлефон па траекторыі васьмёркі';

  @override
  String get estimatedLocation => 'Прыблізнае месцазнаходжанне';

  @override
  String get exploreMore => 'Агляд';

  @override
  String get dailyToolkit => 'Штодзённыя ісламскія інструменты';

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
  String get namesOfAllah => '99 імёнаў Алаха';

  @override
  String get asmaUlHusna => 'Асма уль-Хусна';

  @override
  String get searchNames => 'Пошук імёнаў або значэнняў';

  @override
  String get noNamesFound => 'Імёнаў не знойдзена';

  @override
  String get islamicCalendar => 'Ісламскі каляндар';

  @override
  String get hijriCalendarSubtitle => 'Даты хіджры і ісламскія падзеі';

  @override
  String get upcomingIslamicEvents => 'Бліжэйшыя падзеі';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Праз $count дня',
      many: 'Праз $count дзён',
      few: 'Праз $count дні',
      one: 'Заўтра',
      zero: 'Сёння',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Ісламскі Новы год';

  @override
  String get eventAshura => 'Дзень Ашуры';

  @override
  String get eventMawlid => 'Маўлід ан-Набі';

  @override
  String get eventIsraMiraj => 'Ісра і Міградж';

  @override
  String get eventMidShaban => 'Сярэдзіна Шаабана';

  @override
  String get eventRamadanStart => 'Пачатак Рамадана';

  @override
  String get eventLaylatAlQadr => 'Лейлят аль-Кадр';

  @override
  String get eventEidAlFitr => 'Ід аль-Фітр';

  @override
  String get eventArafah => 'Дзень Арафата';

  @override
  String get eventEidAlAdha => 'Ід аль-Адха';

  @override
  String get hijriDateNote =>
      'Даты хіджры разлічваюцца (Умм аль-Кура) і могуць адрознівацца на дзень ад мясцовага назірання месяца.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Лепшыя з вас — тыя, хто мае найлепшыя манеры і характар. (Сахіх аль-Бухары)';

  @override
  String get holyMessageText2 =>
      'Алах не глядзіць на вашы абліччы і маёмасць, але Ён глядзіць на вашы сэрцы і ўчынкі. (Муслім)';

  @override
  String get holyMessageText3 =>
      'Найбольш любімыя Алахам справы — тыя, што найбольш пастаянныя, нават калі яны малыя. (Бухары)';

  @override
  String get holyMessageText4 =>
      'Мяккасць — прыкмета веры, і ў таго, хто не мяккі, няма веры. (Муслім)';

  @override
  String get holyMessageText5 => 'Кажы добрае слова або маўчы. (Бухары)';

  @override
  String get aboutTagline =>
      'Ваш штодзённы памочнік для намазу, Quran і ўспамінання Алаха.';

  @override
  String get aboutFeaturesTitle => 'Што ўнутры';

  @override
  String get aboutFeaturePrayerTitle => 'Час намазу і азан';

  @override
  String get aboutFeaturePrayerBody =>
      'Дакладны час для вашага месцазнаходжання з поўнаэкраннымі будзільнікамі азана.';

  @override
  String get aboutFeatureQiblaTitle => 'Кірунак кіблы';

  @override
  String get aboutFeatureQiblaBody =>
      'Компас, што паказвае на Каабу, дзе б вы ні былі.';

  @override
  String get aboutFeatureQuranTitle => 'Чытанне Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Усе 114 сур з закладкамі, каб працягнуць з таго месца, дзе спыніліся.';

  @override
  String get aboutFeatureTasbihTitle => 'Лічбавы тасбіх';

  @override
  String get aboutFeatureTasbihBody => 'Лічыце зікр адным дотыкам.';

  @override
  String get aboutFeatureNamesTitle => '99 імёнаў і ісламскі каляндар';

  @override
  String get aboutFeatureNamesBody =>
      'Асма уль-Хусна, даты хіджры і ісламскія святы.';

  @override
  String get aboutFeatureReminderTitle => 'Штодзённыя напамінкі і серыі';

  @override
  String get aboutFeatureReminderBody =>
      'Хадыс кожны дзень і серыі, што дапамагаюць быць пастаяннымі.';

  @override
  String get prayerTracker => 'Трэкер намазаў';

  @override
  String get prayerTrackerSubtitle => 'Адзначайце намазы пасля выканання';

  @override
  String prayedToday(int count) {
    return 'Сёння выканана $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Адзначыць $prayer як выкананы';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer яшчэ не пачаўся';
  }

  @override
  String get tapTimelineToMark => 'Націсніце на час малітвы, каб адзначыць';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer адзначаны як выкананы (+10 хасанат)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серыя: $count дня',
      many: 'Серыя: $count дзён',
      few: 'Серыя: $count дні',
      one: 'Серыя: $count дзень',
      zero: 'Серыі пакуль няма',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Выкананне';

  @override
  String get totalPrayersLogged => 'Адзначана намазаў';

  @override
  String get todayPrayers => 'Сёння';

  @override
  String get fullDayStreakHint =>
      'У серыю ўваходзяць дні, калі адзначаны ўсе пяць намазаў.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Засяродзьцеся на пакланенні без рэкламы на шляху.';

  @override
  String get paywallChoosePlan => 'Абярыце план';

  @override
  String paywallContinue(String price) {
    return 'Працягнуць · $price';
  }

  @override
  String get paywallOneTimeNote => 'Аднаразовы плацёж. Не падпіска.';

  @override
  String get paywallBenefitNoAds => 'Без рэкламы на ўсіх экранах';

  @override
  String get paywallBenefitFocus => 'Чытайце Quran і маліцеся без перашкод';

  @override
  String get paywallBenefitLifetime =>
      'Заплаціце адзін раз — карыстайцеся заўсёды';

  @override
  String get paywallBenefitSupport =>
      'Падтрымайце будучыя абнаўленні Quran Pro';

  @override
  String get paywallLifetime => 'Назаўсёды';

  @override
  String get periodModeTitle => 'Рэжым месячных';

  @override
  String get periodModeOff =>
      'Прыпыніць адсочванне ў дні, калі вы не маліцеся. Серыя захоўваецца.';

  @override
  String periodModeOn(String date) {
    return 'Уключана з $date. Гэтыя дні не перарываюць серыю.';
  }

  @override
  String get periodExcusedDay => 'Дазволены прапуск';

  @override
  String get periodLongPressHint =>
      'Доўга націскайце на дату, каб адзначыць яе як дзень з прапускам.';

  @override
  String get fridayReminderTitle => 'Джума Мубарак';

  @override
  String get fridayReminderBody =>
      'Сёння пятніца: рыхтуйцеся да Джумы і прачытайце суру Аль-Кахф.';

  @override
  String get fridayReminderSetting => 'Напамін пра пятніцу';

  @override
  String get fridayReminderSettingSubtitle =>
      'Джума і сура Аль-Кахф, пятніца 10:00';

  @override
  String get azkarMorning => 'Ранішнія азкары';

  @override
  String get azkarEvening => 'Вячэрнія азкары';

  @override
  String get azkarMorningReminderBody => 'Пачніце дзень з ранішняга зікра.';

  @override
  String get azkarEveningReminderBody => 'Час вячэрняга зікра.';

  @override
  String get azkarReminderSetting => 'Напамінкі пра азкары';

  @override
  String get azkarReminderSettingSubtitle => 'Раніцай 7:00 і вечарам 17:00';

  @override
  String get islamicRemindersChannel => 'Ісламскія напамінкі';

  @override
  String get addHomeWidget => 'Дадаць віджэт на галоўны экран';

  @override
  String get addHomeWidgetSubtitle =>
      'Наступны намаз і адлік з першага погляду';

  @override
  String get addHomeWidgetUnsupported =>
      'Ваш лаўнчар не можа дадаваць віджэты з праграмы. Доўга націсніце галоўны экран, адкрыйце Віджэты і абярыце Quran Pro.';

  @override
  String get countdownNotification => 'Адлік у апавяшчэннях';

  @override
  String get countdownNotificationSubtitle =>
      'Паказваць наступны намаз і час, што засталося, у панэлі апавяшчэнняў';

  @override
  String get azkarTitle => 'Дуа і азкары';

  @override
  String get azkarSubtitle => 'Штодзённы зікр з Хісн аль-Муслім';

  @override
  String azkarCount(int count) {
    return 'Азкараў: $count';
  }

  @override
  String azkarRepeat(int count) {
    return 'Паўтарыць $count×';
  }

  @override
  String get azkarTapToCount => 'Націсніце на картку, каб лічыць';

  @override
  String get azkarDone => 'Гатова';

  @override
  String get azkarAllDone => 'Усё гатова. Няхай Алах прыме гэта ад вас.';

  @override
  String get azkarReset => 'Пачаць нанова';

  @override
  String azkarSource(String source) {
    return 'Крыніца: $source';
  }

  @override
  String get azkarCatMorning => 'Раніца';

  @override
  String get azkarCatEvening => 'Вечар';

  @override
  String get azkarCatAfterPrayer => 'Пасля намазу';

  @override
  String get azkarCatSleep => 'Перад сном';

  @override
  String get azkarCatWaking => 'Пры абуджэнні';

  @override
  String get azkarCatAdhan => 'Азан';

  @override
  String get azkarCatWudu => 'Вуду';

  @override
  String get azkarCatMosque => 'Мячэць';

  @override
  String get azkarCatHome => 'Выхад з дому і ўваход';

  @override
  String get azkarCatFood => 'Яда';

  @override
  String get azkarCatTravel => 'Падарожжа';

  @override
  String get azkarCatDistress => 'Трывога і гора';

  @override
  String get azkarCatForgiveness => 'Прасіць прабачэння';

  @override
  String get azkarCatPraise => 'Праслаўленне Алаха';

  @override
  String get widgetPromptTitle => 'Час намазу на галоўным экране';

  @override
  String get widgetPromptBody =>
      'Бачыце наступны намаз і жывы адлік, не адкрываючы праграму.';

  @override
  String get widgetPromptAdd => 'Дадаць віджэт';

  @override
  String get widgetPromptLater => 'Пазней';

  @override
  String get khatmTitle => 'Планавальнік хатма';

  @override
  String get khatmSubtitle => 'Завяршыце ўвесь Quran па графіку';

  @override
  String get khatmChoosePlan => 'Завяршыць Quran за';

  @override
  String khatmDays(int days) {
    return 'Дзён: $days';
  }

  @override
  String get khatmStart => 'Пачаць план';

  @override
  String get khatmToday => 'Чытанне на сёння';

  @override
  String khatmPages(int from, int to) {
    return 'Старонкі $from – $to';
  }

  @override
  String get khatmMarkDone => 'Я прачытаў(-ла) сённяшнюю частку';

  @override
  String get khatmTodayDone => 'Сённяшняя частка гатова';

  @override
  String khatmProgress(int page) {
    return '$page / 604 старонак';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Засталося дзён: $days';
  }

  @override
  String get khatmCurrentPage => 'Прачытана старонак';

  @override
  String get khatmFinished => 'Вы завяршылі Quran! Няхай Алах прыме гэта.';

  @override
  String get khatmStartAgain => 'Пачаць новы хатм';

  @override
  String khatmCompleted(int count) {
    return 'Завершаных хатмаў: $count';
  }

  @override
  String get khatmChangePlan => 'Змяніць план';

  @override
  String get qadaTitle => 'Намазы-када';

  @override
  String get qadaSubtitle => 'Адсочвайце прапушчаныя намазы, каб аднавіць';

  @override
  String qadaOwedTotal(int count) {
    return 'Намазаў, што трэба аднавіць: $count';
  }

  @override
  String qadaMadeUp(int count) {
    return 'Адноўлена: $count';
  }

  @override
  String get qadaMakeUp => 'Аднавіў(-ла) адзін';

  @override
  String get qadaEstimate => 'Дадаць прапушчаныя дні';

  @override
  String get qadaEstimateHint => 'Дадае па адным намазе кожнага часу за дзень';

  @override
  String get qadaDaysField => 'Дзён';

  @override
  String get qadaAdd => 'Дадаць';

  @override
  String khatmPerDay(int pages) {
    return 'Каля $pages старонак у дзень';
  }

  @override
  String get zakatTitle => 'Калькулятар закяту';

  @override
  String get zakatSubtitle => '2.5% зберажэнняў вышэй за нісаб';

  @override
  String get zakatAssets => 'Што вы маеце';

  @override
  String get zakatCash => 'Наяўныя і банкаўскія рахункі';

  @override
  String get zakatGoldGrams => 'Золата (грамы)';

  @override
  String get zakatSilverGrams => 'Серабро (грамы)';

  @override
  String get zakatInvestments => 'Інвестыцыі і гандлёвыя тавары';

  @override
  String get zakatReceivables => 'Грошы, якія вам вінны';

  @override
  String get zakatDebts => 'Даўгі да выплаты зараз';

  @override
  String get zakatPrices => 'Сённяшнія цэны (за грам)';

  @override
  String get zakatGoldPrice => 'Кошт золата';

  @override
  String get zakatSilverPrice => 'Кошт серабра';

  @override
  String get zakatNisabBasis => 'Нісаб разлічаны па';

  @override
  String get zakatGoldNisab => 'Золата (85 г)';

  @override
  String get zakatSilverNisab => 'Серабро (595 г)';

  @override
  String get zakatNetWealth => 'Маёмасць, што абкладаецца закятам';

  @override
  String get zakatNisab => 'Нісаб';

  @override
  String get zakatDue => 'Закят да выплаты';

  @override
  String get zakatBelowNisab => 'Ніжэй за нісаб: закят не выплачваецца.';

  @override
  String get zakatNeedPrice =>
      'Увядзіце кошт золата або серабра, каб вылічыць нісаб.';

  @override
  String get zakatDisclaimer =>
      'Закят выплачваецца з маёмасці, якая ўтрымлівалася поўны месяцовы год. Для асаблівых выпадкаў параіцеся з вучоным.';

  @override
  String get ramadanTitle => 'Рамадан';

  @override
  String get ramadanSubtitle => 'Сухур, іфтар і вашы пасты';

  @override
  String ramadanDaysUntil(int days) {
    return 'Да Рамадана дзён: $days';
  }

  @override
  String ramadanDayOf(int day) {
    return '$day-ы дзень Рамадана';
  }

  @override
  String get ramadanSuhoorEnds => 'Сухур заканчваецца';

  @override
  String get ramadanIftar => 'Іфтар';

  @override
  String get ramadanUntilIftar => 'Да іфтару';

  @override
  String get ramadanUntilSuhoor => 'Да канца сухура';

  @override
  String get ramadanFastLog => 'Мае пасты';

  @override
  String ramadanFastCount(int count, int total) {
    return 'Пасцілі $count / $total дзён';
  }

  @override
  String get ramadanFastHint =>
      'Націсніце на дзень, каб адзначыць яго як пост.';

  @override
  String get ramadanSuhoorReminder => 'Напамін пра сухур';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'За 45 хвілін да Фаджра ў Рамадан';

  @override
  String get ramadanSuhoorNotificationTitle => 'Час сухура';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Фаджр у $time. Паешце і папіце да гэтага часу.';
  }

  @override
  String get ramadanNeedLocation => 'Для сухура і іфтара патрэбны час намазаў.';

  @override
  String get ramadanDuaIftar => 'Дуа на іфтар';

  @override
  String get azkarCatIftar => 'Разгаванне';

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
  String get verseOfTheDay => 'Аят дня';

  @override
  String get shortcutsNow => 'Зараз';

  @override
  String get shortcutKhatmToday => 'Чытанне Quran на сёння';

  @override
  String get shortcutStartKhatm => 'Запланаваць хатм';

  @override
  String get hifzTitle => 'Завучванне';

  @override
  String get hifzSubtitle => 'Паўтарайце аяты, пакуль не запомніце';

  @override
  String hifzRange(int from, int to) {
    return 'Аяты $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Паўтараць кожны аят';

  @override
  String get hifzRounds => 'Паўтарыць увесь дыяпазон';

  @override
  String get hifzEndless => 'Пакуль не спыню';

  @override
  String get hifzHideText => 'Схаваць арабскі тэкст';

  @override
  String get hifzHideTextHint => 'Націсніце на аят, каб праверыць сябе';

  @override
  String get hifzStart => 'Пачаць завучванне';

  @override
  String get hifzStop => 'Спыніць';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Аят $ayah · $rep/$reps · кола $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Кіраўніцтва па вуду і саляце';

  @override
  String get guideSubtitle => 'Крок за крокам';

  @override
  String get guideWudu => 'Вуду';

  @override
  String get guideSalah => 'Салят';

  @override
  String get guideNote =>
      'Адпавядае распаўсюджанай суніцкай практыцы. Некаторыя дэталі адрозніваюцца ў мазхабах; прытрымлівайцеся таго, чаму вас навучылі.';

  @override
  String guideStep(int n) {
    return 'Крок $n';
  }

  @override
  String get wudu1T => 'Намер і Bismillah';

  @override
  String get wudu1B =>
      'Зрабіце ў сэрцы намер здзейсніць вуду, затым скажыце Bismillah.';

  @override
  String get wudu2T => 'Памыйце рукі';

  @override
  String get wudu2B =>
      'Памыйце абедзве рукі да запясцяў тройчы, таксама паміж пальцамі.';

  @override
  String get wudu3T => 'Паласкайце рот';

  @override
  String get wudu3B => 'Набярыце ваду ў рот, паласкайце і выплюньце, тройчы.';

  @override
  String get wudu4T => 'Прамыйце нос';

  @override
  String get wudu4B =>
      'Правай рукой уцягніце ваду носам, левай высморкайцеся, тройчы.';

  @override
  String get wudu5T => 'Памыйце твар';

  @override
  String get wudu5B =>
      'Памыйце ўвесь твар ад лініі валасоў да падбародка і ад вуха да вуха, тройчы.';

  @override
  String get wudu6T => 'Памыйце рукі да локцяў';

  @override
  String get wudu6B =>
      'Памыйце правую руку ад кончыкаў пальцаў да локцяў уключна тройчы, затым левую.';

  @override
  String get wudu7T => 'Правядзіце па галаве';

  @override
  String get wudu7B =>
      'Мокрымі рукамі правядзіце па галаве спераду назад і назад, адзін раз.';

  @override
  String get wudu8T => 'Правядзіце па вушах';

  @override
  String get wudu8B =>
      'Унутраную частку вушэй працярыце ўказальнымі пальцамі, а знешнюю — вялікімі, адзін раз.';

  @override
  String get wudu9T => 'Памыйце ногі';

  @override
  String get wudu9B =>
      'Памыйце правую нагу да шчыкалаткі ўключна тройчы, таксама паміж пальцамі, затым левую.';

  @override
  String get wudu10T => 'Дуа пасля вуду';

  @override
  String get wudu10B => 'Засведчыце веру і папрасіце Алаха ачысціць вас.';

  @override
  String get salah1T => 'Павярніцеся да кіблы';

  @override
  String get salah1B =>
      'Станьце тварам да кіблы з вуду і зрабіце ў сэрцы намер на намаз.';

  @override
  String get salah2T => 'Уступны такбір';

  @override
  String get salah2B => 'Падніміце рукі і скажыце Allahu Akbar, каб пачаць.';

  @override
  String get salah3T => 'Стаянне і чытанне';

  @override
  String get salah3B =>
      'Пакладзіце правую руку на левую. Прачытайце суру Аль-Фатыха, затым іншую суру або некалькі аятаў.';

  @override
  String get salah4T => 'Паклон (rukoo)';

  @override
  String get salah4B =>
      'Скажыце Allahu Akbar і нахіліцеся з роўнай спінай і рукамі на каленях.';

  @override
  String get salah5T => 'Выпростванне з rukoo';

  @override
  String get salah5B =>
      'Выпроствайцеся, прамаўляючы першую фразу, а другую — калі выпрастаецеся.';

  @override
  String get salah6T => 'Зямны паклон (sujood)';

  @override
  String get salah6B =>
      'Скажыце Allahu Akbar і ўпадзіце ніц на ілбе і носе, абедзвюх далонях, абодвух каленях і пальцах ног.';

  @override
  String get salah7T => 'Сядзенне паміж паклонамі';

  @override
  String get salah7B =>
      'Скажыце Allahu Akbar, ненадоўга сядзьце, потым зрабіце другі sujood гэтак жа. Так завяршаецца адзін rak\'ah.';

  @override
  String get salah8T => 'Ташахуд (tashahhud)';

  @override
  String get salah8B =>
      'Пасля кожнага другога rak\'ah сядзьце і прачытайце tashahhud.';

  @override
  String get salah9T => 'Салават Прароку';

  @override
  String get salah9B =>
      'У апошнім сядзенні пасля tashahhud прамоўце салават Прароку ﷺ.';

  @override
  String get salah10T => 'Заключны salam';

  @override
  String get salah10B =>
      'Павярніце твар направа, а потым налева, кожны раз кажучы As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Абавязковыя rak\'ah: Фаджр 2 · Духр 4 · Аср 4 · Магрыб 3 · Іша 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer — выканана';
  }

  @override
  String get prayerDoneAccept => 'Няхай Аллах прыме ваш намаз';

  @override
  String prayerDoneToday(int count) {
    return 'Сёння: $count/5 малітваў';
  }

  @override
  String get prayerDoneAllFive => 'Усе пяць намазаў сёння выкананы!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count хасанат';
  }

  @override
  String get prayerDoneContinue => 'Працягнуць';

  @override
  String get prayerDoneDouble => 'x2 · Глядзець рэкламу';

  @override
  String get prayerDoneDoubled => 'Падвоена!';

  @override
  String get alarmStop => 'СТОП';

  @override
  String get alarmSwipeHint => 'Правядзіце ўверх або ўніз, каб спыніць';

  @override
  String get alarmOpenApp => 'Адкрыць праграму';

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
  String get splashAdsNotice => 'Гэта дзеянне можа змяшчаць рэкламу';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Пасля $fajr і пасля $asr';
  }

  @override
  String get azkarDoneToday => 'Выканана сёння';

  @override
  String get skinsTitle => 'Тэмы';

  @override
  String get skinsSettingsSubtitle => 'Тэмы праграмы і чоткі тасбіх';

  @override
  String get skinsTabApp => 'Тэма праграмы';

  @override
  String get skinsTabBeads => 'Чоткі тасбіх';

  @override
  String get skinEmerald => 'Смарагд';

  @override
  String get skinEmeraldDesc => 'Глыбокі смарагд з мяккім золатам';

  @override
  String get skinDesert => 'Пустынныя змярканні';

  @override
  String get skinDesertDesc => 'Цёплы пясок, бурштынавае святло, дзюны';

  @override
  String get skinMedina => 'Начная Медына';

  @override
  String get skinMedinaDesc => 'Паўночны індыга, паўмесяц і зоры';

  @override
  String get skinAndalus => 'Андалускі рубін';

  @override
  String get skinAndalusDesc =>
      'Бардовы і ружовае золата пад падковападобнымі аркамі';

  @override
  String get skinIsfahan => 'Плітка Ісфахана';

  @override
  String get skinIsfahanDesc => 'Бірузовая плітка з васьміканцовымі зоркамі';

  @override
  String get skinAmethyst => 'Аметыст';

  @override
  String get skinAmethystDesc => 'Фіялкавая ноч са пераплеценымі кругамі';

  @override
  String get skinOnyxGold => 'Онікс і золата';

  @override
  String get skinOnyxGoldDesc =>
      'Чорны як вугаль, чыстая залатая рашотка і рамка';

  @override
  String get skinRamadan => 'Ноч Рамадана';

  @override
  String get skinRamadanDesc =>
      'Каралеўскі сіні, залатыя ліхтары, купалы і паўмесяц';

  @override
  String get beadWood => 'Агаровае дрэва';

  @override
  String get beadJade => 'Зялёны нефрыт';

  @override
  String get beadOnyx => 'Чорны онікс';

  @override
  String get beadLapis => 'Лазурыт';

  @override
  String get beadCarnelian => 'Чырвоны сардаанікс';

  @override
  String get beadPearl => 'Жэмчуг';

  @override
  String get beadAmethyst => 'Аметыст';

  @override
  String get beadTurquoise => 'Біруза';

  @override
  String get beadTigersEye => 'Тыгровае вока';

  @override
  String get beadGolden => 'Залатая філігрань';

  @override
  String get skinInUse => 'Выкарыстоўваецца';

  @override
  String get skinApply => 'Ужыць';

  @override
  String get skinFree => 'Бясплатна';

  @override
  String get skinLocked => 'Заблакіравана';

  @override
  String skinUnlockHasanat(String count) {
    return 'Дасягніце $count хасанатаў';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Дасягніце $count зікраў';
  }

  @override
  String get skinWatchAd => 'Паглядзіце рэкламу: паспрабуйце 3 дні';

  @override
  String get skinPremiumOnly => 'Толькі Premium';

  @override
  String get skinGetPremium => 'Адкрыйце назаўсёды з Premium';

  @override
  String get skinAdNotReady =>
      'Рэклама яшчэ не гатова. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String skinUnlockedToast(String name) {
    return '$name адкрыта!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Вашы хасанаты: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Ваш зікр: $count';
  }

  @override
  String get skinChooseBeads => 'Выберыце чоткі';

  @override
  String skinTrialLeft(String time) {
    return 'Пробны перыяд · засталося $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name адкрыта на 3 дні';
  }

  @override
  String get skinRamadanFreeHint => 'Бясплатна кожны Рамадан';

  @override
  String get skinsTabFrames => 'Рамкі';

  @override
  String get frameHint => 'Рамка вакол назвы суры. Усе бясплатныя.';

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
  String get frameNone => 'Без рамкі';

  @override
  String get frameCartouche => 'Картуш';

  @override
  String get frameClassic => 'Класічнае золата';

  @override
  String get frameMihrab => 'Арка міхраба';

  @override
  String get frameOttoman => 'Асманская';

  @override
  String get frameStar => 'Зорныя канцы';

  @override
  String get frameVine => 'Вінаградная лаза';

  @override
  String get frameBeads => 'Жэмчужная аблямоўка';

  @override
  String get frameRoyal => 'Каралеўская карона';

  @override
  String get notificationPermissionNeeded =>
      'Дазвольце апавяшчэнні ў Наладах, каб атрымліваць гэтае напамінанне.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Новыя тэмы і пацеркі: паспрабуйце ўсё бясплатна 7 дзён. Засталося $time';
  }

  @override
  String get newBadge => 'НОВАЕ';

  @override
  String get iapSuccessTitle => 'Покупка завершана';

  @override
  String iapSuccessBody(String product) {
    return '$product цяпер ваш. Дзякуем, што падтрымліваеце праграму!';
  }

  @override
  String get iapRestoredTitle => 'Покупка адноўлена';

  @override
  String iapRestoredBody(String product) {
    return '$product зноў актыўны на гэтай прыладзе.';
  }

  @override
  String get iapFailedTitle => 'Покупка не ўдалася';

  @override
  String get iapFailedBody =>
      'Грошы з вас не спісаны. Праверце злучэнне і спосаб аплаты, потым паспрабуйце яшчэ раз.';

  @override
  String get iapUnlockSkins => 'Усе тэмы і зерні тасбіха разблакіраваны';

  @override
  String get iapChooseTheme => 'Выберыце тэму';

  @override
  String get hifzGuide =>
      'Націсніце тут, каб вывучыць на памяць: паўтарайце аяты і хавайце тэкст, каб праверыць сябе';

  @override
  String get gotIt => 'Зразумела';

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
  String get alarmVibrateOnly => 'Толькі вібрацыя для гэтага намаза';

  @override
  String get prayerAlertQuestion => 'Як апавяшчаць пра час намазу?';

  @override
  String get prayerAlertAdhan => 'Азан';

  @override
  String get prayerAlertChangeLater =>
      'Гэта можна змяніць для кожнага намаза на галоўным экране.';

  @override
  String get inviteFriends => 'Запрасіць сяброў';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Атрымлівайце $points балаў кожны дзень, калі запрашаеце';
  }

  @override
  String get inviteSheetTitle => 'Запрашайце сяброў, зарабляйце балы';

  @override
  String get inviteRewardYou => 'Вы — раз на дзень';

  @override
  String get inviteRewardFriend => 'Ваш сябар — пасля ўсталёўкі';

  @override
  String get inviteDoneToday => 'Сёння атрымана, вяртайцеся заўтра';

  @override
  String get inviteSheetBody =>
      'Падзяліцеся Quran Pro, каб вашы сябры не прапускалі намаз. Балы адкрываюць тэмы і пацеркі для тасбіха.';

  @override
  String get inviteShareButton => 'Падзяліцца спасылкай';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ас-саламу алейкум! Я карыстаюся Quran Pro для часу намазаў з азанам, кіблай і Каранам. Усталюйце па маёй спасылцы і атрымайце $points бясплатных балаў: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Вітальны падарунак ад сябра';

  @override
  String get pointsTaskInvite => 'Запрасіць сябра';

  @override
  String get appNewsSetting => 'Навіны праграмы';

  @override
  String get appNewsSettingSubtitle => 'Абнаўленні праграмы і рэдкія напаміны';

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
