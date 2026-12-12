// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian (`no`).
class AppLocalizationsNo extends AppLocalizations {
  AppLocalizationsNo([String locale = 'no']) : super(locale);

  @override
  String get week => 'Uke';

  @override
  String get month => 'Måned';

  @override
  String get lifetime => 'Alle tider';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ta en pause fra arbeidet og sett av tid til Allah.';

  @override
  String get prayerAlarmDefaultName => 'Bønn';

  @override
  String productUnavailable(Object id) {
    return 'Produktet $id er ikke tilgjengelig for kjøp.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Kjøpet av $productId er fullført!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Kjøpet av $productId er gjenopprettet!';
  }

  @override
  String daysCount(Object count) {
    return '$count dager';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'KOMMER: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Avstand til Mekka: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Påminn meg om $minutes minutter';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Det er tid for $prayerName-bønnen';
  }

  @override
  String roundValue(Object round) {
    return 'Runde: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language er valgt';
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
    return '$surahName: Vers $verse';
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
    return '$current av $total Ayahs';
  }

  @override
  String get selectSurah => 'Velg Surah';

  @override
  String get meccan => 'MEKKANSK';

  @override
  String get medinan => 'MEDINSK';

  @override
  String levelNumber(Object level) {
    return 'NIVÅ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sure Al-Baqarah 2:238)';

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
      'Annonsen lastes inn. Prøv igjen om litt.';

  @override
  String get addCustomDhikr => 'Legg til egen dhikr';

  @override
  String get addCustomDhikr2 => 'Legg til egen dhikr';

  @override
  String get addDhikr => 'Legg til dhikr';

  @override
  String get adjustPosition => 'JUSTER POSISJON';

  @override
  String get afternoon => 'ETTERMIDDAG';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'PEKER MOT QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'All lovprisning tilhører Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Alle premiumfunksjoner til redusert pris';

  @override
  String get allInOneQuranApp => 'Alt-i-ett Koran-app';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah er nok for meg; det finnes ingen gud utenom Ham';

  @override
  String get allahIsTheGreatest => 'Allah er den største';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Gi tilgang til posisjon, eller trykk på Prøv igjen for å bruke reserveplanen.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Tillat varsler for å motta bønnetider og daglige påminnelser.';

  @override
  String get allowTheAppToRunInTheBackground => 'La appen kjøre i bakgrunnen';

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
  String get avg => 'Gj.sn.';

  @override
  String get ayah => 'Vers';

  @override
  String get batteryOptimization => 'Batterioptimalisering';

  @override
  String get beautifulWidgets => 'Vakre widgeter';

  @override
  String get bestValue => 'BESTE KJØP';

  @override
  String get blackOnyx => 'Svart onyks';

  @override
  String get bookmarks => 'Bokmerker';

  @override
  String get brightIvoryInterface => 'Lyst elfenbensgrensesnitt';

  @override
  String get calculatingDistance => 'Beregner avstand ...';

  @override
  String get calibrateYourDirection => 'Kalibrer retningen';

  @override
  String get cancel => 'Avbryt';

  @override
  String get change => 'Endre';

  @override
  String get changeTasbihMode => 'Endre tasbih-modus?';

  @override
  String get chooseDhikr => 'Velg dhikr';

  @override
  String get chooseDisplayLanguage => 'Velg visningsspråk';

  @override
  String get chooseTheme => 'Velg tema';

  @override
  String get chooseYourPreferredLanguage => 'Velg språket du foretrekker';

  @override
  String get clickOrSwipeToCount => 'Trykk eller sveip for å telle';

  @override
  String get close => 'Lukk';

  @override
  String get closeCustomGoal => 'Lukk egendefinert mål';

  @override
  String get completeAtLeast33Dhikr => 'Fullfør minst 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Knytt hjertet ditt til den hellige Koranen.';

  @override
  String get continueReading => 'Fortsett å lese';

  @override
  String get countsPerRound => 'Tellinger per runde';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Sett sammen samlingen din med mesterlig utformede åndelige edelstener.';

  @override
  String get current => 'NÅVÆRENDE';

  @override
  String get current2 => 'Nåværende';

  @override
  String get currentLocationToMecca => 'Nåværende posisjon til Mekka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Nåværende fremgang nullstilles for den nye modusen.';

  @override
  String get currentStreak => 'Nåværende rekke';

  @override
  String get custom => 'Egendefinert';

  @override
  String get customDhikr => 'Egen dhikr';

  @override
  String get customGoal => 'Egendefinert mål';

  @override
  String get customPrayerSounds => 'Egendefinerte bønnelyder';

  @override
  String get dailyGoal => 'Daglig mål';

  @override
  String get dailyQuests => 'Daglige oppdrag';

  @override
  String get dailyQuranReminder => 'Daglig Koran-påminnelse';

  @override
  String get dailyReminders => 'Daglige påminnelser';

  @override
  String get dailyTasbih => 'Daglig tasbih';

  @override
  String get dark => 'Mørkt';

  @override
  String get dawn => 'DAGGRY';

  @override
  String get debug => 'Feilsøking';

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
  String get disableBatteryOptimization => 'Slå av batterioptimalisering';

  @override
  String get disableOptimization => 'SLÅ AV OPTIMALISERING';

  @override
  String get distance => 'AVSTAND';

  @override
  String get e => 'Ø';

  @override
  String get eGHasbunallah => 'f.eks. HasbunAllah';

  @override
  String get east => 'Øst';

  @override
  String get enableAutoStart => 'Slå på autostart';

  @override
  String get enableNotifications => 'Slå på varsler';

  @override
  String get notificationsEnabled => 'Varsler er slått på';

  @override
  String get enableReminders => 'Slå på påminnelser';

  @override
  String get english => 'Engelsk';

  @override
  String get enterYourName => 'Skriv inn navnet ditt';

  @override
  String get equipped => 'I BRUK';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Alt du trenger for en bedre Koran-opplevelse.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Tilbakemelding';

  @override
  String get first => 'Første';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'For best mulig nøyaktighet, hold telefonen flatt og unna magnetiske gjenstander.';

  @override
  String get free => 'Gratis';

  @override
  String get fullBundle => 'Full pakke';

  @override
  String get getAnAdFreeExperienceForever =>
      'Få en annonsefri opplevelse for alltid';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Få påminnelser om å lese, og hold rutinen.';

  @override
  String get getStarted => 'Kom i gang';

  @override
  String get gloryAndPraiseBeToAllah => 'Ære og lovprisning være Allah';

  @override
  String get gloryBeToAllah => 'Ære være Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Ære være Allah, den mektige';

  @override
  String get goToHome => 'Gå til hjem';

  @override
  String get goldenEngraved => 'Gullgravert';

  @override
  String get greenJade => 'Grønn jade';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Vibrasjon';

  @override
  String get hasanatHub => 'Hasanat-senter';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Hjem';

  @override
  String get howYourDataIsHandled => 'Slik behandles dataene dine';

  @override
  String get iSeekForgivenessFromAllah => 'Jeg søker tilgivelse hos Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Jeg søker tilflukt hos Allah fra den forbannede Satan';

  @override
  String get immediateAlerts => 'Umiddelbare varsler';

  @override
  String get inTheNameOfAllah => 'I Allahs navn';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Sannelig, vi tilhører Allah, og til Ham vender vi tilbake';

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
  String get keepAdhanAlarmsReliable => 'Hold adhan-alarmene pålitelige';

  @override
  String get keepItUpYouReDoingGreat => 'Stå på! Du gjør det flott.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Hold bønneropene pålitelige selv når appen er lukket.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Språk';

  @override
  String get lapisLazuli => 'Lapis lazuli';

  @override
  String get last7Days => 'Siste 7 dager';

  @override
  String get later => 'SENERE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'La oss begynne din vakre reise med Koranen.';

  @override
  String get letSPersonalizeYourExperience =>
      'La oss tilpasse\nopplevelsen din';

  @override
  String get light => 'Lyst';

  @override
  String get lightMode => 'Lys modus';

  @override
  String get listenToOrReadAnyAyahToday => 'Lytt til eller les et vers i dag';

  @override
  String get locating => 'Finner posisjon ...';

  @override
  String get location => 'Posisjon';

  @override
  String get locationPermissionsAreDenied => 'Posisjonstilgang er avslått';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Posisjonstilgang er permanent avslått.';

  @override
  String get locationServicesAreDisabled => 'Posisjonstjenester er slått av.';

  @override
  String get longestStreak => 'Lengste rekke';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Kanskje senere';

  @override
  String get meccaSaudiArabia => 'Mekka, Saudi-Arabia';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Min Herre, tilgi og vis nåde';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Min Herre, jeg trenger alt det gode Du sender ned';

  @override
  String get myLordIncreaseMeInKnowledge => 'Min Herre, øk min kunnskap';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Min Herre, gjør det lett og ikke vanskelig';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Navn (valgfritt)';

  @override
  String get next => 'Neste';

  @override
  String get nextDhikr => 'Neste dhikr';

  @override
  String get nextPrayer => 'NESTE BØNN';

  @override
  String get night => 'NATT';

  @override
  String get nightEmeraldInterface => 'Nattlig smaragdgrensesnitt';

  @override
  String get noBookmarksYet => 'Ingen bokmerker ennå';

  @override
  String get noon => 'MIDDAGSTID';

  @override
  String get north => 'Nord';

  @override
  String get northeast => 'Nordøst';

  @override
  String get northwest => 'Nordvest';

  @override
  String get notificationsAlarm => 'Varsler og alarm';

  @override
  String get notificationsForPrayerTimes => 'Varsler for bønnetider';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Å Allah, send velsignelser over Muhammad';

  @override
  String get oEverLivingOSustainer => 'Å Du Eviglevende, Du Opprettholder';

  @override
  String get openAutoStart => 'ÅPNE AUTOSTART';

  @override
  String get optimizeAdhanPerformance => 'Optimaliser adhan-ytelsen';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Vår Herre, gi oss det gode i denne verden';

  @override
  String get page => 'SIDE';

  @override
  String get pearl => 'Perle';

  @override
  String get personalizeYourAdhanNotifications => 'Tilpass adhan-varslene dine';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Lovet være Allah, verdenes Herre';

  @override
  String get prayerAlarms => 'Bønnealarmer';

  @override
  String get prayerSchedule => 'Bønneplan';

  @override
  String get prayerTimeNotifications => 'Varsler om bønnetider';

  @override
  String get prayerTimesAreLoading => 'Bønnetidene lastes inn';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Bønnetider, qibla, Koran-lesing og tasbih i én daglig følgesvenn.';

  @override
  String get prayerQuranQibla => 'BØNN • KORANEN • QIBLA';

  @override
  String get premiumThemes => 'Premium-temaer';

  @override
  String get preparingYourSpiritualJourney =>
      'Forbereder din åndelige reise ...';

  @override
  String get previousDhikr => 'Forrige dhikr';

  @override
  String get privacyChoices => 'Personvernvalg';

  @override
  String get privacyPolicy => 'Personvernerklæring';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Qibla-søker';

  @override
  String get qiblaMap => 'Qibla-kart';

  @override
  String get quran => 'Koranen';

  @override
  String get quranPlayback => 'Koran-avspilling';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro samler bønnetider, qibla, Koran-lesing og tasbih i én enkel daglig følgesvenn.';

  @override
  String get quranProPreferences => 'Innstillinger for Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro lagrer innstillinger for oppstart og fremgang lokalt på denne enheten. Analyse kan brukes for å forbedre stabilitet og kvalitet.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro lagrer tasbih-fremgangen din lokalt på denne enheten. Analyse kan brukes for å forbedre appens stabilitet og produktkvalitet.';

  @override
  String get quranRecitation => 'Koran-resitasjon';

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
  String get rateApp => 'Vurder appen';

  @override
  String get rateQuranPro => 'Vurder Quran Pro';

  @override
  String get readListen => 'Les og lytt';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Les Koranen med vakre resitasjoner.';

  @override
  String get recent => 'Nylig';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Anbefalt for Xiaomi, Oppo, Vivo og Huawei';

  @override
  String get redCarnelian => 'Rød karneol';

  @override
  String get remindMeAt => 'Påminn meg kl.';

  @override
  String get removeAds => 'Fjern annonser';

  @override
  String get requestingLocationPermission => 'Ber om posisjonstilgang ...';

  @override
  String get reset => 'Nullstill';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get returnToCompass => 'Tilbake til kompasset';

  @override
  String get s => 'S';

  @override
  String get save => 'Lagre';

  @override
  String get saveGoal => 'Lagre mål';

  @override
  String get searchSurahNumberArabic => 'Søk etter sure, nummer, arabisk ...';

  @override
  String get searchSurah => 'Søk etter sure ...';

  @override
  String get selectLanguage => 'Velg språk';

  @override
  String get selectTheThemeYouLike => 'Velg temaet du liker';

  @override
  String get selectYourBead => 'Velg perlen din';

  @override
  String get shop => 'Butikk';

  @override
  String get shopCustomization => 'Butikk og tilpasning';

  @override
  String get sound => 'Lyd';

  @override
  String get south => 'Sør';

  @override
  String get southeast => 'Sørøst';

  @override
  String get southwest => 'Sørvest';

  @override
  String get specialOccasionsAndMore => 'Spesielle anledninger og mer';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Vurdering i butikken kobles til når produksjonsoppføringen er klar.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SOLNEDGANG';

  @override
  String get supportQuranProOnTheStore => 'Støtt Quran Pro i butikken';

  @override
  String get surah => 'Sure';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Tasbih-innstillinger';

  @override
  String get tellUsWhatToImprove => 'Fortell oss hva vi kan forbedre';

  @override
  String get termsOfUse => 'Bruksvilkår';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Takk for at du bruker Quran Pro. Vurdering i butikken kobles til når butikkoppføringen er klar.';

  @override
  String get thereIsNoDeityExceptAllah => 'Det finnes ingen gud utenom Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Det finnes ingen makt eller kraft uten gjennom Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Dette hjelper oss å tilpasse påminnelser og følge fremgangen din.';

  @override
  String get tigerSEye => 'Tigerøye';

  @override
  String get today => 'I dag';

  @override
  String get total => 'Totalt';

  @override
  String get totalHasanat => 'HASANAT TOTALT';

  @override
  String get trackProgress => 'Følg fremgangen';

  @override
  String get trackYourReadingAndAchievements =>
      'Følg lesingen og prestasjonene dine.';

  @override
  String get tryAgain => 'Prøv igjen';

  @override
  String get undo => 'Angre';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Lås opp alle apptemaer og tilpasninger';

  @override
  String get usageGuidelines => 'Retningslinjer for bruk';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Bruk Quran Pro respektfullt til personlig tilbedelse, læring og daglige islamske rutiner.';

  @override
  String get viewAll => 'Se alle';

  @override
  String get w => 'V';

  @override
  String get welcome => 'Velkommen';

  @override
  String get west => 'Vest';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Alt er klart!';

  @override
  String get yourProgress => 'Fremgangen din';

  @override
  String get continueLabel => 'Fortsett';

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
  String get wood => 'Tre';

  @override
  String get left => 'igjen';

  @override
  String get stayInspiredOnYourHomeScreen => 'Bli inspirert på startskjermen.';

  @override
  String get settings => 'Innstillinger';

  @override
  String get rounds => 'Runder';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Bønnepåminnelser og fullskjermalarm';

  @override
  String get holyMessage => 'Daglig påminnelse';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Alle appinnstillinger på ett sted';

  @override
  String get aboutQuranProDescription =>
      'Bønnetider, Qibla, Quran-lesing og Tasbih i én daglig følgesvenn.';

  @override
  String get feedbackDescription =>
      'Send tilbakemelding til support@quranpro.app. Forslagene dine hjelper oss å forbedre Bønn, Quran, Qibla og Tasbih.';

  @override
  String get stopAudio => 'Stopp lyd';

  @override
  String get previousAyah => 'Forrige ayah';

  @override
  String get nextAyah => 'Neste ayah';

  @override
  String get reminderRing => 'Lyd på';

  @override
  String get reminderVibrate => 'Bare vibrasjon';

  @override
  String get reminderSilent => 'Av';

  @override
  String get darkMode => 'Mørk modus';

  @override
  String get unlimited => 'Ubegrenset';

  @override
  String get skip => 'Hopp over';

  @override
  String get productUnavailableFriendly =>
      'Dette produktet er ikke tilgjengelig akkurat nå. Prøv igjen senere.';

  @override
  String get restorePurchases => 'Gjenopprett kjøp';

  @override
  String get calibratingCompass => 'Kalibrerer… beveg telefonen i en åtte';

  @override
  String get estimatedLocation => 'Omtrentlig posisjon';

  @override
  String get exploreMore => 'Utforsk';

  @override
  String get dailyToolkit => 'Daglige islamske verktøy';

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
  String get namesOfAllah => 'Allahs 99 navn';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Søk etter navn eller betydninger';

  @override
  String get noNamesFound => 'Ingen navn funnet';

  @override
  String get islamicCalendar => 'Islamsk kalender';

  @override
  String get hijriCalendarSubtitle => 'Hijri-datoer og islamske begivenheter';

  @override
  String get upcomingIslamicEvents => 'Kommende begivenheter';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Om $count dager',
      one: 'I morgen',
      zero: 'I dag',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islamsk nyttår';

  @override
  String get eventAshura => 'Ashura-dagen';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra og Mi\'raj';

  @override
  String get eventMidShaban => 'Midten av Sha\'ban';

  @override
  String get eventRamadanStart => 'Starten på Ramadan';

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
      'Hijri-datoer er beregnet (Umm al-Qura) og kan avvike med en dag fra lokal måneobservasjon.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'De beste blant dere er de som har best oppførsel og karakter. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ser ikke på deres skikkelse og eiendeler, men Han ser på deres hjerter og gjerninger. (Muslim)';

  @override
  String get holyMessageText3 =>
      'De mest elskede gjerningene hos Allah er de mest jevne, selv om de er små. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Vennlighet er et tegn på tro, og den som ikke er vennlig, har ikke tro. (Muslim)';

  @override
  String get holyMessageText5 => 'Si et godt ord eller vær stille. (Bukhari)';

  @override
  String get aboutTagline =>
      'Din daglige følgesvenn for bønn, Quran og erindring av Allah.';

  @override
  String get aboutFeaturesTitle => 'Hva du finner';

  @override
  String get aboutFeaturePrayerTitle => 'Bønnetider og Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Nøyaktige tider for din posisjon, med Adhan-alarmer i fullskjerm.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla-retning';

  @override
  String get aboutFeatureQiblaBody =>
      'Et kompass som peker mot Kaaba uansett hvor du er.';

  @override
  String get aboutFeatureQuranTitle => 'Les Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Alle 114 surahs, med bokmerker slik at du kan fortsette der du slapp.';

  @override
  String get aboutFeatureTasbihTitle => 'Digital Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Tell dhikr med ett trykk.';

  @override
  String get aboutFeatureNamesTitle => '99 navn og islamsk kalender';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri-datoer og islamske høytider.';

  @override
  String get aboutFeatureReminderTitle => 'Daglige påminnelser og rekker';

  @override
  String get aboutFeatureReminderBody =>
      'En hadith hver dag og rekker som hjelper deg å holde jevnt over.';

  @override
  String get prayerTracker => 'Bønnelogg';

  @override
  String get prayerTrackerSubtitle => 'Merk av bønner når de er bedt';

  @override
  String prayedToday(int count) {
    return '$count/5 bedt i dag';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Merk $prayer som bedt';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer har ikke begynt ennå';
  }

  @override
  String get tapTimelineToMark => 'Trykk på en bønnetid for å markere den';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer merket som bedt (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekke på $count dager',
      one: 'Rekke på 1 dag',
      zero: 'Ingen rekke ennå',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Fullføring';

  @override
  String get totalPrayersLogged => 'Loggførte bønner';

  @override
  String get todayPrayers => 'I dag';

  @override
  String get fullDayStreakHint =>
      'En rekke teller dager der alle fem bønnene er avmerket.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Fokuser helt på din tilbedelse, uten reklame i veien.';

  @override
  String get paywallChoosePlan => 'Velg abonnement';

  @override
  String paywallContinue(String price) {
    return 'Fortsett · $price';
  }

  @override
  String get paywallOneTimeNote => 'Engangsbetaling. Ikke et abonnement.';

  @override
  String get paywallBenefitNoAds => 'Ingen reklame på noen skjerm';

  @override
  String get paywallBenefitFocus => 'Les Quran og be uten avbrytelser';

  @override
  String get paywallBenefitLifetime => 'Betal én gang, behold for alltid';

  @override
  String get paywallBenefitSupport =>
      'Støtt fremtidige oppdateringer av Quran Pro';

  @override
  String get paywallLifetime => 'Livstid';

  @override
  String get periodModeTitle => 'Menstruasjonsmodus';

  @override
  String get periodModeOff =>
      'Sett sporing på pause på dager du ikke ber. Rekken din beholdes.';

  @override
  String periodModeOn(String date) {
    return 'På siden $date. Disse dagene bryter ikke rekken din.';
  }

  @override
  String get periodExcusedDay => 'Fritatt';

  @override
  String get periodLongPressHint =>
      'Trykk og hold på en dato for å merke den som fritatt dag.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Det er fredag: gjør deg klar til Jumu\'ah og les Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Fredagspåminnelse';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah og Surah Al-Kahf, fredag kl. 10:00';

  @override
  String get azkarMorning => 'Morgen-azkar';

  @override
  String get azkarEvening => 'Kvelds-azkar';

  @override
  String get azkarMorningReminderBody => 'Start dagen med morgenens erindring.';

  @override
  String get azkarEveningReminderBody => 'Tid for kveldens erindring.';

  @override
  String get azkarReminderSetting => 'Azkar-påminnelser';

  @override
  String get azkarReminderSettingSubtitle =>
      'Morgen kl. 7:00 og kveld kl. 17:00';

  @override
  String get islamicRemindersChannel => 'Islamske påminnelser';

  @override
  String get addHomeWidget => 'Legg til widget på startskjermen';

  @override
  String get addHomeWidgetSubtitle => 'Neste bønn og nedtelling med et blikk';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcheren din kan ikke legge til widgets fra appen. Trykk og hold på startskjermen, åpne Widgets og velg Quran Pro.';

  @override
  String get countdownNotification => 'Nedtelling i varsler';

  @override
  String get countdownNotificationSubtitle =>
      'Vis neste bønn og gjenstående tid i varselfeltet';

  @override
  String get azkarTitle => 'Duas og Azkar';

  @override
  String get azkarSubtitle => 'Daglig erindring fra Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Gjenta $count×';
  }

  @override
  String get azkarTapToCount => 'Trykk på kortet for å telle';

  @override
  String get azkarDone => 'Ferdig';

  @override
  String get azkarAllDone => 'Alt er ferdig. Måtte Allah godta det fra deg.';

  @override
  String get azkarReset => 'Start på nytt';

  @override
  String azkarSource(String source) {
    return 'Kilde: $source';
  }

  @override
  String get azkarCatMorning => 'Morgen';

  @override
  String get azkarCatEvening => 'Kveld';

  @override
  String get azkarCatAfterPrayer => 'Etter bønn';

  @override
  String get azkarCatSleep => 'Før søvn';

  @override
  String get azkarCatWaking => 'Ved oppvåkning';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Moské';

  @override
  String get azkarCatHome => 'Forlate og gå inn i hjemmet';

  @override
  String get azkarCatFood => 'Spising';

  @override
  String get azkarCatTravel => 'Reise';

  @override
  String get azkarCatDistress => 'Angst og nød';

  @override
  String get azkarCatForgiveness => 'Be om tilgivelse';

  @override
  String get azkarCatPraise => 'Lovprise Allah';

  @override
  String get widgetPromptTitle => 'Bønnetider på startskjermen';

  @override
  String get widgetPromptBody =>
      'Se neste bønn og en levende nedtelling uten å åpne appen.';

  @override
  String get widgetPromptAdd => 'Legg til widget';

  @override
  String get widgetPromptLater => 'Kanskje senere';

  @override
  String get khatmTitle => 'Khatm-planlegger';

  @override
  String get khatmSubtitle => 'Fullfør hele Quran etter plan';

  @override
  String get khatmChoosePlan => 'Fullfør Quran på';

  @override
  String khatmDays(int days) {
    return '$days dager';
  }

  @override
  String get khatmStart => 'Start plan';

  @override
  String get khatmToday => 'Dagens lesning';

  @override
  String khatmPages(int from, int to) {
    return 'Sidene $from – $to';
  }

  @override
  String get khatmMarkDone => 'Jeg har lest dagens del';

  @override
  String get khatmTodayDone => 'Dagens del er ferdig';

  @override
  String khatmProgress(int page) {
    return '$page / 604 sider';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days dager igjen';
  }

  @override
  String get khatmCurrentPage => 'Leste sider';

  @override
  String get khatmFinished => 'Du har fullført Quran! Måtte Allah godta det.';

  @override
  String get khatmStartAgain => 'Start en ny khatm';

  @override
  String khatmCompleted(int count) {
    return 'Fullførte khatms: $count';
  }

  @override
  String get khatmChangePlan => 'Endre plan';

  @override
  String get qadaTitle => 'Qada-bønner';

  @override
  String get qadaSubtitle =>
      'Hold oversikt over forsømte bønner som skal tas igjen';

  @override
  String qadaOwedTotal(int count) {
    return '$count bønner å ta igjen';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count tatt igjen';
  }

  @override
  String get qadaMakeUp => 'Tok igjen én';

  @override
  String get qadaEstimate => 'Legg til forsømte dager';

  @override
  String get qadaEstimateHint => 'Legger til én av hver bønn per dag';

  @override
  String get qadaDaysField => 'Dager';

  @override
  String get qadaAdd => 'Legg til';

  @override
  String khatmPerDay(int pages) {
    return 'Omtrent $pages sider om dagen';
  }

  @override
  String get zakatTitle => 'Zakat-kalkulator';

  @override
  String get zakatSubtitle => '2,5 % av sparing over nisab';

  @override
  String get zakatAssets => 'Det du eier';

  @override
  String get zakatCash => 'Kontanter og bankinnskudd';

  @override
  String get zakatGoldGrams => 'Gull (gram)';

  @override
  String get zakatSilverGrams => 'Sølv (gram)';

  @override
  String get zakatInvestments => 'Investeringer og handelsvarer';

  @override
  String get zakatReceivables => 'Penger du har til gode';

  @override
  String get zakatDebts => 'Gjeld som forfaller nå';

  @override
  String get zakatPrices => 'Dagens priser (per gram)';

  @override
  String get zakatGoldPrice => 'Gullpris';

  @override
  String get zakatSilverPrice => 'Sølvpris';

  @override
  String get zakatNisabBasis => 'Nisab basert på';

  @override
  String get zakatGoldNisab => 'Gull (85 g)';

  @override
  String get zakatSilverNisab => 'Sølv (595 g)';

  @override
  String get zakatNetWealth => 'Zakat-pliktig formue';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat som skal betales';

  @override
  String get zakatBelowNisab => 'Under nisab: ingen zakat skal betales.';

  @override
  String get zakatNeedPrice =>
      'Skriv inn prisen på gull eller sølv for å beregne nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat skal betales av formue som er holdt i et helt måneår. Spør en lærd i spesielle tilfeller.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar og fastene dine';

  @override
  String ramadanDaysUntil(int days) {
    return '$days dager til Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Dag $day av Ramadan';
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
    return '$count / $total dager fastet';
  }

  @override
  String get ramadanFastHint => 'Trykk på en dag for å merke den som fastet.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor-påminnelse';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutter før Fajr, under Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Tid for Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr er kl. $time. Spis og drikk før det.';
  }

