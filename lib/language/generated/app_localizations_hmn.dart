// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hmong Mong (`hmn`).
class AppLocalizationsHmn extends AppLocalizations {
  AppLocalizationsHmn([String locale = 'hmn']) : super(locale);

  @override
  String get week => 'Lim Tiam';

  @override
  String get month => 'Lub Hlis';

  @override
  String get lifetime => 'Ib Sim Neej';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'So koj tes haujlwm ib pliag thiab siv sijhawm rau Allah.';

  @override
  String get prayerAlarmDefaultName => 'Kev Thov';

  @override
  String productUnavailable(Object id) {
    return 'Khoom $id tsis muaj yuav tau.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Yuav $productId tiav lawm!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Kev yuav $productId rov qab lawm!';
  }

  @override
  String daysCount(Object count) {
    return '$count Hnub';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'TOM NTEJ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Deb ntawm Mecca: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Ceeb toom kuv tom qab $minutes feeb';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Txog sijhawm thov $prayerName lawm';
  }

  @override
  String roundValue(Object round) {
    return 'Ncig: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Xaiv $language lawm';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Nplooj $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Ayah $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ayah';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah Lej Zauv: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current ntawm $total Ayah';
  }

  @override
  String get selectSurah => 'Xaiv Surah';

  @override
  String get meccan => 'MECCAN';

  @override
  String get medinan => 'MEDINAN';

