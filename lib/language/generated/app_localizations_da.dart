// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get week => 'Uge';

  @override
  String get month => 'Måned';

  @override
  String get lifetime => 'Livstid';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Tag en pause fra dit arbejde, og giv tid til Allah.';

  @override
  String get prayerAlarmDefaultName => 'Bøn';

  @override
  String productUnavailable(Object id) {
    return 'Produktet $id kan ikke købes.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Køb af $productId gennemført!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Køb af $productId gendannet!';
  }

  @override
  String daysCount(Object count) {
    return '$count dage';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'NÆSTE: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Afstand til Mekka: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Mind mig om det om $minutes minutter';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Det er tid til $prayerName-bønnen';
  }

  @override
  String roundValue(Object round) {
    return 'Runde: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language valgt';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Side $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: vers $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count vers';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah nr.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current af $total ayat';
  }

  @override
  String get selectSurah => 'Vælg sura';

  @override
  String get meccan => 'MEKKANSK';

  @override
  String get medinan => 'MEDINANSK';

  @override
  String levelNumber(Object level) {
    return 'NIVEAU $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 sider';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 sider';

  @override
  String get text28cclearsky => '28°C - Klar himmel';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 sider';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Om';

  @override
  String get aboutQuranPro => 'Om Quran Pro';

  @override
  String get activity => 'Aktivitet';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reklamen indlæses. Prøv igen om lidt.';

  @override
  String get addCustomDhikr => 'Tilføj egen dhikr';

  @override
  String get addCustomDhikr2 => 'Tilføj Egen Dhikr';

  @override
  String get addDhikr => 'Tilføj dhikr';

  @override
  String get adjustPosition => 'JUSTER POSITION';

  @override
  String get afternoon => 'EFTERMIDDAG';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'RETTET MOD QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Al lovprisning tilkommer Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Alle premiumfunktioner til nedsat pris';

  @override
  String get allInOneQuranApp => 'Alt-i-én Koran-app';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah er mig nok; der er ingen gud undtagen Ham';

  @override
  String get allahIsTheGreatest => 'Allah er den Største';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Tillad placeringstilladelse, eller tryk på Prøv igen for at bruge reserveplanen.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Tillad notifikationer for at modtage bønnetider og daglige påmindelser.';

  @override
  String get allowTheAppToRunInTheBackground => 'Lad appen køre i baggrunden';

  @override
  String get app => 'App';

  @override
  String get arabic => 'Arabisk';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Gns.';

  @override
  String get ayah => 'Vers';

  @override
  String get batteryOptimization => 'Batterioptimering';

  @override
  String get beautifulWidgets => 'Smukke widgets';

  @override
  String get bestValue => 'BEDSTE VÆRDI';

  @override
  String get blackOnyx => 'Sort onyks';

  @override
  String get bookmarks => 'Bogmærker';

  @override
  String get brightIvoryInterface => 'Lys elfenbensgrænseflade';

  @override
  String get calculatingDistance => 'Beregner afstand...';

  @override
  String get calibrateYourDirection => 'Kalibrer din retning';

  @override
  String get cancel => 'Annuller';

  @override
  String get change => 'Skift';

  @override
  String get changeTasbihMode => 'Skift tasbih-tilstand?';

  @override
  String get chooseDhikr => 'Vælg dhikr';

  @override
  String get chooseDisplayLanguage => 'Vælg visningssprog';

  @override
  String get chooseTheme => 'Vælg tema';

  @override
  String get chooseYourPreferredLanguage => 'Vælg dit foretrukne sprog';

  @override
  String get clickOrSwipeToCount => 'Tryk eller stryg for at tælle';

  @override
  String get close => 'Luk';

  @override
  String get closeCustomGoal => 'Luk eget mål';

  @override
  String get completeAtLeast33Dhikr => 'Fuldfør mindst 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Forbind dit hjerte med den hellige Koran.';

  @override
  String get continueReading => 'Fortsæt læsning';

  @override
  String get countsPerRound => 'Antal pr. runde';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Sammensæt din samling af mesterligt forarbejdede åndelige ædelsten.';

  @override
  String get current => 'AKTUEL';

  @override
  String get current2 => 'Aktuel';

  @override
  String get currentLocationToMecca => 'Nuværende placering til Mekka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Den nuværende fremgang nulstilles til den nye tilstand.';

  @override
  String get currentStreak => 'Nuværende serie';

  @override
  String get custom => 'Tilpasset';

  @override
  String get customDhikr => 'Egen dhikr';

  @override
  String get customGoal => 'Eget mål';

  @override
  String get customPrayerSounds => 'Egne bønnelyde';

  @override
  String get dailyGoal => 'Dagligt mål';

  @override
  String get dailyQuests => 'Daglige opgaver';

  @override
  String get dailyQuranReminder => 'Daglig Koran-påmindelse';

  @override
  String get dailyReminders => 'Daglige påmindelser';

  @override
  String get dailyTasbih => 'Daglig tasbih';

  @override
  String get dark => 'Mørk';

  @override
  String get dawn => 'DAGGRY';

  @override
  String get debug => 'Fejlfinding';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Dhikr-aktivitet';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'RETNING';

  @override
  String get disableBatteryOptimization => 'Slå batterioptimering fra';

  @override
  String get disableOptimization => 'SLÅ OPTIMERING FRA';

  @override
  String get distance => 'AFSTAND';

  @override
  String get e => 'Ø';

  @override
  String get eGHasbunallah => 'f.eks. HasbunAllah';

  @override
  String get east => 'Øst';

  @override
  String get enableAutoStart => 'Aktivér autostart';

  @override
  String get enableNotifications => 'Aktivér notifikationer';

  @override
  String get notificationsEnabled => 'Notifikationer er slået til';

  @override
  String get enableReminders => 'Aktivér påmindelser';

  @override
  String get english => 'Engelsk';

  @override
  String get enterYourName => 'Indtast dit navn';

  @override
  String get equipped => 'VALGT';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Alt hvad du har brug for til en bedre Koran-oplevelse.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Feedback';

  @override
  String get first => 'Først';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'For det mest præcise resultat skal du holde telefonen fladt og væk fra magnetiske genstande.';

  @override
  String get free => 'Gratis';

  @override
  String get fullBundle => 'Hele pakken';

  @override
  String get getAnAdFreeExperienceForever =>
      'Få en reklamefri oplevelse for altid';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Bliv mindet om at læse, og hold rytmen.';

  @override
  String get getStarted => 'Kom i gang';

  @override
  String get gloryAndPraiseBeToAllah => 'Ære og pris være Allah';

  @override
  String get gloryBeToAllah => 'Ære være Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Ære være Allah, den Mægtige';

  @override
  String get goToHome => 'Gå til startsiden';

  @override
  String get goldenEngraved => 'Graveret guld';

  @override
  String get greenJade => 'Grøn jade';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Vibration';

  @override
  String get hasanatHub => 'Hasanat-center';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Hjem';

  @override
  String get howYourDataIsHandled => 'Sådan behandles dine data';

  @override
  String get iSeekForgivenessFromAllah => 'Jeg beder Allah om tilgivelse';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Jeg søger tilflugt hos Allah mod den forbandede Satan';

  @override
  String get immediateAlerts => 'Øjeblikkelige notifikationer';

  @override
  String get inTheNameOfAllah => 'I Allahs navn';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Vi tilhører sandelig Allah, og til Ham vender vi tilbage';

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
  String get keepAdhanAlarmsReliable => 'Hold adhan-alarmerne pålidelige';

  @override
  String get keepItUpYouReDoingGreat => 'Bliv ved! Du klarer det flot.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Hold bønnekaldene pålidelige, også når appen er lukket.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Sprog';

  @override
  String get lapisLazuli => 'Lapis lazuli';

  @override
  String get last7Days => 'Sidste 7 dage';

  @override
  String get later => 'SENERE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Lad os begynde din smukke rejse med Koranen.';

  @override
  String get letSPersonalizeYourExperience => 'Lad os tilpasse\ndin oplevelse';

  @override
  String get light => 'Lys';

  @override
  String get lightMode => 'Lys tilstand';

  @override
  String get listenToOrReadAnyAyahToday => 'Lyt til eller læs et vers i dag';

  @override
  String get locating => 'Finder placering...';

  @override
  String get location => 'Placering';

  @override
  String get locationPermissionsAreDenied => 'Placeringstilladelser er afvist';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Placeringstilladelser er permanent afvist.';

  @override
  String get locationServicesAreDisabled => 'Placeringstjenester er slået fra.';

  @override
  String get longestStreak => 'Længste serie';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Måske senere';

  @override
  String get meccaSaudiArabia => 'Mekka, Saudi-Arabien';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Min Herre, tilgiv og vær barmhjertig';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Min Herre, jeg har brug for alt det gode, Du sender ned';

  @override
  String get myLordIncreaseMeInKnowledge => 'Min Herre, forøg min viden';

  @override
  String get myLordMakeItEasyAndDoNot => 'Min Herre, gør det let og ikke svært';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Navn (valgfrit)';

  @override
  String get next => 'Næste';

  @override
  String get nextDhikr => 'Næste dhikr';

  @override
  String get nextPrayer => 'NÆSTE BØN';

  @override
  String get night => 'NAT';

  @override
  String get nightEmeraldInterface => 'Mørk smaragdgrøn grænseflade';

  @override
  String get noBookmarksYet => 'Ingen bogmærker endnu';

  @override
  String get noon => 'MIDDAG';

  @override
  String get north => 'Nord';

  @override
  String get northeast => 'Nordøst';

  @override
  String get northwest => 'Nordvest';

  @override
  String get notificationsAlarm => 'Notifikationer og alarm';

  @override
  String get notificationsForPrayerTimes => 'Notifikationer for bønnetider';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'O Allah, velsign Muhammad';

  @override
  String get oEverLivingOSustainer => 'O Evigt Levende, O Opretholder';

  @override
  String get openAutoStart => 'ÅBN AUTOSTART';

  @override
  String get optimizeAdhanPerformance => 'Optimér adhan-ydelsen';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Vor Herre, skænk os det gode i denne verden';

  @override
  String get page => 'SIDE';

  @override
  String get pearl => 'Perle';

  @override
  String get personalizeYourAdhanNotifications =>
      'Tilpas dine adhan-notifikationer';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Lovet være Allah, verdenernes Herre';

  @override
  String get prayerAlarms => 'Bønnealarmer';

  @override
  String get prayerSchedule => 'Bønneskema';

  @override
  String get prayerTimeNotifications => 'Notifikationer om bønnetider';

  @override
  String get prayerTimesAreLoading => 'Bønnetiderne indlæses';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Bønnetider, qibla, Koranlæsning og tasbih i én daglig ledsager.';

  @override
  String get prayerQuranQibla => 'BØN • KORANEN • QIBLA';

  @override
  String get premiumThemes => 'Premiumtemaer';

  @override
  String get preparingYourSpiritualJourney =>
      'Forbereder din åndelige rejse...';

  @override
  String get previousDhikr => 'Forrige dhikr';

  @override
  String get privacyChoices => 'Privatlivsvalg';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Qibla-finder';

  @override
  String get qiblaMap => 'Qibla-kort';

  @override
  String get quran => 'Koranen';

  @override
  String get quranPlayback => 'Koranafspilning';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro samler bønnetider, qibla, Koranlæsning og tasbih i én enkel daglig ledsager.';

  @override
  String get quranProPreferences => 'Indstillinger for Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro gemmer introduktions- og fremgangsindstillinger lokalt på denne enhed. Analysedata kan bruges til at forbedre stabilitet og kvalitet.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro gemmer din tasbih-fremgang lokalt på denne enhed. Analysedata kan bruges til at forbedre appens stabilitet og kvalitet.';

  @override
  String get quranRecitation => 'Koranrecitation';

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
  String get rateApp => 'Bedøm appen';

  @override
  String get rateQuranPro => 'Bedøm Quran Pro';

  @override
  String get readListen => 'Læs og lyt';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Læs Koranen med smukke recitationer.';

  @override
  String get recent => 'Seneste';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Anbefales til Xiaomi, Oppo, Vivo og Huawei';

  @override
  String get redCarnelian => 'Rød karneol';

  @override
  String get remindMeAt => 'Mind mig om det kl.';

  @override
  String get removeAds => 'Fjern reklamer';

  @override
  String get requestingLocationPermission =>
      'Anmoder om placeringstilladelse...';

  @override
  String get reset => 'Nulstil';

  @override
  String get retry => 'Prøv igen';

  @override
  String get returnToCompass => 'Tilbage til kompasset';

  @override
  String get s => 'S';

  @override
  String get save => 'Gem';

  @override
  String get saveGoal => 'Gem mål';

  @override
  String get searchSurahNumberArabic => 'Søg sura, nummer, arabisk...';

  @override
  String get searchSurah => 'Søg sura...';

  @override
  String get selectLanguage => 'Vælg sprog';

  @override
  String get selectTheThemeYouLike => 'Vælg det tema, du kan lide';

  @override
  String get selectYourBead => 'Vælg din perle';

  @override
  String get shop => 'Butik';

  @override
  String get shopCustomization => 'Butik og tilpasning';

  @override
  String get sound => 'Lyd';

  @override
  String get south => 'Syd';

  @override
  String get southeast => 'Sydøst';

  @override
  String get southwest => 'Sydvest';

  @override
  String get specialOccasionsAndMore => 'Særlige lejligheder og mere';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Butiksbedømmelse tilkobles, når butikssiden er klar.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SOLNEDGANG';

  @override
  String get supportQuranProOnTheStore => 'Støt Quran Pro i butikken';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Tasbih-indstillinger';

  @override
  String get tellUsWhatToImprove => 'Fortæl os, hvad vi kan forbedre';

  @override
  String get termsOfUse => 'Brugsvilkår';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Tak fordi du bruger Quran Pro. Butiksbedømmelse tilkobles, når butikssiden er klar.';

  @override
  String get thereIsNoDeityExceptAllah => 'Der er ingen gud undtagen Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Der er ingen magt eller styrke undtagen gennem Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Det hjælper os med at tilpasse påmindelser og følge din fremgang.';

  @override
  String get tigerSEye => 'Tigerøje';

  @override
  String get today => 'I dag';

  @override
  String get total => 'I alt';

  @override
  String get totalHasanat => 'HASANAT I ALT';

  @override
  String get trackProgress => 'Følg fremgang';

  @override
  String get trackYourReadingAndAchievements =>
      'Følg din læsning og dine resultater.';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get undo => 'Fortryd';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Lås alle temaer og tilpasninger op';

  @override
  String get usageGuidelines => 'Retningslinjer for brug';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Brug Quran Pro respektfuldt til personlig tilbedelse, læring og daglige islamiske rutiner.';

  @override
  String get viewAll => 'Vis alle';

  @override
  String get w => 'V';

  @override
  String get welcome => 'Velkommen';

  @override
  String get west => 'Vest';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Du er klar!';

  @override
  String get yourProgress => 'Din fremgang';

  @override
  String get continueLabel => 'Fortsæt';

  @override
  String get amethyst => 'Ametyst';

  @override
  String get indonesian => 'Indonesisk';

  @override
  String get turkish => 'Tyrkisk';

  @override
  String get vietnamese => 'Vietnamesisk';

  @override
  String get turquoise => 'Turkis';

  @override
  String get wood => 'Træ';

  @override
  String get left => 'tilbage';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Bliv inspireret på din startskærm.';

  @override
  String get settings => 'Indstillinger';

  @override
  String get rounds => 'Runder';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Bønnepåmindelser og fuldskærmsalarm';

  @override
  String get holyMessage => 'Daglig påmindelse';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Alle appens indstillinger samlet ét sted';

  @override
  String get aboutQuranProDescription =>
      'Bønnetider, Qibla, Quran-læsning og Tasbih i én daglig ledsager.';

  @override
  String get feedbackDescription =>
      'Send feedback til support@quranpro.app. Dine forslag hjælper med at forbedre bøn, Quran, Qibla og Tasbih.';

  @override
  String get stopAudio => 'Stop lyd';

  @override
  String get previousAyah => 'Forrige ayah';

  @override
  String get nextAyah => 'Næste ayah';

  @override
  String get reminderRing => 'Lyd til';

  @override
  String get reminderVibrate => 'Kun vibration';

  @override
  String get reminderSilent => 'Fra';

  @override
  String get darkMode => 'Mørk tilstand';

  @override
  String get unlimited => 'Ubegrænset';

  @override
  String get skip => 'Spring over';

  @override
  String get productUnavailableFriendly =>
      'Denne vare er ikke tilgængelig lige nu. Prøv igen senere.';

  @override
  String get restorePurchases => 'Gendan køb';

  @override
  String get calibratingCompass => 'Kalibrerer… bevæg din telefon i et ottetal';

  @override
  String get estimatedLocation => 'Eserieret placering';

  @override
  String get exploreMore => 'Udforsk';

  @override
  String get dailyToolkit => 'Daglige islamiske værktøjer';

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
  String get namesOfAllah => 'Allahs 99 navne';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Søg efter navne eller betydninger';

  @override
  String get noNamesFound => 'Ingen navne fundet';

  @override
  String get islamicCalendar => 'Islamisk kalender';

  @override
  String get hijriCalendarSubtitle => 'Hijri-datoer og islamiske begivenheder';

  @override
  String get upcomingIslamicEvents => 'Kommende begivenheder';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Om $count dage',
      one: 'I morgen',
      zero: 'I dag',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islamisk nytår';

  @override
  String get eventAshura => 'Ashura-dagen';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra og Mi\'raj';

  @override
  String get eventMidShaban => 'Midt i Sha\'ban';

  @override
  String get eventRamadanStart => 'Ramadanens begyndelse';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Arafah-dagen';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri-datoer er beregnet (Umm al-Qura) og kan afvige med en dag fra din lokale månesyn.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'De bedste blandt jer er dem med den bedste opførsel og karakter. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ser ikke på jeres skikkelse og ejendele, men Han ser på jeres hjerter og jeres gerninger. (Muslim)';

  @override
  String get holyMessageText3 =>
      'De gerninger, der er mest elskede af Allah, er de mest vedholdende, også selv om de er små. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Venlighed er et tegn på tro, og den, der ikke er venlig, har ingen tro. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Sig et godt ord, eller forbliv tavs. (Bukhari)';

  @override
  String get aboutTagline =>
      'Din daglige ledsager til bøn, Quran og erindring af Allah.';

  @override
  String get aboutFeaturesTitle => 'Hvad der er med';

  @override
  String get aboutFeaturePrayerTitle => 'Bønnetider og Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Præcise tider for din placering, med fuldskærms-Adhan-alarmer.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla-retning';

  @override
  String get aboutFeatureQiblaBody =>
      'Et kompas, der peger mod Kaaba, uanset hvor du er.';

  @override
  String get aboutFeatureQuranTitle => 'Læs Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Alle 114 suraer, med bogmærker så du kan fortsætte, hvor du slap.';

  @override
  String get aboutFeatureTasbihTitle => 'Digital Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Tæl dit dhikr med et enkelt tryk.';

  @override
  String get aboutFeatureNamesTitle => '99 navne og islamisk kalender';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri-datoer og islamiske højtider.';

  @override
  String get aboutFeatureReminderTitle => 'Daglige påmindelser og serie';

  @override
  String get aboutFeatureReminderBody =>
      'En hadith hver dag og serie, der hjælper dig med at holde fast.';

  @override
  String get prayerTracker => 'Bønnesporing';

  @override
  String get prayerTrackerSubtitle => 'Markér bønner, når de er bedt';

  @override
  String prayedToday(int count) {
    return '$count/5 bedt i dag';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Markér $prayer som bedt';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer er ikke begyndt endnu';
  }

  @override
  String get tapTimelineToMark => 'Tryk på en bønnetid for at markere den';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer markeret som bedt (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie på $count dage',
      one: 'Serie på 1 dag',
      zero: 'Ingen serie endnu',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Gennemførelse';

  @override
  String get totalPrayersLogged => 'Registrerede bønner';

  @override
  String get todayPrayers => 'I dag';

  @override
  String get fullDayStreakHint =>
      'En serie tæller dage, hvor alle fem bønner er markeret.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Fokusér fuldt på din gudsdyrkelse, uden reklamer i vejen.';

  @override
  String get paywallChoosePlan => 'Vælg din plan';

  @override
  String paywallContinue(String price) {
    return 'Fortsæt · $price';
  }

  @override
  String get paywallOneTimeNote => 'Engangsbetaling. Ikke et abonnement.';

  @override
  String get paywallBenefitNoAds => 'Ingen reklamer på nogen skærm';

  @override
  String get paywallBenefitFocus => 'Læs Quran og bed uden afbrydelser';

  @override
  String get paywallBenefitLifetime => 'Betal én gang, behold for evigt';

  @override
  String get paywallBenefitSupport =>
      'Støt fremtidige opdateringer af Quran Pro';

  @override
  String get paywallLifetime => 'Livstid';

  @override
  String get periodModeTitle => 'Menstruationstilstand';

  @override
  String get periodModeOff =>
      'Sæt sporing på pause på dage, hvor du ikke beder. Din serie bevares.';

  @override
  String periodModeOn(String date) {
    return 'Aktiv siden $date. Disse dage bryder ikke din serie.';
  }

  @override
  String get periodExcusedDay => 'Fritaget';

  @override
  String get periodLongPressHint =>
      'Tryk længe på en dato for at markere den som en fritaget dag.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Det er fredag: gør dig klar til Jumu\'ah og læs Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Fredagspåmindelse';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah og Surah Al-Kahf, fredag kl. 10:00';

  @override
  String get azkarMorning => 'Morgen-Azkar';

  @override
  String get azkarEvening => 'Aften-Azkar';

  @override
  String get azkarMorningReminderBody => 'Start dagen med morgenerindringen.';

  @override
  String get azkarEveningReminderBody => 'Tid til aftenerindringen.';

  @override
  String get azkarReminderSetting => 'Azkar-påmindelser';

  @override
  String get azkarReminderSettingSubtitle =>
      'Morgen kl. 7:00 og aften kl. 17:00';

  @override
  String get islamicRemindersChannel => 'Islamiske påmindelser';

  @override
  String get addHomeWidget => 'Tilføj widget til startskærmen';

  @override
  String get addHomeWidgetSubtitle => 'Næste bøn og nedtælling med et blik';

  @override
  String get addHomeWidgetUnsupported =>
      'Din launcher kan ikke tilføje widgets fra appen. Tryk længe på startskærmen, åbn Widgets og vælg Quran Pro.';

  @override
  String get countdownNotification => 'Nedtælling i notifikationer';

  @override
  String get countdownNotificationSubtitle =>
      'Vis næste bøn og resterende tid i notifikationslinjen';

  @override
  String get azkarTitle => 'Duas og Azkar';

  @override
  String get azkarSubtitle => 'Daglig erindring fra Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Gentag $count×';
  }

  @override
  String get azkarTapToCount => 'Tryk på kortet for at tælle';

  @override
  String get azkarDone => 'Færdig';

  @override
  String get azkarAllDone => 'Alt er klaret. Må Allah acceptere det fra dig.';

  @override
  String get azkarReset => 'Start forfra';

  @override
  String azkarSource(String source) {
    return 'Kilde: $source';
  }

  @override
  String get azkarCatMorning => 'Morgen';

  @override
  String get azkarCatEvening => 'Aften';

  @override
  String get azkarCatAfterPrayer => 'Efter bønnen';

  @override
  String get azkarCatSleep => 'Før søvn';

  @override
  String get azkarCatWaking => 'Ved opvågning';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Moské';

  @override
  String get azkarCatHome => 'At forlade og komme ind i hjemmet';

  @override
  String get azkarCatFood => 'Spisning';

  @override
  String get azkarCatTravel => 'Rejse';

  @override
  String get azkarCatDistress => 'Angst og nød';

  @override
  String get azkarCatForgiveness => 'At bede om tilgivelse';

  @override
  String get azkarCatPraise => 'At ophøje Allah';

  @override
  String get widgetPromptTitle => 'Bønnetider på din startskærm';

  @override
  String get widgetPromptBody =>
      'Se næste bøn og en levende nedtælling uden at åbne appen.';

  @override
  String get widgetPromptAdd => 'Tilføj widget';

  @override
  String get widgetPromptLater => 'Måske senere';

  @override
  String get khatmTitle => 'Khatm-planlægger';

  @override
  String get khatmSubtitle => 'Fuldfør hele Quran efter planen';

  @override
  String get khatmChoosePlan => 'Fuldfør Quran på';

  @override
  String khatmDays(int days) {
    return '$days dage';
  }

  @override
  String get khatmStart => 'Start plan';

  @override
  String get khatmToday => 'Dagens læsning';

  @override
  String khatmPages(int from, int to) {
    return 'Side $from – $to';
  }

  @override
  String get khatmMarkDone => 'Jeg har læst dagens del';

  @override
  String get khatmTodayDone => 'Dagens del er læst';

  @override
  String khatmProgress(int page) {
    return '$page / 604 sider';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days dage tilbage';
  }

  @override
  String get khatmCurrentPage => 'Læste sider';

  @override
  String get khatmFinished => 'Du har fuldført Quran! Må Allah acceptere det.';

  @override
  String get khatmStartAgain => 'Start en ny Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Fuldførte Khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Skift plan';

  @override
  String get qadaTitle => 'Qada-bønner';

  @override
  String get qadaSubtitle => 'Hold styr på forsømte bønner, der skal indhentes';

  @override
  String qadaOwedTotal(int count) {
    return '$count bønner at indhente';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count indhentet';
  }

  @override
  String get qadaMakeUp => 'Indhentede én';

  @override
  String get qadaEstimate => 'Tilføj forsømte dage';

  @override
  String get qadaEstimateHint => 'Tilføjer én af hver bøn pr. dag';

  @override
  String get qadaDaysField => 'Dage';

  @override
  String get qadaAdd => 'Tilføj';

  @override
  String khatmPerDay(int pages) {
    return 'Cirka $pages sider om dagen';
  }

  @override
  String get zakatTitle => 'Zakat-beregner';

  @override
  String get zakatSubtitle => '2,5 % af opsparing over nisab';

  @override
  String get zakatAssets => 'Hvad du ejer';

  @override
  String get zakatCash => 'Kontanter og bankindeståender';

  @override
  String get zakatGoldGrams => 'Guld (gram)';

  @override
  String get zakatSilverGrams => 'Sølv (gram)';

  @override
  String get zakatInvestments => 'Investeringer og handelsvarer';

  @override
  String get zakatReceivables => 'Penge, du har til gode';

  @override
  String get zakatDebts => 'Gæld, der forfalder nu';

  @override
  String get zakatPrices => 'Dagens priser (pr. gram)';

  @override
  String get zakatGoldPrice => 'Guldpris';

  @override
  String get zakatSilverPrice => 'Sølvpris';

  @override
  String get zakatNisabBasis => 'Nisab baseret på';

  @override
  String get zakatGoldNisab => 'Guld (85 g)';

  @override
  String get zakatSilverNisab => 'Sølv (595 g)';

  @override
  String get zakatNetWealth => 'Zakat-pligtig formue';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Skyldig Zakat';

  @override
  String get zakatBelowNisab => 'Under nisab: ingen Zakat skyldes.';

  @override
  String get zakatNeedPrice =>
      'Indtast prisen på guld eller sølv for at beregne nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat skyldes af formue, der er holdt i et helt måneår. Spørg en lærd i særlige tilfælde.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar og dine faster';

  @override
  String ramadanDaysUntil(int days) {
    return '$days dage til Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Dag $day af Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor slutter';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Til Iftar';

  @override
  String get ramadanUntilSuhoor => 'Til Suhoor slutter';

  @override
  String get ramadanFastLog => 'Mine faster';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total dage fastet';
  }

  @override
  String get ramadanFastHint => 'Tryk på en dag for at markere den som fastet.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor-påmindelse';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutter før Fajr, under Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Tid til Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr er kl. $time. Spis og drik inden da.';
  }

  @override
  String get ramadanNeedLocation =>
      'Bønnetider er nødvendige for Suhoor og Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua ved Iftar';

  @override
  String get azkarCatIftar => 'Bryde fasten';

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
  String get verseOfTheDay => 'Dagens Ayah';

  @override
  String get shortcutsNow => 'Lige nu';

  @override
  String get shortcutKhatmToday => 'Dagens Quran-læsning';

  @override
  String get shortcutStartKhatm => 'Planlæg en Khatm';

  @override
  String get hifzTitle => 'Udenadslære';

  @override
  String get hifzSubtitle => 'Gentag ayat, til de sidder fast';

  @override
  String hifzRange(int from, int to) {
    return 'Ayat $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Gentag hver ayah';

  @override
  String get hifzRounds => 'Gentag hele området';

  @override
  String get hifzEndless => 'Til jeg stopper';

  @override
  String get hifzHideText => 'Skjul den arabiske tekst';

  @override
  String get hifzHideTextHint => 'Tryk på en ayah for at teste dig selv';

  @override
  String get hifzStart => 'Start udenadslæring';

  @override
  String get hifzStop => 'Stop';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · runde $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu- og Salah-guide';

  @override
  String get guideSubtitle => 'Trin for trin';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Følger almindelig sunnitisk praksis. Nogle detaljer varierer mellem retsskolerne; følg det, du har lært.';

  @override
  String guideStep(int n) {
    return 'Trin $n';
  }

  @override
  String get wudu1T => 'Hensigt og Bismillah';

  @override
  String get wudu1B =>
      'Gør hensigten i dit hjerte om at udføre wudu, og sig derefter Bismillah.';

  @override
  String get wudu2T => 'Vask hænderne';

  @override
  String get wudu2B =>
      'Vask begge hænder op til håndleddene tre gange, også mellem fingrene.';

  @override
  String get wudu3T => 'Skyl munden';

  @override
  String get wudu3B =>
      'Tag vand i munden, sving det rundt og spyt det ud, tre gange.';

  @override
  String get wudu4T => 'Skyl næsen';

  @override
  String get wudu4B =>
      'Snus vand ind i næsen med højre hånd og pust det ud med venstre, tre gange.';

  @override
  String get wudu5T => 'Vask ansigtet';

  @override
  String get wudu5B =>
      'Vask hele ansigtet, fra hårgrænsen til hagen og fra øre til øre, tre gange.';

  @override
  String get wudu6T => 'Vask armene';

  @override
  String get wudu6B =>
      'Vask højre arm fra fingerspidserne op til og med albuen tre gange, derefter venstre.';

  @override
  String get wudu7T => 'Tør hovedet';

  @override
  String get wudu7B =>
      'Med våde hænder tørres hovedet fra forsiden mod bagsiden og tilbage igen, én gang.';

  @override
  String get wudu8T => 'Tør ørerne';

  @override
  String get wudu8B =>
      'Tør indersiden af ørerne med pegefingrene og bagsiden med tommelfingrene, én gang.';

  @override
  String get wudu9T => 'Vask fødderne';

  @override
  String get wudu9B =>
      'Vask højre fod op til og med anklen tre gange, også mellem tæerne, derefter venstre.';

  @override
  String get wudu10T => 'Dua efter wudu';

  @override
  String get wudu10B => 'Bær vidnesbyrd og bed Allah om at rense dig.';

  @override
  String get salah1T => 'Vend dig mod Qibla';

  @override
  String get salah1B =>
      'Stil dig med ansigtet mod Qibla med wudu og gør hensigten til bønnen i dit hjerte.';

  @override
  String get salah2T => 'Indledende takbir';

  @override
  String get salah2B => 'Løft hænderne og sig Allahu Akbar for at begynde.';

  @override
  String get salah3T => 'Stående og recitation';

  @override
  String get salah3B =>
      'Læg højre hånd over venstre. Recitér Surah Al-Fatiha, derefter en anden sura eller nogle ayat.';

  @override
  String get salah4T => 'Bøjning (rukoo)';

  @override
  String get salah4B =>
      'Sig Allahu Akbar og bøj dig med ret ryg og hænderne på knæene.';

  @override
  String get salah5T => 'Rejse sig fra rukoo';

  @override
  String get salah5B =>
      'Rejs dig op, mens du siger den første frase, og den anden, når du står oprejst.';

  @override
  String get salah6T => 'Nedkastelse (sujood)';

  @override
  String get salah6B =>
      'Sig Allahu Akbar og kast dig ned på pande og næse, begge håndflader, begge knæ og tæerne.';

  @override
  String get salah7T => 'Sidde mellem nedkastelserne';

  @override
  String get salah7B =>
      'Sig Allahu Akbar, sæt dig kort op og foretag derefter en anden sujood på samme måde. Det fuldender én rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Efter hver anden rak\'ah sidder du og recitérer tashahhud.';

  @override
  String get salah9T => 'Velsignelser over Profeten';

  @override
  String get salah9B =>
      'I den sidste siddende stilling efter tashahhud sendes velsignelser over Profeten ﷺ.';

  @override
  String get salah10T => 'Afsluttende salam';

  @override
  String get salah10B =>
      'Vend ansigtet mod højre og derefter mod venstre, og sig hver gang As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Obligatoriske rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer færdig';
  }

  @override
  String get prayerDoneAccept => 'Måtte Allah modtage din bøn';

  @override
  String prayerDoneToday(int count) {
    return 'I dag: $count/5 bønner';
  }

  @override
  String get prayerDoneAllFive => 'Alle fem bønner er udført i dag!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Fortsæt';

  @override
  String get prayerDoneDouble => 'x2 · Se en reklame';

  @override
  String get prayerDoneDoubled => 'Fordoblet!';

  @override
  String get alarmStop => 'STOP';

  @override
  String get alarmSwipeHint => 'Stryg op eller ned for at stoppe';

  @override
  String get alarmOpenApp => 'Åbn appen';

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
  String get splashAdsNotice => 'Denne handling kan indeholde reklamer';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Efter $fajr og efter $asr';
  }

  @override
  String get azkarDoneToday => 'Udført i dag';

  @override
  String get skinsTitle => 'Temaer';

  @override
  String get skinsSettingsSubtitle => 'App-temaer og tasbih-perler';

  @override
  String get skinsTabApp => 'App-tema';

  @override
  String get skinsTabBeads => 'Tasbih-perler';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Dyb smaragd med blødt guld';

  @override
  String get skinDesert => 'Ørkenskumring';

  @override
  String get skinDesertDesc => 'Varm sand, ravfarvet lys, klitter';

  @override
  String get skinMedina => 'Medina-nat';

  @override
  String get skinMedinaDesc => 'Midnatsindigo, halvmåne og stjerner';

  @override
  String get skinAndalus => 'Andalus-rubin';

  @override
  String get skinAndalusDesc => 'Bordeaux og rosaguld under hesteskobuer';

  @override
  String get skinIsfahan => 'Isfahan-fliser';

  @override
  String get skinIsfahanDesc => 'Turkis flisearbejde med ottetakkede stjerner';

  @override
  String get skinAmethyst => 'Ametyst';

  @override
  String get skinAmethystDesc => 'Violet nat med sammenflettede cirkler';

  @override
  String get skinOnyxGold => 'Onyx og guld';

  @override
  String get skinOnyxGoldDesc => 'Kulsort, rent guldgitter og ramme';

  @override
  String get skinRamadan => 'Ramadan-nat';

  @override
  String get skinRamadanDesc =>
      'Kongeblå, gyldne lanterner, kupler og halvmåne';

  @override
  String get beadWood => 'Agarwood';

  @override
  String get beadJade => 'Grøn jade';

  @override
  String get beadOnyx => 'Sort onyx';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Rød karneol';

  @override
  String get beadPearl => 'Perle';

  @override
  String get beadAmethyst => 'Ametyst';

  @override
  String get beadTurquoise => 'Turkis';

  @override
  String get beadTigersEye => 'Tigerøje';

  @override
  String get beadGolden => 'Gylden filigran';

  @override
  String get skinInUse => 'I brug';

  @override
  String get skinApply => 'Anvend';

  @override
  String get skinFree => 'Gratis';

  @override
  String get skinLocked => 'Låst';

  @override
  String skinUnlockHasanat(String count) {
    return 'Opnå $count hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Opnå $count dhikr';
  }

  @override
  String get skinWatchAd => 'Se en reklame: prøv i 3 dage';

  @override
  String get skinPremiumOnly => 'Kun Premium';

  @override
  String get skinGetPremium => 'Lås op for altid med Premium';

  @override
  String get skinAdNotReady =>
      'Reklamen er ikke klar endnu. Prøv igen om lidt.';

  @override
  String skinUnlockedToast(String name) {
    return '$name er låst op!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Dine hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Din dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Vælg perler';

  @override
  String skinTrialLeft(String time) {
    return 'Prøve · $time tilbage';
  }

  @override
  String skinTrialToast(String name) {
    return '$name er låst op i 3 dage';
  }

  @override
  String get skinRamadanFreeHint => 'Gratis hver Ramadan';

  @override
  String get skinsTabFrames => 'Rammer';

  @override
  String get frameHint => 'Ramme omkring surahens titel. Alle er gratis.';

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
  String get frameNone => 'Ingen ramme';

  @override
  String get frameCartouche => 'Kartouche';

  @override
  String get frameClassic => 'Klassisk guld';

  @override
  String get frameMihrab => 'Mihrab-bue';

  @override
  String get frameOttoman => 'Osmannisk';

  @override
  String get frameStar => 'Stjerneender';

  @override
  String get frameVine => 'Vinranke';

  @override
  String get frameBeads => 'Perlekant';

  @override
  String get frameRoyal => 'Kongekrone';

  @override
  String get notificationPermissionNeeded =>
      'Tillad notifikationer i Indstillinger for at få denne påmindelse.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nye temaer og perler: prøv dem alle gratis i 7 dage. $time tilbage';
  }

  @override
  String get newBadge => 'NY';

  @override
  String get iapSuccessTitle => 'Køb gennemført';

  @override
  String iapSuccessBody(String product) {
    return '$product er nu din. Tak fordi du støtter appen!';
  }

  @override
  String get iapRestoredTitle => 'Køb gendannet';

  @override
  String iapRestoredBody(String product) {
    return '$product er aktiv igen på denne enhed.';
  }

  @override
  String get iapFailedTitle => 'Købet gik ikke igennem';

  @override
  String get iapFailedBody =>
      'Du er ikke blevet trukket. Tjek din forbindelse og betalingsmetode, og prøv igen.';

  @override
  String get iapUnlockSkins => 'Alle temaer og tasbih-perler er låst op';

  @override
  String get iapChooseTheme => 'Vælg et tema';

  @override
  String get hifzGuide =>
      'Tryk her for at lære udenad: gentag ayaer og skjul teksten for at teste dig selv';

  @override
  String get gotIt => 'Forstået';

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
  String get alarmVibrateOnly => 'Kun vibration for denne bøn';

  @override
  String get prayerAlertQuestion => 'Hvordan skal bønnetider give dig besked?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Du kan ændre det for hver bøn på startskærmen.';

  @override
  String get inviteFriends => 'Inviter venner';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Få $points point hver dag, du inviterer';
  }

  @override
  String get inviteSheetTitle => 'Inviter venner, optjen point';

  @override
  String get inviteRewardYou => 'Dig, én gang om dagen';

  @override
  String get inviteRewardFriend => 'Din ven, når de installerer';

  @override
  String get inviteDoneToday => 'Modtaget i dag, kom tilbage i morgen';

  @override
  String get inviteSheetBody =>
      'Del Quran Pro, så dine venner aldrig går glip af en bøn. Point låser op for temaer og tasbih-perler.';

  @override
  String get inviteShareButton => 'Del invitationslink';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Jeg bruger Quran Pro til bønnetider med adhan, qibla og Koranen. Installer den via mit link og få $points gratis point: $link';
  }

  @override
  String get inviteWelcomeTitle => 'En velkomstgave fra din ven';

  @override
  String get pointsTaskInvite => 'Inviter en ven';

  @override
  String get appNewsSetting => 'Nyheder om appen';

  @override
  String get appNewsSettingSubtitle =>
      'Appopdateringer og lejlighedsvise påmindelser';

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