  @override
  String get ramadanNeedLocation => 'Bønnetider trengs for Suhoor og Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua ved Iftar';

  @override
  String get azkarCatIftar => 'Bryte fasten';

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
  String get verseOfTheDay => 'Dagens ayah';

  @override
  String get shortcutsNow => 'For nå';

  @override
  String get shortcutKhatmToday => 'Dagens Quran-lesing';

  @override
  String get shortcutStartKhatm => 'Planlegg en khatm';

  @override
  String get hifzTitle => 'Memorering';

  @override
  String get hifzSubtitle => 'Gjenta ayahs til de sitter';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Gjenta hver ayah';

  @override
  String get hifzRounds => 'Gjenta hele utvalget';

  @override
  String get hifzEndless => 'Til jeg stopper';

  @override
  String get hifzHideText => 'Skjul den arabiske teksten';

  @override
  String get hifzHideTextHint => 'Trykk på en ayah for å teste deg selv';

  @override
  String get hifzStart => 'Start memorering';

  @override
  String get hifzStop => 'Stopp';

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
  String get guideSubtitle => 'Steg for steg';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Følger vanlig sunnitisk praksis. Noen detaljer varierer mellom skolene; følg det du har lært.';

  @override
  String guideStep(int n) {
    return 'Steg $n';
  }

