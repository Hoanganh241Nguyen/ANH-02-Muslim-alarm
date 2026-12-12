// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kurdish (`ku`).
class AppLocalizationsKu extends AppLocalizations {
  AppLocalizationsKu([String locale = 'ku']) : super(locale);

  @override
  String get week => 'Hefte';

  @override
  String get month => 'Meh';

  @override
  String get lifetime => 'Hemû dem';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ji karê xwe bêhnekê bide û ji bo Allah wextekî veqetîne.';

  @override
  String get prayerAlarmDefaultName => 'Nimêj';

  @override
  String productUnavailable(Object id) {
    return 'Berhema $id ji bo kirînê tune ye.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Kirîna $productId bi serkeftî pêk hat!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Kirîna $productId hate vegerandin!';
  }

  @override
  String daysCount(Object count) {
    return '$count roj';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'YA BÊ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Dûrahiya Mekkeyê: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Piştî $minutes deqîqeyan bi bîr bîne';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Wextê nimêja $prayerName e';
  }

  @override
  String roundValue(Object round) {
    return 'Dor: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language hat hilbijartin';
  }

  @override
  String juzNumber(Object juz) {
    return 'Cuz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Rûpel $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Ayet $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ayet';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Hejmara ayetê: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current ji $total ayetan';
  }

  @override
  String get selectSurah => 'Sûreyê hilbijêre';

  @override
  String get meccan => 'MEKKÎ';

  @override
  String get medinan => 'MEDÎNÎ';

