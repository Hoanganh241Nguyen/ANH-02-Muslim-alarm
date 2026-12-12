// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hausa (`ha`).
class AppLocalizationsHa extends AppLocalizations {
  AppLocalizationsHa([String locale = 'ha']) : super(locale);

  @override
  String get week => 'Mako';

  @override
  String get month => 'Wata';

  @override
  String get lifetime => 'Duk Lokaci';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ka huta kaɗan daga aikinka ka samu lokaci don Allah.';

  @override
  String get prayerAlarmDefaultName => 'Sallah';

  @override
  String productUnavailable(Object id) {
    return 'Kayan $id ba ya samuwa don saya.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Sayen $productId ya yi nasara!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'An dawo da sayen $productId!';
  }

  @override
  String daysCount(Object count) {
    return 'Kwana $count';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'MAI ZUWA: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Nisa zuwa Makka: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Ka tunatar da ni bayan minti $minutes';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Lokacin sallar $prayerName ya yi';
  }

  @override
  String roundValue(Object round) {
    return 'Zagaye: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'An zaɓi $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juzu\'i $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Shafi $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizbu $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Aya $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return 'Aya $count';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Lambar Ayah: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current daga cikin Ayoyi $total';
  }

  @override
  String get selectSurah => 'Zaɓi Surah';

  @override
  String get meccan => 'MAKKIYYA';

  @override
  String get medinan => 'MADANIYYA';