  @override
  String levelNumber(Object level) {
    return 'QIB $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 Juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 nplooj';

  @override
  String get text100dhikr => '100 Dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 nplooj';

  @override
  String get text28cclearsky => '28°C - Ntuj Kaj Lug';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 nplooj';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Txog';

  @override
  String get aboutQuranPro => 'Txog Quran Pro';

  @override
  String get activity => 'Kev Nquag';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Kev tshaj tawm tab tom thauj. Thov sim dua tom qab me ntsis.';

  @override
  String get addCustomDhikr => 'Ntxiv dhikr tus kheej';

  @override
  String get addCustomDhikr2 => 'Ntxiv Dhikr Tus Kheej';

  @override
  String get addDhikr => 'Ntxiv Dhikr';

  @override
  String get adjustPosition => 'KHO QHOV CHAW';

  @override
  String get afternoon => 'YAV TAV SU';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'TAW RAU QIBLA LAWM';

  @override
  String get allPraiseIsDueToAllah => 'Txhua qhov kev qhuas yog rau Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Txhua yam tshwj xeeb ntawm tus nqi luv';

  @override
  String get allInOneQuranApp => 'App Qur\'an ua ke tag nrho';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah txaus rau kuv; tsis muaj tswv tsim tsuas yog Nws xwb';

  @override
  String get allahIsTheGreatest => 'Allah loj tshaj plaws';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Tso cai nkag mus rau qhov chaw los yog nias sim dua kom siv tau cov sijhawm pab.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Tso cai ceeb toom kom tau txais cov sijhawm thov thiab cov lus nco txhua hnub.';

  @override
  String get allowTheAppToRunInTheBackground => 'Tso cai rau app khiav tom qab';

  @override
  String get app => 'App';

  @override
  String get arabic => 'Lus Arab';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Nruab Nrab';

  @override
  String get ayah => 'Ayah';

  @override
  String get batteryOptimization => 'Kev Txuag Roj Teeb';

  @override
  String get beautifulWidgets => 'Cov Widget Zoo Nkauj';

  @override
  String get bestValue => 'TSIM NYOG TSHAJ';

  @override
  String get blackOnyx => 'Onyx Dub';

  @override
  String get bookmarks => 'Cov Cim Cia';

  @override
  String get brightIvoryInterface => 'Lub vijtsam kaj xim kaus ntxhw';

  @override
  String get calculatingDistance => 'Tab tom xam kev deb...';

  @override
  String get calibrateYourDirection => 'Kho koj kev taw kom raug';

  @override
  String get cancel => 'Tso Tseg';

  @override
  String get change => 'Hloov';

  @override
  String get changeTasbihMode => 'Hloov hom Tasbih?';

  @override
  String get chooseDhikr => 'Xaiv Dhikr';

  @override
  String get chooseDisplayLanguage => 'Xaiv hom lus siv';

  @override
  String get chooseTheme => 'Xaiv Yam Ntxwv';

  @override
  String get chooseYourPreferredLanguage => 'Xaiv hom lus koj nyiam';

  @override
  String get clickOrSwipeToCount => 'Nias los yog luag kom suav';

  @override
  String get close => 'Kaw';

  @override
  String get closeCustomGoal => 'Kaw lub hom phiaj tus kheej';

  @override
  String get completeAtLeast33Dhikr => 'Ua kom tau tsawg kawg 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Txuas koj lub siab nrog Qur\'an dawb huv.';

  @override
  String get continueReading => 'Nyeem Ntxiv';

  @override
  String get countsPerRound => 'Suav ib ncig';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Sau koj cov hlaws ntsuj plig uas cov kws txawj tsim tau zoo tshaj.';

  @override
  String get current => 'TAM SIM NO';

  @override
  String get current2 => 'Tam Sim No';

  @override
  String get currentLocationToMecca => 'Qhov Chaw Tam Sim No Mus Rau Mecca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Qhov ua tau tam sim no yuav pib dua rau hom tshiab.';

  @override
  String get currentStreak => 'Hnub Sib Law Tam Sim No';

  @override
  String get custom => 'Tus Kheej';

  @override
  String get customDhikr => 'Dhikr tus kheej';

  @override
  String get customGoal => 'Hom Phiaj Tus Kheej';

  @override
  String get customPrayerSounds => 'Suab Thov Tus Kheej';

  @override
  String get dailyGoal => 'Hom Phiaj Txhua Hnub';

  @override
  String get dailyQuests => 'Haujlwm Txhua Hnub';

  @override
  String get dailyQuranReminder => 'Lus nco Qur\'an txhua hnub';

  @override
  String get dailyReminders => 'Lus Nco Txhua Hnub';

  @override
  String get dailyTasbih => 'Tasbih Txhua Hnub';

  @override
  String get dark => 'Tsaus';

  @override
  String get dawn => 'KAJ NTUG';

  @override
  String get debug => 'Kuaj Yuam Kev';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Kev ua dhikr';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'KEV TAW';

  @override
  String get disableBatteryOptimization => 'Kaw Kev Txuag Roj Teeb';

  @override
  String get disableOptimization => 'KAW KEV TXUAG ROJ TEEB';

  @override
  String get distance => 'KEV DEB';

  @override
  String get e => 'HT';

  @override
  String get eGHasbunallah => 'piv txwv. HasbunAllah';

  @override
  String get east => 'Hnub Tuaj';

  @override
  String get enableAutoStart => 'Qhib Kev Pib Cia Li';

  @override
  String get enableNotifications => 'Qhib Kev Ceeb Toom';

  @override
  String get notificationsEnabled => 'Cov ntawv ceeb toom tau qhib';

  @override
  String get enableReminders => 'Qhib Cov Lus Nco';

  @override
  String get english => 'Lus Askiv';

  @override
  String get enterYourName => 'Sau koj lub npe';

  @override
  String get equipped => 'SIV LAWM';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Txhua yam koj xav tau kom nyeem Qur\'an tau zoo dua.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Tswv Yim';

  @override
  String get first => 'Thawj';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Kom raug tshaj plaws, tso koj lub xov tooj tiaj tiaj thiab nyob deb ntawm cov khoom hlau nplaum.';

  @override
  String get free => 'Dawb';

  @override
  String get fullBundle => 'Pob Tag Nrho';

  @override
  String get getAnAdFreeExperienceForever =>
      'Tsis muaj kev tshaj tawm mus ib txhis';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Tau txais lus nco kom nyeem thiab ua tas li.';

  @override
  String get getStarted => 'Pib';

  @override
  String get gloryAndPraiseBeToAllah =>
      'Allah yog tus dawb huv thiab tsim nyog qhuas';

  @override
  String get gloryBeToAllah => 'Allah yog tus dawb huv';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Allah tus Loj Kawg yog tus dawb huv';

  @override
  String get goToHome => 'Mus Rau Tsev';

  @override
  String get goldenEngraved => 'Kub Txaug';

  @override
  String get greenJade => 'Yias Ntsuab';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Nyab Laj';

  @override
  String get haptic => 'Co';

  @override
  String get hasanatHub => 'Chaw Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Tsev';

  @override
  String get howYourDataIsHandled => 'Peb siv koj cov ntaub ntawv li cas';

  @override
  String get iSeekForgivenessFromAllah => 'Kuv thov Allah zam txim rau kuv';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Kuv thov Allah tiv thaiv kuv ntawm Xatas uas raug foom';

  @override
  String get immediateAlerts => 'Ceeb toom tam sim';

  @override
  String get inTheNameOfAllah => 'Ntawm Allah lub npe';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Peb yog Allah tug thiab peb yuav rov mus cuag Nws';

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
  String get keepAdhanAlarmsReliable => 'Kom tswb adhan tso siab tau';

  @override
  String get keepItUpYouReDoingGreat => 'Ua ntxiv mus! Koj ua tau zoo heev.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Kom adhan tso siab tau txawm thaum kaw app lawm.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Hom Lus';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => '7 Hnub Dhau Los';

  @override
  String get later => 'TOM QAB';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Cia peb pib koj txoj kev taug zoo nkauj nrog Qur\'an.';

  @override
  String get letSPersonalizeYourExperience => 'Cia peb kho kom\nhaum koj';

  @override
  String get light => 'Kaj';

  @override
  String get lightMode => 'Hom Kaj';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Mloog los yog nyeem ib nqe Ayah hnub no';

  @override
  String get locating => 'Tab tom nrhiav qhov chaw...';

  @override
  String get location => 'Qhov Chaw';

  @override
  String get locationPermissionsAreDenied => 'Tsis tso cai siv qhov chaw';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Tsis tso cai siv qhov chaw mus tas li.';

  @override
  String get locationServicesAreDisabled => 'Kev pab qhov chaw raug kaw lawm.';

  @override
  String get longestStreak => 'Hnub Sib Law Ntev Tshaj';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Tej zaum tom qab';

  @override
  String get meccaSaudiArabia => 'Mecca, Xaudi Alanpia';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Kuv tus Tswv, thov zam txim thiab hlub tshua';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Kuv tus Tswv, kuv cheem tsum txhua yam zoo uas Koj xa los';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Kuv tus Tswv, thov ntxiv kev txawj ntse rau kuv';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Kuv tus Tswv, ua kom yooj yim thiab tsis txhob ua kom nyuaj';

  @override
  String get n => 'QM';

  @override
  String get nameOptional => 'Npe (Tsis Yuav Tsum)';

  @override
  String get next => 'Tom Ntej';

  @override
  String get nextDhikr => 'Dhikr tom ntej';

  @override
  String get nextPrayer => 'KEV THOV TOM NTEJ';

  @override
  String get night => 'HMO NTUJ';

  @override
  String get nightEmeraldInterface => 'Lub vijtsam hmo ntuj xim ntsuab';

  @override
  String get noBookmarksYet => 'Tseem tsis tau muaj cim cia';

  @override
  String get noon => 'TAV SU';

  @override
  String get north => 'Qaum Teb';

  @override
  String get northeast => 'Qaum Teb Hnub Tuaj';

  @override
  String get northwest => 'Qaum Teb Hnub Poob';

  @override
  String get notificationsAlarm => 'Kev Ceeb Toom & Tswb';

  @override
  String get notificationsForPrayerTimes => 'Ceeb toom rau cov sijhawm thov';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Au Allah, thov foom koob hmoov rau Muhammad';

  @override
  String get oEverLivingOSustainer =>
      'Au Tus Nyob Mus Ib Txhis, Au Tus Tuav Txhua Yam';

  @override
  String get openAutoStart => 'QHIB KEV PIB CIA LI';

  @override
  String get optimizeAdhanPerformance => 'Kho Adhan Kom Ua Haujlwm Zoo';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Peb tus Tswv, thov pub qhov zoo rau peb hauv lub ntiaj teb no';

  @override
  String get page => 'NPLOOJ';

  @override
  String get pearl => 'Hlaws Dawb';

  @override
  String get personalizeYourAdhanNotifications =>
      'Kho koj cov ceeb toom Adhan raws koj siab';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Qhuas Allah, Tus Tswv ntawm txhua lub ntiaj teb';

  @override
  String get prayerAlarms => 'Tswb Kev Thov';

  @override
  String get prayerSchedule => 'Cov Sijhawm Thov';

  @override
  String get prayerTimeNotifications => 'Ceeb toom sijhawm thov';

  @override
  String get prayerTimesAreLoading => 'Cov sijhawm thov tab tom thauj';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Sijhawm Thov, Qibla, nyeem Qur\'an, thiab Tasbih hauv ib tus phooj ywg txhua hnub.';

  @override
  String get prayerQuranQibla => 'KEV THOV • QUR\'AN • QIBLA';

  @override
  String get premiumThemes => 'Yam Ntxwv Tshwj Xeeb';

  @override
  String get preparingYourSpiritualJourney =>
      'Tab tom npaj koj txoj kev ntsuj plig...';

  @override
  String get previousDhikr => 'Dhikr yav dhau';

  @override
  String get privacyChoices => 'Kev xaiv ntiag tug';

  @override
  String get privacyPolicy => 'Txoj Cai Tswj Ntiag Tug';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Nrhiav Qibla';

  @override
  String get qiblaMap => 'Qibla Daim Ntawv Qhia Chaw';

  @override
  String get quran => 'Qur\'an';

  @override
  String get quranPlayback => 'Tso Qur\'an Mloog';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro coj Sijhawm Thov, Qibla, kev nyeem Qur\'an, thiab Tasbih los ua ib tus phooj ywg yooj yim txhua hnub.';

  @override
  String get quranProPreferences => 'Quran Pro cov kev xaiv';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro khaws cov kev xaiv pib thiab kev nce qib rau hauv lub xov tooj no. Tej zaum yuav siv cov ntaub ntawv txheeb kom app ruaj khov thiab zoo dua.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro khaws koj cov Tasbih ua tau rau hauv lub xov tooj no. Tej zaum yuav siv cov ntaub ntawv txheeb kom app ruaj khov thiab khoom zoo dua.';

  @override
  String get quranRecitation => 'Kev Nyeem Qur\'an';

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
  String get rateApp => 'Ntaus nqi rau app';

  @override
  String get rateQuranPro => 'Ntaus Nqi Rau Quran Pro';

  @override
  String get readListen => 'Nyeem & Mloog';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Nyeem Qur\'an nrog cov suab nyeem zoo nkauj.';

  @override
  String get recent => 'Tsis Ntev Los No';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Pom zoo rau Xiaomi, Oppo, Vivo thiab Huawei';

  @override
  String get redCarnelian => 'Carnelian Liab';

  @override
  String get remindMeAt => 'Ceeb Toom Kuv Thaum';

  @override
  String get removeAds => 'Tshem Kev Tshaj Tawm';

  @override
  String get requestingLocationPermission =>
      'Tab tom thov kev tso cai qhov chaw...';

  @override
  String get reset => 'Pib Dua';

  @override
  String get retry => 'Sim Dua';

  @override
  String get returnToCompass => 'Rov Rau Lub Cuab Taw Kev';

  @override
  String get s => 'QB';

  @override
  String get save => 'Khaws';

  @override
  String get saveGoal => 'Khaws Hom Phiaj';

  @override
  String get searchSurahNumberArabic => 'Nrhiav sura, nab npawb, lus Arab...';

  @override
  String get searchSurah => 'Nrhiav Sura...';

  @override
  String get selectLanguage => 'Xaiv Hom Lus';

  @override
  String get selectTheThemeYouLike => 'Xaiv yam ntxwv koj nyiam';

  @override
  String get selectYourBead => 'Xaiv Koj Lub Hlaws';

  @override
  String get shop => 'Khw';

  @override
  String get shopCustomization => 'Khw & Kev Kho';

  @override
  String get sound => 'Suab';

  @override
  String get south => 'Qab Teb';

  @override
  String get southeast => 'Qab Teb Hnub Tuaj';

  @override
  String get southwest => 'Qab Teb Hnub Poob';

  @override
  String get specialOccasionsAndMore => 'Cov hnub tshwj xeeb thiab ntau ntxiv';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Kev ntaus nqi hauv khw yuav txuas thaum daim ntawv teev khoom tiav lawm.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'HNUB POOB QHO';

  @override
  String get supportQuranProOnTheStore => 'Txhawb Quran Pro hauv khw';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Chaw Teeb Tsa Tasbih';

  @override
  String get tellUsWhatToImprove => 'Qhia peb yam yuav tsum kho';

  @override
  String get termsOfUse => 'Cov Cai Siv';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Ua tsaug uas siv Quran Pro. Kev ntaus nqi hauv khw yuav txuas thaum daim ntawv teev khoom hauv khw tiav lawm.';

  @override
  String get thereIsNoDeityExceptAllah =>
      'Tsis muaj tswv tsim tsuas yog Allah xwb';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Tsis muaj hwj chim los yog zog tsuas yog los ntawm Allah xwb';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Qhov no pab peb kho cov lus nco thiab soj koj kev nce qib.';

  @override
  String get tigerSEye => 'Qhov Muag Tsov';

  @override
  String get today => 'Hnub No';

  @override
  String get total => 'Tag Nrho';

  @override
  String get totalHasanat => 'HASANAT TAG NRHO';

  @override
  String get trackProgress => 'Soj Kev Nce Qib';

  @override
  String get trackYourReadingAndAchievements =>
      'Soj koj kev nyeem thiab kev ua tau.';

  @override
  String get tryAgain => 'Sim Dua Ntxiv';

  @override
  String get undo => 'Thim Rov Qab';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Qhib tau txhua yam ntxwv thiab kev kho hauv app';

  @override
  String get usageGuidelines => 'Cov lus qhia siv';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Siv Quran Pro nrog kev hwm rau kev pe hawm, kev kawm, thiab kev ua raws Islam txhua hnub.';

  @override
  String get viewAll => 'Saib Tag Nrho';

  @override
  String get w => 'HP';

  @override
  String get welcome => 'Zoo Siab Txais Tos';

  @override
  String get west => 'Hnub Poob';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Npaj Txhij Lawm!';

  @override
  String get yourProgress => 'Koj Kev Nce Qib';

  @override
  String get continueLabel => 'Txuas Ntxiv';

  @override
  String get amethyst => 'Pob Zeb Paj Yeeb';

  @override
  String get indonesian => 'Lus Indonesia';

  @override
  String get turkish => 'Lus Turkey';

  @override
  String get vietnamese => 'Lus Nyab Laj';

  @override
  String get turquoise => 'Pob Zeb Xiav Ntsuab';

  @override
  String get wood => 'Ntoo';

  @override
  String get left => 'seem';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Tseem muaj siab ntso ntawm koj lub vijtsam tseem ceeb.';

  @override
  String get settings => 'Chaw teeb tsa';

  @override
  String get rounds => 'Zaus';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Ceeb toom thov Vajtswv thiab lub tswb tag vijtsam';

  @override
  String get holyMessage => 'Ceeb toom txhua hnub';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Txhua yam chaw teeb tsa ntawm ib qho chaw';

  @override
  String get aboutQuranProDescription =>
      'Sijhawm thov Vajtswv, Qibla, nyeem Quran thiab Tasbih nyob hauv ib tug phooj ywg txhua hnub.';

  @override
  String get feedbackDescription =>
      'Xa koj cov lus pom zoo rau support@quranpro.app. Koj cov lus qhia pab txhim kho Kev Thov Vajtswv, Quran, Qibla thiab Tasbih.';

  @override
  String get stopAudio => 'Nres suab';

  @override
  String get previousAyah => 'Ayah dhau los';

  @override
  String get nextAyah => 'Ayah tom ntej';

  @override
  String get reminderRing => 'Qhib suab';

  @override
  String get reminderVibrate => 'Tsuas tshee xwb';

  @override
  String get reminderSilent => 'Tua';

  @override
  String get darkMode => 'Hom tsaus';

  @override
  String get unlimited => 'Tsis txwv';

  @override
  String get skip => 'Hla';

  @override
  String get productUnavailableFriendly =>
      'Yam khoom no tsis muaj tam sim no. Thov sim dua tom qab.';

  @override
  String get restorePurchases => 'Rov qab tau kev yuav khoom';

  @override
  String get calibratingCompass =>
      'Tab tom kho… co koj lub xov tooj ua tus lej 8';

  @override
  String get estimatedLocation => 'Qhov chaw kwv yees';

  @override
  String get exploreMore => 'Tshawb nrhiav';

  @override
  String get dailyToolkit => 'Cov cuab yeej Islam txhua hnub';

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
  String get namesOfAllah => '99 Lub Npe ntawm Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Nrhiav npe lossis lub ntsiab lus';

  @override
  String get noNamesFound => 'Tsis pom npe';

  @override
  String get islamicCalendar => 'Hnub Hli Islam';

  @override
  String get hijriCalendarSubtitle => 'Hnub Hijri thiab cov xwm txheej Islam';

  @override
  String get upcomingIslamicEvents => 'Cov xwm txheej tom ntej';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nyob rau $count hnub',
      one: 'Tag kis',
      zero: 'Hnub no',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Xyoo Tshiab Islam';

  @override
  String get eventAshura => 'Hnub Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra thiab Mi\'raj';

  @override
  String get eventMidShaban => 'Nruab nrab Sha\'ban';

  @override
  String get eventRamadanStart => 'Pib ntawm Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Hnub Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hnub Hijri raug suav (Umm al-Qura) thiab tej zaum txawv ib hnub ntawm koj qhov pom hli tshiab hauv zos.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Cov zoo tshaj plaws hauv nej yog cov neeg uas muaj tus cwj pwm thiab tus cwm pwm zoo tshaj plaws. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah tsis saib nej tus txiaj ntxwv thiab nej cov khoom muaj nqis, tiam sis nws saib nej lub siab thiab nej tej haujlwm. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Tej haujlwm uas Allah hlub tshaj plaws yog cov uas ruaj khov tshaj plaws, txawm yog me me los xij. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Kev siab zoo yog ib lub cim ntawm txoj kev ntseeg, thiab tus uas tsis siab zoo tsis muaj kev ntseeg. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Hais lus zoo los yog nyob ntsiag to. (Bukhari)';

  @override
  String get aboutTagline =>
      'Koj tus phooj ywg txhua hnub rau kev thov Vajtswv, Quran thiab nco txog Allah.';

  @override
  String get aboutFeaturesTitle => 'Muaj dab tsi hauv';

  @override
  String get aboutFeaturePrayerTitle => 'Sijhawm thov Vajtswv & Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Sijhawm raug rau koj qhov chaw, nrog lub tswb Adhan tag vijtsam.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla kev taw qhia';

  @override
  String get aboutFeatureQiblaBody =>
      'Ib lub compass taw rau Kaaba txawm koj nyob qhov twg.';

  @override
  String get aboutFeatureQuranTitle => 'Nyeem Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Tag nrho 114 surah, nrog cov cim kom txuas ntxiv qhov koj nyeem tseg.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih digital';

  @override
  String get aboutFeatureTasbihBody =>
      'Suav koj dhikr nrog ib qho tapping xwb.';

  @override
  String get aboutFeatureNamesTitle => '99 Lub Npe & hnub hli Islam';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, hnub Hijri thiab hnub so Islam.';

  @override
  String get aboutFeatureReminderTitle =>
      'Ceeb toom txhua hnub & kev txuas ntxiv';

  @override
  String get aboutFeatureReminderBody =>
      'Ib zaj hadith txhua hnub thiab kev txuas ntxiv pab koj ua tsis tu ncua.';

  @override
  String get prayerTracker => 'Taug qab Kev Thov Vajtswv';

  @override
  String get prayerTrackerSubtitle =>
      'Cim kev thov Vajtswv thaum thov tag lawm';

  @override
  String prayedToday(int count) {
    return 'Hnub no thov tau $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Cim $prayer tias thov tag lawm';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer tseem tsis tau pib';
  }

  @override
  String get tapTimelineToMark => 'Kov lub sijhawm thov Vajtswv kom cim';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer cim tias thov tag lawm (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Txuas ntxiv $count hnub',
      one: 'Txuas ntxiv 1 hnub',
      zero: 'Tseem tsis muaj kev txuas ntxiv',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Ua tiav';

  @override
  String get totalPrayersLogged => 'Kev thov Vajtswv sau tseg';

  @override
  String get todayPrayers => 'Hnub no';

  @override
  String get fullDayStreakHint =>
      'Kev txuas ntxiv suav cov hnub uas cim tag nrho tsib zaug thov Vajtswv.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Tsom ntsoov rau koj txoj kev pe hawm, tsis muaj xov tooj tshaj tawm.';

  @override
  String get paywallChoosePlan => 'Xaiv koj txoj kev npaj';

  @override
  String paywallContinue(String price) {
    return 'Txuas ntxiv · $price';
  }

  @override
  String get paywallOneTimeNote =>
      'Them ib zaug xwb. Tsis yog kev sau npe tas li.';

  @override
  String get paywallBenefitNoAds =>
      'Tsis muaj xov tooj tshaj tawm ntawm txhua lub vijtsam';

  @override
  String get paywallBenefitFocus =>
      'Nyeem Quran thiab thov Vajtswv tsis muaj kev cuam tshuam';

  @override
  String get paywallBenefitLifetime => 'Them ib zaug, khaws mus ib txhis';

  @override
  String get paywallBenefitSupport =>
      'Txhawb nqa Quran Pro cov kev hloov tshiab yav tom ntej';

  @override
  String get paywallLifetime => 'Tas mus li';

  @override
  String get periodModeTitle => 'Hom coj khaub ncaws';

  @override
  String get periodModeOff =>
      'Nres taug qab rau cov hnub uas koj tsis thov Vajtswv. Koj txoj kev txuas ntxiv tseem nyob.';

  @override
  String periodModeOn(String date) {
    return 'Qhib txij li $date. Cov hnub no tsis ua rau koj txoj kev txuas ntxiv tawg.';
  }

  @override
  String get periodExcusedDay => 'Zam';

  @override
  String get periodLongPressHint =>
      'Nias ntev rau ib hnub kom cim tias yog hnub zam.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Hnub Friday: npaj rau Jumu\'ah thiab nyeem Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Ceeb toom hnub Friday';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah thiab Surah Al-Kahf, hnub Friday 10:00';

  @override
  String get azkarMorning => 'Azkar sawv ntxov';

  @override
  String get azkarEvening => 'Azkar yav tsaus ntuj';

  @override
  String get azkarMorningReminderBody =>
      'Pib koj hnub nrog kev nco txog sawv ntxov.';

  @override
  String get azkarEveningReminderBody =>
      'Lub sijhawm rau kev nco txog yav tsaus ntuj.';

  @override
  String get azkarReminderSetting => 'Ceeb toom Azkar';

  @override
  String get azkarReminderSettingSubtitle =>
      'Sawv ntxov 7:00 thiab yav tsaus ntuj 17:00';

  @override
  String get islamicRemindersChannel => 'Ceeb toom Islam';

  @override
  String get addHomeWidget => 'Ntxiv widget rau lub vijtsam tseem ceeb';

  @override
  String get addHomeWidgetSubtitle =>
      'Kev thov Vajtswv tom ntej thiab suav rov qab saib sai';

  @override
  String get addHomeWidgetUnsupported =>
      'Koj lub launcher tsis tuaj yeem ntxiv widget los ntawm app. Nias ntev lub vijtsam tseem ceeb, qhib Widgets thiab xaiv Quran Pro.';

  @override
  String get countdownNotification => 'Suav rov qab hauv kev ceeb toom';

  @override
  String get countdownNotificationSubtitle =>
      'Khaws kev thov Vajtswv tom ntej thiab lub sijhawm seem hauv kab ceeb toom';

  @override
  String get azkarTitle => 'Dua & Azkar';

  @override
  String get azkarSubtitle =>
      'Kev nco txog txhua hnub los ntawm Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Rov ua $count×';
  }

  @override
  String get azkarTapToCount => 'Tap daim npav kom suav';

  @override
  String get azkarDone => 'Tiav';

  @override
  String get azkarAllDone => 'Tiav tag lawm. Allah yuav txais nws ntawm koj.';

  @override
  String get azkarReset => 'Pib dua';

  @override
  String azkarSource(String source) {
    return 'Qhov chaw: $source';
  }

  @override
  String get azkarCatMorning => 'Sawv ntxov';

  @override
  String get azkarCatEvening => 'Yav tsaus ntuj';

  @override
  String get azkarCatAfterPrayer => 'Tom qab thov Vajtswv';

  @override
  String get azkarCatSleep => 'Ua ntej pw';

  @override
  String get azkarCatWaking => 'Thaum sawv';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Tsev teev ntuj';

  @override
  String get azkarCatHome => 'Tawm thiab nkag hauv tsev';

  @override
  String get azkarCatFood => 'Noj mov';

  @override
  String get azkarCatTravel => 'Mus ncig';

  @override
  String get azkarCatDistress => 'Txhawj xeeb & kev nyuaj siab';

  @override
  String get azkarCatForgiveness => 'Thov kev zam txim';

  @override
  String get azkarCatPraise => 'Qhuas Allah';

  @override
  String get widgetPromptTitle =>
      'Sijhawm thov Vajtswv ntawm koj lub vijtsam tseem ceeb';

  @override
  String get widgetPromptBody =>
      'Saib kev thov Vajtswv tom ntej thiab suav rov qab ncaj qha yam tsis tas qhib app.';

  @override
  String get widgetPromptAdd => 'Ntxiv widget';

  @override
  String get widgetPromptLater => 'Tej zaum tom qab';

  @override
  String get khatmTitle => 'Khatm kev npaj';

  @override
  String get khatmSubtitle => 'Nyeem tag nrho Quran raws sijhawm';

  @override
  String get khatmChoosePlan => 'Nyeem Quran tag hauv';

  @override
  String khatmDays(int days) {
    return '$days hnub';
  }

  @override
  String get khatmStart => 'Pib txoj kev npaj';

  @override
  String get khatmToday => 'Kev nyeem hnub no';

  @override
  String khatmPages(int from, int to) {
    return 'Nplooj $from – $to';
  }

  @override
  String get khatmMarkDone => 'Kuv nyeem hnub no ib feem tag lawm';

  @override
  String get khatmTodayDone => 'Hnub no ib feem tiav lawm';

  @override
  String khatmProgress(int page) {
    return '$page / 604 nplooj';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Seem $days hnub';
  }

  @override
  String get khatmCurrentPage => 'Nplooj nyeem lawm';

  @override
  String get khatmFinished => 'Koj nyeem Quran tag lawm! Allah yuav txais nws.';

  @override
  String get khatmStartAgain => 'Pib khatm tshiab';

  @override
  String khatmCompleted(int count) {
    return 'Khatm tiav: $count';
  }

  @override
  String get khatmChangePlan => 'Hloov txoj kev npaj';

  @override
  String get qadaTitle => 'Kev thov Vajtswv Qada';

  @override
  String get qadaSubtitle =>
      'Taug qab kev thov Vajtswv uas tsis tau ua kom them rov qab';

  @override
  String qadaOwedTotal(int count) {
    return '$count zaug thov Vajtswv yuav them rov qab';
  }

  @override
  String qadaMadeUp(int count) {
    return 'Them rov qab $count';
  }

  @override
  String get qadaMakeUp => 'Them rov qab ib zaug';

  @override
  String get qadaEstimate => 'Ntxiv hnub uas tsis tau ua';

  @override
  String get qadaEstimateHint => 'Ntxiv ib zaug rau txhua hnub';

  @override
  String get qadaDaysField => 'Hnub';

  @override
  String get qadaAdd => 'Ntxiv';

  @override
  String khatmPerDay(int pages) {
    return 'Kwv yees $pages nplooj ib hnub';
  }

  @override
  String get zakatTitle => 'Zakat tus suav';

  @override
  String get zakatSubtitle => '2.5% ntawm cov nyiaj khaws dhau nisab';

  @override
  String get zakatAssets => 'Yam koj muaj';

  @override
  String get zakatCash => 'Nyiaj ntsuab & nyiaj hauv tsev txhab nyiaj';

  @override
  String get zakatGoldGrams => 'Kub (grams)';

  @override
  String get zakatSilverGrams => 'Nyiaj (grams)';

  @override
  String get zakatInvestments => 'Kev nqis peev & khoom lag luam';

  @override
  String get zakatReceivables => 'Nyiaj lwm tus tshuav koj';

  @override
  String get zakatDebts => 'Nuj nqis yuav tsum them tam sim no';

  @override
  String get zakatPrices => 'Nqe hnub no (ib gram)';

  @override
  String get zakatGoldPrice => 'Nqe kub';

  @override
  String get zakatSilverPrice => 'Nqe nyiaj';

  @override
  String get zakatNisabBasis => 'Nisab raws li';

  @override
  String get zakatGoldNisab => 'Kub (85 g)';

  @override
  String get zakatSilverNisab => 'Nyiaj (595 g)';

  @override
  String get zakatNetWealth => 'Cov nyiaj txiag yuav them zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat yuav tsum them';

  @override
  String get zakatBelowNisab => 'Qis dua nisab: tsis tas them zakat.';

  @override
  String get zakatNeedPrice => 'Sau nqe kub lossis nyiaj kom suav nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat yuav tsum them rau cov nyiaj txiag uas khaws tau ib xyoos hli puv. Rau cov rooj plaub tshwj xeeb, nug ib tug kws tshawb fawb.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, iftar thiab koj kev yoo mov';

  @override
  String ramadanDaysUntil(int days) {
    return '$days hnub txog Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Hnub $day ntawm Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor xaus';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Txog iftar';

  @override
  String get ramadanUntilSuhoor => 'Txog thaum suhoor xaus';

  @override
  String get ramadanFastLog => 'Kuv txoj kev yoo mov';

  @override
  String ramadanFastCount(int count, int total) {
    return 'Yoo mov $count / $total hnub';
  }

  @override
  String get ramadanFastHint => 'Tap ib hnub kom cim tias yoo mov lawm.';

  @override
  String get ramadanSuhoorReminder => 'Ceeb toom Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 feeb ua ntej Fajr, thaum Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Lub sijhawm noj suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr yog $time. Noj thiab haus ua ntej lub sijhawm ntawd.';
  }

  @override
  String get ramadanNeedLocation =>
      'Yuav tsum muaj sijhawm thov Vajtswv rau suhoor thiab iftar.';

  @override
  String get ramadanDuaIftar => 'Dua thaum iftar';

  @override
  String get azkarCatIftar => 'Rhuav kev yoo mov';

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
  String get verseOfTheDay => 'Ayah ntawm hnub';

  @override
  String get shortcutsNow => 'Tam sim no';

  @override
  String get shortcutKhatmToday => 'Nyeem Quran hnub no';

  @override
  String get shortcutStartKhatm => 'Npaj ib qho khatm';

  @override
  String get hifzTitle => 'Kawm ntawv';

  @override
  String get hifzSubtitle => 'Rov hais ayah kom nco';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Rov hais txhua ayah';

  @override
  String get hifzRounds => 'Rov hais tag nrho';

  @override
  String get hifzEndless => 'Txog thaum kuv nres';

  @override
  String get hifzHideText => 'Zais cov ntawv Arabic';

  @override
  String get hifzHideTextHint =>
      'Tap ib qho ayah kom tshawb xyuas koj tus kheej';

  @override
  String get hifzStart => 'Pib kawm ntawv';

  @override
  String get hifzStop => 'Nres';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · zaus $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Phau qhia Wudu & Salah';

  @override
  String get guideSubtitle => 'Kauj ruam zuj zus';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Raws li kev coj ua Sunni feem ntau. Qee yam txawv ntawm cov tsev kawm; ua raws li koj tau kawm.';

  @override
  String guideStep(int n) {
    return 'Kauj ruam $n';
  }

  @override
  String get wudu1T => 'Lub hom phiaj thiab Bismillah';

  @override
  String get wudu1B =>
      'Npaj siab hauv koj lub plawv ua wudu, ces hais Bismillah.';

  @override
  String get wudu2T => 'Ntxuav tes';

  @override
  String get wudu2B =>
      'Ntxuav ob txhais tes mus txog dab teg peb zaug, thiab nruab nrab ntawm tus ntiv tes.';

  @override
  String get wudu3T => 'Ntxuav qhov ncauj';

  @override
  String get wudu3B =>
      'Muab dej rau hauv qhov ncauj, ntxhov thiab nthuav tawm, peb zaug.';

  @override
  String get wudu4T => 'Ntxuav qhov ntswg';

  @override
  String get wudu4B =>
      'Rub dej rau hauv qhov ntswg nrog txhais tes sab xis thiab tshuab tawm nrog sab laug, peb zaug.';

  @override
  String get wudu5T => 'Ntxuav lub ntsej muag';

  @override
  String get wudu5B =>
      'Ntxuav tag nrho lub ntsej muag, txij hauv plaub hau mus txog puab tsaig thiab ntawm pob ntseg mus rau pob ntseg, peb zaug.';

  @override
  String get wudu6T => 'Ntxuav caj npab';

  @override
  String get wudu6B =>
      'Ntxuav caj npab sab xis txij ntiv tes mus txog xub pwg ncaj suav nrog, peb zaug, ces sab laug.';

  @override
  String get wudu7T => 'Ntsiav taub hau';

  @override
  String get wudu7B =>
      'Nrog tes ntub, so taub hau txij pem hauv ntej mus rau tom qab thiab rov qab, ib zaug.';

  @override
  String get wudu8T => 'Ntsiav pob ntseg';

  @override
  String get wudu8B =>
      'So sab hauv pob ntseg nrog tus ntiv tes taw thiab sab nraum nrog tus ntiv tes xoo, ib zaug.';

  @override
  String get wudu9T => 'Ntxuav taw';

  @override
  String get wudu9B =>
      'Ntxuav taw sab xis mus txog pob taws suav nrog, peb zaug, thiab nruab nrab ntawm tus ntiv taw, ces taw sab laug.';

  @override
  String get wudu10T => 'Dua tom qab wudu';

  @override
  String get wudu10B => 'Ua timkhawv thiab thov Allah ntxuav koj kom huv.';

  @override
  String get salah1T => 'Tig mus rau Qibla';

  @override
  String get salah1B =>
      'Sawv tig mus rau Qibla nrog wudu thiab npaj siab hauv koj lub plawv rau kev thov Vajtswv.';

  @override
  String get salah2T => 'Takbir pib';

  @override
  String get salah2B => 'Tsa tes thiab hais Allahu Akbar kom pib.';

  @override
  String get salah3T => 'Sawv thiab nyeem';

  @override
  String get salah3B =>
      'Muab txhais tes xis tso saum sab laug. Nyeem Surah Al-Fatiha, ces lwm surah lossis qee ayah.';

  @override
  String get salah4T => 'Khoov (rukoo)';

  @override
  String get salah4B =>
      'Hais Allahu Akbar thiab khoov nrog nraub qaum ncaj thiab tes tso rau ntawm hauv caug.';

  @override
  String get salah5T => 'Sawv ntawm rukoo';

  @override
  String get salah5B =>
      'Sawv ntsug thaum hais kab lus thawj zaug, ces zaum ob thaum sawv ncaj.';

  @override
  String get salah6T => 'Poob siab (sujood)';

  @override
  String get salah6B =>
      'Hais Allahu Akbar thiab poob siab nrog pliab hauv ntej thiab qhov ntswg, ob txhais tes, ob lub hauv caug thiab cov ntiv taw.';

  @override
  String get salah7T => 'Zaum nruab nrab ntawm sujood';

  @override
  String get salah7B =>
      'Hais Allahu Akbar, zaum luv luv, ces ua sujood zaum ob ib yam. Qhov ntawd ua tiav ib rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Tom qab txhua rak\'ah thib ob, zaum thiab nyeem tashahhud.';

  @override
  String get salah9T => 'Foom koob hmoov rau tus Yaj Saub';

  @override
  String get salah9B =>
      'Thaum zaum zaum kawg, tom qab tashahhud, foom koob hmoov rau tus Yaj Saub ﷺ.';

  @override
  String get salah10T => 'Salam xaus';

  @override
  String get salah10B =>
      'Tig koj lub ntsej muag mus rau sab xis thiab ces sab laug, hais As-salamu alaykum wa rahmatullah txhua zaus.';

  @override
  String get salahRakahs =>
      'Rak\'ah yuav tsum ua: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ua tiav';
  }