  @override
  String levelNumber(Object level) {
    return 'AST $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sûreya El-Beqere 2:238)';

  @override
  String get text1juz => '1 cuz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 rûpel';

  @override
  String get text100dhikr => '100 zikir';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 rûpel';

  @override
  String get text28cclearsky => '28°C - Ezmanê Sayî';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 rûpel';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Derbarê';

  @override
  String get aboutQuranPro => 'Derbarê Quran Pro';

  @override
  String get activity => 'Çalakî';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reklam tê barkirin. Ji kerema xwe piştî demekê dîsa biceribîne.';

  @override
  String get addCustomDhikr => 'Zikrê taybet zêde bike';

  @override
  String get addCustomDhikr2 => 'Zikrê Taybet Zêde Bike';

  @override
  String get addDhikr => 'Zikir Zêde Bike';

  @override
  String get adjustPosition => 'POZÎSYONÊ SAZ BIKE';

  @override
  String get afternoon => 'PIŞTÎ NÎVRO';

  @override
  String get alMasjidAlHaram => 'El-Mescîdul-Heram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'BER BI QIBLEYÊ VE';

  @override
  String get allPraiseIsDueToAllah => 'Hemû pesin ji bo Allah in';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Hemû taybetmendiyên premium bi bihayekî erzantir';

  @override
  String get allInOneQuranApp => 'Hemû tişt di yek sepana Qur\'anê de';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah ji min re bes e; ji bilî Wî tu îlah tune ye';

  @override
  String get allahIsTheGreatest => 'Allah ji her tiştî mezintir e';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Destûra cih bide an jî pêl «Dîsa biceribîne» bike da ku bernameya alternatîf were bikaranîn.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Ji bo wergirtina wextên nimêjê û bîrxistinên rojane destûrê bide agahdariyan.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Destûrê bide sepanê ku di paşperdeyê de bixebite';

  @override
  String get app => 'Sepan';

  @override
  String get arabic => 'Erebî';

  @override
  String get asr => 'Esir';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Nav.';

  @override
  String get ayah => 'Ayet';

  @override
  String get batteryOptimization => 'Optîmîzekirina Bataryayê';

  @override
  String get beautifulWidgets => 'Widgetên xweşik';

  @override
  String get bestValue => 'TEKLÎFA HERÎ BAŞ';

  @override
  String get blackOnyx => 'Onîksa Reş';

  @override
  String get bookmarks => 'Rûpelnîşan';

  @override
  String get brightIvoryInterface => 'Navrûya ronî ya fîldînî';

  @override
  String get calculatingDistance => 'Dûrahî tê hesibandin...';

  @override
  String get calibrateYourDirection => 'Arasteya xwe eyar bike';

  @override
  String get cancel => 'Betal bike';

  @override
  String get change => 'Biguhere';

  @override
  String get changeTasbihMode => 'Moda tizbiyê bê guhertin?';

  @override
  String get chooseDhikr => 'Zikir hilbijêre';

  @override
  String get chooseDisplayLanguage => 'Zimanê nîşandanê hilbijêre';

  @override
  String get chooseTheme => 'Temayê Hilbijêre';

  @override
  String get chooseYourPreferredLanguage => 'Zimanê xwe yê bijarte hilbijêre';

  @override
  String get clickOrSwipeToCount => 'Ji bo jimartinê bitikîne an bişemitîne';

  @override
  String get close => 'Bigire';

  @override
  String get closeCustomGoal => 'Armanca taybet bigire';

  @override
  String get completeAtLeast33Dhikr => 'Herî kêm 33 zikir temam bike';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Dilê xwe bi Qur\'ana pîroz ve girê bide.';

  @override
  String get continueReading => 'Xwendinê Bidomîne';

  @override
  String get countsPerRound => 'Jimar di her dorê de';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Berhevoka xwe bi kevirên ruhanî yên bi destên hosta hatine çêkirin xemilîne.';

  @override
  String get current => 'YA NIHA';

  @override
  String get current2 => 'Ya niha';

  @override
  String get currentLocationToMecca => 'Ji cihê niha heta Mekkeyê';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Pêşketina niha ji bo moda nû wê sifir bibe.';

  @override
  String get currentStreak => 'Rêzeya Niha';

  @override
  String get custom => 'Taybet';

  @override
  String get customDhikr => 'Zikrê taybet';

  @override
  String get customGoal => 'Armanca Taybet';

  @override
  String get customPrayerSounds => 'Dengên Nimêjê yên Taybet';

  @override
  String get dailyGoal => 'Armanca Rojane';

  @override
  String get dailyQuests => 'Erkên Rojane';

  @override
  String get dailyQuranReminder => 'Bîrxistina rojane ya Qur\'anê';

  @override
  String get dailyReminders => 'Bîrxistinên Rojane';

  @override
  String get dailyTasbih => 'Tizbiya Rojane';

  @override
  String get dark => 'Tarî';

  @override
  String get dawn => 'BERBANG';

  @override
  String get debug => 'Rastkirina çewtiyan';

  @override
  String get dhikr => 'Zikir';

  @override
  String get dhikrActivity => 'Çalakiya zikir';

  @override
  String get dhuAlHijjah => 'Zilhicce';

  @override
  String get dhuAlQadah => 'Zilqade';

  @override
  String get dhuhr => 'Nîvro';

  @override
  String get direction => 'ARASTE';

  @override
  String get disableBatteryOptimization =>
      'Optîmîzekirina Bataryayê Neçalak Bike';

  @override
  String get disableOptimization => 'OPTÎMÎZEKIRINÊ NEÇALAK BIKE';

  @override
  String get distance => 'DÛRAHÎ';

  @override
  String get e => 'Rh';

  @override
  String get eGHasbunallah => 'wek HasbunAllah';

  @override
  String get east => 'Rojhilat';

  @override
  String get enableAutoStart => 'Xwe-destpêkirinê Çalak Bike';

  @override
  String get enableNotifications => 'Agahdariyan Çalak Bike';

  @override
  String get notificationsEnabled => 'Agahdarî çalak in';

  @override
  String get enableReminders => 'Bîrxistinan Çalak Bike';

  @override
  String get english => 'Îngilîzî';

  @override
  String get enterYourName => 'Navê xwe binivîse';

  @override
  String get equipped => 'TÊ BIKARANÎN';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Ji bo ezmûneke Qur\'anê ya çêtir her tişt.';

  @override
  String get fajr => 'Beyanî';

  @override
  String get feedback => 'Bertek';

  @override
  String get first => 'Yekem';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Ji bo encamên herî rast, telefona xwe rast bigire û ji tiştên magnetîk dûr bixe.';

  @override
  String get free => 'Belaş';

  @override
  String get fullBundle => 'Pakêta Tevahî';

  @override
  String get getAnAdFreeExperienceForever => 'Her û her bê reklam bikar bîne';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Bila bê bîra te ku bixwînî û berdewam bî.';

  @override
  String get getStarted => 'Dest pê bike';

  @override
  String get gloryAndPraiseBeToAllah => 'Pakî û pesin ji bo Allah in';

  @override
  String get gloryBeToAllah => 'Pakî ji bo Allah e';

  @override
  String get gloryBeToAllahTheMagnificent => 'Pakî ji bo Allahê Mezin e';

  @override
  String get goToHome => 'Here Destpêkê';

  @override
  String get goldenEngraved => 'Zêrê Neqişandî';

  @override
  String get greenJade => 'Yeşma Kesk';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Viyetnam';

  @override
  String get haptic => 'Lerz';

  @override
  String get hasanatHub => 'Navenda Hesenatê';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Destpêk';

  @override
  String get howYourDataIsHandled => 'Daneyên te çawa tên birêvebirin';

  @override
  String get iSeekForgivenessFromAllah => 'Ez ji Allah lêborînê dixwazim';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Ez ji şeytanê ricîm xwe davêjim ber Allah';

  @override
  String get immediateAlerts => 'Hişyariyên tavilê';

  @override
  String get inTheNameOfAllah => 'Bi navê Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Bi rastî em ên Allah in û em ê vegerin cem Wî';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Îşa';

  @override
  String get jumadaAlAwwal => 'Cemaziyelewwel';

  @override
  String get jumadaAlThani => 'Cemaziyelahir';

  @override
  String get juz => 'CUZ';

  @override
  String get juz2 => 'Cuz';

  @override
  String get keepAdhanAlarmsReliable => 'Hişyariyên bangê pêbawer bihêle';

  @override
  String get keepItUpYouReDoingGreat => 'Wisa bidomîne! Tu gelek baş dikî.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Bila bangên nimêjê dema sepan girtî be jî pêbawer bimînin.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Ziman';

  @override
  String get lapisLazuli => 'Lacîwerd';

  @override
  String get last7Days => '7 Rojên Dawî';

  @override
  String get later => 'PAŞÊ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Werin em rêwîtiya te ya xweş bi Qur\'anê re dest pê bikin.';

  @override
  String get letSPersonalizeYourExperience =>
      'Werin em ezmûna te\ntaybet bikin';

  @override
  String get light => 'Ronî';

  @override
  String get lightMode => 'Moda Ronî';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Îro ayetekê guhdarî bike an bixwîne';

  @override
  String get locating => 'Cih tê dîtin...';

  @override
  String get location => 'Cih';

  @override
  String get locationPermissionsAreDenied => 'Destûrên cih hatine red kirin';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Destûrên cih bi awayekî mayînde hatine red kirin.';

  @override
  String get locationServicesAreDisabled => 'Servîsên cih neçalak in.';

  @override
  String get longestStreak => 'Rêzeya Herî Dirêj';

  @override
  String get maghrib => 'Mexrib';

  @override
  String get maybeLater => 'Belkî paşê';

  @override
  String get meccaSaudiArabia => 'Mekke, Erebistana Siûdî';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Ya Rebbê min, bibexşîne û rehmê bike';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Ya Rebbê min, ez hewceyê her xêra ku Tu dişînî me';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Ya Rebbê min, zanîna min zêde bike';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Ya Rebbê min, hêsan bike û zehmet neke';

  @override
  String get n => 'Bk';

  @override
  String get nameOptional => 'Nav (ne mecbûrî)';

  @override
  String get next => 'Pêş';

  @override
  String get nextDhikr => 'Zikrê bê';

  @override
  String get nextPrayer => 'NIMÊJA BÊ';

  @override
  String get night => 'ŞEV';

  @override
  String get nightEmeraldInterface => 'Navrûya şevê ya zimrûdî';

  @override
  String get noBookmarksYet => 'Hêj rûpelnîşan tune ne';

  @override
  String get noon => 'NÎVRO';

  @override
  String get north => 'Bakur';

  @override
  String get northeast => 'Bakurê Rojhilat';

  @override
  String get northwest => 'Bakurê Rojava';

  @override
  String get notificationsAlarm => 'Agahdarî û Hişyarî';

  @override
  String get notificationsForPrayerTimes => 'Agahdarî ji bo wextên nimêjê';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Ya Allah, salawatê li Muhammed bişîne';

  @override
  String get oEverLivingOSustainer => 'Ey Zindiyê Herheyî, Ey Xwedanê Hebûnê';

  @override
  String get openAutoStart => 'XWE-DESTPÊKIRINÊ VEKE';

  @override
  String get optimizeAdhanPerformance => 'Performansa Bangê Baştir Bike';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Ya Rebbê me, di vê dinyayê de xêrê bide me';

  @override
  String get page => 'RÛPEL';

  @override
  String get pearl => 'Mirwarî';

  @override
  String get personalizeYourAdhanNotifications =>
      'Agahdariyên bangê taybet bike';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Pesin ji bo Allah, Xwedanê hemû cîhanan';

  @override
  String get prayerAlarms => 'Hişyariyên Nimêjê';

  @override
  String get prayerSchedule => 'Bernameya Nimêjê';

  @override
  String get prayerTimeNotifications => 'Agahdariyên wextê nimêjê';

  @override
  String get prayerTimesAreLoading => 'Wextên nimêjê tên barkirin';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Wextên nimêjê, qible, xwendina Qur\'anê û tizbî di yek hevalê rojane de.';

  @override
  String get prayerQuranQibla => 'NIMÊJ • QUR\'AN • QIBLE';

  @override
  String get premiumThemes => 'Temayên Premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Rêwîtiya te ya ruhanî tê amadekirin...';

  @override
  String get previousDhikr => 'Zikrê berê';

  @override
  String get privacyChoices => 'Hilbijartinên nepeniyê';

  @override
  String get privacyPolicy => 'Polîtîkaya Nepenîtiyê';

  @override
  String get qibla => 'Qible';

  @override
  String get qiblaFinder => 'Qiblenîşan';

  @override
  String get qiblaMap => 'Nexşeya Qiblê';

  @override
  String get quran => 'Qur\'an';

  @override
  String get quranPlayback => 'Lêdana Qur\'anê';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro wextên nimêjê, qible, xwendina Qur\'anê û tizbiyê dixe nav yek hevalê rojane yê hêsan.';

  @override
  String get quranProPreferences => 'Vebijarkên Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro vebijarkên destpêkê û pêşketinê li ser vê amûrê bi cih dike. Ji bo baştirkirina aramî û kalîteyê dibe ku analîtîk bê bikaranîn.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro pêşketina te ya tizbiyê li ser vê amûrê bi cih dike. Ji bo baştirkirina aramiya sepanê û kalîteya berhemê dibe ku analîtîk bê bikaranîn.';

  @override
  String get quranRecitation => 'Tîlaweta Qur\'anê';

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
  String get rabiAlAwwal => 'Rebîulewwel';

  @override
  String get rabiAlThani => 'Rebîulahir';

  @override
  String get rateApp => 'Sepanê binirxîne';

  @override
  String get rateQuranPro => 'Quran Pro binirxîne';

  @override
  String get readListen => 'Bixwîne û Guhdarî Bike';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Qur\'anê bi tîlawetên xweş bixwîne.';

  @override
  String get recent => 'Yên dawî';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Ji bo Xiaomi, Oppo, Vivo û Huawei tê pêşniyarkirin';

  @override
  String get redCarnelian => 'Eqîqa Sor';

  @override
  String get remindMeAt => 'Wextê Bîrxistinê';

  @override
  String get removeAds => 'Reklaman Rake';

  @override
  String get requestingLocationPermission => 'Destûra cih tê xwestin...';

  @override
  String get reset => 'Sifir bike';

  @override
  String get retry => 'Dîsa biceribîne';

  @override
  String get returnToCompass => 'Vegere Pusulayê';

  @override
  String get s => 'Bş';

  @override
  String get save => 'Tomar bike';

  @override
  String get saveGoal => 'Armancê Tomar Bike';

  @override
  String get searchSurahNumberArabic => 'Sûre, hejmar, erebî bigere...';

  @override
  String get searchSurah => 'Sûreyê bigere...';

  @override
  String get selectLanguage => 'Ziman Hilbijêre';

  @override
  String get selectTheThemeYouLike => 'Temaya ku tu jê hez dikî hilbijêre';

  @override
  String get selectYourBead => 'Morîka Xwe Hilbijêre';

  @override
  String get shop => 'Dikan';

  @override
  String get shopCustomization => 'Dikan û Taybetkirin';

  @override
  String get sound => 'Deng';

  @override
  String get south => 'Başûr';

  @override
  String get southeast => 'Başûrê Rojhilat';

  @override
  String get southwest => 'Başûrê Rojava';

  @override
  String get specialOccasionsAndMore => 'Rojên taybet û hêj bêtir';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Nirxandina dikanê wê were girêdan dema lîsteya hilberînê amade be.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'ROJAVABÛN';

  @override
  String get supportQuranProOnTheStore => 'Li dikanê piştgiriyê bide Quran Pro';

  @override
  String get surah => 'Sûre';

  @override
  String get tasbih => 'Tizbî';

  @override
  String get tasbihSettings => 'Sazkariyên Tizbiyê';

  @override
  String get tellUsWhatToImprove => 'Ji me re bêje em çi baştir bikin';

  @override
  String get termsOfUse => 'Mercên Bikaranînê';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Spas ji bo bikaranîna Quran Pro. Nirxandina dikanê wê were girêdan dema lîsteya dikanê ya hilberînê amade be.';

  @override
  String get thereIsNoDeityExceptAllah => 'Ji bilî Allah tu îlah tune ye';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Bêyî Allah tu hêz û qewet tune ye';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Ev alîkariya me dike ku em bîrxistinan taybet bikin û pêşketina te bişopînin.';

  @override
  String get tigerSEye => 'Çavê Piling';

  @override
  String get today => 'Îro';

  @override
  String get total => 'Giştî';

  @override
  String get totalHasanat => 'HESENATA GIŞTÎ';

  @override
  String get trackProgress => 'Pêşketinê Bişopîne';

  @override
  String get trackYourReadingAndAchievements =>
      'Xwendin û serkeftinên xwe bişopîne.';

  @override
  String get tryAgain => 'Dîsa Biceribîne';

  @override
  String get undo => 'Vegerîne';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Hemû tema û taybetkirinên sepanê veke';

  @override
  String get usageGuidelines => 'Rênîşanên bikaranînê';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro bi rêzdarî ji bo îbadeta kesane, fêrbûn û adetên rojane yên îslamî bikar bîne.';

  @override
  String get viewAll => 'Hemûyan Bibîne';

  @override
  String get w => 'Rv';

  @override
  String get welcome => 'Bi xêr hatî';

  @override
  String get west => 'Rojava';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Her tişt amade ye!';

  @override
  String get yourProgress => 'Pêşketina Te';

  @override
  String get continueLabel => 'Bidomîne';

  @override
  String get amethyst => 'Ametîst';

  @override
  String get indonesian => 'Îndonezî';

  @override
  String get turkish => 'Tirkî';

  @override
  String get vietnamese => 'Viyetnamî';

  @override
  String get turquoise => 'Firûze';

  @override
  String get wood => 'Dar';

  @override
  String get left => 'maye';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Li ser dîmendera xwe ya sereke îlham bigire.';

  @override
  String get settings => 'Mîheng';

  @override
  String get rounds => 'Dor';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Bîranînên nimêjê û zengila dîmendera tije';

  @override
  String get holyMessage => 'Bîranîna rojane';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Hemû mîhengên sepanê li yek cihî';

  @override
  String get aboutQuranProDescription =>
      'Demên nimêjê, Qible, xwendina Quranê û tesbîh di yek hevalê rojane de.';

  @override
  String get feedbackDescription =>
      'Nêrîna xwe bişîne support@quranpro.app. Pêşniyarên te alîkariya baştirkirina nimêj, Quran, Qible û tesbîhê dikin.';

  @override
  String get stopAudio => 'Dengê rawestîne';

  @override
  String get previousAyah => 'Ayeta berê';

  @override
  String get nextAyah => 'Ayeta piştî';

  @override
  String get reminderRing => 'Deng vekirî';

  @override
  String get reminderVibrate => 'Tenê lerzîn';

  @override
  String get reminderSilent => 'Girtî';

  @override
  String get darkMode => 'Moda tarî';

  @override
  String get unlimited => 'Bêsînor';

  @override
  String get skip => 'Derbas bike';

  @override
  String get productUnavailableFriendly =>
      'Ev tişt niha nayê bidestxistin. Ji kerema xwe paşê dîsa biceribîne.';

  @override
  String get restorePurchases => 'Kirînan vegerîne';

  @override
  String get calibratingCompass =>
      'Kalibrasyon… têlefona xwe bi şêweya 8 bilivîne';

  @override
  String get estimatedLocation => 'Cihê texmînî';

  @override
  String get exploreMore => 'Keşif bike';

  @override
  String get dailyToolkit => 'Amûrên îslamî yên rojane';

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
  String get namesOfAllah => '99 Navên Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Nav an wateyan bigere';

  @override
  String get noNamesFound => 'Nav nehat dîtin';

  @override
  String get islamicCalendar => 'Salnameya Îslamî';

  @override
  String get hijriCalendarSubtitle => 'Dîrokên Hijrî û bûyerên Îslamî';

  @override
  String get upcomingIslamicEvents => 'Bûyerên pêşiya me';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Piştî $count rojan',
      one: 'Sibe',
      zero: 'Îro',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Sersala Îslamî';

  @override
  String get eventAshura => 'Roja Aşûrayê';

  @override
  String get eventMawlid => 'Mewlîda Pêxember';

  @override
  String get eventIsraMiraj => 'Îsra û Mîraç';

  @override
  String get eventMidShaban => 'Nîvê Şabanê';

  @override
  String get eventRamadanStart => 'Destpêka Ramadanê';

  @override
  String get eventLaylatAlQadr => 'Şeva Qedrê';

  @override
  String get eventEidAlFitr => 'Cejna Remezanê';

  @override
  String get eventArafah => 'Roja Erefeyê';

  @override
  String get eventEidAlAdha => 'Cejna Qurbanê';

  @override
  String get hijriDateNote =>
      'Dîrokên Hijrî tên hesibandin (Umm al-Qura) û dibe ku rojekê ji dîtina heyvê ya li derdora te cuda bin.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Yê herî baş ji we ew e ku exlaq û kirdarê wî herî xweş e. (Sahîh Buxarî)';

  @override
  String get holyMessageText2 =>
      'Allah li çûn û malê we nanêre, lê li dilên we û kirinên we dinêre. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Kirinên herî hezkirî li cem Allah yên herî berdewam in, çiqas biçûk bin jî. (Buxarî)';

  @override
  String get holyMessageText4 =>
      'Dilovanî nîşana îmanê ye, û yê dilovan nebe îmana wî tune ye. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Gotineke baş bêje an jî bêdeng bimîne. (Buxarî)';

  @override
  String get aboutTagline =>
      'Hevalê te yê rojane ji bo nimêj, Quran û bîranîna Allah.';

  @override
  String get aboutFeaturesTitle => 'Çi tê de heye';

  @override
  String get aboutFeaturePrayerTitle => 'Demên nimêjê û Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Demên rast ji bo cihê te, bi zengilên Adhanê yên dîmendera tije.';

  @override
  String get aboutFeatureQiblaTitle => 'Alîyê Qiblê';

  @override
  String get aboutFeatureQiblaBody =>
      'Pusûleyek ku li ku derê bî li Kebeyê dinêre.';

  @override
  String get aboutFeatureQuranTitle => 'Quranê bixwîne';

  @override
  String get aboutFeatureQuranBody =>
      'Hemû 114 sûre, bi nîşanekan ku ji cihê ku te lê hiştiye berdewam bikî.';

  @override
  String get aboutFeatureTasbihTitle => 'Tesbîha dîjîtal';

  @override
  String get aboutFeatureTasbihBody => 'Zikrê xwe bi yek tikandinê bijmêre.';

  @override
  String get aboutFeatureNamesTitle => '99 Nav û salnameya Îslamî';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, dîrokên Hijrî û cejnên Îslamî.';

  @override
  String get aboutFeatureReminderTitle => 'Bîranînên rojane û rêzeyan';

  @override
  String get aboutFeatureReminderBody =>
      'Her roj hedîsek û rêzeyên ku alîkariya berdewamiyê dikin.';

  @override
  String get prayerTracker => 'Şopa nimêjê';

  @override
  String get prayerTrackerSubtitle => 'Nimêjên kirî nîşan bike';

  @override
  String prayedToday(int count) {
    return 'Îro $count/5 nimêj hatin kirin';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer wekî kirî nîşan bike';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer hê dest pê nekiriye';
  }

  @override
  String get tapTimelineToMark => 'Ji bo nîşankirinê li dema nimêjê bitikîne';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer wekî kirî hat nîşankirin (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rêzeya $count rojî',
      one: 'Rêzeya 1 rojî',
      zero: 'Hê rêze tune',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Temamkirin';

  @override
  String get totalPrayersLogged => 'Nimêjên tomarkirî';

  @override
  String get todayPrayers => 'Îro';

  @override
  String get fullDayStreakHint =>
      'Rêze rojên ku her pênc nimêj tê de hatine nîşankirin dihejmêre.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Bi tevahî li ser îbadeta xwe bisekine, bêyî reklam.';

  @override
  String get paywallChoosePlan => 'Planê xwe hilbijêre';

  @override
  String paywallContinue(String price) {
    return 'Berdewam bike · $price';
  }

  @override
  String get paywallOneTimeNote => 'Dayîna carekê. Ne abonetî ye.';

  @override
  String get paywallBenefitNoAds => 'Li ti dîmenderê reklam tune';

  @override
  String get paywallBenefitFocus => 'Quranê bixwîne û nimêj bike bêyî navber';

  @override
  String get paywallBenefitLifetime => 'Carekê bide, her û her bi kar bîne';

  @override
  String get paywallBenefitSupport =>
      'Piştgiriya nûvekirinên pêşerojê yên Quran Pro bike';

  @override
  String get paywallLifetime => 'Hemû jiyan';

  @override
  String get periodModeTitle => 'Moda xwîna mehê';

  @override
  String get periodModeOff =>
      'Di rojên ku nimêj nakî de şopandinê rawestîne. Rêzeya te tê parastin.';

  @override
  String periodModeOn(String date) {
    return 'Ji $date ve vekirî ye. Ev roj rêzeya te naqetînin.';
  }

  @override
  String get periodExcusedDay => 'Mazûr';

  @override
  String get periodLongPressHint =>
      'Ji bo nîşankirina rojekê wekî mazûr, dîrokê dirêj bitikîne.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Îro Înî ye: ji bo Jumu\'ah amade bibe û Surah Al-Kahf bixwîne.';

  @override
  String get fridayReminderSetting => 'Bîranîna Înê';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah û Surah Al-Kahf, Înê 10:00';

  @override
  String get azkarMorning => 'Azkarên sibê';

  @override
  String get azkarEvening => 'Azkarên êvarê';

  @override
  String get azkarMorningReminderBody => 'Rojê bi zikra sibê dest pê bike.';

  @override
  String get azkarEveningReminderBody => 'Dema zikra êvarê ye.';

  @override
  String get azkarReminderSetting => 'Bîranînên Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Sibê 7:00 û êvarê 17:00';

  @override
  String get islamicRemindersChannel => 'Bîranînên Îslamî';

  @override
  String get addHomeWidget => 'Widgeta dîmendera sereke lê zêde bike';

  @override
  String get addHomeWidgetSubtitle =>
      'Nimêja piştî û hejmartina paşverû bi yek nihêrînê';

  @override
  String get addHomeWidgetUnsupported =>
      'Launchera te nikare ji sepanê widget lê zêde bike. Dîmendera sereke dirêj bitikîne, Widgetan veke û Quran Pro hilbijêre.';

  @override
  String get countdownNotification => 'Hejmartina paşverû di agahdariyan de';

  @override
  String get countdownNotificationSubtitle =>
      'Nimêja piştî û dema mayî di darika agahdariyê de bihêle';

  @override
  String get azkarTitle => 'Dua û Azkar';

  @override
  String get azkarSubtitle => 'Zikra rojane ji Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× dubare bike';
  }

  @override
  String get azkarTapToCount => 'Ji bo jimartinê qertê bitikîne';

  @override
  String get azkarDone => 'Qediya';

  @override
  String get azkarAllDone => 'Hemû qediya. Allah ji te qebûl bike.';

  @override
  String get azkarReset => 'Ji nû ve dest pê bike';

  @override
  String azkarSource(String source) {
    return 'Çavkanî: $source';
  }

  @override
  String get azkarCatMorning => 'Sibe';

  @override
  String get azkarCatEvening => 'Êvar';

  @override
  String get azkarCatAfterPrayer => 'Piştî nimêjê';

  @override
  String get azkarCatSleep => 'Berî xewê';

  @override
  String get azkarCatWaking => 'Dema şiyarbûnê';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mizgeft';

  @override
  String get azkarCatHome => 'Derketin û hatina malê';

  @override
  String get azkarCatFood => 'Xwarin';

  @override
  String get azkarCatTravel => 'Rêwîtî';

  @override
  String get azkarCatDistress => 'Fikar û teng';

  @override
  String get azkarCatForgiveness => 'Lêborîn xwestin';

  @override
  String get azkarCatPraise => 'Pesindana Allah';

  @override
  String get widgetPromptTitle => 'Demên nimêjê li ser dîmendera sereke';

  @override
  String get widgetPromptBody =>
      'Nimêja piştî û hejmartina paşverû a zindî bêyî vekirina sepanê bibîne.';

  @override
  String get widgetPromptAdd => 'Widget lê zêde bike';

  @override
  String get widgetPromptLater => 'Dibe ku paşê';

  @override
  String get khatmTitle => 'Plansaziya Khatmê';

  @override
  String get khatmSubtitle => 'Hemû Quranê li gorî bernameyê biqedîne';

  @override
  String get khatmChoosePlan => 'Quranê biqedîne di';

  @override
  String khatmDays(int days) {
    return '$days rojan';
  }

  @override
  String get khatmStart => 'Planê dest pê bike';

  @override
  String get khatmToday => 'Xwendina îro';

  @override
  String khatmPages(int from, int to) {
    return 'Rûpelên $from – $to';
  }

  @override
  String get khatmMarkDone => 'Beşa îro min xwend';

  @override
  String get khatmTodayDone => 'Beşa îro qediya';

  @override
  String khatmProgress(int page) {
    return '$page / 604 rûpel';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days roj mane';
  }

  @override
  String get khatmCurrentPage => 'Rûpelên xwendî';

  @override
  String get khatmFinished => 'Te Quran qedand! Allah qebûl bike.';

  @override
  String get khatmStartAgain => 'Khatmeke nû dest pê bike';

  @override
  String khatmCompleted(int count) {
    return 'Khatmên qediyayî: $count';
  }

  @override
  String get khatmChangePlan => 'Planê biguherîne';

  @override
  String get qadaTitle => 'Nimêjên Qada';

  @override
  String get qadaSubtitle => 'Nimêjên ji dest çûyî ji bo telafîkirinê bişopîne';

  @override
  String qadaOwedTotal(int count) {
    return '$count nimêj ji bo telafîkirinê';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count hatin telafîkirin';
  }

  @override
  String get qadaMakeUp => 'Yek telafî kir';

  @override
  String get qadaEstimate => 'Rojên ji dest çûyî lê zêde bike';

  @override
  String get qadaEstimateHint =>
      'Di her rojê de ji her nimêjê yek lê zêde dike';

  @override
  String get qadaDaysField => 'Roj';

  @override
  String get qadaAdd => 'Lê zêde bike';

  @override
  String khatmPerDay(int pages) {
    return 'Nêzîkî $pages rûpel di rojê de';
  }

  @override
  String get zakatTitle => 'Hesabkera Zakatê';

  @override
  String get zakatSubtitle => '2,5% ya teserûfa ji nisabê zêdetir';

  @override
  String get zakatAssets => 'Tiştên te hene';

  @override
  String get zakatCash => 'Pere û bakiyeya bankê';

  @override
  String get zakatGoldGrams => 'Zêr (gram)';

  @override
  String get zakatSilverGrams => 'Zîv (gram)';

  @override
  String get zakatInvestments => 'Veberhênan û malên bazirganiyê';

  @override
  String get zakatReceivables => 'Pereyên ku li te deyndar in';

  @override
  String get zakatDebts => 'Deynên niha diviyê bêne dayîn';

  @override
  String get zakatPrices => 'Bihayên îro (ji bo her gramî)';

  @override
  String get zakatGoldPrice => 'Bihayê zêr';

  @override
  String get zakatSilverPrice => 'Bihayê zîv';

  @override
  String get zakatNisabBasis => 'Nisab li ser bingeha';

  @override
  String get zakatGoldNisab => 'Zêr (85 g)';

  @override
  String get zakatSilverNisab => 'Zîv (595 g)';

  @override
  String get zakatNetWealth => 'Dewlemendiya zakatî';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakata diviyê';

  @override
  String get zakatBelowNisab => 'Di bin nisabê de: zakat ne wacib e.';

  @override
  String get zakatNeedPrice =>
      'Ji bo hesabkirina nisabê bihayê zêr an zîv têkevîne.';

  @override
  String get zakatDisclaimer =>
      'Zakat li ser dewlemendiya ku salek tevahî heyvê hatiye parastin wacib e. Ji bo rewşên taybet, ji zanayekî bipirse.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar û rojiyên te';

  @override
  String ramadanDaysUntil(int days) {
    return '$days roj heta Ramadanê';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Roja $day ya Ramadanê';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor diqede';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Heta Iftarê';

  @override
  String get ramadanUntilSuhoor => 'Heta qedandina Suhoorê';

  @override
  String get ramadanFastLog => 'Rojiyên min';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total roj roj girtin';
  }

  @override
  String get ramadanFastHint => 'Ji bo nîşankirina rojiyê rojekê bitikîne.';

  @override
  String get ramadanSuhoorReminder => 'Bîranîna Suhoorê';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 hûrdem berî Fajrê, di Ramadanê de';

  @override
  String get ramadanSuhoorNotificationTitle => 'Dema Suhoorê ye';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr di $time de ye. Berî wê bixwe û vexwe.';
  }