  @override
  String levelNumber(Object level) {
    return 'MATAKI $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Suratul Baƙara 2:238)';

  @override
  String get text1juz => 'Juzu\'i 1';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => 'shafi 10';

  @override
  String get text100dhikr => 'Zikiri 100';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => 'shafi 20';

  @override
  String get text28cclearsky => '28°C - Sararin Sama Bayyananne';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => 'shafi 5';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Bayani';

  @override
  String get aboutQuranPro => 'Bayani kan Quran Pro';

  @override
  String get activity => 'Ayyuka';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Ana ɗora talla. Da fatan ka sake gwadawa nan ba da jimawa ba.';

  @override
  String get addCustomDhikr => 'Ƙara zikiri naka';

  @override
  String get addCustomDhikr2 => 'Ƙara Zikiri Naka';

  @override
  String get addDhikr => 'Ƙara Zikiri';

  @override
  String get adjustPosition => 'GYARA WURI';

  @override
  String get afternoon => 'YAMMA';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'AN FUSKANCI ALƘIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Dukkan godiya ta tabbata ga Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Dukkan fasalolin premium a farashi mai rangwame';

  @override
  String get allInOneQuranApp => 'Cikakkiyar manhajar Alƙur\'ani';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah ya isar mini; babu abin bautawa sai Shi';

  @override
  String get allahIsTheGreatest => 'Allah Shi ne Mafi Girma';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Ka ba da izinin wuri ko ka danna sake gwadawa don amfani da jadawalin madadi.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Ka ba da izinin sanarwa don karɓar lokutan sallah da tunatarwar yau da kullum.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Bar manhajar ta yi aiki a baya';

  @override
  String get app => 'Manhaja';

  @override
  String get arabic => 'Larabci';

  @override
  String get asr => 'La\'asar';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Matsakaici';

  @override
  String get ayah => 'Aya';

  @override
  String get batteryOptimization => 'Inganta Baturi';

  @override
  String get beautifulWidgets => 'Widget Masu Kyau';

  @override
  String get bestValue => 'MAFI FA\'IDA';

  @override
  String get blackOnyx => 'Onyx Baƙi';

  @override
  String get bookmarks => 'Alamomi';

  @override
  String get brightIvoryInterface => 'Kamannin hauren giwa mai haske';

  @override
  String get calculatingDistance => 'Ana lissafin nisa...';

  @override
  String get calibrateYourDirection => 'Daidaita fuskantarka';

  @override
  String get cancel => 'Soke';

  @override
  String get change => 'Canza';

  @override
  String get changeTasbihMode => 'Canza yanayin Tasbihi?';

  @override
  String get chooseDhikr => 'Zaɓi Zikiri';

  @override
  String get chooseDisplayLanguage => 'Zaɓi harshen nunawa';

  @override
  String get chooseTheme => 'Zaɓi Kamanni';

  @override
  String get chooseYourPreferredLanguage => 'Zaɓi harshen da kake so';

  @override
  String get clickOrSwipeToCount => 'Danna ko share don ƙidaya';

  @override
  String get close => 'Rufe';

  @override
  String get closeCustomGoal => 'Rufe burin naka';

  @override
  String get completeAtLeast33Dhikr => 'Kammala aƙalla zikiri 33';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Haɗa zuciyarka da Alƙur\'ani Mai Girma.';

  @override
  String get continueReading => 'Ci Gaba da Karatu';

  @override
  String get countsPerRound => 'Ƙidaya kowane zagaye';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Tsara tarinka da duwatsu masu daraja na ruhi da aka ƙera da gwaninta.';

  @override
  String get current => 'YANZU';

  @override
  String get current2 => 'Yanzu';

  @override
  String get currentLocationToMecca => 'Daga inda kake zuwa Makka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Ci gaban da ake ciki zai fara daga farko don sabon yanayin.';

  @override
  String get currentStreak => 'Jerin Yanzu';

  @override
  String get custom => 'Naka';

  @override
  String get customDhikr => 'Zikiri naka';

  @override
  String get customGoal => 'Burin Naka';

  @override
  String get customPrayerSounds => 'Sautin Sallah Naka';

  @override
  String get dailyGoal => 'Burin Yau da Kullum';

  @override
  String get dailyQuests => 'Ayyukan Yau da Kullum';

  @override
  String get dailyQuranReminder => 'Tunatarwar Alƙur\'ani ta yau da kullum';

  @override
  String get dailyReminders => 'Tunatarwa ta Yau da Kullum';

  @override
  String get dailyTasbih => 'Tasbihi ta Yau da Kullum';

  @override
  String get dark => 'Duhu';

  @override
  String get dawn => 'ASUBA';

  @override
  String get debug => 'Gyaran Kuskure';

  @override
  String get dhikr => 'Zikiri';

  @override
  String get dhikrActivity => 'Ayyukan zikiri';

  @override
  String get dhuAlHijjah => 'Zul-Hijja';

  @override
  String get dhuAlQadah => 'Zul-Ƙi\'ida';

  @override
  String get dhuhr => 'Azahar';

  @override
  String get direction => 'FUSKANTARWA';

  @override
  String get disableBatteryOptimization => 'Kashe Inganta Baturi';

  @override
  String get disableOptimization => 'KASHE INGANTAWA';

  @override
  String get distance => 'NISA';

  @override
  String get e => 'G';

  @override
  String get eGHasbunallah => 'misali HasbunAllah';

  @override
  String get east => 'Gabas';

  @override
  String get enableAutoStart => 'Kunna Farawa Kai Tsaye';

  @override
  String get enableNotifications => 'Kunna Sanarwa';

  @override
  String get notificationsEnabled => 'An kunna sanarwa';

  @override
  String get enableReminders => 'Kunna Tunatarwa';

  @override
  String get english => 'Turanci';

  @override
  String get enterYourName => 'Shigar da sunanka';

  @override
  String get equipped => 'ANA AMFANI';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Duk abin da kake buƙata don ingantaccen amfani da Alƙur\'ani.';

  @override
  String get fajr => 'Asuba';

  @override
  String get feedback => 'Ra\'ayi';

  @override
  String get first => 'Na Farko';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Domin samun sakamako mafi daidai, ka ajiye wayarka a kwance kuma nesa da abubuwa masu maganaɗisu.';

  @override
  String get free => 'Kyauta';

  @override
  String get fullBundle => 'Cikakken Kunshi';

  @override
  String get getAnAdFreeExperienceForever =>
      'Samu amfani ba tare da talla ba har abada';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'A tunatar da kai ka yi karatu ka kuma dawwama.';

  @override
  String get getStarted => 'Fara';

  @override
  String get gloryAndPraiseBeToAllah => 'Tsarki da godiya sun tabbata ga Allah';

  @override
  String get gloryBeToAllah => 'Tsarki ya tabbata ga Allah';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Tsarki ya tabbata ga Allah, Mai Girma';

  @override
  String get goToHome => 'Koma Gida';

  @override
  String get goldenEngraved => 'Zinariya Sassaƙaƙƙe';

  @override
  String get greenJade => 'Jade Kore';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Girgiza';

  @override
  String get hasanatHub => 'Cibiyar Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Gida';

  @override
  String get howYourDataIsHandled => 'Yadda ake sarrafa bayananka';

  @override
  String get iSeekForgivenessFromAllah => 'Ina neman gafara daga Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Ina neman tsari da Allah daga shaiɗan la\'ananne';

  @override
  String get immediateAlerts => 'Sanarwa nan take';

  @override
  String get inTheNameOfAllah => 'Da sunan Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Lallai mu na Allah ne kuma zuwa gare Shi za mu koma';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isha\'i';

  @override
  String get jumadaAlAwwal => 'Jumada Al-Awwal';

  @override
  String get jumadaAlThani => 'Jumada Al-Thani';

  @override
  String get juz => 'JUZU\'I';

  @override
  String get juz2 => 'Juzu\'i';

  @override
  String get keepAdhanAlarmsReliable =>
      'Tabbatar ƙararrawar azan tana aiki koyaushe';

  @override
  String get keepItUpYouReDoingGreat => 'Ci gaba haka! Kana yin kyau.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Tabbatar kiran sallah yana aiki koda an rufe manhajar.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Harshe';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => 'Kwanaki 7 na Ƙarshe';

  @override
  String get later => 'DAGA BAYA';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Bari mu fara tafiyarka mai kyau tare da Alƙur\'ani.';

  @override
  String get letSPersonalizeYourExperience => 'Bari mu keɓance\namfaninka';

  @override
  String get light => 'Haske';

  @override
  String get lightMode => 'Yanayin Haske';

  @override
  String get listenToOrReadAnyAyahToday => 'Saurara ko karanta kowace Aya yau';

  @override
  String get locating => 'Ana neman wuri...';

  @override
  String get location => 'Wuri';

  @override
  String get locationPermissionsAreDenied => 'An hana izinin wuri';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'An hana izinin wuri gaba ɗaya.';

  @override
  String get locationServicesAreDisabled => 'An kashe ayyukan wuri.';

  @override
  String get longestStreak => 'Jeri Mafi Tsawo';

  @override
  String get maghrib => 'Magariba';

  @override
  String get maybeLater => 'Wataƙila daga baya';

  @override
  String get meccaSaudiArabia => 'Makka, Saudiyya';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Ya Ubangijina, ka gafarta ka kuma yi rahama';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Ya Ubangijina, ina buƙatar duk alherin da ka saukar mini';

  @override
  String get myLordIncreaseMeInKnowledge => 'Ya Ubangijina, ka ƙara mini ilimi';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Ya Ubangijina, ka sauƙaƙa kada ka tsananta';

  @override
  String get n => 'A';

  @override
  String get nameOptional => 'Suna (Zaɓi)';

  @override
  String get next => 'Na gaba';

  @override
  String get nextDhikr => 'Zikiri na gaba';

  @override
  String get nextPrayer => 'SALLAH TA GABA';

  @override
  String get night => 'DARE';

  @override
  String get nightEmeraldInterface => 'Kamannin zamarrud na dare';

  @override
  String get noBookmarksYet => 'Babu alamomi tukuna';

  @override
  String get noon => 'TSAKAR RANA';

  @override
  String get north => 'Arewa';

  @override
  String get northeast => 'Arewa maso Gabas';

  @override
  String get northwest => 'Arewa maso Yamma';

  @override
  String get notificationsAlarm => 'Sanarwa da Ƙararrawa';

  @override
  String get notificationsForPrayerTimes => 'Sanarwa don lokutan sallah';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Ya Allah, ka yi salati ga Muhammad';

  @override
  String get oEverLivingOSustainer =>
      'Ya Mai Rai Madawwami, Ya Mai Tsayuwa da Komai';

  @override
  String get openAutoStart => 'BUƊE FARAWA KAI TSAYE';

  @override
  String get optimizeAdhanPerformance => 'Inganta Aikin Azan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Ya Ubangijinmu, ka ba mu alheri a wannan duniya';

  @override
  String get page => 'SHAFI';

  @override
  String get pearl => 'Lu\'ulu\'u';

  @override
  String get personalizeYourAdhanNotifications => 'Keɓance sanarwar Azan ɗinka';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Godiya ta tabbata ga Allah, Ubangijin talikai';

  @override
  String get prayerAlarms => 'Ƙararrawar Sallah';

  @override
  String get prayerSchedule => 'Jadawalin Sallah';

  @override
  String get prayerTimeNotifications => 'Sanarwar lokutan sallah';

  @override
  String get prayerTimesAreLoading => 'Ana ɗora lokutan sallah';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Lokutan Sallah, Alƙibla, karatun Alƙur\'ani, da Tasbihi a cikin abokin tafiya guda ɗaya na yau da kullum.';

  @override
  String get prayerQuranQibla => 'SALLAH • ALƘUR\'ANI • ALƘIBLA';

  @override
  String get premiumThemes => 'Kamannin Premium';

  @override
  String get preparingYourSpiritualJourney => 'Ana shirya tafiyarka ta ruhi...';

  @override
  String get previousDhikr => 'Zikiri da ya gabata';

  @override
  String get privacyChoices => 'Zaɓuɓɓukan sirri';

  @override
  String get privacyPolicy => 'Manufar Sirri';

  @override
  String get qibla => 'Alƙibla';

  @override
  String get qiblaFinder => 'Mai Nemo Alƙibla';

  @override
  String get qiblaMap => 'Taswirar Qibla';

  @override
  String get quran => 'Alƙur\'ani';

  @override
  String get quranPlayback => 'Sauraron Alƙur\'ani';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro na haɗa Lokutan Sallah, Alƙibla, karatun Alƙur\'ani, da Tasbihi cikin abokin tafiya guda ɗaya mai sauƙi na yau da kullum.';

  @override
  String get quranProPreferences => 'Zaɓuɓɓukan Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro na adana zaɓuɓɓukan farawa da ci gaba a cikin wannan na\'urar. Ana iya amfani da bayanan bincike don inganta kwanciyar hankali da inganci.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro na adana ci gaban Tasbihi ɗinka a cikin wannan na\'urar. Ana iya amfani da bayanan bincike don inganta kwanciyar manhajar da ingancin samfurin.';

  @override
  String get quranRecitation => 'Karatun Alƙur\'ani';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Rabbana atina fid-dunya hasanah';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Rabbi inni lima anzalta ilayya min khayrin faqir';

  @override
  String get rabbiYassirWaLaTuassir => 'Rabbi yassir wa la tuassir';

  @override
  String get rabbiZidniIlma => 'Rabbi zidni ilma';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Rabbighfir warham wa anta khayrur rahimin';

  @override
  String get rabiAlAwwal => 'Rabi Al-Awwal';

  @override
  String get rabiAlThani => 'Rabi Al-Thani';

  @override
  String get rateApp => 'Kimanta manhaja';

  @override
  String get rateQuranPro => 'Kimanta Quran Pro';

  @override
  String get readListen => 'Karanta & Saurara';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Karanta Alƙur\'ani da kyawawan karatuttuka.';

  @override
  String get recent => 'Na kwanan nan';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'An ba da shawarar sa ga Xiaomi, Oppo, Vivo da Huawei';

  @override
  String get redCarnelian => 'Aƙiƙi Ja';

  @override
  String get remindMeAt => 'Ka Tunatar da Ni Da';

  @override
  String get removeAds => 'Cire Talla';

  @override
  String get requestingLocationPermission => 'Ana neman izinin wuri...';

  @override
  String get reset => 'Sake saitawa';

  @override
  String get retry => 'Sake gwadawa';

  @override
  String get returnToCompass => 'Koma ga Kamfas';

  @override
  String get s => 'K';

  @override
  String get save => 'Ajiye';

  @override
  String get saveGoal => 'Ajiye Buri';

  @override
  String get searchSurahNumberArabic => 'Nemi sura, lamba, Larabci...';

  @override
  String get searchSurah => 'Nemi Sura...';

  @override
  String get selectLanguage => 'Zaɓi Harshe';

  @override
  String get selectTheThemeYouLike => 'Zaɓi kamannin da kake so';

  @override
  String get selectYourBead => 'Zaɓi Ƙwayar Tasbihinka';

  @override
  String get shop => 'Kanti';

  @override
  String get shopCustomization => 'Kanti da Keɓancewa';

  @override
  String get sound => 'Sauti';

  @override
  String get south => 'Kudu';

  @override
  String get southeast => 'Kudu maso Gabas';

  @override
  String get southwest => 'Kudu maso Yamma';

  @override
  String get specialOccasionsAndMore => 'Lokuta na musamman da ƙari';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Za a haɗa kimanta kanti idan jerin na hukuma ya shirya.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'FAƊUWAR RANA';

  @override
  String get supportQuranProOnTheStore => 'Goyi bayan Quran Pro a kanti';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbihi';

  @override
  String get tasbihSettings => 'Saitunan Tasbihi';

  @override
  String get tellUsWhatToImprove => 'Gaya mana abin da za mu inganta';

  @override
  String get termsOfUse => 'Sharuɗɗan Amfani';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Na gode da amfani da Quran Pro. Za a haɗa kimanta kanti idan jerin kanti na hukuma ya shirya.';

  @override
  String get thereIsNoDeityExceptAllah =>
      'Babu abin bautawa da gaskiya sai Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Babu ƙarfi ko iko sai da Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Wannan yana taimaka mana mu keɓance tunatarwa da bibiyar ci gabanka.';

  @override
  String get tigerSEye => 'Idon Damisa';

  @override
  String get today => 'Yau';

  @override
  String get total => 'Jimla';

  @override
  String get totalHasanat => 'JIMLAR HASANAT';

  @override
  String get trackProgress => 'Bibiyar Ci Gaba';

  @override
  String get trackYourReadingAndAchievements =>
      'Bi diddigin karatunka da nasarorinka.';

  @override
  String get tryAgain => 'Sake Gwadawa';

  @override
  String get undo => 'Janye';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Buɗe dukkan kamanni da keɓancewar manhaja';

  @override
  String get usageGuidelines => 'Ƙa\'idojin amfani';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Yi amfani da Quran Pro cikin girmamawa don ibadarka, koyo, da ayyukan Musulunci na yau da kullum.';

  @override
  String get viewAll => 'Duba Duk';

  @override
  String get w => 'Y';

  @override
  String get welcome => 'Barka da zuwa';

  @override
  String get west => 'Yamma';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Ka Shirya Sosai!';

  @override
  String get yourProgress => 'Ci Gabanka';

  @override
  String get continueLabel => 'Ci gaba';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Indonesiyanci';

  @override
  String get turkish => 'Turkanci';

  @override
  String get vietnamese => 'Vietnamanci';

  @override
  String get turquoise => 'Firuza';

  @override
  String get wood => 'Itace';

  @override
  String get left => 'saura';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Ci gaba da samun kwarin gwiwa a allon gida.';

  @override
  String get settings => 'Saituna';

  @override
  String get rounds => 'Zagaye';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Tunatarwar sallah da ƙararrawar cikakken allo';

  @override
  String get holyMessage => 'Tunatarwa ta yau da kullum';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Duk saitunan manhaja a wuri ɗaya';

  @override
  String get aboutQuranProDescription =>
      'Lokutan sallah, Qibla, karatun Quran da Tasbih a cikin abokin tafiya na yau da kullum.';

  @override
  String get feedbackDescription =>
      'Aika ra\'ayi zuwa support@quranpro.app. Shawarwarinku suna taimakawa wajen inganta Sallah, Quran, Qibla da Tasbih.';

  @override
  String get stopAudio => 'Dakatar da sauti';

  @override
  String get previousAyah => 'Ayah ta baya';

  @override
  String get nextAyah => 'Ayah ta gaba';

  @override
  String get reminderRing => 'Sauti a kunne';

  @override
  String get reminderVibrate => 'Girgiza kawai';

  @override
  String get reminderSilent => 'A kashe';

  @override
  String get darkMode => 'Yanayin duhu';

  @override
  String get unlimited => 'Babu iyaka';

  @override
  String get skip => 'Tsallake';

  @override
  String get productUnavailableFriendly =>
      'Wannan abu ba ya samuwa a yanzu. Da fatan za a sake gwadawa daga baya.';

  @override
  String get restorePurchases => 'Maido da sayayya';

  @override
  String get calibratingCompass => 'Ana daidaitawa… juya wayarka kamar lamba 8';

  @override
  String get estimatedLocation => 'Wurin da aka kiyasta';

  @override
  String get exploreMore => 'Bincika';

  @override
  String get dailyToolkit => 'Kayan aikin Musulunci na yau da kullum';

  @override
  String get toolkitMore => 'Ƙari';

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
  String get namesOfAllah => 'Sunayen Allah 99';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Nemo sunaye ko ma\'ana';

  @override
  String get noNamesFound => 'Ba a sami suna ba';

  @override
  String get islamicCalendar => 'Kalandar Musulunci';

  @override
  String get hijriCalendarSubtitle => 'Kwanakin Hijri da abubuwan Musulunci';

  @override
  String get upcomingIslamicEvents => 'Abubuwan da ke tafe';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cikin kwana $count',
      one: 'Gobe',
      zero: 'Yau',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Sabuwar Shekarar Musulunci';

  @override
  String get eventAshura => 'Ranar Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra da Mi\'raj';

  @override
  String get eventMidShaban => 'Tsakiyar Sha\'ban';

  @override
  String get eventRamadanStart => 'Farkon Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Ranar Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Ana ƙididdige kwanakin Hijri (Umm al-Qura) kuma suna iya bambanta da kwana ɗaya da ganin wata a yankinku.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Mafi alherinku su ne waɗanda suka fi kyakkyawar ɗabi\'a da halaye. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ba ya kallon surarku da dukiyoyinku, amma yana kallon zukatanku da ayyukanku. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Ayyukan da suka fi soyuwa ga Allah su ne waɗanda suka fi dawwama, ko da ƙanana ne. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Tausayi alama ce ta imani, kuma wanda ba shi da tausayi ba shi da imani. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Ka faɗi magana mai kyau ko ka yi shiru. (Bukhari)';

  @override
  String get aboutTagline =>
      'Abokin tafiyarka na yau da kullum don sallah, Quran da ambaton Allah.';

  @override
  String get aboutFeaturesTitle => 'Abin da ke ciki';

  @override
  String get aboutFeaturePrayerTitle => 'Lokutan sallah da Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Ingantattun lokuta bisa wurinka, tare da ƙararrawar Adhan ta cikakken allo.';

  @override
  String get aboutFeatureQiblaTitle => 'Alkiblar Qibla';

  @override
  String get aboutFeatureQiblaBody => 'Kamfas mai nuna Ka\'aba duk inda kake.';

  @override
  String get aboutFeatureQuranTitle => 'Karanta Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Dukkan surori 114, tare da alamomi don ci gaba daga inda ka tsaya.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih na dijital';

  @override
  String get aboutFeatureTasbihBody => 'Ƙidaya zikirinka da taɓawa ɗaya.';

  @override
  String get aboutFeatureNamesTitle => 'Sunaye 99 da kalandar Musulunci';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, kwanakin Hijri da bukukuwan Musulunci.';

  @override
  String get aboutFeatureReminderTitle =>
      'Tunatarwa ta yau da kullum da jerin kwanaki';

  @override
  String get aboutFeatureReminderBody =>
      'Hadisi kowace rana da jerin kwanaki da ke taimaka maka ka dage.';

  @override
  String get prayerTracker => 'Mai bibiyar sallah';

  @override
  String get prayerTrackerSubtitle => 'Yi alama da sallolin da aka yi';

  @override
  String prayedToday(int count) {
    return 'An yi sallah $count/5 yau';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Yi alamar an yi $prayer';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'Lokacin $prayer bai yi ba tukuna';
  }

  @override
  String get tapTimelineToMark => 'Taɓa lokacin sallah don yi masa alama';

  @override
  String prayedHasanat(String prayer) {
    return 'An yi alamar an yi $prayer (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeri na kwana $count',
      one: 'Jeri na kwana 1',
      zero: 'Babu jeri tukuna',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Kammalawa';

  @override
  String get totalPrayersLogged => 'Sallolin da aka rubuta';

  @override
  String get todayPrayers => 'Yau';

  @override
  String get fullDayStreakHint =>
      'Jeri yana ƙirga kwanakin da aka yi alamar dukkan sallolin biyar.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Mai da hankali sosai kan ibadarka, ba tare da talla ba.';

  @override
  String get paywallChoosePlan => 'Zaɓi shirinka';

  @override
  String paywallContinue(String price) {
    return 'Ci gaba · $price';
  }

  @override
  String get paywallOneTimeNote =>
      'Biyan kuɗi sau ɗaya. Ba biyan kuɗi na lokaci-lokaci ba ne.';

  @override
  String get paywallBenefitNoAds => 'Babu talla a kowane allo';

  @override
  String get paywallBenefitFocus =>
      'Karanta Quran ka yi sallah ba tare da katsewa ba';

  @override
  String get paywallBenefitLifetime => 'Ka biya sau ɗaya, ka mallaka har abada';

  @override
  String get paywallBenefitSupport => 'Goyi bayan sabuntawar Quran Pro na gaba';

  @override
  String get paywallLifetime => 'Na rayuwa';

  @override
  String get periodModeTitle => 'Yanayin haila';

  @override
  String get periodModeOff =>
      'Dakatar da bibiya a ranakun da ba ka yin sallah. Ana kiyaye jerinka.';

  @override
  String periodModeOn(String date) {
    return 'A kunne tun $date. Waɗannan kwanaki ba sa yanke jerinka.';
  }

  @override
  String get periodExcusedDay => 'Uzuri';

  @override
  String get periodLongPressHint =>
      'Danna ka riƙe kwanan wata don yi masa alama a matsayin ranar uzuri.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Yau Juma\'a ce: shirya don Jumu\'ah ka karanta Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Tunatarwar Juma\'a';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah da Surah Al-Kahf, Juma\'a 10:00';

  @override
  String get azkarMorning => 'Azkar na safe';

  @override
  String get azkarEvening => 'Azkar na yamma';

  @override
  String get azkarMorningReminderBody => 'Fara ranarka da ambaton safe.';

  @override
  String get azkarEveningReminderBody => 'Lokacin ambaton yamma ne.';

  @override
  String get azkarReminderSetting => 'Tunatarwar Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Safe 7:00 da yamma 17:00';

  @override
  String get islamicRemindersChannel => 'Tunatarwar Musulunci';

  @override
  String get addHomeWidget => 'Ƙara widget a allon gida';

  @override
  String get addHomeWidgetSubtitle =>
      'Sallah ta gaba da ƙirgen lokaci a kallo ɗaya';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcher ɗinka ba zai iya ƙara widget daga manhajar ba. Danna ka riƙe allon gida, buɗe Widgets ka zaɓi Quran Pro.';

  @override
  String get countdownNotification => 'Ƙirgen lokaci a sanarwa';

  @override
  String get countdownNotificationSubtitle =>
      'Ajiye sallah ta gaba da lokacin da ya rage a mashayar sanarwa';

  @override
  String get azkarTitle => 'Du\'o\'i da Azkar';

  @override
  String get azkarSubtitle => 'Ambaton yau da kullum daga Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return 'Azkar $count';
  }

  @override
  String azkarRepeat(int count) {
    return 'Maimaita $count×';
  }

  @override
  String get azkarTapToCount => 'Taɓa katin don ƙirgawa';

  @override
  String get azkarDone => 'An gama';

  @override
  String get azkarAllDone => 'An gama komai. Allah ya karɓa daga gare ka.';

  @override
  String get azkarReset => 'Fara daga farko';

  @override
  String azkarSource(String source) {
    return 'Madogara: $source';
  }

  @override
  String get azkarCatMorning => 'Safe';

  @override
  String get azkarCatEvening => 'Yamma';

  @override
  String get azkarCatAfterPrayer => 'Bayan sallah';

  @override
  String get azkarCatSleep => 'Kafin barci';

  @override
  String get azkarCatWaking => 'Lokacin farkawa';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Masallaci';

  @override
  String get azkarCatHome => 'Fita da shiga gida';

  @override
  String get azkarCatFood => 'Cin abinci';

  @override
  String get azkarCatTravel => 'Tafiya';

  @override
  String get azkarCatDistress => 'Damuwa da wahala';

  @override
  String get azkarCatForgiveness => 'Neman gafara';

  @override
  String get azkarCatPraise => 'Tsarkake Allah';

  @override
  String get widgetPromptTitle => 'Lokutan sallah a allon gidanka';

  @override
  String get widgetPromptBody =>
      'Ga sallah ta gaba da ƙirgen lokaci kai tsaye ba tare da buɗe manhajar ba.';

  @override
  String get widgetPromptAdd => 'Ƙara widget';

  @override
  String get widgetPromptLater => 'Wataƙila daga baya';

  @override
  String get khatmTitle => 'Mai tsara Khatm';

  @override
  String get khatmSubtitle => 'Kammala Quran gaba ɗaya a kan lokaci';

  @override
  String get khatmChoosePlan => 'Kammala Quran cikin';

  @override
  String khatmDays(int days) {
    return 'kwana $days';
  }

  @override
  String get khatmStart => 'Fara shirin';

  @override
  String get khatmToday => 'Karatun yau';

  @override
  String khatmPages(int from, int to) {
    return 'Shafuka $from – $to';
  }

  @override
  String get khatmMarkDone => 'Na karanta rabon yau';

  @override
  String get khatmTodayDone => 'An kammala rabon yau';

  @override
  String khatmProgress(int page) {
    return 'Shafi $page / 604';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Sauran kwana $days';
  }

  @override
  String get khatmCurrentPage => 'Shafukan da aka karanta';

  @override
  String get khatmFinished => 'Ka kammala Quran! Allah ya karɓa.';

  @override
  String get khatmStartAgain => 'Fara sabon Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Khatm da aka kammala: $count';
  }

