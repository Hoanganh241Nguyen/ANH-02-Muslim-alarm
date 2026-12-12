// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get week => 'Săptămână';

  @override
  String get month => 'Lună';

  @override
  String get lifetime => 'Tot timpul';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ia o pauză de la muncă și fă-ți timp pentru Allah.';

  @override
  String get prayerAlarmDefaultName => 'Rugăciune';

  @override
  String productUnavailable(Object id) {
    return 'Produsul $id nu este disponibil pentru cumpărare.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Achiziția $productId a reușit!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Achiziția $productId a fost restaurată!';
  }

  @override
  String daysCount(Object count) {
    return '$count zile';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'URMEAZĂ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Distanța până la Mecca: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Amintește-mi peste $minutes minute';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Este timpul pentru rugăciunea $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Rundă: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language selectată';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Pagina $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: versetul $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count versete';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah nr.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current din $total Ayahs';
  }

  @override
  String get selectSurah => 'Alege Surah';

  @override
  String get meccan => 'MECANĂ';

  @override
  String get medinan => 'MEDINEZĂ';

  @override
  String levelNumber(Object level) {
    return 'NIVELUL $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqara 2:238)';

  @override
  String get text1juz => '1 juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 pagini';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 de pagini';

  @override
  String get text28cclearsky => '28°C - Cer senin';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 pagini';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Despre';

  @override
  String get aboutQuranPro => 'Despre Quran Pro';

  @override
  String get activity => 'Activitate';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reclama se încarcă. Încearcă din nou în curând.';

  @override
  String get addCustomDhikr => 'Adaugă dhikr personalizat';

  @override
  String get addCustomDhikr2 => 'Adaugă dhikr personalizat';

  @override
  String get addDhikr => 'Adaugă dhikr';

  @override
  String get adjustPosition => 'AJUSTEAZĂ POZIȚIA';

  @override
  String get afternoon => 'DUPĂ-AMIAZĂ';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ALINIAT CU QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Toată lauda I se cuvine lui Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Toate funcțiile premium la preț redus';

  @override
  String get allInOneQuranApp => 'Aplicație completă pentru Coran';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah îmi este de ajuns; nu există altă divinitate în afară de El';

  @override
  String get allahIsTheGreatest => 'Allah este Cel mai Mare';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Permite accesul la locație sau apasă „Reîncearcă” pentru a folosi programul de rezervă.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Permite notificările pentru a primi orele rugăciunilor și mementouri zilnice.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Permite aplicației să ruleze în fundal';

  @override
  String get app => 'Aplicație';

  @override
  String get arabic => 'Arabă';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Med.';

  @override
  String get ayah => 'Verset';

  @override
  String get batteryOptimization => 'Optimizarea bateriei';

  @override
  String get beautifulWidgets => 'Widgeturi frumoase';

  @override
  String get bestValue => 'CEA MAI BUNĂ OFERTĂ';

  @override
  String get blackOnyx => 'Onix negru';

  @override
  String get bookmarks => 'Marcaje';

  @override
  String get brightIvoryInterface => 'Interfață luminoasă, fildeș';

  @override
  String get calculatingDistance => 'Se calculează distanța...';

  @override
  String get calibrateYourDirection => 'Calibrează direcția';

  @override
  String get cancel => 'Anulează';

  @override
  String get change => 'Schimbă';

  @override
  String get changeTasbihMode => 'Schimbi modul tasbih?';

  @override
  String get chooseDhikr => 'Alege dhikr';

  @override
  String get chooseDisplayLanguage => 'Alege limba de afișare';

  @override
  String get chooseTheme => 'Alege tema';

  @override
  String get chooseYourPreferredLanguage => 'Alege limba preferată';

  @override
  String get clickOrSwipeToCount => 'Apasă sau glisează pentru a număra';

  @override
  String get close => 'Închide';

  @override
  String get closeCustomGoal => 'Închide obiectivul personalizat';

  @override
  String get completeAtLeast33Dhikr => 'Fă cel puțin 33 de dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Leagă-ți inima de Sfântul Coran.';

  @override
  String get continueReading => 'Continuă lectura';

  @override
  String get countsPerRound => 'Repetări pe rundă';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Îți creezi colecția cu pietre spirituale lucrate cu măiestrie.';

  @override
  String get current => 'CURENT';

  @override
  String get current2 => 'Curent';

  @override
  String get currentLocationToMecca => 'De la locația curentă la Mecca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Progresul curent va fi resetat pentru noul mod.';

  @override
  String get currentStreak => 'Seria curentă';

  @override
  String get custom => 'Personalizat';

  @override
  String get customDhikr => 'Dhikr personalizat';

  @override
  String get customGoal => 'Obiectiv personalizat';

  @override
  String get customPrayerSounds => 'Sunete personalizate pentru rugăciune';

  @override
  String get dailyGoal => 'Obiectiv zilnic';

  @override
  String get dailyQuests => 'Misiuni zilnice';

  @override
  String get dailyQuranReminder => 'Memento zilnic pentru Coran';

  @override
  String get dailyReminders => 'Mementouri zilnice';

  @override
  String get dailyTasbih => 'Tasbih zilnic';

  @override
  String get dark => 'Închis';

  @override
  String get dawn => 'ZORI';

  @override
  String get debug => 'Depanare';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Activitate dhikr';

  @override
  String get dhuAlHijjah => 'Dhu al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu al-Qadah';

  @override
  String get dhuhr => 'Zuhr';

  @override
  String get direction => 'DIRECȚIE';

  @override
  String get disableBatteryOptimization => 'Dezactivează optimizarea bateriei';

  @override
  String get disableOptimization => 'DEZACTIVEAZĂ OPTIMIZAREA';

  @override
  String get distance => 'DISTANȚĂ';

  @override
  String get e => 'E';

  @override
  String get eGHasbunallah => 'ex. HasbunAllah';

  @override
  String get east => 'Est';

  @override
  String get enableAutoStart => 'Activează pornirea automată';

  @override
  String get enableNotifications => 'Activează notificările';

  @override
  String get notificationsEnabled => 'Notificări activate';

  @override
  String get enableReminders => 'Activează mementourile';

  @override
  String get english => 'Engleză';

  @override
  String get enterYourName => 'Introdu numele tău';

  @override
  String get equipped => 'ECHIPAT';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Tot ce îți trebuie pentru o experiență mai bună cu Coranul.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Feedback';

  @override
  String get first => 'Primul';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Pentru cele mai precise rezultate, ține telefonul orizontal și departe de obiecte magnetice.';

  @override
  String get free => 'Gratuit';

  @override
  String get fullBundle => 'Pachet complet';

  @override
  String get getAnAdFreeExperienceForever =>
      'Bucură-te de o experiență fără reclame, pentru totdeauna';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Primește mementouri să citești și rămâi constant.';

  @override
  String get getStarted => 'Să începem';

  @override
  String get gloryAndPraiseBeToAllah => 'Slavă și laudă lui Allah';

  @override
  String get gloryBeToAllah => 'Slavă lui Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Slavă lui Allah, Cel Măreț';

  @override
  String get goToHome => 'Mergi la ecranul principal';

  @override
  String get goldenEngraved => 'Gravat auriu';

  @override
  String get greenJade => 'Jad verde';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Vibrații';

  @override
  String get hasanatHub => 'Centrul hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Acasă';

  @override
  String get howYourDataIsHandled => 'Cum sunt gestionate datele tale';

  @override
  String get iSeekForgivenessFromAllah => 'Îi cer iertare lui Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Caut adăpost la Allah de șeitanul cel blestemat';

  @override
  String get immediateAlerts => 'Alerte imediate';

  @override
  String get inTheNameOfAllah => 'În numele lui Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Cu adevărat, ai lui Allah suntem și la El ne întoarcem';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isha';

  @override
  String get jumadaAlAwwal => 'Jumada al-Awwal';

  @override
  String get jumadaAlThani => 'Jumada al-Thani';

  @override
  String get juz => 'JUZ';

  @override
  String get juz2 => 'Juz';

  @override
  String get keepAdhanAlarmsReliable => 'Menține fiabile alarmele adhan';

  @override
  String get keepItUpYouReDoingGreat =>
      'Continuă tot așa! Te descurci de minune.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Menține fiabile chemările la rugăciune, chiar și când aplicația este închisă.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Limbă';

  @override
  String get lapisLazuli => 'Lapislazuli';

  @override
  String get last7Days => 'Ultimele 7 zile';

  @override
  String get later => 'MAI TÂRZIU';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Să începem frumoasa ta călătorie cu Coranul.';

  @override
  String get letSPersonalizeYourExperience => 'Să îți personalizăm\nexperiența';

  @override
  String get light => 'Deschis';

  @override
  String get lightMode => 'Mod luminos';

  @override
  String get listenToOrReadAnyAyahToday => 'Ascultă sau citește un verset azi';

  @override
  String get locating => 'Se localizează...';

  @override
  String get location => 'Locație';

  @override
  String get locationPermissionsAreDenied => 'Accesul la locație este refuzat';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Accesul la locație este refuzat permanent.';

  @override
  String get locationServicesAreDisabled =>
      'Serviciile de localizare sunt dezactivate.';

  @override
  String get longestStreak => 'Cea mai lungă serie';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Poate mai târziu';

  @override
  String get meccaSaudiArabia => 'Mecca, Arabia Saudită';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Domnul meu, iartă și ai milă';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Domnul meu, am nevoie de orice bine îmi trimiți';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Domnul meu, sporește-mi cunoașterea';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Domnul meu, fă-o ușoară și nu o îngreuna';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Nume (opțional)';

  @override
  String get next => 'Următorul';

  @override
  String get nextDhikr => 'Dhikr următor';

  @override
  String get nextPrayer => 'URMĂTOAREA RUGĂCIUNE';

  @override
  String get night => 'NOAPTE';

  @override
  String get nightEmeraldInterface => 'Interfață smarald pentru noapte';

  @override
  String get noBookmarksYet => 'Niciun marcaj încă';

  @override
  String get noon => 'AMIAZĂ';

  @override
  String get north => 'Nord';

  @override
  String get northeast => 'Nord-est';

  @override
  String get northwest => 'Nord-vest';

  @override
  String get notificationsAlarm => 'Notificări și alarmă';

  @override
  String get notificationsForPrayerTimes =>
      'Notificări pentru orele rugăciunilor';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'O, Allah, binecuvântează-l pe Muhammad';

  @override
  String get oEverLivingOSustainer => 'O, Veșnic Viu, o, Susținătorule';

  @override
  String get openAutoStart => 'DESCHIDE PORNIREA AUTOMATĂ';

  @override
  String get optimizeAdhanPerformance => 'Optimizează performanța adhanului';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Domnul nostru, dăruiește-ne bine în această lume';

  @override
  String get page => 'PAGINA';

  @override
  String get pearl => 'Perlă';

  @override
  String get personalizeYourAdhanNotifications =>
      'Personalizează notificările adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Laudă lui Allah, Domnul lumilor';

  @override
  String get prayerAlarms => 'Alarme pentru rugăciune';

  @override
  String get prayerSchedule => 'Programul rugăciunilor';

  @override
  String get prayerTimeNotifications => 'Notificări pentru ora rugăciunii';

  @override
  String get prayerTimesAreLoading => 'Se încarcă orele rugăciunilor';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Orele rugăciunilor, qibla, lectura Coranului și tasbih într-un singur însoțitor zilnic.';

  @override
  String get prayerQuranQibla => 'RUGĂCIUNE • CORAN • QIBLA';

  @override
  String get premiumThemes => 'Teme premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Îți pregătim călătoria spirituală...';

  @override
  String get previousDhikr => 'Dhikr anterior';

  @override
  String get privacyChoices => 'Opțiuni de confidențialitate';

  @override
  String get privacyPolicy => 'Politica de confidențialitate';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Busola qibla';

  @override
  String get qiblaMap => 'Harta Qibla';

  @override
  String get quran => 'Coran';

  @override
  String get quranPlayback => 'Redare Coran';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro reunește orele rugăciunilor, qibla, lectura Coranului și tasbih într-un singur însoțitor zilnic, simplu.';

  @override
  String get quranProPreferences => 'Preferințe Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro stochează preferințele de configurare și de progres local, pe acest dispozitiv. Datele analitice pot fi folosite pentru a îmbunătăți stabilitatea și calitatea.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro stochează progresul tău la tasbih local, pe acest dispozitiv. Datele analitice pot fi folosite pentru a îmbunătăți stabilitatea aplicației și calitatea produsului.';

  @override
  String get quranRecitation => 'Recitarea Coranului';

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
  String get rabiAlThani => 'Rabi al-Thani';

  @override
  String get rateApp => 'Evaluează aplicația';

  @override
  String get rateQuranPro => 'Evaluează Quran Pro';

  @override
  String get readListen => 'Citește și ascultă';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Citește Coranul cu recitări frumoase.';

  @override
  String get recent => 'Recente';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Recomandat pentru Xiaomi, Oppo, Vivo și Huawei';

  @override
  String get redCarnelian => 'Carneol roșu';

  @override
  String get remindMeAt => 'Amintește-mi la';

  @override
  String get removeAds => 'Elimină reclamele';

  @override
  String get requestingLocationPermission =>
      'Se solicită accesul la locație...';

  @override
  String get reset => 'Resetează';

  @override
  String get retry => 'Reîncearcă';

  @override
  String get returnToCompass => 'Înapoi la busolă';

  @override
  String get s => 'S';

  @override
  String get save => 'Salvează';

  @override
  String get saveGoal => 'Salvează obiectivul';

  @override
  String get searchSurahNumberArabic => 'Caută sură, număr, arabă...';

  @override
  String get searchSurah => 'Caută sură...';

  @override
  String get selectLanguage => 'Selectează limba';

  @override
  String get selectTheThemeYouLike => 'Alege tema care îți place';

  @override
  String get selectYourBead => 'Alege mărgeaua';

  @override
  String get shop => 'Magazin';

  @override
  String get shopCustomization => 'Magazin și personalizare';

  @override
  String get sound => 'Sunet';

  @override
  String get south => 'Sud';

  @override
  String get southeast => 'Sud-est';

  @override
  String get southwest => 'Sud-vest';

  @override
  String get specialOccasionsAndMore => 'Ocazii speciale și altele';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Evaluarea în magazin va fi disponibilă când listarea de producție va fi gata.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'APUS';

  @override
  String get supportQuranProOnTheStore => 'Susține Quran Pro în magazin';

  @override
  String get surah => 'Sură';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Setări tasbih';

  @override
  String get tellUsWhatToImprove => 'Spune-ne ce să îmbunătățim';

  @override
  String get termsOfUse => 'Termeni de utilizare';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Mulțumim că folosești Quran Pro. Evaluarea în magazin va fi disponibilă când listarea de producție va fi gata.';

  @override
  String get thereIsNoDeityExceptAllah =>
      'Nu există altă divinitate în afară de Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Nu există putere și nici tărie decât prin Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Astfel putem personaliza mementourile și urmări progresul tău.';

  @override
  String get tigerSEye => 'Ochi de tigru';

  @override
  String get today => 'Azi';

  @override
  String get total => 'Total';

  @override
  String get totalHasanat => 'TOTAL HASANAT';

  @override
  String get trackProgress => 'Urmărește progresul';

  @override
  String get trackYourReadingAndAchievements =>
      'Urmărește-ți lectura și realizările.';

  @override
  String get tryAgain => 'Încearcă din nou';

  @override
  String get undo => 'Revenire';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Deblochează toate temele și personalizările aplicației';

  @override
  String get usageGuidelines => 'Reguli de utilizare';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Folosește Quran Pro cu respect, pentru rugăciune personală, învățare și rutina islamică zilnică.';

  @override
  String get viewAll => 'Vezi tot';

  @override
  String get w => 'V';

  @override
  String get welcome => 'Bun venit';

  @override
  String get west => 'Vest';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Totul e gata!';

  @override
  String get yourProgress => 'Progresul tău';

  @override
  String get continueLabel => 'Continuă';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Indoneziană';

  @override
  String get turkish => 'Turcă';

  @override
  String get vietnamese => 'Vietnameză';

  @override
  String get turquoise => 'Turcoaz';

  @override
  String get wood => 'Lemn';

  @override
  String get left => 'rămas';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Rămâi inspirat pe ecranul principal.';

  @override
  String get settings => 'Setări';

  @override
  String get rounds => 'Runde';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Mementouri de rugăciune și alarmă pe tot ecranul';

  @override
  String get holyMessage => 'Memento zilnic';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Toate setările aplicației într-un singur loc';

  @override
  String get aboutQuranProDescription =>
      'Orele de rugăciune, Qibla, citirea Quranului și Tasbih într-un singur companion zilnic.';

  @override
  String get feedbackDescription =>
      'Trimite feedback la support@quranpro.app. Sugestiile tale ajută la îmbunătățirea Rugăciunii, Quranului, Qiblei și Tasbih.';

  @override
  String get stopAudio => 'Oprește audio';

  @override
  String get previousAyah => 'Ayah anterior';

  @override
  String get nextAyah => 'Ayah următor';

  @override
  String get reminderRing => 'Sunet activat';

  @override
  String get reminderVibrate => 'Doar vibrație';

  @override
  String get reminderSilent => 'Dezactivat';

  @override
  String get darkMode => 'Mod întunecat';

  @override
  String get unlimited => 'Nelimitat';

  @override
  String get skip => 'Omite';

  @override
  String get productUnavailableFriendly =>
      'Acest articol nu este disponibil acum. Încearcă din nou mai târziu.';

  @override
  String get restorePurchases => 'Restaurează achizițiile';

  @override
  String get calibratingCompass =>
      'Se calibrează… mișcă telefonul în formă de 8';

  @override
  String get estimatedLocation => 'Locație estimată';

  @override
  String get exploreMore => 'Explorează';

  @override
  String get dailyToolkit => 'Instrumente islamice zilnice';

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
  String get namesOfAllah => 'Cele 99 de nume ale lui Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Caută nume sau înțelesuri';

  @override
  String get noNamesFound => 'Nu s-au găsit nume';

  @override
  String get islamicCalendar => 'Calendar islamic';

  @override
  String get hijriCalendarSubtitle => 'Date Hijri și evenimente islamice';

  @override
  String get upcomingIslamicEvents => 'Evenimente viitoare';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Peste $count de zile',
      few: 'Peste $count zile',
      one: 'Mâine',
      zero: 'Astăzi',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Anul Nou islamic';

  @override
  String get eventAshura => 'Ziua Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra și Mi\'raj';

  @override
  String get eventMidShaban => 'Mijlocul lunii Sha\'ban';

  @override
  String get eventRamadanStart => 'Începutul Ramadanului';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Ziua Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Datele Hijri sunt calculate (Umm al-Qura) și pot diferi cu o zi față de observarea locală a lunii.';

  @override
  String get calendarHijri => 'Hegira';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Cei mai buni dintre voi sunt cei cu cele mai bune maniere și caracter. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah nu se uită la înfățișarea și averea voastră, ci se uită la inimile și faptele voastre. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Faptele cele mai iubite de Allah sunt cele mai constante, chiar dacă sunt mici. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Blândețea este un semn al credinței, iar cine nu este blând nu are credință. (Muslim)';

  @override
  String get holyMessageText5 => 'Spune un cuvânt bun sau taci. (Bukhari)';

  @override
  String get aboutTagline =>
      'Companionul tău zilnic pentru rugăciune, Quran și pomenirea lui Allah.';

  @override
  String get aboutFeaturesTitle => 'Ce găsești înăuntru';

  @override
  String get aboutFeaturePrayerTitle => 'Orele de rugăciune și Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Ore precise pentru locația ta, cu alarme Adhan pe tot ecranul.';

  @override
  String get aboutFeatureQiblaTitle => 'Direcția Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'O busolă care arată spre Kaaba oriunde te-ai afla.';

  @override
  String get aboutFeatureQuranTitle => 'Citește Quranul';

  @override
  String get aboutFeatureQuranBody =>
      'Toate cele 114 surahs, cu semne de carte pentru a continua de unde ai rămas.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih digital';

  @override
  String get aboutFeatureTasbihBody =>
      'Numără-ți dhikr-ul cu o singură atingere.';

  @override
  String get aboutFeatureNamesTitle => '99 de nume și calendar islamic';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, date Hijri și sărbători islamice.';

  @override
  String get aboutFeatureReminderTitle => 'Mementouri zilnice și serii';

  @override
  String get aboutFeatureReminderBody =>
      'Un hadith în fiecare zi și serii care te ajută să fii constant.';

  @override
  String get prayerTracker => 'Jurnal de rugăciuni';

  @override
  String get prayerTrackerSubtitle => 'Bifează rugăciunile făcute';

  @override
  String prayedToday(int count) {
    return '$count/5 rugăciuni astăzi';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Marchează $prayer ca făcută';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer nu a început încă';
  }

  @override
  String get tapTimelineToMark => 'Atinge o oră de rugăciune pentru a o bifa';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer marcată ca făcută (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie de $count de zile',
      few: 'Serie de $count zile',
      one: 'Serie de 1 zi',
      zero: 'Nicio serie încă',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Finalizare';

  @override
  String get totalPrayersLogged => 'Rugăciuni înregistrate';

  @override
  String get todayPrayers => 'Astăzi';

  @override
  String get fullDayStreakHint =>
      'O serie numără zilele cu toate cele cinci rugăciuni bifate.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Concentrează-te pe închinarea ta, fără reclame.';

  @override
  String get paywallChoosePlan => 'Alege planul';

  @override
  String paywallContinue(String price) {
    return 'Continuă · $price';
  }

  @override
  String get paywallOneTimeNote => 'Plată unică. Nu este un abonament.';

  @override
  String get paywallBenefitNoAds => 'Fără reclame pe niciun ecran';

  @override
  String get paywallBenefitFocus =>
      'Citește Quranul și roagă-te fără întreruperi';

  @override
  String get paywallBenefitLifetime =>
      'Plătești o dată, păstrezi pentru totdeauna';

  @override
  String get paywallBenefitSupport =>
      'Susține viitoarele actualizări Quran Pro';

  @override
  String get paywallLifetime => 'Pe viață';

  @override
  String get periodModeTitle => 'Mod menstruație';

  @override
  String get periodModeOff =>
      'Întrerupe urmărirea în zilele în care nu te rogi. Seria ta este păstrată.';

  @override
  String periodModeOn(String date) {
    return 'Activ din $date. Aceste zile nu îți întrerup seria.';
  }

  @override
  String get periodExcusedDay => 'Scutită';

  @override
  String get periodLongPressHint =>
      'Ține apăsat pe o dată pentru a o marca drept zi scutită.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Este vineri: pregătește-te pentru Jumu\'ah și citește Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Memento de vineri';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah și Surah Al-Kahf, vineri la 10:00';

  @override
  String get azkarMorning => 'Azkar de dimineață';

  @override
  String get azkarEvening => 'Azkar de seară';

  @override
  String get azkarMorningReminderBody =>
      'Începe ziua cu pomenirea de dimineață.';

  @override
  String get azkarEveningReminderBody =>
      'Este timpul pentru pomenirea de seară.';

  @override
  String get azkarReminderSetting => 'Mementouri Azkar';

  @override
  String get azkarReminderSettingSubtitle =>
      'Dimineața la 7:00 și seara la 17:00';

  @override
  String get islamicRemindersChannel => 'Mementouri islamice';

  @override
  String get addHomeWidget => 'Adaugă widget pe ecranul principal';

  @override
  String get addHomeWidgetSubtitle =>
      'Următoarea rugăciune și numărătoarea inversă dintr-o privire';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcher-ul tău nu poate adăuga widgeturi din aplicație. Ține apăsat pe ecranul principal, deschide Widgeturi și alege Quran Pro.';

  @override
  String get countdownNotification => 'Numărătoare inversă în notificări';

  @override
  String get countdownNotificationSubtitle =>
      'Păstrează următoarea rugăciune și timpul rămas în bara de notificări';

  @override
  String get azkarTitle => 'Duas și Azkar';

  @override
  String get azkarSubtitle => 'Pomenire zilnică din Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Repetă $count×';
  }

  @override
  String get azkarTapToCount => 'Atinge cardul pentru a număra';

  @override
  String get azkarDone => 'Gata';

  @override
  String get azkarAllDone =>
      'Totul este gata. Fie ca Allah să o primească de la tine.';

  @override
  String get azkarReset => 'Începe din nou';

  @override
  String azkarSource(String source) {
    return 'Sursă: $source';
  }

  @override
  String get azkarCatMorning => 'Dimineață';

  @override
  String get azkarCatEvening => 'Seară';

  @override
  String get azkarCatAfterPrayer => 'După rugăciune';

  @override
  String get azkarCatSleep => 'Înainte de culcare';

  @override
  String get azkarCatWaking => 'La trezire';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Moschee';

  @override
  String get azkarCatHome => 'Ieșirea și intrarea în casă';

  @override
  String get azkarCatFood => 'Masa';

  @override
  String get azkarCatTravel => 'Călătorie';

  @override
  String get azkarCatDistress => 'Anxietate și necaz';

  @override
  String get azkarCatForgiveness => 'Cererea iertării';

  @override
  String get azkarCatPraise => 'Slăvirea lui Allah';

  @override
  String get widgetPromptTitle => 'Orele de rugăciune pe ecranul principal';

  @override
  String get widgetPromptBody =>
      'Vezi următoarea rugăciune și o numărătoare inversă live fără a deschide aplicația.';

  @override
  String get widgetPromptAdd => 'Adaugă widget';

  @override
  String get widgetPromptLater => 'Poate mai târziu';

  @override
  String get khatmTitle => 'Plan Khatm';

  @override
  String get khatmSubtitle => 'Termină tot Quranul conform planului';

  @override
  String get khatmChoosePlan => 'Termină Quranul în';

  @override
  String khatmDays(int days) {
    return '$days zile';
  }

  @override
  String get khatmStart => 'Începe planul';

  @override
  String get khatmToday => 'Citirea de astăzi';

  @override
  String khatmPages(int from, int to) {
    return 'Paginile $from – $to';
  }

  @override
  String get khatmMarkDone => 'Am citit porția de astăzi';

  @override
  String get khatmTodayDone => 'Porția de astăzi este gata';

  @override
  String khatmProgress(int page) {
    return '$page / 604 pagini';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days zile rămase';
  }

  @override
  String get khatmCurrentPage => 'Pagini citite';

  @override
  String get khatmFinished =>
      'Ai terminat Quranul! Fie ca Allah să îl primească.';

  @override
  String get khatmStartAgain => 'Începe un nou khatm';

  @override
  String khatmCompleted(int count) {
    return 'Khatm-uri terminate: $count';
  }

  @override
  String get khatmChangePlan => 'Schimbă planul';

  @override
  String get qadaTitle => 'Rugăciuni Qada';

  @override
  String get qadaSubtitle =>
      'Urmărește rugăciunile ratate pentru a le recupera';

  @override
  String qadaOwedTotal(int count) {
    return '$count rugăciuni de recuperat';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count recuperate';
  }

  @override
  String get qadaMakeUp => 'Am recuperat una';

  @override
  String get qadaEstimate => 'Adaugă zile ratate';

  @override
  String get qadaEstimateHint => 'Adaugă câte o rugăciune de fiecare tip pe zi';

  @override
  String get qadaDaysField => 'Zile';

  @override
  String get qadaAdd => 'Adaugă';

  @override
  String khatmPerDay(int pages) {
    return 'Aproximativ $pages pagini pe zi';
  }

  @override
  String get zakatTitle => 'Calculator Zakat';

  @override
  String get zakatSubtitle => '2,5% din economiile peste nisab';

  @override
  String get zakatAssets => 'Ce deții';

  @override
  String get zakatCash => 'Numerar și solduri bancare';

  @override
  String get zakatGoldGrams => 'Aur (grame)';

  @override
  String get zakatSilverGrams => 'Argint (grame)';

  @override
  String get zakatInvestments => 'Investiții și mărfuri';

  @override
  String get zakatReceivables => 'Bani care ți se datorează';

  @override
  String get zakatDebts => 'Datorii scadente acum';

  @override
  String get zakatPrices => 'Prețurile de azi (pe gram)';

  @override
  String get zakatGoldPrice => 'Prețul aurului';

  @override
  String get zakatSilverPrice => 'Prețul argintului';

  @override
  String get zakatNisabBasis => 'Nisab calculat pe baza';

  @override
  String get zakatGoldNisab => 'Aur (85 g)';

  @override
  String get zakatSilverNisab => 'Argint (595 g)';

  @override
  String get zakatNetWealth => 'Avere supusă Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat datorat';

  @override
  String get zakatBelowNisab => 'Sub nisab: nu se datorează zakat.';

  @override
  String get zakatNeedPrice =>
      'Introdu prețul aurului sau al argintului pentru a calcula nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat se datorează pentru averea deținută un an lunar întreg. Pentru cazuri speciale, întreabă un savant.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar și zilele tale de post';

  @override
  String ramadanDaysUntil(int days) {
    return '$days zile până la Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ziua $day din Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Sfârșitul Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Până la Iftar';

  @override
  String get ramadanUntilSuhoor => 'Până la sfârșitul Suhoor';

  @override
  String get ramadanFastLog => 'Zilele mele de post';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total zile de post';
  }

  @override
  String get ramadanFastHint => 'Atinge o zi pentru a o marca drept postită.';

  @override
  String get ramadanSuhoorReminder => 'Memento Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Cu 45 de minute înainte de Fajr, în timpul Ramadanului';

  @override
  String get ramadanSuhoorNotificationTitle => 'Este timpul pentru Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr este la $time. Mănâncă și bea înainte de atunci.';
  }

  @override
  String get ramadanNeedLocation =>
      'Orele de rugăciune sunt necesare pentru Suhoor și Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua la Iftar';

  @override
  String get azkarCatIftar => 'Ruperea postului';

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
  String get verseOfTheDay => 'Ayah-ul zilei';

  @override
  String get shortcutsNow => 'Pentru acum';

  @override
  String get shortcutKhatmToday => 'Citirea Quranului de azi';

  @override
  String get shortcutStartKhatm => 'Planifică un khatm';

  @override
  String get hifzTitle => 'Memorizare';

  @override
  String get hifzSubtitle => 'Repetă ayah-urile până îți rămân în minte';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah-urile $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Repetă fiecare ayah';

  @override
  String get hifzRounds => 'Repetă tot intervalul';

  @override
  String get hifzEndless => 'Până opresc';

  @override
  String get hifzHideText => 'Ascunde textul arab';

  @override
  String get hifzHideTextHint => 'Atinge un ayah pentru a te verifica';

  @override
  String get hifzStart => 'Începe memorizarea';

  @override
  String get hifzStop => 'Oprește';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · runda $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Ghid Wudu și Salah';

  @override
  String get guideSubtitle => 'Pas cu pas';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Urmează practica sunnită comună. Unele detalii diferă între școli; urmează ceea ce ai fost învățat.';

  @override
  String guideStep(int n) {
    return 'Pasul $n';
  }

  @override
  String get wudu1T => 'Intenția și Bismillah';

  @override
  String get wudu1B =>
      'Fă în inimă intenția de a face wudu, apoi spune Bismillah.';

  @override
  String get wudu2T => 'Spală mâinile';

  @override
  String get wudu2B =>
      'Spală ambele mâini până la încheieturi de trei ori, inclusiv printre degete.';

  @override
  String get wudu3T => 'Clătește gura';

  @override
  String get wudu3B => 'Ia apă în gură, învârte-o și scuip-o, de trei ori.';

  @override
  String get wudu4T => 'Clătește nasul';

  @override
  String get wudu4B =>
      'Trage apă în nas cu mâna dreaptă și sufl-o afară cu stânga, de trei ori.';

  @override
  String get wudu5T => 'Spală fața';

  @override
  String get wudu5B =>
      'Spală toată fața, de la linia părului până la bărbie și de la o ureche la alta, de trei ori.';

  @override
  String get wudu6T => 'Spală brațele';

  @override
  String get wudu6B =>
      'Spală brațul drept de la vârful degetelor până la cot inclusiv de trei ori, apoi pe cel stâng.';

  @override
  String get wudu7T => 'Șterge capul';

  @override
  String get wudu7B =>
      'Cu mâinile ude, treci peste cap din față spre spate și înapoi, o dată.';

  @override
  String get wudu8T => 'Șterge urechile';

  @override
  String get wudu8B =>
      'Șterge interiorul urechilor cu degetele arătătoare și partea din spate cu degetele mari, o dată.';

  @override
  String get wudu9T => 'Spală picioarele';

  @override
  String get wudu9B =>
      'Spală piciorul drept până la gleznă inclusiv de trei ori, inclusiv printre degete, apoi pe cel stâng.';

  @override
  String get wudu10T => 'Dua după wudu';

  @override
  String get wudu10B =>
      'Mărturisește credința și roagă-l pe Allah să te purifice.';

  @override
  String get salah1T => 'Îndreaptă-te spre Qibla';

  @override
  String get salah1B =>
      'Stai în picioare cu fața spre Qibla, cu wudu, și fă în inimă intenția pentru rugăciune.';

  @override
  String get salah2T => 'Takbir de deschidere';

  @override
  String get salah2B => 'Ridică mâinile și spune Allahu Akbar pentru a începe.';

  @override
  String get salah3T => 'În picioare și recitarea';

  @override
  String get salah3B =>
      'Pune mâna dreaptă peste cea stângă. Recită Surah Al-Fatiha, apoi o altă surah sau câteva ayahs.';

  @override
  String get salah4T => 'Înclinarea (rukoo)';

  @override
  String get salah4B =>
      'Spune Allahu Akbar și înclină-te cu spatele drept și mâinile pe genunchi.';

  @override
  String get salah5T => 'Ridicarea din rukoo';

  @override
  String get salah5B =>
      'Ridică-te spunând prima formulă, apoi pe a doua când ești drept.';

  @override
  String get salah6T => 'Prosternarea (sujood)';

  @override
  String get salah6B =>
      'Spune Allahu Akbar și prosternează-te cu fruntea și nasul, ambele palme, ambii genunchi și degetele picioarelor pe pământ.';

  @override
  String get salah7T => 'Șederea între prosternări';

  @override
  String get salah7B =>
      'Spune Allahu Akbar, șezi puțin, apoi fă un al doilea sujood la fel. Astfel se încheie o rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'După fiecare a doua rak\'ah, șezi și recită tashahhud.';

  @override
  String get salah9T => 'Binecuvântări pentru Profet';

  @override
  String get salah9B =>
      'În ultima ședere, după tashahhud, trimite binecuvântări asupra Profetului ﷺ.';

  @override
  String get salah10T => 'Salam final';

  @override
  String get salah10B =>
      'Întoarce fața spre dreapta și apoi spre stânga, spunând de fiecare dată As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Rak\'ah-uri obligatorii: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer efectuată';
  }

  @override
  String get prayerDoneAccept => 'Fie ca Allah să-ți primească rugăciunea';

  @override
  String prayerDoneToday(int count) {
    return 'Astăzi: $count/5 rugăciuni';
  }

  @override
  String get prayerDoneAllFive =>
      'Toate cele cinci rugăciuni de azi au fost efectuate!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Continuă';

  @override
  String get prayerDoneDouble => 'x2 · Vezi o reclamă';

  @override
  String get prayerDoneDoubled => 'Dublat!';

  @override
  String get alarmStop => 'OPREȘTE';

  @override
  String get alarmSwipeHint => 'Glisează în sus sau în jos pentru a opri';

  @override
  String get alarmOpenApp => 'Deschide aplicația';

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
  String get splashAdsNotice => 'Această acțiune poate conține reclame';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'După $fajr și după $asr';
  }

  @override
  String get azkarDoneToday => 'Făcut azi';

  @override
  String get skinsTitle => 'Teme';

  @override
  String get skinsSettingsSubtitle =>
      'Teme ale aplicației și mărgele de tasbih';

  @override
  String get skinsTabApp => 'Tema aplicației';

  @override
  String get skinsTabBeads => 'Mărgele tasbih';

  @override
  String get skinEmerald => 'Smarald';

  @override
  String get skinEmeraldDesc => 'Smarald intens cu auriu discret';

  @override
  String get skinDesert => 'Amurg în deșert';

  @override
  String get skinDesertDesc => 'Nisip cald, lumină chihlimbar, dune';

  @override
  String get skinMedina => 'Noapte în Medina';

  @override
  String get skinMedinaDesc => 'Indigo de miezul nopții, semilună și stele';

  @override
  String get skinAndalus => 'Rubin andaluz';

  @override
  String get skinAndalusDesc => 'Vișiniu și aur roz sub arcade în potcoavă';

  @override
  String get skinIsfahan => 'Faianțe din Isfahan';

  @override
  String get skinIsfahanDesc => 'Faianță turcoaz cu stele cu opt colțuri';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'Noapte violet cu cercuri împletite';

  @override
  String get skinOnyxGold => 'Onix și aur';

  @override
  String get skinOnyxGoldDesc =>
      'Negru ca tăciunele, zăbrele și ramă din aur pur';

  @override
  String get skinRamadan => 'Noapte de Ramadan';

  @override
  String get skinRamadanDesc =>
      'Albastru regal, felinare aurii, cupole și semilună';

  @override
  String get beadWood => 'Lemn de agar';

  @override
  String get beadJade => 'Jad verde';

  @override
  String get beadOnyx => 'Onix negru';

  @override
  String get beadLapis => 'Lapislazuli';

  @override
  String get beadCarnelian => 'Carneol roșu';

  @override
  String get beadPearl => 'Perlă';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Turcoaz';

  @override
  String get beadTigersEye => 'Ochi de tigru';

  @override
  String get beadGolden => 'Filigran auriu';

  @override
  String get skinInUse => 'În uz';

  @override
  String get skinApply => 'Aplică';

  @override
  String get skinFree => 'Gratuit';

  @override
  String get skinLocked => 'Blocat';

  @override
  String skinUnlockHasanat(String count) {
    return 'Atinge $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Atinge $count dhikr';
  }

  @override
  String get skinWatchAd => 'Urmărește o reclamă: încearcă 3 zile';

  @override
  String get skinPremiumOnly => 'Doar Premium';

  @override
  String get skinGetPremium => 'Deblochează pentru totdeauna cu Premium';

  @override
  String get skinAdNotReady =>
      'Reclama nu este încă pregătită. Încearcă din nou peste puțin timp.';

  @override
  String skinUnlockedToast(String name) {
    return '$name a fost deblocat!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat-ul tău: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Dhikr-ul tău: $count';
  }

  @override
  String get skinChooseBeads => 'Alege mărgelele';

  @override
  String skinTrialLeft(String time) {
    return 'Probă · $time rămase';
  }

  @override
  String skinTrialToast(String name) {
    return '$name deblocat pentru 3 zile';
  }

  @override
  String get skinRamadanFreeHint => 'Gratuit în fiecare Ramadan';

  @override
  String get skinsTabFrames => 'Rame';

  @override
  String get frameHint => 'Ramă în jurul titlului surei. Toate gratuite.';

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
  String get frameNone => 'Fără ramă';

  @override
  String get frameCartouche => 'Cartuș';

  @override
  String get frameClassic => 'Auriu clasic';

  @override
  String get frameMihrab => 'Arc de mihrab';

  @override
  String get frameOttoman => 'Otoman';

  @override
  String get frameStar => 'Capete în stea';

  @override
  String get frameVine => 'Frunze de viță';

  @override
  String get frameBeads => 'Chenar de perle';

  @override
  String get frameRoyal => 'Coroană regală';

  @override
  String get notificationPermissionNeeded =>
      'Permite notificările din Setări pentru a primi acest memento.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Teme și mărgele noi: încearcă-le pe toate gratuit 7 zile. Mai sunt $time';
  }

  @override
  String get newBadge => 'NOU';

  @override
  String get iapSuccessTitle => 'Achiziție finalizată';

  @override
  String iapSuccessBody(String product) {
    return '$product este acum al tău. Îți mulțumim că susții aplicația!';
  }

  @override
  String get iapRestoredTitle => 'Achiziție restaurată';

  @override
  String iapRestoredBody(String product) {
    return '$product este din nou activ pe acest dispozitiv.';
  }

  @override
  String get iapFailedTitle => 'Achiziția nu a reușit';

  @override
  String get iapFailedBody =>
      'Nu ai fost taxat. Verifică conexiunea și metoda de plată, apoi încearcă din nou.';

  @override
  String get iapUnlockSkins =>
      'Toate temele și mărgelele de tasbih sunt deblocate';

  @override
  String get iapChooseTheme => 'Alege o temă';

  @override
  String get hifzGuide =>
      'Atinge aici pentru a memora: repetă versetele și ascunde textul ca să te verifici';

  @override
  String get gotIt => 'Am înțeles';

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
  String get alarmVibrateOnly => 'Doar vibrație pentru această rugăciune';

  @override
  String get prayerAlertQuestion => 'Cum să te anunțe orele de rugăciune?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Poți schimba asta pentru fiecare rugăciune pe ecranul principal.';

  @override
  String get inviteFriends => 'Invită prieteni';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Primești $points puncte în fiecare zi în care inviți';
  }

  @override
  String get inviteSheetTitle => 'Invită prieteni, câștigă puncte';

  @override
  String get inviteRewardYou => 'Tu, o dată pe zi';

  @override
  String get inviteRewardFriend => 'Prietenul tău, la instalare';

  @override
  String get inviteDoneToday => 'Primit azi, revino mâine';

  @override
  String get inviteSheetBody =>
      'Distribuie Quran Pro ca prietenii tăi să nu rateze nicio rugăciune. Punctele deblochează teme și mărgele de tasbih.';

  @override
  String get inviteShareButton => 'Distribuie linkul de invitație';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Folosesc Quran Pro pentru orele rugăciunilor cu adhan, qibla și Coranul. Instalează-l prin linkul meu și primești $points puncte gratuite: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Un cadou de bun venit de la prietenul tău';

  @override
  String get pointsTaskInvite => 'Invită un prieten';

  @override
  String get appNewsSetting => 'Noutăți despre aplicație';

  @override
  String get appNewsSettingSubtitle => 'Actualizări și mementouri ocazionale';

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