  @override
  String get ramadanNeedLocation =>
      'Ji bo Suhoor û Iftarê demên nimêjê pêwîst in.';

  @override
  String get ramadanDuaIftar => 'Dua di Iftarê de';

  @override
  String get azkarCatIftar => 'Vekirina rojiyê';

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
  String get verseOfTheDay => 'Ayeta rojê';

  @override
  String get shortcutsNow => 'Niha';

  @override
  String get shortcutKhatmToday => 'Xwendina Quranê ya îro';

  @override
  String get shortcutStartKhatm => 'Khatmekê plan bike';

  @override
  String get hifzTitle => 'Ezber';

  @override
  String get hifzSubtitle => 'Ayetan dubare bike heta di bîra te de bimînin';

  @override
  String hifzRange(int from, int to) {
    return 'Ayetên $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Her ayetê dubare bike';

  @override
  String get hifzRounds => 'Tevahiya navberê dubare bike';

  @override
  String get hifzEndless => 'Heta ku ez rawestînim';

  @override
  String get hifzHideText => 'Nivîsa erebî veşêre';

  @override
  String get hifzHideTextHint => 'Ji bo xwe ceribandinê ayetekê bitikîne';

  @override
  String get hifzStart => 'Ezberkirinê dest pê bike';

  @override
  String get hifzStop => 'Raweste';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayet $ayah · $rep/$reps · dora $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Rêbera Wudu û Salahê';

  @override
  String get guideSubtitle => 'Gav bi gav';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Li gorî pratîka giştî ya Sunnî ye. Hin hûrgilî di navbera mezhebên cuda de cuda dibin; li gorî ya ku hatiye fêrkirin tevbigere.';

  @override
  String guideStep(int n) {
    return 'Gava $n';
  }

  @override
  String get wudu1T => 'Niyet û Bismillah';

  @override
  String get wudu1B =>
      'Di dilê xwe de niyeta wudûyê bike, paşê Bismillah bêje.';

  @override
  String get wudu2T => 'Destan bişo';

  @override
  String get wudu2B =>
      'Herdu destan heta zendan sê caran bişo, di navbera tiliyan de jî.';

  @override
  String get wudu3T => 'Dev bişo';

  @override
  String get wudu3B => 'Av bike devê xwe, bizivirîne û biavêje, sê caran.';

  @override
  String get wudu4T => 'Pozê bişo';

  @override
  String get wudu4B =>
      'Bi destê rastê av bikişîne pozê xwe û bi yê çepê bifûte, sê caran.';

  @override
  String get wudu5T => 'Rû bişo';

  @override
  String get wudu5B =>
      'Hemû rûyê xwe, ji xeta porê heta çeneyê û ji guhekî heta guhê din, sê caran bişo.';

  @override
  String get wudu6T => 'Milan bişo';

  @override
  String get wudu6B =>
      'Milê rastê ji serê tiliyan heta enîşkê, enîşk jî tê de, sê caran bişo, paşê yê çepê.';

  @override
  String get wudu7T => 'Serî mesh bike';

  @override
  String get wudu7B =>
      'Bi destên şil serî ji pêş ve ber bi paş ve û dîsa ber bi pêş ve carekê mesh bike.';

  @override
  String get wudu8T => 'Guhan mesh bike';

  @override
  String get wudu8B =>
      'Bi tiliya şahadetê hundirê guhan û bi tiliya mezin pişta wan carekê mesh bike.';

  @override
  String get wudu9T => 'Lingan bişo';

  @override
  String get wudu9B =>
      'Lingê rastê heta mertalê, mertal jî tê de, sê caran bişo, di navbera tiliyan de jî, paşê yê çepê.';

  @override
  String get wudu10T => 'Dua piştî wudûyê';

  @override
  String get wudu10B => 'Şahadetê bîne û ji Allah bixwaze ku te paqij bike.';

  @override
  String get salah1T => 'Rûyê xwe bide Qiblê';

  @override
  String get salah1B =>
      'Bi wudû rû bi Qiblê raweste û di dilê xwe de niyeta nimêjê bike.';

  @override
  String get salah2T => 'Takbîra destpêkê';

  @override
  String get salah2B =>
      'Destên xwe bilind bike û ji bo destpêkirinê Allahu Akbar bêje.';

  @override
  String get salah3T => 'Rawestîn û xwendin';

  @override
  String get salah3B =>
      'Destê rastê deyne ser yê çepê. Surah Al-Fatiha bixwîne, paşê sûreyeke din an çend ayetan.';

  @override
  String get salah4T => 'Çemîn (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar bêje û bi pişta rast û destên li ser çokan bêje çemîn.';

  @override
  String get salah5T => 'Ji rukoo rabûn';

  @override
  String get salah5B =>
      'Dema radibî hevoka yekem bêje, gava rast sekinî ya duyem.';

  @override
  String get salah6T => 'Secde (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar bêje û bi enî û pozê, herdu kefan, herdu çokan û serê tiliyên lingan secde bike.';

  @override
  String get salah7T => 'Rûniştin di navbera du sujoodan de';

  @override
  String get salah7B =>
      'Allahu Akbar bêje, kêliyekê rûne, paşê sujoodek duyem bi heman awayî bike. Ev rak\'ahekê temam dike.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'Piştî her rak\'ahê duyem rûne û tashahhudê bixwîne.';

  @override
  String get salah9T => 'Silav li Pêxember';

  @override
  String get salah9B =>
      'Di rûniştina dawî de, piştî tashahhudê, silav û dirûdan li Pêxember ﷺ bişîne.';

  @override
  String get salah10T => 'Salama dawî';

  @override
  String get salah10B =>
      'Rûyê xwe berbi rastê û paşê berbi çepê bizivirîne û her carê As-salamu alaykum wa rahmatullah bêje.';

  @override
  String get salahRakahs =>
      'Rak\'ahên ferz: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer hat kirin';
  }