  @override
  String get khatmChangePlan => 'Canja shiri';

  @override
  String get qadaTitle => 'Sallolin Qada';

  @override
  String get qadaSubtitle => 'Bibiyi sallolin da suka wuce don rama su';

  @override
  String qadaOwedTotal(int count) {
    return 'Sallah $count da za a rama';
  }

  @override
  String qadaMadeUp(int count) {
    return 'An rama $count';
  }

  @override
  String get qadaMakeUp => 'An rama ɗaya';

  @override
  String get qadaEstimate => 'Ƙara kwanakin da suka wuce';

  @override
  String get qadaEstimateHint =>
      'Yana ƙara ɗaya na kowace sallah a kowace rana';

  @override
  String get qadaDaysField => 'Kwanaki';

  @override
  String get qadaAdd => 'Ƙara';

  @override
  String khatmPerDay(int pages) {
    return 'Kusan shafuka $pages a rana';
  }

  @override
  String get zakatTitle => 'Na\'urar lissafin Zakat';

  @override
  String get zakatSubtitle => '2.5% na ajiya da ya wuce nisab';

  @override
  String get zakatAssets => 'Abin da kake da shi';

  @override
  String get zakatCash => 'Kuɗi da ma\'aunin banki';

  @override
  String get zakatGoldGrams => 'Zinariya (gram)';