  @override
  String get wudu1T => 'Intensjon og Bismillah';

  @override
  String get wudu1B =>
      'Gjør intensjonen i hjertet om å utføre wudu, og si deretter Bismillah.';

  @override
  String get wudu2T => 'Vask hendene';

  @override
  String get wudu2B =>
      'Vask begge hender opp til håndleddene tre ganger, også mellom fingrene.';

  @override
  String get wudu3T => 'Skyll munnen';

  @override
  String get wudu3B =>
      'Ta vann i munnen, skyll rundt og spytt det ut, tre ganger.';

  @override
  String get wudu4T => 'Skyll nesen';

  @override
  String get wudu4B =>
      'Snuff vann inn i nesen med høyre hånd og pust det ut med venstre, tre ganger.';

  @override
  String get wudu5T => 'Vask ansiktet';

  @override
  String get wudu5B =>
      'Vask hele ansiktet, fra hårfestet til haken og fra øre til øre, tre ganger.';

  @override
  String get wudu6T => 'Vask armene';

  @override
  String get wudu6B =>
      'Vask høyre arm fra fingertuppene opp til og med albuen tre ganger, deretter venstre.';

  @override
  String get wudu7T => 'Stryk over hodet';

  @override
  String get wudu7B =>
      'Med våte hender stryker du over hodet fra forsiden til baksiden og tilbake igjen, én gang.';

