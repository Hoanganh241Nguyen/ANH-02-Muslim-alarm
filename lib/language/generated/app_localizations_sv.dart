// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get week => 'Vecka';

  @override
  String get month => 'Månad';

  @override
  String get lifetime => 'Livstid';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ta en paus från ditt arbete och ge tid åt Allah.';

  @override
  String get prayerAlarmDefaultName => 'Bön';

  @override
  String productUnavailable(Object id) {
    return 'Produkten $id är inte tillgänglig för köp.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Köpet av $productId lyckades!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Köpet av $productId har återställts!';
  }

  @override
  String daysCount(Object count) {
    return '$count dagar';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'NÄSTA: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Avstånd till Mecka: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Påminn mig om $minutes minuter';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Det är dags för $prayerName-bönen';
  }

  @override
  String roundValue(Object round) {
    return 'Varv: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language valt';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Sida $page';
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
    return '$count verser';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah nr: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current av $total ayat';
  }

  @override
  String get selectSurah => 'Välj sura';

  @override
  String get meccan => 'MECKANSK';

  @override
  String get medinan => 'MEDINSK';

  @override
  String levelNumber(Object level) {
    return 'NIVÅ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 sidor';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 sidor';

  @override
  String get text28cclearsky => '28°C - Klar himmel';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 sidor';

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
      'Annonsen laddas. Försök igen snart.';

  @override
  String get addCustomDhikr => 'Lägg till egen dhikr';

  @override
  String get addCustomDhikr2 => 'Lägg Till Egen Dhikr';

  @override
  String get addDhikr => 'Lägg till dhikr';

  @override
  String get adjustPosition => 'JUSTERA POSITION';

  @override
  String get afternoon => 'EFTERMIDDAG';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'RIKTAD MOT QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'All lov och pris tillkommer Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Alla premiumfunktioner till rabatterat pris';

  @override
  String get allInOneQuranApp => 'Allt-i-ett-app för Koranen';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah är mig nog; det finns ingen gud utom Han';

  @override
  String get allahIsTheGreatest => 'Allah är störst';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Tillåt platsbehörighet eller tryck på Försök igen för att använda reservschemat.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Tillåt aviseringar för att få bönetider och dagliga påminnelser.';

  @override
  String get allowTheAppToRunInTheBackground => 'Låt appen köras i bakgrunden';

  @override
  String get app => 'App';

  @override
  String get arabic => 'Arabiska';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Snitt';

  @override
  String get ayah => 'Vers';

  @override
  String get batteryOptimization => 'Batterioptimering';

  @override
  String get beautifulWidgets => 'Vackra widgetar';

  @override
  String get bestValue => 'BÄSTA VÄRDET';

  @override
  String get blackOnyx => 'Svart onyx';

  @override
  String get bookmarks => 'Bokmärken';

  @override
  String get brightIvoryInterface => 'Ljust elfenbensgränssnitt';

  @override
  String get calculatingDistance => 'Beräknar avstånd...';

  @override
  String get calibrateYourDirection => 'Kalibrera din riktning';

  @override
  String get cancel => 'Avbryt';

  @override
  String get change => 'Ändra';

  @override
  String get changeTasbihMode => 'Ändra tasbih-läge?';

  @override
  String get chooseDhikr => 'Välj dhikr';

  @override
  String get chooseDisplayLanguage => 'Välj visningsspråk';

  @override
  String get chooseTheme => 'Välj tema';

  @override
  String get chooseYourPreferredLanguage => 'Välj det språk du föredrar';

  @override
  String get clickOrSwipeToCount => 'Tryck eller svep för att räkna';

  @override
  String get close => 'Stäng';

  @override
  String get closeCustomGoal => 'Stäng eget mål';

  @override
  String get completeAtLeast33Dhikr => 'Genomför minst 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Förena ditt hjärta med den heliga Koranen.';

  @override
  String get continueReading => 'Fortsätt läsa';

  @override
  String get countsPerRound => 'Antal per varv';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Bygg din samling med mästerligt formade andliga ädelstenar.';

  @override
  String get current => 'AKTUELL';

  @override
  String get current2 => 'Aktuell';

  @override
  String get currentLocationToMecca => 'Nuvarande plats till Mecka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Nuvarande framsteg nollställs för det nya läget.';

  @override
  String get currentStreak => 'Nuvarande serie';

  @override
  String get custom => 'Anpassad';

  @override
  String get customDhikr => 'Egen dhikr';

  @override
  String get customGoal => 'Eget mål';

  @override
  String get customPrayerSounds => 'Egna böneljud';

  @override
  String get dailyGoal => 'Dagligt mål';

  @override
  String get dailyQuests => 'Dagliga uppdrag';

  @override
  String get dailyQuranReminder => 'Daglig Koran-påminnelse';

  @override
  String get dailyReminders => 'Dagliga påminnelser';

  @override
  String get dailyTasbih => 'Daglig tasbih';

  @override
  String get dark => 'Mörkt';

  @override
  String get dawn => 'GRYNING';

  @override
  String get debug => 'Felsökning';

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
  String get direction => 'RIKTNING';

  @override
  String get disableBatteryOptimization => 'Stäng av batterioptimering';

  @override
  String get disableOptimization => 'STÄNG AV OPTIMERING';

  @override
  String get distance => 'AVSTÅND';

  @override
  String get e => 'Ö';

  @override
  String get eGHasbunallah => 't.ex. HasbunAllah';

  @override
  String get east => 'Öst';

  @override
  String get enableAutoStart => 'Aktivera autostart';

  @override
  String get enableNotifications => 'Aktivera aviseringar';

  @override
  String get notificationsEnabled => 'Aviseringar på';

  @override
  String get enableReminders => 'Aktivera påminnelser';

  @override
  String get english => 'Engelska';

  @override
  String get enterYourName => 'Ange ditt namn';

  @override
  String get equipped => 'VALD';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Allt du behöver för en bättre Koran-upplevelse.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Feedback';

  @override
  String get first => 'Först';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'För bästa resultat, håll telefonen plant och borta från magnetiska föremål.';

  @override
  String get free => 'Gratis';

  @override
  String get fullBundle => 'Hela paketet';

  @override
  String get getAnAdFreeExperienceForever =>
      'Få en annonsfri upplevelse för alltid';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Bli påmind om att läsa och håll rutinen.';

  @override
  String get getStarted => 'Kom igång';

  @override
  String get gloryAndPraiseBeToAllah => 'Ära och pris vare Allah';

  @override
  String get gloryBeToAllah => 'Ära vare Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Ära vare Allah, den Väldige';

  @override
  String get goToHome => 'Gå till startsidan';

  @override
  String get goldenEngraved => 'Graverat guld';

  @override
  String get greenJade => 'Grön jade';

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
  String get home => 'Hem';

  @override
  String get howYourDataIsHandled => 'Så hanteras dina uppgifter';

  @override
  String get iSeekForgivenessFromAllah => 'Jag ber Allah om förlåtelse';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Jag söker skydd hos Allah mot den fördömde Satan';

  @override
  String get immediateAlerts => 'Omedelbara aviseringar';

  @override
  String get inTheNameOfAllah => 'I Allahs namn';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Vi tillhör sannerligen Allah och till Honom återvänder vi';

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
  String get keepAdhanAlarmsReliable => 'Håll adhan-alarmen pålitliga';

  @override
  String get keepItUpYouReDoingGreat => 'Fortsätt så! Du gör det jättebra.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Håll böneutropen pålitliga även när appen är stängd.';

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
  String get last7Days => 'Senaste 7 dagarna';

  @override
  String get later => 'SENARE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Låt oss börja din vackra resa med Koranen.';

  @override
  String get letSPersonalizeYourExperience => 'Låt oss anpassa\ndin upplevelse';

  @override
  String get light => 'Ljust';

  @override
  String get lightMode => 'Ljust läge';

  @override
  String get listenToOrReadAnyAyahToday => 'Lyssna på eller läs en vers idag';

  @override
  String get locating => 'Söker plats...';

  @override
  String get location => 'Plats';

  @override
  String get locationPermissionsAreDenied => 'Platsbehörighet nekas';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Platsbehörighet är permanent nekad.';

  @override
  String get locationServicesAreDisabled => 'Platstjänster är avstängda.';

  @override
  String get longestStreak => 'Längsta serie';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Kanske senare';

  @override
  String get meccaSaudiArabia => 'Mecka, Saudiarabien';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Min Herre, förlåt och förbarma Dig';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Min Herre, jag är i behov av allt gott Du sänder ner';

  @override
  String get myLordIncreaseMeInKnowledge => 'Min Herre, öka min kunskap';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Min Herre, gör det lätt och inte svårt';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Namn (valfritt)';

  @override
  String get next => 'Nästa';

  @override
  String get nextDhikr => 'Nästa dhikr';

  @override
  String get nextPrayer => 'NÄSTA BÖN';

  @override
  String get night => 'NATT';

  @override
  String get nightEmeraldInterface => 'Mörkt smaragdgrönt gränssnitt';

  @override
  String get noBookmarksYet => 'Inga bokmärken än';

  @override
  String get noon => 'MIDDAG';

  @override
  String get north => 'Nord';

  @override
  String get northeast => 'Nordost';

  @override
  String get northwest => 'Nordväst';

  @override
  String get notificationsAlarm => 'Aviseringar och alarm';

  @override
  String get notificationsForPrayerTimes => 'Aviseringar för bönetider';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'O Allah, välsigna Muhammad';

  @override
  String get oEverLivingOSustainer => 'O Du Evigt Levande, O Du Upprätthållare';

  @override
  String get openAutoStart => 'ÖPPNA AUTOSTART';

  @override
  String get optimizeAdhanPerformance => 'Optimera adhan-prestandan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Vår Herre, skänk oss det goda i denna värld';

  @override
  String get page => 'SIDA';

  @override
  String get pearl => 'Pärla';

  @override
  String get personalizeYourAdhanNotifications =>
      'Anpassa dina adhan-aviseringar';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Lov och pris till Allah, världarnas Herre';

  @override
  String get prayerAlarms => 'Bönealarm';

  @override
  String get prayerSchedule => 'Böneschema';

  @override
  String get prayerTimeNotifications => 'Aviseringar om bönetider';

  @override
  String get prayerTimesAreLoading => 'Bönetider laddas';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Bönetider, qibla, Koranläsning och tasbih i en daglig följeslagare.';

  @override
  String get prayerQuranQibla => 'BÖN • KORANEN • QIBLA';

  @override
  String get premiumThemes => 'Premiumteman';

  @override
  String get preparingYourSpiritualJourney => 'Förbereder din andliga resa...';

  @override
  String get previousDhikr => 'Föregående dhikr';

  @override
  String get privacyChoices => 'Integritetsval';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Qibla-sökare';

  @override
  String get qiblaMap => 'Qiblakarta';

  @override
  String get quran => 'Koranen';

  @override
  String get quranPlayback => 'Koranuppspelning';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro samlar bönetider, qibla, Koranläsning och tasbih i en enkel daglig följeslagare.';

  @override
  String get quranProPreferences => 'Inställningar för Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro sparar introduktions- och framstegsinställningar lokalt på den här enheten. Analysdata kan användas för att förbättra stabilitet och kvalitet.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro sparar dina tasbih-framsteg lokalt på den här enheten. Analysdata kan användas för att förbättra appens stabilitet och kvalitet.';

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
  String get rateApp => 'Betygsätt appen';

  @override
  String get rateQuranPro => 'Betygsätt Quran Pro';

  @override
  String get readListen => 'Läs och lyssna';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Läs Koranen med vackra recitationer.';

  @override
  String get recent => 'Senaste';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Rekommenderas för Xiaomi, Oppo, Vivo och Huawei';

  @override
  String get redCarnelian => 'Röd karneol';

  @override
  String get remindMeAt => 'Påminn mig kl.';

  @override
  String get removeAds => 'Ta bort annonser';

  @override
  String get requestingLocationPermission => 'Begär platsbehörighet...';

  @override
  String get reset => 'Nollställ';

  @override
  String get retry => 'Försök igen';

  @override
  String get returnToCompass => 'Tillbaka till kompassen';

  @override
  String get s => 'S';

  @override
  String get save => 'Spara';

  @override
  String get saveGoal => 'Spara mål';

  @override
  String get searchSurahNumberArabic => 'Sök sura, nummer, arabiska...';

  @override
  String get searchSurah => 'Sök sura...';

  @override
  String get selectLanguage => 'Välj språk';

  @override
  String get selectTheThemeYouLike => 'Välj det tema du gillar';

  @override
  String get selectYourBead => 'Välj din pärla';

  @override
  String get shop => 'Butik';

  @override
  String get shopCustomization => 'Butik och anpassning';

  @override
  String get sound => 'Ljud';

  @override
  String get south => 'Syd';

  @override
  String get southeast => 'Sydost';

  @override
  String get southwest => 'Sydväst';

  @override
  String get specialOccasionsAndMore => 'Särskilda tillfällen och mer';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Butiksbetyg kopplas in när butikssidan är klar.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SOLNEDGÅNG';

  @override
  String get supportQuranProOnTheStore => 'Stöd Quran Pro i butiken';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Tasbih-inställningar';

  @override
  String get tellUsWhatToImprove => 'Berätta vad vi kan förbättra';

  @override
  String get termsOfUse => 'Användarvillkor';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Tack för att du använder Quran Pro. Butiksbetyg kopplas in när butikssidan är klar.';

  @override
  String get thereIsNoDeityExceptAllah => 'Det finns ingen gud utom Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Det finns ingen makt eller kraft utom genom Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Det hjälper oss att anpassa påminnelser och följa dina framsteg.';

  @override
  String get tigerSEye => 'Tigeröga';

  @override
  String get today => 'Idag';

  @override
  String get total => 'Totalt';

  @override
  String get totalHasanat => 'TOTALT HASANAT';

  @override
  String get trackProgress => 'Följ framsteg';

  @override
  String get trackYourReadingAndAchievements =>
      'Följ din läsning och dina framsteg.';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get undo => 'Ångra';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Lås upp alla teman och anpassningar';

  @override
  String get usageGuidelines => 'Användningsriktlinjer';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Använd Quran Pro respektfullt för personlig tillbedjan, lärande och dagliga islamiska rutiner.';

  @override
  String get viewAll => 'Visa alla';

  @override
  String get w => 'V';

  @override
  String get welcome => 'Välkommen';

  @override
  String get west => 'Väst';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Allt är klart!';

  @override
  String get yourProgress => 'Dina framsteg';

  @override
  String get continueLabel => 'Fortsätt';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Indonesiska';

  @override
  String get turkish => 'Turkiska';

  @override
  String get vietnamese => 'Vietnamesiska';

  @override
  String get turquoise => 'Turkos';

  @override
  String get wood => 'Trä';

  @override
  String get left => 'kvar';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Låt dig inspireras på startskärmen.';

  @override
  String get settings => 'Inställningar';

  @override
  String get rounds => 'Varv';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Bönepåminnelser och helskärmslarm';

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
  String get allSettingsInOnePlace => 'Alla appinställningar på ett ställe';

  @override
  String get aboutQuranProDescription =>
      'Bönetider, Qibla, Quranläsning och Tasbih i en daglig följeslagare.';

  @override
  String get feedbackDescription =>
      'Skicka feedback till support@quranpro.app. Dina förslag hjälper oss förbättra bön, Quran, Qibla och Tasbih.';

  @override
  String get stopAudio => 'Stoppa ljudet';

  @override
  String get previousAyah => 'Föregående ayah';

  @override
  String get nextAyah => 'Nästa ayah';

  @override
  String get reminderRing => 'Ljud på';

  @override
  String get reminderVibrate => 'Endast vibration';

  @override
  String get reminderSilent => 'Av';

  @override
  String get darkMode => 'Mörkt läge';

  @override
  String get unlimited => 'Obegränsat';

  @override
  String get skip => 'Hoppa över';

  @override
  String get productUnavailableFriendly =>
      'Den här produkten är inte tillgänglig just nu. Försök igen senare.';

  @override
  String get restorePurchases => 'Återställ köp';

  @override
  String get calibratingCompass => 'Kalibrerar… rör telefonen i en åtta';

  @override
  String get estimatedLocation => 'Uppskattad plats';

  @override
  String get exploreMore => 'Utforska';

  @override
  String get dailyToolkit => 'Dagliga islamiska verktyg';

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
  String get namesOfAllah => 'Allahs 99 namn';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Sök namn eller betydelser';

  @override
  String get noNamesFound => 'Inga namn hittades';

  @override
  String get islamicCalendar => 'Islamisk kalender';

  @override
  String get hijriCalendarSubtitle => 'Hijri-datum och islamiska högtider';

  @override
  String get upcomingIslamicEvents => 'Kommande händelser';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Om $count dagar',
      one: 'I morgon',
      zero: 'I dag',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islamiskt nyår';

  @override
  String get eventAshura => 'Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra och Mi\'raj';

  @override
  String get eventMidShaban => 'Mitten av Sha\'ban';

  @override
  String get eventRamadanStart => 'Ramadans början';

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
      'Hijri-datum är beräknade (Umm al-Qura) och kan skilja en dag från din lokala månobservation.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregoriansk';

  @override
  String get holyMessageText1 =>
      'Bäst bland er är de som har bäst uppförande och karaktär. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ser inte på era former och ägodelar, utan Han ser på era hjärtan och era handlingar. (Muslim)';

  @override
  String get holyMessageText3 =>
      'De gärningar som Allah älskar mest är de mest stadiga, även om de är små. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Vänlighet är ett tecken på tro, och den som inte är vänlig har ingen tro. (Muslim)';

  @override
  String get holyMessageText5 => 'Säg ett gott ord eller tig. (Bukhari)';

  @override
  String get aboutTagline =>
      'Din dagliga följeslagare för bön, Quran och åminnelse av Allah.';

  @override
  String get aboutFeaturesTitle => 'Vad finns inuti';

  @override
  String get aboutFeaturePrayerTitle => 'Bönetider och Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Exakta tider för din plats, med Adhan-larm i helskärm.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla-riktning';

  @override
  String get aboutFeatureQiblaBody =>
      'En kompass som pekar mot Kaba var du än är.';

  @override
  String get aboutFeatureQuranTitle => 'Läs Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Alla 114 surar, med bokmärken så du kan fortsätta där du slutade.';

  @override
  String get aboutFeatureTasbihTitle => 'Digital Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Räkna din dhikr med ett enda tryck.';

  @override
  String get aboutFeatureNamesTitle => '99 namn och islamisk kalender';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri-datum och islamiska högtider.';

  @override
  String get aboutFeatureReminderTitle => 'Dagliga påminnelser och streaks';

  @override
  String get aboutFeatureReminderBody =>
      'En hadith varje dag och streaks som hjälper dig hålla jämn takt.';

  @override
  String get prayerTracker => 'Bönespårare';

  @override
  String get prayerTrackerSubtitle => 'Markera bönerna när du har bett';

  @override
  String prayedToday(int count) {
    return '$count/5 bedda i dag';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Markera $prayer som bedd';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer har inte börjat än';
  }

  @override
  String get tapTimelineToMark => 'Tryck på en bönetid för att bocka av den';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer markerad som bedd (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagars streak',
      one: '1 dags streak',
      zero: 'Ingen streak ännu',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Genomförande';

  @override
  String get totalPrayersLogged => 'Loggade böner';

  @override
  String get todayPrayers => 'I dag';

  @override
  String get fullDayStreakHint =>
      'En streak räknar dagar då alla fem böner är markerade.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Fokusera helt på din tillbedjan, utan reklam i vägen.';

  @override
  String get paywallChoosePlan => 'Välj din plan';

  @override
  String paywallContinue(String price) {
    return 'Fortsätt · $price';
  }

  @override
  String get paywallOneTimeNote => 'Engångsbetalning. Ingen prenumeration.';

  @override
  String get paywallBenefitNoAds => 'Ingen reklam på någon skärm';

  @override
  String get paywallBenefitFocus => 'Läs Quran och be utan avbrott';

  @override
  String get paywallBenefitLifetime => 'Betala en gång, behåll för alltid';

  @override
  String get paywallBenefitSupport =>
      'Stöd framtida uppdateringar av Quran Pro';

  @override
  String get paywallLifetime => 'Livstid';

  @override
  String get periodModeTitle => 'Menstruationsläge';

  @override
  String get periodModeOff =>
      'Pausa spårningen de dagar du inte ber. Din streak behålls.';

  @override
  String periodModeOn(String date) {
    return 'På sedan $date. Dessa dagar bryter inte din streak.';
  }

  @override
  String get periodExcusedDay => 'Befriad';

  @override
  String get periodLongPressHint =>
      'Tryck länge på ett datum för att markera det som befriad dag.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Det är fredag: gör dig redo för Jumu\'ah och läs Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Fredagspåminnelse';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah och Surah Al-Kahf, fredag 10:00';

  @override
  String get azkarMorning => 'Morgon-azkar';

  @override
  String get azkarEvening => 'Kvälls-azkar';

  @override
  String get azkarMorningReminderBody => 'Börja dagen med morgonens åminnelse.';

  @override
  String get azkarEveningReminderBody => 'Dags för kvällens åminnelse.';

  @override
  String get azkarReminderSetting => 'Azkar-påminnelser';

  @override
  String get azkarReminderSettingSubtitle => 'Morgon 7:00 och kväll 17:00';

  @override
  String get islamicRemindersChannel => 'Islamiska påminnelser';

  @override
  String get addHomeWidget => 'Lägg till widget på startskärmen';

  @override
  String get addHomeWidgetSubtitle => 'Nästa bön och nedräkning i en blick';

  @override
  String get addHomeWidgetUnsupported =>
      'Din startskärm kan inte lägga till widgets från appen. Tryck länge på startskärmen, öppna Widgets och välj Quran Pro.';

  @override
  String get countdownNotification => 'Nedräkning i aviseringar';

  @override
  String get countdownNotificationSubtitle =>
      'Visa nästa bön och återstående tid i aviseringsfältet';

  @override
  String get azkarTitle => 'Duas och Azkar';

  @override
  String get azkarSubtitle => 'Daglig åminnelse från Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Upprepa $count×';
  }

  @override
  String get azkarTapToCount => 'Tryck på kortet för att räkna';

  @override
  String get azkarDone => 'Klart';

  @override
  String get azkarAllDone => 'Allt klart. Må Allah acceptera det av dig.';

  @override
  String get azkarReset => 'Börja om';

  @override
  String azkarSource(String source) {
    return 'Källa: $source';
  }

  @override
  String get azkarCatMorning => 'Morgon';

  @override
  String get azkarCatEvening => 'Kväll';

  @override
  String get azkarCatAfterPrayer => 'Efter bönen';

  @override
  String get azkarCatSleep => 'Före sömn';

  @override
  String get azkarCatWaking => 'Vid uppvaknande';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Moské';

  @override
  String get azkarCatHome => 'Lämna och komma hem';

  @override
  String get azkarCatFood => 'Måltid';

  @override
  String get azkarCatTravel => 'Resa';

  @override
  String get azkarCatDistress => 'Oro och nöd';

  @override
  String get azkarCatForgiveness => 'Be om förlåtelse';

  @override
  String get azkarCatPraise => 'Lovprisa Allah';

  @override
  String get widgetPromptTitle => 'Bönetider på startskärmen';

  @override
  String get widgetPromptBody =>
      'Se nästa bön och en levande nedräkning utan att öppna appen.';

  @override
  String get widgetPromptAdd => 'Lägg till widget';

  @override
  String get widgetPromptLater => 'Kanske senare';

  @override
  String get khatmTitle => 'Khatm-planerare';

  @override
  String get khatmSubtitle => 'Avsluta hela Quran enligt plan';

  @override
  String get khatmChoosePlan => 'Avsluta Quran på';

  @override
  String khatmDays(int days) {
    return '$days dagar';
  }

  @override
  String get khatmStart => 'Starta plan';

  @override
  String get khatmToday => 'Dagens läsning';

  @override
  String khatmPages(int from, int to) {
    return 'Sidorna $from – $to';
  }

  @override
  String get khatmMarkDone => 'Jag har läst dagens del';

  @override
  String get khatmTodayDone => 'Dagens del är klar';

  @override
  String khatmProgress(int page) {
    return '$page / 604 sidor';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days dagar kvar';
  }

  @override
  String get khatmCurrentPage => 'Lästa sidor';

  @override
  String get khatmFinished => 'Du har avslutat Quran! Må Allah acceptera det.';

  @override
  String get khatmStartAgain => 'Starta en ny khatm';

  @override
  String khatmCompleted(int count) {
    return 'Avslutade khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Ändra plan';

  @override
  String get qadaTitle => 'Qada-böner';

  @override
  String get qadaSubtitle => 'Håll koll på missade böner att ta igen';

  @override
  String qadaOwedTotal(int count) {
    return '$count böner att ta igen';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count intagna';
  }

  @override
  String get qadaMakeUp => 'En intagen';

  @override
  String get qadaEstimate => 'Lägg till missade dagar';

  @override
  String get qadaEstimateHint => 'Lägger till en av varje bön per dag';

  @override
  String get qadaDaysField => 'Dagar';

  @override
  String get qadaAdd => 'Lägg till';

  @override
  String khatmPerDay(int pages) {
    return 'Cirka $pages sidor per dag';
  }

  @override
  String get zakatTitle => 'Zakat-kalkylator';

  @override
  String get zakatSubtitle => '2,5 % av besparingar över nisab';

  @override
  String get zakatAssets => 'Vad du äger';

  @override
  String get zakatCash => 'Kontanter och banksaldon';

  @override
  String get zakatGoldGrams => 'Guld (gram)';

  @override
  String get zakatSilverGrams => 'Silver (gram)';

  @override
  String get zakatInvestments => 'Investeringar och handelsvaror';

  @override
  String get zakatReceivables => 'Pengar du har till godo';

  @override
  String get zakatDebts => 'Skulder som förfaller nu';

  @override
  String get zakatPrices => 'Dagens priser (per gram)';

  @override
  String get zakatGoldPrice => 'Guldpris';

  @override
  String get zakatSilverPrice => 'Silverpris';

  @override
  String get zakatNisabBasis => 'Nisab baserat på';

  @override
  String get zakatGoldNisab => 'Guld (85 g)';

  @override
  String get zakatSilverNisab => 'Silver (595 g)';

  @override
  String get zakatNetWealth => 'Zakatpliktig förmögenhet';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat att betala';

  @override
  String get zakatBelowNisab => 'Under nisab: ingen zakat ska betalas.';

  @override
  String get zakatNeedPrice =>
      'Ange pris på guld eller silver för att beräkna nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat ska betalas på förmögenhet som innehafts ett helt månår. Fråga en lärd i särskilda fall.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar och dina fastedagar';

  @override
  String ramadanDaysUntil(int days) {
    return '$days dagar till Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Dag $day av Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor slutar';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Till Iftar';

  @override
  String get ramadanUntilSuhoor => 'Till Suhoor slutar';

  @override
  String get ramadanFastLog => 'Mina fastedagar';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total dagar fastade';
  }

  @override
  String get ramadanFastHint =>
      'Tryck på en dag för att markera den som fastad.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor-påminnelse';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minuter före Fajr, under Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Dags för Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr är kl. $time. Ät och drick före dess.';
  }

  @override
  String get ramadanNeedLocation => 'Bönetider behövs för Suhoor och Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua vid Iftar';

  @override
  String get azkarCatIftar => 'Att bryta fastan';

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
  String get shortcutsNow => 'Just nu';

  @override
  String get shortcutKhatmToday => 'Dagens Quranläsning';

  @override
  String get shortcutStartKhatm => 'Planera en khatm';

  @override
  String get hifzTitle => 'Memorera';

  @override
  String get hifzSubtitle => 'Upprepa ayat tills de sitter';

  @override
  String hifzRange(int from, int to) {
    return 'Ayat $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Upprepa varje ayah';

  @override
  String get hifzRounds => 'Upprepa hela intervallet';

  @override
  String get hifzEndless => 'Tills jag stoppar';

  @override
  String get hifzHideText => 'Dölj den arabiska texten';

  @override
  String get hifzHideTextHint => 'Tryck på en ayah för att testa dig själv';

  @override
  String get hifzStart => 'Börja memorera';

  @override
  String get hifzStop => 'Stopp';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · varv $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Guide för Wudu och Salah';

  @override
  String get guideSubtitle => 'Steg för steg';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Följer vanlig sunnitisk praxis. Vissa detaljer skiljer sig mellan skolorna; följ det du har lärt dig.';

  @override
  String guideStep(int n) {
    return 'Steg $n';
  }

  @override
  String get wudu1T => 'Avsikt och Bismillah';

  @override
  String get wudu1B =>
      'Gör avsikten i ditt hjärta att utföra wudu och säg sedan Bismillah.';

  @override
  String get wudu2T => 'Tvätta händerna';

  @override
  String get wudu2B =>
      'Tvätta båda händerna upp till handlederna tre gånger, även mellan fingrarna.';

  @override
  String get wudu3T => 'Skölj munnen';

  @override
  String get wudu3B =>
      'Ta in vatten i munnen, snurra runt det och spotta ut det, tre gånger.';

  @override
  String get wudu4T => 'Skölj näsan';

  @override
  String get wudu4B =>
      'Sniffa in vatten i näsan med höger hand och snyt ut det med vänster, tre gånger.';

  @override
  String get wudu5T => 'Tvätta ansiktet';

  @override
  String get wudu5B =>
      'Tvätta hela ansiktet, från hårfästet till hakan och från öra till öra, tre gånger.';

  @override
  String get wudu6T => 'Tvätta armarna';

  @override
  String get wudu6B =>
      'Tvätta höger arm från fingertopparna upp till och med armbågen tre gånger, sedan vänster.';

  @override
  String get wudu7T => 'Stryk över huvudet';

  @override
  String get wudu7B =>
      'Stryk med våta händer över huvudet från pannan bakåt och tillbaka igen, en gång.';

  @override
  String get wudu8T => 'Stryk över öronen';

  @override
  String get wudu8B =>
      'Stryk insidan av öronen med pekfingrarna och baksidan med tummarna, en gång.';

  @override
  String get wudu9T => 'Tvätta fötterna';

  @override
  String get wudu9B =>
      'Tvätta höger fot upp till och med vristen tre gånger, även mellan tårna, sedan vänster.';

  @override
  String get wudu10T => 'Dua efter wudu';

  @override
  String get wudu10B => 'Vittna och be Allah rena dig.';

  @override
  String get salah1T => 'Vänd dig mot Qibla';

  @override
  String get salah1B =>
      'Stå vänd mot Qibla med wudu och gör avsikten för bönen i ditt hjärta.';

  @override
  String get salah2T => 'Inledande takbir';

  @override
  String get salah2B => 'Lyft händerna och säg Allahu Akbar för att börja.';

  @override
  String get salah3T => 'Stående och recitation';

  @override
  String get salah3B =>
      'Lägg höger hand över vänster. Recitera Surah Al-Fatiha, sedan en annan sura eller några ayat.';

  @override
  String get salah4T => 'Bugning (rukoo)';

  @override
  String get salah4B =>
      'Säg Allahu Akbar och buga med rak rygg och händerna på knäna.';

  @override
  String get salah5T => 'Resa sig från rukoo';

  @override
  String get salah5B =>
      'Res dig upp medan du säger den första frasen, sedan den andra när du står upprätt.';

  @override
  String get salah6T => 'Prostration (sujood)';

  @override
  String get salah6B =>
      'Säg Allahu Akbar och lägg dig ned med panna och näsa, båda handflatorna, båda knäna och tårna mot marken.';

  @override
  String get salah7T => 'Sittande mellan prostrationerna';

  @override
  String get salah7B =>
      'Säg Allahu Akbar, sitt upp en kort stund och gör sedan en andra sujood på samma sätt. Det fullbordar en rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Efter varje andra rak\'ah, sitt och recitera tashahhud.';

  @override
  String get salah9T => 'Välsignelser över Profeten';

  @override
  String get salah9B =>
      'I den sista sittställningen, efter tashahhud, sänd välsignelser över Profeten ﷺ.';

  @override
  String get salah10T => 'Avslutande salam';

  @override
  String get salah10B =>
      'Vänd ansiktet åt höger och sedan åt vänster och säg As-salamu alaykum wa rahmatullah varje gång.';

  @override
  String get salahRakahs =>
      'Obligatoriska rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer utförd';
  }

  @override
  String get prayerDoneAccept => 'Måtte Allah acceptera din bön';

  @override
  String prayerDoneToday(int count) {
    return 'Idag: $count/5 böner';
  }

  @override
  String get prayerDoneAllFive => 'Alla fem böner utförda i dag!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Fortsätt';

  @override
  String get prayerDoneDouble => 'x2 · Se en annons';

  @override
  String get prayerDoneDoubled => 'Fördubblat!';

  @override
  String get alarmStop => 'STOPPA';

  @override
  String get alarmSwipeHint => 'Svep uppåt eller nedåt för att stoppa';

  @override
  String get alarmOpenApp => 'Öppna appen';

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
  String get splashAdsNotice => 'Den här åtgärden kan innehålla annonser';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Efter $fajr och efter $asr';
  }

  @override
  String get azkarDoneToday => 'Klart idag';

  @override
  String get skinsTitle => 'Teman';

  @override
  String get skinsSettingsSubtitle => 'Appteman och tasbih-pärlor';

  @override
  String get skinsTabApp => 'Apptema';

  @override
  String get skinsTabBeads => 'Tasbih-pärlor';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Djup smaragd med mjuk guld';

  @override
  String get skinDesert => 'Ökenskymning';

  @override
  String get skinDesertDesc => 'Varm sand, bärnstensljus, sanddyner';

  @override
  String get skinMedina => 'Medinanatt';

  @override
  String get skinMedinaDesc => 'Midnattsindigo, halvmåne och stjärnor';

  @override
  String get skinAndalus => 'Andalusisk rubin';

  @override
  String get skinAndalusDesc => 'Vinrött och roséguld under hästskobågar';

  @override
  String get skinIsfahan => 'Isfahankakel';

  @override
  String get skinIsfahanDesc => 'Turkost kakel med åttauddiga stjärnor';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'Violett natt med sammanflätade cirklar';

  @override
  String get skinOnyxGold => 'Onyx och guld';

  @override
  String get skinOnyxGoldDesc => 'Kolsvart, rent guldgaller och ram';

  @override
  String get skinRamadan => 'Ramadannatt';

  @override
  String get skinRamadanDesc =>
      'Kungsblått, gyllene lyktor, kupoler och halvmåne';

  @override
  String get beadWood => 'Agarträ';

  @override
  String get beadJade => 'Grön jade';

  @override
  String get beadOnyx => 'Svart onyx';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Röd karneol';

  @override
  String get beadPearl => 'Pärla';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Turkos';

  @override
  String get beadTigersEye => 'Tigeröga';

  @override
  String get beadGolden => 'Gyllene filigran';

  @override
  String get skinInUse => 'Används';

  @override
  String get skinApply => 'Använd';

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
  String get skinWatchAd => 'Titta på en annons: prova i 3 dagar';

  @override
  String get skinPremiumOnly => 'Endast Premium';

  @override
  String get skinGetPremium => 'Lås upp för alltid med Premium';

  @override
  String get skinAdNotReady =>
      'Annonsen är inte klar än. Försök igen om en stund.';

  @override
  String skinUnlockedToast(String name) {
    return '$name upplåst!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Dina Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Din dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Välj pärlor';

  @override
  String skinTrialLeft(String time) {
    return 'Prov · $time kvar';
  }

  @override
  String skinTrialToast(String name) {
    return '$name upplåst i 3 dagar';
  }

  @override
  String get skinRamadanFreeHint => 'Gratis varje Ramadan';

  @override
  String get skinsTabFrames => 'Ramar';

  @override
  String get frameHint => 'Ram runt suratiteln. Alla är gratis.';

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
  String get frameNone => 'Ingen ram';

  @override
  String get frameCartouche => 'Kartusch';

  @override
  String get frameClassic => 'Klassiskt guld';

  @override
  String get frameMihrab => 'Mihrabbåge';

  @override
  String get frameOttoman => 'Osmansk';

  @override
  String get frameStar => 'Stjärnändar';

  @override
  String get frameVine => 'Vinrankor';

  @override
  String get frameBeads => 'Pärlkant';

  @override
  String get frameRoyal => 'Kunglig krona';

  @override
  String get notificationPermissionNeeded =>
      'Tillåt aviseringar i Inställningar för att få den här påminnelsen.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nya teman och pärlor: prova alla gratis i 7 dagar. $time kvar';
  }

  @override
  String get newBadge => 'NY';

  @override
  String get iapSuccessTitle => 'Köpet är genomfört';

  @override
  String iapSuccessBody(String product) {
    return '$product är nu ditt. Tack för att du stöder appen!';
  }

  @override
  String get iapRestoredTitle => 'Köpet har återställts';

  @override
  String iapRestoredBody(String product) {
    return '$product är aktivt igen på den här enheten.';
  }

  @override
  String get iapFailedTitle => 'Köpet gick inte igenom';

  @override
  String get iapFailedBody =>
      'Du har inte debiterats. Kontrollera anslutningen och betalningsmetoden och försök igen.';

  @override
  String get iapUnlockSkins => 'Alla teman och tasbih-pärlor är upplåsta';

  @override
  String get iapChooseTheme => 'Välj ett tema';

  @override
  String get hifzGuide =>
      'Tryck här för att lära dig utantill: upprepa verser och dölj texten för att testa dig själv';

  @override
  String get gotIt => 'Uppfattat';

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
  String get alarmVibrateOnly => 'Endast vibration för den här bönen';

  @override
  String get prayerAlertQuestion => 'Hur ska bönetider meddela dig?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Du kan ändra detta för varje bön på startskärmen.';

  @override
  String get inviteFriends => 'Bjud in vänner';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Få $points poäng varje dag du bjuder in';
  }

  @override
  String get inviteSheetTitle => 'Bjud in vänner, tjäna poäng';

  @override
  String get inviteRewardYou => 'Du, en gång om dagen';

  @override
  String get inviteRewardFriend => 'Din vän, när de installerar';

  @override
  String get inviteDoneToday => 'Mottaget i dag, kom tillbaka i morgon';

  @override
  String get inviteSheetBody =>
      'Dela Quran Pro så att dina vänner aldrig missar en bön. Poäng låser upp teman och tasbih-pärlor.';

  @override
  String get inviteShareButton => 'Dela inbjudningslänk';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Jag använder Quran Pro för bönetider med adhan, qibla och Koranen. Installera den via min länk och få $points gratispoäng: $link';
  }

  @override
  String get inviteWelcomeTitle => 'En välkomstgåva från din vän';

  @override
  String get pointsTaskInvite => 'Bjud in en vän';

  @override
  String get appNewsSetting => 'Nyheter om appen';

  @override
  String get appNewsSettingSubtitle =>
      'Appuppdateringar och påminnelser ibland';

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
