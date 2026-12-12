// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get week => 'Tjedan';

  @override
  String get month => 'Mjesec';

  @override
  String get lifetime => 'Sve vrijeme';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Zastanite na trenutak od posla i posvetite vrijeme Allahu.';

  @override
  String get prayerAlarmDefaultName => 'Namaz';

  @override
  String productUnavailable(Object id) {
    return 'Proizvod $id nije dostupan za kupnju.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Kupnja $productId je uspješna!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Kupnja $productId je obnovljena!';
  }

  @override
  String daysCount(Object count) {
    return '$count dana';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'SLIJEDI: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Udaljenost do Meke: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Podsjeti me za $minutes minuta';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Nastupilo je vrijeme za $prayerName namaz';
  }

  @override
  String roundValue(Object round) {
    return 'Krug: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Odabran jezik: $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Džuz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Stranica $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ajet $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ajeta';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ajet br.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current od $total ajeta';
  }

  @override
  String get selectSurah => 'Odaberi suru';

  @override
  String get meccan => 'MEKANSKA';

  @override
  String get medinan => 'MEDINSKA';

  @override
  String levelNumber(Object level) {
    return 'RAZINA $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura El-Bekara 2:238)';

  @override
  String get text1juz => '1 džuz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 stranica';

  @override
  String get text100dhikr => '100 zikrova';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 stranica';

  @override
  String get text28cclearsky => '28°C - Vedro';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 stranica';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'O aplikaciji';

  @override
  String get aboutQuranPro => 'O Quran Pro';

  @override
  String get activity => 'Aktivnost';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Oglas se učitava. Pokušajte ponovno uskoro.';

  @override
  String get addCustomDhikr => 'Dodaj vlastiti zikr';

  @override
  String get addCustomDhikr2 => 'Dodaj vlastiti zikr';

  @override
  String get addDhikr => 'Dodaj zikr';

  @override
  String get adjustPosition => 'PODESI POLOŽAJ';

  @override
  String get afternoon => 'POSLIJEPODNE';

  @override
  String get alMasjidAlHaram => 'Mesdžidul-haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'USMJERENO PREMA KIBLI';

  @override
  String get allPraiseIsDueToAllah => 'Sva hvala pripada Allahu';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Sve premium mogućnosti po sniženoj cijeni';

  @override
  String get allInOneQuranApp => 'Kur\'anska aplikacija sve u jednom';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah mi je dovoljan; nema boga osim Njega';

  @override
  String get allahIsTheGreatest => 'Allah je najveći';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Dopustite pristup lokaciji ili dodirnite Pokušaj ponovno za rezervni raspored.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Dopustite obavijesti kako biste primali vaktove i dnevne podsjetnike.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Dopustite aplikaciji rad u pozadini';

  @override
  String get app => 'Aplikacija';

  @override
  String get arabic => 'Arapski';

  @override
  String get asr => 'Ikindija';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Pros.';

  @override
  String get ayah => 'Ajet';

  @override
  String get batteryOptimization => 'Optimizacija baterije';

  @override
  String get beautifulWidgets => 'Prekrasni widgeti';

  @override
  String get bestValue => 'NAJPOVOLJNIJE';

  @override
  String get blackOnyx => 'Crni oniks';

  @override
  String get bookmarks => 'Oznake';

  @override
  String get brightIvoryInterface => 'Svijetlo sučelje boje slonovače';

  @override
  String get calculatingDistance => 'Izračun udaljenosti...';

  @override
  String get calibrateYourDirection => 'Kalibrirajte smjer';

  @override
  String get cancel => 'Odustani';

  @override
  String get change => 'Promijeni';

  @override
  String get changeTasbihMode => 'Promijeniti način tesbiha?';

  @override
  String get chooseDhikr => 'Odaberi zikr';

  @override
  String get chooseDisplayLanguage => 'Odaberite jezik prikaza';

  @override
  String get chooseTheme => 'Odaberi temu';

  @override
  String get chooseYourPreferredLanguage => 'Odaberite željeni jezik';

  @override
  String get clickOrSwipeToCount => 'Dodirnite ili povucite za brojanje';

  @override
  String get close => 'Zatvori';

  @override
  String get closeCustomGoal => 'Zatvori vlastiti cilj';

  @override
  String get completeAtLeast33Dhikr => 'Završite najmanje 33 zikra';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Povežite svoje srce s časnim Kur\'anom.';

  @override
  String get continueReading => 'Nastavi čitanje';

  @override
  String get countsPerRound => 'Broj po krugu';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Uredite svoju zbirku majstorski izrađenim duhovnim draguljima.';

  @override
  String get current => 'TRENUTNO';

  @override
  String get current2 => 'Trenutno';

  @override
  String get currentLocationToMecca => 'Od trenutne lokacije do Meke';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Trenutni napredak poništit će se za novi način.';

  @override
  String get currentStreak => 'Trenutni niz';

  @override
  String get custom => 'Prilagođeno';

  @override
  String get customDhikr => 'Vlastiti zikr';

  @override
  String get customGoal => 'Vlastiti cilj';

  @override
  String get customPrayerSounds => 'Vlastiti zvukovi ezana';

  @override
  String get dailyGoal => 'Dnevni cilj';

  @override
  String get dailyQuests => 'Dnevni zadaci';

  @override
  String get dailyQuranReminder => 'Dnevni podsjetnik za Kur\'an';

  @override
  String get dailyReminders => 'Dnevni podsjetnici';

  @override
  String get dailyTasbih => 'Dnevni tesbih';

  @override
  String get dark => 'Tamna';

  @override
  String get dawn => 'ZORA';

  @override
  String get debug => 'Otklanjanje pogrešaka';

  @override
  String get dhikr => 'Zikr';

  @override
  String get dhikrActivity => 'Aktivnost zikra';

  @override
  String get dhuAlHijjah => 'Zul-hidždže';

  @override
  String get dhuAlQadah => 'Zul-ka\'de';

  @override
  String get dhuhr => 'Podne';

  @override
  String get direction => 'SMJER';

  @override
  String get disableBatteryOptimization => 'Isključite optimizaciju baterije';

  @override
  String get disableOptimization => 'ISKLJUČI OPTIMIZACIJU';

  @override
  String get distance => 'UDALJENOST';

  @override
  String get e => 'I';

  @override
  String get eGHasbunallah => 'npr. HasbunAllah';

  @override
  String get east => 'Istok';

  @override
  String get enableAutoStart => 'Omogući automatsko pokretanje';

  @override
  String get enableNotifications => 'Omogući obavijesti';

  @override
  String get notificationsEnabled => 'Obavijesti su uključene';

  @override
  String get enableReminders => 'Omogući podsjetnike';

  @override
  String get english => 'Engleski';

  @override
  String get enterYourName => 'Unesite svoje ime';

  @override
  String get equipped => 'AKTIVNO';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Sve što vam treba za bolji doživljaj Kur\'ana.';

  @override
  String get fajr => 'Sabah';

  @override
  String get feedback => 'Povratne informacije';

  @override
  String get first => 'Prvi';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Za najtočnije rezultate držite telefon vodoravno i podalje od magnetnih predmeta.';

  @override
  String get free => 'Besplatno';

  @override
  String get fullBundle => 'Kompletan paket';

  @override
  String get getAnAdFreeExperienceForever => 'Uživajte zauvijek bez oglasa';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Primajte podsjetnike za učenje i budite dosljedni.';

  @override
  String get getStarted => 'Započni';

  @override
  String get gloryAndPraiseBeToAllah => 'Slavljen i hvaljen neka je Allah';

  @override
  String get gloryBeToAllah => 'Slavljen neka je Allah';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Slavljen neka je Allah, Veličanstveni';

  @override
  String get goToHome => 'Idi na početnu';

  @override
  String get goldenEngraved => 'Zlatno gravirano';

  @override
  String get greenJade => 'Zeleni žad';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vijetnam';

  @override
  String get haptic => 'Vibracija';

  @override
  String get hasanatHub => 'Centar hasenata';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Početna';

  @override
  String get howYourDataIsHandled => 'Kako se postupa s vašim podacima';

  @override
  String get iSeekForgivenessFromAllah => 'Tražim oprost od Allaha';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Utječem se Allahu od prokletog šejtana';

  @override
  String get immediateAlerts => 'Trenutna upozorenja';

  @override
  String get inTheNameOfAllah => 'U ime Allaha';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Mi Allahu pripadamo i Njemu se vraćamo';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Jacija';

  @override
  String get jumadaAlAwwal => 'Džumadel-ula';

  @override
  String get jumadaAlThani => 'Džumadel-uhra';

  @override
  String get juz => 'DŽUZ';

  @override
  String get juz2 => 'Džuz';

  @override
  String get keepAdhanAlarmsReliable => 'Neka ezan alarmi budu pouzdani';

  @override
  String get keepItUpYouReDoingGreat => 'Samo naprijed! Odlično vam ide.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Ezan ostaje pouzdan i kada je aplikacija zatvorena.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Jezik';

  @override
  String get lapisLazuli => 'Lapis lazuli';

  @override
  String get last7Days => 'Posljednjih 7 dana';

  @override
  String get later => 'KASNIJE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Započnimo vaše lijepo putovanje s Kur\'anom.';

  @override
  String get letSPersonalizeYourExperience => 'Prilagodimo\nvaše iskustvo';

  @override
  String get light => 'Svijetla';

  @override
  String get lightMode => 'Svijetli način';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Poslušajte ili proučite bilo koji ajet danas';

  @override
  String get locating => 'Traženje lokacije...';

  @override
  String get location => 'Lokacija';

  @override
  String get locationPermissionsAreDenied => 'Pristup lokaciji je odbijen';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Pristup lokaciji je trajno odbijen.';

  @override
  String get locationServicesAreDisabled => 'Usluge lokacije su isključene.';

  @override
  String get longestStreak => 'Najduži niz';

  @override
  String get maghrib => 'Akšam';

  @override
  String get maybeLater => 'Možda kasnije';

  @override
  String get meccaSaudiArabia => 'Meka, Saudijska Arabija';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Gospodaru moj, oprosti i smiluj se';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Gospodaru moj, potrebno mi je svako dobro koje mi spustiš';

  @override
  String get myLordIncreaseMeInKnowledge => 'Gospodaru moj, povećaj mi znanje';

  @override
  String get myLordMakeItEasyAndDoNot => 'Gospodaru moj, olakšaj, a ne otežaj';

  @override
  String get n => 'S';

  @override
  String get nameOptional => 'Ime (nije obavezno)';

  @override
  String get next => 'Dalje';

  @override
  String get nextDhikr => 'Sljedeći zikr';

  @override
  String get nextPrayer => 'SLJEDEĆI NAMAZ';

  @override
  String get night => 'NOĆ';

  @override
  String get nightEmeraldInterface => 'Noćno smaragdno sučelje';

  @override
  String get noBookmarksYet => 'Još nema oznaka';

  @override
  String get noon => 'PODNE';

  @override
  String get north => 'Sjever';

  @override
  String get northeast => 'Sjeveroistok';

  @override
  String get northwest => 'Sjeverozapad';

  @override
  String get notificationsAlarm => 'Obavijesti i alarm';

  @override
  String get notificationsForPrayerTimes => 'Obavijesti za vaktove';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Allahu moj, blagoslovi Muhammeda';

  @override
  String get oEverLivingOSustainer => 'O Vječno Živi, o Održavatelju';

  @override
  String get openAutoStart => 'OTVORI AUTOMATSKO POKRETANJE';

  @override
  String get optimizeAdhanPerformance => 'Optimizirajte rad ezana';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Gospodaru naš, podari nam dobro na ovom svijetu';

  @override
  String get page => 'STRANICA';

  @override
  String get pearl => 'Biser';

  @override
  String get personalizeYourAdhanNotifications =>
      'Prilagodite obavijesti za ezan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Hvala Allahu, Gospodaru svjetova';

  @override
  String get prayerAlarms => 'Alarmi za namaz';

  @override
  String get prayerSchedule => 'Vaktija';

  @override
  String get prayerTimeNotifications => 'Obavijesti o vaktovima';

  @override
  String get prayerTimesAreLoading => 'Vaktovi se učitavaju';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Vaktovi, kibla, učenje Kur\'ana i tesbih u jednom dnevnom pratitelju.';

  @override
  String get prayerQuranQibla => 'NAMAZ • KUR\'AN • KIBLA';

  @override
  String get premiumThemes => 'Premium teme';

  @override
  String get preparingYourSpiritualJourney =>
      'Pripremamo vaše duhovno putovanje...';

  @override
  String get previousDhikr => 'Prethodni zikr';

  @override
  String get privacyChoices => 'Postavke privatnosti';

  @override
  String get privacyPolicy => 'Pravila privatnosti';

  @override
  String get qibla => 'Kibla';

  @override
  String get qiblaFinder => 'Tražilica kible';

  @override
  String get qiblaMap => 'Karta kible';

  @override
  String get quran => 'Kur\'an';

  @override
  String get quranPlayback => 'Reprodukcija Kur\'ana';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro objedinjuje vaktove, kiblu, učenje Kur\'ana i tesbih u jednom jednostavnom dnevnom pratitelju.';

  @override
  String get quranProPreferences => 'Postavke Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro pohranjuje postavke uvoda i napretka lokalno na ovom uređaju. Analitika se može koristiti za poboljšanje stabilnosti i kvalitete.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro pohranjuje vaš napredak u tesbihu lokalno na ovom uređaju. Analitika se može koristiti za poboljšanje stabilnosti aplikacije i kvalitete proizvoda.';

  @override
  String get quranRecitation => 'Učenje Kur\'ana';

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
  String get rabiAlAwwal => 'Rebiul-evvel';

  @override
  String get rabiAlThani => 'Rebiul-ahir';

  @override
  String get rateApp => 'Ocijenite aplikaciju';

  @override
  String get rateQuranPro => 'Ocijenite Quran Pro';

  @override
  String get readListen => 'Čitaj i slušaj';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Učite Kur\'an uz prekrasna učenja.';

  @override
  String get recent => 'Nedavno';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Preporučeno za Xiaomi, Oppo, Vivo i Huawei';

  @override
  String get redCarnelian => 'Crveni karneol';

  @override
  String get remindMeAt => 'Podsjeti me u';

  @override
  String get removeAds => 'Ukloni oglase';

  @override
  String get requestingLocationPermission =>
      'Traženje dopuštenja za lokaciju...';

  @override
  String get reset => 'Resetiraj';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String get returnToCompass => 'Natrag na kompas';

  @override
  String get s => 'J';

  @override
  String get save => 'Spremi';

  @override
  String get saveGoal => 'Spremi cilj';

  @override
  String get searchSurahNumberArabic => 'Pretraži suru, broj, arapski...';

  @override
  String get searchSurah => 'Pretraži suru...';

  @override
  String get selectLanguage => 'Odaberi jezik';

  @override
  String get selectTheThemeYouLike => 'Odaberite temu koja vam se sviđa';

  @override
  String get selectYourBead => 'Odaberite zrno tesbiha';

  @override
  String get shop => 'Trgovina';

  @override
  String get shopCustomization => 'Trgovina i prilagodbe';

  @override
  String get sound => 'Zvuk';

  @override
  String get south => 'Jug';

  @override
  String get southeast => 'Jugoistok';

  @override
  String get southwest => 'Jugozapad';

  @override
  String get specialOccasionsAndMore => 'Posebne prigode i još mnogo toga';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Ocjenjivanje u trgovini bit će omogućeno kada produkcijska stranica bude spremna.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'ZALAZAK SUNCA';

  @override
  String get supportQuranProOnTheStore => 'Podržite Quran Pro u trgovini';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tesbih';

  @override
  String get tasbihSettings => 'Postavke tesbiha';

  @override
  String get tellUsWhatToImprove => 'Recite nam što poboljšati';

  @override
  String get termsOfUse => 'Uvjeti korištenja';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Hvala što koristite Quran Pro. Ocjenjivanje u trgovini bit će omogućeno kada produkcijska stranica bude spremna.';

  @override
  String get thereIsNoDeityExceptAllah => 'Nema boga osim Allaha';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Nema snage ni moći osim kod Allaha';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Ovo nam pomaže prilagoditi podsjetnike i pratiti vaš napredak.';

  @override
  String get tigerSEye => 'Tigrovo oko';

  @override
  String get today => 'Danas';

  @override
  String get total => 'Ukupno';

  @override
  String get totalHasanat => 'UKUPNO HASENATA';

  @override
  String get trackProgress => 'Prati napredak';

  @override
  String get trackYourReadingAndAchievements =>
      'Pratite svoje učenje i postignuća.';

  @override
  String get tryAgain => 'Pokušaj ponovno';

  @override
  String get undo => 'Poništi';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Otključajte sve teme i prilagodbe aplikacije';

  @override
  String get usageGuidelines => 'Smjernice za korištenje';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Koristite Quran Pro s poštovanjem za osobni ibadet, učenje i svakodnevne islamske navike.';

  @override
  String get viewAll => 'Prikaži sve';

  @override
  String get w => 'Z';

  @override
  String get welcome => 'Dobro došli';

  @override
  String get west => 'Zapad';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Sve je spremno!';

  @override
  String get yourProgress => 'Vaš napredak';

  @override
  String get continueLabel => 'Nastavi';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Indonezijski';

  @override
  String get turkish => 'Turski';

  @override
  String get vietnamese => 'Vijetnamski';

  @override
  String get turquoise => 'Tirkiz';

  @override
  String get wood => 'Drvo';

  @override
  String get left => 'preostalo';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Ostanite nadahnuti na početnom zaslonu.';

  @override
  String get settings => 'Postavke';

  @override
  String get rounds => 'Krugovi';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Podsjetnici za molitvu i alarm preko cijelog zaslona';

  @override
  String get holyMessage => 'Dnevni podsjetnik';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Sve postavke aplikacije na jednom mjestu';

  @override
  String get aboutQuranProDescription =>
      'Vrijeme molitve, kibla, čitanje Qurana i Tasbih u jednom dnevnom suputniku.';

  @override
  String get feedbackDescription =>
      'Pošaljite povratnu informaciju na support@quranpro.app. Vaši prijedlozi pomažu poboljšati Molitvu, Quran, Kiblu i Tasbih.';

  @override
  String get stopAudio => 'Zaustavi zvuk';

  @override
  String get previousAyah => 'Prethodni ajet';

  @override
  String get nextAyah => 'Sljedeći ajet';

  @override
  String get reminderRing => 'Zvuk uključen';

  @override
  String get reminderVibrate => 'Samo vibracija';

  @override
  String get reminderSilent => 'Isključeno';

  @override
  String get darkMode => 'Tamni način';

  @override
  String get unlimited => 'Neograničeno';

  @override
  String get skip => 'Preskoči';

  @override
  String get productUnavailableFriendly =>
      'Ova stavka trenutno nije dostupna. Pokušajte ponovno kasnije.';

  @override
  String get restorePurchases => 'Vrati kupnje';

  @override
  String get calibratingCompass =>
      'Kalibriranje… pomičite telefon u obliku osmice';

  @override
  String get estimatedLocation => 'Procijenjena lokacija';

  @override
  String get exploreMore => 'Istraži';

  @override
  String get dailyToolkit => 'Dnevni islamski alati';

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
  String get namesOfAllah => '99 Allahovih imena';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Traži imena ili značenja';

  @override
  String get noNamesFound => 'Nema pronađenih imena';

  @override
  String get islamicCalendar => 'Islamski kalendar';

  @override
  String get hijriCalendarSubtitle => 'Hidžretski datumi i islamski događaji';

  @override
  String get upcomingIslamicEvents => 'Nadolazeći događaji';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Za $count dana',
      one: 'Sutra',
      zero: 'Danas',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islamska Nova godina';

  @override
  String get eventAshura => 'Dan Ashure';

  @override
  String get eventMawlid => 'Mevlud';

  @override
  String get eventIsraMiraj => 'Isra i Miradž';

  @override
  String get eventMidShaban => 'Sredina Sha\'bana';

  @override
  String get eventRamadanStart => 'Početak Ramadana';

  @override
  String get eventLaylatAlQadr => 'Lejletul-kadr';

  @override
  String get eventEidAlFitr => 'Ramazanski bajram';

  @override
  String get eventArafah => 'Dan Arefata';

  @override
  String get eventEidAlAdha => 'Kurban-bajram';

  @override
  String get hijriDateNote =>
      'Hidžretski datumi su izračunati (Umm al-Qura) i mogu se razlikovati za jedan dan od lokalnog osmatranja mlađaka.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Najbolji među vama su oni koji imaju najljepši ahlak i narav. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ne gleda vaše oblike i imetak, nego gleda vaša srca i vaša djela. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Allahu su najdraža ona djela koja su najstalnija, makar bila i mala. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Blagost je znak vjere, a tko nije blag, nema vjere. (Muslim)';

  @override
  String get holyMessageText5 => 'Reci dobru riječ ili šuti. (Bukhari)';

  @override
  String get aboutTagline =>
      'Vaš dnevni suputnik za molitvu, Quran i spominjanje Allaha.';

  @override
  String get aboutFeaturesTitle => 'Što sadrži';

  @override
  String get aboutFeaturePrayerTitle => 'Vrijeme molitve i Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Točna vremena za vašu lokaciju, s Adhan alarmima preko cijelog zaslona.';

  @override
  String get aboutFeatureQiblaTitle => 'Smjer kible';

  @override
  String get aboutFeatureQiblaBody =>
      'Kompas koji pokazuje prema Kabi gdje god bili.';

  @override
  String get aboutFeatureQuranTitle => 'Čitaj Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Svih 114 sura, s oznakama za nastavak čitanja gdje ste stali.';

  @override
  String get aboutFeatureTasbihTitle => 'Digitalni Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Brojite svoj dhikr jednim dodirom.';

  @override
  String get aboutFeatureNamesTitle => '99 imena i islamski kalendar';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, hidžretski datumi i islamski praznici.';

  @override
  String get aboutFeatureReminderTitle => 'Dnevni podsjetnici i nizovi';

  @override
  String get aboutFeatureReminderBody =>
      'Svakodnevni hadis i nizovi koji vam pomažu ostati dosljedni.';

  @override
  String get prayerTracker => 'Praćenje molitve';

  @override
  String get prayerTrackerSubtitle => 'Označite molitve kada ih obavite';

  @override
  String prayedToday(int count) {
    return '$count/5 molitava danas';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Označi $prayer kao obavljenu';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer još nije počela';
  }

  @override
  String get tapTimelineToMark => 'Dodirnite vrijeme molitve da ga označite';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer označena kao obavljena (+10 hasanata)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Niz od $count dana',
      one: 'Niz od 1 dana',
      zero: 'Još nema niza',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Ispunjenost';

  @override
  String get totalPrayersLogged => 'Zabilježene molitve';

  @override
  String get todayPrayers => 'Danas';

  @override
  String get fullDayStreakHint =>
      'Niz broji dane u kojima je označeno svih pet molitava.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Posvetite se potpuno svom ibadetu, bez reklama na putu.';

  @override
  String get paywallChoosePlan => 'Odaberite svoj plan';

  @override
  String paywallContinue(String price) {
    return 'Nastavi · $price';
  }

  @override
  String get paywallOneTimeNote => 'Jednokratno plaćanje. Nije pretplata.';

  @override
  String get paywallBenefitNoAds => 'Bez reklama na svim zaslonima';

  @override
  String get paywallBenefitFocus => 'Čitajte Quran i molite bez prekida';

  @override
  String get paywallBenefitLifetime => 'Platite jednom, zadržite zauvijek';

  @override
  String get paywallBenefitSupport => 'Podržite buduća ažuriranja Quran Pro';

  @override
  String get paywallLifetime => 'Doživotno';

  @override
  String get periodModeTitle => 'Način menstruacije';

  @override
  String get periodModeOff =>
      'Pauzirajte praćenje u danima kada ne molite. Vaš niz ostaje sačuvan.';

  @override
  String periodModeOn(String date) {
    return 'Uključeno od $date. Ovi dani ne prekidaju vaš niz.';
  }

  @override
  String get periodExcusedDay => 'Opravdano';

  @override
  String get periodLongPressHint =>
      'Dugo pritisnite datum da ga označite kao opravdani dan.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Petak je: pripremite se za Jumu\'ah i učite suru Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Petkov podsjetnik';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah i sura Al-Kahf, petkom u 10:00';

  @override
  String get azkarMorning => 'Jutarnji Azkar';

  @override
  String get azkarEvening => 'Večernji Azkar';

  @override
  String get azkarMorningReminderBody =>
      'Započnite dan jutarnjim spominjanjem.';

  @override
  String get azkarEveningReminderBody => 'Vrijeme je za večernje spominjanje.';

  @override
  String get azkarReminderSetting => 'Podsjetnici za Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Jutro u 7:00 i večer u 17:00';

  @override
  String get islamicRemindersChannel => 'Islamski podsjetnici';

  @override
  String get addHomeWidget => 'Dodaj widget na početni zaslon';

  @override
  String get addHomeWidgetSubtitle =>
      'Sljedeća molitva i odbrojavanje na prvi pogled';

  @override
  String get addHomeWidgetUnsupported =>
      'Vaš launcher ne može dodavati widgete iz aplikacije. Dugo pritisnite početni zaslon, otvorite Widgete i odaberite Quran Pro.';

  @override
  String get countdownNotification => 'Odbrojavanje u obavijestima';

  @override
  String get countdownNotificationSubtitle =>
      'Zadržite sljedeću molitvu i preostalo vrijeme u traci obavijesti';

  @override
  String get azkarTitle => 'Dua i Azkar';

  @override
  String get azkarSubtitle => 'Dnevno spominjanje iz Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkara';
  }

  @override
  String azkarRepeat(int count) {
    return 'Ponovi $count×';
  }

  @override
  String get azkarTapToCount => 'Dodirnite karticu za brojanje';

  @override
  String get azkarDone => 'Gotovo';

  @override
  String get azkarAllDone => 'Sve je gotovo. Neka Allah primi od vas.';

  @override
  String get azkarReset => 'Počni ispočetka';

  @override
  String azkarSource(String source) {
    return 'Izvor: $source';
  }

  @override
  String get azkarCatMorning => 'Jutro';

  @override
  String get azkarCatEvening => 'Večer';

  @override
  String get azkarCatAfterPrayer => 'Nakon molitve';

  @override
  String get azkarCatSleep => 'Prije spavanja';

  @override
  String get azkarCatWaking => 'Pri buđenju';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Džamija';

  @override
  String get azkarCatHome => 'Izlazak iz kuće i ulazak u nju';

  @override
  String get azkarCatFood => 'Jelo';

  @override
  String get azkarCatTravel => 'Putovanje';

  @override
  String get azkarCatDistress => 'Tjeskoba i nevolja';

  @override
  String get azkarCatForgiveness => 'Traženje oprosta';

  @override
  String get azkarCatPraise => 'Veličanje Allaha';

  @override
  String get widgetPromptTitle => 'Vrijeme molitve na početnom zaslonu';

  @override
  String get widgetPromptBody =>
      'Vidite sljedeću molitvu i odbrojavanje uživo bez otvaranja aplikacije.';

  @override
  String get widgetPromptAdd => 'Dodaj widget';

  @override
  String get widgetPromptLater => 'Možda kasnije';

  @override
  String get khatmTitle => 'Planer Khatma';

  @override
  String get khatmSubtitle => 'Završite cijeli Quran prema rasporedu';

  @override
  String get khatmChoosePlan => 'Završi Quran za';

  @override
  String khatmDays(int days) {
    return '$days dana';
  }

  @override
  String get khatmStart => 'Započni plan';

  @override
  String get khatmToday => 'Današnje čitanje';

  @override
  String khatmPages(int from, int to) {
    return 'Stranice $from – $to';
  }

  @override
  String get khatmMarkDone => 'Pročitao/la sam današnji dio';

  @override
  String get khatmTodayDone => 'Današnji dio je gotov';

  @override
  String khatmProgress(int page) {
    return '$page / 604 stranice';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Preostalo dana: $days';
  }

  @override
  String get khatmCurrentPage => 'Pročitane stranice';

  @override
  String get khatmFinished => 'Završili ste Quran! Neka Allah primi.';

  @override
  String get khatmStartAgain => 'Započni novi Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Završeni khatmovi: $count';
  }

  @override
  String get khatmChangePlan => 'Promijeni plan';

  @override
  String get qadaTitle => 'Qada molitve';

  @override
  String get qadaSubtitle => 'Pratite propuštene molitve za naknadu';

  @override
  String qadaOwedTotal(int count) {
    return '$count molitava za naknadu';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count nadoknađeno';
  }

  @override
  String get qadaMakeUp => 'Nadoknađena jedna';

  @override
  String get qadaEstimate => 'Dodaj propuštene dane';

  @override
  String get qadaEstimateHint =>
      'Dodaje po jednu molitvu svake vrste za svaki dan';

  @override
  String get qadaDaysField => 'Dani';

  @override
  String get qadaAdd => 'Dodaj';

  @override
  String khatmPerDay(int pages) {
    return 'Oko $pages stranica dnevno';
  }

  @override
  String get zakatTitle => 'Kalkulator Zekata';

  @override
  String get zakatSubtitle => '2,5% ušteđevine iznad nisaba';

  @override
  String get zakatAssets => 'Što posjedujete';

  @override
  String get zakatCash => 'Gotovina i stanje na računima';

  @override
  String get zakatGoldGrams => 'Zlato (grami)';

  @override
  String get zakatSilverGrams => 'Srebro (grami)';

  @override
  String get zakatInvestments => 'Ulaganja i trgovačka roba';

  @override
  String get zakatReceivables => 'Novac koji vam se duguje';

  @override
  String get zakatDebts => 'Dugovi na naplatu';

  @override
  String get zakatPrices => 'Današnje cijene (po gramu)';

  @override
  String get zakatGoldPrice => 'Cijena zlata';

  @override
  String get zakatSilverPrice => 'Cijena srebra';

  @override
  String get zakatNisabBasis => 'Nisab prema';

  @override
  String get zakatGoldNisab => 'Zlato (85 g)';

  @override
  String get zakatSilverNisab => 'Srebro (595 g)';

  @override
  String get zakatNetWealth => 'Imetak podložan zekatu';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zekat za platiti';

  @override
  String get zakatBelowNisab => 'Ispod nisaba: zekat nije obavezan.';

  @override
  String get zakatNeedPrice =>
      'Unesite cijenu zlata ili srebra za izračun nisaba.';

  @override
  String get zakatDisclaimer =>
      'Zekat se plaća na imetak koji se posjeduje punu lunarnu godinu. Za posebne slučajeve pitajte učenjaka.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar i vaši postovi';

  @override
  String ramadanDaysUntil(int days) {
    return '$days dana do Ramadana';
  }

  @override
  String ramadanDayOf(int day) {
    return '$day. dan Ramadana';
  }

  @override
  String get ramadanSuhoorEnds => 'Kraj Suhoora';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Do Iftara';

  @override
  String get ramadanUntilSuhoor => 'Do kraja Suhoora';

  @override
  String get ramadanFastLog => 'Moji postovi';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total dana posta';
  }

  @override
  String get ramadanFastHint =>
      'Dodirnite dan da ga označite kao postom obavljen.';

  @override
  String get ramadanSuhoorReminder => 'Podsjetnik za Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minuta prije Fajra, tijekom Ramadana';

  @override
  String get ramadanSuhoorNotificationTitle => 'Vrijeme je za Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr je u $time. Jedite i pijte prije toga.';
  }

  @override
  String get ramadanNeedLocation =>
      'Vrijeme molitve potrebno je za Suhoor i Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua pri Iftaru';

  @override
  String get azkarCatIftar => 'Prekid posta';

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
  String get verseOfTheDay => 'Ajet dana';

  @override
  String get shortcutsNow => 'Za sada';

  @override
  String get shortcutKhatmToday => 'Današnje čitanje Qurana';

  @override
  String get shortcutStartKhatm => 'Planiraj khatm';

  @override
  String get hifzTitle => 'Pamćenje';

  @override
  String get hifzSubtitle => 'Ponavljajte ajete dok vam ne ostanu u sjećanju';

  @override
  String hifzRange(int from, int to) {
    return 'Ajeti $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Ponovi svaki ajet';

  @override
  String get hifzRounds => 'Ponovi cijeli raspon';

  @override
  String get hifzEndless => 'Dok ne zaustavim';

  @override
  String get hifzHideText => 'Sakrij arapski tekst';

  @override
  String get hifzHideTextHint => 'Dodirnite ajet za provjeru';

  @override
  String get hifzStart => 'Počni učiti napamet';

  @override
  String get hifzStop => 'Zaustavi';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ajet $ayah · $rep/$reps · krug $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Vodič za Wudu i Salah';

  @override
  String get guideSubtitle => 'Korak po korak';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Slijedi uobičajenu sunitsku praksu. Neki se detalji razlikuju među mezhebima; slijedite ono čemu ste učeni.';

  @override
  String guideStep(int n) {
    return 'Korak $n';
  }

  @override
  String get wudu1T => 'Nijet i Bismillah';

  @override
  String get wudu1B =>
      'U srcu odredite nijet da uzimate wudu, zatim recite Bismillah.';

  @override
  String get wudu2T => 'Operite ruke';

  @override
  String get wudu2B =>
      'Operite obje ruke do zapešća tri puta, i između prstiju.';

  @override
  String get wudu3T => 'Isperite usta';

  @override
  String get wudu3B =>
      'Uzmite vode u usta, protresite je i ispljunite, tri puta.';

  @override
  String get wudu4T => 'Isperite nos';

  @override
  String get wudu4B =>
      'Udahnite vodu u nos desnom rukom i ispuhnite je lijevom, tri puta.';

  @override
  String get wudu5T => 'Operite lice';

  @override
  String get wudu5B =>
      'Operite cijelo lice, od linije kose do brade i od uha do uha, tri puta.';

  @override
  String get wudu6T => 'Operite ruke do laktova';

  @override
  String get wudu6B =>
      'Operite desnu ruku od vrhova prstiju do lakta, uključujući lakat, tri puta, zatim lijevu.';

  @override
  String get wudu7T => 'Potrite glavu';

  @override
  String get wudu7B =>
      'Mokrim rukama potrite glavu od naprijed prema natrag i ponovno natrag, jednom.';

  @override
  String get wudu8T => 'Potrite uši';

  @override
  String get wudu8B =>
      'Unutrašnjost ušiju potrite kažiprstima, a stražnju stranu palčevima, jednom.';

  @override
  String get wudu9T => 'Operite noge';

  @override
  String get wudu9B =>
      'Operite desno stopalo do gležnja, uključujući gležanj, tri puta, i između prstiju, zatim lijevo.';

  @override
  String get wudu10T => 'Dua nakon wudua';

  @override
  String get wudu10B => 'Posvjedočite vjeru i molite Allaha da vas očisti.';

  @override
  String get salah1T => 'Okrenite se prema kibli';

  @override
  String get salah1B =>
      'Stanite okrenuti prema kibli s wuduom i u srcu odredite nijet za namaz.';

  @override
  String get salah2T => 'Početni tekbir';

  @override
  String get salah2B => 'Podignite ruke i recite Allahu Akbar da započnete.';

  @override
  String get salah3T => 'Stajanje i učenje';

  @override
  String get salah3B =>
      'Stavite desnu ruku preko lijeve. Učite suru Al-Fatihu, zatim drugu suru ili nekoliko ajeta.';

  @override
  String get salah4T => 'Naklon (rukoo)';

  @override
  String get salah4B =>
      'Recite Allahu Akbar i nakloni se uspravnih leđa i s rukama na koljenima.';

  @override
  String get salah5T => 'Podizanje iz rukooa';

  @override
  String get salah5B =>
      'Uspravite se izgovarajući prvu frazu, a drugu kad stojite uspravno.';

  @override
  String get salah6T => 'Sedžda (sujood)';

  @override
  String get salah6B =>
      'Recite Allahu Akbar i padnite na sedždu na čelo i nos, oba dlana, oba koljena i prste stopala.';

  @override
  String get salah7T => 'Sjedenje između sedždi';

  @override
  String get salah7B =>
      'Recite Allahu Akbar, kratko sjednite, zatim učinite drugu sedždu na isti način. Time je završen jedan rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Nakon svakog drugog rak\'aha sjednite i učite tashahhud.';

  @override
  String get salah9T => 'Salavat na Poslanika';

  @override
  String get salah9B =>
      'U posljednjem sjedenju, nakon tashahhuda, donesite salavat na Poslanika ﷺ.';

  @override
  String get salah10T => 'Završni salam';

  @override
  String get salah10B =>
      'Okrenite lice udesno, pa ulijevo, govoreći svaki put As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Obvezni rak\'ati: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer obavljen';
  }

  @override
  String get prayerDoneAccept => 'Neka Allah primi tvoj namaz';

  @override
  String prayerDoneToday(int count) {
    return 'Danas: $count/5 namaza';
  }

  @override
  String get prayerDoneAllFive => 'Svih pet namaza obavljeno danas!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanata';
  }

  @override
  String get prayerDoneContinue => 'Nastavi';

  @override
  String get prayerDoneDouble => 'x2 · Pogledaj oglas';

  @override
  String get prayerDoneDoubled => 'Udvostručeno!';

  @override
  String get alarmStop => 'STOP';

  @override
  String get alarmSwipeHint => 'Povuci gore ili dolje za zaustavljanje';

  @override
  String get alarmOpenApp => 'Otvori aplikaciju';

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
  String get splashAdsNotice => 'Ova radnja može sadržavati oglase';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Nakon $fajr i nakon $asr';
  }

  @override
  String get azkarDoneToday => 'Završeno danas';

  @override
  String get skinsTitle => 'Teme';

  @override
  String get skinsSettingsSubtitle => 'Teme aplikacije i tespih perle';

  @override
  String get skinsTabApp => 'Tema aplikacije';

  @override
  String get skinsTabBeads => 'Tespih perle';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Duboki smaragd s nježnim zlatom';

  @override
  String get skinDesert => 'Pustinjski sumrak';

  @override
  String get skinDesertDesc => 'Topli pijesak, jantarna svjetlost, dine';

  @override
  String get skinMedina => 'Medinska noć';

  @override
  String get skinMedinaDesc => 'Ponoćni indigo, polumjesec i zvijezde';

  @override
  String get skinAndalus => 'Andaluzijski rubin';

  @override
  String get skinAndalusDesc =>
      'Bordo i ružičasto zlato ispod potkovičastih lukova';

  @override
  String get skinIsfahan => 'Isfahanske pločice';

  @override
  String get skinIsfahanDesc => 'Tirkizne pločice s osmerokrakim zvijezdama';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'Ljubičasta noć s isprepletenim krugovima';

  @override
  String get skinOnyxGold => 'Oniks i zlato';

  @override
  String get skinOnyxGoldDesc =>
      'Crna kao ugljen, čista zlatna rešetka i okvir';

  @override
  String get skinRamadan => 'Ramazanska noć';

  @override
  String get skinRamadanDesc =>
      'Kraljevsko plava, zlatni fenjeri, kupole i polumjesec';

  @override
  String get beadWood => 'Agarovo drvo';

  @override
  String get beadJade => 'Zeleni žad';

  @override
  String get beadOnyx => 'Crni oniks';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Crveni karneol';

  @override
  String get beadPearl => 'Biser';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Tirkiz';

  @override
  String get beadTigersEye => 'Tigrovo oko';

  @override
  String get beadGolden => 'Zlatna filigranska';

  @override
  String get skinInUse => 'U upotrebi';

  @override
  String get skinApply => 'Primijeni';

  @override
  String get skinFree => 'Besplatno';

  @override
  String get skinLocked => 'Zaključano';

  @override
  String skinUnlockHasanat(String count) {
    return 'Dosegnite $count Hasanata';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Dosegnite $count zikra';
  }

  @override
  String get skinWatchAd => 'Pogledajte oglas: isprobajte 3 dana';

  @override
  String get skinPremiumOnly => 'Samo za Premium';

  @override
  String get skinGetPremium => 'Otključajte zauvijek uz Premium';

  @override
  String get skinAdNotReady =>
      'Oglas još nije spreman. Pokušajte ponovno za trenutak.';

  @override
  String skinUnlockedToast(String name) {
    return '$name otključano!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Vaši Hasanati: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Vaš zikr: $count';
  }

  @override
  String get skinChooseBeads => 'Odaberite perle';

  @override
  String skinTrialLeft(String time) {
    return 'Probno · preostalo $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name otključano na 3 dana';
  }

  @override
  String get skinRamadanFreeHint => 'Besplatno svakog Ramazana';

  @override
  String get skinsTabFrames => 'Okviri';

  @override
  String get frameHint => 'Okvir oko naslova sure. Sve besplatno.';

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
  String get frameNone => 'Bez okvira';

  @override
  String get frameCartouche => 'Kartuša';

  @override
  String get frameClassic => 'Klasično zlato';

  @override
  String get frameMihrab => 'Mihrabski luk';

  @override
  String get frameOttoman => 'Osmanski';

  @override
  String get frameStar => 'Zvjezdasti krajevi';

  @override
  String get frameVine => 'Vinova loza';

  @override
  String get frameBeads => 'Rub od bisera';

  @override
  String get frameRoyal => 'Kraljevska kruna';

  @override
  String get notificationPermissionNeeded =>
      'Dopustite obavijesti u Postavkama kako biste dobili ovaj podsjetnik.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nove teme i zrna: isprobajte sve besplatno 7 dana. Preostalo $time';
  }

  @override
  String get newBadge => 'NOVO';

  @override
  String get iapSuccessTitle => 'Kupnja dovršena';

  @override
  String iapSuccessBody(String product) {
    return '$product je sada vaš. Hvala što podržavate aplikaciju!';
  }

  @override
  String get iapRestoredTitle => 'Kupnja vraćena';

  @override
  String iapRestoredBody(String product) {
    return '$product je ponovno aktivan na ovom uređaju.';
  }

  @override
  String get iapFailedTitle => 'Kupnja nije uspjela';

  @override
  String get iapFailedBody =>
      'Nije vam ništa naplaćeno. Provjerite vezu i način plaćanja pa pokušajte ponovno.';

  @override
  String get iapUnlockSkins => 'Sve teme i perle tespiha otključane';

  @override
  String get iapChooseTheme => 'Odaberite temu';

  @override
  String get hifzGuide =>
      'Dodirnite ovdje za učenje napamet: ponavljajte ajete i sakrijte tekst da se provjerite';

  @override
  String get gotIt => 'Razumijem';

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
  String get alarmVibrateOnly => 'Samo vibracija za ovu molitvu';

  @override
  String get prayerAlertQuestion =>
      'Kako vas obavještavati o vremenima molitve?';

  @override
  String get prayerAlertAdhan => 'Ezan';

  @override
  String get prayerAlertChangeLater =>
      'To možete promijeniti za svaku molitvu na početnom zaslonu.';

  @override
  String get inviteFriends => 'Pozovi prijatelje';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Dobij $points bodova svaki dan kad pozoveš';
  }

  @override
  String get inviteSheetTitle => 'Pozovi prijatelje, osvoji bodove';

  @override
  String get inviteRewardYou => 'Ti, jednom dnevno';

  @override
  String get inviteRewardFriend => 'Tvoj prijatelj, kad instalira';

  @override
  String get inviteDoneToday => 'Primljeno danas, vrati se sutra';

  @override
  String get inviteSheetBody =>
      'Podijeli Quran Pro da tvoji prijatelji nikad ne propuste namaz. Bodovi otključavaju teme i zrna za tesbih.';

  @override
  String get inviteShareButton => 'Podijeli poveznicu pozivnice';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Esselamu alejkum! Koristim Quran Pro za vaktove uz ezan, kiblu i Kur\'an. Instaliraj ga preko moje poveznice i dobij $points besplatnih bodova: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Poklon dobrodošlice od prijatelja';

  @override
  String get pointsTaskInvite => 'Pozovi prijatelja';

  @override
  String get appNewsSetting => 'Novosti o aplikaciji';

  @override
  String get appNewsSettingSubtitle =>
      'Ažuriranja aplikacije i povremeni podsjetnici';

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