  @override
  String get prayerDoneAccept => 'Allah thov txais koj txoj kev thov Vajtswv';

  @override
  String prayerDoneToday(int count) {
    return 'Hnub no: $count/5 zaug thov Vajtswv';
  }

  @override
  String get prayerDoneAllFive => 'Tau thov tag ttsib zaug hnub no!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Mus ntxiv';

  @override
  String get prayerDoneDouble => 'x2 · Saib xov xwm tshaj tawm';

  @override
  String get prayerDoneDoubled => 'Ob npaug lawm!';

  @override
  String get alarmStop => 'Nres';

  @override
  String get alarmSwipeHint => 'Swipe nce los yog nqis kom nres';

  @override
  String get alarmOpenApp => 'Qhib app';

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
  String get splashAdsNotice => 'Qhov kev ua no yuav muaj xov xwm tshaj tawm';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Tom qab $fajr thiab tom qab $asr';
  }

  @override
  String get azkarDoneToday => 'Ua tiav hnub no';

  @override
  String get skinsTitle => 'Daim ntawv npog';

  @override
  String get skinsSettingsSubtitle => 'Daim ntawv npog app thiab tasbih hlaws';

  @override
  String get skinsTabApp => 'Daim ntawv npog app';

  @override
  String get skinsTabBeads => 'Tasbih hlaws';

  @override
  String get skinEmerald => 'Emerald';

  @override
  String get skinEmeraldDesc => 'Emerald ntsuab tsaus nrog kub mos mos';

  @override
  String get skinDesert => 'Hnub poob suab puam';

  @override
  String get skinDesertDesc => 'Xuab zeb sov, teeb amber, toj xuab zeb';

  @override
  String get skinMedina => 'Hmo Medina';

  @override
  String get skinMedinaDesc => 'Xiav indigo ib nrab hmo, hli thiab hnub qub';

  @override
  String get skinAndalus => 'Andalus Ruby';

  @override
  String get skinAndalusDesc =>
      'Liab burgundy thiab kub rose hauv qab lub qhov rooj nkhaus';

  @override
  String get skinIsfahan => 'Isfahan vuas';

  @override
  String get skinIsfahanDesc => 'Vuas turquoise nrog hnub qub yim lub kaum';

  @override
  String get skinAmethyst => 'Amethyst';

  @override
  String get skinAmethystDesc =>
      'Hmo ntshav xim av nrog cov voj voog sib txuas';

  @override
  String get skinOnyxGold => 'Onyx thiab Kub';

  @override
  String get skinOnyxGoldDesc =>
      'Dub ci ntsa iab, kub tshiab lattice thiab thav';

  @override
  String get skinRamadan => 'Hmo Ramadan';

  @override
  String get skinRamadanDesc =>
      'Xiav huab tais, teeb kub, lub tsev dome thiab hli';

  @override
  String get beadWood => 'Agarwood';

  @override
  String get beadJade => 'Jade ntsuab';

  @override
  String get beadOnyx => 'Onyx dub';

  @override
  String get beadLapis => 'Lapis Lazuli';

  @override
  String get beadCarnelian => 'Carnelian liab';

  @override
  String get beadPearl => 'Pearl';

  @override
  String get beadAmethyst => 'Amethyst';

  @override
  String get beadTurquoise => 'Turquoise';

  @override
  String get beadTigersEye => 'Tiger\'s Eye';

  @override
  String get beadGolden => 'Kub filigree';

  @override
  String get skinInUse => 'Tab tom siv';

  @override
  String get skinApply => 'Siv';

  @override
  String get skinFree => 'Pub dawb';

  @override
  String get skinLocked => 'Xauv';

  @override
  String skinUnlockHasanat(String count) {
    return 'Mus txog $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Mus txog $count dhikr';
  }

  @override
  String get skinWatchAd => 'Saib xov tooj: sim 3 hnub';

  @override
  String get skinPremiumOnly => 'Premium xwb';

  @override
  String get skinGetPremium => 'Qhib mus ib txhis nrog Premium';

  @override
  String get skinAdNotReady =>
      'Xov tooj tseem tsis tau npaj txhij. Thov sim dua tom qab ib pliag.';

  @override
  String skinUnlockedToast(String name) {
    return '$name qhib lawm!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Koj cov Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Koj dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Xaiv hlaws';

  @override
  String skinTrialLeft(String time) {
    return 'Sim · tseem tshuav $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name qhib tau 3 hnub';
  }

  @override
  String get skinRamadanFreeHint => 'Pub dawb txhua Ramadan';

  @override
  String get skinsTabFrames => 'Thav';

  @override
  String get frameHint => 'Thav ib puag ncig surah lub npe. Pub dawb tag nrho.';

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
  String get frameNone => 'Tsis muaj thav';

  @override
  String get frameCartouche => 'Cartouche';

  @override
  String get frameClassic => 'Kub qub';

  @override
  String get frameMihrab => 'Mihrab nkhaus';

  @override
  String get frameOttoman => 'Ottoman';

  @override
  String get frameStar => 'Qhov kawg hnub qub';

  @override
  String get frameVine => 'Nplooj vine';

  @override
  String get frameBeads => 'Ciam teb pearl';

  @override
  String get frameRoyal => 'Kaus mom huab tais';

  @override
  String get notificationPermissionNeeded =>
      'Tso cai xov tooj ceeb toom hauv Chaw Teeb Tsa kom tau txais qhov ceeb toom no.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Cov ntsiab lus thiab hlaws tshiab: sim tag nrho dawb 7 hnub. Tshuav $time';
  }

  @override
  String get newBadge => 'TSHIAB';

  @override
  String get iapSuccessTitle => 'Yuav khoom tiav lawm';

  @override
  String iapSuccessBody(String product) {
    return '$product yog koj li lawm. Ua tsaug uas txhawb nqa app no!';
  }

  @override
  String get iapRestoredTitle => 'Rov qab tau qhov yuav khoom';

  @override
  String iapRestoredBody(String product) {
    return '$product siv tau dua ntawm lub cuab yeej no.';
  }

  @override
  String get iapFailedTitle => 'Yuav khoom tsis tiav';

  @override
  String get iapFailedBody =>
      'Peb tsis tau muab nyiaj tshem tawm ntawm koj. Saib koj qhov kev sib txuas thiab txoj kev them nqi, ces sim dua.';

  @override
  String get iapUnlockSkins =>
      'Tag nrho cov ntsiab lus thiab tasbih hlaws qhib lawm';

  @override
  String get iapChooseTheme => 'Xaiv ib lub ntsiab lus';

  @override
  String get hifzGuide =>
      'Coj ntawm no los cim: rov hais cov ayah thiab muab cov ntawv zais los sim koj tus kheej';

  @override
  String get gotIt => 'Paub lawm';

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
  String get alarmVibrateOnly => 'Tsuas co rau qhov kev thov Vajtswv no';

  @override
  String get prayerAlertQuestion =>
      'Lub sijhawm thov Vajtswv yuav ceeb toom koj li cas?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Koj hloov tau qhov no rau txhua lub sijhawm ntawm nplooj tsev.';

  @override
  String get inviteFriends => 'Caw phooj ywg';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Tau $points Qhab nia txhua hnub koj caw';
  }

  @override
  String get inviteSheetTitle => 'Caw phooj ywg, tau Qhab nia';

  @override
  String get inviteRewardYou => 'Koj, ib hnub ib zaug';

  @override
  String get inviteRewardFriend => 'Koj tus phooj ywg, thaum lawv nruab';

  @override
  String get inviteDoneToday => 'Tau txais hnub no lawm, tag kis rov los';

  @override
  String get inviteSheetBody =>
      'Qhia Quran Pro kom koj cov phooj ywg tsis plam ib zaug thov. Qhab nia qhib cov ntsiab lus thiab cov hlaws Tasbih.';

  @override
  String get inviteShareButton => 'Qhia txuas caw';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Kuv siv Quran Pro rau sijhawm thov nrog adhan, Qibla thiab Qur\'an. Nruab nws nrog kuv txoj txuas thiab tau $points Qhab nia dawb: $link';
  }

  @override
  String get inviteWelcomeTitle =>
      'Khoom plig txais tos los ntawm koj tus phooj ywg';

  @override
  String get pointsTaskInvite => 'Caw ib tug phooj ywg';

  @override
  String get appNewsSetting => 'Xov xwm app';

  @override
  String get appNewsSettingSubtitle =>
      'Kev hloov tshiab thiab lus ceeb toom qee zaus';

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