  @override
  String get zakatSilverGrams => 'Azurfa (gram)';

  @override
  String get zakatInvestments => 'Zuba jari da kayan ciniki';

  @override
  String get zakatReceivables => 'Kuɗin da ake bin ka';

  @override
  String get zakatDebts => 'Basussukan da suka kamata a biya yanzu';

  @override
  String get zakatPrices => 'Farashin yau (a kowane gram)';

  @override
  String get zakatGoldPrice => 'Farashin zinariya';

  @override
  String get zakatSilverPrice => 'Farashin azurfa';

  @override
  String get zakatNisabBasis => 'Nisab bisa';

  @override
  String get zakatGoldNisab => 'Zinariya (85 g)';

  @override
  String get zakatSilverNisab => 'Azurfa (595 g)';

  @override
  String get zakatNetWealth => 'Dukiyar da Zakat ya hau kanta';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat da ya wajaba';

  @override
  String get zakatBelowNisab => 'Ƙasa da nisab: babu Zakat da ya wajaba.';

  @override
  String get zakatNeedPrice =>
      'Shigar da farashin zinariya ko azurfa don lissafa nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat yana wajaba a kan dukiyar da aka riƙe tsawon cikakkiyar shekarar wata. Don lamura na musamman, tambayi malami.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar da azumin ka';

