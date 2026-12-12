// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get week => 'ವಾರ';

  @override
  String get month => 'ತಿಂಗಳು';

  @override
  String get lifetime => 'ಜೀವಿತಾವಧಿ';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'ನಿಮ್ಮ ಕೆಲಸದಿಂದ ಸ್ವಲ್ಪ ವಿರಾಮ ತೆಗೆದುಕೊಂಡು ಅಲ್ಲಾಹನಿಗಾಗಿ ಸಮಯ ಮೀಸಲಿಡಿ.';

  @override
  String get prayerAlarmDefaultName => 'ನಮಾಜ್';

  @override
  String productUnavailable(Object id) {
    return '$id ಉತ್ಪನ್ನ ಖರೀದಿಗೆ ಲಭ್ಯವಿಲ್ಲ.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId ಖರೀದಿ ಯಶಸ್ವಿಯಾಗಿದೆ!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId ಖರೀದಿ ಮರುಸ್ಥಾಪಿಸಲಾಗಿದೆ!';
  }

  @override
  String daysCount(Object count) {
    return '$count ದಿನಗಳು';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ಮುಂದಿನದು: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'ಮಕ್ಕಾಗೆ ಅಂತರ: $distance ಕಿ.ಮೀ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes ನಿಮಿಷಗಳ ನಂತರ ನೆನಪಿಸಿ';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName ನಮಾಜ್‌ನ ಸಮಯವಾಗಿದೆ';
  }

  @override
  String roundValue(Object round) {
    return 'ಸುತ್ತು: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language ಆಯ್ಕೆಯಾಗಿದೆ';
  }

  @override
  String juzNumber(Object juz) {
    return 'ಜುಜ್ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'ಪುಟ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ಹಿಜ್ಬ್ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ಆಯತ್ $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ಆಯತ್‌ಗಳು';
  }

  @override
  String ayahNo(Object ayah) {
    return 'ಆಯತ್ ಸಂಖ್ಯೆ: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total ಆಯತ್‌ಗಳಲ್ಲಿ $current';
  }

  @override
  String get selectSurah => 'ಸೂರಾ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get meccan => 'ಮಕ್ಕಾ';

  @override
  String get medinan => 'ಮದೀನಾ';

  @override
  String levelNumber(Object level) {
    return 'ಹಂತ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(ಸೂರಾ ಅಲ್-ಬಕರಾ 2:238)';

  @override
  String get text1juz => '1 ಜುಜ್';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 ಪುಟಗಳು';

  @override
  String get text100dhikr => '100 ಝಿಕ್ರ್';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 ಪುಟಗಳು';

  @override
  String get text28cclearsky => '28°C - ಶುಭ್ರ ಆಕಾಶ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 ಪುಟಗಳು';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'ಕುರಿತು';

  @override
  String get aboutQuranPro => 'ಕುರಾನ್ ಪ್ರೊ ಕುರಿತು';

  @override
  String get activity => 'ಚಟುವಟಿಕೆ';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'ಜಾಹೀರಾತು ಲೋಡ್ ಆಗುತ್ತಿದೆ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get addCustomDhikr => 'ಸ್ವಂತ ಝಿಕ್ರ್ ಸೇರಿಸಿ';

  @override
  String get addCustomDhikr2 => 'ಸ್ವಂತ ಝಿಕ್ರ್ ಸೇರಿಸಿ';

  @override
  String get addDhikr => 'ಝಿಕ್ರ್ ಸೇರಿಸಿ';

  @override
  String get adjustPosition => 'ಸ್ಥಾನ ಹೊಂದಿಸಿ';

  @override
  String get afternoon => 'ಅಪರಾಹ್ನ';

  @override
  String get alMasjidAlHaram => 'ಅಲ್-ಮಸ್ಜಿದುಲ್ ಹರಾಮ್';

  @override
  String get alhamdulillahiRabbilAlamin => 'ಅಲ್ಹಮ್ದುಲಿಲ್ಲಾಹಿ ರಬ್ಬಿಲ್ ಆಲಮೀನ್';

  @override
  String get alignedToQibla => 'ಕಿಬ್ಲಾಗೆ ಸರಿಯಾಗಿ ಹೊಂದಿದೆ';

  @override
  String get allPraiseIsDueToAllah => 'ಎಲ್ಲಾ ಸ್ತುತಿಯೂ ಅಲ್ಲಾಹನಿಗೆ';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'ಎಲ್ಲಾ ಪ್ರೀಮಿಯಂ ವೈಶಿಷ್ಟ್ಯಗಳು ರಿಯಾಯಿತಿ ಬೆಲೆಯಲ್ಲಿ';

  @override
  String get allInOneQuranApp => 'ಎಲ್ಲವೂ ಒಂದರಲ್ಲಿ ಕುರಾನ್ ಆ್ಯಪ್';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'ನನಗೆ ಅಲ್ಲಾಹನೇ ಸಾಕು; ಅವನ ಹೊರತು ಆರಾಧ್ಯನಿಲ್ಲ';

  @override
  String get allahIsTheGreatest => 'ಅಲ್ಲಾಹನೇ ಅತಿ ಶ್ರೇಷ್ಠ';

  @override
  String get allahuAkbar => 'ಅಲ್ಲಾಹು ಅಕ್ಬರ್';

  @override
  String get allahummaSalliAlaMuhammad => 'ಅಲ್ಲಾಹುಮ್ಮ ಸಲ್ಲಿ ಅಲಾ ಮುಹಮ್ಮದ್';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'ಸ್ಥಳ ಅನುಮತಿ ನೀಡಿ ಅಥವಾ ಪರ್ಯಾಯ ವೇಳಾಪಟ್ಟಿ ಬಳಸಲು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ ಒತ್ತಿ.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'ನಮಾಜ್ ಸಮಯ ಮತ್ತು ದೈನಂದಿನ ಜ್ಞಾಪನೆಗಳನ್ನು ಪಡೆಯಲು ಅಧಿಸೂಚನೆಗಳನ್ನು ಅನುಮತಿಸಿ.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'ಆ್ಯಪ್ ಹಿನ್ನೆಲೆಯಲ್ಲಿ ಚಲಿಸಲು ಅನುಮತಿಸಿ';

  @override
  String get app => 'ಆ್ಯಪ್';

  @override
  String get arabic => 'ಅರೇಬಿಕ್';

  @override
  String get asr => 'ಅಸರ್';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'ಅಊಝು ಬಿಲ್ಲಾಹಿ ಮಿನಶ್ಶೈತಾನಿರ್ ರಜೀಮ್';

  @override
  String get avg => 'ಸರಾಸರಿ';

  @override
  String get ayah => 'ಆಯತ್';

  @override
  String get batteryOptimization => 'ಬ್ಯಾಟರಿ ಆಪ್ಟಿಮೈಸೇಶನ್';

  @override
  String get beautifulWidgets => 'ಸುಂದರ ವಿಜೆಟ್‌ಗಳು';

  @override
  String get bestValue => 'ಅತ್ಯುತ್ತಮ ಮೌಲ್ಯ';

  @override
  String get blackOnyx => 'ಕಪ್ಪು ಓನಿಕ್ಸ್';

  @override
  String get bookmarks => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು';

  @override
  String get brightIvoryInterface => 'ಪ್ರಕಾಶಮಾನ ದಂತವರ್ಣ ಇಂಟರ್ಫೇಸ್';

  @override
  String get calculatingDistance => 'ಅಂತರ ಲೆಕ್ಕ ಹಾಕಲಾಗುತ್ತಿದೆ...';

  @override
  String get calibrateYourDirection => 'ನಿಮ್ಮ ದಿಕ್ಕನ್ನು ಹೊಂದಿಸಿ';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get change => 'ಬದಲಾಯಿಸಿ';

  @override
  String get changeTasbihMode => 'ತಸ್ಬೀಹ್ ಮೋಡ್ ಬದಲಾಯಿಸಬೇಕೇ?';

  @override
  String get chooseDhikr => 'ಝಿಕ್ರ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get chooseDisplayLanguage => 'ಪ್ರದರ್ಶನ ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get chooseTheme => 'ಥೀಮ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get chooseYourPreferredLanguage => 'ನಿಮ್ಮ ಇಷ್ಟದ ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get clickOrSwipeToCount => 'ಎಣಿಸಲು ಒತ್ತಿ ಅಥವಾ ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get closeCustomGoal => 'ಸ್ವಂತ ಗುರಿ ಮುಚ್ಚಿ';

  @override
  String get completeAtLeast33Dhikr => 'ಕನಿಷ್ಠ 33 ಝಿಕ್ರ್ ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'ನಿಮ್ಮ ಹೃದಯವನ್ನು ಪವಿತ್ರ ಕುರಾನ್‌ನೊಂದಿಗೆ ಬೆಸೆಯಿರಿ.';

  @override
  String get continueReading => 'ಓದುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get countsPerRound => 'ಪ್ರತಿ ಸುತ್ತಿನ ಎಣಿಕೆ';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'ನಿಪುಣವಾಗಿ ರಚಿಸಿದ ಆಧ್ಯಾತ್ಮಿಕ ರತ್ನಗಳಿಂದ ನಿಮ್ಮ ಸಂಗ್ರಹವನ್ನು ಸಜ್ಜುಗೊಳಿಸಿ.';

  @override
  String get current => 'ಪ್ರಸ್ತುತ';

  @override
  String get current2 => 'ಪ್ರಸ್ತುತ';

  @override
  String get currentLocationToMecca => 'ಪ್ರಸ್ತುತ ಸ್ಥಳದಿಂದ ಮಕ್ಕಾಗೆ';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'ಹೊಸ ಮೋಡ್‌ಗಾಗಿ ಪ್ರಸ್ತುತ ಪ್ರಗತಿ ಮರುಹೊಂದಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get currentStreak => 'ಪ್ರಸ್ತುತ ಸರಣಿ';

  @override
  String get custom => 'ಕಸ್ಟಮ್';

  @override
  String get customDhikr => 'ಸ್ವಂತ ಝಿಕ್ರ್';

  @override
  String get customGoal => 'ಸ್ವಂತ ಗುರಿ';

  @override
  String get customPrayerSounds => 'ಕಸ್ಟಮ್ ಅಜಾನ್ ಶಬ್ದಗಳು';

  @override
  String get dailyGoal => 'ದೈನಂದಿನ ಗುರಿ';

  @override
  String get dailyQuests => 'ದೈನಂದಿನ ಕಾರ್ಯಗಳು';

  @override
  String get dailyQuranReminder => 'ದೈನಂದಿನ ಕುರಾನ್ ಜ್ಞಾಪನೆ';

  @override
  String get dailyReminders => 'ದೈನಂದಿನ ಜ್ಞಾಪನೆಗಳು';

  @override
  String get dailyTasbih => 'ದೈನಂದಿನ ತಸ್ಬೀಹ್';

  @override
  String get dark => 'ಡಾರ್ಕ್';

  @override
  String get dawn => 'ಮುಂಜಾನೆ';

  @override
  String get debug => 'ಡೀಬಗ್';

  @override
  String get dhikr => 'ಝಿಕ್ರ್';

  @override
  String get dhikrActivity => 'ಝಿಕ್ರ್ ಚಟುವಟಿಕೆ';

  @override
  String get dhuAlHijjah => 'ಝುಲ್ ಹಿಜ್ಜಾ';

  @override
  String get dhuAlQadah => 'ಝುಲ್ ಕಅದಾ';

  @override
  String get dhuhr => 'ಝುಹರ್';

  @override
  String get direction => 'ದಿಕ್ಕು';

  @override
  String get disableBatteryOptimization =>
      'ಬ್ಯಾಟರಿ ಆಪ್ಟಿಮೈಸೇಶನ್ ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get disableOptimization => 'ಆಪ್ಟಿಮೈಸೇಶನ್ ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get distance => 'ಅಂತರ';

  @override
  String get e => 'ಪೂ';

  @override
  String get eGHasbunallah => 'ಉದಾ. ಹಸ್ಬುನಲ್ಲಾಹ್';

  @override
  String get east => 'ಪೂರ್ವ';

  @override
  String get enableAutoStart => 'ಸ್ವಯಂ-ಪ್ರಾರಂಭ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get enableNotifications => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get notificationsEnabled => 'ಅಧಿಸೂಚನೆಗಳು ಆನ್ ಆಗಿವೆ';

  @override
  String get enableReminders => 'ಜ್ಞಾಪನೆಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get english => 'ಇಂಗ್ಲಿಷ್';

  @override
  String get enterYourName => 'ನಿಮ್ಮ ಹೆಸರು ನಮೂದಿಸಿ';

  @override
  String get equipped => 'ಬಳಕೆಯಲ್ಲಿದೆ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'ಉತ್ತಮ ಕುರಾನ್ ಅನುಭವಕ್ಕೆ ಬೇಕಾದ ಎಲ್ಲವೂ.';

  @override
  String get fajr => 'ಫಜ್ರ್';

  @override
  String get feedback => 'ಪ್ರತಿಕ್ರಿಯೆ';

  @override
  String get first => 'ಮೊದಲು';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ಅತ್ಯಂತ ನಿಖರ ಫಲಿತಾಂಶಕ್ಕಾಗಿ ಫೋನ್ ಸಮತಟ್ಟಾಗಿ ಹಿಡಿಯಿರಿ ಮತ್ತು ಕಾಂತೀಯ ವಸ್ತುಗಳಿಂದ ದೂರವಿಡಿ.';

  @override
  String get free => 'ಉಚಿತ';

  @override
  String get fullBundle => 'ಪೂರ್ಣ ಬಂಡಲ್';

  @override
  String get getAnAdFreeExperienceForever =>
      'ಶಾಶ್ವತವಾಗಿ ಜಾಹೀರಾತು-ಮುಕ್ತ ಅನುಭವ ಪಡೆಯಿರಿ';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'ಓದಲು ಜ್ಞಾಪನೆ ಪಡೆದು ನಿರಂತರತೆ ಕಾಯ್ದುಕೊಳ್ಳಿ.';

  @override
  String get getStarted => 'ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get gloryAndPraiseBeToAllah => 'ಅಲ್ಲಾಹನಿಗೆ ಪಾವಿತ್ರ್ಯ ಮತ್ತು ಸ್ತುತಿ';

  @override
  String get gloryBeToAllah => 'ಅಲ್ಲಾಹನು ಪರಮ ಪವಿತ್ರ';

  @override
  String get gloryBeToAllahTheMagnificent => 'ಮಹಿಮಾನ್ವಿತ ಅಲ್ಲಾಹನು ಪರಮ ಪವಿತ್ರ';

  @override
  String get goToHome => 'ಮುಖಪುಟಕ್ಕೆ ಹೋಗಿ';

  @override
  String get goldenEngraved => 'ಚಿನ್ನದ ಕೆತ್ತನೆ';

  @override
  String get greenJade => 'ಹಸಿರು ಜೇಡ್';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ಹನೋಯ್, ವಿಯೆಟ್ನಾಂ';

  @override
  String get haptic => 'ಕಂಪನ';

  @override
  String get hasanatHub => 'ಹಸನಾತ್ ಕೇಂದ್ರ';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ಹಸ್ಬಿಯಲ್ಲಾಹು ಲಾ ಇಲಾಹ ಇಲ್ಲಾ ಹುವ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ಮುಖಪುಟ';

  @override
  String get howYourDataIsHandled => 'ನಿಮ್ಮ ಡೇಟಾ ಹೇಗೆ ನಿರ್ವಹಿಸಲಾಗುತ್ತದೆ';

  @override
  String get iSeekForgivenessFromAllah => 'ನಾನು ಅಲ್ಲಾಹನಲ್ಲಿ ಕ್ಷಮೆ ಯಾಚಿಸುತ್ತೇನೆ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ಶಪಿತ ಶೈತಾನನಿಂದ ನಾನು ಅಲ್ಲಾಹನಲ್ಲಿ ರಕ್ಷಣೆ ಬಯಸುತ್ತೇನೆ';

  @override
  String get immediateAlerts => 'ತಕ್ಷಣದ ಎಚ್ಚರಿಕೆಗಳು';

  @override
  String get inTheNameOfAllah => 'ಅಲ್ಲಾಹನ ಹೆಸರಿನಲ್ಲಿ';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ನಿಸ್ಸಂದೇಹವಾಗಿ ನಾವು ಅಲ್ಲಾಹನವರು, ಅವನೆಡೆಗೇ ನಾವು ಮರಳುವವರು';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'ಇನ್ನಾ ಲಿಲ್ಲಾಹಿ ವ ಇನ್ನಾ ಇಲೈಹಿ ರಾಜಿಊನ್';

  @override
  String get isha => 'ಇಶಾ';

  @override
  String get jumadaAlAwwal => 'ಜಮಾದುಲ್ ಅವ್ವಲ್';

  @override
  String get jumadaAlThani => 'ಜಮಾದುಲ್ ಆಖಿರ್';

  @override
  String get juz => 'ಜುಜ್';

  @override
  String get juz2 => 'ಜುಜ್';

  @override
  String get keepAdhanAlarmsReliable =>
      'ಅಜಾನ್ ಅಲಾರಂಗಳನ್ನು ವಿಶ್ವಾಸಾರ್ಹವಾಗಿ ಇರಿಸಿ';

  @override
  String get keepItUpYouReDoingGreat =>
      'ಹೀಗೇ ಮುಂದುವರಿಸಿ! ನೀವು ಚೆನ್ನಾಗಿ ಮಾಡುತ್ತಿದ್ದೀರಿ.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'ಆ್ಯಪ್ ಮುಚ್ಚಿದ್ದರೂ ಅಜಾನ್ ಸೂಚನೆಗಳು ವಿಶ್ವಾಸಾರ್ಹವಾಗಿರಲಿ.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'ಲಾ ಹೌಲ ವಲಾ ಕುವ್ವತ ಇಲ್ಲಾ ಬಿಲ್ಲಾಹ್';

  @override
  String get laIlahaIllallah => 'ಲಾ ಇಲಾಹ ಇಲ್ಲಲ್ಲಾಹ್';

  @override
  String get language => 'ಭಾಷೆ';

  @override
  String get lapisLazuli => 'ಲ್ಯಾಪಿಸ್ ಲಾಜುಲಿ';

  @override
  String get last7Days => 'ಕಳೆದ 7 ದಿನಗಳು';

  @override
  String get later => 'ನಂತರ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'ಕುರಾನ್‌ನೊಂದಿಗಿನ ನಿಮ್ಮ ಸುಂದರ ಪಯಣ ಆರಂಭಿಸೋಣ.';

  @override
  String get letSPersonalizeYourExperience =>
      'ನಿಮ್ಮ ಅನುಭವವನ್ನು\nವೈಯಕ್ತಿಕಗೊಳಿಸೋಣ';

  @override
  String get light => 'ಲೈಟ್';

  @override
  String get lightMode => 'ಲೈಟ್ ಮೋಡ್';

  @override
  String get listenToOrReadAnyAyahToday => 'ಇಂದು ಯಾವುದಾದರೂ ಆಯತ್ ಕೇಳಿ ಅಥವಾ ಓದಿ';

  @override
  String get locating => 'ಸ್ಥಳ ಪತ್ತೆ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get location => 'ಸ್ಥಳ';

  @override
  String get locationPermissionsAreDenied => 'ಸ್ಥಳ ಅನುಮತಿ ನಿರಾಕರಿಸಲಾಗಿದೆ';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'ಸ್ಥಳ ಅನುಮತಿ ಶಾಶ್ವತವಾಗಿ ನಿರಾಕರಿಸಲಾಗಿದೆ.';

  @override
  String get locationServicesAreDisabled => 'ಸ್ಥಳ ಸೇವೆಗಳು ನಿಷ್ಕ್ರಿಯವಾಗಿವೆ.';

  @override
  String get longestStreak => 'ಅತಿ ಉದ್ದದ ಸರಣಿ';

  @override
  String get maghrib => 'ಮಗ್ರಿಬ್';

  @override
  String get maybeLater => 'ಬಹುಶಃ ನಂತರ';

  @override
  String get meccaSaudiArabia => 'ಮಕ್ಕಾ, ಸೌದಿ ಅರೇಬಿಯಾ';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'ನನ್ನ ರಬ್ಬೇ, ಕ್ಷಮಿಸು ಮತ್ತು ಕರುಣೆ ತೋರು';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'ನನ್ನ ರಬ್ಬೇ, ನೀನು ಇಳಿಸುವ ಯಾವುದೇ ಒಳಿತಿಗೆ ನಾನು ಅಗತ್ಯವುಳ್ಳವನು';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'ನನ್ನ ರಬ್ಬೇ, ನನಗೆ ಜ್ಞಾನವನ್ನು ಹೆಚ್ಚಿಸು';

  @override
  String get myLordMakeItEasyAndDoNot => 'ನನ್ನ ರಬ್ಬೇ, ಸುಲಭಗೊಳಿಸು, ಕಷ್ಟಗೊಳಿಸಬೇಡ';

  @override
  String get n => 'ಉ';

  @override
  String get nameOptional => 'ಹೆಸರು (ಐಚ್ಛಿಕ)';

  @override
  String get next => 'ಮುಂದೆ';

  @override
  String get nextDhikr => 'ಮುಂದಿನ ಝಿಕ್ರ್';

  @override
  String get nextPrayer => 'ಮುಂದಿನ ನಮಾಜ್';

  @override
  String get night => 'ರಾತ್ರಿ';

  @override
  String get nightEmeraldInterface => 'ರಾತ್ರಿ ಪಚ್ಚೆ ಇಂಟರ್ಫೇಸ್';

  @override
  String get noBookmarksYet => 'ಇನ್ನೂ ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳಿಲ್ಲ';

  @override
  String get noon => 'ಮಧ್ಯಾಹ್ನ';

  @override
  String get north => 'ಉತ್ತರ';

  @override
  String get northeast => 'ಈಶಾನ್ಯ';

  @override
  String get northwest => 'ವಾಯವ್ಯ';

  @override
  String get notificationsAlarm => 'ಅಧಿಸೂಚನೆಗಳು ಮತ್ತು ಅಲಾರಂ';

  @override
  String get notificationsForPrayerTimes => 'ನಮಾಜ್ ಸಮಯಗಳ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'ಅಲ್ಲಾಹನೇ, ಮುಹಮ್ಮದರ ಮೇಲೆ ಆಶೀರ್ವಾದ ಸುರಿಸು';

  @override
  String get oEverLivingOSustainer => 'ಓ ಸದಾ ಜೀವಂತನೇ, ಓ ಸರ್ವಪೋಷಕನೇ';

  @override
  String get openAutoStart => 'ಸ್ವಯಂ-ಪ್ರಾರಂಭ ತೆರೆಯಿರಿ';

  @override
  String get optimizeAdhanPerformance => 'ಅಜಾನ್ ಕಾರ್ಯಕ್ಷಮತೆ ಸುಧಾರಿಸಿ';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'ನಮ್ಮ ರಬ್ಬೇ, ಈ ಲೋಕದಲ್ಲಿ ನಮಗೆ ಒಳಿತನ್ನು ದಯಪಾಲಿಸು';

  @override
  String get page => 'ಪುಟ';

  @override
  String get pearl => 'ಮುತ್ತು';

  @override
  String get personalizeYourAdhanNotifications =>
      'ನಿಮ್ಮ ಅಜಾನ್ ಅಧಿಸೂಚನೆಗಳನ್ನು ವೈಯಕ್ತಿಕಗೊಳಿಸಿ';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'ಸರ್ವಲೋಕಗಳ ಒಡೆಯನಾದ ಅಲ್ಲಾಹನಿಗೆ ಸ್ತುತಿ';

  @override
  String get prayerAlarms => 'ನಮಾಜ್ ಅಲಾರಂಗಳು';

  @override
  String get prayerSchedule => 'ನಮಾಜ್ ವೇಳಾಪಟ್ಟಿ';

  @override
  String get prayerTimeNotifications => 'ನಮಾಜ್ ಸಮಯ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get prayerTimesAreLoading => 'ನಮಾಜ್ ಸಮಯಗಳು ಲೋಡ್ ಆಗುತ್ತಿವೆ';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'ನಮಾಜ್ ಸಮಯ, ಕಿಬ್ಲಾ, ಕುರಾನ್ ಓದು ಮತ್ತು ತಸ್ಬೀಹ್ ಒಂದೇ ದೈನಂದಿನ ಸಂಗಾತಿಯಲ್ಲಿ.';

  @override
  String get prayerQuranQibla => 'ನಮಾಜ್ • ಕುರಾನ್ • ಕಿಬ್ಲಾ';

  @override
  String get premiumThemes => 'ಪ್ರೀಮಿಯಂ ಥೀಮ್‌ಗಳು';

  @override
  String get preparingYourSpiritualJourney =>
      'ನಿಮ್ಮ ಆಧ್ಯಾತ್ಮಿಕ ಪಯಣ ಸಿದ್ಧಪಡಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get previousDhikr => 'ಹಿಂದಿನ ಝಿಕ್ರ್';

  @override
  String get privacyChoices => 'ಗೌಪ್ಯತೆ ಆಯ್ಕೆಗಳು';

  @override
  String get privacyPolicy => 'ಗೌಪ್ಯತಾ ನೀತಿ';

  @override
  String get qibla => 'ಕಿಬ್ಲಾ';

  @override
  String get qiblaFinder => 'ಕಿಬ್ಲಾ ಶೋಧಕ';

  @override
  String get qiblaMap => 'ಕಿಬ್ಲಾ ನಕ್ಷೆ';

  @override
  String get quran => 'ಕುರಾನ್';

  @override
  String get quranPlayback => 'ಕುರಾನ್ ಪ್ಲೇಬ್ಯಾಕ್';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'ಕುರಾನ್ ಪ್ರೊ ನಮಾಜ್ ಸಮಯ, ಕಿಬ್ಲಾ, ಕುರಾನ್ ಓದು ಮತ್ತು ತಸ್ಬೀಹ್ ಅನ್ನು ಒಂದೇ ಸರಳ ದೈನಂದಿನ ಸಂಗಾತಿಯಲ್ಲಿ ತರುತ್ತದೆ.';

  @override
  String get quranProPreferences => 'ಕುರಾನ್ ಪ್ರೊ ಆದ್ಯತೆಗಳು';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'ಕುರಾನ್ ಪ್ರೊ ಆನ್‌ಬೋರ್ಡಿಂಗ್ ಮತ್ತು ಪ್ರಗತಿ ಆದ್ಯತೆಗಳನ್ನು ಈ ಸಾಧನದಲ್ಲೇ ಸಂಗ್ರಹಿಸುತ್ತದೆ. ಸ್ಥಿರತೆ ಮತ್ತು ಗುಣಮಟ್ಟ ಸುಧಾರಿಸಲು ಅನಾಲಿಟಿಕ್ಸ್ ಬಳಸಬಹುದು.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'ಕುರಾನ್ ಪ್ರೊ ನಿಮ್ಮ ತಸ್ಬೀಹ್ ಪ್ರಗತಿಯನ್ನು ಈ ಸಾಧನದಲ್ಲೇ ಸಂಗ್ರಹಿಸುತ್ತದೆ. ಆ್ಯಪ್ ಸ್ಥಿರತೆ ಮತ್ತು ಉತ್ಪನ್ನ ಗುಣಮಟ್ಟ ಸುಧಾರಿಸಲು ಅನಾಲಿಟಿಕ್ಸ್ ಬಳಸಬಹುದು.';

  @override
  String get quranRecitation => 'ಕುರಾನ್ ಪಾರಾಯಣ';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ರಬ್ಬನಾ ಆತಿನಾ ಫಿದ್ದುನ್ಯಾ ಹಸನಾ';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ರಬ್ಬಿ ಇನ್ನೀ ಲಿಮಾ ಅನ್ಝಲ್ತ ಇಲಯ್ಯ ಮಿನ್ ಖೈರಿನ್ ಫಕೀರ್';

  @override
  String get rabbiYassirWaLaTuassir => 'ರಬ್ಬಿ ಯಸ್ಸಿರ್ ವಲಾ ತುಅಸ್ಸಿರ್';

  @override
  String get rabbiZidniIlma => 'ರಬ್ಬಿ ಝಿದ್ನೀ ಇಲ್ಮಾ';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ರಬ್ಬಿಗ್ಫಿರ್ ವರ್ಹಮ್ ವ ಅನ್ತ ಖೈರುರ್ ರಾಹಿಮೀನ್';

  @override
  String get rabiAlAwwal => 'ರಬೀಉಲ್ ಅವ್ವಲ್';

  @override
  String get rabiAlThani => 'ರಬೀಉಲ್ ಆಖಿರ್';

  @override
  String get rateApp => 'ಆ್ಯಪ್‌ಗೆ ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String get rateQuranPro => 'ಕುರಾನ್ ಪ್ರೊಗೆ ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String get readListen => 'ಓದಿ ಮತ್ತು ಕೇಳಿ';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'ಸುಂದರ ಪಾರಾಯಣಗಳೊಂದಿಗೆ ಕುರಾನ್ ಓದಿ.';

  @override
  String get recent => 'ಇತ್ತೀಚಿನವು';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo ಮತ್ತು Huawei ಗೆ ಶಿಫಾರಸು ಮಾಡಲಾಗಿದೆ';

  @override
  String get redCarnelian => 'ಕೆಂಪು ಕಾರ್ನೀಲಿಯನ್';

  @override
  String get remindMeAt => 'ಈ ಸಮಯಕ್ಕೆ ನೆನಪಿಸಿ';

  @override
  String get removeAds => 'ಜಾಹೀರಾತು ತೆಗೆದುಹಾಕಿ';

  @override
  String get requestingLocationPermission => 'ಸ್ಥಳ ಅನುಮತಿ ಕೋರಲಾಗುತ್ತಿದೆ...';

  @override
  String get reset => 'ಮರುಹೊಂದಿಸಿ';

  @override
  String get retry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get returnToCompass => 'ದಿಕ್ಸೂಚಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get s => 'ದ';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get saveGoal => 'ಗುರಿ ಉಳಿಸಿ';

  @override
  String get searchSurahNumberArabic => 'ಸೂರಾ, ಸಂಖ್ಯೆ, ಅರೇಬಿಕ್ ಹುಡುಕಿ...';

  @override
  String get searchSurah => 'ಸೂರಾ ಹುಡುಕಿ...';

  @override
  String get selectLanguage => 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get selectTheThemeYouLike => 'ನಿಮಗಿಷ್ಟದ ಥೀಮ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get selectYourBead => 'ನಿಮ್ಮ ಮಣಿ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get shop => 'ಅಂಗಡಿ';

  @override
  String get shopCustomization => 'ಅಂಗಡಿ ಮತ್ತು ಕಸ್ಟಮೈಸೇಶನ್';

  @override
  String get sound => 'ಶಬ್ದ';

  @override
  String get south => 'ದಕ್ಷಿಣ';

  @override
  String get southeast => 'ಆಗ್ನೇಯ';

  @override
  String get southwest => 'ನೈಋತ್ಯ';

  @override
  String get specialOccasionsAndMore => 'ವಿಶೇಷ ಸಂದರ್ಭಗಳು ಮತ್ತು ಇನ್ನಷ್ಟು';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'ಪ್ರೊಡಕ್ಷನ್ ಲಿಸ್ಟಿಂಗ್ ಸಿದ್ಧವಾದಾಗ ಸ್ಟೋರ್ ರೇಟಿಂಗ್ ಸಂಪರ್ಕಿಸಲಾಗುವುದು.';

  @override
  String get subhanallahiWaBihamdihi => 'ಸುಬ್ಹಾನಲ್ಲಾಹಿ ವ ಬಿಹಮ್ದಿಹಿ';

  @override
  String get subhanallahilAzim => 'ಸುಬ್ಹಾನಲ್ಲಾಹಿಲ್ ಅಝೀಮ್';

  @override
  String get sunset => 'ಸೂರ್ಯಾಸ್ತ';

  @override
  String get supportQuranProOnTheStore =>
      'ಸ್ಟೋರ್‌ನಲ್ಲಿ ಕುರಾನ್ ಪ್ರೊಗೆ ಬೆಂಬಲ ನೀಡಿ';

  @override
  String get surah => 'ಸೂರಾ';

  @override
  String get tasbih => 'ತಸ್ಬೀಹ್';

  @override
  String get tasbihSettings => 'ತಸ್ಬೀಹ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get tellUsWhatToImprove => 'ಏನನ್ನು ಸುಧಾರಿಸಬೇಕೆಂದು ತಿಳಿಸಿ';

  @override
  String get termsOfUse => 'ಬಳಕೆಯ ನಿಯಮಗಳು';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'ಕುರಾನ್ ಪ್ರೊ ಬಳಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದಗಳು. ಪ್ರೊಡಕ್ಷನ್ ಸ್ಟೋರ್ ಲಿಸ್ಟಿಂಗ್ ಸಿದ್ಧವಾದಾಗ ಸ್ಟೋರ್ ರೇಟಿಂಗ್ ಸಂಪರ್ಕಿಸಲಾಗುವುದು.';

  @override
  String get thereIsNoDeityExceptAllah => 'ಅಲ್ಲಾಹನ ಹೊರತು ಆರಾಧ್ಯನಿಲ್ಲ';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'ಅಲ್ಲಾಹನಿಂದಲ್ಲದೆ ಯಾವುದೇ ಶಕ್ತಿಯೂ ಸಾಮರ್ಥ್ಯವೂ ಇಲ್ಲ';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ಜ್ಞಾಪನೆಗಳನ್ನು ಹೊಂದಿಸಲು ಮತ್ತು ನಿಮ್ಮ ಪ್ರಗತಿ ಗಮನಿಸಲು ಇದು ನಮಗೆ ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get tigerSEye => 'ಹುಲಿಗಣ್ಣು';

  @override
  String get today => 'ಇಂದು';

  @override
  String get total => 'ಒಟ್ಟು';

  @override
  String get totalHasanat => 'ಒಟ್ಟು ಹಸನಾತ್';

  @override
  String get trackProgress => 'ಪ್ರಗತಿ ಗಮನಿಸಿ';

  @override
  String get trackYourReadingAndAchievements =>
      'ನಿಮ್ಮ ಓದು ಮತ್ತು ಸಾಧನೆಗಳನ್ನು ಗಮನಿಸಿ.';

  @override
  String get tryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get undo => 'ಹಿಂತೆಗೆದುಕೊಳ್ಳಿ';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'ಎಲ್ಲಾ ಆ್ಯಪ್ ಥೀಮ್‌ಗಳು ಮತ್ತು ಕಸ್ಟಮೈಸೇಶನ್‌ಗಳನ್ನು ಅನ್‌ಲಾಕ್ ಮಾಡಿ';

  @override
  String get usageGuidelines => 'ಬಳಕೆಯ ಮಾರ್ಗಸೂಚಿಗಳು';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'ವೈಯಕ್ತಿಕ ಆರಾಧನೆ, ಕಲಿಕೆ ಮತ್ತು ದೈನಂದಿನ ಇಸ್ಲಾಮಿಕ್ ಆಚರಣೆಗಳಿಗಾಗಿ ಕುರಾನ್ ಪ್ರೊ ಅನ್ನು ಗೌರವಪೂರ್ವಕವಾಗಿ ಬಳಸಿ.';

  @override
  String get viewAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ';

  @override
  String get w => 'ಪ';

  @override
  String get welcome => 'ಸ್ವಾಗತ';

  @override
  String get west => 'ಪಶ್ಚಿಮ';

  @override
  String get yaHayyuYaQayyum => 'ಯಾ ಹಯ್ಯು ಯಾ ಕಯ್ಯೂಮ್';

  @override
  String get youReAllSet => 'ಎಲ್ಲವೂ ಸಿದ್ಧ!';

  @override
  String get yourProgress => 'ನಿಮ್ಮ ಪ್ರಗತಿ';

  @override
  String get continueLabel => 'ಮುಂದುವರಿಸಿ';

  @override
  String get amethyst => 'ಅಮೆಥಿಸ್ಟ್';

  @override
  String get indonesian => 'ಇಂಡೋನೇಷಿಯನ್';

  @override
  String get turkish => 'ಟರ್ಕಿಶ್';

  @override
  String get vietnamese => 'ವಿಯೆಟ್ನಾಮೀಸ್';

  @override
  String get turquoise => 'ಟರ್ಕ್ವಾಯ್ಸ್';

  @override
  String get wood => 'ಮರ';

  @override
  String get left => 'ಉಳಿದಿದೆ';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'ನಿಮ್ಮ ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಸ್ಫೂರ್ತಿ ಪಡೆಯಿರಿ.';

  @override
  String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get rounds => 'ಸುತ್ತುಗಳು';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'ನಮಾಜ್ ಜ್ಞಾಪನೆಗಳು ಮತ್ತು ಪೂರ್ಣ ಪರದೆ ಅಲಾರಂ';

  @override
  String get holyMessage => 'ದೈನಂದಿನ ಜ್ಞಾಪನೆ';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'ಎಲ್ಲಾ ಆ್ಯಪ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಒಂದೇ ಸ್ಥಳದಲ್ಲಿ';

  @override
  String get aboutQuranProDescription =>
      'ನಮಾಜ್ ಸಮಯ, ಕಿಬ್ಲಾ, Quran ಓದುವಿಕೆ ಮತ್ತು ತಸ್ಬೀಹ್ ಒಂದೇ ದೈನಂದಿನ ಸಂಗಾತಿಯಲ್ಲಿ.';

  @override
  String get feedbackDescription =>
      'support@quranpro.app ಗೆ ಅಭಿಪ್ರಾಯ ಕಳುಹಿಸಿ. ನಿಮ್ಮ ಸಲಹೆಗಳು ನಮಾಜ್, Quran, ಕಿಬ್ಲಾ ಮತ್ತು ತಸ್ಬೀಹ್ ಅನ್ನು ಸುಧಾರಿಸಲು ಸಹಾಯ ಮಾಡುತ್ತವೆ.';

  @override
  String get stopAudio => 'ಆಡಿಯೋ ನಿಲ್ಲಿಸಿ';

  @override
  String get previousAyah => 'ಹಿಂದಿನ ಆಯತ್';

  @override
  String get nextAyah => 'ಮುಂದಿನ ಆಯತ್';

  @override
  String get reminderRing => 'ಧ್ವನಿ ಆನ್';

  @override
  String get reminderVibrate => 'ಕಂಪನ ಮಾತ್ರ';

  @override
  String get reminderSilent => 'ಆಫ್';

  @override
  String get darkMode => 'ಡಾರ್ಕ್ ಮೋಡ್';

  @override
  String get unlimited => 'ಅನಿಯಮಿತ';

  @override
  String get skip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get productUnavailableFriendly =>
      'ಈ ಐಟಂ ಈಗ ಲಭ್ಯವಿಲ್ಲ. ದಯವಿಟ್ಟು ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get restorePurchases => 'ಖರೀದಿಗಳನ್ನು ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get calibratingCompass =>
      'ಕ್ಯಾಲಿಬ್ರೇಟ್ ಆಗುತ್ತಿದೆ… ನಿಮ್ಮ ಫೋನ್ ಅನ್ನು 8 ಆಕಾರದಲ್ಲಿ ಚಲಿಸಿ';

  @override
  String get estimatedLocation => 'ಅಂದಾಜು ಸ್ಥಳ';

  @override
  String get exploreMore => 'ಇನ್ನಷ್ಟು ನೋಡಿ';

  @override
  String get dailyToolkit => 'ದೈನಂದಿನ ಇಸ್ಲಾಮಿಕ್ ಉಪಕರಣಗಳು';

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
  String get namesOfAllah => 'ಅಲ್ಲಾಹನ 99 ನಾಮಗಳು';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'ಹೆಸರುಗಳು ಅಥವಾ ಅರ್ಥಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get noNamesFound => 'ಯಾವುದೇ ಹೆಸರುಗಳು ಸಿಗಲಿಲ್ಲ';

  @override
  String get islamicCalendar => 'ಇಸ್ಲಾಮಿಕ್ ಕ್ಯಾಲೆಂಡರ್';

  @override
  String get hijriCalendarSubtitle =>
      'Hijri ದಿನಾಂಕಗಳು ಮತ್ತು ಇಸ್ಲಾಮಿಕ್ ಕಾರ್ಯಕ್ರಮಗಳು';

  @override
  String get upcomingIslamicEvents => 'ಮುಂಬರುವ ಕಾರ್ಯಕ್ರಮಗಳು';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳಲ್ಲಿ',
      one: 'ನಾಳೆ',
      zero: 'ಇಂದು',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ಇಸ್ಲಾಮಿಕ್ ಹೊಸ ವರ್ಷ';

  @override
  String get eventAshura => 'ಆಶೂರಾ ದಿನ';

  @override
  String get eventMawlid => 'ಮೌಲಿದ್ ಅನ್-ನಬಿ';

  @override
  String get eventIsraMiraj => 'ಇಸ್ರಾ ಮತ್ತು ಮಿ\'ರಾಜ್';

  @override
  String get eventMidShaban => 'ಶಅಬಾನ್ ಮಧ್ಯ';

  @override
  String get eventRamadanStart => 'Ramadan ಆರಂಭ';

  @override
  String get eventLaylatAlQadr => 'ಲೈಲತುಲ್ ಕದ್ರ್';

  @override
  String get eventEidAlFitr => 'ಈದ್ ಅಲ್-ಫಿತ್ರ್';

  @override
  String get eventArafah => 'ಅರಫಾ ದಿನ';

  @override
  String get eventEidAlAdha => 'ಈದ್ ಅಲ್-ಅದ್ಹಾ';

  @override
  String get hijriDateNote =>
      'Hijri ದಿನಾಂಕಗಳನ್ನು (ಉಮ್ಮುಲ್ ಕುರಾ) ಲೆಕ್ಕಹಾಕಲಾಗಿದೆ ಮತ್ತು ನಿಮ್ಮ ಸ್ಥಳೀಯ ಚಂದ್ರದರ್ಶನಕ್ಕಿಂತ ಒಂದು ದಿನ ಭಿನ್ನವಾಗಿರಬಹುದು.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'ನಿಮ್ಮಲ್ಲಿ ಅತ್ಯುತ್ತಮರು ಉತ್ತಮ ನಡತೆ ಮತ್ತು ಗುಣವುಳ್ಳವರು. (ಸಹೀಹ್ ಬುಖಾರಿ)';

  @override
  String get holyMessageText2 =>
      'ಅಲ್ಲಾಹನು ನಿಮ್ಮ ರೂಪ ಮತ್ತು ಸಂಪತ್ತನ್ನು ನೋಡುವುದಿಲ್ಲ, ಆದರೆ ನಿಮ್ಮ ಹೃದಯ ಮತ್ತು ಕರ್ಮಗಳನ್ನು ನೋಡುತ್ತಾನೆ. (ಮುಸ್ಲಿಂ)';

  @override
  String get holyMessageText3 =>
      'ಅಲ್ಲಾಹನಿಗೆ ಅತ್ಯಂತ ಪ್ರಿಯವಾದ ಕರ್ಮಗಳು ಚಿಕ್ಕದಾದರೂ ನಿರಂತರವಾಗಿ ಮಾಡುವಂಥವು. (ಬುಖಾರಿ)';

  @override
  String get holyMessageText4 =>
      'ದಯೆ ಈಮಾನ್‌ನ ಗುರುತು, ದಯೆ ಇಲ್ಲದವನಿಗೆ ಈಮಾನ್ ಇಲ್ಲ. (ಮುಸ್ಲಿಂ)';

  @override
  String get holyMessageText5 => 'ಒಳ್ಳೆಯ ಮಾತನ್ನಾಡಿ ಅಥವಾ ಮೌನವಾಗಿರಿ. (ಬುಖಾರಿ)';

  @override
  String get aboutTagline =>
      'ನಮಾಜ್, Quran ಮತ್ತು ಅಲ್ಲಾಹನ ಸ್ಮರಣೆಗೆ ನಿಮ್ಮ ದೈನಂದಿನ ಸಂಗಾತಿ.';

  @override
  String get aboutFeaturesTitle => 'ಒಳಗೆ ಏನಿದೆ';

  @override
  String get aboutFeaturePrayerTitle => 'ನಮಾಜ್ ಸಮಯ ಮತ್ತು Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'ನಿಮ್ಮ ಸ್ಥಳಕ್ಕೆ ನಿಖರ ಸಮಯ, ಪೂರ್ಣ ಪರದೆ Adhan ಅಲಾರಂಗಳೊಂದಿಗೆ.';

  @override
  String get aboutFeatureQiblaTitle => 'ಕಿಬ್ಲಾ ದಿಕ್ಕು';

  @override
  String get aboutFeatureQiblaBody =>
      'ನೀವು ಎಲ್ಲಿದ್ದರೂ ಕಅಬಾದತ್ತ ತೋರಿಸುವ ದಿಕ್ಸೂಚಿ.';

  @override
  String get aboutFeatureQuranTitle => 'Quran ಓದಿ';

  @override
  String get aboutFeatureQuranBody =>
      'ಎಲ್ಲಾ 114 ಸೂರಾಗಳು, ನಿಲ್ಲಿಸಿದ ಜಾಗದಿಂದ ಮುಂದುವರಿಸಲು ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳೊಂದಿಗೆ.';

  @override
  String get aboutFeatureTasbihTitle => 'ಡಿಜಿಟಲ್ ತಸ್ಬೀಹ್';

  @override
  String get aboutFeatureTasbihBody => 'ಒಂದೇ ಟ್ಯಾಪ್‌ನಲ್ಲಿ ನಿಮ್ಮ dhikr ಎಣಿಸಿ.';

  @override
  String get aboutFeatureNamesTitle => '99 ನಾಮಗಳು ಮತ್ತು ಇಸ್ಲಾಮಿಕ್ ಕ್ಯಾಲೆಂಡರ್';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri ದಿನಾಂಕಗಳು ಮತ್ತು ಇಸ್ಲಾಮಿಕ್ ಹಬ್ಬಗಳು.';

  @override
  String get aboutFeatureReminderTitle => 'ದೈನಂದಿನ ಜ್ಞಾಪನೆಗಳು ಮತ್ತು ಸರಣಿಗಳು';

  @override
  String get aboutFeatureReminderBody =>
      'ಪ್ರತಿದಿನ ಒಂದು ಹದೀಸ್ ಮತ್ತು ನಿರಂತರತೆಗೆ ಸಹಾಯ ಮಾಡುವ ಸರಣಿಗಳು.';

  @override
  String get prayerTracker => 'ನಮಾಜ್ ಟ್ರ್ಯಾಕರ್';

  @override
  String get prayerTrackerSubtitle => 'ನಮಾಜ್ ಮಾಡಿದ ನಂತರ ಗುರುತಿಸಿ';

  @override
  String prayedToday(int count) {
    return 'ಇಂದು $count/5 ನಮಾಜ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer ಅನ್ನು ಮಾಡಿದ್ದೆಂದು ಗುರುತಿಸಿ';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer ಇನ್ನೂ ಪ್ರಾರಂಭವಾಗಿಲ್ಲ';
  }

  @override
  String get tapTimelineToMark => 'ಗುರುತಿಸಲು ನಮಾಜ್ ಸಮಯವನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer ಮಾಡಿದ್ದೆಂದು ಗುರುತಿಸಲಾಗಿದೆ (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳ ಸರಣಿ',
      one: '1 ದಿನದ ಸರಣಿ',
      zero: 'ಇನ್ನೂ ಸರಣಿ ಇಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'ಪೂರ್ಣಗೊಳಿಸುವಿಕೆ';

  @override
  String get totalPrayersLogged => 'ದಾಖಲಾದ ನಮಾಜ್‌ಗಳು';

  @override
  String get todayPrayers => 'ಇಂದು';

  @override
  String get fullDayStreakHint =>
      'ಎಲ್ಲಾ ಐದು ನಮಾಜ್‌ಗಳನ್ನು ಗುರುತಿಸಿದ ದಿನಗಳನ್ನು ಸರಣಿ ಎಣಿಸುತ್ತದೆ.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'ಜಾಹೀರಾತುಗಳಿಲ್ಲದೆ ನಿಮ್ಮ ಆರಾಧನೆಯ ಮೇಲೆ ಸಂಪೂರ್ಣ ಗಮನ ಹರಿಸಿ.';

  @override
  String get paywallChoosePlan => 'ನಿಮ್ಮ ಪ್ಲಾನ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String paywallContinue(String price) {
    return 'ಮುಂದುವರಿಸಿ · $price';
  }

  @override
  String get paywallOneTimeNote => 'ಒಮ್ಮೆ ಮಾತ್ರ ಪಾವತಿ. ಚಂದಾದಾರಿಕೆ ಅಲ್ಲ.';

  @override
  String get paywallBenefitNoAds => 'ಯಾವುದೇ ಪರದೆಯಲ್ಲಿ ಜಾಹೀರಾತುಗಳಿಲ್ಲ';

  @override
  String get paywallBenefitFocus => 'ಅಡಚಣೆಯಿಲ್ಲದೆ Quran ಓದಿ ಮತ್ತು ನಮಾಜ್ ಮಾಡಿ';

  @override
  String get paywallBenefitLifetime => 'ಒಮ್ಮೆ ಪಾವತಿಸಿ, ಶಾಶ್ವತವಾಗಿ ಇಟ್ಟುಕೊಳ್ಳಿ';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro ಭವಿಷ್ಯದ ಅಪ್‌ಡೇಟ್‌ಗಳಿಗೆ ಬೆಂಬಲ ನೀಡಿ';

  @override
  String get paywallLifetime => 'ಜೀವಮಾನ';

  @override
  String get periodModeTitle => 'ಮುಟ್ಟಿನ ಮೋಡ್';

  @override
  String get periodModeOff =>
      'ನಮಾಜ್ ಮಾಡದ ದಿನಗಳಲ್ಲಿ ಟ್ರ್ಯಾಕಿಂಗ್ ನಿಲ್ಲಿಸಿ. ನಿಮ್ಮ ಸರಣಿ ಉಳಿಯುತ್ತದೆ.';

  @override
  String periodModeOn(String date) {
    return '$date ರಿಂದ ಆನ್ ಆಗಿದೆ. ಈ ದಿನಗಳು ನಿಮ್ಮ ಸರಣಿಯನ್ನು ಮುರಿಯುವುದಿಲ್ಲ.';
  }

  @override
  String get periodExcusedDay => 'ವಿನಾಯಿತಿ';

  @override
  String get periodLongPressHint =>
      'ವಿನಾಯಿತಿ ದಿನವೆಂದು ಗುರುತಿಸಲು ದಿನಾಂಕವನ್ನು ಒತ್ತಿ ಹಿಡಿಯಿರಿ.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'ಇಂದು ಶುಕ್ರವಾರ: Jumu\'ah ಗೆ ಸಿದ್ಧರಾಗಿ ಮತ್ತು Surah Al-Kahf ಓದಿ.';

  @override
  String get fridayReminderSetting => 'ಶುಕ್ರವಾರ ಜ್ಞಾಪನೆ';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah ಮತ್ತು Surah Al-Kahf, ಶುಕ್ರವಾರ 10:00';

  @override
  String get azkarMorning => 'ಬೆಳಗಿನ Azkar';

  @override
  String get azkarEvening => 'ಸಂಜೆಯ Azkar';

  @override
  String get azkarMorningReminderBody =>
      'ಬೆಳಗಿನ ಸ್ಮರಣೆಯೊಂದಿಗೆ ನಿಮ್ಮ ದಿನ ಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get azkarEveningReminderBody => 'ಸಂಜೆಯ ಸ್ಮರಣೆಯ ಸಮಯ.';

  @override
  String get azkarReminderSetting => 'Azkar ಜ್ಞಾಪನೆಗಳು';

  @override
  String get azkarReminderSettingSubtitle => 'ಬೆಳಿಗ್ಗೆ 7:00 ಮತ್ತು ಸಂಜೆ 17:00';

  @override
  String get islamicRemindersChannel => 'ಇಸ್ಲಾಮಿಕ್ ಜ್ಞಾಪನೆಗಳು';

  @override
  String get addHomeWidget => 'ಹೋಮ್ ಸ್ಕ್ರೀನ್ ವಿಜೆಟ್ ಸೇರಿಸಿ';

  @override
  String get addHomeWidgetSubtitle =>
      'ಮುಂದಿನ ನಮಾಜ್ ಮತ್ತು ಕೌಂಟ್‌ಡೌನ್ ಒಂದು ನೋಟದಲ್ಲಿ';

  @override
  String get addHomeWidgetUnsupported =>
      'ನಿಮ್ಮ ಲಾಂಚರ್ ಆ್ಯಪ್‌ನಿಂದ ವಿಜೆಟ್‌ಗಳನ್ನು ಸೇರಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ಹೋಮ್ ಸ್ಕ್ರೀನ್ ಅನ್ನು ಒತ್ತಿ ಹಿಡಿದು, ವಿಜೆಟ್‌ಗಳನ್ನು ತೆರೆದು Quran Pro ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get countdownNotification => 'ಅಧಿಸೂಚನೆಗಳಲ್ಲಿ ಕೌಂಟ್‌ಡೌನ್';

  @override
  String get countdownNotificationSubtitle =>
      'ಮುಂದಿನ ನಮಾಜ್ ಮತ್ತು ಉಳಿದ ಸಮಯವನ್ನು ಅಧಿಸೂಚನೆ ಬಾರ್‌ನಲ್ಲಿ ಇರಿಸಿ';

  @override
  String get azkarTitle => 'Dua ಮತ್ತು Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim ನಿಂದ ದೈನಂದಿನ ಸ್ಮರಣೆ';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× ಪುನರಾವರ್ತಿಸಿ';
  }

  @override
  String get azkarTapToCount => 'ಎಣಿಸಲು ಕಾರ್ಡ್ ಅನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get azkarDone => 'ಮುಗಿದಿದೆ';

  @override
  String get azkarAllDone => 'ಎಲ್ಲವೂ ಮುಗಿದಿದೆ. ಅಲ್ಲಾಹನು ನಿಮ್ಮಿಂದ ಸ್ವೀಕರಿಸಲಿ.';

  @override
  String get azkarReset => 'ಮತ್ತೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String azkarSource(String source) {
    return 'ಮೂಲ: $source';
  }

  @override
  String get azkarCatMorning => 'ಬೆಳಿಗ್ಗೆ';

  @override
  String get azkarCatEvening => 'ಸಂಜೆ';

  @override
  String get azkarCatAfterPrayer => 'ನಮಾಜ್ ನಂತರ';

  @override
  String get azkarCatSleep => 'ನಿದ್ರೆಗೆ ಮುನ್ನ';

  @override
  String get azkarCatWaking => 'ಎಚ್ಚರವಾದಾಗ';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'ಮಸೀದಿ';

  @override
  String get azkarCatHome => 'ಮನೆಯಿಂದ ಹೊರಡುವಾಗ ಮತ್ತು ಪ್ರವೇಶಿಸುವಾಗ';

  @override
  String get azkarCatFood => 'ಊಟ';

  @override
  String get azkarCatTravel => 'ಪ್ರಯಾಣ';

  @override
  String get azkarCatDistress => 'ಆತಂಕ ಮತ್ತು ಸಂಕಟ';

  @override
  String get azkarCatForgiveness => 'ಕ್ಷಮೆ ಯಾಚನೆ';

  @override
  String get azkarCatPraise => 'ಅಲ್ಲಾಹನ ಸ್ತುತಿ';

  @override
  String get widgetPromptTitle => 'ಹೋಮ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ನಮಾಜ್ ಸಮಯ';

  @override
  String get widgetPromptBody =>
      'ಆ್ಯಪ್ ತೆರೆಯದೆ ಮುಂದಿನ ನಮಾಜ್ ಮತ್ತು ಲೈವ್ ಕೌಂಟ್‌ಡೌನ್ ನೋಡಿ.';

  @override
  String get widgetPromptAdd => 'ವಿಜೆಟ್ ಸೇರಿಸಿ';

  @override
  String get widgetPromptLater => 'ನಂತರ';

  @override
  String get khatmTitle => 'Khatm ಯೋಜಕ';

  @override
  String get khatmSubtitle => 'ವೇಳಾಪಟ್ಟಿಯಂತೆ ಇಡೀ Quran ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get khatmChoosePlan => 'Quran ಪೂರ್ಣಗೊಳಿಸುವ ಅವಧಿ';

  @override
  String khatmDays(int days) {
    return '$days ದಿನಗಳು';
  }

  @override
  String get khatmStart => 'ಯೋಜನೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get khatmToday => 'ಇಂದಿನ ಓದು';

  @override
  String khatmPages(int from, int to) {
    return 'ಪುಟಗಳು $from – $to';
  }

  @override
  String get khatmMarkDone => 'ನಾನು ಇಂದಿನ ಭಾಗ ಓದಿದ್ದೇನೆ';

  @override
  String get khatmTodayDone => 'ಇಂದಿನ ಭಾಗ ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ಪುಟಗಳು';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days ದಿನಗಳು ಉಳಿದಿವೆ';
  }

  @override
  String get khatmCurrentPage => 'ಓದಿದ ಪುಟಗಳು';

  @override
  String get khatmFinished =>
      'ನೀವು Quran ಪೂರ್ಣಗೊಳಿಸಿದ್ದೀರಿ! ಅಲ್ಲಾಹನು ಸ್ವೀಕರಿಸಲಿ.';

  @override
  String get khatmStartAgain => 'ಹೊಸ khatm ಪ್ರಾರಂಭಿಸಿ';

  @override
  String khatmCompleted(int count) {
    return 'ಪೂರ್ಣಗೊಂಡ khatm: $count';
  }

  @override
  String get khatmChangePlan => 'ಯೋಜನೆ ಬದಲಾಯಿಸಿ';

  @override
  String get qadaTitle => 'Qada ನಮಾಜ್‌ಗಳು';

  @override
  String get qadaSubtitle => 'ತಪ್ಪಿದ ನಮಾಜ್‌ಗಳನ್ನು ತೀರಿಸಲು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';

  @override
  String qadaOwedTotal(int count) {
    return 'ತೀರಿಸಬೇಕಾದ $count ನಮಾಜ್‌ಗಳು';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count ತೀರಿಸಲಾಗಿದೆ';
  }

  @override
  String get qadaMakeUp => 'ಒಂದನ್ನು ತೀರಿಸಿದೆ';

  @override
  String get qadaEstimate => 'ತಪ್ಪಿದ ದಿನಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get qadaEstimateHint => 'ದಿನಕ್ಕೆ ಪ್ರತಿ ನಮಾಜ್‌ನ ಒಂದನ್ನು ಸೇರಿಸುತ್ತದೆ';

  @override
  String get qadaDaysField => 'ದಿನಗಳು';

  @override
  String get qadaAdd => 'ಸೇರಿಸಿ';

  @override
  String khatmPerDay(int pages) {
    return 'ದಿನಕ್ಕೆ ಸುಮಾರು $pages ಪುಟಗಳು';
  }

  @override
  String get zakatTitle => 'Zakat ಕ್ಯಾಲ್ಕುಲೇಟರ್';

  @override
  String get zakatSubtitle => 'nisab ಮೀರಿದ ಉಳಿತಾಯದ 2.5%';

  @override
  String get zakatAssets => 'ನಿಮ್ಮ ಬಳಿ ಇರುವುದು';

  @override
  String get zakatCash => 'ನಗದು ಮತ್ತು ಬ್ಯಾಂಕ್ ಬ್ಯಾಲೆನ್ಸ್';

  @override
  String get zakatGoldGrams => 'ಚಿನ್ನ (ಗ್ರಾಂ)';

  @override
  String get zakatSilverGrams => 'ಬೆಳ್ಳಿ (ಗ್ರಾಂ)';

  @override
  String get zakatInvestments => 'ಹೂಡಿಕೆಗಳು ಮತ್ತು ವ್ಯಾಪಾರ ಸರಕುಗಳು';

  @override
  String get zakatReceivables => 'ನಿಮಗೆ ಬರಬೇಕಾದ ಹಣ';

  @override
  String get zakatDebts => 'ಈಗ ಪಾವತಿಸಬೇಕಾದ ಸಾಲಗಳು';

  @override
  String get zakatPrices => 'ಇಂದಿನ ಬೆಲೆಗಳು (ಪ್ರತಿ ಗ್ರಾಂಗೆ)';

  @override
  String get zakatGoldPrice => 'ಚಿನ್ನದ ಬೆಲೆ';

  @override
  String get zakatSilverPrice => 'ಬೆಳ್ಳಿಯ ಬೆಲೆ';

  @override
  String get zakatNisabBasis => 'Nisab ಆಧಾರ';

  @override
  String get zakatGoldNisab => 'ಚಿನ್ನ (85 ಗ್ರಾಂ)';

  @override
  String get zakatSilverNisab => 'ಬೆಳ್ಳಿ (595 ಗ್ರಾಂ)';

  @override
  String get zakatNetWealth => 'Zakat ಯೋಗ್ಯ ಸಂಪತ್ತು';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'ಪಾವತಿಸಬೇಕಾದ Zakat';

  @override
  String get zakatBelowNisab => 'nisab ಗಿಂತ ಕಡಿಮೆ: zakat ಕಡ್ಡಾಯವಿಲ್ಲ.';

  @override
  String get zakatNeedPrice =>
      'nisab ಲೆಕ್ಕಹಾಕಲು ಚಿನ್ನ ಅಥವಾ ಬೆಳ್ಳಿಯ ಬೆಲೆ ನಮೂದಿಸಿ.';

  @override
  String get zakatDisclaimer =>
      'ಪೂರ್ಣ ಚಾಂದ್ರ ವರ್ಷ ಇಟ್ಟುಕೊಂಡ ಸಂಪತ್ತಿನ ಮೇಲೆ Zakat ಕಡ್ಡಾಯ. ವಿಶೇಷ ಸಂದರ್ಭಗಳಲ್ಲಿ ವಿದ್ವಾಂಸರನ್ನು ಕೇಳಿ.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar ಮತ್ತು ನಿಮ್ಮ ಉಪವಾಸಗಳು';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan ಗೆ $days ದಿನಗಳು';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan ನ $dayನೇ ದಿನ';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor ಮುಕ್ತಾಯ';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar ವರೆಗೆ';

  @override
  String get ramadanUntilSuhoor => 'Suhoor ಮುಕ್ತಾಯದವರೆಗೆ';

  @override
  String get ramadanFastLog => 'ನನ್ನ ಉಪವಾಸಗಳು';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total ದಿನ ಉಪವಾಸ';
  }

  @override
  String get ramadanFastHint =>
      'ಉಪವಾಸ ಮಾಡಿದ್ದೆಂದು ಗುರುತಿಸಲು ದಿನವನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor ಜ್ಞಾಪನೆ';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramadan ಸಮಯದಲ್ಲಿ Fajr ಗೆ 45 ನಿಮಿಷ ಮೊದಲು';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor ಸಮಯ';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr $time ಕ್ಕೆ. ಅದಕ್ಕೂ ಮೊದಲು ತಿಂದು ಕುಡಿಯಿರಿ.';
  }

  @override
  String get ramadanNeedLocation => 'Suhoor ಮತ್ತು Iftar ಗೆ ನಮಾಜ್ ಸಮಯಗಳು ಬೇಕು.';

  @override
  String get ramadanDuaIftar => 'Iftar ಸಮಯದ Dua';

  @override
  String get azkarCatIftar => 'ಉಪವಾಸ ತೆರೆಯುವುದು';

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
  String get verseOfTheDay => 'ದಿನದ Ayah';

  @override
  String get shortcutsNow => 'ಈಗ';

  @override
  String get shortcutKhatmToday => 'ಇಂದಿನ Quran ಓದು';

  @override
  String get shortcutStartKhatm => 'khatm ಯೋಜಿಸಿ';

  @override
  String get hifzTitle => 'ಕಂಠಪಾಠ';

  @override
  String get hifzSubtitle => 'ಆಯತ್‌ಗಳು ನೆನಪಿನಲ್ಲಿ ಉಳಿಯುವವರೆಗೆ ಪುನರಾವರ್ತಿಸಿ';

  @override
  String hifzRange(int from, int to) {
    return 'ಆಯತ್‌ಗಳು $from – $to';
  }

  @override
  String get hifzRepeatEach => 'ಪ್ರತಿ ಆಯತ್ ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get hifzRounds => 'ಸಂಪೂರ್ಣ ಶ್ರೇಣಿ ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get hifzEndless => 'ನಾನು ನಿಲ್ಲಿಸುವವರೆಗೆ';

  @override
  String get hifzHideText => 'ಅರಬಿ ಪಠ್ಯ ಮರೆಮಾಡಿ';

  @override
  String get hifzHideTextHint =>
      'ನಿಮ್ಮನ್ನು ಪರೀಕ್ಷಿಸಿಕೊಳ್ಳಲು ಆಯತ್ ಅನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get hifzStart => 'ಕಂಠಪಾಠ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get hifzStop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'ಆಯತ್ $ayah · $rep/$reps · ಸುತ್ತು $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu ಮತ್ತು ನಮಾಜ್ ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get guideSubtitle => 'ಹಂತ ಹಂತವಾಗಿ';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'ನಮಾಜ್';

  @override
  String get guideNote =>
      'ಸಾಮಾನ್ಯ ಸುನ್ನಿ ಆಚರಣೆಯನ್ನು ಅನುಸರಿಸುತ್ತದೆ. ಮಝ್ಹಬ್‌ಗಳ ನಡುವೆ ಕೆಲವು ವಿವರಗಳು ಭಿನ್ನವಾಗಿರುತ್ತವೆ; ನಿಮಗೆ ಕಲಿಸಿದಂತೆ ಅನುಸರಿಸಿ.';

  @override
  String guideStep(int n) {
    return 'ಹಂತ $n';
  }

  @override
  String get wudu1T => 'ನಿಯ್ಯತ್ ಮತ್ತು Bismillah';

  @override
  String get wudu1B =>
      'ಹೃದಯದಲ್ಲಿ wudu ಮಾಡುವ ನಿಯ್ಯತ್ ಮಾಡಿ, ನಂತರ Bismillah ಹೇಳಿ.';

  @override
  String get wudu2T => 'ಕೈಗಳನ್ನು ತೊಳೆಯಿರಿ';

  @override
  String get wudu2B =>
      'ಎರಡೂ ಕೈಗಳನ್ನು ಮಣಿಕಟ್ಟಿನವರೆಗೆ ಮೂರು ಬಾರಿ ತೊಳೆಯಿರಿ, ಬೆರಳುಗಳ ನಡುವೆಯೂ.';

  @override
  String get wudu3T => 'ಬಾಯಿ ಮುಕ್ಕಳಿಸಿ';

  @override
  String get wudu3B => 'ಬಾಯಿಗೆ ನೀರು ತೆಗೆದುಕೊಂಡು, ಸುತ್ತಿಸಿ, ಉಗುಳಿ, ಮೂರು ಬಾರಿ.';

  @override
  String get wudu4T => 'ಮೂಗು ತೊಳೆಯಿರಿ';

  @override
  String get wudu4B =>
      'ಬಲಗೈಯಿಂದ ಮೂಗಿಗೆ ನೀರು ಎಳೆದುಕೊಂಡು ಎಡಗೈಯಿಂದ ಸೀನಿ ಹೊರಹಾಕಿ, ಮೂರು ಬಾರಿ.';

  @override
  String get wudu5T => 'ಮುಖ ತೊಳೆಯಿರಿ';

  @override
  String get wudu5B =>
      'ಕೂದಲಿನ ಅಂಚಿನಿಂದ ಗಲ್ಲದವರೆಗೆ ಮತ್ತು ಒಂದು ಕಿವಿಯಿಂದ ಇನ್ನೊಂದು ಕಿವಿಯವರೆಗೆ ಇಡೀ ಮುಖವನ್ನು ಮೂರು ಬಾರಿ ತೊಳೆಯಿರಿ.';

  @override
  String get wudu6T => 'ತೋಳುಗಳನ್ನು ತೊಳೆಯಿರಿ';

  @override
  String get wudu6B =>
      'ಬಲ ತೋಳನ್ನು ಬೆರಳ ತುದಿಯಿಂದ ಮೊಣಕೈ ಸೇರಿ ಮೂರು ಬಾರಿ ತೊಳೆಯಿರಿ, ನಂತರ ಎಡ ತೋಳನ್ನು.';

  @override
  String get wudu7T => 'ತಲೆಯನ್ನು ಸವರಿ';

  @override
  String get wudu7B =>
      'ಒದ್ದೆ ಕೈಗಳಿಂದ ತಲೆಯನ್ನು ಮುಂದಿನಿಂದ ಹಿಂದಕ್ಕೆ ಮತ್ತು ಮತ್ತೆ ಮುಂದಕ್ಕೆ ಒಮ್ಮೆ ಸವರಿ.';

  @override
  String get wudu8T => 'ಕಿವಿಗಳನ್ನು ಸವರಿ';

  @override
  String get wudu8B =>
      'ತೋರುಬೆರಳುಗಳಿಂದ ಕಿವಿಯ ಒಳಭಾಗವನ್ನು ಮತ್ತು ಹೆಬ್ಬೆರಳುಗಳಿಂದ ಹಿಂಭಾಗವನ್ನು ಒಮ್ಮೆ ಸವರಿ.';

  @override
  String get wudu9T => 'ಪಾದಗಳನ್ನು ತೊಳೆಯಿರಿ';

  @override
  String get wudu9B =>
      'ಬಲ ಪಾದವನ್ನು ಹಿಮ್ಮಡಿಯ ಗಂಟು ಸೇರಿ ಮೂರು ಬಾರಿ ತೊಳೆಯಿರಿ, ಕಾಲ್ಬೆರಳುಗಳ ನಡುವೆಯೂ, ನಂತರ ಎಡ ಪಾದವನ್ನು.';

  @override
  String get wudu10T => 'wudu ನಂತರದ Dua';

  @override
  String get wudu10B =>
      'ಸಾಕ್ಷ್ಯ ನುಡಿದು, ಅಲ್ಲಾಹನು ನಿಮ್ಮನ್ನು ಶುದ್ಧಗೊಳಿಸಲಿ ಎಂದು ಬೇಡಿ.';

  @override
  String get salah1T => 'ಕಿಬ್ಲಾದತ್ತ ಮುಖ ಮಾಡಿ';

  @override
  String get salah1B =>
      'wudu ಸ್ಥಿತಿಯಲ್ಲಿ ಕಿಬ್ಲಾದತ್ತ ಮುಖ ಮಾಡಿ ನಿಂತು ಹೃದಯದಲ್ಲಿ ನಮಾಜ್‌ನ ನಿಯ್ಯತ್ ಮಾಡಿ.';

  @override
  String get salah2T => 'ಆರಂಭದ takbir';

  @override
  String get salah2B => 'ಕೈಗಳನ್ನು ಎತ್ತಿ ಆರಂಭಿಸಲು Allahu Akbar ಹೇಳಿ.';

  @override
  String get salah3T => 'ನಿಂತು ಪಠಿಸುವುದು';

  @override
  String get salah3B =>
      'ಬಲಗೈಯನ್ನು ಎಡಗೈಯ ಮೇಲೆ ಇರಿಸಿ. Surah Al-Fatiha ಪಠಿಸಿ, ನಂತರ ಇನ್ನೊಂದು ಸೂರಾ ಅಥವಾ ಕೆಲವು ಆಯತ್‌ಗಳನ್ನು ಪಠಿಸಿ.';

  @override
  String get salah4T => 'ಬಾಗುವುದು (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar ಹೇಳಿ, ಬೆನ್ನು ನೇರವಾಗಿ ಇಟ್ಟು ಕೈಗಳನ್ನು ಮೊಣಕಾಲುಗಳ ಮೇಲಿಟ್ಟು ಬಾಗಿ.';

  @override
  String get salah5T => 'rukoo ನಿಂದ ಎದ್ದೇಳುವುದು';

  @override
  String get salah5B =>
      'ಮೊದಲ ವಾಕ್ಯ ಹೇಳುತ್ತಾ ನಿಲ್ಲಿರಿ, ನೇರವಾಗಿ ನಿಂತ ನಂತರ ಎರಡನೆಯದನ್ನು ಹೇಳಿ.';

  @override
  String get salah6T => 'ಸಾಷ್ಟಾಂಗ (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar ಹೇಳಿ, ಹಣೆ ಮತ್ತು ಮೂಗು, ಎರಡೂ ಅಂಗೈಗಳು, ಎರಡೂ ಮೊಣಕಾಲುಗಳು ಮತ್ತು ಕಾಲ್ಬೆರಳುಗಳ ಮೇಲೆ ಸಾಷ್ಟಾಂಗ ಮಾಡಿ.';

  @override
  String get salah7T => 'ಎರಡು sujood ನಡುವೆ ಕುಳಿತುಕೊಳ್ಳುವುದು';

  @override
  String get salah7B =>
      'Allahu Akbar ಹೇಳಿ, ಸ್ವಲ್ಪ ಹೊತ್ತು ಕುಳಿತು, ನಂತರ ಅದೇ ರೀತಿ ಎರಡನೇ sujood ಮಾಡಿ. ಇದರಿಂದ ಒಂದು rak\'ah ಪೂರ್ಣವಾಗುತ್ತದೆ.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'ಪ್ರತಿ ಎರಡನೇ rak\'ah ನಂತರ ಕುಳಿತು tashahhud ಪಠಿಸಿ.';

  @override
  String get salah9T => 'ಪ್ರವಾದಿಯವರ ಮೇಲೆ ಸಲಾತ್';

  @override
  String get salah9B =>
      'ಕೊನೆಯ ಕುಳಿತುಕೊಳ್ಳುವಿಕೆಯಲ್ಲಿ, tashahhud ನಂತರ, ಪ್ರವಾದಿ ﷺ ಅವರ ಮೇಲೆ ಸಲಾತ್ ಹೇಳಿ.';

  @override
  String get salah10T => 'ಮುಕ್ತಾಯದ salam';

  @override
  String get salah10B =>
      'ಮುಖವನ್ನು ಬಲಕ್ಕೆ ಮತ್ತು ನಂತರ ಎಡಕ್ಕೆ ತಿರುಗಿಸಿ, ಪ್ರತಿ ಬಾರಿ As-salamu alaykum wa rahmatullah ಹೇಳಿ.';

  @override
  String get salahRakahs =>
      'ಕಡ್ಡಾಯ rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ಪೂರ್ಣಗೊಂಡಿದೆ';
  }

  @override
  String get prayerDoneAccept => 'ಅಲ್ಲಾಹ್ ನಿಮ್ಮ ನಮಾಜ್ ಅನ್ನು ಸ್ವೀಕರಿಸಲಿ';

  @override
  String prayerDoneToday(int count) {
    return 'ಇಂದು: $count/5 ನಮಾಜ್‌ಗಳು';
  }

  @override
  String get prayerDoneAllFive => 'ಇಂದಿನ ಐದೂ ನಮಾಜ್‌ಗಳು ಪೂರ್ಣಗೊಂಡಿವೆ!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ಹಸನಾತ್';
  }

  @override
  String get prayerDoneContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get prayerDoneDouble => 'x2 · ಜಾಹೀರಾತು ವೀಕ್ಷಿಸಿ';

  @override
  String get prayerDoneDoubled => 'ದ್ವಿಗುಣಗೊಂಡಿದೆ!';

  @override
  String get alarmStop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String get alarmSwipeHint => 'ನಿಲ್ಲಿಸಲು ಮೇಲೆ ಅಥವಾ ಕೆಳಗೆ ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get alarmOpenApp => 'ಆ್ಯಪ್ ತೆರೆಯಿರಿ';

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
  String get splashAdsNotice => 'ಈ ಕ್ರಿಯೆಯಲ್ಲಿ ಜಾಹೀರಾತುಗಳು ಇರಬಹುದು';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr ಮತ್ತು $asr ನಂತರ';
  }

  @override
  String get azkarDoneToday => 'ಇಂದು ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get skinsTitle => 'ಸ್ಕಿನ್‌ಗಳು';

  @override
  String get skinsSettingsSubtitle => 'ಆ್ಯಪ್ ಸ್ಕಿನ್‌ಗಳು ಮತ್ತು ತಸ್ಬೀಹ್ ಮಣಿಗಳು';

  @override
  String get skinsTabApp => 'ಆ್ಯಪ್ ಸ್ಕಿನ್';

  @override
  String get skinsTabBeads => 'ತಸ್ಬೀಹ್ ಮಣಿಗಳು';

  @override
  String get skinEmerald => 'ಪಚ್ಚೆ';

  @override
  String get skinEmeraldDesc => 'ಮೃದು ಚಿನ್ನದೊಂದಿಗೆ ಗಾಢ ಪಚ್ಚೆ';

  @override
  String get skinDesert => 'ಮರುಭೂಮಿ ಸಂಜೆ';

  @override
  String get skinDesertDesc => 'ಬೆಚ್ಚಗಿನ ಮರಳು, ಅಂಬರ್ ಬೆಳಕು, ದಿಬ್ಬಗಳು';

  @override
  String get skinMedina => 'ಮದೀನಾ ರಾತ್ರಿ';

  @override
  String get skinMedinaDesc => 'ಮಧ್ಯರಾತ್ರಿಯ ನೀಲಿ, ಅರ್ಧಚಂದ್ರ ಮತ್ತು ನಕ್ಷತ್ರಗಳು';

  @override
  String get skinAndalus => 'ಅಂಡಲೂಸ್ ಮಾಣಿಕ್ಯ';

  @override
  String get skinAndalusDesc =>
      'ಕುದುರೆ ಲಾಳದ ಕಮಾನುಗಳ ಕೆಳಗೆ ಬರ್ಗಂಡಿ ಮತ್ತು ರೋಸ್ ಗೋಲ್ಡ್';

  @override
  String get skinIsfahan => 'ಇಸ್ಫಹಾನ್ ಟೈಲ್ಸ್';

  @override
  String get skinIsfahanDesc => 'ಎಂಟು ಕೋನದ ನಕ್ಷತ್ರಗಳಿರುವ ವೈಡೂರ್ಯ ಟೈಲ್ ಕೆಲಸ';

  @override
  String get skinAmethyst => 'ಅಮೆಥಿಸ್ಟ್';

  @override
  String get skinAmethystDesc => 'ಹೆಣೆದ ವೃತ್ತಗಳಿರುವ ನೇರಳೆ ರಾತ್ರಿ';

  @override
  String get skinOnyxGold => 'ಓನಿಕ್ಸ್ ಮತ್ತು ಚಿನ್ನ';

  @override
  String get skinOnyxGoldDesc => 'ಕಡುಕಪ್ಪು, ಶುದ್ಧ ಚಿನ್ನದ ಜಾಲರಿ ಮತ್ತು ಚೌಕಟ್ಟು';

  @override
  String get skinRamadan => 'ರಮದಾನ್ ರಾತ್ರಿ';

  @override
  String get skinRamadanDesc =>
      'ರಾಯಲ್ ನೀಲಿ, ಚಿನ್ನದ ಲಾಟೀನುಗಳು, ಗುಮ್ಮಟಗಳು ಮತ್ತು ಅರ್ಧಚಂದ್ರ';

  @override
  String get beadWood => 'ಅಗರು ಮರ';

  @override
  String get beadJade => 'ಹಸಿರು ಜೇಡ್';

  @override
  String get beadOnyx => 'ಕಪ್ಪು ಓನಿಕ್ಸ್';

  @override
  String get beadLapis => 'ಲ್ಯಾಪಿಸ್ ಲಾಜುಲಿ';

  @override
  String get beadCarnelian => 'ಕೆಂಪು ಕಾರ್ನೇಲಿಯನ್';

  @override
  String get beadPearl => 'ಮುತ್ತು';

  @override
  String get beadAmethyst => 'ಅಮೆಥಿಸ್ಟ್';

  @override
  String get beadTurquoise => 'ವೈಡೂರ್ಯ';

  @override
  String get beadTigersEye => 'ಹುಲಿ ಕಣ್ಣು';

  @override
  String get beadGolden => 'ಚಿನ್ನದ ಫಿಲಿಗ್ರಿ';

  @override
  String get skinInUse => 'ಬಳಕೆಯಲ್ಲಿದೆ';

  @override
  String get skinApply => 'ಅನ್ವಯಿಸಿ';

  @override
  String get skinFree => 'ಉಚಿತ';

  @override
  String get skinLocked => 'ಲಾಕ್ ಆಗಿದೆ';

  @override
  String skinUnlockHasanat(String count) {
    return '$count ಹಸನಾತ್ ತಲುಪಿ';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count ಧಿಕ್ರ್ ತಲುಪಿ';
  }

  @override
  String get skinWatchAd => 'ಜಾಹೀರಾತು ನೋಡಿ: 3 ದಿನಗಳ ಕಾಲ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get skinPremiumOnly => 'Premium ಮಾತ್ರ';

  @override
  String get skinGetPremium => 'Premium ಮೂಲಕ ಶಾಶ್ವತವಾಗಿ ಅನ್‌ಲಾಕ್ ಮಾಡಿ';

  @override
  String get skinAdNotReady =>
      'ಜಾಹೀರಾತು ಇನ್ನೂ ಸಿದ್ಧವಾಗಿಲ್ಲ. ದಯವಿಟ್ಟು ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String skinUnlockedToast(String name) {
    return '$name ಅನ್‌ಲಾಕ್ ಆಯಿತು!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'ನಿಮ್ಮ ಹಸನಾತ್: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'ನಿಮ್ಮ ಧಿಕ್ರ್: $count';
  }

  @override
  String get skinChooseBeads => 'ಮಣಿಗಳನ್ನು ಆರಿಸಿ';

  @override
  String skinTrialLeft(String time) {
    return 'ಟ್ರಯಲ್ · $time ಉಳಿದಿದೆ';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 ದಿನಗಳ ಕಾಲ ಅನ್‌ಲಾಕ್ ಆಯಿತು';
  }

  @override
  String get skinRamadanFreeHint => 'ಪ್ರತಿ ರಮದಾನ್‌ನಲ್ಲಿ ಉಚಿತ';

  @override
  String get skinsTabFrames => 'ಚೌಕಟ್ಟುಗಳು';

  @override
  String get frameHint => 'ಸೂರಾ ಶೀರ್ಷಿಕೆಯ ಸುತ್ತ ಚೌಕಟ್ಟು. ಎಲ್ಲವೂ ಉಚಿತ.';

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
  String get frameNone => 'ಚೌಕಟ್ಟು ಇಲ್ಲ';

  @override
  String get frameCartouche => 'ಕಾರ್ಟೂಷ್';

  @override
  String get frameClassic => 'ಕ್ಲಾಸಿಕ್ ಚಿನ್ನ';

  @override
  String get frameMihrab => 'ಮಿಹ್ರಾಬ್ ಕಮಾನು';

  @override
  String get frameOttoman => 'ಒಟ್ಟೋಮನ್';

  @override
  String get frameStar => 'ನಕ್ಷತ್ರದ ತುದಿಗಳು';

  @override
  String get frameVine => 'ಬಳ್ಳಿ ಸುರುಳಿ';

  @override
  String get frameBeads => 'ಮುತ್ತಿನ ಅಂಚು';

  @override
  String get frameRoyal => 'ರಾಜ ಕಿರೀಟ';

  @override
  String get notificationPermissionNeeded =>
      'ಈ ರಿಮೈಂಡರ್ ಪಡೆಯಲು ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಅಧಿಸೂಚನೆಗಳನ್ನು ಅನುಮತಿಸಿ.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'ಹೊಸ ಥೀಮ್‌ಗಳು ಮತ್ತು ಮಣಿಗಳು: 7 ದಿನ ಎಲ್ಲವನ್ನೂ ಉಚಿತವಾಗಿ ಪ್ರಯತ್ನಿಸಿ. $time ಉಳಿದಿದೆ';
  }

  @override
  String get newBadge => 'ಹೊಸ';

  @override
  String get iapSuccessTitle => 'ಖರೀದಿ ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String iapSuccessBody(String product) {
    return '$product ಈಗ ನಿಮ್ಮದಾಗಿದೆ. ಅಪ್ಲಿಕೇಶನ್ ಅನ್ನು ಬೆಂಬಲಿಸಿದ್ದಕ್ಕಾಗಿ ಧನ್ಯವಾದಗಳು!';
  }

  @override
  String get iapRestoredTitle => 'ಖರೀದಿ ಮರುಸ್ಥಾಪಿಸಲಾಗಿದೆ';

  @override
  String iapRestoredBody(String product) {
    return '$product ಈ ಸಾಧನದಲ್ಲಿ ಮತ್ತೆ ಸಕ್ರಿಯವಾಗಿದೆ.';
  }

  @override
  String get iapFailedTitle => 'ಖರೀದಿ ಪೂರ್ಣಗೊಂಡಿಲ್ಲ';

  @override
  String get iapFailedBody =>
      'ನಿಮಗೆ ಶುಲ್ಕ ವಿಧಿಸಲಾಗಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕ ಮತ್ತು ಪಾವತಿ ವಿಧಾನವನ್ನು ಪರಿಶೀಲಿಸಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get iapUnlockSkins =>
      'ಎಲ್ಲಾ ಥೀಮ್‌ಗಳು ಮತ್ತು ತಸ್ಬೀಹ್ ಮಣಿಗಳು ಅನ್‌ಲಾಕ್ ಆಗಿವೆ';

  @override
  String get iapChooseTheme => 'ಥೀಮ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get hifzGuide =>
      'ಕಂಠಪಾಠಕ್ಕೆ ಇಲ್ಲಿ ಟ್ಯಾಪ್ ಮಾಡಿ: ಆಯತ್‌ಗಳನ್ನು ಪುನರಾವರ್ತಿಸಿ ಮತ್ತು ನಿಮ್ಮನ್ನು ಪರೀಕ್ಷಿಸಲು ಪಠ್ಯವನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get gotIt => 'ಅರ್ಥವಾಯಿತು';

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
  String get alarmVibrateOnly => 'ಈ ನಮಾಜ್‌ಗೆ ಕೇವಲ ಕಂಪನ';

  @override
  String get prayerAlertQuestion => 'ನಮಾಜ್ ಸಮಯವನ್ನು ಹೇಗೆ ತಿಳಿಸಬೇಕು?';

  @override
  String get prayerAlertAdhan => 'ಅಜಾನ್';

  @override
  String get prayerAlertChangeLater =>
      'ಹೋಮ್‌ನಲ್ಲಿ ಪ್ರತಿ ನಮಾಜ್‌ಗೆ ಇದನ್ನು ಬದಲಾಯಿಸಬಹುದು.';

  @override
  String get inviteFriends => 'ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಿ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'ಆಹ್ವಾನಿಸುವ ಪ್ರತಿದಿನ $points ಪಾಯಿಂಟ್ ಪಡೆಯಿರಿ';
  }

  @override
  String get inviteSheetTitle => 'ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಿ, ಪಾಯಿಂಟ್ ಗಳಿಸಿ';

  @override
  String get inviteRewardYou => 'ನೀವು, ದಿನಕ್ಕೆ ಒಮ್ಮೆ';

  @override
  String get inviteRewardFriend => 'ನಿಮ್ಮ ಸ್ನೇಹಿತ, ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿದಾಗ';

  @override
  String get inviteDoneToday => 'ಇಂದು ಪಡೆದಿದ್ದೀರಿ, ನಾಳೆ ಮತ್ತೆ ಬನ್ನಿ';

  @override
  String get inviteSheetBody =>
      'ನಿಮ್ಮ ಸ್ನೇಹಿತರು ಯಾವುದೇ ನಮಾಜ್ ತಪ್ಪಿಸಿಕೊಳ್ಳದಂತೆ Quran Pro ಹಂಚಿಕೊಳ್ಳಿ. ಪಾಯಿಂಟ್‌ಗಳಿಂದ ಥೀಮ್‌ಗಳು ಮತ್ತು ತಸ್ಬೀಹ್ ಮಣಿಗಳು ಅನ್‌ಲಾಕ್ ಆಗುತ್ತವೆ.';

  @override
  String get inviteShareButton => 'ಆಹ್ವಾನ ಲಿಂಕ್ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String inviteShareMessage(int points, String link) {
    return 'ಅಸ್ಸಲಾಮು ಅಲೈಕುಮ್! ಅಜಾನ್, ಕಿಬ್ಲಾ ಮತ್ತು ಕುರಾನ್ ಸಹಿತ ನಮಾಜ್ ಸಮಯಕ್ಕಾಗಿ ನಾನು Quran Pro ಬಳಸುತ್ತೇನೆ. ನನ್ನ ಲಿಂಕ್ ಮೂಲಕ ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ $points ಉಚಿತ ಪಾಯಿಂಟ್ ಪಡೆಯಿರಿ: $link';
  }

  @override
  String get inviteWelcomeTitle => 'ನಿಮ್ಮ ಸ್ನೇಹಿತರಿಂದ ಸ್ವಾಗತ ಉಡುಗೊರೆ';

  @override
  String get pointsTaskInvite => 'ಒಬ್ಬ ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಿ';

  @override
  String get appNewsSetting => 'ಆ್ಯಪ್ ಸುದ್ದಿ';

  @override
  String get appNewsSettingSubtitle =>
      'ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್‌ಗಳು ಮತ್ತು ಆಗಾಗ ಜ್ಞಾಪನೆಗಳು';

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