  @override
  String get prayerDoneAccept => 'Xwedê nimêja te qebûl bike';

  @override
  String prayerDoneToday(int count) {
    return 'Îro: $count/5 nimêj';
  }

  @override
  String get prayerDoneAllFive => 'Her pênc nimêjên îro hatin kirin!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hesenat';
  }

  @override
  String get prayerDoneContinue => 'Bidomîne';

  @override
  String get prayerDoneDouble => 'x2 · Reklamekê bibîne';

  @override
  String get prayerDoneDoubled => 'Du qat bû!';

  @override
  String get alarmStop => 'RAWESTE';

  @override
  String get alarmSwipeHint =>
      'Ji bo rawestandinê ber bi jor an jêr ve bikişîne';

  @override
  String get alarmOpenApp => 'Sepanê veke';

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
  String get splashAdsNotice => 'Ev çalakî dibe ku reklam hebin';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Piştî $fajr û piştî $asr';
  }

  @override
  String get azkarDoneToday => 'Îro qediya';

  @override
  String get skinsTitle => 'Rûkar';

  @override
  String get skinsSettingsSubtitle => 'Rûkarên sepanê û mohreyên tesbîhê';

  @override
  String get skinsTabApp => 'Rûkara sepanê';

  @override
  String get skinsTabBeads => 'Mohreyên tesbîhê';

  @override
  String get skinEmerald => 'Zimrûd';

  @override
  String get skinEmeraldDesc => 'Zimrûdê kûr bi zêrê nerm';

  @override
  String get skinDesert => 'Êvara çolê';

  @override
  String get skinDesertDesc => 'Qûma germ, ronahiya kehrebayî, kum';

  @override
  String get skinMedina => 'Şeva Medînê';

  @override
  String get skinMedinaDesc => 'Indigoya nîvê şevê, hîvok û stêrk';

  @override
  String get skinAndalus => 'Yaqûta Endulûsê';

  @override
  String get skinAndalusDesc => 'Bordo û zêrê gulî li binê kemerên nalê';

  @override
  String get skinIsfahan => 'Kasiyên Isfahanê';

  @override
  String get skinIsfahanDesc => 'Kasiyên tirkuaz bi stêrkên heşt-gûşe';

  @override
  String get skinAmethyst => 'Ametîst';

  @override
  String get skinAmethystDesc => 'Şeva binefşî bi çemberên li hev çûyî';

  @override
  String get skinOnyxGold => 'Oniks û Zêr';

  @override
  String get skinOnyxGoldDesc => 'Reşê qîrê, tor û çarçoveya zêrê safî';

  @override
  String get skinRamadan => 'Şeva Remezanê';

  @override
  String get skinRamadanDesc => 'Şîna şahane, fenerên zêrîn, qube û hîvok';

  @override
  String get beadWood => 'Darê agar';

  @override
  String get beadJade => 'Jadeya kesk';

  @override
  String get beadOnyx => 'Oniksa reş';

  @override
  String get beadLapis => 'Lapis Lazuli';

  @override
  String get beadCarnelian => 'Karnelyana sor';

  @override
  String get beadPearl => 'Mirwarî';

  @override
  String get beadAmethyst => 'Ametîst';

  @override
  String get beadTurquoise => 'Tirkuaz';

  @override
  String get beadTigersEye => 'Çavê piling';

  @override
  String get beadGolden => 'Fîlîgrana zêrîn';

  @override
  String get skinInUse => 'Tê bikaranîn';

  @override
  String get skinApply => 'Bi kar bîne';

  @override
  String get skinFree => 'Belaş';

  @override
  String get skinLocked => 'Girtî';

  @override
  String skinUnlockHasanat(String count) {
    return 'Bigihîje $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Bigihîje $count zikir';
  }

  @override
  String get skinWatchAd => 'Reklamekê temaşe bike: 3 rojan biceribîne';

  @override
  String get skinPremiumOnly => 'Tenê ji bo Premium';

  @override
  String get skinGetPremium => 'Bi Premium re her û her veke';

  @override
  String get skinAdNotReady =>
      'Reklam hê ne amade ye. Ji kerema xwe piştî demekê dîsa biceribîne.';

  @override
  String skinUnlockedToast(String name) {
    return '$name hat vekirin!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanata te: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Zikira te: $count';
  }

  @override
  String get skinChooseBeads => 'Mohreyan hilbijêre';

  @override
  String skinTrialLeft(String time) {
    return 'Ceribandin · $time maye';
  }

  @override
  String skinTrialToast(String name) {
    return '$name ji bo 3 rojan hat vekirin';
  }

  @override
  String get skinRamadanFreeHint => 'Her Remezanê belaş';

  @override
  String get skinsTabFrames => 'Çarçove';

  @override
  String get frameHint => 'Çarçoveya dora sernavê sûretê. Hemû belaş in.';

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
  String get frameNone => 'Bê çarçove';

  @override
  String get frameCartouche => 'Kartûş';

  @override
  String get frameClassic => 'Zêrê klasîk';

  @override
  String get frameMihrab => 'Kemera mihrabê';

  @override
  String get frameOttoman => 'Osmanî';

  @override
  String get frameStar => 'Dawiyên stêrkî';

  @override
  String get frameVine => 'Pêçeka mêwê';

  @override
  String get frameBeads => 'Sînorê mirwarî';

  @override
  String get frameRoyal => 'Tacê şahane';

  @override
  String get notificationPermissionNeeded =>
      'Ji bo wergirtina vê bîrxistinê, di Mîhengan de agahdariyan çalak bike.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Tema û morîkên nû: hemûyan 7 rojan belaş biceribîne. $time maye';
  }

  @override
  String get newBadge => 'NÛ';

  @override
  String get iapSuccessTitle => 'Kirîn temam bû';

  @override
  String iapSuccessBody(String product) {
    return '$product niha ya te ye. Spas ji bo piştgiriya te ya ji bo sepanê!';
  }

  @override
  String get iapRestoredTitle => 'Kirîn hat vegerandin';

  @override
  String iapRestoredBody(String product) {
    return '$product careke din li ser vê amûrê çalak e.';
  }

  @override
  String get iapFailedTitle => 'Kirîn pêk nehat';

  @override
  String get iapFailedBody =>
      'Pere ji te nehatine birîn. Girêdan û rêbaza dayînê kontrol bike û dîsa biceribîne.';

  @override
  String get iapUnlockSkins => 'Hemû tema û dendikên tesbîhê hatin vekirin';

  @override
  String get iapChooseTheme => 'Temayekê hilbijêre';

  @override
  String get hifzGuide =>
      'Ji bo jiberkirinê li vir bitikîne: ayetan dubare bike û nivîsê veşêre da ku xwe biceribînî';

  @override
  String get gotIt => 'Fêm kir';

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
  String get alarmVibrateOnly => 'Tenê lerizîn ji bo vê nimêjê';

  @override
  String get prayerAlertQuestion => 'Demên nimêjê çawa agahdar bikin?';

  @override
  String get prayerAlertAdhan => 'Ezan';

  @override
  String get prayerAlertChangeLater =>
      'Hûn dikarin vê ji bo her nimêjê li rûpela sereke biguherînin.';

  @override
  String get inviteFriends => 'Hevalan vexwîne';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Her roja ku tu vedixwînî $points xal bistîne';
  }

  @override
  String get inviteSheetTitle => 'Hevalan vexwîne, xalan qezenc bike';

  @override
  String get inviteRewardYou => 'Tu, rojê carekê';

  @override
  String get inviteRewardFriend => 'Hevalê te, dema ku saz bike';

  @override
  String get inviteDoneToday => 'Îro hat wergirtin, sibê dîsa were';

  @override
  String get inviteSheetBody =>
      'Quran Pro parve bike da ku hevalên te tu carî nimêjekê ji dest nedin. Xal tema û libên tizbiyê vedikin.';

  @override
  String get inviteShareButton => 'Girêdana vexwendinê parve bike';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Esselamu eleykum! Ez Quran Pro ji bo wextên nimêjê bi bang, qible û Qur\'anê bi kar tînim. Bi girêdana min saz bike û $points xalên belaş bistîne: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Diyariya bixêrhatinê ji hevalê te';

  @override
  String get pointsTaskInvite => 'Hevalekî vexwîne';

  @override
  String get appNewsSetting => 'Nûçeyên sepanê';

  @override
  String get appNewsSettingSubtitle => 'Nûvekirinên sepanê û bîranînên carinan';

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
