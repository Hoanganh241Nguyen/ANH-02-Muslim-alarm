// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get week => 'Nedēļa';

  @override
  String get month => 'Mēnesis';

  @override
  String get lifetime => 'Visu laiku';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Uz brīdi atliec darbu un veltī laiku Allāham.';

  @override
  String get prayerAlarmDefaultName => 'Lūgšana';

  @override
  String productUnavailable(Object id) {
    return 'Produkts $id nav pieejams iegādei.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId iegāde veiksmīga!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId iegāde atjaunota!';
  }

  @override
  String daysCount(Object count) {
    return '$count dienas';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'TUVOJAS: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Attālums līdz Mekai: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Atgādināt pēc $minutes minūtēm';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Ir pienācis $prayerName lūgšanas laiks';
  }

  @override
  String roundValue(Object round) {
    return 'Aplis: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Izvēlēta: $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Džuz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Lappuse $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: $verse. pants';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count panti';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ajas nr.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current no $total ajām';
  }

  @override
  String get selectSurah => 'Izvēlēties sūru';

  @override
  String get meccan => 'MEKĀNAS';

  @override
  String get medinan => 'MEDĪNAS';

  @override
  String levelNumber(Object level) {
    return 'LĪMENIS $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sūra Al-Bakara 2:238)';

  @override
  String get text1juz => '1 džuz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 lappuses';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 lappuses';

  @override
  String get text28cclearsky => '28°C - Skaidras debesis';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 lappuses';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Par lietotni';

  @override
  String get aboutQuranPro => 'Par Quran Pro';

  @override
  String get activity => 'Aktivitāte';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reklāma ielādējas. Lūdzu, pamēģini vēlreiz pēc brīža.';

  @override
  String get addCustomDhikr => 'Pievienot savu dhikr';

  @override
  String get addCustomDhikr2 => 'Pievienot savu dhikr';

  @override
  String get addDhikr => 'Pievienot dhikr';

  @override
  String get adjustPosition => 'PIELĀGOT POZĪCIJU';

  @override
  String get afternoon => 'PĒCPUSDIENA';

  @override
  String get alMasjidAlHaram => 'Al-Masdžid al-Harām';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'VĒRSTS UZ KIBLU';

  @override
  String get allPraiseIsDueToAllah => 'Visa slava pieder Allāham';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Visas premium funkcijas par izdevīgāku cenu';

  @override
  String get allInOneQuranApp => 'Viss vienā Korāna lietotne';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allāhs man ir pietiekams; nav dievības, izņemot Viņu';

  @override
  String get allahIsTheGreatest => 'Allāhs ir Visdižākais';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Atļauj piekļuvi atrašanās vietai vai pieskaries „Atkārtot”, lai izmantotu rezerves grafiku.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Atļauj paziņojumus, lai saņemtu lūgšanu laikus un ikdienas atgādinājumus.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Atļaut lietotnei darboties fonā';

  @override
  String get app => 'Lietotne';

  @override
  String get arabic => 'Arābu';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Vid.';

  @override
  String get ayah => 'Pants';

  @override
  String get batteryOptimization => 'Akumulatora optimizācija';

  @override
  String get beautifulWidgets => 'Skaisti logrīki';

  @override
  String get bestValue => 'IZDEVĪGĀKAIS';

  @override
  String get blackOnyx => 'Melnais onikss';

  @override
  String get bookmarks => 'Grāmatzīmes';

  @override
  String get brightIvoryInterface => 'Gaiša ziloņkaula saskarne';

  @override
  String get calculatingDistance => 'Aprēķina attālumu...';

  @override
  String get calibrateYourDirection => 'Kalibrē virzienu';

  @override
  String get cancel => 'Atcelt';

  @override
  String get change => 'Mainīt';

  @override
  String get changeTasbihMode => 'Mainīt tasbiha režīmu?';

  @override
  String get chooseDhikr => 'Izvēlies dhikr';

  @override
  String get chooseDisplayLanguage => 'Izvēlies attēlošanas valodu';

  @override
  String get chooseTheme => 'Izvēlies motīvu';

  @override
  String get chooseYourPreferredLanguage => 'Izvēlies vēlamo valodu';

  @override
  String get clickOrSwipeToCount => 'Pieskaries vai velc, lai skaitītu';

  @override
  String get close => 'Aizvērt';

  @override
  String get closeCustomGoal => 'Aizvērt pielāgoto mērķi';

  @override
  String get completeAtLeast33Dhikr => 'Pabeidz vismaz 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Savieno savu sirdi ar Svēto Korānu.';

  @override
  String get continueReading => 'Turpināt lasīšanu';

  @override
  String get countsPerRound => 'Skaitījumi vienā aplī';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Papildini savu kolekciju ar meistarīgi darinātiem garīgiem dārgakmeņiem.';

  @override
  String get current => 'PAŠREIZĒJAIS';

  @override
  String get current2 => 'Pašreizējais';

  @override
  String get currentLocationToMecca =>
      'No pašreizējās atrašanās vietas līdz Mekai';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Pašreizējais progress tiks atiestatīts jaunajam režīmam.';

  @override
  String get currentStreak => 'Pašreizējā sērija';

  @override
  String get custom => 'Pielāgots';

  @override
  String get customDhikr => 'Pielāgots dhikr';

  @override
  String get customGoal => 'Pielāgots mērķis';

  @override
  String get customPrayerSounds => 'Pielāgotas lūgšanu skaņas';

  @override
  String get dailyGoal => 'Dienas mērķis';

  @override
  String get dailyQuests => 'Dienas uzdevumi';

  @override
  String get dailyQuranReminder => 'Ikdienas Korāna atgādinājums';

  @override
  String get dailyReminders => 'Ikdienas atgādinājumi';

  @override
  String get dailyTasbih => 'Ikdienas tasbihs';

  @override
  String get dark => 'Tumšs';

  @override
  String get dawn => 'RĪTAUSMA';

  @override
  String get debug => 'Atkļūdošana';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Dhikr aktivitāte';

  @override
  String get dhuAlHijjah => 'Zu al-Hidža';

  @override
  String get dhuAlQadah => 'Zu al-Kada';

  @override
  String get dhuhr => 'Zuhr';

  @override
  String get direction => 'VIRZIENS';

  @override
  String get disableBatteryOptimization => 'Atspējot akumulatora optimizāciju';

  @override
  String get disableOptimization => 'ATSPĒJOT OPTIMIZĀCIJU';

  @override
  String get distance => 'ATTĀLUMS';

  @override
  String get e => 'A';

  @override
  String get eGHasbunallah => 'piem. HasbunAllah';

  @override
  String get east => 'Austrumi';

  @override
  String get enableAutoStart => 'Iespējot automātisko palaišanu';

  @override
  String get enableNotifications => 'Iespējot paziņojumus';

  @override
  String get notificationsEnabled => 'Paziņojumi ieslēgti';

  @override
  String get enableReminders => 'Iespējot atgādinājumus';

  @override
  String get english => 'Angļu';

  @override
  String get enterYourName => 'Ievadi savu vārdu';

  @override
  String get equipped => 'IZVĒLĒTS';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Viss nepieciešamais labākai Korāna pieredzei.';

  @override
  String get fajr => 'Fadžr';

  @override
  String get feedback => 'Atsauksmes';

  @override
  String get first => 'Pirmais';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Visprecīzākajam rezultātam turi tālruni horizontāli un prom no magnētiskiem priekšmetiem.';

  @override
  String get free => 'Bez maksas';

  @override
  String get fullBundle => 'Pilnā pakete';

  @override
  String get getAnAdFreeExperienceForever => 'Lieto bez reklāmām mūžīgi';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Saņem atgādinājumus lasīt un saglabā regularitāti.';

  @override
  String get getStarted => 'Sākt';

  @override
  String get gloryAndPraiseBeToAllah => 'Slava un gods Allāham';

  @override
  String get gloryBeToAllah => 'Slava Allāham';

  @override
  String get gloryBeToAllahTheMagnificent => 'Slava Allāham, Varenajam';

  @override
  String get goToHome => 'Doties uz sākumu';

  @override
  String get goldenEngraved => 'Zeltā gravēts';

  @override
  String get greenJade => 'Zaļais nefrīts';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoja, Vjetnama';

  @override
  String get haptic => 'Vibrācija';

  @override
  String get hasanatHub => 'Hasanātu centrs';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Sākums';

  @override
  String get howYourDataIsHandled => 'Kā tiek apstrādāti tavi dati';

  @override
  String get iSeekForgivenessFromAllah => 'Es lūdzu Allāha piedošanu';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Es meklēju patvērumu pie Allāha no nolādētā sātana';

  @override
  String get immediateAlerts => 'Tūlītēji brīdinājumi';

  @override
  String get inTheNameOfAllah => 'Allāha vārdā';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Patiesi, mēs piederam Allāham un pie Viņa atgriezīsimies';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Iša';

  @override
  String get jumadaAlAwwal => 'Džumāda al-Awwal';

  @override
  String get jumadaAlThani => 'Džumāda as-Sāni';

  @override
  String get juz => 'DŽUZ';

  @override
  String get juz2 => 'Džuz';

  @override
  String get keepAdhanAlarmsReliable => 'Nodrošini uzticamus adhāna signālus';

  @override
  String get keepItUpYouReDoingGreat => 'Tikai tā! Tev lieliski veicas.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Nodrošini uzticamus aicinājumus uz lūgšanu arī tad, kad lietotne ir aizvērta.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Valoda';

  @override
  String get lapisLazuli => 'Lazurīts';

  @override
  String get last7Days => 'Pēdējās 7 dienas';

  @override
  String get later => 'VĒLĀK';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Sāksim tavu skaisto ceļojumu ar Korānu.';

  @override
  String get letSPersonalizeYourExperience => 'Pielāgosim\ntavu pieredzi';

  @override
  String get light => 'Gaišs';

  @override
  String get lightMode => 'Gaišais režīms';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Šodien noklausies vai izlasi kādu pantu';

  @override
  String get locating => 'Nosaka atrašanās vietu...';

  @override
  String get location => 'Atrašanās vieta';

  @override
  String get locationPermissionsAreDenied =>
      'Piekļuve atrašanās vietai ir liegta';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Piekļuve atrašanās vietai ir liegta pastāvīgi.';

  @override
  String get locationServicesAreDisabled =>
      'Atrašanās vietas pakalpojumi ir izslēgti.';

  @override
  String get longestStreak => 'Garākā sērija';

  @override
  String get maghrib => 'Magribs';

  @override
  String get maybeLater => 'Varbūt vēlāk';

  @override
  String get meccaSaudiArabia => 'Meka, Saūda Arābija';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Mans Kungs, piedod un apžēlojies';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Mans Kungs, man ir vajadzīgs ikviens labums, ko Tu sūti';

  @override
  String get myLordIncreaseMeInKnowledge => 'Mans Kungs, vairo manas zināšanas';

  @override
  String get myLordMakeItEasyAndDoNot => 'Mans Kungs, atvieglo un neapgrūtini';

  @override
  String get n => 'Z';

  @override
  String get nameOptional => 'Vārds (nav obligāts)';

  @override
  String get next => 'Tālāk';

  @override
  String get nextDhikr => 'Nākamais dhikr';

  @override
  String get nextPrayer => 'NĀKAMĀ LŪGŠANA';

  @override
  String get night => 'NAKTS';

  @override
  String get nightEmeraldInterface => 'Nakts smaragda saskarne';

  @override
  String get noBookmarksYet => 'Vēl nav grāmatzīmju';

  @override
  String get noon => 'PUSDIENLAIKS';

  @override
  String get north => 'Ziemeļi';

  @override
  String get northeast => 'Ziemeļaustrumi';

  @override
  String get northwest => 'Ziemeļrietumi';

  @override
  String get notificationsAlarm => 'Paziņojumi un modinātājs';

  @override
  String get notificationsForPrayerTimes => 'Paziņojumi par lūgšanu laikiem';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Ak Allāh, sūti svētību Muhamedam';

  @override
  String get oEverLivingOSustainer => 'Ak Mūžīgi Dzīvais, ak Uzturētāj';

  @override
  String get openAutoStart => 'ATVĒRT AUTOMĀTISKO PALAIŠANU';

  @override
  String get optimizeAdhanPerformance => 'Optimizēt adhāna darbību';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Mūsu Kungs, dāvā mums labumu šajā pasaulē';

  @override
  String get page => 'LAPPUSE';

  @override
  String get pearl => 'Pērle';

  @override
  String get personalizeYourAdhanNotifications => 'Pielāgo adhāna paziņojumus';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'Slava Allāham, pasauļu Kungam';

  @override
  String get prayerAlarms => 'Lūgšanu signāli';

  @override
  String get prayerSchedule => 'Lūgšanu grafiks';

  @override
  String get prayerTimeNotifications => 'Paziņojumi par lūgšanas laiku';

  @override
  String get prayerTimesAreLoading => 'Ielādē lūgšanu laikus';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Lūgšanu laiki, kibla, Korāna lasīšana un tasbihs vienā ikdienas pavadonī.';

  @override
  String get prayerQuranQibla => 'LŪGŠANA • KORĀNS • KIBLA';

  @override
  String get premiumThemes => 'Premium motīvi';

  @override
  String get preparingYourSpiritualJourney => 'Gatavo tavu garīgo ceļojumu...';

  @override
  String get previousDhikr => 'Iepriekšējais dhikr';

  @override
  String get privacyChoices => 'Privātuma izvēles';

  @override
  String get privacyPolicy => 'Privātuma politika';

  @override
  String get qibla => 'Kibla';

  @override
  String get qiblaFinder => 'Kiblas meklētājs';

  @override
  String get qiblaMap => 'Qibla karte';

  @override
  String get quran => 'Korāns';

  @override
  String get quranPlayback => 'Korāna atskaņošana';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro apvieno lūgšanu laikus, kiblu, Korāna lasīšanu un tasbihu vienā vienkāršā ikdienas pavadonī.';

  @override
  String get quranProPreferences => 'Quran Pro iestatījumi';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro saglabā iepazīšanās un progresa iestatījumus lokāli šajā ierīcē. Analītika var tikt izmantota stabilitātes un kvalitātes uzlabošanai.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro saglabā tavu tasbiha progresu lokāli šajā ierīcē. Analītika var tikt izmantota lietotnes stabilitātes un produkta kvalitātes uzlabošanai.';

  @override
  String get quranRecitation => 'Korāna recitācija';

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
  String get rabiAlAwwal => 'Rabi al-Awwal';

  @override
  String get rabiAlThani => 'Rabi as-Sāni';

  @override
  String get rateApp => 'Novērtēt lietotni';

  @override
  String get rateQuranPro => 'Novērtēt Quran Pro';

  @override
  String get readListen => 'Lasi un klausies';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Lasi Korānu ar skaistām recitācijām.';

  @override
  String get recent => 'Nesenie';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Ieteicams Xiaomi, Oppo, Vivo un Huawei ierīcēm';

  @override
  String get redCarnelian => 'Sarkanais karneols';

  @override
  String get remindMeAt => 'Atgādināt plkst.';

  @override
  String get removeAds => 'Noņemt reklāmas';

  @override
  String get requestingLocationPermission =>
      'Pieprasa piekļuvi atrašanās vietai...';

  @override
  String get reset => 'Atiestatīt';

  @override
  String get retry => 'Atkārtot';

  @override
  String get returnToCompass => 'Atgriezties pie kompasa';

  @override
  String get s => 'D';

  @override
  String get save => 'Saglabāt';

  @override
  String get saveGoal => 'Saglabāt mērķi';

  @override
  String get searchSurahNumberArabic => 'Meklēt sūru, numuru, arābu valodā...';

  @override
  String get searchSurah => 'Meklēt sūru...';

  @override
  String get selectLanguage => 'Izvēlies valodu';

  @override
  String get selectTheThemeYouLike => 'Izvēlies sev tīkamo motīvu';

  @override
  String get selectYourBead => 'Izvēlies savu pērlīti';

  @override
  String get shop => 'Veikals';

  @override
  String get shopCustomization => 'Veikals un pielāgošana';

  @override
  String get sound => 'Skaņa';

  @override
  String get south => 'Dienvidi';

  @override
  String get southeast => 'Dienvidaustrumi';

  @override
  String get southwest => 'Dienvidrietumi';

  @override
  String get specialOccasionsAndMore => 'Īpaši notikumi un vēl vairāk';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Vērtēšana veikalā būs pieejama, kad būs gatavs publiskais ieraksts.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SAULRIETS';

  @override
  String get supportQuranProOnTheStore => 'Atbalsti Quran Pro veikalā';

  @override
  String get surah => 'Sūra';

  @override
  String get tasbih => 'Tasbihs';

  @override
  String get tasbihSettings => 'Tasbiha iestatījumi';

  @override
  String get tellUsWhatToImprove => 'Pastāsti, ko uzlabot';

  @override
  String get termsOfUse => 'Lietošanas noteikumi';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Paldies, ka izmanto Quran Pro. Vērtēšana veikalā būs pieejama, kad būs gatavs publiskais ieraksts veikalā.';

  @override
  String get thereIsNoDeityExceptAllah => 'Nav dievības, izņemot Allāhu';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Nav ne spēka, ne varas, kā vien caur Allāhu';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Tas palīdz pielāgot atgādinājumus un sekot tavam progresam.';

  @override
  String get tigerSEye => 'Tīģeracs';

  @override
  String get today => 'Šodien';

  @override
  String get total => 'Kopā';

  @override
  String get totalHasanat => 'KOPĀ HASANĀTU';

  @override
  String get trackProgress => 'Seko progresam';

  @override
  String get trackYourReadingAndAchievements =>
      'Seko savai lasīšanai un sasniegumiem.';

  @override
  String get tryAgain => 'Mēģināt vēlreiz';

  @override
  String get undo => 'Atsaukt';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Atbloķē visus lietotnes motīvus un pielāgojumus';

  @override
  String get usageGuidelines => 'Lietošanas vadlīnijas';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Izmanto Quran Pro ar cieņu personīgai lūgšanai, mācībām un ikdienas islāma tradīcijām.';

  @override
  String get viewAll => 'Skatīt visu';

  @override
  String get w => 'R';

  @override
  String get welcome => 'Sveicināts';

  @override
  String get west => 'Rietumi';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Viss ir gatavs!';

  @override
  String get yourProgress => 'Tavs progress';

  @override
  String get continueLabel => 'Turpināt';

  @override
  String get amethyst => 'Ametists';

  @override
  String get indonesian => 'Indonēziešu';

  @override
  String get turkish => 'Turku';

  @override
  String get vietnamese => 'Vjetnamiešu';

  @override
  String get turquoise => 'Tirkīzs';

  @override
  String get wood => 'Koks';

  @override
  String get left => 'atlicis';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Paliec iedvesmots savā sākuma ekrānā.';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get rounds => 'Apļi';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Lūgšanu atgādinājumi un pilnekrāna signāls';

  @override
  String get holyMessage => 'Ikdienas atgādinājums';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Visi lietotnes iestatījumi vienuviet';

  @override
  String get aboutQuranProDescription =>
      'Lūgšanu laiki, Qibla, Quran lasīšana un Tasbih vienā ikdienas pavadonī.';

  @override
  String get feedbackDescription =>
      'Sūti atsauksmes uz support@quranpro.app. Tavi ieteikumi palīdz uzlabot lūgšanu, Quran, Qibla un Tasbih sadaļas.';

  @override
  String get stopAudio => 'Apturēt audio';

  @override
  String get previousAyah => 'Iepriekšējā aja';

  @override
  String get nextAyah => 'Nākamā aja';

  @override
  String get reminderRing => 'Skaņa ieslēgta';

  @override
  String get reminderVibrate => 'Tikai vibrācija';

  @override
  String get reminderSilent => 'Izslēgts';

  @override
  String get darkMode => 'Tumšais režīms';

  @override
  String get unlimited => 'Neierobežots';

  @override
  String get skip => 'Izlaist';

  @override
  String get productUnavailableFriendly =>
      'Šis produkts pašlaik nav pieejams. Lūdzu, mēģini vēlāk.';

  @override
  String get restorePurchases => 'Atjaunot pirkumus';

  @override
  String get calibratingCompass =>
      'Kalibrēšana… kustini tālruni astotnieka veidā';

  @override
  String get estimatedLocation => 'Aptuvenā atrašanās vieta';

  @override
  String get exploreMore => 'Izpētīt';

  @override
  String get dailyToolkit => 'Ikdienas islāma rīki';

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
  String get namesOfAllah => '99 Allah vārdi';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Meklēt vārdus vai nozīmes';

  @override
  String get noNamesFound => 'Vārdi nav atrasti';

  @override
  String get islamicCalendar => 'Islāma kalendārs';

  @override
  String get hijriCalendarSubtitle => 'Hijri datumi un islāma notikumi';

  @override
  String get upcomingIslamicEvents => 'Gaidāmie notikumi';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pēc $count dienām',
      one: 'Rīt',
      zero: 'Šodien',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islāma Jaunais gads';

  @override
  String get eventAshura => 'Ashura diena';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra un Mi\'raj';

  @override
  String get eventMidShaban => 'Sha\'ban vidus';

  @override
  String get eventRamadanStart => 'Ramadan sākums';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Arafah diena';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri datumi ir aprēķināti (Umm al-Qura) un var atšķirties par vienu dienu no tavas vietas Mēness novērojuma.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Labākie no jums ir tie, kuriem ir vislabākā daba un raksturs. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah neskatās uz jūsu izskatu un mantu, bet Viņš skatās uz jūsu sirdīm un darbiem. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Allah mīļākie darbi ir tie, kas ir visnemainīgākie, pat ja tie ir mazi. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Laipnība ir ticības zīme, un tam, kam nav laipnības, nav ticības. (Muslim)';

  @override
  String get holyMessageText5 => 'Saki labu vārdu vai klusē. (Bukhari)';

  @override
  String get aboutTagline =>
      'Tavs ikdienas pavadonis lūgšanai, Quran un Allah pieminēšanai.';

  @override
  String get aboutFeaturesTitle => 'Kas ir iekšā';

  @override
  String get aboutFeaturePrayerTitle => 'Lūgšanu laiki un Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Precīzi laiki tavai atrašanās vietai ar pilnekrāna Adhan signāliem.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla virziens';

  @override
  String get aboutFeatureQiblaBody =>
      'Kompass, kas norāda uz Kaabu, kur vien tu atrastos.';

  @override
  String get aboutFeatureQuranTitle => 'Lasīt Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Visas 114 sūras ar grāmatzīmēm, lai turpinātu, kur apstājies.';

  @override
  String get aboutFeatureTasbihTitle => 'Digitālais Tasbih';

  @override
  String get aboutFeatureTasbihBody =>
      'Skaiti savu dhikr ar vienu pieskārienu.';

  @override
  String get aboutFeatureNamesTitle => '99 vārdi un islāma kalendārs';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri datumi un islāma svētki.';

  @override
  String get aboutFeatureReminderTitle => 'Ikdienas atgādinājumi un sērijas';

  @override
  String get aboutFeatureReminderBody =>
      'Katru dienu hadīts un sērijas, kas palīdz būt konsekventam.';

  @override
  String get prayerTracker => 'Lūgšanu izsekotājs';

  @override
  String get prayerTrackerSubtitle => 'Atzīmē lūgšanas, kad tās veiktas';

  @override
  String prayedToday(int count) {
    return 'Šodien veiktas $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Atzīmēt $prayer kā veiktu';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer vēl nav sākusies';
  }

  @override
  String get tapTimelineToMark => 'Pieskarieties lūgšanas laikam, lai atzīmētu';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer atzīmēta kā veikta (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dienu sērija',
      one: '1 dienas sērija',
      zero: 'Vēl nav sērijas',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Izpilde';

  @override
  String get totalPrayersLogged => 'Reģistrētās lūgšanas';

  @override
  String get todayPrayers => 'Šodien';

  @override
  String get fullDayStreakHint =>
      'Sērijā ieskaita dienas, kad atzīmētas visas piecas lūgšanas.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Pilnībā koncentrējies uz savu pielūgsmi, bez reklāmām.';

  @override
  String get paywallChoosePlan => 'Izvēlies plānu';

  @override
  String paywallContinue(String price) {
    return 'Turpināt · $price';
  }

  @override
  String get paywallOneTimeNote => 'Vienreizējs maksājums. Nav abonements.';

  @override
  String get paywallBenefitNoAds => 'Nav reklāmu nevienā ekrānā';

  @override
  String get paywallBenefitFocus => 'Lasi Quran un lūdz bez traucējumiem';

  @override
  String get paywallBenefitLifetime =>
      'Maksā vienreiz, paturi uz visiem laikiem';

  @override
  String get paywallBenefitSupport =>
      'Atbalsti Quran Pro turpmākos atjauninājumus';

  @override
  String get paywallLifetime => 'Uz mūžu';

  @override
  String get periodModeTitle => 'Mēnešreižu režīms';

  @override
  String get periodModeOff =>
      'Aptur izsekošanu dienās, kad nelūdz. Tava sērija tiek saglabāta.';

  @override
  String periodModeOn(String date) {
    return 'Ieslēgts kopš $date. Šīs dienas nepārtrauc tavu sēriju.';
  }

  @override
  String get periodExcusedDay => 'Atbrīvots';

  @override
  String get periodLongPressHint =>
      'Ilgi nospied datumu, lai atzīmētu to kā atbrīvotu dienu.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Šodien piektdiena: sagatavojies Jumu\'ah un izlasi Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Piektdienas atgādinājums';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah un Surah Al-Kahf, piektdienās 10:00';

  @override
  String get azkarMorning => 'Rīta Azkar';

  @override
  String get azkarEvening => 'Vakara Azkar';

  @override
  String get azkarMorningReminderBody => 'Sāc dienu ar rīta pieminēšanu.';

  @override
  String get azkarEveningReminderBody => 'Laiks vakara pieminēšanai.';

  @override
  String get azkarReminderSetting => 'Azkar atgādinājumi';

  @override
  String get azkarReminderSettingSubtitle => 'Rītā 7:00 un vakarā 17:00';

  @override
  String get islamicRemindersChannel => 'Islāma atgādinājumi';

  @override
  String get addHomeWidget => 'Pievienot logrīku sākuma ekrānam';

  @override
  String get addHomeWidgetSubtitle =>
      'Nākamā lūgšana un atpakaļskaitīšana vienā skatienā';

  @override
  String get addHomeWidgetUnsupported =>
      'Tavs palaidējs nevar pievienot logrīkus no lietotnes. Ilgi nospied sākuma ekrānu, atver Logrīki un izvēlies Quran Pro.';

  @override
  String get countdownNotification => 'Atpakaļskaitīšana paziņojumos';

  @override
  String get countdownNotificationSubtitle =>
      'Paturēt nākamo lūgšanu un atlikušo laiku paziņojumu joslā';

  @override
  String get azkarTitle => 'Duas un Azkar';

  @override
  String get azkarSubtitle => 'Ikdienas pieminēšana no Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Atkārtot $count×';
  }

  @override
  String get azkarTapToCount => 'Pieskaries kartītei, lai skaitītu';

  @override
  String get azkarDone => 'Gatavs';

  @override
  String get azkarAllDone => 'Viss izpildīts. Lai Allah to pieņem no tevis.';

  @override
  String get azkarReset => 'Sākt no jauna';

  @override
  String azkarSource(String source) {
    return 'Avots: $source';
  }

  @override
  String get azkarCatMorning => 'Rīts';

  @override
  String get azkarCatEvening => 'Vakars';

  @override
  String get azkarCatAfterPrayer => 'Pēc lūgšanas';

  @override
  String get azkarCatSleep => 'Pirms miega';

  @override
  String get azkarCatWaking => 'Pamostoties';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mošeja';

  @override
  String get azkarCatHome => 'Izejot no mājām un ienākot';

  @override
  String get azkarCatFood => 'Ēšana';

  @override
  String get azkarCatTravel => 'Ceļojums';

  @override
  String get azkarCatDistress => 'Raizes un bēdas';

  @override
  String get azkarCatForgiveness => 'Piedošanas lūgšana';

  @override
  String get azkarCatPraise => 'Allah slavināšana';

  @override
  String get widgetPromptTitle => 'Lūgšanu laiki tavā sākuma ekrānā';

  @override
  String get widgetPromptBody =>
      'Redzi nākamo lūgšanu un atpakaļskaitīšanu, neatverot lietotni.';

  @override
  String get widgetPromptAdd => 'Pievienot logrīku';

  @override
  String get widgetPromptLater => 'Varbūt vēlāk';

  @override
  String get khatmTitle => 'Khatm plānotājs';

  @override
  String get khatmSubtitle => 'Pabeidz visu Quran laikā';

  @override
  String get khatmChoosePlan => 'Pabeigt Quran';

  @override
  String khatmDays(int days) {
    return '$days dienās';
  }

  @override
  String get khatmStart => 'Sākt plānu';

  @override
  String get khatmToday => 'Šodienas lasījums';

  @override
  String khatmPages(int from, int to) {
    return 'Lappuses $from – $to';
  }

  @override
  String get khatmMarkDone => 'Esmu izlasījis šodienas daļu';

  @override
  String get khatmTodayDone => 'Šodienas daļa ir izlasīta';

  @override
  String khatmProgress(int page) {
    return '$page / 604 lappuses';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Atlikušas $days dienas';
  }

  @override
  String get khatmCurrentPage => 'Izlasītās lappuses';

  @override
  String get khatmFinished => 'Tu pabeidzi Quran! Lai Allah to pieņem.';

  @override
  String get khatmStartAgain => 'Sākt jaunu Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Pabeigtie Khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Mainīt plānu';

  @override
  String get qadaTitle => 'Qada lūgšanas';

  @override
  String get qadaSubtitle => 'Izseko nokavētās lūgšanas, lai tās kompensētu';

  @override
  String qadaOwedTotal(int count) {
    return '$count lūgšanas jākompensē';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count kompensētas';
  }

  @override
  String get qadaMakeUp => 'Kompensēta viena';

  @override
  String get qadaEstimate => 'Pievienot nokavētās dienas';

  @override
  String get qadaEstimateHint => 'Pievieno vienu katru lūgšanu par dienu';

  @override
  String get qadaDaysField => 'Dienas';

  @override
  String get qadaAdd => 'Pievienot';

  @override
  String khatmPerDay(int pages) {
    return 'Aptuveni $pages lappuses dienā';
  }

  @override
  String get zakatTitle => 'Zakat kalkulators';

  @override
  String get zakatSubtitle => '2,5% no uzkrājumiem virs nisab';

  @override
  String get zakatAssets => 'Kas tev pieder';

  @override
  String get zakatCash => 'Nauda un bankas atlikumi';

  @override
  String get zakatGoldGrams => 'Zelts (grami)';

  @override
  String get zakatSilverGrams => 'Sudrabs (grami)';

  @override
  String get zakatInvestments => 'Ieguldījumi un preces tirdzniecībai';

  @override
  String get zakatReceivables => 'Tev parādā esošā nauda';

  @override
  String get zakatDebts => 'Šobrīd termiņā esošie parādi';

  @override
  String get zakatPrices => 'Šodienas cenas (par gramu)';

  @override
  String get zakatGoldPrice => 'Zelta cena';

  @override
  String get zakatSilverPrice => 'Sudraba cena';

  @override
  String get zakatNisabBasis => 'Nisab balstīts uz';

  @override
  String get zakatGoldNisab => 'Zelts (85 g)';

  @override
  String get zakatSilverNisab => 'Sudrabs (595 g)';

  @override
  String get zakatNetWealth => 'Zakat apliekamais īpašums';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Maksājamais Zakat';

  @override
  String get zakatBelowNisab => 'Zem nisab: Zakat nav jāmaksā.';

  @override
  String get zakatNeedPrice =>
      'Ievadi zelta vai sudraba cenu, lai aprēķinātu nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat ir jāmaksā par īpašumu, kas turēts pilnu mēness gadu. Īpašos gadījumos vaicā zinātniekam.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar un tavi gavēņi';

  @override
  String ramadanDaysUntil(int days) {
    return 'Līdz Ramadan $days dienas';
  }

  @override
  String ramadanDayOf(int day) {
    return '$day. Ramadan diena';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor beidzas';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Līdz Iftar';

  @override
  String get ramadanUntilSuhoor => 'Līdz Suhoor beigām';

  @override
  String get ramadanFastLog => 'Mani gavēņi';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total dienas nogavētas';
  }

  @override
  String get ramadanFastHint =>
      'Pieskaries dienai, lai atzīmētu to kā nogavētu.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor atgādinājums';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minūtes pirms Fajr Ramadan laikā';

  @override
  String get ramadanSuhoorNotificationTitle => 'Laiks Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr ir plkst. $time. Ēd un dzer līdz tam.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor un Iftar nepieciešami lūgšanu laiki.';

  @override
  String get ramadanDuaIftar => 'Dua Iftar laikā';

  @override
  String get azkarCatIftar => 'Gavēņa laušana';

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
  String get verseOfTheDay => 'Dienas aja';

  @override
  String get shortcutsNow => 'Tagad';

  @override
  String get shortcutKhatmToday => 'Šodienas Quran lasījums';

  @override
  String get shortcutStartKhatm => 'Plānot Khatm';

  @override
  String get hifzTitle => 'Iegaumēšana';

  @override
  String get hifzSubtitle => 'Atkārto ajas, līdz tās paliek atmiņā';

  @override
  String hifzRange(int from, int to) {
    return 'Ajas $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Atkārtot katru aju';

  @override
  String get hifzRounds => 'Atkārtot visu diapazonu';

  @override
  String get hifzEndless => 'Līdz apstādinu';

  @override
  String get hifzHideText => 'Paslēpt arābu tekstu';

  @override
  String get hifzHideTextHint => 'Pieskaries ajai, lai pārbaudītu sevi';

  @override
  String get hifzStart => 'Sākt iegaumēšanu';

  @override
  String get hifzStop => 'Apturēt';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Aja $ayah · $rep/$reps · aplis $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu un Salah ceļvedis';

  @override
  String get guideSubtitle => 'Soli pa solim';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Seko izplatītai sunnītu praksei. Dažas detaļas atšķiras starp mazhabiem; seko tam, ko tev mācīja.';

  @override
  String guideStep(int n) {
    return '$n. solis';
  }

  @override
  String get wudu1T => 'Nolūks un Bismillah';

  @override
  String get wudu1B => 'Sirdī izdari nolūku veikt wudu, tad saki Bismillah.';

  @override
  String get wudu2T => 'Nomazgā rokas';

  @override
  String get wudu2B =>
      'Trīs reizes nomazgā abas rokas līdz plaukstu locītavām, arī starp pirkstiem.';

  @override
  String get wudu3T => 'Izskalo muti';

  @override
  String get wudu3B => 'Trīs reizes ņem ūdeni mutē, izskalo un izspļauj.';

  @override
  String get wudu4T => 'Izskalo degunu';

  @override
  String get wudu4B =>
      'Trīs reizes ievelc ūdeni degunā ar labo roku un izpūt ar kreiso.';

  @override
  String get wudu5T => 'Nomazgā seju';

  @override
  String get wudu5B =>
      'Trīs reizes nomazgā visu seju, no matu līnijas līdz zodam un no auss līdz ausij.';

  @override
  String get wudu6T => 'Nomazgā rokas līdz elkoņiem';

  @override
  String get wudu6B =>
      'Trīs reizes nomazgā labo roku no pirkstu galiem līdz elkonim ieskaitot, tad kreiso.';

  @override
  String get wudu7T => 'Noslauki galvu';

  @override
  String get wudu7B =>
      'Ar slapjām rokām vienreiz noslauki galvu no priekšas uz aizmuguri un atpakaļ.';

  @override
  String get wudu8T => 'Noslauki ausis';

  @override
  String get wudu8B =>
      'Vienreiz noslauki ausu iekšpusi ar rādītājpirkstiem un aizmuguri ar īkšķiem.';

  @override
  String get wudu9T => 'Nomazgā kājas';

  @override
  String get wudu9B =>
      'Trīs reizes nomazgā labo kāju līdz potītei ieskaitot, arī starp pirkstiem, tad kreiso.';

  @override
  String get wudu10T => 'Dua pēc wudu';

  @override
  String get wudu10B => 'Liecini ticību un lūdz Allah, lai šķīsta tevi.';

  @override
  String get salah1T => 'Pavērsies pret Qibla';

  @override
  String get salah1B =>
      'Stāvi pavērsies pret Qibla ar wudu un sirdī izdari nolūku lūgšanai.';

  @override
  String get salah2T => 'Sākuma takbir';

  @override
  String get salah2B => 'Pacel rokas un saki Allahu Akbar, lai sāktu.';

  @override
  String get salah3T => 'Stāvēšana un recitēšana';

  @override
  String get salah3B =>
      'Uzliec labo roku uz kreisās. Recitē Surah Al-Fatiha, tad citu sūru vai dažas ajas.';

  @override
  String get salah4T => 'Paklanīšanās (rukoo)';

  @override
  String get salah4B =>
      'Saki Allahu Akbar un paklanies ar taisnu muguru un rokām uz ceļgaliem.';

  @override
  String get salah5T => 'Piecelšanās no rukoo';

  @override
  String get salah5B =>
      'Piecelies stāvus, sakot pirmo frāzi, tad otro, kad esi taisns.';

  @override
  String get salah6T => 'Zemojums (sujood)';

  @override
  String get salah6B =>
      'Saki Allahu Akbar un zemojies ar pieri un degunu, abām plaukstām, abiem ceļgaliem un kāju pirkstiem.';

  @override
  String get salah7T => 'Sēdēšana starp zemojumiem';

  @override
  String get salah7B =>
      'Saki Allahu Akbar, uz brīdi apsēdies, tad veic otru sujood tāpat. Tā ir viena rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Pēc katras otrās rak\'ah apsēdies un recitē tashahhud.';

  @override
  String get salah9T => 'Svētījumi Pravietim';

  @override
  String get salah9B =>
      'Pēdējā sēdē pēc tashahhud sūti svētījumus Pravietim ﷺ.';

  @override
  String get salah10T => 'Noslēguma salam';

  @override
  String get salah10B =>
      'Pagriez seju pa labi un tad pa kreisi, katru reizi sakot As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Obligātās rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer izpildīta';
  }

  @override
  String get prayerDoneAccept => 'Lai Allāhs pieņem tavu lūgšanu';

  @override
  String prayerDoneToday(int count) {
    return 'Šodien: $count/5 lūgšanas';
  }

  @override
  String get prayerDoneAllFive => 'Visas piecas lūgšanas šodien izpildītas!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Turpināt';

  @override
  String get prayerDoneDouble => 'x2 · Skatīties reklāmu';

  @override
  String get prayerDoneDoubled => 'Dubultots!';

  @override
  String get alarmStop => 'APTURĒT';

  @override
  String get alarmSwipeHint => 'Velciet uz augšu vai leju, lai apturētu';

  @override
  String get alarmOpenApp => 'Atvērt lietotni';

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
  String get splashAdsNotice => 'Šajā darbībā var būt reklāmas';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Pēc $fajr un pēc $asr';
  }

  @override
  String get azkarDoneToday => 'Šodien izdarīts';

  @override
  String get skinsTitle => 'Motīvi';

  @override
  String get skinsSettingsSubtitle => 'Lietotnes motīvi un tasbih krelles';

  @override
  String get skinsTabApp => 'Lietotnes motīvs';

  @override
  String get skinsTabBeads => 'Tasbih krelles';

  @override
  String get skinEmerald => 'Smaragds';

  @override
  String get skinEmeraldDesc => 'Dziļš smaragds ar maigu zeltu';

  @override
  String get skinDesert => 'Tuksneša krēsla';

  @override
  String get skinDesertDesc => 'Silta smilts, dzintara gaisma, kāpas';

  @override
  String get skinMedina => 'Medīnas nakts';

  @override
  String get skinMedinaDesc => 'Pusnakts indigo, pusmēness un zvaigznes';

  @override
  String get skinAndalus => 'Andalūzijas rubīns';

  @override
  String get skinAndalusDesc => 'Bordo un rozā zelts zem pakavveida arkām';

  @override
  String get skinIsfahan => 'Isfahānas flīzes';

  @override
  String get skinIsfahanDesc => 'Tirkīza flīžu darbs ar astoņstaru zvaigznēm';

  @override
  String get skinAmethyst => 'Ametists';

  @override
  String get skinAmethystDesc => 'Violeta nakts ar savijušamies apļiem';

  @override
  String get skinOnyxGold => 'Onikss un zelts';

  @override
  String get skinOnyxGoldDesc => 'Melns kā darva, tīra zelta režģis un rāmis';

  @override
  String get skinRamadan => 'Ramadāna nakts';

  @override
  String get skinRamadanDesc =>
      'Karaliski zils, zelta laternas, kupoli un pusmēness';

  @override
  String get beadWood => 'Agarkoks';

  @override
  String get beadJade => 'Zaļais nefrīts';

  @override
  String get beadOnyx => 'Melnais onikss';

  @override
  String get beadLapis => 'Lazurīts';

  @override
  String get beadCarnelian => 'Sarkanais karneols';

  @override
  String get beadPearl => 'Pērle';

  @override
  String get beadAmethyst => 'Ametists';

  @override
  String get beadTurquoise => 'Tirkīzs';

  @override
  String get beadTigersEye => 'Tīģera acs';

  @override
  String get beadGolden => 'Zelta filigrāna';

  @override
  String get skinInUse => 'Izmanto';

  @override
  String get skinApply => 'Lietot';

  @override
  String get skinFree => 'Bezmaksas';

  @override
  String get skinLocked => 'Slēgts';

  @override
  String skinUnlockHasanat(String count) {
    return 'Sasniedz $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Sasniedz $count zikr';
  }

  @override
  String get skinWatchAd => 'Noskaties reklāmu: izmēģini 3 dienas';

  @override
  String get skinPremiumOnly => 'Tikai Premium';

  @override
  String get skinGetPremium => 'Atslēdz uz visiem laikiem ar Premium';

  @override
  String get skinAdNotReady =>
      'Reklāma vēl nav gatava. Lūdzu, pēc brīža mēģini vēlreiz.';

  @override
  String skinUnlockedToast(String name) {
    return '$name atslēgts!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Tavi Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Tavs zikr: $count';
  }

  @override
  String get skinChooseBeads => 'Izvēlies krelles';

  @override
  String skinTrialLeft(String time) {
    return 'Izmēģinājums · atlicis $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name atslēgts uz 3 dienām';
  }

  @override
  String get skinRamadanFreeHint => 'Bezmaksas katru Ramadānu';

  @override
  String get skinsTabFrames => 'Rāmji';

  @override
  String get frameHint => 'Rāmis ap suras nosaukumu. Visi bezmaksas.';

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
  String get frameNone => 'Bez rāmja';

  @override
  String get frameCartouche => 'Kartuša';

  @override
  String get frameClassic => 'Klasiskais zelts';

  @override
  String get frameMihrab => 'Mihraba arka';

  @override
  String get frameOttoman => 'Osmaņu';

  @override
  String get frameStar => 'Zvaigžņu gali';

  @override
  String get frameVine => 'Vīteņaugu rotājums';

  @override
  String get frameBeads => 'Pērļu apmale';

  @override
  String get frameRoyal => 'Karaliskais kronis';

  @override
  String get notificationPermissionNeeded =>
      'Atļauj paziņojumus iestatījumos, lai saņemtu šo atgādinājumu.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Jaunas tēmas un krelles: izmēģiniet visas bez maksas 7 dienas. Atlicis $time';
  }

  @override
  String get newBadge => 'JAUNS';

  @override
  String get iapSuccessTitle => 'Pirkums pabeigts';

  @override
  String iapSuccessBody(String product) {
    return '$product tagad ir jūsu. Paldies, ka atbalstāt lietotni!';
  }

  @override
  String get iapRestoredTitle => 'Pirkums atjaunots';

  @override
  String iapRestoredBody(String product) {
    return '$product šajā ierīcē atkal ir aktīvs.';
  }

  @override
  String get iapFailedTitle => 'Pirkums neizdevās';

  @override
  String get iapFailedBody =>
      'Jums nav piemērota maksa. Pārbaudiet savienojumu un maksājuma veidu un mēģiniet vēlreiz.';

  @override
  String get iapUnlockSkins => 'Visas tēmas un tasbih krelles atbloķētas';

  @override
  String get iapChooseTheme => 'Izvēlieties tēmu';

  @override
  String get hifzGuide =>
      'Pieskarieties šeit, lai iegaumētu: atkārtojiet ajas un paslēpiet tekstu, lai sevi pārbaudītu';

  @override
  String get gotIt => 'Skaidrs';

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
  String get alarmVibrateOnly => 'Tikai vibrācija šai lūgšanai';

  @override
  String get prayerAlertQuestion => 'Kā paziņot par lūgšanu laikiem?';

  @override
  String get prayerAlertAdhan => 'Azāns';

  @override
  String get prayerAlertChangeLater =>
      'To var mainīt katrai lūgšanai sākuma ekrānā.';

  @override
  String get inviteFriends => 'Uzaicināt draugus';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Saņem $points punktus katru dienu, kad uzaicini';
  }

  @override
  String get inviteSheetTitle => 'Uzaicini draugus, nopelni punktus';

  @override
  String get inviteRewardYou => 'Tu – reizi dienā';

  @override
  String get inviteRewardFriend => 'Tavs draugs – pēc instalēšanas';

  @override
  String get inviteDoneToday => 'Šodien saņemts, atgriezies rīt';

  @override
  String get inviteSheetBody =>
      'Dalies ar Quran Pro, lai tavi draugi nekad nenokavētu lūgšanu. Punkti atbloķē tēmas un tasbiha krelles.';

  @override
  String get inviteShareButton => 'Dalīties ar uzaicinājuma saiti';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Es izmantoju Quran Pro lūgšanu laikiem ar adhānu, kiblu un Korānu. Instalē to ar manu saiti un saņem $points bezmaksas punktus: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Sveiciena dāvana no drauga';

  @override
  String get pointsTaskInvite => 'Uzaicināt draugu';

  @override
  String get appNewsSetting => 'Lietotnes jaunumi';

  @override
  String get appNewsSettingSubtitle =>
      'Lietotnes atjauninājumi un reizēm atgādinājumi';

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