  @override
  String ramadanDaysUntil(int days) {
    return 'Sauran kwana $days zuwa Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Rana ta $day ta Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor ya ƙare';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Zuwa Iftar';

  @override
  String get ramadanUntilSuhoor => 'Zuwa ƙarshen Suhoor';

  @override
  String get ramadanFastLog => 'Azumina';

  @override
  String ramadanFastCount(int count, int total) {
    return 'An yi azumin kwana $count / $total';
  }

  @override
  String get ramadanFastHint => 'Taɓa rana don yi mata alamar an yi azumi.';

  @override
  String get ramadanSuhoorReminder => 'Tunatarwar Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Minti 45 kafin Fajr, a lokacin Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Lokacin Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr yana $time. Ci ka sha kafin lokacin.';
  }

  @override
  String get ramadanNeedLocation =>
      'Ana buƙatar lokutan sallah don Suhoor da Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua a Iftar';

  @override
  String get azkarCatIftar => 'Buɗe baki';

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
  String get verseOfTheDay => 'Ayah ta yau';

  @override
  String get shortcutsNow => 'A yanzu';

  @override
  String get shortcutKhatmToday => 'Karatun Quran na yau';

  @override
  String get shortcutStartKhatm => 'Tsara Khatm';

  @override
  String get hifzTitle => 'Haddace';

