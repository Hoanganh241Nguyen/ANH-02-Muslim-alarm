// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class AppLocalizationsGa extends AppLocalizations {
  AppLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String get week => 'Seachtain';

  @override
  String get month => 'Mí';

  @override
  String get lifetime => 'Saolré';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Glac sos ó do chuid oibre agus déan am do Allah.';

  @override
  String get prayerAlarmDefaultName => 'Urnaí';

  @override
  String productUnavailable(Object id) {
    return 'Níl an táirge $id ar fáil le ceannach.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'D\'éirigh le ceannach $productId!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Athchóiríodh ceannach $productId!';
  }

  @override
  String daysCount(Object count) {
    return '$count Lá';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'AG TEACHT: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Fad go Meice: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Cuir i gcuimhne dom i gceann $minutes nóiméad';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Tá sé in am urnaí $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Babhta: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language roghnaithe';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Leathanach $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Véarsa $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count véarsa';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Uimhir Ayah: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current as $total Ayah';
  }

  @override
  String get selectSurah => 'Roghnaigh Surah';

  @override
  String get meccan => 'MEIGCEACH';

  @override
  String get medinan => 'MEIDÍNEACH';

  @override
  String levelNumber(Object level) {
    return 'LEIBHÉAL $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Súra Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 Juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 leathanach';

  @override
  String get text100dhikr => '100 Dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 leathanach';

  @override
  String get text28cclearsky => '28°C - Spéir Ghlan';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 leathanach';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Maidir Leis';

  @override
  String get aboutQuranPro => 'Maidir le Quran Pro';

  @override
  String get activity => 'Gníomhaíocht';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Tá an fógra á lódáil. Bain triail eile as go luath, le do thoil.';

  @override
  String get addCustomDhikr => 'Cuir dhikr saincheaptha leis';

  @override
  String get addCustomDhikr2 => 'Cuir Dhikr Saincheaptha Leis';

  @override
  String get addDhikr => 'Cuir Dhikr Leis';

  @override
  String get adjustPosition => 'COIGEARTAIGH AN SUÍOMH';

  @override
  String get afternoon => 'IARNÓIN';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'AILÍNITHE LEIS AN QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Is le Allah an moladh go léir';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Gach gné phréimhe ar phraghas lascainithe';

  @override
  String get allInOneQuranApp => 'Aip Quran uile-in-aon';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Is leor Allah dom; níl dia ar bith ann ach É';

  @override
  String get allahIsTheGreatest => 'Is é Allah is mó';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Ceadaigh cead suímh nó tapáil ar \'Bain triail eile as\' chun an sceideal cúltaca a úsáid.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Ceadaigh fógraí chun amanna urnaí agus meabhrúcháin laethúla a fháil.';

  @override
  String get allowTheAppToRunInTheBackground => 'Lig don aip rith sa chúlra';

  @override
  String get app => 'Aip';

  @override
  String get arabic => 'Araibis';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Meán';

  @override
  String get ayah => 'Véarsa';

  @override
  String get batteryOptimization => 'Optamú Ceallraí';

  @override
  String get beautifulWidgets => 'Giuirléidí Áille';

  @override
  String get bestValue => 'AN LUACH IS FEARR';

  @override
  String get blackOnyx => 'Oinix Dubh';

  @override
  String get bookmarks => 'Leabharmharcanna';

  @override
  String get brightIvoryInterface => 'Comhéadan eabhair gheal';

  @override
  String get calculatingDistance => 'Fad á ríomh...';

  @override
  String get calibrateYourDirection => 'Calabraigh do threo';

  @override
  String get cancel => 'Cealaigh';

  @override
  String get change => 'Athraigh';

  @override
  String get changeTasbihMode => 'Modh Tasbih a athrú?';

  @override
  String get chooseDhikr => 'Roghnaigh Dhikr';

  @override
  String get chooseDisplayLanguage => 'Roghnaigh teanga taispeána';

  @override
  String get chooseTheme => 'Roghnaigh Téama';

  @override
  String get chooseYourPreferredLanguage => 'Roghnaigh an teanga is fearr leat';

  @override
  String get clickOrSwipeToCount => 'Cliceáil nó svaidhpeáil chun comhaireamh';

  @override
  String get close => 'Dún';

  @override
  String get closeCustomGoal => 'Dún an sprioc shaincheaptha';

  @override
  String get completeAtLeast33Dhikr => 'Críochnaigh 33 dhikr ar a laghad';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Ceangail do chroí leis an Quran Naofa.';

  @override
  String get continueReading => 'Lean ag Léamh';

  @override
  String get countsPerRound => 'Comhaireamh in aghaidh an bhabhta';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Cruthaigh do bhailiúchán le seoda spioradálta máistircheardaithe.';

  @override
  String get current => 'REATHA';

  @override
  String get current2 => 'Reatha';

  @override
  String get currentLocationToMecca => 'Ón Suíomh Reatha go Meice';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Athshocrófar an dul chun cinn reatha don mhodh nua.';

  @override
  String get currentStreak => 'Sraith Reatha';

  @override
  String get custom => 'Saincheaptha';

  @override
  String get customDhikr => 'Dhikr saincheaptha';

  @override
  String get customGoal => 'Sprioc Shaincheaptha';

  @override
  String get customPrayerSounds => 'Fuaimeanna Urnaí Saincheaptha';

  @override
  String get dailyGoal => 'Sprioc Laethúil';

  @override
  String get dailyQuests => 'Tascanna Laethúla';

  @override
  String get dailyQuranReminder => 'Meabhrúchán laethúil Quran';

  @override
  String get dailyReminders => 'Meabhrúcháin Laethúla';

  @override
  String get dailyTasbih => 'Tasbih Laethúil';

  @override
  String get dark => 'Dorcha';

  @override
  String get dawn => 'BREACADH AN LAE';

  @override
  String get debug => 'Dífhabhtú';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Gníomhaíocht dhikr';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'TREO';

  @override
  String get disableBatteryOptimization => 'Díchumasaigh Optamú Ceallraí';

  @override
  String get disableOptimization => 'DÍCHUMASAIGH OPTAMÚ';

  @override
  String get distance => 'FAD';

  @override
  String get e => 'O';

  @override
  String get eGHasbunallah => 'm.sh. HasbunAllah';

  @override
  String get east => 'Oirthear';

  @override
  String get enableAutoStart => 'Cumasaigh Uath-Thosú';

  @override
  String get enableNotifications => 'Cumasaigh Fógraí';

  @override
  String get notificationsEnabled => 'Fógraí ar siúl';

  @override
  String get enableReminders => 'Cumasaigh Meabhrúcháin';

  @override
  String get english => 'Béarla';

  @override
  String get enterYourName => 'Cuir isteach d\'ainm';

  @override
  String get equipped => 'IN ÚSÁID';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Gach a bhfuil uait le haghaidh eispéiris Quran níos fearr.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Aiseolas';

  @override
  String get first => 'An Chéad';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Chun na torthaí is cruinne a fháil, coinnigh do ghuthán cothrom agus i bhfad ó rudaí maighnéadacha.';

  @override
  String get free => 'Saor in Aisce';

  @override
  String get fullBundle => 'Beart Iomlán';

  @override
  String get getAnAdFreeExperienceForever =>
      'Faigh eispéireas gan fógraí go deo';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Faigh meabhrúcháin chun léamh agus fan comhsheasmhach.';

  @override
  String get getStarted => 'Tosaigh';

  @override
  String get gloryAndPraiseBeToAllah => 'Glóir agus moladh do Allah';

  @override
  String get gloryBeToAllah => 'Glóir do Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Glóir do Allah, an Mórgach';

  @override
  String get goToHome => 'Téigh go dtí an Baile';

  @override
  String get goldenEngraved => 'Greanta Órga';

  @override
  String get greenJade => 'Iáid Ghlas';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vítneam';

  @override
  String get haptic => 'Creathadh';

  @override
  String get hasanatHub => 'Ionad Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Baile';

  @override
  String get howYourDataIsHandled => 'Conas a láimhseáiltear do chuid sonraí';

  @override
  String get iSeekForgivenessFromAllah => 'Iarraim maithiúnas ar Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Lorgaím tearmann in Allah ón Sátan mallaithe';

  @override
  String get immediateAlerts => 'Foláirimh láithreacha';

  @override
  String get inTheNameOfAllah => 'In ainm Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Go deimhin is le Allah sinn agus is chuige a fhillimid';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isha';

  @override
  String get jumadaAlAwwal => 'Jumada Al-Awwal';

  @override
  String get jumadaAlThani => 'Jumada Al-Thani';

  @override
  String get juz => 'JUZ';

  @override
  String get juz2 => 'Juz';

  @override
  String get keepAdhanAlarmsReliable => 'Coinnigh aláraim adhan iontaofa';

  @override
  String get keepItUpYouReDoingGreat =>
      'Coinnigh ort! Tá ag éirí go hiontach leat.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Coinnigh na glaonna urnaí iontaofa fiú nuair a bhíonn an aip dúnta.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Teanga';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => 'Na 7 Lá Deireanacha';

  @override
  String get later => 'NÍOS DÉANAÍ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Cuirimis tús le do thuras álainn leis an Quran.';

  @override
  String get letSPersonalizeYourExperience =>
      'Déanaimis d\'eispéireas\na phearsantú';

  @override
  String get light => 'Geal';

  @override
  String get lightMode => 'Mód Geal';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Éist le véarsa ar bith nó léigh é inniu';

  @override
  String get locating => 'Suíomh á aimsiú...';

  @override
  String get location => 'Suíomh';

  @override
  String get locationPermissionsAreDenied => 'Diúltaíodh do cheadanna suímh';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Diúltaíodh do cheadanna suímh go buan.';

  @override
  String get locationServicesAreDisabled => 'Tá seirbhísí suímh díchumasaithe.';

  @override
  String get longestStreak => 'An tSraith is Faide';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'B\'fhéidir níos déanaí';

  @override
  String get meccaSaudiArabia => 'Meice, an Araib Shádach';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'A Thiarna liom, maith dom agus déan trócaire';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'A Thiarna liom, tá gá agam le pé maitheas a chuireann Tú anuas';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'A Thiarna liom, cuir le mo chuid eolais';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'A Thiarna liom, déan éasca é agus ná déan deacair é';

  @override
  String get n => 'T';

  @override
  String get nameOptional => 'Ainm (Roghnach)';

  @override
  String get next => 'Ar Aghaidh';

  @override
  String get nextDhikr => 'An chéad dhikr eile';

  @override
  String get nextPrayer => 'AN CHÉAD URNAÍ EILE';

  @override
  String get night => 'OÍCHE';

  @override
  String get nightEmeraldInterface => 'Comhéadan smaragaide oíche';

  @override
  String get noBookmarksYet => 'Níl aon leabharmharc ann fós';

  @override
  String get noon => 'NÓIN';

  @override
  String get north => 'Tuaisceart';

  @override
  String get northeast => 'Oirthuaisceart';

  @override
  String get northwest => 'Iarthuaisceart';

  @override
  String get notificationsAlarm => 'Fógraí agus Aláram';

  @override
  String get notificationsForPrayerTimes => 'Fógraí do na hamanna urnaí';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'A Allah, cuir beannachtaí ar Muhammad';

  @override
  String get oEverLivingOSustainer => 'A Shíorbheo, a Chothaitheoir';

  @override
  String get openAutoStart => 'OSCAIL UATH-THOSÚ';

  @override
  String get optimizeAdhanPerformance => 'Optamaigh Feidhmíocht an Adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'A Thiarna linn, tabhair dúinn maitheas sa saol seo';

  @override
  String get page => 'LEATHANACH';

  @override
  String get pearl => 'Péarla';

  @override
  String get personalizeYourAdhanNotifications =>
      'Pearsantaigh do chuid fógraí adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Moladh le Allah, Tiarna na ndomhan';

  @override
  String get prayerAlarms => 'Aláraim Urnaí';

  @override
  String get prayerSchedule => 'Sceideal Urnaí';

  @override
  String get prayerTimeNotifications => 'Fógraí faoi amanna urnaí';

  @override
  String get prayerTimesAreLoading => 'Amanna urnaí á lódáil';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Amanna Urnaí, Qibla, léamh an Quran agus Tasbih in aon chompánach laethúil amháin.';

  @override
  String get prayerQuranQibla => 'URNAÍ • QURAN • QIBLA';

  @override
  String get premiumThemes => 'Téamaí Préimhe';

  @override
  String get preparingYourSpiritualJourney =>
      'Do thuras spioradálta á ullmhú...';

  @override
  String get previousDhikr => 'An dhikr roimhe seo';

  @override
  String get privacyChoices => 'Roghanna príobháideachais';

  @override
  String get privacyPolicy => 'Polasaí Príobháideachais';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Aimsitheoir Qibla';

  @override
  String get qiblaMap => 'Léarscáil Qibla';

  @override
  String get quran => 'Quran';

  @override
  String get quranPlayback => 'Athsheinm an Quran';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Tugann Quran Pro Amanna Urnaí, Qibla, léamh an Quran agus Tasbih le chéile in aon chompánach laethúil simplí amháin.';

  @override
  String get quranProPreferences => 'Roghanna Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Stórálann Quran Pro roghanna tosaithe agus dul chun cinn go háitiúil ar an ngléas seo. Féadfar anailísíocht a úsáid chun cobhsaíocht agus cáilíocht a fheabhsú.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Stórálann Quran Pro do dhul chun cinn Tasbih go háitiúil ar an ngléas seo. Féadfar anailísíocht a úsáid chun cobhsaíocht na haipe agus cáilíocht an táirge a fheabhsú.';

  @override
  String get quranRecitation => 'Aithris an Quran';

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
  String get rateApp => 'Rátáil an aip';

  @override
  String get rateQuranPro => 'Rátáil Quran Pro';

  @override
  String get readListen => 'Léigh agus Éist';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Léigh an Quran le haithrisí áille.';

  @override
  String get recent => 'Le Déanaí';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Molta do Xiaomi, Oppo, Vivo agus Huawei';

  @override
  String get redCarnelian => 'Cairnéal Dearg';

  @override
  String get remindMeAt => 'Cuir i gCuimhne Dom Ag';

  @override
  String get removeAds => 'Bain na Fógraí';

  @override
  String get requestingLocationPermission => 'Cead suímh á iarraidh...';

  @override
  String get reset => 'Athshocraigh';

  @override
  String get retry => 'Bain Triail Eile As';

  @override
  String get returnToCompass => 'Fill ar an gCompás';

  @override
  String get s => 'D';

  @override
  String get save => 'Sábháil';

  @override
  String get saveGoal => 'Sábháil an Sprioc';

  @override
  String get searchSurahNumberArabic => 'Cuardaigh súra, uimhir, Araibis...';

  @override
  String get searchSurah => 'Cuardaigh Súra...';

  @override
  String get selectLanguage => 'Roghnaigh Teanga';

  @override
  String get selectTheThemeYouLike => 'Roghnaigh an téama is maith leat';

  @override
  String get selectYourBead => 'Roghnaigh do Choirnín';

  @override
  String get shop => 'Siopa';

  @override
  String get shopCustomization => 'Siopa agus Saincheapadh';

  @override
  String get sound => 'Fuaim';

  @override
  String get south => 'Deisceart';

  @override
  String get southeast => 'Oirdheisceart';

  @override
  String get southwest => 'Iardheisceart';

  @override
  String get specialOccasionsAndMore => 'Ócáidí speisialta agus tuilleadh';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Nascfar rátáil an tsiopa nuair a bheidh an liostú táirgthe réidh.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'LUÍ NA GRÉINE';

  @override
  String get supportQuranProOnTheStore =>
      'Tabhair tacaíocht do Quran Pro sa siopa';

  @override
  String get surah => 'Súra';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Socruithe Tasbih';

  @override
  String get tellUsWhatToImprove => 'Inis dúinn cad is féidir a fheabhsú';

  @override
  String get termsOfUse => 'Téarmaí Úsáide';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Go raibh maith agat as Quran Pro a úsáid. Nascfar rátáil an tsiopa nuair a bheidh an liostú siopa táirgthe réidh.';

  @override
  String get thereIsNoDeityExceptAllah => 'Níl dia ar bith ann ach Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Níl cumhacht ná neart ann ach trí Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Cabhraíonn sé seo linn meabhrúcháin a shaincheapadh agus do dhul chun cinn a rianú.';

  @override
  String get tigerSEye => 'Súil an Tíogair';

  @override
  String get today => 'Inniu';

  @override
  String get total => 'Iomlán';

  @override
  String get totalHasanat => 'HASANAT IOMLÁN';

  @override
  String get trackProgress => 'Rianaigh an Dul Chun Cinn';

  @override
  String get trackYourReadingAndAchievements =>
      'Rianaigh do chuid léitheoireachta agus éachtaí.';

  @override
  String get tryAgain => 'Bain Triail Eile As';

  @override
  String get undo => 'Céim Siar';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Díghlasáil gach téama agus saincheapadh aipe';

  @override
  String get usageGuidelines => 'Treoirlínte úsáide';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Úsáid Quran Pro go measúil le haghaidh adhartha phearsanta, foghlama agus gnáthaimh laethúla Ioslamacha.';

  @override
  String get viewAll => 'Taispeáin Uile';

  @override
  String get w => 'I';

  @override
  String get welcome => 'Fáilte';

  @override
  String get west => 'Iarthar';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Tá Tú Réidh!';

  @override
  String get yourProgress => 'Do Dhul Chun Cinn';

  @override
  String get continueLabel => 'Lean ar Aghaidh';

  @override
  String get amethyst => 'Aimitis';

  @override
  String get indonesian => 'Indinéisis';

  @override
  String get turkish => 'Tuircis';

  @override
  String get vietnamese => 'Vítneaimis';

  @override
  String get turquoise => 'Turcaid';

  @override
  String get wood => 'Adhmad';

  @override
  String get left => 'fágtha';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Fan spreagtha ar do scáileán baile.';

  @override
  String get settings => 'Socruithe';

  @override
  String get rounds => 'Babhtaí';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Meabhrúcháin paidir agus aláram lánscáileáin';

  @override
  String get holyMessage => 'Meabhrúchán laethúil';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Gach socrú aipe in aon áit amháin';

  @override
  String get aboutQuranProDescription =>
      'Amanna paidre, Qibla, léamh an Quran agus Tasbih in aon chompánach laethúil.';

  @override
  String get feedbackDescription =>
      'Seol aiseolas chuig support@quranpro.app. Cuidíonn do mholtaí le Paidir, Quran, Qibla agus Tasbih a fheabhsú.';

  @override
  String get stopAudio => 'Stop an fhuaim';

  @override
  String get previousAyah => 'An ayah roimhe';

  @override
  String get nextAyah => 'An chéad ayah eile';

  @override
  String get reminderRing => 'Fuaim air';

  @override
  String get reminderVibrate => 'Creathadh amháin';

  @override
  String get reminderSilent => 'As';

  @override
  String get darkMode => 'Mód dorcha';

  @override
  String get unlimited => 'Gan teorainn';

  @override
  String get skip => 'Scipeáil';

  @override
  String get productUnavailableFriendly =>
      'Níl an mhír seo ar fáil faoi láthair. Bain triail eile as ar ball.';

  @override
  String get restorePurchases => 'Athchóirigh ceannacháin';

  @override
  String get calibratingCompass => 'Á chalabrú… bog do ghuthán i bhfigiúr 8';

  @override
  String get estimatedLocation => 'Suíomh measta';

  @override
  String get exploreMore => 'Féach thart';

  @override
  String get dailyToolkit => 'Uirlisí Ioslamacha laethúla';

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
  String get namesOfAllah => '99 Ainm Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Cuardaigh ainmneacha nó bríonna';

  @override
  String get noNamesFound => 'Níor aimsíodh ainmneacha';

  @override
  String get islamicCalendar => 'Féilire Ioslamach';

  @override
  String get hijriCalendarSubtitle => 'Dátaí Hijri agus imeachtaí Ioslamacha';

  @override
  String get upcomingIslamicEvents => 'Imeachtaí atá le teacht';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I gceann $count lá',
      one: 'Amárach',
      zero: 'Inniu',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Bliain Nua Ioslamach';

  @override
  String get eventAshura => 'Lá Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra agus Mi\'raj';

  @override
  String get eventMidShaban => 'Lár Sha\'ban';

  @override
  String get eventRamadanStart => 'Tús Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Lá Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Ríomhtar dátaí Hijri (Umm al-Qura) agus d\'fhéadfadh siad a bheith lá amháin as réir d\'fhaisnéis áitiúil na gealaí.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Is iad na daoine is fearr i measc sibh iad siúd a bhfuil na béasa agus an carachtar is fearr acu. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Ní fhéachann Allah ar bhur gcuma ná ar bhur maoin, ach féachann Sé ar bhur gcroíthe agus ar bhur ngníomhartha. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Is iad na gníomhartha is ansa le Allah iad siúd is seasta, fiú má tá siad beag. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Is comhartha creidimh í an chineáltas, agus an té nach bhfuil cineálta níl creideamh aige. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Abair focal maith nó fan i do thost. (Bukhari)';

  @override
  String get aboutTagline =>
      'Do chompánach laethúil don phaidir, don Quran agus do chuimhneamh ar Allah.';

  @override
  String get aboutFeaturesTitle => 'Cad atá istigh';

  @override
  String get aboutFeaturePrayerTitle => 'Amanna paidre agus Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Amanna cruinne do d\'áit, le haláraim Adhan lánscáileáin.';

  @override
  String get aboutFeatureQiblaTitle => 'Treo na Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Compás atá dírithe ar an Kaaba cibé áit a bhfuil tú.';

  @override
  String get aboutFeatureQuranTitle => 'Léigh an Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Na 114 surah ar fad, le leabharmharcanna chun tosú arís san áit ar stop tú.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih digiteach';

  @override
  String get aboutFeatureTasbihBody => 'Comhair do dhikr le haon bhrú amháin.';

  @override
  String get aboutFeatureNamesTitle => '99 Ainm agus féilire Ioslamach';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, dátaí Hijri agus laethanta saoire Ioslamacha.';

  @override
  String get aboutFeatureReminderTitle =>
      'Meabhrúcháin laethúla agus sraitheanna';

  @override
  String get aboutFeatureReminderBody =>
      'Hadith gach lá agus sraitheanna a chabhraíonn leat fanacht seasta.';

  @override
  String get prayerTracker => 'Rianaitheoir Paidir';

  @override
  String get prayerTrackerSubtitle => 'Marcáil paidreacha nuair a dhéantar iad';

  @override
  String prayedToday(int count) {
    return '$count/5 paidir inniu';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Marcáil $prayer mar a dúradh';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'Níor tháinig $prayer fós';
  }

  @override
  String get tapTimelineToMark => 'Tapáil am urnaí chun é a mharcáil';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer marcáilte mar a dúradh (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sraith $count lá',
      one: 'Sraith 1 lae',
      zero: 'Gan sraith fós',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Comhlánú';

  @override
  String get totalPrayersLogged => 'Paidreacha logáilte';

  @override
  String get todayPrayers => 'Inniu';

  @override
  String get fullDayStreakHint =>
      'Áirítear sa tsraith na laethanta a bhfuil na cúig phaidir marcáilte.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Dírigh go hiomlán ar do adhradh, gan fógraí sa bhealach.';

  @override
  String get paywallChoosePlan => 'Roghnaigh do phlean';

  @override
  String paywallContinue(String price) {
    return 'Lean ar aghaidh · $price';
  }

  @override
  String get paywallOneTimeNote => 'Íocaíocht aonuaire. Ní síntiús é.';

  @override
  String get paywallBenefitNoAds => 'Gan fógraí ar aon scáileán';

  @override
  String get paywallBenefitFocus => 'Léigh an Quran agus guigh gan bhriseadh';

  @override
  String get paywallBenefitLifetime => 'Íoc uair amháin, coinnigh go deo é';

  @override
  String get paywallBenefitSupport =>
      'Tacaigh le nuashonruithe Quran Pro amach anseo';

  @override
  String get paywallLifetime => 'Saolré';

  @override
  String get periodModeTitle => 'Mód míosta';

  @override
  String get periodModeOff =>
      'Cuir an rianú ar sos ar laethanta nach ndéanann tú paidir. Coinnítear do shraith.';

  @override
  String periodModeOn(String date) {
    return 'Air ó $date. Ní bhriseann na laethanta seo do shraith.';
  }

  @override
  String get periodExcusedDay => 'Leithscéalta';

  @override
  String get periodLongPressHint =>
      'Brúigh go fada ar dháta chun é a mharcáil mar lá leithscéalta.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Is Aoine í: ullmhaigh do Jumu\'ah agus léigh Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Meabhrúchán Aoine';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah agus Surah Al-Kahf, Aoine ag 10:00';

  @override
  String get azkarMorning => 'Azkar maidine';

  @override
  String get azkarEvening => 'Azkar tráthnóna';

  @override
  String get azkarMorningReminderBody =>
      'Tosaigh do lá leis an gcuimhneamh maidine.';

  @override
  String get azkarEveningReminderBody => 'Am don chuimhneamh tráthnóna.';

  @override
  String get azkarReminderSetting => 'Meabhrúcháin Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Maidin 7:00 agus tráthnóna 17:00';

  @override
  String get islamicRemindersChannel => 'Meabhrúcháin Ioslamacha';

  @override
  String get addHomeWidget => 'Cuir giuirléid leis an scáileán baile';

  @override
  String get addHomeWidgetSubtitle =>
      'An chéad phaidir eile agus comhaireamh síos i bhféachaint amháin';

  @override
  String get addHomeWidgetUnsupported =>
      'Ní féidir le do sheoltóir giuirléidí a chur leis ón aip. Brúigh go fada ar an scáileán baile, oscail Giuirléidí agus roghnaigh Quran Pro.';

  @override
  String get countdownNotification => 'Comhaireamh síos sna fógraí';

  @override
  String get countdownNotificationSubtitle =>
      'Coinnigh an chéad phaidir eile agus an t-am atá fágtha sa bharra fógraí';

  @override
  String get azkarTitle => 'Duas agus Azkar';

  @override
  String get azkarSubtitle => 'Cuimhneamh laethúil ó Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Déan arís $count×';
  }

  @override
  String get azkarTapToCount => 'Tapáil an cárta chun comhaireamh';

  @override
  String get azkarDone => 'Déanta';

  @override
  String get azkarAllDone => 'Gach rud déanta. Go nglacfaidh Allah leis uait.';

  @override
  String get azkarReset => 'Tosaigh arís';

  @override
  String azkarSource(String source) {
    return 'Foinse: $source';
  }

  @override
  String get azkarCatMorning => 'Maidin';

  @override
  String get azkarCatEvening => 'Tráthnóna';

  @override
  String get azkarCatAfterPrayer => 'Tar éis na paidre';

  @override
  String get azkarCatSleep => 'Roimh chodladh';

  @override
  String get azkarCatWaking => 'Ag dúiseacht';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mosc';

  @override
  String get azkarCatHome => 'Ag fágáil agus ag dul isteach sa teach';

  @override
  String get azkarCatFood => 'Ag ithe';

  @override
  String get azkarCatTravel => 'Taisteal';

  @override
  String get azkarCatDistress => 'Imní agus anacair';

  @override
  String get azkarCatForgiveness => 'Ag lorg maithiúnais';

  @override
  String get azkarCatPraise => 'Ag moladh Allah';

  @override
  String get widgetPromptTitle => 'Amanna paidre ar do scáileán baile';

  @override
  String get widgetPromptBody =>
      'Féach ar an gcéad phaidir eile agus comhaireamh síos beo gan an aip a oscailt.';

  @override
  String get widgetPromptAdd => 'Cuir giuirléid leis';

  @override
  String get widgetPromptLater => 'B\'fhéidir ar ball';

  @override
  String get khatmTitle => 'Pleanálaí Khatm';

  @override
  String get khatmSubtitle => 'Críochnaigh an Quran ar fad de réir sceidil';

  @override
  String get khatmChoosePlan => 'Críochnaigh an Quran i';

  @override
  String khatmDays(int days) {
    return '$days lá';
  }

  @override
  String get khatmStart => 'Tosaigh an plean';

  @override
  String get khatmToday => 'Léamh an lae inniu';

  @override
  String khatmPages(int from, int to) {
    return 'Leathanaigh $from – $to';
  }

  @override
  String get khatmMarkDone => 'Léigh mé cuid an lae inniu';

  @override
  String get khatmTodayDone => 'Tá cuid an lae inniu déanta';

  @override
  String khatmProgress(int page) {
    return '$page / 604 leathanach';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days lá fágtha';
  }

  @override
  String get khatmCurrentPage => 'Leathanaigh léite';

  @override
  String get khatmFinished =>
      'Chríochnaigh tú an Quran! Go nglacfaidh Allah leis.';

  @override
  String get khatmStartAgain => 'Tosaigh Khatm nua';

  @override
  String khatmCompleted(int count) {
    return 'Khatm críochnaithe: $count';
  }

  @override
  String get khatmChangePlan => 'Athraigh an plean';

  @override
  String get qadaTitle => 'Paidreacha Qada';

  @override
  String get qadaSubtitle => 'Lean paidreacha a caitheadh chun iad a chúiteamh';

  @override
  String qadaOwedTotal(int count) {
    return '$count paidir le cúiteamh';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count cúitithe';
  }

  @override
  String get qadaMakeUp => 'Ceann cúitithe';

  @override
  String get qadaEstimate => 'Cuir laethanta caillte leis';

  @override
  String get qadaEstimateHint =>
      'Cuireann sé ceann de gach paidir leis in aghaidh an lae';

  @override
  String get qadaDaysField => 'Laethanta';

  @override
  String get qadaAdd => 'Cuir leis';

  @override
  String khatmPerDay(int pages) {
    return 'Thart ar $pages leathanach in aghaidh an lae';
  }

  @override
  String get zakatTitle => 'Áireamhán Zakat';

  @override
  String get zakatSubtitle => '2.5% de choigilteas os cionn an nisab';

  @override
  String get zakatAssets => 'Cad atá agat';

  @override
  String get zakatCash => 'Airgead tirim agus iarmhéideanna bainc';

  @override
  String get zakatGoldGrams => 'Ór (gram)';

  @override
  String get zakatSilverGrams => 'Airgead (gram)';

  @override
  String get zakatInvestments => 'Infheistíochtaí agus earraí trádála';

  @override
  String get zakatReceivables => 'Airgead atá dlite duit';

  @override
  String get zakatDebts => 'Fiacha dlite anois';

  @override
  String get zakatPrices => 'Praghsanna an lae inniu (in aghaidh an ghraim)';

  @override
  String get zakatGoldPrice => 'Praghas an óir';

  @override
  String get zakatSilverPrice => 'Praghas an airgid';

  @override
  String get zakatNisabBasis => 'Nisab bunaithe ar';

  @override
  String get zakatGoldNisab => 'Ór (85 g)';

  @override
  String get zakatSilverNisab => 'Airgead (595 g)';

  @override
  String get zakatNetWealth => 'Saibhreas faoi Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat dlite';

  @override
  String get zakatBelowNisab => 'Faoi bhun an nisab: níl aon Zakat dlite.';

  @override
  String get zakatNeedPrice =>
      'Cuir isteach praghas an óir nó an airgid chun an nisab a oibriú amach.';

  @override
  String get zakatDisclaimer =>
      'Tá Zakat dlite ar shaibhreas a coinníodh ar feadh bliana gealaí iomláine. I gcásanna speisialta, fiafraigh de scoláire.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar agus do chuid troscadh';

  @override
  String ramadanDaysUntil(int days) {
    return '$days lá go dtí Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Lá $day de Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Deireadh Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Go dtí Iftar';

  @override
  String get ramadanUntilSuhoor => 'Go dtí deireadh Suhoor';

  @override
  String get ramadanFastLog => 'Mo chuid troscadh';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total lá troscaithe';
  }

  @override
  String get ramadanFastHint => 'Tapáil lá chun é a mharcáil mar throsc.';

  @override
  String get ramadanSuhoorReminder => 'Meabhrúchán Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 nóiméad roimh Fajr, le linn Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Am don Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Tá Fajr ag $time. Ith agus ól roimhe sin.';
  }

  @override
  String get ramadanNeedLocation =>
      'Tá amanna paidre de dhíth do Suhoor agus Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua ag Iftar';

  @override
  String get azkarCatIftar => 'Ag briseadh an troscaidh';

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
  String get verseOfTheDay => 'Ayah an lae';

  @override
  String get shortcutsNow => 'Faoi láthair';

  @override
  String get shortcutKhatmToday => 'Léamh Quran an lae inniu';

  @override
  String get shortcutStartKhatm => 'Pleanáil Khatm';

  @override
  String get hifzTitle => 'Cuimhnigh';

  @override
  String get hifzSubtitle => 'Déan ayah a athrá go dtí go gcloíonn siad leat';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Déan gach ayah a athrá';

  @override
  String get hifzRounds => 'Déan an raon iomlán a athrá';

  @override
  String get hifzEndless => 'Go stopfaidh mé';

  @override
  String get hifzHideText => 'Folaigh an téacs Araibise';

  @override
  String get hifzHideTextHint => 'Tapáil ayah chun tú féin a thástáil';

  @override
  String get hifzStart => 'Tosaigh ag cuimhneamh';

  @override
  String get hifzStop => 'Stop';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · babhta $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Treoir Wudu agus Salah';

  @override
  String get guideSubtitle => 'Céim ar chéim';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Leanann sé cleachtas coitianta na Sunni. Tá roinnt mionsonraí éagsúil idir na scoileanna; lean an méid a múineadh duit.';

  @override
  String guideStep(int n) {
    return 'Céim $n';
  }

  @override
  String get wudu1T => 'Rún agus Bismillah';

  @override
  String get wudu1B =>
      'Déan an rún i do chroí an wudu a dhéanamh, ansin abair Bismillah.';

  @override
  String get wudu2T => 'Nigh na lámha';

  @override
  String get wudu2B =>
      'Nigh an dá láimh suas go dtí na caoil trí huaire, idir na méara freisin.';

  @override
  String get wudu3T => 'Sruthlaigh an béal';

  @override
  String get wudu3B =>
      'Tóg uisce isteach sa bhéal, cuir ag casadh é agus caith amach é, trí huaire.';

  @override
  String get wudu4T => 'Sruthlaigh an srón';

  @override
  String get wudu4B =>
      'Sníomh uisce isteach sa srón leis an lámh dheas agus séid amach leis an lámh chlé é, trí huaire.';

  @override
  String get wudu5T => 'Nigh an aghaidh';

  @override
  String get wudu5B =>
      'Nigh an aghaidh ar fad, ón líne chnis go dtí an smig agus ó chluas go cluas, trí huaire.';

  @override
  String get wudu6T => 'Nigh na géaga';

  @override
  String get wudu6B =>
      'Nigh an ghéag dheas ó bharr na méar suas go dtí an uillinn, é sin san áireamh, trí huaire, ansin an chlé.';

  @override
  String get wudu7T => 'Cuimil an ceann';

  @override
  String get wudu7B =>
      'Le lámha fliucha, cuimil an ceann ón tosach go dtí an chúl agus ar ais arís, uair amháin.';

  @override
  String get wudu8T => 'Cuimil na cluasa';

  @override
  String get wudu8B =>
      'Cuimil taobh istigh na gcluas leis na corrmhéara agus an cúl leis na ordóga, uair amháin.';

  @override
  String get wudu9T => 'Nigh na cosa';

  @override
  String get wudu9B =>
      'Nigh an chos dheas suas go dtí an murnán agus é san áireamh trí huaire, idir na méara coise freisin, ansin an chlé.';

  @override
  String get wudu10T => 'Dua tar éis wudu';

  @override
  String get wudu10B => 'Tabhair finné agus iarr ar Allah tú a ghlanadh.';

  @override
  String get salah1T => 'Tabhair aghaidh ar an Qibla';

  @override
  String get salah1B =>
      'Seas os comhair na Qibla agus wudu déanta agat agus déan rún na paidre i do chroí.';

  @override
  String get salah2T => 'Takbir tosaigh';

  @override
  String get salah2B => 'Tóg do lámha agus abair Allahu Akbar chun tosú.';

  @override
  String get salah3T => 'Ag seasamh agus ag aithris';

  @override
  String get salah3B =>
      'Cuir an lámh dheas thar an lámh chlé. Aithris Surah Al-Fatiha, ansin surah eile nó roinnt ayah.';

  @override
  String get salah4T => 'Ag cromadh (rukoo)';

  @override
  String get salah4B =>
      'Abair Allahu Akbar agus crom agus do dhroim díreach, do lámha ar na glúine.';

  @override
  String get salah5T => 'Ag éirí ón rukoo';

  @override
  String get salah5B =>
      'Éirigh ina sheasamh agus an chéad fhrása á rá agat, ansin an dara ceann nuair atá tú díreach.';

  @override
  String get salah6T => 'Ag géilleadh go talamh (sujood)';

  @override
  String get salah6B =>
      'Abair Allahu Akbar agus géill go talamh ar an éadan agus an tsrón, an dá bhosa, an dá ghlúin agus na méara coise.';

  @override
  String get salah7T => 'Ag suí idir na sujood';

  @override
  String get salah7B =>
      'Abair Allahu Akbar, suigh go hachomair, ansin déan an dara sujood ar an mbealach céanna. Comhlánaíonn sin rak\'ah amháin.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Tar éis gach dara rak\'ah, suigh agus aithris an tashahhud.';

  @override
  String get salah9T => 'Beannachtaí ar an Fáidh';

  @override
  String get salah9B =>
      'Sa suí deiridh, tar éis an tashahhud, seol beannachtaí ar an bhFáidh ﷺ.';

  @override
  String get salah10T => 'Salam deiridh';

  @override
  String get salah10B =>
      'Cas d\'aghaidh ar dheis agus ansin ar chlé, ag rá As-salamu alaykum wa rahmatullah gach uair.';

  @override
  String get salahRakahs =>
      'Rak\'ah éigeantacha: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer déanta';
  }

  @override
  String get prayerDoneAccept => 'Go nglacfadh Allah le do ghuí';

  @override
  String prayerDoneToday(int count) {
    return 'Inniu: $count/5 paidir';
  }

  @override
  String get prayerDoneAllFive => 'Gach ceann de na cúig phaidir déanta inniu!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Lean ar aghaidh';

  @override
  String get prayerDoneDouble => 'x2 · Féach ar fógra';

  @override
  String get prayerDoneDoubled => 'Dúbailte!';

  @override
  String get alarmStop => 'STOP';

  @override
  String get alarmSwipeHint => 'Scrios suas nó síos chun stopadh';

  @override
  String get alarmOpenApp => 'Oscail an aip';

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
  String get splashAdsNotice => 'D\'fhéadfadh fógraí a bheith sa ghníomh seo';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Tar éis $fajr agus tar éis $asr';
  }

  @override
  String get azkarDoneToday => 'Déanta inniu';

  @override
  String get skinsTitle => 'Craicinn';

  @override
  String get skinsSettingsSubtitle => 'Craicinn aipe agus coirníní tasbih';

  @override
  String get skinsTabApp => 'Craiceann aipe';

  @override
  String get skinsTabBeads => 'Coirníní tasbih';

  @override
  String get skinEmerald => 'Smaragaid';

  @override
  String get skinEmeraldDesc => 'Smaragaid dhomhain le hór mín';

  @override
  String get skinDesert => 'Clapsholas na Fásaigh';

  @override
  String get skinDesertDesc => 'Gaineamh te, solas ómra, dumhcha';

  @override
  String get skinMedina => 'Oíche Medina';

  @override
  String get skinMedinaDesc => 'Indigo meán oíche, corrán agus réaltaí';

  @override
  String get skinAndalus => 'Rúibín Andalus';

  @override
  String get skinAndalusDesc => 'Burgúin agus ór rósach faoi áirsí crú capaill';

  @override
  String get skinIsfahan => 'Tíleanna Isfahan';

  @override
  String get skinIsfahanDesc => 'Tíleadh turcóis le réaltaí ocht bpointe';

  @override
  String get skinAmethyst => 'Aimitist';

  @override
  String get skinAmethystDesc => 'Oíche chorcra le ciorcail fhite';

  @override
  String get skinOnyxGold => 'Oiniocs agus ór';

  @override
  String get skinOnyxGoldDesc =>
      'Dubh sciathánach, laitíse agus fráma óir ghlain';

  @override
  String get skinRamadan => 'Oíche Ramadan';

  @override
  String get skinRamadanDesc =>
      'Gorm ríoga, laindéir órga, cruinneacháin agus corrán';

  @override
  String get beadWood => 'Adhmad agar';

  @override
  String get beadJade => 'Seád glas';

  @override
  String get beadOnyx => 'Oiniocs dhubh';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Carneoil dhearg';

  @override
  String get beadPearl => 'Péarla';

  @override
  String get beadAmethyst => 'Aimitist';

  @override
  String get beadTurquoise => 'Turcóis';

  @override
  String get beadTigersEye => 'Súil tíogair';

  @override
  String get beadGolden => 'Filigrí órga';

  @override
  String get skinInUse => 'In úsáid';

  @override
  String get skinApply => 'Cuir i bhfeidhm';

  @override
  String get skinFree => 'Saor in aisce';

  @override
  String get skinLocked => 'Faoi ghlas';

  @override
  String skinUnlockHasanat(String count) {
    return 'Sroich $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Sroich $count dhikr';
  }

  @override
  String get skinWatchAd => 'Féach ar fhógra: bain triail as ar feadh 3 lá';

  @override
  String get skinPremiumOnly => 'Premium amháin';

  @override
  String get skinGetPremium => 'Díghlasáil go brách le Premium';

  @override
  String get skinAdNotReady =>
      'Níl an fógra réidh fós. Bain triail eile as i gceann nóiméid.';

  @override
  String skinUnlockedToast(String name) {
    return '$name díghlasáilte!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Do Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Do dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Roghnaigh coirníní';

  @override
  String skinTrialLeft(String time) {
    return 'Triail · $time fágtha';
  }

  @override
  String skinTrialToast(String name) {
    return '$name díghlasáilte ar feadh 3 lá';
  }

  @override
  String get skinRamadanFreeHint => 'Saor in aisce gach Ramadan';

  @override
  String get skinsTabFrames => 'Frámaí';

  @override
  String get frameHint =>
      'Fráma timpeall ar theideal na sura. Saor in aisce ar fad.';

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
  String get frameNone => 'Gan fráma';

  @override
  String get frameCartouche => 'Cartúis';

  @override
  String get frameClassic => 'Ór clasaiceach';

  @override
  String get frameMihrab => 'Áirse mihrab';

  @override
  String get frameOttoman => 'Otamánach';

  @override
  String get frameStar => 'Ceann réaltógach';

  @override
  String get frameVine => 'Scrolla fíniúna';

  @override
  String get frameBeads => 'Imeall péarlaí';

  @override
  String get frameRoyal => 'Coróin ríoga';

  @override
  String get notificationPermissionNeeded =>
      'Ceadaigh fógraí sna Socruithe chun an meabhrúchán seo a fháil.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Téamaí agus coirníní nua: bain triail as gach ceann saor in aisce ar feadh 7 lá. $time fágtha';
  }

  @override
  String get newBadge => 'NUA';

  @override
  String get iapSuccessTitle => 'Ceannach críochnaithe';

  @override
  String iapSuccessBody(String product) {
    return 'Is leatsa $product anois. Go raibh maith agat as tacú leis an aip!';
  }

  @override
  String get iapRestoredTitle => 'Ceannach athchóirithe';

  @override
  String iapRestoredBody(String product) {
    return 'Tá $product gníomhach arís ar an ngléas seo.';
  }

  @override
  String get iapFailedTitle => 'Níor éirigh leis an gceannach';

  @override
  String get iapFailedBody =>
      'Níor ghearr muid aon táille ort. Seiceáil do cheangal agus do mhodh íocaíochta, ansin bain triail eile as.';

  @override
  String get iapUnlockSkins => 'Gach téama agus coirníní tasbih díghlasáilte';

  @override
  String get iapChooseTheme => 'Roghnaigh téama';

  @override
  String get hifzGuide =>
      'Tapáil anseo le foghlaim de ghlanmheabhair: athdhéan na véarsaí agus folaigh an téacs chun tú féin a thástáil';

  @override
  String get gotIt => 'Tuigim';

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
  String get alarmVibrateOnly => 'Crith amháin don phaidir seo';

  @override
  String get prayerAlertQuestion =>
      'Conas ar chóir amanna urnaí a chur in iúl duit?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Is féidir é seo a athrú do gach paidir ar an scáileán baile.';

  @override
  String get inviteFriends => 'Tabhair cuireadh do chairde';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Faigh $points pointe gach lá a dtugann tú cuireadh';
  }

  @override
  String get inviteSheetTitle => 'Tabhair cuireadh do chairde, tuill pointí';

  @override
  String get inviteRewardYou => 'Tusa, uair sa lá';

  @override
  String get inviteRewardFriend => 'Do chara, nuair a shuiteálann siad é';

  @override
  String get inviteDoneToday => 'Faighte inniu, fill ar ais amárach';

  @override
  String get inviteSheetBody =>
      'Roinn Quran Pro ionas nach gcailleann do chairde paidir riamh. Díghlasálann pointí téamaí agus coirníní tasbih.';

  @override
  String get inviteShareButton => 'Roinn nasc cuiridh';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Úsáidim Quran Pro le haghaidh amanna urnaí le adhan, Qibla agus an Quran. Suiteáil é le mo nasc agus faigh $points pointe saor in aisce: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Bronntanas fáilte ó do chara';

  @override
  String get pointsTaskInvite => 'Tabhair cuireadh do chara';

  @override
  String get appNewsSetting => 'Nuacht na haipe';

  @override
  String get appNewsSettingSubtitle =>
      'Nuashonruithe agus meabhrúcháin ó am go ham';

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