  @override
  String get wudu8T => 'Stryk over ørene';

  @override
  String get wudu8B =>
      'Stryk innsiden av ørene med pekefingrene og baksiden med tomlene, én gang.';

  @override
  String get wudu9T => 'Vask føttene';

  @override
  String get wudu9B =>
      'Vask høyre fot opp til og med ankelen tre ganger, også mellom tærne, deretter venstre.';

  @override
  String get wudu10T => 'Dua etter wudu';

  @override
  String get wudu10B => 'Avgi vitnesbyrdet og be Allah om å rense deg.';

  @override
  String get salah1T => 'Vend deg mot Qibla';

  @override
  String get salah1B =>
      'Stå vendt mot Qibla med wudu og gjør intensjonen for bønnen i hjertet.';

  @override
  String get salah2T => 'Åpningstakbir';

  @override
  String get salah2B => 'Løft hendene og si Allahu Akbar for å begynne.';

  @override
  String get salah3T => 'Stående og resitasjon';

  @override
  String get salah3B =>
      'Legg høyre hånd over venstre. Resiter Surah Al-Fatiha, deretter en annen surah eller noen ayahs.';

  @override
  String get salah4T => 'Bøyning (rukoo)';

  @override
  String get salah4B =>
      'Si Allahu Akbar og bøy deg med rett rygg og hendene på knærne.';

