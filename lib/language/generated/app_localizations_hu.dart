// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get week => 'Hét';

  @override
  String get month => 'Hónap';

  @override
  String get lifetime => 'Összes idő';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Tarts egy kis szünetet a munkádban, és szánj időt Allahra.';

  @override
  String get prayerAlarmDefaultName => 'Ima';

  @override
  String productUnavailable(Object id) {
    return 'A(z) $id termék nem vásárolható meg.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'A(z) $productId megvásárlása sikeres!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'A(z) $productId vásárlása visszaállítva!';
  }

  @override
  String daysCount(Object count) {
    return '$count nap';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'KÖVETKEZIK: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Távolság Mekkától: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Emlékeztess $minutes perc múlva';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Itt az idő a(z) $prayerName imára';
  }

  @override
  String roundValue(Object round) {
    return 'Kör: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language kiválasztva';
  }

  @override
  String juzNumber(Object juz) {
    return '$juz. dzsúz';
  }

  @override
  String pageNumber(Object page) {
    return '$page. oldal';
  }

  @override
  String hizbNumber(Object hizb) {
    return '$hizb. hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: $verse. vers';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ája';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah sz.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total Ayah';
  }

  @override
  String get selectSurah => 'Szúra kiválasztása';

  @override
  String get meccan => 'MEKKAI';

  @override
  String get medinan => 'MEDINAI';

  @override
  String levelNumber(Object level) {
    return '$level. SZINT';
  }

  @override
  String get surahAlBaqarah2238 => '(Al-Baqara szúra 2:238)';

  @override
  String get text1juz => '1 dzsúz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 oldal';

  @override
  String get text100dhikr => '100 dikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 oldal';

  @override
  String get text28cclearsky => '28°C - Tiszta égbolt';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 oldal';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Névjegy';

  @override
  String get aboutQuranPro => 'A Quran Pro névjegye';

  @override
  String get activity => 'Tevékenység';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'A hirdetés betöltődik. Kérjük, próbáld újra hamarosan.';

  @override
  String get addCustomDhikr => 'Egyéni dikr hozzáadása';

  @override
  String get addCustomDhikr2 => 'Egyéni dikr hozzáadása';

  @override
  String get addDhikr => 'Dikr hozzáadása';

  @override
  String get adjustPosition => 'POZÍCIÓ BEÁLLÍTÁSA';

  @override
  String get afternoon => 'DÉLUTÁN';

  @override
  String get alMasjidAlHaram => 'Al-Maszdzsid al-Harám';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'KIBLÁRA IGAZÍTVA';

  @override
  String get allPraiseIsDueToAllah => 'Minden dicséret Allahot illeti';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Minden prémium funkció kedvezményes áron';

  @override
  String get allInOneQuranApp => 'Mindent egyben Korán-alkalmazás';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah elegendő nekem; nincs más istenség Rajta kívül';

  @override
  String get allahIsTheGreatest => 'Allah a Legnagyobb';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Engedélyezd a helyhozzáférést, vagy koppints az Újra gombra a tartalék időrend használatához.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Engedélyezd az értesítéseket az imaidők és a napi emlékeztetők fogadásához.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Engedélyezd az alkalmazás háttérben futását';

  @override
  String get app => 'Alkalmazás';

  @override
  String get arabic => 'Arab';

  @override
  String get asr => 'Aszr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Átl.';

  @override
  String get ayah => 'Ája';

  @override
  String get batteryOptimization => 'Akkumulátoroptimalizálás';

  @override
  String get beautifulWidgets => 'Gyönyörű widgetek';

  @override
  String get bestValue => 'LEGJOBB AJÁNLAT';

  @override
  String get blackOnyx => 'Fekete ónix';

  @override
  String get bookmarks => 'Könyvjelzők';

  @override
  String get brightIvoryInterface => 'Világos elefántcsont felület';

  @override
  String get calculatingDistance => 'Távolság számítása...';

  @override
  String get calibrateYourDirection => 'Kalibráld az irányt';

  @override
  String get cancel => 'Mégse';

  @override
  String get change => 'Módosítás';

  @override
  String get changeTasbihMode => 'Módosítod a taszbih módot?';

  @override
  String get chooseDhikr => 'Válassz dikrt';

  @override
  String get chooseDisplayLanguage => 'Válaszd ki a megjelenítés nyelvét';

  @override
  String get chooseTheme => 'Válassz témát';

  @override
  String get chooseYourPreferredLanguage => 'Válaszd ki a kívánt nyelvet';

  @override
  String get clickOrSwipeToCount => 'Koppints vagy húzd a számláláshoz';

  @override
  String get close => 'Bezárás';

  @override
  String get closeCustomGoal => 'Egyéni cél bezárása';

  @override
  String get completeAtLeast33Dhikr => 'Végezz el legalább 33 dikrt';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Kapcsold össze a szíved a Szent Koránnal.';

  @override
  String get continueReading => 'Olvasás folytatása';

  @override
  String get countsPerRound => 'Számlálás körönként';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Állítsd össze gyűjteményed mesterien megmunkált spirituális drágakövekből.';

  @override
  String get current => 'JELENLEGI';

  @override
  String get current2 => 'Jelenlegi';

  @override
  String get currentLocationToMecca => 'Jelenlegi helyzet Mekkáig';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'A jelenlegi haladás nullázódik az új módhoz.';

  @override
  String get currentStreak => 'Jelenlegi sorozat';

  @override
  String get custom => 'Egyéni';

  @override
  String get customDhikr => 'Egyéni dikr';

  @override
  String get customGoal => 'Egyéni cél';

  @override
  String get customPrayerSounds => 'Egyéni imahangok';

  @override
  String get dailyGoal => 'Napi cél';

  @override
  String get dailyQuests => 'Napi küldetések';

  @override
  String get dailyQuranReminder => 'Napi Korán-emlékeztető';

  @override
  String get dailyReminders => 'Napi emlékeztetők';

  @override
  String get dailyTasbih => 'Napi taszbih';

  @override
  String get dark => 'Sötét';

  @override
  String get dawn => 'HAJNAL';

  @override
  String get debug => 'Hibakeresés';

  @override
  String get dhikr => 'Dikr';

  @override
  String get dhikrActivity => 'Dikr tevékenység';

  @override
  String get dhuAlHijjah => 'Dzul-hiddzsa';

  @override
  String get dhuAlQadah => 'Dzul-kada';

  @override
  String get dhuhr => 'Zuhr';

  @override
  String get direction => 'IRÁNY';

  @override
  String get disableBatteryOptimization =>
      'Akkumulátoroptimalizálás kikapcsolása';

  @override
  String get disableOptimization => 'OPTIMALIZÁLÁS KIKAPCSOLÁSA';

  @override
  String get distance => 'TÁVOLSÁG';

  @override
  String get e => 'K';

  @override
  String get eGHasbunallah => 'pl. HasbunAllah';

  @override
  String get east => 'Kelet';

  @override
  String get enableAutoStart => 'Automatikus indítás engedélyezése';

  @override
  String get enableNotifications => 'Értesítések engedélyezése';

  @override
  String get notificationsEnabled => 'Értesítések bekapcsolva';

  @override
  String get enableReminders => 'Emlékeztetők engedélyezése';

  @override
  String get english => 'Angol';

  @override
  String get enterYourName => 'Add meg a neved';

  @override
  String get equipped => 'HASZNÁLATBAN';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Minden, amire szükséged van a jobb Korán-élményhez.';

  @override
  String get fajr => 'Fadzsr';

  @override
  String get feedback => 'Visszajelzés';

  @override
  String get first => 'Első';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'A legpontosabb eredményért tartsd a telefont vízszintesen, mágneses tárgyaktól távol.';

  @override
  String get free => 'Ingyenes';

  @override
  String get fullBundle => 'Teljes csomag';

  @override
  String get getAnAdFreeExperienceForever => 'Örökre hirdetésmentes élmény';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Kapj emlékeztetőt az olvasásra, és maradj következetes.';

  @override
  String get getStarted => 'Kezdés';

  @override
  String get gloryAndPraiseBeToAllah => 'Dicsőség és dicséret Allahnak';

  @override
  String get gloryBeToAllah => 'Dicsőség Allahnak';

  @override
  String get gloryBeToAllahTheMagnificent => 'Dicsőség Allahnak, a Fenségesnek';

  @override
  String get goToHome => 'Ugrás a kezdőlapra';

  @override
  String get goldenEngraved => 'Aranyvésetes';

  @override
  String get greenJade => 'Zöld jáde';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnám';

  @override
  String get haptic => 'Rezgés';

  @override
  String get hasanatHub => 'Haszanát központ';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Kezdőlap';

  @override
  String get howYourDataIsHandled => 'Hogyan kezeljük az adataidat';

  @override
  String get iSeekForgivenessFromAllah => 'Allah bocsánatát kérem';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Allahnál keresek menedéket az átkozott Sátántól';

  @override
  String get immediateAlerts => 'Azonnali riasztások';

  @override
  String get inTheNameOfAllah => 'Allah nevében';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Bizony Allahé vagyunk, és Hozzá térünk vissza';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isá';

  @override
  String get jumadaAlAwwal => 'Dzsumáda al-avval';

  @override
  String get jumadaAlThani => 'Dzsumáda asz-szání';

  @override
  String get juz => 'DZSÚZ';

  @override
  String get juz2 => 'Dzsúz';

  @override
  String get keepAdhanAlarmsReliable =>
      'Tartsd megbízhatóan az ezánébresztőket';

  @override
  String get keepItUpYouReDoingGreat =>
      'Csak így tovább! Nagyszerűen csinálod.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Az ezán akkor is megbízhatóan szól, ha az alkalmazás be van zárva.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Nyelv';

  @override
  String get lapisLazuli => 'Lazurkő';

  @override
  String get last7Days => 'Utolsó 7 nap';

  @override
  String get later => 'KÉSŐBB';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Kezdjük el gyönyörű utazásodat a Koránnal.';

  @override
  String get letSPersonalizeYourExperience =>
      'Szabjuk személyre\naz élményedet';

  @override
  String get light => 'Világos';

  @override
  String get lightMode => 'Világos mód';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Hallgass meg vagy olvass el ma egy áját';

  @override
  String get locating => 'Helymeghatározás...';

  @override
  String get location => 'Hely';

  @override
  String get locationPermissionsAreDenied => 'A helyhozzáférés megtagadva';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'A helyhozzáférés véglegesen megtagadva.';

  @override
  String get locationServicesAreDisabled =>
      'A helyszolgáltatások ki vannak kapcsolva.';

  @override
  String get longestStreak => 'Leghosszabb sorozat';

  @override
  String get maghrib => 'Magrib';

  @override
  String get maybeLater => 'Talán később';

  @override
  String get meccaSaudiArabia => 'Mekka, Szaúd-Arábia';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Uram, bocsáss meg és irgalmazz';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Uram, rászorulok minden jóra, amit leküldesz';

  @override
  String get myLordIncreaseMeInKnowledge => 'Uram, gyarapítsd tudásomat';

  @override
  String get myLordMakeItEasyAndDoNot => 'Uram, könnyítsd meg, és ne nehezítsd';

  @override
  String get n => 'É';

  @override
  String get nameOptional => 'Név (nem kötelező)';

  @override
  String get next => 'Tovább';

  @override
  String get nextDhikr => 'Következő dikr';

  @override
  String get nextPrayer => 'KÖVETKEZŐ IMA';

  @override
  String get night => 'ÉJSZAKA';

  @override
  String get nightEmeraldInterface => 'Éjjeli smaragd felület';

  @override
  String get noBookmarksYet => 'Még nincs könyvjelző';

  @override
  String get noon => 'DÉL';

  @override
  String get north => 'Észak';

  @override
  String get northeast => 'Északkelet';

  @override
  String get northwest => 'Északnyugat';

  @override
  String get notificationsAlarm => 'Értesítések és ébresztő';

  @override
  String get notificationsForPrayerTimes => 'Értesítések az imaidőkről';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'Ó Allah, áldd meg Mohamedet';

  @override
  String get oEverLivingOSustainer => 'Ó Örökké Élő, ó Fenntartó';

  @override
  String get openAutoStart => 'AUTOMATIKUS INDÍTÁS MEGNYITÁSA';

  @override
  String get optimizeAdhanPerformance => 'Ezán teljesítményének optimalizálása';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Urunk, adj nekünk jót ezen a világon';

  @override
  String get page => 'OLDAL';

  @override
  String get pearl => 'Gyöngy';

  @override
  String get personalizeYourAdhanNotifications =>
      'Szabd személyre az ezánértesítéseidet';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Dicsőség Allahnak, a Világok Urának';

  @override
  String get prayerAlarms => 'Imaébresztők';

  @override
  String get prayerSchedule => 'Imarend';

  @override
  String get prayerTimeNotifications => 'Imaidő-értesítések';

  @override
  String get prayerTimesAreLoading => 'Az imaidők betöltődnek';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Imaidők, kibla, Korán-olvasás és taszbih egyetlen napi társban.';

  @override
  String get prayerQuranQibla => 'IMA • KORÁN • KIBLA';

  @override
  String get premiumThemes => 'Prémium témák';

  @override
  String get preparingYourSpiritualJourney =>
      'Spirituális utazásod előkészítése...';

  @override
  String get previousDhikr => 'Előző dikr';

  @override
  String get privacyChoices => 'Adatvédelmi beállítások';

  @override
  String get privacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get qibla => 'Kibla';

  @override
  String get qiblaFinder => 'Kiblakereső';

  @override
  String get qiblaMap => 'Qibla térkép';

  @override
  String get quran => 'Korán';

  @override
  String get quranPlayback => 'Korán lejátszása';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'A Quran Pro egyetlen egyszerű napi társba fogja az imaidőket, a kiblát, a Korán-olvasást és a taszbihot.';

  @override
  String get quranProPreferences => 'Quran Pro beállítások';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'A Quran Pro helyben, ezen az eszközön tárolja a bevezető és a haladási beállításokat. Az analitika a stabilitás és a minőség javítására szolgálhat.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'A Quran Pro helyben, ezen az eszközön tárolja a taszbih haladásodat. Az analitika az alkalmazás stabilitásának és a termék minőségének javítására szolgálhat.';

  @override
  String get quranRecitation => 'Korán-recitáció';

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
  String get rabiAlAwwal => 'Rabí al-avval';

  @override
  String get rabiAlThani => 'Rabí asz-szání';

  @override
  String get rateApp => 'Alkalmazás értékelése';

  @override
  String get rateQuranPro => 'Quran Pro értékelése';

  @override
  String get readListen => 'Olvasás és hallgatás';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Olvasd a Koránt gyönyörű recitációkkal.';

  @override
  String get recent => 'Legutóbbi';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo és Huawei készülékekhez ajánlott';

  @override
  String get redCarnelian => 'Vörös karneol';

  @override
  String get remindMeAt => 'Emlékeztess ekkor';

  @override
  String get removeAds => 'Hirdetések eltávolítása';

  @override
  String get requestingLocationPermission => 'Helyhozzáférés kérése...';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get retry => 'Újra';

  @override
  String get returnToCompass => 'Vissza az iránytűhöz';

  @override
  String get s => 'D';

  @override
  String get save => 'Mentés';

  @override
  String get saveGoal => 'Cél mentése';

  @override
  String get searchSurahNumberArabic => 'Keresés szúra, szám, arab szerint...';

  @override
  String get searchSurah => 'Szúra keresése...';

  @override
  String get selectLanguage => 'Nyelv kiválasztása';

  @override
  String get selectTheThemeYouLike => 'Válaszd ki a neked tetsző témát';

  @override
  String get selectYourBead => 'Válaszd ki a gyöngyöd';

  @override
  String get shop => 'Bolt';

  @override
  String get shopCustomization => 'Bolt és testreszabás';

  @override
  String get sound => 'Hang';

  @override
  String get south => 'Dél';

  @override
  String get southeast => 'Délkelet';

  @override
  String get southwest => 'Délnyugat';

  @override
  String get specialOccasionsAndMore => 'Különleges alkalmak és még sok más';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Az áruházi értékelés akkor lesz elérhető, amikor az éles megjelenés elkészül.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'NAPNYUGTA';

  @override
  String get supportQuranProOnTheStore => 'Támogasd a Quran Prót az áruházban';

  @override
  String get surah => 'Szúra';

  @override
  String get tasbih => 'Taszbih';

  @override
  String get tasbihSettings => 'Taszbih beállítások';

  @override
  String get tellUsWhatToImprove => 'Mondd el, min javítsunk';

  @override
  String get termsOfUse => 'Felhasználási feltételek';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Köszönjük, hogy a Quran Prót használod. Az áruházi értékelés akkor lesz elérhető, amikor az éles áruházi megjelenés elkészül.';

  @override
  String get thereIsNoDeityExceptAllah => 'Nincs más istenség, csak Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Nincs hatalom és erő, csak Allah által';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Ez segít személyre szabni az emlékeztetőket és követni a haladásodat.';

  @override
  String get tigerSEye => 'Tigrisszem';

  @override
  String get today => 'Ma';

  @override
  String get total => 'Összesen';

  @override
  String get totalHasanat => 'ÖSSZES HASZANÁT';

  @override
  String get trackProgress => 'Haladás követése';

  @override
  String get trackYourReadingAndAchievements =>
      'Kövesd az olvasásodat és az eredményeidet.';

  @override
  String get tryAgain => 'Próbáld újra';

  @override
  String get undo => 'Visszavonás';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Oldd fel az összes témát és testreszabást';

  @override
  String get usageGuidelines => 'Használati irányelvek';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Használd a Quran Prót tisztelettel a személyes istentisztelethez, a tanuláshoz és a napi iszlám rutinokhoz.';

  @override
  String get viewAll => 'Összes megtekintése';

  @override
  String get w => 'NY';

  @override
  String get welcome => 'Üdvözlünk';

  @override
  String get west => 'Nyugat';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Minden készen áll!';

  @override
  String get yourProgress => 'A haladásod';

  @override
  String get continueLabel => 'Folytatás';

  @override
  String get amethyst => 'Ametiszt';

  @override
  String get indonesian => 'Indonéz';

  @override
  String get turkish => 'Török';

  @override
  String get vietnamese => 'Vietnami';

  @override
  String get turquoise => 'Türkiz';

  @override
  String get wood => 'Fa';

  @override
  String get left => 'hátra';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Maradj inspirált a kezdőképernyőn.';

  @override
  String get settings => 'Beállítások';

  @override
  String get rounds => 'Körök';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Imaemlékeztetők és teljes képernyős riasztás';

  @override
  String get holyMessage => 'Napi emlékeztető';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Az alkalmazás összes beállítása egy helyen';

  @override
  String get aboutQuranProDescription =>
      'Imaidők, Qibla, Quran-olvasás és Tasbih egyetlen napi társban.';

  @override
  String get feedbackDescription =>
      'Küldj visszajelzést a support@quranpro.app címre. Javaslataid segítenek az Ima, a Quran, a Qibla és a Tasbih fejlesztésében.';

  @override
  String get stopAudio => 'Hang leállítása';

  @override
  String get previousAyah => 'Előző ayah';

  @override
  String get nextAyah => 'Következő ayah';

  @override
  String get reminderRing => 'Hang be';

  @override
  String get reminderVibrate => 'Csak rezgés';

  @override
  String get reminderSilent => 'Ki';

  @override
  String get darkMode => 'Sötét mód';

  @override
  String get unlimited => 'Korlátlan';

  @override
  String get skip => 'Kihagyás';

  @override
  String get productUnavailableFriendly =>
      'Ez a termék jelenleg nem elérhető. Kérjük, próbáld újra később.';

  @override
  String get restorePurchases => 'Vásárlások visszaállítása';

  @override
  String get calibratingCompass =>
      'Kalibrálás… mozgasd a telefont nyolcas alakban';

  @override
  String get estimatedLocation => 'Becsült helyzet';

  @override
  String get exploreMore => 'Felfedezés';

  @override
  String get dailyToolkit => 'Napi iszlám eszközök';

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
  String get namesOfAllah => 'Allah 99 neve';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Nevek vagy jelentések keresése';

  @override
  String get noNamesFound => 'Nem található név';

  @override
  String get islamicCalendar => 'Iszlám naptár';

  @override
  String get hijriCalendarSubtitle => 'Hidzsri dátumok és iszlám események';

  @override
  String get upcomingIslamicEvents => 'Közelgő események';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap múlva',
      one: 'Holnap',
      zero: 'Ma',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Iszlám újév';

  @override
  String get eventAshura => 'Asúrá napja';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra és Mi\'radzs';

  @override
  String get eventMidShaban => 'Sha\'ban közepe';

  @override
  String get eventRamadanStart => 'Ramadan kezdete';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Arafah napja';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'A hidzsri dátumok számítottak (Umm al-Qura), és egy nappal eltérhetnek a helyi holdlátástól.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Közületek a legjobbak azok, akiknek a legszebb a modora és a jelleme. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah nem a külsőtöket és a vagyonotokat nézi, hanem a szíveteket és a tetteiteket. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Allahnak a legkedvesebb cselekedetek a legrendszeresebbek, még ha kicsik is. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'A kedvesség a hit jele, és akiben nincs kedvesség, abban nincs hit. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Mondj jó szót, vagy maradj csendben. (Bukhari)';

  @override
  String get aboutTagline =>
      'Napi társad az imához, a Qurant és Allah megemlékezéséhez.';

  @override
  String get aboutFeaturesTitle => 'Mit tartalmaz';

  @override
  String get aboutFeaturePrayerTitle => 'Imaidők és Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Pontos idők a tartózkodási helyedhez, teljes képernyős Adhan riasztásokkal.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla irány';

  @override
  String get aboutFeatureQiblaBody =>
      'Iránytű, amely bárhol a Kába felé mutat.';

  @override
  String get aboutFeatureQuranTitle => 'Quran olvasása';

  @override
  String get aboutFeatureQuranBody =>
      'Mind a 114 szúra, könyvjelzőkkel, hogy ott folytasd, ahol abbahagytad.';

  @override
  String get aboutFeatureTasbihTitle => 'Digitális Tasbih';

  @override
  String get aboutFeatureTasbihBody =>
      'Számold a dhikrodat egyetlen érintéssel.';

  @override
  String get aboutFeatureNamesTitle => '99 név és iszlám naptár';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, hidzsri dátumok és iszlám ünnepek.';

  @override
  String get aboutFeatureReminderTitle => 'Napi emlékeztetők és sorozatok';

  @override
  String get aboutFeatureReminderBody =>
      'Naponta egy hadísz és sorozatok, amelyek segítenek kitartani.';

  @override
  String get prayerTracker => 'Imakövető';

  @override
  String get prayerTrackerSubtitle => 'Jelöld meg az imákat elvégzésük után';

  @override
  String prayedToday(int count) {
    return '$count/5 ima ma';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer megjelölése elvégzettként';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'A(z) $prayer ideje még nem kezdődött el';
  }

  @override
  String get tapTimelineToMark => 'Koppints egy imaidőre a megjelöléshez';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer elvégzettként megjelölve (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count napos sorozat',
      one: '1 napos sorozat',
      zero: 'Még nincs sorozat',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Teljesítés';

  @override
  String get totalPrayersLogged => 'Rögzített imák';

  @override
  String get todayPrayers => 'Ma';

  @override
  String get fullDayStreakHint =>
      'A sorozat azokat a napokat számolja, amikor mind az öt ima meg van jelölve.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Összpontosíts teljesen az istentiszteletedre, reklámok nélkül.';

  @override
  String get paywallChoosePlan => 'Válaszd ki a csomagod';

  @override
  String paywallContinue(String price) {
    return 'Tovább · $price';
  }

  @override
  String get paywallOneTimeNote => 'Egyszeri fizetés. Nem előfizetés.';

  @override
  String get paywallBenefitNoAds => 'Nincs reklám egyetlen képernyőn sem';

  @override
  String get paywallBenefitFocus =>
      'Olvasd a Qurant és imádkozz megszakítás nélkül';

  @override
  String get paywallBenefitLifetime => 'Egyszer fizetsz, örökre a tiéd';

  @override
  String get paywallBenefitSupport =>
      'Támogasd a Quran Pro jövőbeli frissítéseit';

  @override
  String get paywallLifetime => 'Örökre';

  @override
  String get periodModeTitle => 'Menstruációs mód';

  @override
  String get periodModeOff =>
      'Szüneteltesd a követést azokon a napokon, amikor nem imádkozol. A sorozatod megmarad.';

  @override
  String periodModeOn(String date) {
    return 'Bekapcsolva ettől: $date. Ezek a napok nem szakítják meg a sorozatot.';
  }

  @override
  String get periodExcusedDay => 'Mentesített';

  @override
  String get periodLongPressHint =>
      'Nyomd hosszan a dátumot, hogy mentesített napként jelöld meg.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Péntek van: készülj a Jumu\'ahra, és olvasd a Surah Al-Kahfot.';

  @override
  String get fridayReminderSetting => 'Pénteki emlékeztető';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah és Surah Al-Kahf, péntek 10:00';

  @override
  String get azkarMorning => 'Reggeli Azkar';

  @override
  String get azkarEvening => 'Esti Azkar';

  @override
  String get azkarMorningReminderBody =>
      'Kezdd a napot a reggeli megemlékezéssel.';

  @override
  String get azkarEveningReminderBody => 'Itt az idő az esti megemlékezésre.';

  @override
  String get azkarReminderSetting => 'Azkar emlékeztetők';

  @override
  String get azkarReminderSettingSubtitle => 'Reggel 7:00 és este 17:00';

  @override
  String get islamicRemindersChannel => 'Iszlám emlékeztetők';

  @override
  String get addHomeWidget => 'Kezdőképernyő-widget hozzáadása';

  @override
  String get addHomeWidgetSubtitle =>
      'A következő ima és a visszaszámlálás egy pillantásra';

  @override
  String get addHomeWidgetUnsupported =>
      'A launchered nem tud widgetet hozzáadni az alkalmazásból. Nyomd hosszan a kezdőképernyőt, nyisd meg a Widgeteket, és válaszd a Quran Pro-t.';

  @override
  String get countdownNotification => 'Visszaszámlálás az értesítésekben';

  @override
  String get countdownNotificationSubtitle =>
      'A következő ima és a hátralévő idő megjelenítése az értesítési sávban';

  @override
  String get azkarTitle => 'Dua és Azkar';

  @override
  String get azkarSubtitle => 'Napi megemlékezések a Hisn al-Muslimból';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Ismételd $count×';
  }

  @override
  String get azkarTapToCount => 'Érintsd meg a kártyát a számoláshoz';

  @override
  String get azkarDone => 'Kész';

  @override
  String get azkarAllDone => 'Minden kész. Fogadja el Allah tőled.';

  @override
  String get azkarReset => 'Újrakezdés';

  @override
  String azkarSource(String source) {
    return 'Forrás: $source';
  }

  @override
  String get azkarCatMorning => 'Reggel';

  @override
  String get azkarCatEvening => 'Este';

  @override
  String get azkarCatAfterPrayer => 'Ima után';

  @override
  String get azkarCatSleep => 'Alvás előtt';

  @override
  String get azkarCatWaking => 'Ébredéskor';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mecset';

  @override
  String get azkarCatHome => 'Otthonról távozás és belépés';

  @override
  String get azkarCatFood => 'Étkezés';

  @override
  String get azkarCatTravel => 'Utazás';

  @override
  String get azkarCatDistress => 'Szorongás és nyomorúság';

  @override
  String get azkarCatForgiveness => 'Bocsánatkérés';

  @override
  String get azkarCatPraise => 'Allah dicsőítése';

  @override
  String get widgetPromptTitle => 'Imaidők a kezdőképernyőn';

  @override
  String get widgetPromptBody =>
      'Láthatod a következő imát és az élő visszaszámlálást az alkalmazás megnyitása nélkül.';

  @override
  String get widgetPromptAdd => 'Widget hozzáadása';

  @override
  String get widgetPromptLater => 'Talán később';

  @override
  String get khatmTitle => 'Khatm tervező';

  @override
  String get khatmSubtitle => 'Fejezd be a teljes Qurant ütemezés szerint';

  @override
  String get khatmChoosePlan => 'A Quran befejezése';

  @override
  String khatmDays(int days) {
    return '$days nap';
  }

  @override
  String get khatmStart => 'Terv indítása';

  @override
  String get khatmToday => 'Mai olvasmány';

  @override
  String khatmPages(int from, int to) {
    return '$from–$to. oldal';
  }

  @override
  String get khatmMarkDone => 'Elolvastam a mai adagot';

  @override
  String get khatmTodayDone => 'A mai adag kész';

  @override
  String khatmProgress(int page) {
    return '$page / 604 oldal';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days nap van hátra';
  }

  @override
  String get khatmCurrentPage => 'Elolvasott oldalak';

  @override
  String get khatmFinished => 'Befejezted a Qurant! Fogadja el Allah.';

  @override
  String get khatmStartAgain => 'Új khatm indítása';

  @override
  String khatmCompleted(int count) {
    return 'Befejezett khatmok: $count';
  }

  @override
  String get khatmChangePlan => 'Terv módosítása';

  @override
  String get qadaTitle => 'Qada imák';

  @override
  String get qadaSubtitle => 'Kövesd a bepótolandó elmulasztott imákat';

  @override
  String qadaOwedTotal(int count) {
    return '$count ima pótlandó';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count bepótolva';
  }

  @override
  String get qadaMakeUp => 'Egyet bepótoltam';

  @override
  String get qadaEstimate => 'Elmulasztott napok hozzáadása';

  @override
  String get qadaEstimateHint => 'Naponta egy-egy imát ad hozzá';

  @override
  String get qadaDaysField => 'Napok';

  @override
  String get qadaAdd => 'Hozzáadás';

  @override
  String khatmPerDay(int pages) {
    return 'Naponta körülbelül $pages oldal';
  }

  @override
  String get zakatTitle => 'Zakat kalkulátor';

  @override
  String get zakatSubtitle => 'A nisab feletti megtakarítás 2,5%-a';

  @override
  String get zakatAssets => 'Amit birtokolsz';

  @override
  String get zakatCash => 'Készpénz és bankszámlaegyenleg';

  @override
  String get zakatGoldGrams => 'Arany (gramm)';

  @override
  String get zakatSilverGrams => 'Ezüst (gramm)';

  @override
  String get zakatInvestments => 'Befektetések és kereskedelmi áru';

  @override
  String get zakatReceivables => 'Neked járó pénz';

  @override
  String get zakatDebts => 'Esedékes tartozások';

  @override
  String get zakatPrices => 'Mai árak (grammonként)';

  @override
  String get zakatGoldPrice => 'Aranyár';

  @override
  String get zakatSilverPrice => 'Ezüstár';

  @override
  String get zakatNisabBasis => 'A nisab alapja';

  @override
  String get zakatGoldNisab => 'Arany (85 g)';

  @override
  String get zakatSilverNisab => 'Ezüst (595 g)';

  @override
  String get zakatNetWealth => 'Zakat köteles vagyon';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Fizetendő zakat';

  @override
  String get zakatBelowNisab => 'A nisab alatt: nem kell zakatot fizetni.';

  @override
  String get zakatNeedPrice =>
      'Add meg az arany vagy az ezüst árát a nisab kiszámításához.';

  @override
  String get zakatDisclaimer =>
      'A zakat a teljes holdéven át birtokolt vagyon után fizetendő. Különleges esetekben kérdezz egy tudóst.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar és a böjtjeid';

  @override
  String ramadanDaysUntil(int days) {
    return '$days nap a Ramadanig';
  }

  @override
  String ramadanDayOf(int day) {
    return 'A Ramadan $day. napja';
  }

  @override
  String get ramadanSuhoorEnds => 'A Suhoor vége';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Az Iftarig';

  @override
  String get ramadanUntilSuhoor => 'A Suhoor végéig';

  @override
  String get ramadanFastLog => 'Böjtjeim';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total nap böjtölve';
  }

  @override
  String get ramadanFastHint =>
      'Érints meg egy napot, hogy böjtölt napként jelöld.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor emlékeztető';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 perccel a Fajr előtt, a Ramadan alatt';

  @override
  String get ramadanSuhoorNotificationTitle => 'Itt a Suhoor ideje';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'A Fajr ideje: $time. Egyél és igyál előtte.';
  }

  @override
  String get ramadanNeedLocation =>
      'A Suhoorhoz és az Iftarhoz szükség van az imaidőkre.';

  @override
  String get ramadanDuaIftar => 'Dua az Iftarnál';

  @override
  String get azkarCatIftar => 'A böjt megtörése';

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
  String get verseOfTheDay => 'A nap ayah-ja';

  @override
  String get shortcutsNow => 'Egyelőre';

  @override
  String get shortcutKhatmToday => 'A mai Quran-olvasás';

  @override
  String get shortcutStartKhatm => 'Khatm tervezése';

  @override
  String get hifzTitle => 'Memorizálás';

  @override
  String get hifzSubtitle => 'Ismételd az ayah-kat, amíg meg nem maradnak';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Minden ayah ismétlése';

  @override
  String get hifzRounds => 'A teljes tartomány ismétlése';

  @override
  String get hifzEndless => 'Amíg le nem állítom';

  @override
  String get hifzHideText => 'Az arab szöveg elrejtése';

  @override
  String get hifzHideTextHint => 'Érints meg egy ayah-t az ellenőrzéshez';

  @override
  String get hifzStart => 'Memorizálás indítása';

  @override
  String get hifzStop => 'Leállítás';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return '$ayah. ayah · $rep/$reps · $round. kör';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu és Salah útmutató';

  @override
  String get guideSubtitle => 'Lépésről lépésre';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Az általános szunnita gyakorlatot követi. Egyes részletek iskolánként eltérnek; kövesd azt, amit tanítottak neked.';

  @override
  String guideStep(int n) {
    return '$n. lépés';
  }

  @override
  String get wudu1T => 'Szándék és Bismillah';

  @override
  String get wudu1B =>
      'Szívedben szánd el, hogy wudut végzel, majd mondd: Bismillah.';

  @override
  String get wudu2T => 'A kezek mosása';

  @override
  String get wudu2B =>
      'Mosd meg mindkét kezet a csuklóig háromszor, az ujjak között is.';

  @override
  String get wudu3T => 'A száj kiöblítése';

  @override
  String get wudu3B =>
      'Végy vizet a szádba, forgasd meg és köpd ki, háromszor.';

  @override
  String get wudu4T => 'Az orr kiöblítése';

  @override
  String get wudu4B =>
      'Szívd fel a vizet az orrodba a jobb kezeddel, és fújd ki a bal kezeddel, háromszor.';

  @override
  String get wudu5T => 'Az arc mosása';

  @override
  String get wudu5B =>
      'Mosd meg az egész arcot a hajvonaltól az államig és fültől fülig, háromszor.';

  @override
  String get wudu6T => 'A karok mosása';

  @override
  String get wudu6B =>
      'Mosd meg a jobb kart az ujjhegyektől a könyökig (azt is beleértve) háromszor, majd a balt.';

  @override
  String get wudu7T => 'A fej megtörlése';

  @override
  String get wudu7B =>
      'Nedves kézzel töröld meg a fejet elölről hátra, majd vissza, egyszer.';

  @override
  String get wudu8T => 'A fülek megtörlése';

  @override
  String get wudu8B =>
      'Töröld meg a fülek belsejét mutatóujjal, a hátsó részét hüvelykujjal, egyszer.';

  @override
  String get wudu9T => 'A lábak mosása';

  @override
  String get wudu9B =>
      'Mosd meg a jobb lábat a bokáig (azt is beleértve) háromszor, a lábujjak között is, majd a balt.';

  @override
  String get wudu10T => 'Dua a wudu után';

  @override
  String get wudu10B => 'Tégy tanúságot, és kérd Allahot, hogy tisztítson meg.';

  @override
  String get salah1T => 'Fordulj a Qibla felé';

  @override
  String get salah1B =>
      'Állj a Qibla felé wudu állapotban, és szívedben szánd el az imát.';

  @override
  String get salah2T => 'Nyitó takbir';

  @override
  String get salah2B =>
      'Emeld fel a kezed, és mondd: Allahu Akbar a kezdéshez.';

  @override
  String get salah3T => 'Állás és recitálás';

  @override
  String get salah3B =>
      'Tedd a jobb kezed a bal fölé. Recitáld a Surah Al-Fatihát, majd egy másik szúrát vagy néhány ayah-t.';

  @override
  String get salah4T => 'Meghajlás (rukoo)';

  @override
  String get salah4B =>
      'Mondd: Allahu Akbar, és hajolj meg egyenes háttal, kezeddel a térdeden.';

  @override
  String get salah5T => 'Felegyenesedés a rukoo-ból';

  @override
  String get salah5B =>
      'Egyenesedj fel, miközben az első mondatot mondod, majd a másodikat egyenesen állva.';

  @override
  String get salah6T => 'Leborulás (sujood)';

  @override
  String get salah6B =>
      'Mondd: Allahu Akbar, és boruljon le homlokkal és orral, mindkét tenyérrel, mindkét térddel és a lábujjakkal.';

  @override
  String get salah7T => 'Ülés a leborulások között';

  @override
  String get salah7B =>
      'Mondd: Allahu Akbar, ülj fel röviden, majd végezz egy második sujoodot ugyanígy. Ezzel egy rak\'ah befejeződött.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Minden második rak\'ah után ülj le, és recitáld a tashahhudot.';

  @override
  String get salah9T => 'Áldás a Prófétára';

  @override
  String get salah9B =>
      'Az utolsó ülésben, a tashahhud után, kérj áldást a Prófétára ﷺ.';

  @override
  String get salah10T => 'Záró salam';

  @override
  String get salah10B =>
      'Fordítsd arcod jobbra, majd balra, és mindkétszer mondd: As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Kötelező rak\'ah-k: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer elvégezve';
  }

  @override
  String get prayerDoneAccept => 'Fogadja el Allah az imádat';

  @override
  String prayerDoneToday(int count) {
    return 'Ma: $count/5 ima';
  }

  @override
  String get prayerDoneAllFive => 'Mind az öt ima elvégezve ma!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count haszanát';
  }

  @override
  String get prayerDoneContinue => 'Tovább';

  @override
  String get prayerDoneDouble => 'x2 · Hirdetés megtekintése';

  @override
  String get prayerDoneDoubled => 'Megduplázva!';

  @override
  String get alarmStop => 'LEÁLLÍT';

  @override
  String get alarmSwipeHint => 'Húzza felfelé vagy lefelé a leállításhoz';

  @override
  String get alarmOpenApp => 'Alkalmazás megnyitása';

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
  String get splashAdsNotice => 'Ez a művelet hirdetéseket tartalmazhat';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr és $asr után';
  }

  @override
  String get azkarDoneToday => 'Mára kész';

  @override
  String get skinsTitle => 'Témák';

  @override
  String get skinsSettingsSubtitle => 'Alkalmazástémák és teszbih gyöngyök';

  @override
  String get skinsTabApp => 'Alkalmazástéma';

  @override
  String get skinsTabBeads => 'Teszbih gyöngyök';

  @override
  String get skinEmerald => 'Smaragd';

  @override
  String get skinEmeraldDesc => 'Mély smaragd, lágy arannyal';

  @override
  String get skinDesert => 'Sivatagi alkony';

  @override
  String get skinDesertDesc => 'Meleg homok, borostyánfény, dűnék';

  @override
  String get skinMedina => 'Medinai éj';

  @override
  String get skinMedinaDesc => 'Éjféli indigó, félhold és csillagok';

  @override
  String get skinAndalus => 'Andalúz rubin';

  @override
  String get skinAndalusDesc => 'Bordó és rózsaarany patkóívek alatt';

  @override
  String get skinIsfahan => 'Iszfahani csempék';

  @override
  String get skinIsfahanDesc => 'Türkiz csempék nyolcágú csillagokkal';

  @override
  String get skinAmethyst => 'Ametiszt';

  @override
  String get skinAmethystDesc => 'Ibolyaszín éj egymásba fonódó körökkel';

  @override
  String get skinOnyxGold => 'Ónix és arany';

  @override
  String get skinOnyxGoldDesc => 'Koromfekete, tiszta arany rács és keret';

  @override
  String get skinRamadan => 'Ramadáni éj';

  @override
  String get skinRamadanDesc => 'Királykék, arany lámpások, kupolák és félhold';

  @override
  String get beadWood => 'Agarfa';

  @override
  String get beadJade => 'Zöld jade';

  @override
  String get beadOnyx => 'Fekete ónix';

  @override
  String get beadLapis => 'Lápisz lazúli';

  @override
  String get beadCarnelian => 'Vörös karneol';

  @override
  String get beadPearl => 'Gyöngy';

  @override
  String get beadAmethyst => 'Ametiszt';

  @override
  String get beadTurquoise => 'Türkiz';

  @override
  String get beadTigersEye => 'Tigrisszem';

  @override
  String get beadGolden => 'Arany filigrán';

  @override
  String get skinInUse => 'Használatban';

  @override
  String get skinApply => 'Alkalmaz';

  @override
  String get skinFree => 'Ingyenes';

  @override
  String get skinLocked => 'Zárolva';

  @override
  String skinUnlockHasanat(String count) {
    return 'Érj el $count Hasanatot';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Érj el $count zikrt';
  }

  @override
  String get skinWatchAd => 'Nézz meg egy hirdetést: próbáld ki 3 napra';

  @override
  String get skinPremiumOnly => 'Csak Premium';

  @override
  String get skinGetPremium => 'Oldd fel örökre a Premiummal';

  @override
  String get skinAdNotReady =>
      'A hirdetés még nem áll készen. Kérjük, próbáld újra egy pillanat múlva.';

  @override
  String skinUnlockedToast(String name) {
    return '$name feloldva!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'A Hasanatod: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'A zikred: $count';
  }

  @override
  String get skinChooseBeads => 'Gyöngyök kiválasztása';

  @override
  String skinTrialLeft(String time) {
    return 'Próba · $time van hátra';
  }

  @override
  String skinTrialToast(String name) {
    return '$name feloldva 3 napra';
  }

  @override
  String get skinRamadanFreeHint => 'Minden Ramadánkor ingyenes';

  @override
  String get skinsTabFrames => 'Keretek';

  @override
  String get frameHint => 'Keret a szúra címe körül. Mind ingyenes.';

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
  String get frameNone => 'Nincs keret';

  @override
  String get frameCartouche => 'Kartus';

  @override
  String get frameClassic => 'Klasszikus arany';

  @override
  String get frameMihrab => 'Mihráb ív';

  @override
  String get frameOttoman => 'Oszmán';

  @override
  String get frameStar => 'Csillagos végek';

  @override
  String get frameVine => 'Szőlőinda';

  @override
  String get frameBeads => 'Gyöngyszegély';

  @override
  String get frameRoyal => 'Királyi korona';

  @override
  String get notificationPermissionNeeded =>
      'Engedélyezd az értesítéseket a Beállításokban, hogy megkapd ezt az emlékeztetőt.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Új témák és gyöngyök: próbáld ki mindet ingyen 7 napig. Még $time';
  }

  @override
  String get newBadge => 'ÚJ';

  @override
  String get iapSuccessTitle => 'Vásárlás befejezve';

  @override
  String iapSuccessBody(String product) {
    return '$product mostantól a tiéd. Köszönjük, hogy támogatod az alkalmazást!';
  }

  @override
  String get iapRestoredTitle => 'Vásárlás visszaállítva';

  @override
  String iapRestoredBody(String product) {
    return '$product ismét aktív ezen az eszközön.';
  }

  @override
  String get iapFailedTitle => 'A vásárlás nem sikerült';

  @override
  String get iapFailedBody =>
      'Nem történt terhelés. Ellenőrizd a kapcsolatot és a fizetési módot, majd próbáld újra.';

  @override
  String get iapUnlockSkins => 'Minden téma és tasbih gyöngy feloldva';

  @override
  String get iapChooseTheme => 'Válassz témát';

  @override
  String get hifzGuide =>
      'Koppints ide a memorizáláshoz: ismételd az ájákat, és rejtsd el a szöveget, hogy próbára tedd magad';

  @override
  String get gotIt => 'Értem';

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
  String get alarmVibrateOnly => 'Csak rezgés ennél az imánál';

  @override
  String get prayerAlertQuestion => 'Hogyan figyelmeztessenek az imaidők?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Ezt minden imánál módosíthatod a kezdőképernyőn.';

  @override
  String get inviteFriends => 'Barátok meghívása';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Kapj $points pontot minden nap, amikor meghívsz valakit';
  }

  @override
  String get inviteSheetTitle => 'Hívd meg barátaidat, gyűjts pontokat';

  @override
  String get inviteRewardYou => 'Te, naponta egyszer';

  @override
  String get inviteRewardFriend => 'A barátod, telepítéskor';

  @override
  String get inviteDoneToday => 'Ma megkaptad, gyere vissza holnap';

  @override
  String get inviteSheetBody =>
      'Oszd meg a Quran Prót, hogy barátaid egy imát se mulasszanak el. A pontokkal témákat és taszbih-gyöngyöket oldhatsz fel.';

  @override
  String get inviteShareButton => 'Meghívó link megosztása';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! A Quran Prót használom az imaidőkhöz, ezánnal, kiblával és a Koránnal. Telepítsd a linkemmel, és kapj $points ingyenes pontot: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Üdvözlő ajándék a barátodtól';

  @override
  String get pointsTaskInvite => 'Hívj meg egy barátot';

  @override
  String get appNewsSetting => 'Alkalmazáshírek';

  @override
  String get appNewsSettingSubtitle =>
      'Frissítések és alkalmankénti emlékeztetők';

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
