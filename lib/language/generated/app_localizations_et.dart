// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get week => 'Nädal';

  @override
  String get month => 'Kuu';

  @override
  String get lifetime => 'Kogu aeg';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Tee tööst hetkeks pausi ja leia aega Allahi jaoks.';

  @override
  String get prayerAlarmDefaultName => 'Palvus';

  @override
  String productUnavailable(Object id) {
    return 'Toode $id ei ole ostmiseks saadaval.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Toote $productId ost õnnestus!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Toote $productId ost on taastatud!';
  }

  @override
  String daysCount(Object count) {
    return '$count päeva';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'TULEMAS: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Kaugus Mekast: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Tuleta mulle meelde $minutes minuti pärast';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'On aeg $prayerName palvuseks';
  }

  @override
  String roundValue(Object round) {
    return 'Ring: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language on valitud';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Lehekülg $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: salm $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count salmi';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah nr: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total ayah\'i';
  }

  @override
  String get selectSurah => 'Vali sura';

  @override
  String get meccan => 'MEKA';

  @override
  String get medinan => 'MEDINA';

  @override
  String levelNumber(Object level) {
    return 'TASE $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Suura Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 lehekülge';

  @override
  String get text100dhikr => '100 dhikri';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 lehekülge';

  @override
  String get text28cclearsky => '28°C - Selge taevas';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 lehekülge';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Teave';

  @override
  String get aboutQuranPro => 'Teave Quran Pro kohta';

  @override
  String get activity => 'Tegevus';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reklaam laadib. Proovi peagi uuesti.';

  @override
  String get addCustomDhikr => 'Lisa oma dhikr';

  @override
  String get addCustomDhikr2 => 'Lisa oma dhikr';

  @override
  String get addDhikr => 'Lisa dhikr';

  @override
  String get adjustPosition => 'KOHENDA ASENDIT';

  @override
  String get afternoon => 'PÄRASTLÕUNA';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'QIBLA SUUNAS';

  @override
  String get allPraiseIsDueToAllah => 'Kogu kiitus kuulub Allahile';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Kõik premium-funktsioonid soodushinnaga';

  @override
  String get allInOneQuranApp => 'Kõik-ühes Koraani rakendus';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allahist piisab mulle; pole muud jumalust peale Tema';

  @override
  String get allahIsTheGreatest => 'Allah on suurim';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Luba asukoha kasutamine või puuduta Proovi uuesti, et kasutada varugraafikut.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Luba teavitused, et saada palveaegu ja igapäevaseid meeldetuletusi.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Luba rakendusel taustal töötada';

  @override
  String get app => 'Rakendus';

  @override
  String get arabic => 'Araabia';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Keskm.';

  @override
  String get ayah => 'Salm';

  @override
  String get batteryOptimization => 'Aku optimeerimine';

  @override
  String get beautifulWidgets => 'Kaunid vidinad';

  @override
  String get bestValue => 'PARIM PAKKUMINE';

  @override
  String get blackOnyx => 'Must onüks';

  @override
  String get bookmarks => 'Järjehoidjad';

  @override
  String get brightIvoryInterface => 'Hele elevandiluust liides';

  @override
  String get calculatingDistance => 'Arvutan kaugust...';

  @override
  String get calibrateYourDirection => 'Kalibreeri oma suund';

  @override
  String get cancel => 'Tühista';

  @override
  String get change => 'Muuda';

  @override
  String get changeTasbihMode => 'Kas muuta tasbihi režiimi?';

  @override
  String get chooseDhikr => 'Vali dhikr';

  @override
  String get chooseDisplayLanguage => 'Vali kuvakeel';

  @override
  String get chooseTheme => 'Vali teema';

  @override
  String get chooseYourPreferredLanguage => 'Vali endale sobiv keel';

  @override
  String get clickOrSwipeToCount => 'Loendamiseks klõpsa või libista';

  @override
  String get close => 'Sulge';

  @override
  String get closeCustomGoal => 'Sulge oma eesmärk';

  @override
  String get completeAtLeast33Dhikr => 'Soorita vähemalt 33 dhikri';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Ühenda oma süda püha Koraaniga.';

  @override
  String get continueReading => 'Jätka lugemist';

  @override
  String get countsPerRound => 'Loendusi ühes ringis';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Kujunda oma kogu meisterlikult loodud vaimsete kalliskividega.';

  @override
  String get current => 'PRAEGUNE';

  @override
  String get current2 => 'Praegune';

  @override
  String get currentLocationToMecca => 'Praegusest asukohast Mekasse';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Praegune edenemine lähtestatakse uue režiimi jaoks.';

  @override
  String get currentStreak => 'Praegune seeria';

  @override
  String get custom => 'Kohandatud';

  @override
  String get customDhikr => 'Oma dhikr';

  @override
  String get customGoal => 'Oma eesmärk';

  @override
  String get customPrayerSounds => 'Kohandatud palvehelid';

  @override
  String get dailyGoal => 'Päevane eesmärk';

  @override
  String get dailyQuests => 'Päevased ülesanded';

  @override
  String get dailyQuranReminder => 'Igapäevane Koraani meeldetuletus';

  @override
  String get dailyReminders => 'Igapäevased meeldetuletused';

  @override
  String get dailyTasbih => 'Igapäevane tasbih';

  @override
  String get dark => 'Tume';

  @override
  String get dawn => 'KOIDIK';

  @override
  String get debug => 'Silumine';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Dhikri tegevus';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'SUUND';

  @override
  String get disableBatteryOptimization => 'Keela aku optimeerimine';

  @override
  String get disableOptimization => 'KEELA OPTIMEERIMINE';

  @override
  String get distance => 'KAUGUS';

  @override
  String get e => 'I';

  @override
  String get eGHasbunallah => 'nt HasbunAllah';

  @override
  String get east => 'Ida';

  @override
  String get enableAutoStart => 'Luba automaatkäivitus';

  @override
  String get enableNotifications => 'Luba teavitused';

  @override
  String get notificationsEnabled => 'Teavitused on sees';

  @override
  String get enableReminders => 'Luba meeldetuletused';

  @override
  String get english => 'Inglise';

  @override
  String get enterYourName => 'Sisesta oma nimi';

  @override
  String get equipped => 'KASUTUSEL';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Kõik, mida vajad paremaks Koraani kogemuseks.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Tagasiside';

  @override
  String get first => 'Esimene';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Kõige täpsema tulemuse saamiseks hoia telefoni tasapinnal ja eemal magnetesemetest.';

  @override
  String get free => 'Tasuta';

  @override
  String get fullBundle => 'Täispakett';

  @override
  String get getAnAdFreeExperienceForever =>
      'Naudi igavesti reklaamivaba kogemust';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Saa meeldetuletusi lugemiseks ja püsi järjepidev.';

  @override
  String get getStarted => 'Alusta';

  @override
  String get gloryAndPraiseBeToAllah => 'Au ja kiitus olgu Allahile';

  @override
  String get gloryBeToAllah => 'Au olgu Allahile';

  @override
  String get gloryBeToAllahTheMagnificent => 'Au olgu Allahile, ülevaimale';

  @override
  String get goToHome => 'Ava avaleht';

  @override
  String get goldenEngraved => 'Kuldgraveeritud';

  @override
  String get greenJade => 'Roheline nefriit';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Vibratsioon';

  @override
  String get hasanatHub => 'Hasanati keskus';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Avaleht';

  @override
  String get howYourDataIsHandled => 'Kuidas sinu andmeid käideldakse';

  @override
  String get iSeekForgivenessFromAllah => 'Palun Allahilt andestust';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Otsin Allahi juures kaitset neetud saatana eest';

  @override
  String get immediateAlerts => 'Kohesed märguanded';

  @override
  String get inTheNameOfAllah => 'Allahi nimel';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Tõesti, me kuulume Allahile ja Tema juurde me pöördume tagasi';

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
  String get keepAdhanAlarmsReliable => 'Hoia adhaani äratused töökindlad';

  @override
  String get keepItUpYouReDoingGreat =>
      'Jätka samas vaimus! Sul läheb suurepäraselt.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Hoia palvekutsed töökindlad ka siis, kui rakendus on suletud.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Keel';

  @override
  String get lapisLazuli => 'Lasuriit';

  @override
  String get last7Days => 'Viimased 7 päeva';

  @override
  String get later => 'HILJEM';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Alustame sinu kaunist teekonda Koraaniga.';

  @override
  String get letSPersonalizeYourExperience => 'Kohandame\nsinu kogemust';

  @override
  String get light => 'Hele';

  @override
  String get lightMode => 'Hele režiim';

  @override
  String get listenToOrReadAnyAyahToday => 'Kuula või loe täna mõnda salmi';

  @override
  String get locating => 'Määran asukohta...';

  @override
  String get location => 'Asukoht';

  @override
  String get locationPermissionsAreDenied => 'Asukohaload on keelatud';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Asukohaload on püsivalt keelatud.';

  @override
  String get locationServicesAreDisabled =>
      'Asukohateenused on välja lülitatud.';

  @override
  String get longestStreak => 'Pikim seeria';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Võib-olla hiljem';

  @override
  String get meccaSaudiArabia => 'Meka, Saudi Araabia';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Mu Issand, andesta ja halasta';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Mu Issand, ma vajan kõike head, mida Sa alla saadad';

  @override
  String get myLordIncreaseMeInKnowledge => 'Mu Issand, kasvata mu teadmisi';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Mu Issand, tee see kergeks ja ära tee seda raskeks';

  @override
  String get n => 'P';

  @override
  String get nameOptional => 'Nimi (valikuline)';

  @override
  String get next => 'Edasi';

  @override
  String get nextDhikr => 'Järgmine dhikr';

  @override
  String get nextPrayer => 'JÄRGMINE PALVUS';

  @override
  String get night => 'ÖÖ';

  @override
  String get nightEmeraldInterface => 'Öine smaragdroheline liides';

  @override
  String get noBookmarksYet => 'Järjehoidjaid veel pole';

  @override
  String get noon => 'KESKPÄEV';

  @override
  String get north => 'Põhi';

  @override
  String get northeast => 'Kirre';

  @override
  String get northwest => 'Loe';

  @override
  String get notificationsAlarm => 'Teavitused ja äratus';

  @override
  String get notificationsForPrayerTimes => 'Teavitused palveaegade kohta';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'Oh Allah, õnnista Muhammadi';

  @override
  String get oEverLivingOSustainer => 'Oh Igavesti Elav, oh Ülalhoidja';

  @override
  String get openAutoStart => 'AVA AUTOMAATKÄIVITUS';

  @override
  String get optimizeAdhanPerformance => 'Optimeeri adhaani jõudlust';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Meie Issand, anna meile head selles maailmas';

  @override
  String get page => 'LEHEKÜLG';

  @override
  String get pearl => 'Pärl';

  @override
  String get personalizeYourAdhanNotifications =>
      'Kohanda oma adhaani teavitusi';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Kiitus olgu Allahile, maailmade Issandale';

  @override
  String get prayerAlarms => 'Palveäratused';

  @override
  String get prayerSchedule => 'Palveajakava';

  @override
  String get prayerTimeNotifications => 'Palveaegade teavitused';

  @override
  String get prayerTimesAreLoading => 'Palveajad laadivad';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Palveajad, qibla, Koraani lugemine ja tasbih ühes igapäevases kaaslases.';

  @override
  String get prayerQuranQibla => 'PALVUS • KORAAN • QIBLA';

  @override
  String get premiumThemes => 'Premium-teemad';

  @override
  String get preparingYourSpiritualJourney =>
      'Valmistan ette sinu vaimset teekonda...';

  @override
  String get previousDhikr => 'Eelmine dhikr';

  @override
  String get privacyPolicy => 'Privaatsuspoliitika';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Qibla otsija';

  @override
  String get qiblaMap => 'Qibla kaart';

  @override
  String get quran => 'Koraan';

  @override
  String get quranPlayback => 'Koraani taasesitus';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro koondab palveajad, qibla, Koraani lugemise ja tasbihi üheks lihtsaks igapäevaseks kaaslaseks.';

  @override
  String get quranProPreferences => 'Quran Pro eelistused';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro salvestab tutvustuse ja edenemise eelistused selles seadmes. Analüütikat võidakse kasutada stabiilsuse ja kvaliteedi parandamiseks.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro salvestab sinu tasbihi edenemise selles seadmes. Analüütikat võidakse kasutada rakenduse stabiilsuse ja kvaliteedi parandamiseks.';

  @override
  String get quranRecitation => 'Koraani retsiteerimine';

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
  String get rateApp => 'Hinda rakendust';

  @override
  String get rateQuranPro => 'Hinda rakendust Quran Pro';

  @override
  String get readListen => 'Loe ja kuula';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Loe Koraani kauni retsiteerimise saatel.';

  @override
  String get recent => 'Hiljutised';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Soovitatav Xiaomi, Oppo, Vivo ja Huawei seadmetele';

  @override
  String get redCarnelian => 'Punane karneool';

  @override
  String get remindMeAt => 'Tuleta meelde kell';

  @override
  String get removeAds => 'Eemalda reklaamid';

  @override
  String get requestingLocationPermission => 'Küsin asukohaluba...';

  @override
  String get reset => 'Lähtesta';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get returnToCompass => 'Tagasi kompassile';

  @override
  String get s => 'L';

  @override
  String get save => 'Salvesta';

  @override
  String get saveGoal => 'Salvesta eesmärk';

  @override
  String get searchSurahNumberArabic =>
      'Otsi suurat, numbrit, araabia keeles...';

  @override
  String get searchSurah => 'Otsi suurat...';

  @override
  String get selectLanguage => 'Vali keel';

  @override
  String get selectTheThemeYouLike => 'Vali teema, mis sulle meeldib';

  @override
  String get selectYourBead => 'Vali oma helmes';

  @override
  String get shop => 'Pood';

  @override
  String get shopCustomization => 'Pood ja kohandamine';

  @override
  String get sound => 'Heli';

  @override
  String get south => 'Lõuna';

  @override
  String get southeast => 'Kagu';

  @override
  String get southwest => 'Edel';

  @override
  String get specialOccasionsAndMore => 'Erilised sündmused ja muu';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Poehinnangu andmine ühendatakse, kui pood on avaldamiseks valmis.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'PÄIKESELOOJANG';

  @override
  String get supportQuranProOnTheStore => 'Toeta rakendust Quran Pro poes';

  @override
  String get surah => 'Suura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Tasbihi seaded';

  @override
  String get tellUsWhatToImprove => 'Ütle meile, mida parandada';

  @override
  String get termsOfUse => 'Kasutustingimused';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Aitäh, et kasutad rakendust Quran Pro. Poehinnangu andmine ühendatakse, kui pood on avaldamiseks valmis.';

  @override
  String get thereIsNoDeityExceptAllah => 'Pole muud jumalust peale Allahi';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Pole väge ega jõudu muidu kui Allahi läbi';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'See aitab meil meeldetuletusi kohandada ja sinu edenemist jälgida.';

  @override
  String get tigerSEye => 'Tiigrisilm';

  @override
  String get today => 'Täna';

  @override
  String get total => 'Kokku';

  @override
  String get totalHasanat => 'HASANAT KOKKU';

  @override
  String get trackProgress => 'Jälgi edenemist';

  @override
  String get trackYourReadingAndAchievements =>
      'Jälgi oma lugemist ja saavutusi.';

  @override
  String get tryAgain => 'Proovi veel kord';

  @override
  String get undo => 'Võta tagasi';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Ava kõik rakenduse teemad ja kohandused';

  @override
  String get usageGuidelines => 'Kasutusjuhised';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Kasuta rakendust Quran Pro austusega isiklikuks palveks, õppimiseks ja igapäevasteks islami tavadeks.';

  @override
  String get viewAll => 'Vaata kõiki';

  @override
  String get w => 'W';

  @override
  String get welcome => 'Tere tulemast';

  @override
  String get west => 'Lääs';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Kõik on valmis!';

  @override
  String get yourProgress => 'Sinu edenemine';

  @override
  String get continueLabel => 'Jätka';

  @override
  String get amethyst => 'Ametüst';

  @override
  String get indonesian => 'Indoneesia';

  @override
  String get turkish => 'Türgi';

  @override
  String get vietnamese => 'Vietnami';

  @override
  String get turquoise => 'Türkiis';

  @override
  String get wood => 'Puit';

  @override
  String get left => 'jäänud';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Püsi inspireeritud oma avaekraanil.';

  @override
  String get settings => 'Seaded';

  @override
  String get rounds => 'Ringid';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Palvemeeldetuletused ja täisekraani äratus';

  @override
  String get holyMessage => 'Igapäevane meeldetuletus';

  @override
  String get allSettingsInOnePlace => 'Kõik rakenduse seaded ühes kohas';

  @override
  String get aboutQuranProDescription =>
      'Palveajad, Qibla, Qurani lugemine ja Tasbih ühes igapäevases kaaslases.';

  @override
  String get feedbackDescription =>
      'Saada tagasisidet aadressile support@quranpro.app. Sinu ettepanekud aitavad parandada palvet, Qurani, Qiblat ja Tasbihi.';

  @override
  String get stopAudio => 'Peata heli';

  @override
  String get previousAyah => 'Eelmine ayah';

  @override
  String get nextAyah => 'Järgmine ayah';

  @override
  String get reminderRing => 'Heli sees';

  @override
  String get reminderVibrate => 'Ainult vibratsioon';

  @override
  String get reminderSilent => 'Väljas';

  @override
  String get darkMode => 'Tume režiim';

  @override
  String get unlimited => 'Piiramatu';

  @override
  String get skip => 'Jäta vahele';

  @override
  String get productUnavailableFriendly =>
      'See toode pole praegu saadaval. Proovi hiljem uuesti.';

  @override
  String get restorePurchases => 'Taasta ostud';

  @override
  String get calibratingCompass =>
      'Kalibreerin… liiguta telefoni kaheksakujuliselt';

  @override
  String get estimatedLocation => 'Hinnanguline asukoht';

  @override
  String get exploreMore => 'Avasta';

  @override
  String get dailyToolkit => 'Igapäevased islami tööriistad';

  @override
  String get namesOfAllah => 'Allahi 99 nime';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Otsi nimesid või tähendusi';

  @override
  String get noNamesFound => 'Nimesid ei leitud';

  @override
  String get islamicCalendar => 'Islami kalender';

  @override
  String get hijriCalendarSubtitle => 'Hijri kuupäevad ja islami sündmused';

  @override
  String get upcomingIslamicEvents => 'Eesseisvad sündmused';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päeva pärast',
      one: 'Homme',
      zero: 'Täna',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islami uus aasta';

  @override
  String get eventAshura => 'Ashura päev';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra ja Mi\'raj';

  @override
  String get eventMidShaban => 'Sha\'bani keskpaik';

  @override
  String get eventRamadanStart => 'Ramadani algus';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Arafah päev';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri kuupäevad on arvutatud (Umm al-Qura) ja võivad kohaliku kuu vaatluse põhjal erineda ühe päeva võrra.';

  @override
  String get holyMessageText1 =>
      'Parimad teie seast on need, kellel on parim käitumine ja iseloom. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ei vaata teie välimust ega vara, vaid Ta vaatab teie südameid ja tegusid. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Allahile on kõige armsamad püsivaimad teod, isegi kui need on väikesed. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Lahkus on usu tunnus ning kes pole lahke, sel pole usku. (Muslim)';

  @override
  String get holyMessageText5 => 'Ütle head sõna või ole vait. (Bukhari)';

  @override
  String get aboutTagline =>
      'Sinu igapäevane kaaslane palve, Qurani ja Allahi meenutamise jaoks.';

  @override
  String get aboutFeaturesTitle => 'Mis sees on';

  @override
  String get aboutFeaturePrayerTitle => 'Palveajad ja Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Täpsed ajad sinu asukohale, täisekraani Adhan-äratustega.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla suund';

  @override
  String get aboutFeatureQiblaBody =>
      'Kompass, mis osutab Kaabale, kus sa ka poleks.';

  @override
  String get aboutFeatureQuranTitle => 'Loe Qurani';

  @override
  String get aboutFeatureQuranBody =>
      'Kõik 114 suurat, järjehoidjatega, et jätkata sealt, kus pooleli jäid.';

  @override
  String get aboutFeatureTasbihTitle => 'Digitaalne Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Loe oma dhikr\'i ühe puudutusega.';

  @override
  String get aboutFeatureNamesTitle => '99 nime ja islami kalender';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri kuupäevad ja islami pühad.';

  @override
  String get aboutFeatureReminderTitle =>
      'Igapäevased meeldetuletused ja jadad';

  @override
  String get aboutFeatureReminderBody =>
      'Iga päev hadith ja jadad, mis aitavad püsida järjepidev.';

  @override
  String get prayerTracker => 'Palvejälgija';

  @override
  String get prayerTrackerSubtitle => 'Märgi palved pärast palvetamist';

  @override
  String prayedToday(int count) {
    return 'Täna palvetatud $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Märgi $prayer palvetatuks';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer pole veel alanud';
  }

  @override
  String get tapTimelineToMark => 'Märkimiseks puuduta palveaega';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer märgitud palvetatuks (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päeva jada',
      one: '1 päeva jada',
      zero: 'Jada pole veel alanud',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Täitmine';

  @override
  String get totalPrayersLogged => 'Logitud palved';

  @override
  String get todayPrayers => 'Täna';

  @override
  String get fullDayStreakHint =>
      'Jada loeb päevi, mil kõik viis palvet on märgitud.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Keskendu täielikult oma jumalateenistusele, ilma reklaamideta.';

  @override
  String get paywallChoosePlan => 'Vali oma pakett';

  @override
  String paywallContinue(String price) {
    return 'Jätka · $price';
  }

  @override
  String get paywallOneTimeNote => 'Ühekordne makse. Pole tellimus.';

  @override
  String get paywallBenefitNoAds => 'Reklaamideta kõigil ekraanidel';

  @override
  String get paywallBenefitFocus => 'Loe Qurani ja palveta ilma katkestusteta';

  @override
  String get paywallBenefitLifetime => 'Maksa üks kord, kasuta igavesti';

  @override
  String get paywallBenefitSupport => 'Toeta Quran Pro tulevasi uuendusi';

  @override
  String get paywallLifetime => 'Eluaegne';

  @override
  String get periodModeTitle => 'Menstruatsiooni režiim';

  @override
  String get periodModeOff =>
      'Peata jälgimine päevadel, mil sa ei palveta. Sinu jada säilib.';

  @override
  String periodModeOn(String date) {
    return 'Sees alates $date. Need päevad ei katkesta sinu jada.';
  }

  @override
  String get periodExcusedDay => 'Vabastatud';

  @override
  String get periodLongPressHint =>
      'Vajuta kuupäeva pikalt, et märkida see vabastatud päevaks.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'On reede: valmistu Jumu\'ah\'ks ja loe Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Reede meeldetuletus';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah ja Surah Al-Kahf, reede 10:00';

  @override
  String get azkarMorning => 'Hommikused Azkar';

  @override
  String get azkarEvening => 'Õhtused Azkar';

  @override
  String get azkarMorningReminderBody =>
      'Alusta päeva hommikuse meenutamisega.';

  @override
  String get azkarEveningReminderBody => 'Aeg õhtuseks meenutamiseks.';

  @override
  String get azkarReminderSetting => 'Azkar meeldetuletused';

  @override
  String get azkarReminderSettingSubtitle => 'Hommikul 7:00 ja õhtul 17:00';

  @override
  String get islamicRemindersChannel => 'Islami meeldetuletused';

  @override
  String get addHomeWidget => 'Lisa avaekraani vidin';

  @override
  String get addHomeWidgetSubtitle =>
      'Järgmine palve ja tagasiloendus ühe pilguga';

  @override
  String get addHomeWidgetUnsupported =>
      'Sinu käivitaja ei saa rakendusest vidinaid lisada. Vajuta avaekraani pikalt, ava Vidinad ja vali Quran Pro.';

  @override
  String get countdownNotification => 'Tagasiloendus teavitustes';

  @override
  String get countdownNotificationSubtitle =>
      'Näita järgmist palvet ja järelejäänud aega teavitusribal';

  @override
  String get azkarTitle => 'Duas ja Azkar';

  @override
  String get azkarSubtitle => 'Igapäevane meenutamine Hisn al-Muslimist';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Korda $count×';
  }

  @override
  String get azkarTapToCount => 'Puuduta kaarti lugemiseks';

  @override
  String get azkarDone => 'Valmis';

  @override
  String get azkarAllDone => 'Kõik tehtud. Allah võtku see sinult vastu.';

  @override
  String get azkarReset => 'Alusta otsast';

  @override
  String azkarSource(String source) {
    return 'Allikas: $source';
  }

  @override
  String get azkarCatMorning => 'Hommik';

  @override
  String get azkarCatEvening => 'Õhtu';

  @override
  String get azkarCatAfterPrayer => 'Pärast palvet';

  @override
  String get azkarCatSleep => 'Enne und';

  @override
  String get azkarCatWaking => 'Ärgates';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mošee';

  @override
  String get azkarCatHome => 'Kodust lahkumine ja sisenemine';

  @override
  String get azkarCatFood => 'Söömine';

  @override
  String get azkarCatTravel => 'Reisimine';

  @override
  String get azkarCatDistress => 'Ärevus ja mure';

  @override
  String get azkarCatForgiveness => 'Andestuse palumine';

  @override
  String get azkarCatPraise => 'Allahi ülistamine';

  @override
  String get widgetPromptTitle => 'Palveajad sinu avaekraanil';

  @override
  String get widgetPromptBody =>
      'Näe järgmist palvet ja otsest tagasiloendust rakendust avamata.';

  @override
  String get widgetPromptAdd => 'Lisa vidin';

  @override
  String get widgetPromptLater => 'Võib-olla hiljem';

  @override
  String get khatmTitle => 'Khatm planeerija';

  @override
  String get khatmSubtitle => 'Lõpeta kogu Quran graafikus';

  @override
  String get khatmChoosePlan => 'Lõpeta Quran';

  @override
  String khatmDays(int days) {
    return '$days päevaga';
  }

  @override
  String get khatmStart => 'Alusta plaani';

  @override
  String get khatmToday => 'Tänane lugemine';

  @override
  String khatmPages(int from, int to) {
    return 'Leheküljed $from – $to';
  }

  @override
  String get khatmMarkDone => 'Lugesin tänase osa';

  @override
  String get khatmTodayDone => 'Tänane osa on tehtud';

  @override
  String khatmProgress(int page) {
    return '$page / 604 lehekülge';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days päeva jäänud';
  }

  @override
  String get khatmCurrentPage => 'Loetud leheküljed';

  @override
  String get khatmFinished => 'Sa lõpetasid Qurani! Allah võtku see vastu.';

  @override
  String get khatmStartAgain => 'Alusta uut khatmi';

  @override
  String khatmCompleted(int count) {
    return 'Lõpetatud khatmid: $count';
  }

  @override
  String get khatmChangePlan => 'Muuda plaani';

  @override
  String get qadaTitle => 'Qada palved';

  @override
  String get qadaSubtitle => 'Jälgi vahele jäänud palveid järeletegemiseks';

  @override
  String qadaOwedTotal(int count) {
    return '$count palvet järele teha';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count järele tehtud';
  }

  @override
  String get qadaMakeUp => 'Tegin ühe järele';

  @override
  String get qadaEstimate => 'Lisa vahele jäänud päevad';

  @override
  String get qadaEstimateHint => 'Lisab päevas ühe igast palvest';

  @override
  String get qadaDaysField => 'Päevad';

  @override
  String get qadaAdd => 'Lisa';

  @override
  String khatmPerDay(int pages) {
    return 'Umbes $pages lehekülge päevas';
  }

  @override
  String get zakatTitle => 'Zakat kalkulaator';

  @override
  String get zakatSubtitle => '2,5% nisabi ületavatest säästudest';

  @override
  String get zakatAssets => 'Mis sul on';

  @override
  String get zakatCash => 'Sularaha ja pangakontode saldod';

  @override
  String get zakatGoldGrams => 'Kuld (grammid)';

  @override
  String get zakatSilverGrams => 'Hõbe (grammid)';

  @override
  String get zakatInvestments => 'Investeeringud ja kaubavarud';

  @override
  String get zakatReceivables => 'Sulle võlgnetav raha';

  @override
  String get zakatDebts => 'Praegu tasumisele kuuluvad võlad';

  @override
  String get zakatPrices => 'Tänased hinnad (grammi kohta)';

  @override
  String get zakatGoldPrice => 'Kulla hind';

  @override
  String get zakatSilverPrice => 'Hõbeda hind';

  @override
  String get zakatNisabBasis => 'Nisab põhineb';

  @override
  String get zakatGoldNisab => 'Kuld (85 g)';

  @override
  String get zakatSilverNisab => 'Hõbe (595 g)';

  @override
  String get zakatNetWealth => 'Zakatile kuuluv vara';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Tasumisele kuuluv Zakat';

  @override
  String get zakatBelowNisab => 'Alla nisabi: Zakatit ei ole vaja tasuda.';

  @override
  String get zakatNeedPrice =>
      'Sisesta kulla või hõbeda hind nisabi arvutamiseks.';

  @override
  String get zakatDisclaimer =>
      'Zakat on tasumisele kuuluv varalt, mida on hoitud terve kuuaasta. Erijuhtudel küsi õpetlaselt.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar ja sinu paastud';

  @override
  String ramadanDaysUntil(int days) {
    return '$days päeva Ramadanini';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadani $day. päev';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor lõpeb';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftarini';

  @override
  String get ramadanUntilSuhoor => 'Suhoori lõpuni';

  @override
  String get ramadanFastLog => 'Minu paastud';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total päeva paastutud';
  }

  @override
  String get ramadanFastHint => 'Puuduta päeva, et märkida see paastutuks.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor meeldetuletus';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutit enne Fajri, Ramadani ajal';

  @override
  String get ramadanSuhoorNotificationTitle => 'Aeg Suhoori jaoks';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr on kell $time. Söö ja joo enne seda.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoori ja Iftari jaoks on vaja palveaegu.';

  @override
  String get ramadanDuaIftar => 'Dua Iftaril';

  @override
  String get azkarCatIftar => 'Paastu lõpetamine';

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
  String get verseOfTheDay => 'Päeva Ayah';

  @override
  String get shortcutsNow => 'Praegu';

  @override
  String get shortcutKhatmToday => 'Tänane Qurani lugemine';

  @override
  String get shortcutStartKhatm => 'Planeeri khatm';

  @override
  String get hifzTitle => 'Päheõppimine';

  @override
  String get hifzSubtitle => 'Korda ayah\'e, kuni need jäävad meelde';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Korda iga ayah\'i';

  @override
  String get hifzRounds => 'Korda kogu vahemikku';

  @override
  String get hifzEndless => 'Kuni peatan';

  @override
  String get hifzHideText => 'Peida araabia tekst';

  @override
  String get hifzHideTextHint => 'Puuduta ayah\'i enda kontrollimiseks';

  @override
  String get hifzStart => 'Alusta päheõppimist';

  @override
  String get hifzStop => 'Peata';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · ring $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu ja Salah juhend';

  @override
  String get guideSubtitle => 'Samm-sammult';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Järgib levinud sunniitlikku praktikat. Mõned üksikasjad erinevad koolkondade vahel; järgi seda, mida sulle õpetati.';

  @override
  String guideStep(int n) {
    return 'Samm $n';
  }

  @override
  String get wudu1T => 'Kavatsus ja Bismillah';

  @override
  String get wudu1B =>
      'Tee südames kavatsus sooritada wudu ja ütle seejärel Bismillah.';

  @override
  String get wudu2T => 'Käte pesemine';

  @override
  String get wudu2B =>
      'Pese mõlemat kätt randmeteni kolm korda, ka sõrmede vahelt.';

  @override
  String get wudu3T => 'Suu loputamine';

  @override
  String get wudu3B => 'Võta vett suhu, loputa ja sülita välja, kolm korda.';

  @override
  String get wudu4T => 'Nina loputamine';

  @override
  String get wudu4B =>
      'Tõmba paremal käega vett ninna ja puhu vasakuga välja, kolm korda.';

  @override
  String get wudu5T => 'Näo pesemine';

  @override
  String get wudu5B =>
      'Pese kogu nägu, juuksepiirist lõuani ja kõrvast kõrvani, kolm korda.';

  @override
  String get wudu6T => 'Käsivarte pesemine';

  @override
  String get wudu6B =>
      'Pese paremat käsivart sõrmeotstest küünarnukini (kaasa arvatud) kolm korda, seejärel vasakut.';

  @override
  String get wudu7T => 'Pea pühkimine';

  @override
  String get wudu7B =>
      'Märgade kätega pühi pead eest taha ja tagasi, üks kord.';

  @override
  String get wudu8T => 'Kõrvade pühkimine';

  @override
  String get wudu8B =>
      'Pühi kõrvade sisemust nimetissõrmedega ja tagakülge pöialdega, üks kord.';

  @override
  String get wudu9T => 'Jalgade pesemine';

  @override
  String get wudu9B =>
      'Pese paremat jalga pahkluuni (kaasa arvatud) kolm korda, ka varvaste vahelt, seejärel vasakut.';

  @override
  String get wudu10T => 'Dua pärast wudu';

  @override
  String get wudu10B => 'Anna tunnistus ja palu Allahit, et Ta sind puhastaks.';

  @override
  String get salah1T => 'Pööra näoga Qibla poole';

  @override
  String get salah1B =>
      'Seisa wudu\'ga näoga Qibla poole ja tee südames palve kavatsus.';

  @override
  String get salah2T => 'Avatakbir';

  @override
  String get salah2B => 'Tõsta käed ja ütle alustuseks Allahu Akbar.';

  @override
  String get salah3T => 'Seismine ja retsiteerimine';

  @override
  String get salah3B =>
      'Aseta parem käsi vasaku peale. Retsiteeri Surah Al-Fatiha, seejärel mõni muu sura või mõned ayah\'d.';

  @override
  String get salah4T => 'Kummardus (rukoo)';

  @override
  String get salah4B =>
      'Ütle Allahu Akbar ja kummarda sirge seljaga, käed põlvedel.';

  @override
  String get salah5T => 'Tõusmine rukoost';

  @override
  String get salah5B =>
      'Tõuse püsti, öeldes esimest fraasi, ja sirgelt seistes teist.';

  @override
  String get salah6T => 'Põlvili langemine (sujood)';

  @override
  String get salah6B =>
      'Ütle Allahu Akbar ja langeta laup ja nina, mõlemad peopesad, mõlemad põlved ja varbad maha.';

  @override
  String get salah7T => 'Istumine sujoodide vahel';

  @override
  String get salah7B =>
      'Ütle Allahu Akbar, istu korraks ja tee teine sujood samamoodi. See lõpetab ühe rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Pärast iga teist rak\'ah\'d istu ja retsiteeri tashahhud.';

  @override
  String get salah9T => 'Õnnistused Prohvetile';

  @override
  String get salah9B =>
      'Viimases istumises pärast tashahhudi saada õnnistusi Prohvetile ﷺ.';

  @override
  String get salah10T => 'Lõpetav salam';

  @override
  String get salah10B =>
      'Pööra nägu paremale ja seejärel vasakule, öeldes iga kord As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Kohustuslikud rak\'ah\'d: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer sooritatud';
  }

  @override
  String get prayerDoneAccept => 'Allah võtku sinu palve vastu';

  @override
  String prayerDoneToday(int count) {
    return 'Täna: $count/5 palvet';
  }

  @override
  String get prayerDoneAllFive => 'Kõik viis palvet täna sooritatud!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Jätka';

  @override
  String get prayerDoneDouble => 'x2 · Vaata reklaami';

  @override
  String get prayerDoneDoubled => 'Kahekordistatud!';

  @override
  String get alarmStop => 'PEATA';

  @override
  String get alarmSwipeHint => 'Peatamiseks pühkige üles või alla';

  @override
  String get alarmOpenApp => 'Ava rakendus';

  @override
  String get splashAdsNotice => 'See toiming võib sisaldada reklaame';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Pärast $fajr ja pärast $asr';
  }

  @override
  String get azkarDoneToday => 'Täna tehtud';

  @override
  String get skinsTitle => 'Kujundused';

  @override
  String get skinsSettingsSubtitle => 'Rakenduse kujundused ja tasbihi helmed';

  @override
  String get skinsTabApp => 'Rakenduse kujundus';

  @override
  String get skinsTabBeads => 'Tasbihi helmed';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Sügav smaragd pehme kullaga';

  @override
  String get skinDesert => 'Kõrbehämarik';

  @override
  String get skinDesertDesc => 'Soe liiv, merevaigukuld valgus, düünid';

  @override
  String get skinMedina => 'Medina öö';

  @override
  String get skinMedinaDesc => 'Südaöine indigo, poolkuu ja tähed';

  @override
  String get skinAndalus => 'Andalusia rubiin';

  @override
  String get skinAndalusDesc => 'Burgundia ja roosakuld hobuserauakaarte all';

  @override
  String get skinIsfahan => 'Isfahani plaadid';

  @override
  String get skinIsfahanDesc =>
      'Türkiissinine plaatmuster kaheksatipuliste tähtedega';

  @override
  String get skinAmethyst => 'Ametüst';

  @override
  String get skinAmethystDesc => 'Violetne öö põimunud ringidega';

  @override
  String get skinOnyxGold => 'Oonüks ja kuld';

  @override
  String get skinOnyxGoldDesc => 'Süsimust, puhas kuldne võre ja raam';

  @override
  String get skinRamadan => 'Ramadani öö';

  @override
  String get skinRamadanDesc =>
      'Kuninglik sinine, kuldsed laternad, kuplid ja poolkuu';

  @override
  String get beadWood => 'Agarpuit';

  @override
  String get beadJade => 'Roheline jade';

  @override
  String get beadOnyx => 'Must oonüks';

  @override
  String get beadLapis => 'Lasuriit';

  @override
  String get beadCarnelian => 'Punane karneool';

  @override
  String get beadPearl => 'Pärl';

  @override
  String get beadAmethyst => 'Ametüst';

  @override
  String get beadTurquoise => 'Türkiis';

  @override
  String get beadTigersEye => 'Tiigrisilm';

  @override
  String get beadGolden => 'Kuldne filigraan';

  @override
  String get skinInUse => 'Kasutusel';

  @override
  String get skinApply => 'Rakenda';

  @override
  String get skinFree => 'Tasuta';

  @override
  String get skinLocked => 'Lukus';

  @override
  String skinUnlockHasanat(String count) {
    return 'Saavuta $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Saavuta $count dhikri';
  }

  @override
  String get skinWatchAd => 'Vaata reklaami: proovi 3 päeva';

  @override
  String get skinPremiumOnly => 'Ainult Premium';

  @override
  String get skinGetPremium => 'Ava igaveseks Premiumiga';

  @override
  String get skinAdNotReady =>
      'Reklaam pole veel valmis. Proovi hetke pärast uuesti.';

  @override
  String skinUnlockedToast(String name) {
    return '$name avatud!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Sinu Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Sinu dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Vali helmed';

  @override
  String skinTrialLeft(String time) {
    return 'Prooviaeg · jäänud $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name avatud 3 päevaks';
  }

  @override
  String get skinRamadanFreeHint => 'Tasuta igal ramadaanil';

  @override
  String get skinsTabFrames => 'Raamid';

  @override
  String get frameHint => 'Raam suura pealkirja ümber. Kõik tasuta.';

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
  String get frameNone => 'Raamita';

  @override
  String get frameCartouche => 'Kartušš';

  @override
  String get frameClassic => 'Klassikaline kuld';

  @override
  String get frameMihrab => 'Mihrabi kaar';

  @override
  String get frameOttoman => 'Osmanite';

  @override
  String get frameStar => 'Tähekujulised otsad';

  @override
  String get frameVine => 'Viinapuuvits';

  @override
  String get frameBeads => 'Pärlipiire';

  @override
  String get frameRoyal => 'Kuninglik kroon';

  @override
  String get notificationPermissionNeeded =>
      'Selle meeldetuletuse saamiseks luba seadetes teavitused.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Uued teemad ja helmed: proovi kõiki 7 päeva tasuta. Jäänud $time';
  }

  @override
  String get newBadge => 'UUS';

  @override
  String get iapSuccessTitle => 'Ost sooritatud';

  @override
  String iapSuccessBody(String product) {
    return '$product on nüüd sinu oma. Aitäh rakenduse toetamise eest!';
  }

  @override
  String get iapRestoredTitle => 'Ost taastatud';

  @override
  String iapRestoredBody(String product) {
    return '$product on sellel seadmel taas aktiivne.';
  }

  @override
  String get iapFailedTitle => 'Ost ei õnnestunud';

  @override
  String get iapFailedBody =>
      'Raha ei ole maha võetud. Kontrolli ühendust ja makseviisi ning proovi uuesti.';

  @override
  String get iapUnlockSkins => 'Kõik teemad ja tasbihi helmed on avatud';

  @override
  String get iapChooseTheme => 'Vali teema';

  @override
  String get hifzGuide =>
      'Puuduta siin, et pähe õppida: korda salme ja peida tekst, et end proovile panna';

  @override
  String get gotIt => 'Selge';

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
}