  @override
  String get salah5T => 'Reise seg fra rukoo';

  @override
  String get salah5B =>
      'Reis deg mens du sier den første frasen, og den andre når du står oppreist.';

  @override
  String get salah6T => 'Nedkastelse (sujood)';

  @override
  String get salah6B =>
      'Si Allahu Akbar og kast deg ned med panne og nese, begge håndflater, begge knær og tærne mot underlaget.';

  @override
  String get salah7T => 'Sitte mellom nedkastelsene';

  @override
  String get salah7B =>
      'Si Allahu Akbar, sitt opp et øyeblikk, og gjør deretter en ny sujood på samme måte. Dermed er én rak\'ah fullført.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Etter hver andre rak\'ah setter du deg og resiterer tashahhud.';

  @override
  String get salah9T => 'Velsignelser over Profeten';

  @override
  String get salah9B =>
      'I den siste sittende stillingen, etter tashahhud, sender du velsignelser over Profeten ﷺ.';

  @override
  String get salah10T => 'Avsluttende salam';

  @override
  String get salah10B =>
      'Vend ansiktet mot høyre og deretter mot venstre, og si hver gang As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Obligatoriske rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer fullført';
  }

  @override
  String get prayerDoneAccept => 'Måtte Allah ta imot bønnen din';

  @override
  String prayerDoneToday(int count) {
    return 'I dag: $count/5 bønner';
  }

  @override
  String get prayerDoneAllFive => 'Alle fem bønner er fullført i dag!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Fortsett';

  @override
  String get prayerDoneDouble => 'x2 · Se en annonse';

  @override
  String get prayerDoneDoubled => 'Doblet!';

  @override
  String get alarmStop => 'STOPP';

  @override
  String get alarmSwipeHint => 'Sveip opp eller ned for å stoppe';

  @override
  String get alarmOpenApp => 'Åpne appen';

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
  String get splashAdsNotice => 'Denne handlingen kan inneholde annonser';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Etter $fajr og etter $asr';
  }

  @override
  String get azkarDoneToday => 'Gjort i dag';

  @override
  String get skinsTitle => 'Drakter';

  @override
  String get skinsSettingsSubtitle => 'Appdrakter og tasbih-perler';

  @override
  String get skinsTabApp => 'Appdrakt';

  @override
  String get skinsTabBeads => 'Tasbih-perler';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Dyp smaragd med myk gull';

  @override
  String get skinDesert => 'Ørkenskumring';

  @override
  String get skinDesertDesc => 'Varm sand, ravfarget lys, sanddyner';

  @override
  String get skinMedina => 'Medina-natt';

  @override
  String get skinMedinaDesc => 'Midnattsindigo, halvmåne og stjerner';

  @override
  String get skinAndalus => 'Andalus-rubin';

  @override
  String get skinAndalusDesc => 'Burgunder og rosegull under hesteskobuer';

  @override
  String get skinIsfahan => 'Isfahan-fliser';

  @override
  String get skinIsfahanDesc => 'Turkis flisverk med åttekantede stjerner';

  @override
  String get skinAmethyst => 'Ametyst';

  @override
  String get skinAmethystDesc => 'Fiolett natt med sammenflettede sirkler';

  @override
  String get skinOnyxGold => 'Onyks og gull';

  @override
  String get skinOnyxGoldDesc => 'Kullsvart, rent gullgitter og ramme';

  @override
  String get skinRamadan => 'Ramadan-natt';

  @override
  String get skinRamadanDesc => 'Kongeblått, gylne lykter, kupler og halvmåne';

  @override
  String get beadWood => 'Agarved';

  @override
  String get beadJade => 'Grønn jade';

  @override
  String get beadOnyx => 'Svart onyks';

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
  String get beadTigersEye => 'Tigerøye';

  @override
  String get beadGolden => 'Gullfiligran';

  @override
  String get skinInUse => 'I bruk';

  @override
  String get skinApply => 'Bruk';

  @override
  String get skinFree => 'Gratis';

  @override
  String get skinLocked => 'Låst';

  @override
  String skinUnlockHasanat(String count) {
    return 'Nå $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Nå $count dhikr';
  }

  @override
  String get skinWatchAd => 'Se en annonse: prøv i 3 dager';

  @override
  String get skinPremiumOnly => 'Kun Premium';

  @override
  String get skinGetPremium => 'Lås opp for alltid med Premium';

  @override
  String get skinAdNotReady =>
      'Annonsen er ikke klar ennå. Prøv igjen om litt.';

  @override
  String skinUnlockedToast(String name) {
    return '$name er låst opp!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Dine Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Din dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Velg perler';

  @override
  String skinTrialLeft(String time) {
    return 'Prøve · $time igjen';
  }

  @override
  String skinTrialToast(String name) {
    return '$name er låst opp i 3 dager';
  }

  @override
  String get skinRamadanFreeHint => 'Gratis hvert Ramadan';

  @override
  String get skinsTabFrames => 'Rammer';

  @override
  String get frameHint => 'Ramme rundt suretittelen. Alle er gratis.';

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
  String get frameCartouche => 'Kartusj';

  @override
  String get frameClassic => 'Klassisk gull';

  @override
  String get frameMihrab => 'Mihrab-bue';

  @override
  String get frameOttoman => 'Osmansk';

  @override
  String get frameStar => 'Stjerneender';

  @override
  String get frameVine => 'Rankeslynge';

  @override
  String get frameBeads => 'Perlekant';

  @override
  String get frameRoyal => 'Kongekrone';

  @override
  String get notificationPermissionNeeded =>
      'Tillat varsler i Innstillinger for å få denne påminnelsen.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nye temaer og perler: prøv alle gratis i 7 dager. $time igjen';
  }

  @override
  String get newBadge => 'NY';

  @override
  String get iapSuccessTitle => 'Kjøpet er fullført';

  @override
  String iapSuccessBody(String product) {
    return '$product er nå ditt. Takk for at du støtter appen!';
  }

  @override
  String get iapRestoredTitle => 'Kjøpet er gjenopprettet';

  @override
  String iapRestoredBody(String product) {
    return '$product er aktivt igjen på denne enheten.';
  }

  @override
  String get iapFailedTitle => 'Kjøpet gikk ikke gjennom';

  @override
  String get iapFailedBody =>
      'Du har ikke blitt belastet. Sjekk tilkoblingen og betalingsmåten din, og prøv igjen.';

  @override
  String get iapUnlockSkins => 'Alle temaer og tasbih-perler er låst opp';

  @override
  String get iapChooseTheme => 'Velg et tema';

  @override
  String get hifzGuide =>
      'Trykk her for å pugge: gjenta ayaer og skjul teksten for å teste deg selv';

  @override
  String get gotIt => 'Skjønner';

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
  String get alarmVibrateOnly => 'Kun vibrasjon for denne bønnen';

  @override
  String get prayerAlertQuestion => 'Hvordan skal bønnetider varsle deg?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Du kan endre dette for hver bønn på startsiden.';

  @override
  String get inviteFriends => 'Inviter venner';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Få $points poeng hver dag du inviterer';
  }

  @override
  String get inviteSheetTitle => 'Inviter venner, tjen poeng';

  @override
  String get inviteRewardYou => 'Deg, én gang om dagen';

  @override
  String get inviteRewardFriend => 'Vennen din, når de installerer';

  @override
  String get inviteDoneToday => 'Mottatt i dag, kom tilbake i morgen';

  @override
  String get inviteSheetBody =>
      'Del Quran Pro så vennene dine aldri går glipp av en bønn. Poeng låser opp temaer og tasbih-perler.';

  @override
  String get inviteShareButton => 'Del invitasjonslenke';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Jeg bruker Quran Pro til bønnetider med adhan, qibla og Koranen. Installer den med lenken min og få $points gratis poeng: $link';
  }

  @override
  String get inviteWelcomeTitle => 'En velkomstgave fra vennen din';

  @override
  String get pointsTaskInvite => 'Inviter en venn';

  @override
  String get appNewsSetting => 'Nytt om appen';

  @override
  String get appNewsSettingSubtitle =>
      'Appoppdateringer og påminnelser av og til';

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
