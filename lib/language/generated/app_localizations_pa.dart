// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get week => 'ਹਫ਼ਤਾ';

  @override
  String get month => 'ਮਹੀਨਾ';

  @override
  String get lifetime => 'ਹੁਣ ਤੱਕ';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'ਆਪਣੇ ਕੰਮ ਤੋਂ ਥੋੜ੍ਹਾ ਰੁਕੋ ਤੇ ਅੱਲਾਹ ਲਈ ਵਕਤ ਕੱਢੋ।';

  @override
  String get prayerAlarmDefaultName => 'ਨਮਾਜ਼';

  @override
  String productUnavailable(Object id) {
    return 'ਪ੍ਰੋਡਕਟ $id ਖ਼ਰੀਦ ਲਈ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId ਦੀ ਖ਼ਰੀਦ ਕਾਮਯਾਬ ਰਹੀ!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId ਦੀ ਖ਼ਰੀਦ ਬਹਾਲ ਹੋ ਗਈ!';
  }

  @override
  String daysCount(Object count) {
    return '$count ਦਿਨ';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ਅਗਲੀ ਨਮਾਜ਼: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'ਮੱਕਾ ਤੋਂ ਦੂਰੀ: $distance ਕਿ.ਮੀ.';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes ਮਿੰਟ ਬਾਅਦ ਯਾਦ ਕਰਾਓ';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName ਦੀ ਨਮਾਜ਼ ਦਾ ਵਕਤ ਹੋ ਗਿਆ ਹੈ';
  }

  @override
  String roundValue(Object round) {
    return 'ਰਾਊਂਡ: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language ਚੁਣੀ ਗਈ';
  }

  @override
  String juzNumber(Object juz) {
    return 'ਜੁਜ਼ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'ਸਫ਼ਾ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ਹਿਜ਼ਬ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ਆਇਤ $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ਆਇਤਾਂ';
  }

  @override
  String ayahNo(Object ayah) {
    return 'ਆਇਤ ਨੰ.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total ਵਿੱਚੋਂ $current ਆਇਤਾਂ';
  }

  @override
  String get selectSurah => 'ਸੂਰਤ ਚੁਣੋ';

  @override
  String get meccan => 'ਮੱਕੀ';

  @override
  String get medinan => 'ਮਦਨੀ';

  @override
  String levelNumber(Object level) {
    return 'ਲੈਵਲ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(ਸੂਰਾ ਅਲ-ਬਕਰਾ 2:238)';

  @override
  String get text1juz => '1 ਜੁਜ਼';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 ਸਫ਼ੇ';

  @override
  String get text100dhikr => '100 ਜ਼ਿਕਰ';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 ਸਫ਼ੇ';

  @override
  String get text28cclearsky => '28°C - ਸਾਫ਼ ਅਸਮਾਨ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 ਸਫ਼ੇ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'ਜਾਣ-ਪਛਾਣ';

  @override
  String get aboutQuranPro => 'Quran Pro ਬਾਰੇ';

  @override
  String get activity => 'ਸਰਗਰਮੀ';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'ਇਸ਼ਤਿਹਾਰ ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ। ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get addCustomDhikr => 'ਆਪਣਾ ਜ਼ਿਕਰ ਜੋੜੋ';

  @override
  String get addCustomDhikr2 => 'ਆਪਣਾ ਜ਼ਿਕਰ ਜੋੜੋ';

  @override
  String get addDhikr => 'ਜ਼ਿਕਰ ਜੋੜੋ';

  @override
  String get adjustPosition => 'ਪੁਜ਼ੀਸ਼ਨ ਠੀਕ ਕਰੋ';

  @override
  String get afternoon => 'ਦੁਪਹਿਰ ਬਾਅਦ';

  @override
  String get alMasjidAlHaram => 'ਅਲ-ਮਸਜਿਦ ਅਲ-ਹਰਾਮ';

  @override
  String get alhamdulillahiRabbilAlamin => 'ਅਲਹਮਦੁਲਿੱਲਾਹਿ ਰੱਬਿਲ ਆਲਮੀਨ';

  @override
  String get alignedToQibla => 'ਕਿਬਲਾ ਵੱਲ ਸਿੱਧਾ';

  @override
  String get allPraiseIsDueToAllah => 'ਸਾਰੀ ਤਾਰੀਫ਼ ਅੱਲਾਹ ਲਈ ਹੈ';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'ਸਾਰੇ ਪ੍ਰੀਮੀਅਮ ਫ਼ੀਚਰ ਰਿਆਇਤੀ ਕੀਮਤ ’ਤੇ';

  @override
  String get allInOneQuranApp => 'ਆਲ-ਇਨ-ਵਨ ਕੁਰਆਨ ਐਪ';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'ਅੱਲਾਹ ਮੇਰੇ ਲਈ ਕਾਫ਼ੀ ਹੈ; ਉਸ ਤੋਂ ਬਿਨਾਂ ਕੋਈ ਮਾਬੂਦ ਨਹੀਂ';

  @override
  String get allahIsTheGreatest => 'ਅੱਲਾਹ ਸਭ ਤੋਂ ਵੱਡਾ ਹੈ';

  @override
  String get allahuAkbar => 'ਅੱਲਾਹੁ ਅਕਬਰ';

  @override
  String get allahummaSalliAlaMuhammad => 'ਅੱਲਾਹੁੰਮਾ ਸੱਲਿ ਅਲਾ ਮੁਹੰਮਦ';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'ਲੋਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ ਜਾਂ ਬਦਲਵਾਂ ਸ਼ਡਿਊਲ ਵਰਤਣ ਲਈ ਮੁੜ ਕੋਸ਼ਿਸ਼ ’ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'ਨਮਾਜ਼ ਦੇ ਵਕਤ ਤੇ ਰੋਜ਼ਾਨਾ ਯਾਦ-ਦਹਾਨੀਆਂ ਲੈਣ ਲਈ ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ।';

  @override
  String get allowTheAppToRunInTheBackground =>
      'ਐਪ ਨੂੰ ਬੈਕਗਰਾਊਂਡ ਵਿੱਚ ਚੱਲਣ ਦਿਓ';

  @override
  String get app => 'ਐਪ';

  @override
  String get arabic => 'ਅਰਬੀ';

  @override
  String get asr => 'ਅਸਰ';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'ਅਊਜ਼ੁ ਬਿੱਲਾਹਿ ਮਿਨਸ਼-ਸ਼ੈਤਾਨਿਰ ਰਜੀਮ';

  @override
  String get avg => 'ਔਸਤ';

  @override
  String get ayah => 'ਆਇਤ';

  @override
  String get batteryOptimization => 'ਬੈਟਰੀ ਓਪਟੀਮਾਈਜ਼ੇਸ਼ਨ';

  @override
  String get beautifulWidgets => 'ਖ਼ੂਬਸੂਰਤ ਵਿਜੇਟ';

  @override
  String get bestValue => 'ਸਭ ਤੋਂ ਵਧੀਆ ਸੌਦਾ';

  @override
  String get blackOnyx => 'ਕਾਲਾ ਓਨਿਕਸ';

  @override
  String get bookmarks => 'ਬੁੱਕਮਾਰਕ';

  @override
  String get brightIvoryInterface => 'ਚਮਕੀਲਾ ਆਈਵਰੀ ਇੰਟਰਫ਼ੇਸ';

  @override
  String get calculatingDistance => 'ਦੂਰੀ ਦਾ ਹਿਸਾਬ ਲਾਇਆ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get calibrateYourDirection => 'ਆਪਣੀ ਦਿਸ਼ਾ ਕੈਲੀਬ੍ਰੇਟ ਕਰੋ';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get change => 'ਬਦਲੋ';

  @override
  String get changeTasbihMode => 'ਤਸਬੀਹ ਮੋਡ ਬਦਲਣਾ ਹੈ?';

  @override
  String get chooseDhikr => 'ਜ਼ਿਕਰ ਚੁਣੋ';

  @override
  String get chooseDisplayLanguage => 'ਡਿਸਪਲੇ ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get chooseTheme => 'ਥੀਮ ਚੁਣੋ';

  @override
  String get chooseYourPreferredLanguage => 'ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get clickOrSwipeToCount => 'ਗਿਣਨ ਲਈ ਟੈਪ ਜਾਂ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String get closeCustomGoal => 'ਕਸਟਮ ਟੀਚਾ ਬੰਦ ਕਰੋ';

  @override
  String get completeAtLeast33Dhikr => 'ਘੱਟੋ-ਘੱਟ 33 ਜ਼ਿਕਰ ਪੂਰੇ ਕਰੋ';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'ਆਪਣੇ ਦਿਲ ਨੂੰ ਪਾਕ ਕੁਰਆਨ ਨਾਲ ਜੋੜੋ।';

  @override
  String get continueReading => 'ਪੜ੍ਹਨਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get countsPerRound => 'ਹਰ ਰਾਊਂਡ ਵਿੱਚ ਗਿਣਤੀ';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'ਬਾਕਮਾਲ ਕਾਰੀਗਰੀ ਵਾਲੇ ਰੂਹਾਨੀ ਨਗੀਨਿਆਂ ਨਾਲ ਆਪਣਾ ਸੰਗ੍ਰਹਿ ਸਜਾਓ।';

  @override
  String get current => 'ਮੌਜੂਦਾ';

  @override
  String get current2 => 'ਮੌਜੂਦਾ';

  @override
  String get currentLocationToMecca => 'ਮੌਜੂਦਾ ਥਾਂ ਤੋਂ ਮੱਕਾ ਤੱਕ';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'ਨਵੇਂ ਮੋਡ ਲਈ ਮੌਜੂਦਾ ਤਰੱਕੀ ਰੀਸੈੱਟ ਹੋ ਜਾਵੇਗੀ।';

  @override
  String get currentStreak => 'ਮੌਜੂਦਾ ਸਿਲਸਿਲਾ';

  @override
  String get custom => 'ਕਸਟਮ';

  @override
  String get customDhikr => 'ਆਪਣਾ ਜ਼ਿਕਰ';

  @override
  String get customGoal => 'ਕਸਟਮ ਟੀਚਾ';

  @override
  String get customPrayerSounds => 'ਨਮਾਜ਼ ਦੀਆਂ ਕਸਟਮ ਆਵਾਜ਼ਾਂ';

  @override
  String get dailyGoal => 'ਰੋਜ਼ਾਨਾ ਟੀਚਾ';

  @override
  String get dailyQuests => 'ਰੋਜ਼ਾਨਾ ਮਿਸ਼ਨ';

  @override
  String get dailyQuranReminder => 'ਰੋਜ਼ਾਨਾ ਕੁਰਆਨ ਯਾਦ-ਦਹਾਨੀ';

  @override
  String get dailyReminders => 'ਰੋਜ਼ਾਨਾ ਯਾਦ-ਦਹਾਨੀਆਂ';

  @override
  String get dailyTasbih => 'ਰੋਜ਼ਾਨਾ ਤਸਬੀਹ';

  @override
  String get dark => 'ਡਾਰਕ';

  @override
  String get dawn => 'ਸਹਰ';

  @override
  String get debug => 'ਡੀਬੱਗ';

  @override
  String get dhikr => 'ਜ਼ਿਕਰ';

  @override
  String get dhikrActivity => 'ਜ਼ਿਕਰ ਸਰਗਰਮੀ';

  @override
  String get dhuAlHijjah => 'ਜ਼ਿਲਹੱਜ';

  @override
  String get dhuAlQadah => 'ਜ਼ਿਲਕਾਦ';

  @override
  String get dhuhr => 'ਜ਼ੁਹਰ';

  @override
  String get direction => 'ਦਿਸ਼ਾ';

  @override
  String get disableBatteryOptimization => 'ਬੈਟਰੀ ਓਪਟੀਮਾਈਜ਼ੇਸ਼ਨ ਬੰਦ ਕਰੋ';

  @override
  String get disableOptimization => 'ਓਪਟੀਮਾਈਜ਼ੇਸ਼ਨ ਬੰਦ ਕਰੋ';

  @override
  String get distance => 'ਦੂਰੀ';

  @override
  String get e => 'ਪੂ';

  @override
  String get eGHasbunallah => 'ਜਿਵੇਂ ਹਸਬੁਨੱਲਾਹ';

  @override
  String get east => 'ਪੂਰਬ';

  @override
  String get enableAutoStart => 'ਆਟੋ-ਸਟਾਰਟ ਚਾਲੂ ਕਰੋ';

  @override
  String get enableNotifications => 'ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ ਚਾਲੂ ਕਰੋ';

  @override
  String get notificationsEnabled => 'ਸੂਚਨਾਵਾਂ ਚਾਲੂ ਹਨ';

  @override
  String get enableReminders => 'ਯਾਦ-ਦਹਾਨੀਆਂ ਚਾਲੂ ਕਰੋ';

  @override
  String get english => 'ਅੰਗਰੇਜ਼ੀ';

  @override
  String get enterYourName => 'ਆਪਣਾ ਨਾਂ ਲਿਖੋ';

  @override
  String get equipped => 'ਵਰਤੋਂ ਵਿੱਚ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'ਬਿਹਤਰ ਕੁਰਆਨ ਤਜਰਬੇ ਲਈ ਹਰ ਜ਼ਰੂਰੀ ਚੀਜ਼।';

  @override
  String get fajr => 'ਫ਼ਜਰ';

  @override
  String get feedback => 'ਫ਼ੀਡਬੈਕ';

  @override
  String get first => 'ਪਹਿਲਾ';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ਸਭ ਤੋਂ ਸਹੀ ਨਤੀਜਿਆਂ ਲਈ ਫ਼ੋਨ ਨੂੰ ਪੱਧਰਾ ਤੇ ਚੁੰਬਕੀ ਚੀਜ਼ਾਂ ਤੋਂ ਦੂਰ ਰੱਖੋ।';

  @override
  String get free => 'ਮੁਫ਼ਤ';

  @override
  String get fullBundle => 'ਪੂਰਾ ਬੰਡਲ';

  @override
  String get getAnAdFreeExperienceForever =>
      'ਹਮੇਸ਼ਾ ਲਈ ਇਸ਼ਤਿਹਾਰ-ਮੁਕਤ ਤਜਰਬਾ ਪਾਓ';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'ਪੜ੍ਹਨ ਦੀ ਯਾਦ ਪਾਓ ਤੇ ਪਾਬੰਦੀ ਬਣਾਈ ਰੱਖੋ।';

  @override
  String get getStarted => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get gloryAndPraiseBeToAllah => 'ਅੱਲਾਹ ਪਾਕ ਹੈ ਤੇ ਸਾਰੀ ਤਾਰੀਫ਼ ਉਸੇ ਲਈ ਹੈ';

  @override
  String get gloryBeToAllah => 'ਅੱਲਾਹ ਪਾਕ ਹੈ';

  @override
  String get gloryBeToAllahTheMagnificent => 'ਅੱਲਾਹ ਪਾਕ ਹੈ, ਜੋ ਅਜ਼ਮਤ ਵਾਲਾ ਹੈ';

  @override
  String get goToHome => 'ਹੋਮ ’ਤੇ ਜਾਓ';

  @override
  String get goldenEngraved => 'ਸੁਨਹਿਰੀ ਨੱਕਾਸ਼ੀ';

  @override
  String get greenJade => 'ਹਰਾ ਜੇਡ';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ਹਨੋਈ, ਵੀਅਤਨਾਮ';

  @override
  String get haptic => 'ਵਾਈਬ੍ਰੇਸ਼ਨ';

  @override
  String get hasanatHub => 'ਹਸਨਾਤ ਕੇਂਦਰ';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ਹਸਬਿਯੱਲਾਹੁ ਲਾ ਇਲਾਹਾ ਇੱਲਾ ਹੁਵਾ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ਹੋਮ';

  @override
  String get howYourDataIsHandled => 'ਤੁਹਾਡਾ ਡਾਟਾ ਕਿਵੇਂ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get iSeekForgivenessFromAllah => 'ਮੈਂ ਅੱਲਾਹ ਤੋਂ ਮਗ਼ਫ਼ਿਰਤ ਮੰਗਦਾ ਹਾਂ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ਮੈਂ ਮਰਦੂਦ ਸ਼ੈਤਾਨ ਤੋਂ ਅੱਲਾਹ ਦੀ ਪਨਾਹ ਮੰਗਦਾ ਹਾਂ';

  @override
  String get immediateAlerts => 'ਫ਼ੌਰੀ ਅਲਰਟ';

  @override
  String get inTheNameOfAllah => 'ਅੱਲਾਹ ਦੇ ਨਾਂ ਨਾਲ';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ਬੇਸ਼ੱਕ ਅਸੀਂ ਅੱਲਾਹ ਦੇ ਹਾਂ ਤੇ ਉਸੇ ਵੱਲ ਪਰਤਣਾ ਹੈ';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'ਇੰਨਾ ਲਿੱਲਾਹਿ ਵ ਇੰਨਾ ਇਲੈਹਿ ਰਾਜਿਊਨ';

  @override
  String get isha => 'ਇਸ਼ਾ';

  @override
  String get jumadaAlAwwal => 'ਜਮਾਦੀ-ਉਲ-ਅੱਵਲ';

  @override
  String get jumadaAlThani => 'ਜਮਾਦੀ-ਉਸ-ਸਾਨੀ';

  @override
  String get juz => 'ਜੁਜ਼';

  @override
  String get juz2 => 'ਜੁਜ਼';

  @override
  String get keepAdhanAlarmsReliable => 'ਅਜ਼ਾਨ ਅਲਾਰਮ ਭਰੋਸੇਯੋਗ ਰੱਖੋ';

  @override
  String get keepItUpYouReDoingGreat =>
      'ਇਸੇ ਤਰ੍ਹਾਂ ਜਾਰੀ ਰੱਖੋ! ਤੁਸੀਂ ਬਹੁਤ ਵਧੀਆ ਕਰ ਰਹੇ ਹੋ।';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'ਐਪ ਬੰਦ ਹੋਣ ’ਤੇ ਵੀ ਅਜ਼ਾਨ ਭਰੋਸੇਯੋਗ ਰੱਖੋ।';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'ਲਾ ਹੌਲਾ ਵਲਾ ਕੁੱਵਤਾ ਇੱਲਾ ਬਿੱਲਾਹ';

  @override
  String get laIlahaIllallah => 'ਲਾ ਇਲਾਹਾ ਇੱਲੱਲਾਹ';

  @override
  String get language => 'ਭਾਸ਼ਾ';

  @override
  String get lapisLazuli => 'ਲਾਜਵਰਦ';

  @override
  String get last7Days => 'ਪਿਛਲੇ 7 ਦਿਨ';

  @override
  String get later => 'ਬਾਅਦ ਵਿੱਚ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'ਆਓ ਕੁਰਆਨ ਨਾਲ ਤੁਹਾਡਾ ਖ਼ੂਬਸੂਰਤ ਸਫ਼ਰ ਸ਼ੁਰੂ ਕਰੀਏ।';

  @override
  String get letSPersonalizeYourExperience =>
      'ਆਓ ਤੁਹਾਡਾ ਤਜਰਬਾ\nਤੁਹਾਡੇ ਮੁਤਾਬਕ ਬਣਾਈਏ';

  @override
  String get light => 'ਲਾਈਟ';

  @override
  String get lightMode => 'ਲਾਈਟ ਮੋਡ';

  @override
  String get listenToOrReadAnyAyahToday => 'ਅੱਜ ਕੋਈ ਵੀ ਆਇਤ ਸੁਣੋ ਜਾਂ ਪੜ੍ਹੋ';

  @override
  String get locating => 'ਥਾਂ ਲੱਭੀ ਜਾ ਰਹੀ ਹੈ...';

  @override
  String get location => 'ਲੋਕੇਸ਼ਨ';

  @override
  String get locationPermissionsAreDenied => 'ਲੋਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ ਦਿੱਤੀ ਗਈ';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'ਲੋਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਹਮੇਸ਼ਾ ਲਈ ਬੰਦ ਕਰ ਦਿੱਤੀ ਗਈ ਹੈ।';

  @override
  String get locationServicesAreDisabled => 'ਲੋਕੇਸ਼ਨ ਸੇਵਾਵਾਂ ਬੰਦ ਹਨ।';

  @override
  String get longestStreak => 'ਸਭ ਤੋਂ ਲੰਮਾ ਸਿਲਸਿਲਾ';

  @override
  String get maghrib => 'ਮਗ਼ਰਿਬ';

  @override
  String get maybeLater => 'ਫਿਰ ਕਦੇ';

  @override
  String get meccaSaudiArabia => 'ਮੱਕਾ, ਸਾਊਦੀ ਅਰਬ';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'ਐ ਮੇਰੇ ਰੱਬ, ਮਾਫ਼ ਫ਼ਰਮਾ ਤੇ ਰਹਿਮ ਫ਼ਰਮਾ';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'ਐ ਮੇਰੇ ਰੱਬ, ਤੂੰ ਜੋ ਭਲਾਈ ਨਾਜ਼ਿਲ ਕਰੇ ਮੈਂ ਉਸ ਦਾ ਮੁਹਤਾਜ ਹਾਂ';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'ਐ ਮੇਰੇ ਰੱਬ, ਮੇਰੇ ਇਲਮ ਵਿੱਚ ਵਾਧਾ ਫ਼ਰਮਾ';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'ਐ ਮੇਰੇ ਰੱਬ, ਆਸਾਨ ਫ਼ਰਮਾ ਤੇ ਮੁਸ਼ਕਲ ਨਾ ਬਣਾ';

  @override
  String get n => 'ਉ';

  @override
  String get nameOptional => 'ਨਾਂ (ਚੋਣਵਾਂ)';

  @override
  String get next => 'ਅੱਗੇ';

  @override
  String get nextDhikr => 'ਅਗਲਾ ਜ਼ਿਕਰ';

  @override
  String get nextPrayer => 'ਅਗਲੀ ਨਮਾਜ਼';

  @override
  String get night => 'ਰਾਤ';

  @override
  String get nightEmeraldInterface => 'ਗੂੜ੍ਹਾ ਐਮਰਾਲਡ ਇੰਟਰਫ਼ੇਸ';

  @override
  String get noBookmarksYet => 'ਹਾਲੇ ਕੋਈ ਬੁੱਕਮਾਰਕ ਨਹੀਂ';

  @override
  String get noon => 'ਦੁਪਹਿਰ';

  @override
  String get north => 'ਉੱਤਰ';

  @override
  String get northeast => 'ਉੱਤਰ-ਪੂਰਬ';

  @override
  String get northwest => 'ਉੱਤਰ-ਪੱਛਮ';

  @override
  String get notificationsAlarm => 'ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ ਤੇ ਅਲਾਰਮ';

  @override
  String get notificationsForPrayerTimes => 'ਨਮਾਜ਼ ਦੇ ਵਕਤਾਂ ਦੇ ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'ਐ ਅੱਲਾਹ, ਮੁਹੰਮਦ ’ਤੇ ਦਰੂਦ ਭੇਜ';

  @override
  String get oEverLivingOSustainer =>
      'ਐ ਸਦਾ ਜ਼ਿੰਦਾ ਰਹਿਣ ਵਾਲੇ, ਐ ਕਾਇਮ ਰੱਖਣ ਵਾਲੇ';

  @override
  String get openAutoStart => 'ਆਟੋ-ਸਟਾਰਟ ਖੋਲ੍ਹੋ';

  @override
  String get optimizeAdhanPerformance => 'ਅਜ਼ਾਨ ਦੀ ਕਾਰਗੁਜ਼ਾਰੀ ਬਿਹਤਰ ਕਰੋ';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'ਐ ਸਾਡੇ ਰੱਬ, ਸਾਨੂੰ ਦੁਨੀਆ ਵਿੱਚ ਭਲਾਈ ਅਤਾ ਫ਼ਰਮਾ';

  @override
  String get page => 'ਸਫ਼ਾ';

  @override
  String get pearl => 'ਮੋਤੀ';

  @override
  String get personalizeYourAdhanNotifications =>
      'ਅਜ਼ਾਨ ਦੇ ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ ਆਪਣੇ ਮੁਤਾਬਕ ਬਣਾਓ';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'ਸਾਰੀ ਤਾਰੀਫ਼ ਅੱਲਾਹ ਲਈ ਹੈ, ਜੋ ਸਾਰੇ ਜਹਾਨਾਂ ਦਾ ਰੱਬ ਹੈ';

  @override
  String get prayerAlarms => 'ਨਮਾਜ਼ ਦੇ ਅਲਾਰਮ';

  @override
  String get prayerSchedule => 'ਨਮਾਜ਼ ਦਾ ਸ਼ਡਿਊਲ';

  @override
  String get prayerTimeNotifications => 'ਨਮਾਜ਼ ਦੇ ਵਕਤ ਦੇ ਨੋਟੀਫ਼ਿਕੇਸ਼ਨ';

  @override
  String get prayerTimesAreLoading => 'ਨਮਾਜ਼ ਦੇ ਵਕਤ ਲੋਡ ਹੋ ਰਹੇ ਹਨ';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'ਨਮਾਜ਼ ਦੇ ਵਕਤ, ਕਿਬਲਾ, ਕੁਰਆਨ ਦੀ ਤਿਲਾਵਤ ਤੇ ਤਸਬੀਹ — ਸਭ ਇੱਕੋ ਰੋਜ਼ਾਨਾ ਸਾਥੀ ਵਿੱਚ।';

  @override
  String get prayerQuranQibla => 'ਨਮਾਜ਼ • ਕੁਰਆਨ • ਕਿਬਲਾ';

  @override
  String get premiumThemes => 'ਪ੍ਰੀਮੀਅਮ ਥੀਮ';

  @override
  String get preparingYourSpiritualJourney =>
      'ਤੁਹਾਡਾ ਰੂਹਾਨੀ ਸਫ਼ਰ ਤਿਆਰ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get previousDhikr => 'ਪਿਛਲਾ ਜ਼ਿਕਰ';

  @override
  String get privacyChoices => 'ਪਰਦੇਦਾਰੀ ਚੋਣਾਂ';

  @override
  String get privacyPolicy => 'ਪ੍ਰਾਈਵੇਸੀ ਪਾਲਿਸੀ';

  @override
  String get qibla => 'ਕਿਬਲਾ';

  @override
  String get qiblaFinder => 'ਕਿਬਲਾ ਫ਼ਾਈਂਡਰ';

  @override
  String get qiblaMap => 'ਕਿਬਲਾ ਨਕਸ਼ਾ';

  @override
  String get quran => 'ਕੁਰਆਨ';

  @override
  String get quranPlayback => 'ਕੁਰਆਨ ਪਲੇਬੈਕ';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro ਨਮਾਜ਼ ਦੇ ਵਕਤ, ਕਿਬਲਾ, ਕੁਰਆਨ ਦੀ ਤਿਲਾਵਤ ਤੇ ਤਸਬੀਹ ਨੂੰ ਇੱਕ ਸੌਖੇ ਰੋਜ਼ਾਨਾ ਸਾਥੀ ਵਿੱਚ ਲਿਆਉਂਦਾ ਹੈ।';

  @override
  String get quranProPreferences => 'Quran Pro ਦੀਆਂ ਸੈਟਿੰਗਾਂ';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro ਓਨਬੋਰਡਿੰਗ ਤੇ ਤਰੱਕੀ ਨਾਲ ਜੁੜੀਆਂ ਸੈਟਿੰਗਾਂ ਇਸੇ ਡਿਵਾਈਸ ’ਤੇ ਸੰਭਾਲਦਾ ਹੈ। ਸਥਿਰਤਾ ਤੇ ਕੁਆਲਿਟੀ ਬਿਹਤਰ ਕਰਨ ਲਈ ਐਨਾਲਿਟਿਕਸ ਵਰਤੇ ਜਾ ਸਕਦੇ ਹਨ।';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro ਤੁਹਾਡੀ ਤਸਬੀਹ ਦੀ ਤਰੱਕੀ ਇਸੇ ਡਿਵਾਈਸ ’ਤੇ ਸੰਭਾਲਦਾ ਹੈ। ਐਪ ਦੀ ਸਥਿਰਤਾ ਤੇ ਕੁਆਲਿਟੀ ਬਿਹਤਰ ਕਰਨ ਲਈ ਐਨਾਲਿਟਿਕਸ ਵਰਤੇ ਜਾ ਸਕਦੇ ਹਨ।';

  @override
  String get quranRecitation => 'ਕੁਰਆਨ ਦੀ ਤਿਲਾਵਤ';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ਰੱਬਨਾ ਆਤਿਨਾ ਫ਼ਿਦ-ਦੁਨਿਆ ਹਸਨਾ';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ਰੱਬਿ ਇੰਨੀ ਲਿਮਾ ਅੰਜ਼ਲਤਾ ਇਲੱਯਾ ਮਿਨ ਖ਼ੈਰਿਨ ਫ਼ਕੀਰ';

  @override
  String get rabbiYassirWaLaTuassir => 'ਰੱਬਿ ਯੱਸਿਰ ਵਲਾ ਤੁਅੱਸਿਰ';

  @override
  String get rabbiZidniIlma => 'ਰੱਬਿ ਜ਼ਿਦਨੀ ਇਲਮਾ';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ਰੱਬਿਗ਼ਫ਼ਿਰ ਵਰਹਮ ਵ ਅੰਤਾ ਖ਼ੈਰੁਰ ਰਾਹਿਮੀਨ';

  @override
  String get rabiAlAwwal => 'ਰਬੀਉਲ ਅੱਵਲ';

  @override
  String get rabiAlThani => 'ਰਬੀਉਸ ਸਾਨੀ';

  @override
  String get rateApp => 'ਐਪ ਨੂੰ ਰੇਟਿੰਗ ਦਿਓ';

  @override
  String get rateQuranPro => 'Quran Pro ਨੂੰ ਰੇਟਿੰਗ ਦਿਓ';

  @override
  String get readListen => 'ਪੜ੍ਹੋ ਤੇ ਸੁਣੋ';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'ਖ਼ੂਬਸੂਰਤ ਤਿਲਾਵਤ ਨਾਲ ਕੁਰਆਨ ਪੜ੍ਹੋ।';

  @override
  String get recent => 'ਹਾਲੀਆ';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo ਤੇ Huawei ਲਈ ਸਿਫ਼ਾਰਸ਼ੀ';

  @override
  String get redCarnelian => 'ਲਾਲ ਅਕੀਕ';

  @override
  String get remindMeAt => 'ਇਸ ਵਕਤ ਯਾਦ ਕਰਾਓ';

  @override
  String get removeAds => 'ਇਸ਼ਤਿਹਾਰ ਹਟਾਓ';

  @override
  String get requestingLocationPermission =>
      'ਲੋਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਮੰਗੀ ਜਾ ਰਹੀ ਹੈ...';

  @override
  String get reset => 'ਰੀਸੈੱਟ';

  @override
  String get retry => 'ਮੁੜ ਕੋਸ਼ਿਸ਼';

  @override
  String get returnToCompass => 'ਕੰਪਾਸ ’ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String get s => 'ਦ';

  @override
  String get save => 'ਸੰਭਾਲੋ';

  @override
  String get saveGoal => 'ਟੀਚਾ ਸੰਭਾਲੋ';

  @override
  String get searchSurahNumberArabic => 'ਸੂਰਾ, ਨੰਬਰ, ਅਰਬੀ ਲੱਭੋ...';

  @override
  String get searchSurah => 'ਸੂਰਾ ਲੱਭੋ...';

  @override
  String get selectLanguage => 'ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get selectTheThemeYouLike => 'ਆਪਣੀ ਪਸੰਦ ਦੀ ਥੀਮ ਚੁਣੋ';

  @override
  String get selectYourBead => 'ਆਪਣਾ ਦਾਣਾ ਚੁਣੋ';

  @override
  String get shop => 'ਦੁਕਾਨ';

  @override
  String get shopCustomization => 'ਦੁਕਾਨ ਤੇ ਕਸਟਮਾਈਜ਼ੇਸ਼ਨ';

  @override
  String get sound => 'ਆਵਾਜ਼';

  @override
  String get south => 'ਦੱਖਣ';

  @override
  String get southeast => 'ਦੱਖਣ-ਪੂਰਬ';

  @override
  String get southwest => 'ਦੱਖਣ-ਪੱਛਮ';

  @override
  String get specialOccasionsAndMore => 'ਖ਼ਾਸ ਮੌਕੇ ਤੇ ਹੋਰ ਬਹੁਤ ਕੁਝ';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'ਪ੍ਰੋਡਕਸ਼ਨ ਲਿਸਟਿੰਗ ਤਿਆਰ ਹੋਣ ’ਤੇ ਸਟੋਰ ਰੇਟਿੰਗ ਜੋੜ ਦਿੱਤੀ ਜਾਵੇਗੀ।';

  @override
  String get subhanallahiWaBihamdihi => 'ਸੁਬਹਾਨੱਲਾਹਿ ਵ ਬਿਹਮਦਿਹੀ';

  @override
  String get subhanallahilAzim => 'ਸੁਬਹਾਨੱਲਾਹਿਲ ਅਜ਼ੀਮ';

  @override
  String get sunset => 'ਗ਼ੁਰੂਬ';

  @override
  String get supportQuranProOnTheStore => 'ਸਟੋਰ ’ਤੇ Quran Pro ਦਾ ਸਾਥ ਦਿਓ';

  @override
  String get surah => 'ਸੂਰਾ';

  @override
  String get tasbih => 'ਤਸਬੀਹ';

  @override
  String get tasbihSettings => 'ਤਸਬੀਹ ਸੈਟਿੰਗਾਂ';

  @override
  String get tellUsWhatToImprove => 'ਦੱਸੋ ਕੀ ਬਿਹਤਰ ਕਰੀਏ';

  @override
  String get termsOfUse => 'ਵਰਤੋਂ ਦੀਆਂ ਸ਼ਰਤਾਂ';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro ਵਰਤਣ ਲਈ ਸ਼ੁਕਰੀਆ। ਪ੍ਰੋਡਕਸ਼ਨ ਸਟੋਰ ਲਿਸਟਿੰਗ ਤਿਆਰ ਹੋਣ ’ਤੇ ਸਟੋਰ ਰੇਟਿੰਗ ਜੋੜ ਦਿੱਤੀ ਜਾਵੇਗੀ।';

  @override
  String get thereIsNoDeityExceptAllah => 'ਅੱਲਾਹ ਤੋਂ ਬਿਨਾਂ ਕੋਈ ਮਾਬੂਦ ਨਹੀਂ';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'ਅੱਲਾਹ ਤੋਂ ਬਿਨਾਂ ਨਾ ਕੋਈ ਜ਼ੋਰ ਹੈ ਨਾ ਤਾਕਤ';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ਇਸ ਨਾਲ ਅਸੀਂ ਯਾਦ-ਦਹਾਨੀਆਂ ਤੁਹਾਡੇ ਮੁਤਾਬਕ ਬਣਾਉਂਦੇ ਹਾਂ ਤੇ ਤੁਹਾਡੀ ਤਰੱਕੀ ਵੇਖਦੇ ਹਾਂ।';

  @override
  String get tigerSEye => 'ਬਾਘ ਦੀ ਅੱਖ';

  @override
  String get today => 'ਅੱਜ';

  @override
  String get total => 'ਕੁੱਲ';

  @override
  String get totalHasanat => 'ਕੁੱਲ ਹਸਨਾਤ';

  @override
  String get trackProgress => 'ਤਰੱਕੀ ਵੇਖੋ';

  @override
  String get trackYourReadingAndAchievements =>
      'ਆਪਣੀ ਤਿਲਾਵਤ ਤੇ ਪ੍ਰਾਪਤੀਆਂ ਵੇਖੋ।';

  @override
  String get tryAgain => 'ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get undo => 'ਵਾਪਸ ਲਓ';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'ਐਪ ਦੀਆਂ ਸਾਰੀਆਂ ਥੀਮਾਂ ਤੇ ਕਸਟਮਾਈਜ਼ੇਸ਼ਨ ਅਨਲੌਕ ਕਰੋ';

  @override
  String get usageGuidelines => 'ਵਰਤੋਂ ਦੀਆਂ ਹਦਾਇਤਾਂ';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro ਨੂੰ ਅਦਬ ਨਾਲ ਨਿੱਜੀ ਇਬਾਦਤ, ਸਿੱਖਣ ਤੇ ਰੋਜ਼ਾਨਾ ਇਸਲਾਮੀ ਅਮਲ ਲਈ ਵਰਤੋ।';

  @override
  String get viewAll => 'ਸਭ ਵੇਖੋ';

  @override
  String get w => 'ਪ';

  @override
  String get welcome => 'ਜੀ ਆਇਆਂ ਨੂੰ';

  @override
  String get west => 'ਪੱਛਮ';

  @override
  String get yaHayyuYaQayyum => 'ਯਾ ਹੱਯੁ ਯਾ ਕੱਯੂਮ';

  @override
  String get youReAllSet => 'ਸਭ ਤਿਆਰ ਹੈ!';

  @override
  String get yourProgress => 'ਤੁਹਾਡੀ ਤਰੱਕੀ';

  @override
  String get continueLabel => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get amethyst => 'ਐਮਥਿਸਟ';

  @override
  String get indonesian => 'ਇੰਡੋਨੇਸ਼ੀਆਈ';

  @override
  String get turkish => 'ਤੁਰਕੀ';

  @override
  String get vietnamese => 'ਵੀਅਤਨਾਮੀ';

  @override
  String get turquoise => 'ਫ਼ਿਰੋਜ਼ਾ';

  @override
  String get wood => 'ਲੱਕੜ';

  @override
  String get left => 'ਬਾਕੀ';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'ਆਪਣੀ ਹੋਮ ਸਕ੍ਰੀਨ ਉੱਤੇ ਪ੍ਰੇਰਿਤ ਰਹੋ।';

  @override
  String get settings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get rounds => 'ਦੌਰ';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'ਨਮਾਜ਼ ਰੀਮਾਈਂਡਰ ਅਤੇ ਫੁੱਲ-ਸਕ੍ਰੀਨ ਅਲਾਰਮ';

  @override
  String get holyMessage => 'ਰੋਜ਼ਾਨਾ ਰੀਮਾਈਂਡਰ';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'ਐਪ ਦੀਆਂ ਸਾਰੀਆਂ ਸੈਟਿੰਗਾਂ ਇੱਕ ਥਾਂ';

  @override
  String get aboutQuranProDescription =>
      'ਨਮਾਜ਼ ਦੇ ਸਮੇਂ, ਕਿਬਲਾ, ਕੁਰਾਨ ਪੜ੍ਹਨਾ ਅਤੇ ਤਸਬੀਹ ਇੱਕ ਰੋਜ਼ਾਨਾ ਸਾਥੀ ਵਿੱਚ।';

  @override
  String get feedbackDescription =>
      'support@quranpro.app ਉੱਤੇ ਫੀਡਬੈਕ ਭੇਜੋ। ਤੁਹਾਡੇ ਸੁਝਾਅ ਨਮਾਜ਼, ਕੁਰਾਨ, ਕਿਬਲਾ ਅਤੇ ਤਸਬੀਹ ਨੂੰ ਬਿਹਤਰ ਬਣਾਉਣ ਵਿੱਚ ਮਦਦ ਕਰਦੇ ਹਨ।';

  @override
  String get stopAudio => 'ਆਡੀਓ ਰੋਕੋ';

  @override
  String get previousAyah => 'ਪਿਛਲੀ ਆਇਤ';

  @override
  String get nextAyah => 'ਅਗਲੀ ਆਇਤ';

  @override
  String get reminderRing => 'ਆਵਾਜ਼ ਚਾਲੂ';

  @override
  String get reminderVibrate => 'ਸਿਰਫ਼ ਵਾਈਬ੍ਰੇਸ਼ਨ';

  @override
  String get reminderSilent => 'ਬੰਦ';

  @override
  String get darkMode => 'ਡਾਰਕ ਮੋਡ';

  @override
  String get unlimited => 'ਅਸੀਮਤ';

  @override
  String get skip => 'ਛੱਡੋ';

  @override
  String get productUnavailableFriendly =>
      'ਇਹ ਆਈਟਮ ਇਸ ਵੇਲੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ। ਕਿਰਪਾ ਕਰਕੇ ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get restorePurchases => 'ਖਰੀਦਾਂ ਮੁੜ ਬਹਾਲ ਕਰੋ';

  @override
  String get calibratingCompass =>
      'ਕੈਲੀਬ੍ਰੇਟ ਹੋ ਰਿਹਾ ਹੈ… ਫ਼ੋਨ ਨੂੰ 8 ਦੀ ਸ਼ਕਲ ਵਿੱਚ ਹਿਲਾਓ';

  @override
  String get estimatedLocation => 'ਅੰਦਾਜ਼ਨ ਟਿਕਾਣਾ';

  @override
  String get exploreMore => 'ਖੋਜੋ';

  @override
  String get dailyToolkit => 'ਰੋਜ਼ਾਨਾ ਇਸਲਾਮੀ ਟੂਲਕਿੱਟ';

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
  String get namesOfAllah => 'ਅੱਲਾਹ ਦੇ 99 ਨਾਮ';

  @override
  String get asmaUlHusna => 'ਅਸਮਾਉਲ ਹੁਸਨਾ';

  @override
  String get searchNames => 'ਨਾਮ ਜਾਂ ਅਰਥ ਖੋਜੋ';

  @override
  String get noNamesFound => 'ਕੋਈ ਨਾਮ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get islamicCalendar => 'ਇਸਲਾਮੀ ਕੈਲੰਡਰ';

  @override
  String get hijriCalendarSubtitle => 'ਹਿਜਰੀ ਤਾਰੀਖ਼ਾਂ ਅਤੇ ਇਸਲਾਮੀ ਸਮਾਗਮ';

  @override
  String get upcomingIslamicEvents => 'ਆਉਣ ਵਾਲੇ ਸਮਾਗਮ';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨਾਂ ਵਿੱਚ',
      one: 'ਕੱਲ੍ਹ',
      zero: 'ਅੱਜ',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ਇਸਲਾਮੀ ਨਵਾਂ ਸਾਲ';

  @override
  String get eventAshura => 'ਆਸ਼ੂਰਾ ਦਾ ਦਿਨ';

  @override
  String get eventMawlid => 'ਮੌਲਿਦ ਅਨ-ਨਬੀ';

  @override
  String get eventIsraMiraj => 'ਇਸਰਾ ਅਤੇ ਮਿਅਰਾਜ';

  @override
  String get eventMidShaban => 'ਸ਼ਅਬਾਨ ਦਾ ਵਿਚਕਾਰਲਾ ਦਿਨ';

  @override
  String get eventRamadanStart => 'ਰਮਜ਼ਾਨ ਦੀ ਸ਼ੁਰੂਆਤ';

  @override
  String get eventLaylatAlQadr => 'ਲੈਲਤੁਲ ਕਦਰ';

  @override
  String get eventEidAlFitr => 'ਈਦ ਅਲ-ਫ਼ਿਤਰ';

  @override
  String get eventArafah => 'ਅਰਫ਼ਾ ਦਾ ਦਿਨ';

  @override
  String get eventEidAlAdha => 'ਈਦ ਅਲ-ਅਜ਼ਹਾ';

  @override
  String get hijriDateNote =>
      'ਹਿਜਰੀ ਤਾਰੀਖ਼ਾਂ ਗਣਨਾ ਨਾਲ ਕੱਢੀਆਂ ਗਈਆਂ ਹਨ (ਉਮ ਅਲ-ਕੁਰਾ) ਅਤੇ ਤੁਹਾਡੇ ਇਲਾਕੇ ਦੇ ਚੰਦ ਦੀ ਦਿੱਖ ਤੋਂ ਇੱਕ ਦਿਨ ਵੱਖਰੀਆਂ ਹੋ ਸਕਦੀਆਂ ਹਨ।';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'ਤੁਹਾਡੇ ਵਿੱਚੋਂ ਸਭ ਤੋਂ ਉੱਤਮ ਉਹ ਹਨ ਜਿਨ੍ਹਾਂ ਦਾ ਸੁਭਾਅ ਅਤੇ ਚਰਿੱਤਰ ਸਭ ਤੋਂ ਚੰਗਾ ਹੈ। (ਸਹੀਹ ਬੁਖ਼ਾਰੀ)';

  @override
  String get holyMessageText2 =>
      'ਅੱਲਾਹ ਤੁਹਾਡੀਆਂ ਸ਼ਕਲਾਂ ਅਤੇ ਮਾਲ-ਦੌਲਤ ਨੂੰ ਨਹੀਂ ਦੇਖਦਾ, ਸਗੋਂ ਉਹ ਤੁਹਾਡੇ ਦਿਲਾਂ ਅਤੇ ਅਮਲਾਂ ਨੂੰ ਦੇਖਦਾ ਹੈ। (ਮੁਸਲਿਮ)';

  @override
  String get holyMessageText3 =>
      'ਅੱਲਾਹ ਨੂੰ ਸਭ ਤੋਂ ਪਿਆਰੇ ਅਮਲ ਉਹ ਹਨ ਜੋ ਸਭ ਤੋਂ ਨਿਰੰਤਰ ਹੋਣ, ਭਾਵੇਂ ਛੋਟੇ ਹੋਣ। (ਬੁਖ਼ਾਰੀ)';

  @override
  String get holyMessageText4 =>
      'ਨਰਮੀ ਈਮਾਨ ਦੀ ਨਿਸ਼ਾਨੀ ਹੈ, ਅਤੇ ਜਿਸ ਵਿੱਚ ਨਰਮੀ ਨਹੀਂ, ਉਸ ਵਿੱਚ ਈਮਾਨ ਨਹੀਂ। (ਮੁਸਲਿਮ)';

  @override
  String get holyMessageText5 => 'ਭਲੀ ਗੱਲ ਕਹੋ ਜਾਂ ਚੁੱਪ ਰਹੋ। (ਬੁਖ਼ਾਰੀ)';

  @override
  String get aboutTagline =>
      'ਨਮਾਜ਼, ਕੁਰਾਨ ਅਤੇ ਅੱਲਾਹ ਦੇ ਜ਼ਿਕਰ ਲਈ ਤੁਹਾਡਾ ਰੋਜ਼ਾਨਾ ਸਾਥੀ।';

  @override
  String get aboutFeaturesTitle => 'ਅੰਦਰ ਕੀ ਹੈ';

  @override
  String get aboutFeaturePrayerTitle => 'ਨਮਾਜ਼ ਦੇ ਸਮੇਂ ਅਤੇ ਅਜ਼ਾਨ';

  @override
  String get aboutFeaturePrayerBody =>
      'ਤੁਹਾਡੇ ਟਿਕਾਣੇ ਲਈ ਸਹੀ ਸਮੇਂ, ਫੁੱਲ-ਸਕ੍ਰੀਨ ਅਜ਼ਾਨ ਅਲਾਰਮ ਸਮੇਤ।';

  @override
  String get aboutFeatureQiblaTitle => 'ਕਿਬਲੇ ਦੀ ਦਿਸ਼ਾ';

  @override
  String get aboutFeatureQiblaBody =>
      'ਤੁਸੀਂ ਜਿੱਥੇ ਵੀ ਹੋਵੋ, ਕਾਅਬੇ ਵੱਲ ਇਸ਼ਾਰਾ ਕਰਦਾ ਕੰਪਾਸ।';

  @override
  String get aboutFeatureQuranTitle => 'ਕੁਰਾਨ ਪੜ੍ਹੋ';

  @override
  String get aboutFeatureQuranBody =>
      'ਸਾਰੀਆਂ 114 ਸੂਰਤਾਂ, ਜਿੱਥੋਂ ਛੱਡਿਆ ਉੱਥੋਂ ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਬੁੱਕਮਾਰਕ ਸਮੇਤ।';

  @override
  String get aboutFeatureTasbihTitle => 'ਡਿਜੀਟਲ ਤਸਬੀਹ';

  @override
  String get aboutFeatureTasbihBody => 'ਇੱਕ ਟੈਪ ਨਾਲ ਆਪਣਾ ਜ਼ਿਕਰ ਗਿਣੋ।';

  @override
  String get aboutFeatureNamesTitle => '99 ਨਾਮ ਅਤੇ ਇਸਲਾਮੀ ਕੈਲੰਡਰ';

  @override
  String get aboutFeatureNamesBody =>
      'ਅਸਮਾਉਲ ਹੁਸਨਾ, ਹਿਜਰੀ ਤਾਰੀਖ਼ਾਂ ਅਤੇ ਇਸਲਾਮੀ ਤਿਉਹਾਰ।';

  @override
  String get aboutFeatureReminderTitle => 'ਰੋਜ਼ਾਨਾ ਰੀਮਾਈਂਡਰ ਅਤੇ ਸਟ੍ਰੀਕ';

  @override
  String get aboutFeatureReminderBody =>
      'ਹਰ ਰੋਜ਼ ਇੱਕ ਹਦੀਸ ਅਤੇ ਨਿਰੰਤਰ ਰਹਿਣ ਵਿੱਚ ਮਦਦ ਕਰਨ ਵਾਲੀਆਂ ਸਟ੍ਰੀਕਾਂ।';

  @override
  String get prayerTracker => 'ਨਮਾਜ਼ ਟ੍ਰੈਕਰ';

  @override
  String get prayerTrackerSubtitle => 'ਨਮਾਜ਼ ਪੜ੍ਹਨ ਤੋਂ ਬਾਅਦ ਨਿਸ਼ਾਨ ਲਗਾਓ';

  @override
  String prayedToday(int count) {
    return 'ਅੱਜ $count/5 ਨਮਾਜ਼ਾਂ ਪੜ੍ਹੀਆਂ';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer ਨੂੰ ਪੜ੍ਹੀ ਹੋਈ ਵਜੋਂ ਨਿਸ਼ਾਨਬੱਧ ਕਰੋ';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer ਦਾ ਸਮਾਂ ਅਜੇ ਸ਼ੁਰੂ ਨਹੀਂ ਹੋਇਆ';
  }

  @override
  String get tapTimelineToMark => 'ਨਿਸ਼ਾਨ ਲਗਾਉਣ ਲਈ ਨਮਾਜ਼ ਦੇ ਸਮੇਂ \'ਤੇ ਟੈਪ ਕਰੋ';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer ਪੜ੍ਹੀ ਹੋਈ ਵਜੋਂ ਨਿਸ਼ਾਨਬੱਧ (+10 ਹਸਨਾਤ)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦਿਨਾਂ ਦੀ ਸਟ੍ਰੀਕ',
      one: '1 ਦਿਨ ਦੀ ਸਟ੍ਰੀਕ',
      zero: 'ਅਜੇ ਕੋਈ ਸਟ੍ਰੀਕ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'ਪੂਰਨਤਾ';

  @override
  String get totalPrayersLogged => 'ਦਰਜ ਕੀਤੀਆਂ ਨਮਾਜ਼ਾਂ';

  @override
  String get todayPrayers => 'ਅੱਜ';

  @override
  String get fullDayStreakHint =>
      'ਸਟ੍ਰੀਕ ਵਿੱਚ ਉਹ ਦਿਨ ਗਿਣੇ ਜਾਂਦੇ ਹਨ ਜਿਨ੍ਹਾਂ ਵਿੱਚ ਪੰਜੇ ਨਮਾਜ਼ਾਂ ਨਿਸ਼ਾਨਬੱਧ ਹੋਣ।';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'ਇਸ਼ਤਿਹਾਰਾਂ ਤੋਂ ਬਿਨਾਂ ਪੂਰੀ ਤਰ੍ਹਾਂ ਆਪਣੀ ਇਬਾਦਤ ਉੱਤੇ ਧਿਆਨ ਦਿਓ।';

  @override
  String get paywallChoosePlan => 'ਆਪਣੀ ਯੋਜਨਾ ਚੁਣੋ';

  @override
  String paywallContinue(String price) {
    return 'ਜਾਰੀ ਰੱਖੋ · $price';
  }

  @override
  String get paywallOneTimeNote => 'ਇੱਕ ਵਾਰ ਦਾ ਭੁਗਤਾਨ। ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਨਹੀਂ।';

  @override
  String get paywallBenefitNoAds => 'ਕਿਸੇ ਵੀ ਸਕ੍ਰੀਨ ਉੱਤੇ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ';

  @override
  String get paywallBenefitFocus => 'ਬਿਨਾਂ ਰੁਕਾਵਟ ਕੁਰਾਨ ਪੜ੍ਹੋ ਅਤੇ ਨਮਾਜ਼ ਪੜ੍ਹੋ';

  @override
  String get paywallBenefitLifetime => 'ਇੱਕ ਵਾਰ ਭੁਗਤਾਨ ਕਰੋ, ਹਮੇਸ਼ਾ ਲਈ ਰੱਖੋ';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro ਦੇ ਭਵਿੱਖੀ ਅੱਪਡੇਟਾਂ ਦਾ ਸਮਰਥਨ ਕਰੋ';

  @override
  String get paywallLifetime => 'ਉਮਰ ਭਰ';

  @override
  String get periodModeTitle => 'ਮਾਹਵਾਰੀ ਮੋਡ';

  @override
  String get periodModeOff =>
      'ਜਿਨ੍ਹਾਂ ਦਿਨਾਂ ਵਿੱਚ ਤੁਸੀਂ ਨਮਾਜ਼ ਨਹੀਂ ਪੜ੍ਹਦੇ, ਟ੍ਰੈਕਿੰਗ ਰੋਕ ਦਿਓ। ਤੁਹਾਡੀ ਸਟ੍ਰੀਕ ਬਣੀ ਰਹੇਗੀ।';

  @override
  String periodModeOn(String date) {
    return '$date ਤੋਂ ਚਾਲੂ। ਇਹ ਦਿਨ ਤੁਹਾਡੀ ਸਟ੍ਰੀਕ ਨਹੀਂ ਤੋੜਦੇ।';
  }

  @override
  String get periodExcusedDay => 'ਛੋਟ';

  @override
  String get periodLongPressHint =>
      'ਤਾਰੀਖ਼ ਨੂੰ ਛੋਟ ਵਾਲੇ ਦਿਨ ਵਜੋਂ ਨਿਸ਼ਾਨਬੱਧ ਕਰਨ ਲਈ ਦੇਰ ਤੱਕ ਦਬਾਓ।';

  @override
  String get fridayReminderTitle => 'ਜੁੰਮਾ ਮੁਬਾਰਕ';

  @override
  String get fridayReminderBody =>
      'ਅੱਜ ਸ਼ੁੱਕਰਵਾਰ ਹੈ: ਜੁੰਮੇ ਦੀ ਤਿਆਰੀ ਕਰੋ ਅਤੇ ਸੂਰਤ ਅਲ-ਕਹਫ਼ ਪੜ੍ਹੋ।';

  @override
  String get fridayReminderSetting => 'ਸ਼ੁੱਕਰਵਾਰ ਦਾ ਰੀਮਾਈਂਡਰ';

  @override
  String get fridayReminderSettingSubtitle =>
      'ਜੁੰਮਾ ਅਤੇ ਸੂਰਤ ਅਲ-ਕਹਫ਼, ਸ਼ੁੱਕਰਵਾਰ ਸਵੇਰੇ 10:00';

  @override
  String get azkarMorning => 'ਸਵੇਰ ਦੇ ਅਜ਼ਕਾਰ';

  @override
  String get azkarEvening => 'ਸ਼ਾਮ ਦੇ ਅਜ਼ਕਾਰ';

  @override
  String get azkarMorningReminderBody =>
      'ਸਵੇਰ ਦੇ ਜ਼ਿਕਰ ਨਾਲ ਆਪਣੇ ਦਿਨ ਦੀ ਸ਼ੁਰੂਆਤ ਕਰੋ।';

  @override
  String get azkarEveningReminderBody => 'ਸ਼ਾਮ ਦੇ ਜ਼ਿਕਰ ਦਾ ਸਮਾਂ ਹੋ ਗਿਆ ਹੈ।';

  @override
  String get azkarReminderSetting => 'ਅਜ਼ਕਾਰ ਰੀਮਾਈਂਡਰ';

  @override
  String get azkarReminderSettingSubtitle => 'ਸਵੇਰੇ 7:00 ਅਤੇ ਸ਼ਾਮ 17:00';

  @override
  String get islamicRemindersChannel => 'ਇਸਲਾਮੀ ਰੀਮਾਈਂਡਰ';

  @override
  String get addHomeWidget => 'ਹੋਮ ਸਕ੍ਰੀਨ ਵਿਜੇਟ ਜੋੜੋ';

  @override
  String get addHomeWidgetSubtitle => 'ਅਗਲੀ ਨਮਾਜ਼ ਅਤੇ ਕਾਊਂਟਡਾਊਨ ਇੱਕ ਨਜ਼ਰ ਵਿੱਚ';

  @override
  String get addHomeWidgetUnsupported =>
      'ਤੁਹਾਡਾ ਲਾਂਚਰ ਐਪ ਵਿੱਚੋਂ ਵਿਜੇਟ ਨਹੀਂ ਜੋੜ ਸਕਦਾ। ਹੋਮ ਸਕ੍ਰੀਨ ਨੂੰ ਦੇਰ ਤੱਕ ਦਬਾਓ, ਵਿਜੇਟ ਖੋਲ੍ਹੋ ਅਤੇ Quran Pro ਚੁਣੋ।';

  @override
  String get countdownNotification => 'ਸੂਚਨਾਵਾਂ ਵਿੱਚ ਕਾਊਂਟਡਾਊਨ';

  @override
  String get countdownNotificationSubtitle =>
      'ਅਗਲੀ ਨਮਾਜ਼ ਅਤੇ ਬਾਕੀ ਸਮਾਂ ਸੂਚਨਾ ਪੱਟੀ ਵਿੱਚ ਰੱਖੋ';

  @override
  String get azkarTitle => 'ਦੁਆਵਾਂ ਅਤੇ ਅਜ਼ਕਾਰ';

  @override
  String get azkarSubtitle => 'ਹਿਸਨ ਅਲ-ਮੁਸਲਿਮ ਤੋਂ ਰੋਜ਼ਾਨਾ ਜ਼ਿਕਰ';

  @override
  String azkarCount(int count) {
    return '$count ਅਜ਼ਕਾਰ';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× ਦੁਹਰਾਓ';
  }

  @override
  String get azkarTapToCount => 'ਗਿਣਨ ਲਈ ਕਾਰਡ ਉੱਤੇ ਟੈਪ ਕਰੋ';

  @override
  String get azkarDone => 'ਪੂਰਾ';

  @override
  String get azkarAllDone => 'ਸਭ ਪੂਰਾ ਹੋ ਗਿਆ। ਅੱਲਾਹ ਇਹ ਤੁਹਾਡੇ ਤੋਂ ਕਬੂਲ ਕਰੇ।';

  @override
  String get azkarReset => 'ਦੁਬਾਰਾ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String azkarSource(String source) {
    return 'ਸਰੋਤ: $source';
  }

  @override
  String get azkarCatMorning => 'ਸਵੇਰ';

  @override
  String get azkarCatEvening => 'ਸ਼ਾਮ';

  @override
  String get azkarCatAfterPrayer => 'ਨਮਾਜ਼ ਤੋਂ ਬਾਅਦ';

  @override
  String get azkarCatSleep => 'ਸੌਣ ਤੋਂ ਪਹਿਲਾਂ';

  @override
  String get azkarCatWaking => 'ਜਾਗਣ ਵੇਲੇ';

  @override
  String get azkarCatAdhan => 'ਅਜ਼ਾਨ';

  @override
  String get azkarCatWudu => 'ਵੁਜ਼ੂ';

  @override
  String get azkarCatMosque => 'ਮਸਜਿਦ';

  @override
  String get azkarCatHome => 'ਘਰੋਂ ਨਿਕਲਣਾ ਅਤੇ ਦਾਖ਼ਲ ਹੋਣਾ';

  @override
  String get azkarCatFood => 'ਖਾਣਾ ਖਾਣ ਵੇਲੇ';

  @override
  String get azkarCatTravel => 'ਸਫ਼ਰ';

  @override
  String get azkarCatDistress => 'ਚਿੰਤਾ ਅਤੇ ਮੁਸੀਬਤ';

  @override
  String get azkarCatForgiveness => 'ਮਾਫ਼ੀ ਮੰਗਣਾ';

  @override
  String get azkarCatPraise => 'ਅੱਲਾਹ ਦੀ ਵਡਿਆਈ';

  @override
  String get widgetPromptTitle => 'ਹੋਮ ਸਕ੍ਰੀਨ ਉੱਤੇ ਨਮਾਜ਼ ਦੇ ਸਮੇਂ';

  @override
  String get widgetPromptBody =>
      'ਐਪ ਖੋਲ੍ਹੇ ਬਿਨਾਂ ਅਗਲੀ ਨਮਾਜ਼ ਅਤੇ ਲਾਈਵ ਕਾਊਂਟਡਾਊਨ ਦੇਖੋ।';

  @override
  String get widgetPromptAdd => 'ਵਿਜੇਟ ਜੋੜੋ';

  @override
  String get widgetPromptLater => 'ਸ਼ਾਇਦ ਬਾਅਦ ਵਿੱਚ';

  @override
  String get khatmTitle => 'ਖ਼ਤਮ ਯੋਜਨਾ';

  @override
  String get khatmSubtitle => 'ਪੂਰਾ ਕੁਰਾਨ ਸਮੇਂ ਸਿਰ ਮੁਕੰਮਲ ਕਰੋ';

  @override
  String get khatmChoosePlan => 'ਕੁਰਾਨ ਮੁਕੰਮਲ ਕਰਨ ਦੀ ਮਿਆਦ';

  @override
  String khatmDays(int days) {
    return '$days ਦਿਨ';
  }

  @override
  String get khatmStart => 'ਯੋਜਨਾ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get khatmToday => 'ਅੱਜ ਦੀ ਤਿਲਾਵਤ';

  @override
  String khatmPages(int from, int to) {
    return 'ਪੰਨੇ $from – $to';
  }

  @override
  String get khatmMarkDone => 'ਮੈਂ ਅੱਜ ਦਾ ਹਿੱਸਾ ਪੜ੍ਹ ਲਿਆ';

  @override
  String get khatmTodayDone => 'ਅੱਜ ਦਾ ਹਿੱਸਾ ਪੂਰਾ ਹੋ ਗਿਆ';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ਪੰਨੇ';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days ਦਿਨ ਬਾਕੀ';
  }

  @override
  String get khatmCurrentPage => 'ਪੜ੍ਹੇ ਗਏ ਪੰਨੇ';

  @override
  String get khatmFinished =>
      'ਤੁਸੀਂ ਕੁਰਾਨ ਮੁਕੰਮਲ ਕਰ ਲਿਆ! ਅੱਲਾਹ ਇਸਨੂੰ ਕਬੂਲ ਕਰੇ।';

  @override
  String get khatmStartAgain => 'ਨਵਾਂ ਖ਼ਤਮ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String khatmCompleted(int count) {
    return 'ਮੁਕੰਮਲ ਖ਼ਤਮ: $count';
  }

  @override
  String get khatmChangePlan => 'ਯੋਜਨਾ ਬਦਲੋ';

  @override
  String get qadaTitle => 'ਕਜ਼ਾ ਨਮਾਜ਼ਾਂ';

  @override
  String get qadaSubtitle => 'ਛੁੱਟੀਆਂ ਨਮਾਜ਼ਾਂ ਪੂਰੀਆਂ ਕਰਨ ਲਈ ਟ੍ਰੈਕ ਕਰੋ';

  @override
  String qadaOwedTotal(int count) {
    return '$count ਨਮਾਜ਼ਾਂ ਪੂਰੀਆਂ ਕਰਨੀਆਂ ਹਨ';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count ਪੂਰੀਆਂ ਕੀਤੀਆਂ';
  }

  @override
  String get qadaMakeUp => 'ਇੱਕ ਪੂਰੀ ਕੀਤੀ';

  @override
  String get qadaEstimate => 'ਛੁੱਟੇ ਦਿਨ ਜੋੜੋ';

  @override
  String get qadaEstimateHint => 'ਹਰ ਦਿਨ ਲਈ ਹਰ ਨਮਾਜ਼ ਦੀ ਇੱਕ-ਇੱਕ ਜੋੜਦਾ ਹੈ';

  @override
  String get qadaDaysField => 'ਦਿਨ';

  @override
  String get qadaAdd => 'ਜੋੜੋ';

  @override
  String khatmPerDay(int pages) {
    return 'ਰੋਜ਼ਾਨਾ ਲਗਭਗ $pages ਪੰਨੇ';
  }

  @override
  String get zakatTitle => 'ਜ਼ਕਾਤ ਕੈਲਕੁਲੇਟਰ';

  @override
  String get zakatSubtitle => 'ਨਿਸਾਬ ਤੋਂ ਉੱਪਰ ਦੀ ਬੱਚਤ ਦਾ 2.5%';

  @override
  String get zakatAssets => 'ਤੁਹਾਡੀ ਮਲਕੀਅਤ';

  @override
  String get zakatCash => 'ਨਕਦੀ ਅਤੇ ਬੈਂਕ ਬਕਾਇਆ';

  @override
  String get zakatGoldGrams => 'ਸੋਨਾ (ਗ੍ਰਾਮ)';

  @override
  String get zakatSilverGrams => 'ਚਾਂਦੀ (ਗ੍ਰਾਮ)';

  @override
  String get zakatInvestments => 'ਨਿਵੇਸ਼ ਅਤੇ ਵਪਾਰਕ ਮਾਲ';

  @override
  String get zakatReceivables => 'ਤੁਹਾਡੇ ਵੱਲ ਬਕਾਇਆ ਪੈਸੇ';

  @override
  String get zakatDebts => 'ਹੁਣ ਚੁਕਾਉਣ ਯੋਗ ਕਰਜ਼ੇ';

  @override
  String get zakatPrices => 'ਅੱਜ ਦੀਆਂ ਕੀਮਤਾਂ (ਪ੍ਰਤੀ ਗ੍ਰਾਮ)';

  @override
  String get zakatGoldPrice => 'ਸੋਨੇ ਦੀ ਕੀਮਤ';

  @override
  String get zakatSilverPrice => 'ਚਾਂਦੀ ਦੀ ਕੀਮਤ';

  @override
  String get zakatNisabBasis => 'ਨਿਸਾਬ ਦਾ ਆਧਾਰ';

  @override
  String get zakatGoldNisab => 'ਸੋਨਾ (85 ਗ੍ਰਾਮ)';

  @override
  String get zakatSilverNisab => 'ਚਾਂਦੀ (595 ਗ੍ਰਾਮ)';

  @override
  String get zakatNetWealth => 'ਜ਼ਕਾਤ ਯੋਗ ਦੌਲਤ';

  @override
  String get zakatNisab => 'ਨਿਸਾਬ';

  @override
  String get zakatDue => 'ਦੇਣਯੋਗ ਜ਼ਕਾਤ';

  @override
  String get zakatBelowNisab => 'ਨਿਸਾਬ ਤੋਂ ਘੱਟ: ਕੋਈ ਜ਼ਕਾਤ ਲਾਜ਼ਮੀ ਨਹੀਂ।';

  @override
  String get zakatNeedPrice => 'ਨਿਸਾਬ ਕੱਢਣ ਲਈ ਸੋਨੇ ਜਾਂ ਚਾਂਦੀ ਦੀ ਕੀਮਤ ਦਰਜ ਕਰੋ।';

  @override
  String get zakatDisclaimer =>
      'ਪੂਰਾ ਚੰਦਰ ਸਾਲ ਰੱਖੀ ਦੌਲਤ ਉੱਤੇ ਜ਼ਕਾਤ ਲਾਜ਼ਮੀ ਹੈ। ਖ਼ਾਸ ਹਾਲਤਾਂ ਲਈ ਕਿਸੇ ਵਿਦਵਾਨ ਤੋਂ ਪੁੱਛੋ।';

  @override
  String get ramadanTitle => 'ਰਮਜ਼ਾਨ';

  @override
  String get ramadanSubtitle => 'ਸਹਿਰੀ, ਇਫ਼ਤਾਰ ਅਤੇ ਤੁਹਾਡੇ ਰੋਜ਼ੇ';

  @override
  String ramadanDaysUntil(int days) {
    return 'ਰਮਜ਼ਾਨ ਤੱਕ $days ਦਿਨ';
  }

  @override
  String ramadanDayOf(int day) {
    return 'ਰਮਜ਼ਾਨ ਦਾ ਦਿਨ $day';
  }

  @override
  String get ramadanSuhoorEnds => 'ਸਹਿਰੀ ਦਾ ਅੰਤ';

  @override
  String get ramadanIftar => 'ਇਫ਼ਤਾਰ';

  @override
  String get ramadanUntilIftar => 'ਇਫ਼ਤਾਰ ਤੱਕ';

  @override
  String get ramadanUntilSuhoor => 'ਸਹਿਰੀ ਖ਼ਤਮ ਹੋਣ ਤੱਕ';

  @override
  String get ramadanFastLog => 'ਮੇਰੇ ਰੋਜ਼ੇ';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total ਦਿਨ ਰੋਜ਼ਾ ਰੱਖਿਆ';
  }

  @override
  String get ramadanFastHint =>
      'ਰੋਜ਼ਾ ਰੱਖਣ ਦਾ ਨਿਸ਼ਾਨ ਲਗਾਉਣ ਲਈ ਦਿਨ ਉੱਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get ramadanSuhoorReminder => 'ਸਹਿਰੀ ਰੀਮਾਈਂਡਰ';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'ਰਮਜ਼ਾਨ ਦੌਰਾਨ ਫ਼ਜਰ ਤੋਂ 45 ਮਿੰਟ ਪਹਿਲਾਂ';

  @override
  String get ramadanSuhoorNotificationTitle => 'ਸਹਿਰੀ ਦਾ ਸਮਾਂ';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'ਫ਼ਜਰ $time ਵਜੇ ਹੈ। ਉਸ ਤੋਂ ਪਹਿਲਾਂ ਖਾ-ਪੀ ਲਓ।';
  }

  @override
  String get ramadanNeedLocation =>
      'ਸਹਿਰੀ ਅਤੇ ਇਫ਼ਤਾਰ ਲਈ ਨਮਾਜ਼ ਦੇ ਸਮੇਂ ਲੋੜੀਂਦੇ ਹਨ।';

  @override
  String get ramadanDuaIftar => 'ਇਫ਼ਤਾਰ ਦੀ ਦੁਆ';

  @override
  String get azkarCatIftar => 'ਰੋਜ਼ਾ ਖੋਲ੍ਹਣਾ';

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
  String get verseOfTheDay => 'ਅੱਜ ਦੀ ਆਇਤ';

  @override
  String get shortcutsNow => 'ਹੁਣ ਲਈ';

  @override
  String get shortcutKhatmToday => 'ਅੱਜ ਦੀ ਕੁਰਾਨ ਤਿਲਾਵਤ';

  @override
  String get shortcutStartKhatm => 'ਖ਼ਤਮ ਦੀ ਯੋਜਨਾ ਬਣਾਓ';

  @override
  String get hifzTitle => 'ਕੰਠ ਕਰੋ';

  @override
  String get hifzSubtitle => 'ਆਇਤਾਂ ਨੂੰ ਉਦੋਂ ਤੱਕ ਦੁਹਰਾਓ ਜਦੋਂ ਤੱਕ ਯਾਦ ਨਾ ਹੋ ਜਾਣ';

  @override
  String hifzRange(int from, int to) {
    return 'ਆਇਤਾਂ $from – $to';
  }

  @override
  String get hifzRepeatEach => 'ਹਰ ਆਇਤ ਦੁਹਰਾਓ';

  @override
  String get hifzRounds => 'ਪੂਰੀ ਹੱਦ ਦੁਹਰਾਓ';

  @override
  String get hifzEndless => 'ਜਦੋਂ ਤੱਕ ਮੈਂ ਨਾ ਰੋਕਾਂ';

  @override
  String get hifzHideText => 'ਅਰਬੀ ਪਾਠ ਲੁਕਾਓ';

  @override
  String get hifzHideTextHint => 'ਆਪਣੇ ਆਪ ਨੂੰ ਪਰਖਣ ਲਈ ਆਇਤ ਉੱਤੇ ਟੈਪ ਕਰੋ';

  @override
  String get hifzStart => 'ਕੰਠ ਕਰਨਾ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get hifzStop => 'ਰੋਕੋ';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'ਆਇਤ $ayah · $rep/$reps · ਦੌਰ $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'ਵੁਜ਼ੂ ਅਤੇ ਨਮਾਜ਼ ਗਾਈਡ';

  @override
  String get guideSubtitle => 'ਕਦਮ-ਦਰ-ਕਦਮ';

  @override
  String get guideWudu => 'ਵੁਜ਼ੂ';

  @override
  String get guideSalah => 'ਨਮਾਜ਼';

  @override
  String get guideNote =>
      'ਆਮ ਸੁੰਨੀ ਤਰੀਕੇ ਅਨੁਸਾਰ। ਕੁਝ ਵੇਰਵੇ ਮਸਲਕਾਂ ਵਿੱਚ ਵੱਖਰੇ ਹੋ ਸਕਦੇ ਹਨ; ਜੋ ਤੁਹਾਨੂੰ ਸਿਖਾਇਆ ਗਿਆ ਹੈ ਉਸੇ ਦੀ ਪਾਲਣਾ ਕਰੋ।';

  @override
  String guideStep(int n) {
    return 'ਕਦਮ $n';
  }

  @override
  String get wudu1T => 'ਨੀਅਤ ਅਤੇ ਬਿਸਮਿੱਲਾਹ';

  @override
  String get wudu1B => 'ਦਿਲ ਵਿੱਚ ਵੁਜ਼ੂ ਕਰਨ ਦੀ ਨੀਅਤ ਕਰੋ, ਫਿਰ ਬਿਸਮਿੱਲਾਹ ਕਹੋ।';

  @override
  String get wudu2T => 'ਹੱਥ ਧੋਵੋ';

  @override
  String get wudu2B =>
      'ਦੋਵੇਂ ਹੱਥ ਗੁੱਟਾਂ ਤੱਕ ਤਿੰਨ ਵਾਰ ਧੋਵੋ, ਉਂਗਲਾਂ ਦੇ ਵਿਚਕਾਰ ਵੀ।';

  @override
  String get wudu3T => 'ਕੁਰਲੀ ਕਰੋ';

  @override
  String get wudu3B => 'ਮੂੰਹ ਵਿੱਚ ਪਾਣੀ ਲੈ ਕੇ ਘੁੰਮਾਓ ਅਤੇ ਥੁੱਕ ਦਿਓ, ਤਿੰਨ ਵਾਰ।';

  @override
  String get wudu4T => 'ਨੱਕ ਸਾਫ਼ ਕਰੋ';

  @override
  String get wudu4B =>
      'ਸੱਜੇ ਹੱਥ ਨਾਲ ਨੱਕ ਵਿੱਚ ਪਾਣੀ ਖਿੱਚੋ ਅਤੇ ਖੱਬੇ ਹੱਥ ਨਾਲ ਝਾੜੋ, ਤਿੰਨ ਵਾਰ।';

  @override
  String get wudu5T => 'ਚਿਹਰਾ ਧੋਵੋ';

  @override
  String get wudu5B =>
      'ਵਾਲਾਂ ਦੀ ਹੱਦ ਤੋਂ ਠੋਡੀ ਤੱਕ ਅਤੇ ਕੰਨ ਤੋਂ ਕੰਨ ਤੱਕ ਪੂਰਾ ਚਿਹਰਾ ਤਿੰਨ ਵਾਰ ਧੋਵੋ।';

  @override
  String get wudu6T => 'ਬਾਹਾਂ ਧੋਵੋ';

  @override
  String get wudu6B =>
      'ਸੱਜੀ ਬਾਂਹ ਉਂਗਲਾਂ ਦੇ ਸਿਰਿਆਂ ਤੋਂ ਕੂਹਣੀ ਸਮੇਤ ਤਿੰਨ ਵਾਰ ਧੋਵੋ, ਫਿਰ ਖੱਬੀ।';

  @override
  String get wudu7T => 'ਸਿਰ ਦਾ ਮਸਹ ਕਰੋ';

  @override
  String get wudu7B =>
      'ਗਿੱਲੇ ਹੱਥਾਂ ਨਾਲ ਸਿਰ ਉੱਤੇ ਅੱਗੇ ਤੋਂ ਪਿੱਛੇ ਅਤੇ ਫਿਰ ਪਿੱਛੋਂ ਅੱਗੇ ਇੱਕ ਵਾਰ ਹੱਥ ਫੇਰੋ।';

  @override
  String get wudu8T => 'ਕੰਨਾਂ ਦਾ ਮਸਹ ਕਰੋ';

  @override
  String get wudu8B =>
      'ਸ਼ਹਾਦਤ ਦੀਆਂ ਉਂਗਲਾਂ ਨਾਲ ਕੰਨਾਂ ਦਾ ਅੰਦਰਲਾ ਹਿੱਸਾ ਅਤੇ ਅੰਗੂਠਿਆਂ ਨਾਲ ਪਿਛਲਾ ਹਿੱਸਾ ਇੱਕ ਵਾਰ ਸਾਫ਼ ਕਰੋ।';

  @override
  String get wudu9T => 'ਪੈਰ ਧੋਵੋ';

  @override
  String get wudu9B =>
      'ਸੱਜਾ ਪੈਰ ਗਿੱਟੇ ਸਮੇਤ ਤਿੰਨ ਵਾਰ ਧੋਵੋ, ਉਂਗਲਾਂ ਦੇ ਵਿਚਕਾਰ ਵੀ, ਫਿਰ ਖੱਬਾ।';

  @override
  String get wudu10T => 'ਵੁਜ਼ੂ ਤੋਂ ਬਾਅਦ ਦੁਆ';

  @override
  String get wudu10B => 'ਗਵਾਹੀ ਦਿਓ ਅਤੇ ਅੱਲਾਹ ਤੋਂ ਪਾਕੀਜ਼ਗੀ ਮੰਗੋ।';

  @override
  String get salah1T => 'ਕਿਬਲੇ ਵੱਲ ਮੂੰਹ ਕਰੋ';

  @override
  String get salah1B =>
      'ਵੁਜ਼ੂ ਨਾਲ ਕਿਬਲੇ ਵੱਲ ਮੂੰਹ ਕਰਕੇ ਖੜ੍ਹੇ ਹੋਵੋ ਅਤੇ ਦਿਲ ਵਿੱਚ ਨਮਾਜ਼ ਦੀ ਨੀਅਤ ਕਰੋ।';

  @override
  String get salah2T => 'ਤਕਬੀਰ-ਏ-ਤਹਰੀਮਾ';

  @override
  String get salah2B => 'ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਹੱਥ ਚੁੱਕੋ ਅਤੇ ਅੱਲਾਹੁ ਅਕਬਰ ਕਹੋ।';

  @override
  String get salah3T => 'ਕਿਆਮ ਅਤੇ ਤਿਲਾਵਤ';

  @override
  String get salah3B =>
      'ਸੱਜਾ ਹੱਥ ਖੱਬੇ ਉੱਤੇ ਰੱਖੋ। ਸੂਰਤ ਅਲ-ਫ਼ਾਤਿਹਾ ਪੜ੍ਹੋ, ਫਿਰ ਕੋਈ ਹੋਰ ਸੂਰਤ ਜਾਂ ਕੁਝ ਆਇਤਾਂ ਪੜ੍ਹੋ।';

  @override
  String get salah4T => 'ਰੁਕੂਅ (ਝੁਕਣਾ)';

  @override
  String get salah4B =>
      'ਅੱਲਾਹੁ ਅਕਬਰ ਕਹਿ ਕੇ ਪਿੱਠ ਸਿੱਧੀ ਅਤੇ ਹੱਥ ਗੋਡਿਆਂ ਉੱਤੇ ਰੱਖ ਕੇ ਝੁਕੋ।';

  @override
  String get salah5T => 'ਰੁਕੂਅ ਤੋਂ ਉੱਠਣਾ';

  @override
  String get salah5B =>
      'ਪਹਿਲਾ ਵਾਕ ਕਹਿੰਦੇ ਹੋਏ ਉੱਠੋ, ਸਿੱਧੇ ਖੜ੍ਹੇ ਹੋ ਕੇ ਦੂਜਾ ਵਾਕ ਕਹੋ।';

  @override
  String get salah6T => 'ਸਜਦਾ';

  @override
  String get salah6B =>
      'ਅੱਲਾਹੁ ਅਕਬਰ ਕਹਿ ਕੇ ਮੱਥਾ ਅਤੇ ਨੱਕ, ਦੋਵੇਂ ਹਥੇਲੀਆਂ, ਦੋਵੇਂ ਗੋਡੇ ਅਤੇ ਪੈਰਾਂ ਦੀਆਂ ਉਂਗਲਾਂ ਜ਼ਮੀਨ ਉੱਤੇ ਟਿਕਾ ਕੇ ਸਜਦਾ ਕਰੋ।';

  @override
  String get salah7T => 'ਦੋ ਸਜਦਿਆਂ ਵਿਚਕਾਰ ਬੈਠਣਾ';

  @override
  String get salah7B =>
      'ਅੱਲਾਹੁ ਅਕਬਰ ਕਹੋ, ਥੋੜ੍ਹਾ ਬੈਠੋ, ਫਿਰ ਇਸੇ ਤਰ੍ਹਾਂ ਦੂਜਾ ਸਜਦਾ ਕਰੋ। ਇਸ ਨਾਲ ਇੱਕ ਰਕਅਤ ਪੂਰੀ ਹੁੰਦੀ ਹੈ।';

  @override
  String get salah8T => 'ਤਸ਼ਹੁਦ';

  @override
  String get salah8B => 'ਹਰ ਦੂਜੀ ਰਕਅਤ ਤੋਂ ਬਾਅਦ ਬੈਠ ਕੇ ਤਸ਼ਹੁਦ ਪੜ੍ਹੋ।';

  @override
  String get salah9T => 'ਨਬੀ ਉੱਤੇ ਦਰੂਦ';

  @override
  String get salah9B => 'ਆਖ਼ਰੀ ਬੈਠਕ ਵਿੱਚ ਤਸ਼ਹੁਦ ਤੋਂ ਬਾਅਦ ਨਬੀ ﷺ ਉੱਤੇ ਦਰੂਦ ਭੇਜੋ।';

  @override
  String get salah10T => 'ਆਖ਼ਰੀ ਸਲਾਮ';

  @override
  String get salah10B =>
      'ਮੂੰਹ ਸੱਜੇ ਅਤੇ ਫਿਰ ਖੱਬੇ ਮੋੜੋ, ਹਰ ਵਾਰ ਅੱਸਲਾਮੁ ਅਲੈਕੁਮ ਵ ਰਹਮਤੁੱਲਾਹ ਕਹੋ।';

  @override
  String get salahRakahs =>
      'ਫ਼ਰਜ਼ ਰਕਅਤਾਂ: ਫ਼ਜਰ 2 · ਜ਼ੁਹਰ 4 · ਅਸਰ 4 · ਮਗ਼ਰਿਬ 3 · ਇਸ਼ਾ 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ਪੂਰੀ ਹੋਈ';
  }

  @override
  String get prayerDoneAccept => 'ਅੱਲ੍ਹਾ ਤੁਹਾਡੀ ਨਮਾਜ਼ ਕਬੂਲ ਕਰੇ';

  @override
  String prayerDoneToday(int count) {
    return 'ਅੱਜ: $count/5 ਨਮਾਜ਼ਾਂ';
  }

  @override
  String get prayerDoneAllFive => 'ਅੱਜ ਦੀਆਂ ਪੰਜੇ ਨਮਾਜ਼ਾਂ ਪੂਰੀਆਂ ਹੋਈਆਂ!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ਹਸਨਾਤ';
  }

  @override
  String get prayerDoneContinue => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get prayerDoneDouble => 'x2 · ਇਸ਼ਤਿਹਾਰ ਦੇਖੋ';

  @override
  String get prayerDoneDoubled => 'ਦੁੱਗਣਾ ਹੋ ਗਿਆ!';

  @override
  String get alarmStop => 'ਰੋਕੋ';

  @override
  String get alarmSwipeHint => 'ਰੋਕਣ ਲਈ ਉੱਪਰ ਜਾਂ ਹੇਠਾਂ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get alarmOpenApp => 'ਐਪ ਖੋਲ੍ਹੋ';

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
  String get splashAdsNotice => 'ਇਸ ਕਾਰਵਾਈ ਵਿੱਚ ਇਸ਼ਤਿਹਾਰ ਹੋ ਸਕਦੇ ਹਨ';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr ਤੋਂ ਬਾਅਦ ਅਤੇ $asr ਤੋਂ ਬਾਅਦ';
  }

  @override
  String get azkarDoneToday => 'ਅੱਜ ਪੂਰਾ ਹੋਇਆ';

  @override
  String get skinsTitle => 'ਸਕਿਨਾਂ';

  @override
  String get skinsSettingsSubtitle => 'ਐਪ ਸਕਿਨਾਂ ਅਤੇ ਤਸਬੀਹ ਦੇ ਮਣਕੇ';

  @override
  String get skinsTabApp => 'ਐਪ ਸਕਿਨ';

  @override
  String get skinsTabBeads => 'ਤਸਬੀਹ ਦੇ ਮਣਕੇ';

  @override
  String get skinEmerald => 'ਪੰਨਾ';

  @override
  String get skinEmeraldDesc => 'ਗੂੜ੍ਹਾ ਪੰਨਾ ਅਤੇ ਨਰਮ ਸੁਨਹਿਰੀ';

  @override
  String get skinDesert => 'ਮਾਰੂਥਲ ਦੀ ਸੰਧਿਆ';

  @override
  String get skinDesertDesc => 'ਗਰਮ ਰੇਤ, ਅੰਬਰ ਰੋਸ਼ਨੀ, ਰੇਤ ਦੇ ਟਿੱਬੇ';

  @override
  String get skinMedina => 'ਮਦੀਨੇ ਦੀ ਰਾਤ';

  @override
  String get skinMedinaDesc => 'ਅੱਧੀ ਰਾਤ ਦਾ ਨੀਲ, ਚੰਨ ਅਤੇ ਤਾਰੇ';

  @override
  String get skinAndalus => 'ਅੰਦਲੁਸ ਲਾਲ';

  @override
  String get skinAndalusDesc =>
      'ਘੋੜੇ ਦੀ ਨਾਲ ਵਾਲੇ ਮਹਿਰਾਬਾਂ ਹੇਠ ਬਰਗੰਡੀ ਅਤੇ ਰੋਜ਼ ਗੋਲਡ';

  @override
  String get skinIsfahan => 'ਇਸਫ਼ਹਾਨ ਟਾਈਲਾਂ';

  @override
  String get skinIsfahanDesc =>
      'ਅੱਠ ਕੋਨਿਆਂ ਵਾਲੇ ਤਾਰਿਆਂ ਨਾਲ ਫ਼ਿਰੋਜ਼ੀ ਟਾਈਲ ਕਾਰੀਗਰੀ';

  @override
  String get skinAmethyst => 'ਜਾਮਨੀ ਮਣੀ';

  @override
  String get skinAmethystDesc => 'ਆਪਸ ਵਿੱਚ ਗੁੰਦੇ ਗੋਲਿਆਂ ਵਾਲੀ ਬੈਂਗਣੀ ਰਾਤ';

  @override
  String get skinOnyxGold => 'ਗੋਮੇਦ ਅਤੇ ਸੋਨਾ';

  @override
  String get skinOnyxGoldDesc => 'ਗੂੜ੍ਹਾ ਕਾਲਾ, ਖ਼ਾਲਸ ਸੋਨੇ ਦੀ ਜਾਲੀ ਅਤੇ ਫਰੇਮ';

  @override
  String get skinRamadan => 'ਰਮਜ਼ਾਨ ਦੀ ਰਾਤ';

  @override
  String get skinRamadanDesc => 'ਸ਼ਾਹੀ ਨੀਲਾ, ਸੁਨਹਿਰੀ ਲਾਲਟੈਣਾਂ, ਗੁੰਬਦ ਅਤੇ ਚੰਨ';

  @override
  String get beadWood => 'ਅਗਰ ਦੀ ਲੱਕੜ';

  @override
  String get beadJade => 'ਹਰਾ ਜੇਡ';

  @override
  String get beadOnyx => 'ਕਾਲਾ ਗੋਮੇਦ';

  @override
  String get beadLapis => 'ਲਾਜਵਰਦ';

  @override
  String get beadCarnelian => 'ਲਾਲ ਅਕੀਕ';

  @override
  String get beadPearl => 'ਮੋਤੀ';

  @override
  String get beadAmethyst => 'ਜਾਮਨੀ ਮਣੀ';

  @override
  String get beadTurquoise => 'ਫ਼ਿਰੋਜ਼ਾ';

  @override
  String get beadTigersEye => 'ਬਾਘ ਦੀ ਅੱਖ';

  @override
  String get beadGolden => 'ਸੁਨਹਿਰੀ ਤਾਰਕਸ਼ੀ';

  @override
  String get skinInUse => 'ਵਰਤੋਂ ਵਿੱਚ';

  @override
  String get skinApply => 'ਲਾਗੂ ਕਰੋ';

  @override
  String get skinFree => 'ਮੁਫ਼ਤ';

  @override
  String get skinLocked => 'ਲੌਕ ਹੈ';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Hasanat ਤੱਕ ਪਹੁੰਚੋ';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count ਜ਼ਿਕਰ ਤੱਕ ਪਹੁੰਚੋ';
  }

  @override
  String get skinWatchAd => 'ਇਸ਼ਤਿਹਾਰ ਵੇਖੋ: 3 ਦਿਨ ਲਈ ਅਜ਼ਮਾਓ';

  @override
  String get skinPremiumOnly => 'ਸਿਰਫ਼ Premium';

  @override
  String get skinGetPremium => 'Premium ਨਾਲ ਹਮੇਸ਼ਾ ਲਈ ਅਨਲੌਕ ਕਰੋ';

  @override
  String get skinAdNotReady =>
      'ਇਸ਼ਤਿਹਾਰ ਅਜੇ ਤਿਆਰ ਨਹੀਂ ਹੈ। ਕਿਰਪਾ ਕਰਕੇ ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String skinUnlockedToast(String name) {
    return '$name ਅਨਲੌਕ ਹੋ ਗਿਆ!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'ਤੁਹਾਡੇ Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'ਤੁਹਾਡਾ ਜ਼ਿਕਰ: $count';
  }

  @override
  String get skinChooseBeads => 'ਮਣਕੇ ਚੁਣੋ';

  @override
  String skinTrialLeft(String time) {
    return 'ਅਜ਼ਮਾਇਸ਼ · $time ਬਾਕੀ';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 ਦਿਨਾਂ ਲਈ ਅਨਲੌਕ ਹੋਇਆ';
  }

  @override
  String get skinRamadanFreeHint => 'ਹਰ ਰਮਜ਼ਾਨ ਮੁਫ਼ਤ';

  @override
  String get skinsTabFrames => 'ਫਰੇਮ';

  @override
  String get frameHint => 'ਸੂਰਤ ਦੇ ਸਿਰਲੇਖ ਦੁਆਲੇ ਫਰੇਮ। ਸਭ ਮੁਫ਼ਤ।';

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
  String get frameNone => 'ਕੋਈ ਫਰੇਮ ਨਹੀਂ';

  @override
  String get frameCartouche => 'ਕਾਰਤੂਸ਼';

  @override
  String get frameClassic => 'ਕਲਾਸਿਕ ਸੁਨਹਿਰੀ';

  @override
  String get frameMihrab => 'ਮਹਿਰਾਬ ਕਮਾਨ';

  @override
  String get frameOttoman => 'ਉਸਮਾਨੀ';

  @override
  String get frameStar => 'ਤਾਰਾ ਸਿਰੇ';

  @override
  String get frameVine => 'ਵੇਲ ਬੂਟੀ';

  @override
  String get frameBeads => 'ਮੋਤੀਆਂ ਦੀ ਕੰਨੀ';

  @override
  String get frameRoyal => 'ਸ਼ਾਹੀ ਤਾਜ';

  @override
  String get notificationPermissionNeeded =>
      'ਇਹ ਯਾਦ-ਦਹਾਨੀ ਪ੍ਰਾਪਤ ਕਰਨ ਲਈ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸੂਚਨਾਵਾਂ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ।';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'ਨਵੀਆਂ ਥੀਮਾਂ ਅਤੇ ਮਣਕੇ: 7 ਦਿਨ ਸਭ ਮੁਫ਼ਤ ਅਜ਼ਮਾਓ। $time ਬਾਕੀ';
  }

  @override
  String get newBadge => 'ਨਵਾਂ';

  @override
  String get iapSuccessTitle => 'ਖਰੀਦ ਪੂਰੀ ਹੋਈ';

  @override
  String iapSuccessBody(String product) {
    return '$product ਹੁਣ ਤੁਹਾਡਾ ਹੈ। ਐਪ ਦਾ ਸਮਰਥਨ ਕਰਨ ਲਈ ਧੰਨਵਾਦ!';
  }

  @override
  String get iapRestoredTitle => 'ਖਰੀਦ ਬਹਾਲ ਹੋਈ';

  @override
  String iapRestoredBody(String product) {
    return '$product ਇਸ ਡੀਵਾਈਸ \'ਤੇ ਦੁਬਾਰਾ ਸਰਗਰਮ ਹੈ।';
  }

  @override
  String get iapFailedTitle => 'ਖਰੀਦ ਪੂਰੀ ਨਹੀਂ ਹੋਈ';

  @override
  String get iapFailedBody =>
      'ਤੁਹਾਡੇ ਤੋਂ ਕੋਈ ਰਕਮ ਨਹੀਂ ਕੱਟੀ ਗਈ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਅਤੇ ਭੁਗਤਾਨ ਢੰਗ ਜਾਂਚੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get iapUnlockSkins => 'ਸਾਰੇ ਥੀਮ ਅਤੇ ਤਸਬੀਹ ਦੇ ਮਣਕੇ ਅਨਲੌਕ ਹੋ ਗਏ';

  @override
  String get iapChooseTheme => 'ਥੀਮ ਚੁਣੋ';

  @override
  String get hifzGuide =>
      'ਯਾਦ ਕਰਨ ਲਈ ਇੱਥੇ ਟੈਪ ਕਰੋ: ਆਇਤਾਂ ਦੁਹਰਾਓ ਅਤੇ ਆਪਣੇ ਆਪ ਨੂੰ ਪਰਖਣ ਲਈ ਲਿਖਤ ਲੁਕਾਓ';

  @override
  String get gotIt => 'ਸਮਝ ਗਿਆ';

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
  String get alarmVibrateOnly => 'ਇਸ ਨਮਾਜ਼ ਲਈ ਸਿਰਫ਼ ਵਾਈਬ੍ਰੇਟ';

  @override
  String get prayerAlertQuestion => 'ਨਮਾਜ਼ ਦੇ ਸਮੇਂ ਦੀ ਸੂਚਨਾ ਕਿਵੇਂ ਦੇਈਏ?';

  @override
  String get prayerAlertAdhan => 'ਅਜ਼ਾਨ';

  @override
  String get prayerAlertChangeLater =>
      'ਤੁਸੀਂ ਹੋਮ \'ਤੇ ਹਰ ਨਮਾਜ਼ ਲਈ ਇਹ ਬਦਲ ਸਕਦੇ ਹੋ।';

  @override
  String get inviteFriends => 'ਦੋਸਤਾਂ ਨੂੰ ਸੱਦਾ ਦਿਓ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'ਜਿਸ ਦਿਨ ਸੱਦਾ ਦਿਓ, ਉਸ ਦਿਨ $points ਪੁਆਇੰਟ ਪਾਓ';
  }

  @override
  String get inviteSheetTitle => 'ਦੋਸਤਾਂ ਨੂੰ ਸੱਦਾ ਦਿਓ, ਪੁਆਇੰਟ ਕਮਾਓ';

  @override
  String get inviteRewardYou => 'ਤੁਸੀਂ, ਦਿਨ ਵਿੱਚ ਇੱਕ ਵਾਰ';

  @override
  String get inviteRewardFriend => 'ਤੁਹਾਡਾ ਦੋਸਤ, ਇੰਸਟਾਲ ਕਰਨ \'ਤੇ';

  @override
  String get inviteDoneToday => 'ਅੱਜ ਮਿਲ ਗਿਆ, ਕੱਲ੍ਹ ਫਿਰ ਆਓ';

  @override
  String get inviteSheetBody =>
      'Quran Pro ਸਾਂਝਾ ਕਰੋ ਤਾਂ ਜੋ ਤੁਹਾਡੇ ਦੋਸਤਾਂ ਦੀ ਕੋਈ ਨਮਾਜ਼ ਨਾ ਛੁੱਟੇ। ਪੁਆਇੰਟਾਂ ਨਾਲ ਥੀਮ ਅਤੇ ਤਸਬੀਹ ਦੇ ਦਾਣੇ ਅਨਲੌਕ ਹੁੰਦੇ ਹਨ।';

  @override
  String get inviteShareButton => 'ਸੱਦਾ ਲਿੰਕ ਸਾਂਝਾ ਕਰੋ';

  @override
  String inviteShareMessage(int points, String link) {
    return 'ਅੱਸਲਾਮੁ ਅਲੈਕੁਮ! ਮੈਂ ਅਜ਼ਾਨ, ਕਿਬਲਾ ਅਤੇ ਕੁਰਆਨ ਸਮੇਤ ਨਮਾਜ਼ ਦੇ ਵਕਤ ਲਈ Quran Pro ਵਰਤਦਾ ਹਾਂ। ਮੇਰੇ ਲਿੰਕ ਨਾਲ ਇੰਸਟਾਲ ਕਰੋ ਅਤੇ $points ਮੁਫ਼ਤ ਪੁਆਇੰਟ ਪਾਓ: $link';
  }

  @override
  String get inviteWelcomeTitle => 'ਤੁਹਾਡੇ ਦੋਸਤ ਵੱਲੋਂ ਸੁਆਗਤ ਤੋਹਫ਼ਾ';

  @override
  String get pointsTaskInvite => 'ਇੱਕ ਦੋਸਤ ਨੂੰ ਸੱਦਾ ਦਿਓ';

  @override
  String get appNewsSetting => 'ਐਪ ਖ਼ਬਰਾਂ';

  @override
  String get appNewsSettingSubtitle => 'ਐਪ ਅੱਪਡੇਟ ਅਤੇ ਕਦੇ-ਕਦਾਈਂ ਰਿਮਾਈਂਡਰ';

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