  @override
  String get hifzSubtitle => 'Maimaita ayoyi har sai sun zauna a zuciya';

  @override
  String hifzRange(int from, int to) {
    return 'Ayoyi $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Maimaita kowace ayah';

  @override
  String get hifzRounds => 'Maimaita dukkan jerin';

  @override
  String get hifzEndless => 'Har sai na tsaya';

  @override
  String get hifzHideText => 'Ɓoye rubutun Larabci';

  @override
  String get hifzHideTextHint => 'Taɓa ayah don gwada kanka';

  @override
  String get hifzStart => 'Fara haddacewa';

  @override
  String get hifzStop => 'Tsaya';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · zagaye $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Jagorar Wudu da Salah';

  @override
  String get guideSubtitle => 'Mataki-mataki';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Yana bin al\'adar Ahlus-Sunna ta gama-gari. Wasu bayanai sun bambanta tsakanin mazhabobi; bi abin da aka koya maka.';

  @override
  String guideStep(int n) {
    return 'Mataki na $n';
  }

  @override
  String get wudu1T => 'Niyya da Bismillah';

  @override
  String get wudu1B =>
      'Yi niyyar yin wudu a zuciyarka, sannan ka ce Bismillah.';

  @override
  String get wudu2T => 'Wanke hannaye';

  @override
  String get wudu2B =>
      'Wanke hannaye biyu har zuwa wuyan hannu sau uku, har ma tsakanin yatsu.';

  @override
  String get wudu3T => 'Kurkura baki';

  @override
  String get wudu3B => 'Ɗauki ruwa a baki, juya shi ka tofar, sau uku.';

  @override
  String get wudu4T => 'Shaƙa ruwa a hanci';

  @override
  String get wudu4B =>
      'Shaƙi ruwa a hanci da hannun dama ka fesar da shi da na hagu, sau uku.';

  @override
  String get wudu5T => 'Wanke fuska';

  @override
  String get wudu5B =>
      'Wanke dukan fuska, daga gaban kai zuwa haƙora kuma daga kunne zuwa kunne, sau uku.';

  @override
  String get wudu6T => 'Wanke gaɓoɓin hannaye';

  @override
  String get wudu6B =>
      'Wanke hannun dama daga yatsu har zuwa gwiwar hannu sau uku, sannan na hagu.';

  @override
  String get wudu7T => 'Shafa kai';

  @override
  String get wudu7B =>
      'Da hannaye masu danshi, shafa kai daga gaba zuwa baya sannan ka dawo, sau ɗaya.';

  @override
  String get wudu8T => 'Shafa kunnuwa';

  @override
  String get wudu8B =>
      'Shafa cikin kunnuwa da yatsun manuniya, bayansu kuma da babban yatsa, sau ɗaya.';

  @override
  String get wudu9T => 'Wanke ƙafafu';

  @override
  String get wudu9B =>
      'Wanke ƙafar dama har zuwa idon sawu sau uku, har ma tsakanin yatsun ƙafa, sannan ta hagu.';

  @override
  String get wudu10T => 'Dua bayan wudu';

  @override
  String get wudu10B => 'Ka yi shaida ka roƙi Allah ya tsarkake ka.';

  @override
  String get salah1T => 'Fuskantar Qibla';

  @override
  String get salah1B =>
      'Tsaya kana fuskantar Qibla da wudu ka yi niyyar sallah a zuciyarka.';

  @override
  String get salah2T => 'Kabbarar harama';

  @override
  String get salah2B => 'Ɗaga hannuwanka ka ce Allahu Akbar don farawa.';

  @override
  String get salah3T => 'Tsayuwa da karatu';

  @override
  String get salah3B =>
      'Sanya hannun dama a kan hagu. Karanta Surah Al-Fatiha, sannan wata surah ko wasu ayoyi.';

  @override
  String get salah4T => 'Ruku\'u';

  @override
  String get salah4B =>
      'Ka ce Allahu Akbar ka sunkuya bayanka a miƙe da hannuwa a kan gwiwoyi.';

  @override
  String get salah5T => 'Tashi daga ruku\'u';

  @override
  String get salah5B =>
      'Ka tashi tsaye kana faɗin jimla ta farko, sannan ta biyu idan ka miƙe.';

  @override
  String get salah6T => 'Sujada';

  @override
  String get salah6B =>
      'Ka ce Allahu Akbar ka yi sujada a goshi da hanci, tafukan hannu biyu, gwiwoyi biyu da yatsun ƙafa.';

  @override
  String get salah7T => 'Zama tsakanin sujadu';

  @override
  String get salah7B =>
      'Ka ce Allahu Akbar, ka zauna ɗan lokaci, sannan ka yi sujada ta biyu haka. Wannan ya kammala raka\'a ɗaya.';

  @override
  String get salah8T => 'Tahiya';

  @override
  String get salah8B =>
      'Bayan kowace raka\'a ta biyu, zauna ka karanta tahiya.';

  @override
  String get salah9T => 'Salati ga Annabi';

  @override
  String get salah9B => 'A zaman ƙarshe, bayan tahiya, yi salati ga Annabi ﷺ.';

  @override
  String get salah10T => 'Sallama ta ƙarshe';

  @override
  String get salah10B =>
      'Juya fuskarka dama sannan hagu, kana cewa As-salamu alaykum wa rahmatullah kowane lokaci.';

  @override
  String get salahRakahs =>
      'Raka\'o\'in farilla: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return 'An yi sallar $prayer';
  }

  @override
  String get prayerDoneAccept => 'Allah ya karɓi sallarka';

  @override
  String prayerDoneToday(int count) {
    return 'Yau: sallolin $count/5';
  }

  @override
  String get prayerDoneAllFive => 'An kammala dukkan sallolin guda biyar yau!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Ci gaba';

  @override
  String get prayerDoneDouble => 'x2 · Kalli talla';

  @override
  String get prayerDoneDoubled => 'An ninka!';

  @override
  String get alarmStop => 'TSAYA';

  @override
  String get alarmSwipeHint => 'Zazzage sama ko ƙasa don tsayawa';

  @override
  String get alarmOpenApp => 'Buɗe manhaja';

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
  String get splashAdsNotice => 'Wannan aikin yana iya ƙunsar tallace-tallace';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Bayan $fajr da bayan $asr';
  }

  @override
  String get azkarDoneToday => 'An gama yau';

  @override
  String get skinsTitle => 'Fatun fata';

  @override
  String get skinsSettingsSubtitle => 'Fatun fata na manhaja da dutsen tasbihi';

  @override
  String get skinsTabApp => 'Fatar manhaja';

  @override
  String get skinsTabBeads => 'Dutsen tasbihi';

  @override
  String get skinEmerald => 'Zumurudu';

  @override
  String get skinEmeraldDesc => 'Zumurudu mai zurfi da zinariya mai laushi';

  @override
  String get skinDesert => 'Magariba ta Hamada';

  @override
  String get skinDesertDesc => 'Yashi mai dumi, hasken amber, tsaunukan yashi';

  @override
  String get skinMedina => 'Daren Madina';

  @override
  String get skinMedinaDesc =>
      'Indigo na tsakar dare, jinjirin wata da taurari';

  @override
  String get skinAndalus => 'Yakutu na Andalus';

  @override
  String get skinAndalusDesc =>
      'Burgundy da zinariya mai ruwan hoda a ƙarƙashin baka';

  @override
  String get skinIsfahan => 'Tayal ɗin Isfahan';

  @override
  String get skinIsfahanDesc =>
      'Tayal mai launin turquoise da taurari masu kusurwa takwas';

  @override
  String get skinAmethyst => 'Amethyst';

  @override
  String get skinAmethystDesc => 'Daren shunayya da da\'ira masu haɗe';

  @override
  String get skinOnyxGold => 'Onyx da Zinariya';

  @override
  String get skinOnyxGoldDesc =>
      'Baƙi sidik, raga da firam na zinariya tsantsa';

  @override
  String get skinRamadan => 'Daren Ramadan';

  @override
  String get skinRamadanDesc =>
      'Shuɗi na sarauta, fitilun zinariya, kubba da jinjirin wata';

  @override
  String get beadWood => 'Agarwood';

  @override
  String get beadJade => 'Jade kore';

  @override
  String get beadOnyx => 'Onyx baƙi';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Carnelian ja';

  @override
  String get beadPearl => 'Lu\'u-lu\'u';

  @override
  String get beadAmethyst => 'Amethyst';

  @override
  String get beadTurquoise => 'Turquoise';

  @override
  String get beadTigersEye => 'Idon damisa';

  @override
  String get beadGolden => 'Filigree na zinariya';

  @override
  String get skinInUse => 'Ana amfani';

  @override
  String get skinApply => 'Yi amfani';

  @override
  String get skinFree => 'Kyauta';

  @override
  String get skinLocked => 'A kulle';

  @override
  String skinUnlockHasanat(String count) {
    return 'Kai $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Kai $count zikiri';
  }

  @override
  String get skinWatchAd => 'Kalli talla: gwada na kwana 3';

  @override
  String get skinPremiumOnly => 'Premium kawai';

  @override
  String get skinGetPremium => 'Buɗe har abada da Premium';

  @override
  String get skinAdNotReady =>
      'Talla ba ta shirya ba tukuna. Da fatan a sake gwadawa nan da ɗan lokaci.';

  @override
  String skinUnlockedToast(String name) {
    return 'An buɗe $name!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat ɗinka: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Zikirinka: $count';
  }

  @override
  String get skinChooseBeads => 'Zaɓi dutsen tasbihi';

  @override
  String skinTrialLeft(String time) {
    return 'Gwaji · saura $time';
  }

  @override
  String skinTrialToast(String name) {
    return 'An buɗe $name na kwana 3';
  }

  @override
  String get skinRamadanFreeHint => 'Kyauta kowane Ramadan';

  @override
  String get skinsTabFrames => 'Firam';

  @override
  String get frameHint => 'Firam a kewayen taken sura. Duka kyauta.';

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
  String get frameNone => 'Babu firam';

  @override
  String get frameCartouche => 'Kartush';

  @override
  String get frameClassic => 'Zinariya ta gargajiya';

  @override
  String get frameMihrab => 'Baka na mihrabi';

  @override
  String get frameOttoman => 'Ottoman';

  @override
  String get frameStar => 'Ƙarshen tauraro';

  @override
  String get frameVine => 'Zanen inabi';

  @override
  String get frameBeads => 'Iyakar lu\'u-lu\'u';

  @override
  String get frameRoyal => 'Rawanin sarauta';

  @override
  String get notificationPermissionNeeded =>
      'Ba da izinin sanarwa a Saituna don samun wannan tunatarwa.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Sabbin jigogi da duwatsun carbi: gwada su duka kyauta na kwanaki 7. Saura $time';
  }

  @override
  String get newBadge => 'SABO';

  @override
  String get iapSuccessTitle => 'An kammala siyayya';

  @override
  String iapSuccessBody(String product) {
    return '$product naka ne yanzu. Na gode da goyon bayan manhajar!';
  }

  @override
  String get iapRestoredTitle => 'An dawo da siyayya';

  @override
  String iapRestoredBody(String product) {
    return '$product yana aiki kuma a wannan na\'ura.';
  }

  @override
  String get iapFailedTitle => 'Siyayyar ba ta samu ba';

  @override
  String get iapFailedBody =>
      'Ba a caje ka ba. Duba haɗinka da hanyar biyan kuɗi, sannan ka sake gwadawa.';

  @override
  String get iapUnlockSkins => 'An buɗe duk jigogi da dutsen tasbihi';

  @override
  String get iapChooseTheme => 'Zaɓi jigo';

  @override
  String get hifzGuide =>
      'Danna nan don haddacewa: maimaita ayoyi kuma ɓoye rubutun don gwada kanka';

  @override
  String get gotIt => 'Na gane';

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
  String get alarmVibrateOnly => 'Girgiza kawai don wannan sallar';

  @override
  String get prayerAlertQuestion => 'Yaya lokutan sallah za su sanar da kai?';

  @override
  String get prayerAlertAdhan => 'Kiran Sallah';

  @override
  String get prayerAlertChangeLater =>
      'Za ka iya canza wannan ga kowace sallah a shafin farko.';

  @override
  String get inviteFriends => 'Gayyaci abokai';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Sami maki $points kowace rana da ka gayyata';
  }

  @override
  String get inviteSheetTitle => 'Gayyaci abokai, sami maki';

  @override
  String get inviteRewardYou => 'Kai, sau ɗaya a rana';

  @override
  String get inviteRewardFriend => 'Abokinka, idan ya saukar da ita';

  @override
  String get inviteDoneToday => 'An karɓa yau, dawo gobe';

  @override
  String get inviteSheetBody =>
      'Raba Quran Pro domin abokanka kada su rasa wata sallah. Maki na buɗe jigogi da ƙwayoyin Tasbihi.';

  @override
  String get inviteShareButton => 'Raba hanyar gayyata';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Ina amfani da Quran Pro don lokutan sallah tare da azan, Alƙibla da Alƙur\'ani. Saukar da ita ta hanyar link ɗina ka sami maki $points kyauta: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Kyautar maraba daga abokinka';

  @override
  String get pointsTaskInvite => 'Gayyaci aboki';

  @override
  String get appNewsSetting => 'Labaran manhaja';

  @override
  String get appNewsSettingSubtitle =>
      'Sabuntawar manhaja da tunatarwa lokaci-lokaci';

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
