// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get week => 'வாரம்';

  @override
  String get month => 'மாதம்';

  @override
  String get lifetime => 'ஒட்டுமொத்தம்';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'உங்கள் வேலையிலிருந்து சிறிது இடைவெளி எடுத்து அல்லாஹ்வுக்காக நேரம் ஒதுக்குங்கள்.';

  @override
  String get prayerAlarmDefaultName => 'தொழுகை';

  @override
  String productUnavailable(Object id) {
    return '$id தயாரிப்பு வாங்குவதற்குக் கிடைக்கவில்லை.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId வெற்றிகரமாக வாங்கப்பட்டது!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId கொள்முதல் மீட்டமைக்கப்பட்டது!';
  }

  @override
  String daysCount(Object count) {
    return '$count நாட்கள்';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'அடுத்து வருவது: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'மக்காவுக்கான தூரம்: $distance கி.மீ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes நிமிடங்களுக்குப் பிறகு நினைவூட்டு';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName தொழுகைக்கான நேரம் வந்துவிட்டது';
  }

  @override
  String roundValue(Object round) {
    return 'சுற்று: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language தேர்ந்தெடுக்கப்பட்டது';
  }

  @override
  String juzNumber(Object juz) {
    return 'ஜுஸ் $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'பக்கம் $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ஹிஸ்ப் $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ஆயத் $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ஆயத்கள்';
  }

  @override
  String ayahNo(Object ayah) {
    return 'ஆயா எண்: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total ஆயாக்களில் $current';
  }

  @override
  String get selectSurah => 'சூராவைத் தேர்ந்தெடுக்கவும்';

  @override
  String get meccan => 'மக்கீ';

  @override
  String get medinan => 'மதனீ';

  @override
  String levelNumber(Object level) {
    return 'நிலை $level';
  }

  @override
  String get surahAlBaqarah2238 => '(சூரா அல்-பகரா 2:238)';

  @override
  String get text1juz => '1 ஜுஸ்';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 பக்கங்கள்';

  @override
  String get text100dhikr => '100 திக்ர்';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 பக்கங்கள்';

  @override
  String get text28cclearsky => '28°C - தெளிவான வானம்';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 பக்கங்கள்';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'அறிமுகம்';

  @override
  String get aboutQuranPro => 'Quran Pro பற்றி';

  @override
  String get activity => 'செயல்பாடு';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'விளம்பரம் ஏற்றப்படுகிறது. சிறிது நேரத்தில் மீண்டும் முயற்சிக்கவும்.';

  @override
  String get addCustomDhikr => 'தனிப்பயன் திக்ர் சேர்க்க';

  @override
  String get addCustomDhikr2 => 'தனிப்பயன் திக்ர் சேர்க்க';

  @override
  String get addDhikr => 'திக்ர் சேர்க்க';

  @override
  String get adjustPosition => 'நிலையைச் சரிசெய்யவும்';

  @override
  String get afternoon => 'பிற்பகல்';

  @override
  String get alMasjidAlHaram => 'அல்-மஸ்ஜிதுல் ஹராம்';

  @override
  String get alhamdulillahiRabbilAlamin => 'அல்ஹம்துலில்லாஹி ரப்பில் ஆலமீன்';

  @override
  String get alignedToQibla => 'கிப்லா நேராக உள்ளது';

  @override
  String get allPraiseIsDueToAllah => 'எல்லாப் புகழும் அல்லாஹ்வுக்கே';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'அனைத்து பிரீமியம் அம்சங்களும் தள்ளுபடி விலையில்';

  @override
  String get allInOneQuranApp => 'அனைத்தும் ஒரே குர்ஆன் செயலி';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'அல்லாஹ் எனக்குப் போதுமானவன்; அவனைத் தவிர வேறு இறைவன் இல்லை';

  @override
  String get allahIsTheGreatest => 'அல்லாஹ் மிகப் பெரியவன்';

  @override
  String get allahuAkbar => 'அல்லாஹு அக்பர்';

  @override
  String get allahummaSalliAlaMuhammad => 'அல்லாஹும்ம ஸல்லி அலா முஹம்மத்';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'இருப்பிட அனுமதியை வழங்கவும் அல்லது மாற்று அட்டவணையைப் பயன்படுத்த மீண்டும் முயற்சி என்பதைத் தட்டவும்.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'தொழுகை நேரங்களையும் தினசரி நினைவூட்டல்களையும் பெற அறிவிப்புகளை அனுமதிக்கவும்.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'செயலியை பின்னணியில் இயங்க அனுமதிக்கவும்';

  @override
  String get app => 'செயலி';

  @override
  String get arabic => 'அரபு';

  @override
  String get asr => 'அஸர்';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'அஊது பில்லாஹி மினஷ் ஷைத்தானிர் ரஜீம்';

  @override
  String get avg => 'சராசரி';

  @override
  String get ayah => 'ஆயத்';

  @override
  String get batteryOptimization => 'பேட்டரி மேம்படுத்தல்';

  @override
  String get beautifulWidgets => 'அழகான விட்ஜெட்டுகள்';

  @override
  String get bestValue => 'சிறந்த மதிப்பு';

  @override
  String get blackOnyx => 'கருப்பு ஓனிக்ஸ்';

  @override
  String get bookmarks => 'புத்தகக்குறிகள்';

  @override
  String get brightIvoryInterface => 'பிரகாசமான ஐவரி இடைமுகம்';

  @override
  String get calculatingDistance => 'தூரம் கணக்கிடப்படுகிறது...';

  @override
  String get calibrateYourDirection => 'உங்கள் திசையைச் சரிசெய்யுங்கள்';

  @override
  String get cancel => 'ரத்து';

  @override
  String get change => 'மாற்று';

  @override
  String get changeTasbihMode => 'தஸ்பீஹ் பயன்முறையை மாற்றவா?';

  @override
  String get chooseDhikr => 'திக்ர் தேர்ந்தெடு';

  @override
  String get chooseDisplayLanguage => 'காட்சி மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get chooseTheme => 'தீம் தேர்ந்தெடு';

  @override
  String get chooseYourPreferredLanguage =>
      'உங்களுக்கு விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get clickOrSwipeToCount => 'எண்ண தட்டவும் அல்லது ஸ்வைப் செய்யவும்';

  @override
  String get close => 'மூடு';

  @override
  String get closeCustomGoal => 'தனிப்பயன் இலக்கை மூடு';

  @override
  String get completeAtLeast33Dhikr => 'குறைந்தது 33 திக்ர் முடிக்கவும்';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'உங்கள் இதயத்தைத் திருக்குர்ஆனுடன் இணைத்துக்கொள்ளுங்கள்.';

  @override
  String get continueReading => 'தொடர்ந்து ஓது';

  @override
  String get countsPerRound => 'ஒரு சுற்றுக்கான எண்ணிக்கை';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'நேர்த்தியாக வடிவமைக்கப்பட்ட ஆன்மிக ரத்தினங்களால் உங்கள் சேகரிப்பை அலங்கரியுங்கள்.';

  @override
  String get current => 'தற்போதைய';

  @override
  String get current2 => 'தற்போதைய';

  @override
  String get currentLocationToMecca => 'தற்போதைய இடத்திலிருந்து மக்கா வரை';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'புதிய பயன்முறைக்காக தற்போதைய முன்னேற்றம் மீட்டமைக்கப்படும்.';

  @override
  String get currentStreak => 'தற்போதைய தொடர்';

  @override
  String get custom => 'தனிப்பயன்';

  @override
  String get customDhikr => 'தனிப்பயன் திக்ர்';

  @override
  String get customGoal => 'தனிப்பயன் இலக்கு';

  @override
  String get customPrayerSounds => 'தனிப்பயன் தொழுகை ஒலிகள்';

  @override
  String get dailyGoal => 'தினசரி இலக்கு';

  @override
  String get dailyQuests => 'தினசரி பணிகள்';

  @override
  String get dailyQuranReminder => 'தினசரி குர்ஆன் நினைவூட்டல்';

  @override
  String get dailyReminders => 'தினசரி நினைவூட்டல்கள்';

  @override
  String get dailyTasbih => 'தினசரி தஸ்பீஹ்';

  @override
  String get dark => 'இருண்ட';

  @override
  String get dawn => 'விடியல்';

  @override
  String get debug => 'பிழைத்திருத்தம்';

  @override
  String get dhikr => 'திக்ர்';

  @override
  String get dhikrActivity => 'திக்ர் செயல்பாடு';

  @override
  String get dhuAlHijjah => 'துல் ஹஜ்';

  @override
  String get dhuAlQadah => 'துல் கஃதா';

  @override
  String get dhuhr => 'ளுஹர்';

  @override
  String get direction => 'திசை';

  @override
  String get disableBatteryOptimization => 'பேட்டரி மேம்படுத்தலை முடக்கு';

  @override
  String get disableOptimization => 'மேம்படுத்தலை முடக்கு';

  @override
  String get distance => 'தூரம்';

  @override
  String get e => 'கி';

  @override
  String get eGHasbunallah => 'எ.கா. ஹஸ்புனல்லாஹ்';

  @override
  String get east => 'கிழக்கு';

  @override
  String get enableAutoStart => 'தானியங்கி தொடக்கத்தை இயக்கு';

  @override
  String get enableNotifications => 'அறிவிப்புகளை இயக்கு';

  @override
  String get notificationsEnabled => 'அறிவிப்புகள் இயக்கத்தில் உள்ளன';

  @override
  String get enableReminders => 'நினைவூட்டல்களை இயக்கு';

  @override
  String get english => 'ஆங்கிலம்';

  @override
  String get enterYourName => 'உங்கள் பெயரை உள்ளிடவும்';

  @override
  String get equipped => 'பயன்பாட்டில்';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'சிறந்த குர்ஆன் அனுபவத்திற்குத் தேவையான அனைத்தும்.';

  @override
  String get fajr => 'ஃபஜ்ர்';

  @override
  String get feedback => 'கருத்து';

  @override
  String get first => 'முதல்';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'மிகச் சரியான முடிவுகளுக்கு, ஃபோனைத் தட்டையாக வைத்து காந்தப் பொருட்களிலிருந்து விலக்கி வைக்கவும்.';

  @override
  String get free => 'இலவசம்';

  @override
  String get fullBundle => 'முழுத் தொகுப்பு';

  @override
  String get getAnAdFreeExperienceForever =>
      'விளம்பரமில்லா அனுபவத்தை என்றென்றும் பெறுங்கள்';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'ஓத நினைவூட்டல் பெற்று தொடர்ச்சியாக இருங்கள்.';

  @override
  String get getStarted => 'தொடங்கு';

  @override
  String get gloryAndPraiseBeToAllah =>
      'அல்லாஹ் தூயவன், அவனுக்கே எல்லாப் புகழும்';

  @override
  String get gloryBeToAllah => 'அல்லாஹ் தூயவன்';

  @override
  String get gloryBeToAllahTheMagnificent => 'மகத்துவமிக்க அல்லாஹ் தூயவன்';

  @override
  String get goToHome => 'முகப்புக்குச் செல்';

  @override
  String get goldenEngraved => 'தங்க வேலைப்பாடு';

  @override
  String get greenJade => 'பச்சை ஜேட்';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ஹனோய், வியட்நாம்';

  @override
  String get haptic => 'அதிர்வு';

  @override
  String get hasanatHub => 'ஹஸனாத் மையம்';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ஹஸ்பியல்லாஹு லா இலாஹ இல்லா ஹுவ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'முகப்பு';

  @override
  String get howYourDataIsHandled => 'உங்கள் தரவு எப்படிக் கையாளப்படுகிறது';

  @override
  String get iSeekForgivenessFromAllah => 'அல்லாஹ்விடம் மன்னிப்புக் கோருகிறேன்';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'சபிக்கப்பட்ட ஷைத்தானிடமிருந்து அல்லாஹ்விடம் பாதுகாப்புத் தேடுகிறேன்';

  @override
  String get immediateAlerts => 'உடனடி எச்சரிக்கைகள்';

  @override
  String get inTheNameOfAllah => 'அல்லாஹ்வின் பெயரால்';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'நிச்சயமாக நாம் அல்லாஹ்வுக்கே உரியவர்கள், அவனிடமே திரும்பிச் செல்வோம்';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'இன்னா லில்லாஹி வ இன்னா இலைஹி ராஜிஊன்';

  @override
  String get isha => 'இஷா';

  @override
  String get jumadaAlAwwal => 'ஜுமாதல் அவ்வல்';

  @override
  String get jumadaAlThani => 'ஜுமாதஸ் ஸானி';

  @override
  String get juz => 'ஜுஸ்';

  @override
  String get juz2 => 'ஜுஸ்';

  @override
  String get keepAdhanAlarmsReliable =>
      'அதான் அலாரங்களை நம்பகமாக வைத்திருங்கள்';

  @override
  String get keepItUpYouReDoingGreat =>
      'இதையே தொடருங்கள்! நீங்கள் சிறப்பாகச் செய்கிறீர்கள்.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'செயலி மூடப்பட்டிருந்தாலும் அதான் நம்பகமாக ஒலிக்கும்.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'லா ஹவ்ல வலா குவ்வத இல்லா பில்லாஹ்';

  @override
  String get laIlahaIllallah => 'லா இலாஹ இல்லல்லாஹ்';

  @override
  String get language => 'மொழி';

  @override
  String get lapisLazuli => 'லாபிஸ் லாசுலி';

  @override
  String get last7Days => 'கடந்த 7 நாட்கள்';

  @override
  String get later => 'பிறகு';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'குர்ஆனுடன் உங்கள் அழகான பயணத்தைத் தொடங்குவோம்.';

  @override
  String get letSPersonalizeYourExperience =>
      'உங்கள் அனுபவத்தை\nதனிப்பயனாக்குவோம்';

  @override
  String get light => 'வெளிர்';

  @override
  String get lightMode => 'வெளிர் பயன்முறை';

  @override
  String get listenToOrReadAnyAyahToday =>
      'இன்று ஏதேனும் ஓர் ஆயத்தைக் கேளுங்கள் அல்லது ஓதுங்கள்';

  @override
  String get locating => 'இடம் கண்டறியப்படுகிறது...';

  @override
  String get location => 'இருப்பிடம்';

  @override
  String get locationPermissionsAreDenied => 'இருப்பிட அனுமதி மறுக்கப்பட்டது';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'இருப்பிட அனுமதி நிரந்தரமாக மறுக்கப்பட்டுள்ளது.';

  @override
  String get locationServicesAreDisabled =>
      'இருப்பிட சேவைகள் முடக்கப்பட்டுள்ளன.';

  @override
  String get longestStreak => 'நீண்ட தொடர்';

  @override
  String get maghrib => 'மஃரிப்';

  @override
  String get maybeLater => 'பிறகு பார்க்கலாம்';

  @override
  String get meccaSaudiArabia => 'மக்கா, சவூதி அரேபியா';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'என் இறைவா, மன்னித்துக் கருணை புரிவாயாக';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'என் இறைவா, நீ இறக்கியருளும் நன்மைக்கு நான் தேவையுடையவன்';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'என் இறைவா, என் அறிவை அதிகரிப்பாயாக';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'என் இறைவா, எளிதாக்குவாயாக, கடினமாக்காதே';

  @override
  String get n => 'வ';

  @override
  String get nameOptional => 'பெயர் (விருப்பத்தேர்வு)';

  @override
  String get next => 'அடுத்து';

  @override
  String get nextDhikr => 'அடுத்த திக்ர்';

  @override
  String get nextPrayer => 'அடுத்த தொழுகை';

  @override
  String get night => 'இரவு';

  @override
  String get nightEmeraldInterface => 'இரவு மரகத இடைமுகம்';

  @override
  String get noBookmarksYet => 'இதுவரை புத்தகக்குறிகள் இல்லை';

  @override
  String get noon => 'நண்பகல்';

  @override
  String get north => 'வடக்கு';

  @override
  String get northeast => 'வடகிழக்கு';

  @override
  String get northwest => 'வடமேற்கு';

  @override
  String get notificationsAlarm => 'அறிவிப்புகள் & அலாரம்';

  @override
  String get notificationsForPrayerTimes => 'தொழுகை நேரங்களுக்கான அறிவிப்புகள்';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'யா அல்லாஹ், முஹம்மத் அவர்கள் மீது அருள் பொழிவாயாக';

  @override
  String get oEverLivingOSustainer =>
      'என்றும் உயிருள்ளவனே, எல்லாவற்றையும் நிலைநிறுத்துபவனே';

  @override
  String get openAutoStart => 'தானியங்கி தொடக்கத்தைத் திற';

  @override
  String get optimizeAdhanPerformance => 'அதான் செயல்திறனை மேம்படுத்து';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'எங்கள் இறைவா, இவ்வுலகில் எங்களுக்கு நன்மையை வழங்குவாயாக';

  @override
  String get page => 'பக்கம்';

  @override
  String get pearl => 'முத்து';

  @override
  String get personalizeYourAdhanNotifications =>
      'அதான் அறிவிப்புகளைத் தனிப்பயனாக்குங்கள்';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'அகிலங்களின் இறைவனாகிய அல்லாஹ்வுக்கே எல்லாப் புகழும்';

  @override
  String get prayerAlarms => 'தொழுகை அலாரங்கள்';

  @override
  String get prayerSchedule => 'தொழுகை அட்டவணை';

  @override
  String get prayerTimeNotifications => 'தொழுகை நேர அறிவிப்புகள்';

  @override
  String get prayerTimesAreLoading => 'தொழுகை நேரங்கள் ஏற்றப்படுகின்றன';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'தொழுகை நேரங்கள், கிப்லா, குர்ஆன் ஓதுதல், தஸ்பீஹ் — அனைத்தும் ஒரே தினசரித் துணையில்.';

  @override
  String get prayerQuranQibla => 'தொழுகை • குர்ஆன் • கிப்லா';

  @override
  String get premiumThemes => 'பிரீமியம் தீம்கள்';

  @override
  String get preparingYourSpiritualJourney =>
      'உங்கள் ஆன்மிகப் பயணம் தயாராகிறது...';

  @override
  String get previousDhikr => 'முந்தைய திக்ர்';

  @override
  String get privacyChoices => 'தனியுரிமைத் தேர்வுகள்';

  @override
  String get privacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get qibla => 'கிப்லா';

  @override
  String get qiblaFinder => 'கிப்லா திசைகாட்டி';

  @override
  String get qiblaMap => 'கிப்லா வரைபடம்';

  @override
  String get quran => 'குர்ஆன்';

  @override
  String get quranPlayback => 'குர்ஆன் ஒலி இயக்கம்';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro தொழுகை நேரங்கள், கிப்லா, குர்ஆன் ஓதுதல், தஸ்பீஹ் ஆகியவற்றை ஒரே எளிய தினசரித் துணையாக இணைக்கிறது.';

  @override
  String get quranProPreferences => 'Quran Pro விருப்பங்கள்';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro தொடக்க அமைப்பு மற்றும் முன்னேற்ற விருப்பங்களை இந்தச் சாதனத்திலேயே சேமிக்கிறது. நிலைத்தன்மையையும் தரத்தையும் மேம்படுத்தப் பகுப்பாய்வு பயன்படுத்தப்படலாம்.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro உங்கள் தஸ்பீஹ் முன்னேற்றத்தை இந்தச் சாதனத்திலேயே சேமிக்கிறது. செயலியின் நிலைத்தன்மையையும் தரத்தையும் மேம்படுத்தப் பகுப்பாய்வு பயன்படுத்தப்படலாம்.';

  @override
  String get quranRecitation => 'குர்ஆன் ஓதுதல்';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ரப்பனா ஆத்தினா ஃபித் துன்யா ஹஸனா';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ரப்பி இன்னீ லிமா அன்ஸல்த்த இலய்ய மின் கைரின் ஃபகீர்';

  @override
  String get rabbiYassirWaLaTuassir => 'ரப்பி யஸ்ஸிர் வலா துஅஸ்ஸிர்';

  @override
  String get rabbiZidniIlma => 'ரப்பி ஸித்னீ இல்மா';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ரப்பிக்ஃபிர் வர்ஹம் வ அன்த்த கைருர் ராஹிமீன்';

  @override
  String get rabiAlAwwal => 'ரபீஉல் அவ்வல்';

  @override
  String get rabiAlThani => 'ரபீஉஸ் ஸானி';

  @override
  String get rateApp => 'செயலியை மதிப்பிடு';

  @override
  String get rateQuranPro => 'Quran Pro-வை மதிப்பிடு';

  @override
  String get readListen => 'ஓது & கேள்';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'அழகிய ஓதல்களுடன் குர்ஆனை ஓதுங்கள்.';

  @override
  String get recent => 'சமீபத்தியவை';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo மற்றும் Huawei-க்குப் பரிந்துரைக்கப்படுகிறது';

  @override
  String get redCarnelian => 'சிவப்பு அகீக்';

  @override
  String get remindMeAt => 'இந்த நேரத்தில் நினைவூட்டு';

  @override
  String get removeAds => 'விளம்பரங்களை நீக்கு';

  @override
  String get requestingLocationPermission => 'இருப்பிட அனுமதி கோரப்படுகிறது...';

  @override
  String get reset => 'மீட்டமை';

  @override
  String get retry => 'மீண்டும் முயற்சி';

  @override
  String get returnToCompass => 'திசைகாட்டிக்குத் திரும்பு';

  @override
  String get s => 'த';

  @override
  String get save => 'சேமி';

  @override
  String get saveGoal => 'இலக்கைச் சேமி';

  @override
  String get searchSurahNumberArabic => 'சூரா, எண், அரபு தேடு...';

  @override
  String get searchSurah => 'சூரா தேடு...';

  @override
  String get selectLanguage => 'மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectTheThemeYouLike =>
      'உங்களுக்குப் பிடித்த தீமைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectYourBead => 'உங்கள் மணியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get shop => 'கடை';

  @override
  String get shopCustomization => 'கடை & தனிப்பயனாக்கம்';

  @override
  String get sound => 'ஒலி';

  @override
  String get south => 'தெற்கு';

  @override
  String get southeast => 'தென்கிழக்கு';

  @override
  String get southwest => 'தென்மேற்கு';

  @override
  String get specialOccasionsAndMore => 'சிறப்பு நிகழ்வுகள் மற்றும் பல';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'தயாரிப்புப் பட்டியல் தயாரானதும் ஸ்டோர் மதிப்பீடு இணைக்கப்படும்.';

  @override
  String get subhanallahiWaBihamdihi => 'சுப்ஹானல்லாஹி வ பிஹம்திஹி';

  @override
  String get subhanallahilAzim => 'சுப்ஹானல்லாஹில் அளீம்';

  @override
  String get sunset => 'மாலை';

  @override
  String get supportQuranProOnTheStore => 'ஸ்டோரில் Quran Pro-வை ஆதரியுங்கள்';

  @override
  String get surah => 'சூரா';

  @override
  String get tasbih => 'தஸ்பீஹ்';

  @override
  String get tasbihSettings => 'தஸ்பீஹ் அமைப்புகள்';

  @override
  String get tellUsWhatToImprove => 'எதை மேம்படுத்த வேண்டும் எனச் சொல்லுங்கள்';

  @override
  String get termsOfUse => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro-வைப் பயன்படுத்தியதற்கு நன்றி. தயாரிப்பு ஸ்டோர் பட்டியல் தயாரானதும் ஸ்டோர் மதிப்பீடு இணைக்கப்படும்.';

  @override
  String get thereIsNoDeityExceptAllah => 'அல்லாஹ்வைத் தவிர வேறு இறைவன் இல்லை';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'அல்லாஹ்வைக் கொண்டேயன்றி எந்த ஆற்றலும் சக்தியும் இல்லை';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'இது நினைவூட்டல்களைத் தனிப்பயனாக்கவும் உங்கள் முன்னேற்றத்தைக் கண்காணிக்கவும் உதவுகிறது.';

  @override
  String get tigerSEye => 'புலிக்கண்';

  @override
  String get today => 'இன்று';

  @override
  String get total => 'மொத்தம்';

  @override
  String get totalHasanat => 'மொத்த ஹஸனாத்';

  @override
  String get trackProgress => 'முன்னேற்றத்தைக் கண்காணி';

  @override
  String get trackYourReadingAndAchievements =>
      'உங்கள் ஓதுதலையும் சாதனைகளையும் கண்காணியுங்கள்.';

  @override
  String get tryAgain => 'மீண்டும் முயற்சி';

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'அனைத்து செயலி தீம்களையும் தனிப்பயனாக்கங்களையும் திறக்கவும்';

  @override
  String get usageGuidelines => 'பயன்பாட்டு வழிகாட்டுதல்கள்';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro-வை மரியாதையுடன் தனிப்பட்ட வழிபாடு, கற்றல் மற்றும் தினசரி இஸ்லாமிய வழக்கங்களுக்குப் பயன்படுத்துங்கள்.';

  @override
  String get viewAll => 'அனைத்தையும் பார்';

  @override
  String get w => 'மே';

  @override
  String get welcome => 'வரவேற்கிறோம்';

  @override
  String get west => 'மேற்கு';

  @override
  String get yaHayyuYaQayyum => 'யா ஹய்யு யா கய்யூம்';

  @override
  String get youReAllSet => 'எல்லாம் தயார்!';

  @override
  String get yourProgress => 'உங்கள் முன்னேற்றம்';

  @override
  String get continueLabel => 'தொடர்';

  @override
  String get amethyst => 'அமெதிஸ்ட்';

  @override
  String get indonesian => 'இந்தோனேசியம்';

  @override
  String get turkish => 'துருக்கியம்';

  @override
  String get vietnamese => 'வியட்நாமியம்';

  @override
  String get turquoise => 'பைரோஜா';

  @override
  String get wood => 'மரம்';

  @override
  String get left => 'மீதம்';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'உங்கள் முகப்புத் திரையில் ஊக்கம் பெறுங்கள்.';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get rounds => 'சுற்றுகள்';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'தொழுகை நினைவூட்டல்கள் மற்றும் முழுத்திரை அலாரம்';

  @override
  String get holyMessage => 'தினசரி நினைவூட்டல்';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'அனைத்து ஆப் அமைப்புகளும் ஒரே இடத்தில்';

  @override
  String get aboutQuranProDescription =>
      'தொழுகை நேரங்கள், கிப்லா, குர்ஆன் வாசிப்பு மற்றும் தஸ்பீஹ் ஒரே தினசரி துணையில்.';

  @override
  String get feedbackDescription =>
      'support@quranpro.app க்கு கருத்துகளை அனுப்புங்கள். உங்கள் பரிந்துரைகள் தொழுகை, குர்ஆன், கிப்லா மற்றும் தஸ்பீஹ் ஆகியவற்றை மேம்படுத்த உதவுகின்றன.';

  @override
  String get stopAudio => 'ஒலியை நிறுத்து';

  @override
  String get previousAyah => 'முந்தைய ஆயா';

  @override
  String get nextAyah => 'அடுத்த ஆயா';

  @override
  String get reminderRing => 'ஒலி இயக்கம்';

  @override
  String get reminderVibrate => 'அதிர்வு மட்டும்';

  @override
  String get reminderSilent => 'அணைப்பு';

  @override
  String get darkMode => 'இருள் பயன்முறை';

  @override
  String get unlimited => 'வரம்பற்றது';

  @override
  String get skip => 'தவிர்';

  @override
  String get productUnavailableFriendly =>
      'இந்தப் பொருள் தற்போது கிடைக்கவில்லை. பின்னர் மீண்டும் முயலவும்.';

  @override
  String get restorePurchases => 'வாங்குதல்களை மீட்டெடு';

  @override
  String get calibratingCompass =>
      'அளவீடு செய்கிறது… உங்கள் தொலைபேசியை 8 வடிவில் அசைக்கவும்';

  @override
  String get estimatedLocation => 'மதிப்பிடப்பட்ட இருப்பிடம்';

  @override
  String get exploreMore => 'ஆராயுங்கள்';

  @override
  String get dailyToolkit => 'தினசரி இஸ்லாமிய கருவிகள்';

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
  String get namesOfAllah => 'அல்லாஹ்வின் 99 திருநாமங்கள்';

  @override
  String get asmaUlHusna => 'அஸ்மாஉல் ஹுஸ்னா';

  @override
  String get searchNames => 'பெயர்கள் அல்லது பொருள்களைத் தேடு';

  @override
  String get noNamesFound => 'பெயர்கள் எதுவும் இல்லை';

  @override
  String get islamicCalendar => 'இஸ்லாமிய நாட்காட்டி';

  @override
  String get hijriCalendarSubtitle =>
      'ஹிஜ்ரி தேதிகள் மற்றும் இஸ்லாமிய நிகழ்வுகள்';

  @override
  String get upcomingIslamicEvents => 'வரவிருக்கும் நிகழ்வுகள்';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்களில்',
      one: 'நாளை',
      zero: 'இன்று',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'இஸ்லாமிய புத்தாண்டு';

  @override
  String get eventAshura => 'ஆஷூரா நாள்';

  @override
  String get eventMawlid => 'மவ்லிதுன் நபி';

  @override
  String get eventIsraMiraj => 'இஸ்ரா மற்றும் மிஃராஜ்';

  @override
  String get eventMidShaban => 'ஷஅபான் நடுப்பகுதி';

  @override
  String get eventRamadanStart => 'ரமலான் தொடக்கம்';

  @override
  String get eventLaylatAlQadr => 'லைலத்துல் கத்ர்';

  @override
  String get eventEidAlFitr => 'ஈதுல் பித்ர்';

  @override
  String get eventArafah => 'அரஃபா நாள்';

  @override
  String get eventEidAlAdha => 'ஈதுல் அள்ஹா';

  @override
  String get hijriDateNote =>
      'ஹிஜ்ரி தேதிகள் கணக்கிடப்பட்டவை (உம்முல் குரா); உங்கள் பகுதியின் பிறை பார்வையிலிருந்து ஒரு நாள் வேறுபடலாம்.';

  @override
  String get calendarHijri => 'ஹிஜ்ரி';

  @override
  String get calendarGregorian => 'கிரிகோரியன்';

  @override
  String get holyMessageText1 =>
      'உங்களில் மிகச் சிறந்தவர்கள் நற்பண்பும் நல்ல குணமும் உடையவர்களே. (ஸஹீஹ் புகாரி)';

  @override
  String get holyMessageText2 =>
      'அல்லாஹ் உங்கள் தோற்றங்களையும் செல்வங்களையும் பார்ப்பதில்லை; மாறாக உங்கள் உள்ளங்களையும் செயல்களையும் பார்க்கிறான். (முஸ்லிம்)';

  @override
  String get holyMessageText3 =>
      'அல்லாஹ்விற்கு மிகவும் விருப்பமான செயல்கள், சிறியதாயினும் தொடர்ந்து செய்யப்படுபவையே. (புகாரி)';

  @override
  String get holyMessageText4 =>
      'மென்மை ஈமானின் அடையாளம்; மென்மையற்றவருக்கு ஈமான் இல்லை. (முஸ்லிம்)';

  @override
  String get holyMessageText5 =>
      'நல்ல வார்த்தை பேசு அல்லது மௌனமாக இரு. (புகாரி)';

  @override
  String get aboutTagline =>
      'தொழுகை, குர்ஆன் மற்றும் அல்லாஹ்வின் நினைவுக்கான உங்கள் தினசரி துணை.';

  @override
  String get aboutFeaturesTitle => 'உள்ளே என்ன இருக்கிறது';

  @override
  String get aboutFeaturePrayerTitle => 'தொழுகை நேரங்கள் மற்றும் அதான்';

  @override
  String get aboutFeaturePrayerBody =>
      'உங்கள் இருப்பிடத்திற்கான துல்லியமான நேரங்கள், முழுத்திரை அதான் அலாரங்களுடன்.';

  @override
  String get aboutFeatureQiblaTitle => 'கிப்லா திசை';

  @override
  String get aboutFeatureQiblaBody =>
      'நீங்கள் எங்கிருந்தாலும் கஃபாவை நோக்கிக் காட்டும் திசைகாட்டி.';

  @override
  String get aboutFeatureQuranTitle => 'குர்ஆன் வாசிக்கவும்';

  @override
  String get aboutFeatureQuranBody =>
      'அனைத்து 114 சூராக்களும், நிறுத்திய இடத்திலிருந்து தொடர புக்மார்க்குகளுடன்.';

  @override
  String get aboutFeatureTasbihTitle => 'டிஜிட்டல் தஸ்பீஹ்';

  @override
  String get aboutFeatureTasbihBody => 'ஒரே தட்டலில் உங்கள் திக்ரை எண்ணுங்கள்.';

  @override
  String get aboutFeatureNamesTitle =>
      '99 திருநாமங்கள் மற்றும் இஸ்லாமிய நாட்காட்டி';

  @override
  String get aboutFeatureNamesBody =>
      'அஸ்மாஉல் ஹுஸ்னா, ஹிஜ்ரி தேதிகள் மற்றும் இஸ்லாமிய விடுமுறைகள்.';

  @override
  String get aboutFeatureReminderTitle =>
      'தினசரி நினைவூட்டல்கள் மற்றும் தொடர்ச்சி';

  @override
  String get aboutFeatureReminderBody =>
      'தினமும் ஒரு ஹதீஸ் மற்றும் நிலைத்திருக்க உதவும் தொடர்ச்சி.';

  @override
  String get prayerTracker => 'தொழுகை கண்காணிப்பு';

  @override
  String get prayerTrackerSubtitle => 'தொழுத பின் தொழுகைகளைக் குறியுங்கள்';

  @override
  String prayedToday(int count) {
    return 'இன்று $count/5 தொழுதீர்கள்';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer தொழுததாகக் குறி';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer இன்னும் தொடங்கவில்லை';
  }

  @override
  String get tapTimelineToMark => 'குறிக்க தொழுகை நேரத்தைத் தட்டவும்';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer தொழுததாகக் குறிக்கப்பட்டது (+10 ஹசனாத்)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாள் தொடர்ச்சி',
      one: '1 நாள் தொடர்ச்சி',
      zero: 'இன்னும் தொடர்ச்சி இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'நிறைவு';

  @override
  String get totalPrayersLogged => 'பதிவான தொழுகைகள்';

  @override
  String get todayPrayers => 'இன்று';

  @override
  String get fullDayStreakHint =>
      'ஐந்து தொழுகைகளும் குறிக்கப்பட்ட நாட்களே தொடர்ச்சியாக எண்ணப்படும்.';

  @override
  String get paywallTitle => 'Quran Pro பிரீமியம்';

  @override
  String get paywallSubtitle =>
      'விளம்பரங்கள் இன்றி உங்கள் வணக்கத்தில் முழுமையாக கவனம் செலுத்துங்கள்.';

  @override
  String get paywallChoosePlan => 'உங்கள் திட்டத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String paywallContinue(String price) {
    return 'தொடர் · $price';
  }

  @override
  String get paywallOneTimeNote => 'ஒருமுறை கட்டணம். சந்தா அல்ல.';

  @override
  String get paywallBenefitNoAds => 'எந்தத் திரையிலும் விளம்பரம் இல்லை';

  @override
  String get paywallBenefitFocus => 'இடையூறின்றி குர்ஆன் வாசித்து தொழுங்கள்';

  @override
  String get paywallBenefitLifetime =>
      'ஒருமுறை செலுத்துங்கள், என்றும் வைத்திருங்கள்';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro-வின் எதிர்கால புதுப்பிப்புகளுக்கு ஆதரவளியுங்கள்';

  @override
  String get paywallLifetime => 'வாழ்நாள்';

  @override
  String get periodModeTitle => 'மாதவிடாய் பயன்முறை';

  @override
  String get periodModeOff =>
      'தொழாத நாட்களில் கண்காணிப்பை இடைநிறுத்துங்கள். உங்கள் தொடர்ச்சி பாதுகாக்கப்படும்.';

  @override
  String periodModeOn(String date) {
    return '$date முதல் இயக்கத்தில். இந்த நாட்கள் உங்கள் தொடர்ச்சியை முறிக்காது.';
  }

  @override
  String get periodExcusedDay => 'விலக்கு';

  @override
  String get periodLongPressHint =>
      'ஒரு தேதியை விலக்கு நாளாகக் குறிக்க நீண்ட நேரம் அழுத்தவும்.';

  @override
  String get fridayReminderTitle => 'ஜும்ஆ முபாரக்';

  @override
  String get fridayReminderBody =>
      'இன்று வெள்ளிக்கிழமை: ஜும்ஆவுக்குத் தயாராகி சூரா அல்-கஹ்ஃப் ஓதுங்கள்.';

  @override
  String get fridayReminderSetting => 'வெள்ளிக்கிழமை நினைவூட்டல்';

  @override
  String get fridayReminderSettingSubtitle =>
      'ஜும்ஆ மற்றும் சூரா அல்-கஹ்ஃப், வெள்ளி 10:00';

  @override
  String get azkarMorning => 'காலை அஸ்கார்';

  @override
  String get azkarEvening => 'மாலை அஸ்கார்';

  @override
  String get azkarMorningReminderBody =>
      'காலை திக்ருடன் உங்கள் நாளைத் தொடங்குங்கள்.';

  @override
  String get azkarEveningReminderBody => 'மாலை திக்ருக்கான நேரம்.';

  @override
  String get azkarReminderSetting => 'அஸ்கார் நினைவூட்டல்கள்';

  @override
  String get azkarReminderSettingSubtitle => 'காலை 7:00 மற்றும் மாலை 17:00';

  @override
  String get islamicRemindersChannel => 'இஸ்லாமிய நினைவூட்டல்கள்';

  @override
  String get addHomeWidget => 'முகப்புத் திரையில் விட்ஜெட் சேர்';

  @override
  String get addHomeWidgetSubtitle =>
      'அடுத்த தொழுகையும் கவுண்ட்டவுனும் ஒரே பார்வையில்';

  @override
  String get addHomeWidgetUnsupported =>
      'உங்கள் லாஞ்சர் ஆப்பிலிருந்து விட்ஜெட்களைச் சேர்க்க முடியாது. முகப்புத் திரையை நீண்ட நேரம் அழுத்தி, விட்ஜெட்களைத் திறந்து Quran Pro-வைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get countdownNotification => 'அறிவிப்புகளில் கவுண்ட்டவுன்';

  @override
  String get countdownNotificationSubtitle =>
      'அடுத்த தொழுகையையும் மீதமுள்ள நேரத்தையும் அறிவிப்புப் பட்டியில் வைத்திருங்கள்';

  @override
  String get azkarTitle => 'துஆக்கள் & அஸ்கார்';

  @override
  String get azkarSubtitle => 'ஹிஸ்னுல் முஸ்லிமிலிருந்து தினசரி திக்ர்';

  @override
  String azkarCount(int count) {
    return '$count அஸ்கார்';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× திரும்பச் சொல்';
  }

  @override
  String get azkarTapToCount => 'எண்ண அட்டையைத் தட்டவும்';

  @override
  String get azkarDone => 'முடிந்தது';

  @override
  String get azkarAllDone =>
      'அனைத்தும் முடிந்தது. அல்லாஹ் உங்களிடமிருந்து ஏற்றுக்கொள்வானாக.';

  @override
  String get azkarReset => 'மீண்டும் தொடங்கு';

  @override
  String azkarSource(String source) {
    return 'ஆதாரம்: $source';
  }

  @override
  String get azkarCatMorning => 'காலை';

  @override
  String get azkarCatEvening => 'மாலை';

  @override
  String get azkarCatAfterPrayer => 'தொழுகைக்குப் பின்';

  @override
  String get azkarCatSleep => 'உறங்கும் முன்';

  @override
  String get azkarCatWaking => 'எழுந்தவுடன்';

  @override
  String get azkarCatAdhan => 'அதான்';

  @override
  String get azkarCatWudu => 'உளூ';

  @override
  String get azkarCatMosque => 'பள்ளிவாசல்';

  @override
  String get azkarCatHome => 'வீட்டை விட்டு வெளியேறுதல் & நுழைதல்';

  @override
  String get azkarCatFood => 'உணவு';

  @override
  String get azkarCatTravel => 'பயணம்';

  @override
  String get azkarCatDistress => 'கவலை & துன்பம்';

  @override
  String get azkarCatForgiveness => 'மன்னிப்புக் கோருதல்';

  @override
  String get azkarCatPraise => 'அல்லாஹ்வைப் புகழ்தல்';

  @override
  String get widgetPromptTitle => 'உங்கள் முகப்புத் திரையில் தொழுகை நேரங்கள்';

  @override
  String get widgetPromptBody =>
      'ஆப்பைத் திறக்காமலே அடுத்த தொழுகையையும் நேரடி கவுண்ட்டவுனையும் பாருங்கள்.';

  @override
  String get widgetPromptAdd => 'விட்ஜெட் சேர்';

  @override
  String get widgetPromptLater => 'பிறகு பார்க்கலாம்';

  @override
  String get khatmTitle => 'கத்ம் திட்டமிடல்';

  @override
  String get khatmSubtitle => 'முழு குர்ஆனையும் திட்டப்படி நிறைவு செய்யுங்கள்';

  @override
  String get khatmChoosePlan => 'குர்ஆனை நிறைவு செய்ய';

  @override
  String khatmDays(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get khatmStart => 'திட்டத்தைத் தொடங்கு';

  @override
  String get khatmToday => 'இன்றைய வாசிப்பு';

  @override
  String khatmPages(int from, int to) {
    return 'பக்கங்கள் $from – $to';
  }

  @override
  String get khatmMarkDone => 'இன்றைய பகுதியை வாசித்தேன்';

  @override
  String get khatmTodayDone => 'இன்றைய பகுதி முடிந்தது';

  @override
  String khatmProgress(int page) {
    return '$page / 604 பக்கங்கள்';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days நாட்கள் மீதம்';
  }

  @override
  String get khatmCurrentPage => 'வாசித்த பக்கங்கள்';

  @override
  String get khatmFinished =>
      'நீங்கள் குர்ஆனை நிறைவு செய்தீர்கள்! அல்லாஹ் ஏற்றுக்கொள்வானாக.';

  @override
  String get khatmStartAgain => 'புதிய கத்மைத் தொடங்கு';

  @override
  String khatmCompleted(int count) {
    return 'நிறைவு செய்த கத்ம்கள்: $count';
  }

  @override
  String get khatmChangePlan => 'திட்டத்தை மாற்று';

  @override
  String get qadaTitle => 'கழா தொழுகைகள்';

  @override
  String get qadaSubtitle =>
      'நிறைவேற்ற வேண்டிய தவறிய தொழுகைகளைக் கண்காணியுங்கள்';

  @override
  String qadaOwedTotal(int count) {
    return 'நிறைவேற்ற வேண்டிய $count தொழுகைகள்';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count நிறைவேற்றப்பட்டன';
  }

  @override
  String get qadaMakeUp => 'ஒன்று நிறைவேற்றினேன்';

  @override
  String get qadaEstimate => 'தவறிய நாட்களைச் சேர்';

  @override
  String get qadaEstimateHint =>
      'ஒரு நாளுக்கு ஒவ்வொரு தொழுகையிலும் ஒன்றைச் சேர்க்கும்';

  @override
  String get qadaDaysField => 'நாட்கள்';

  @override
  String get qadaAdd => 'சேர்';

  @override
  String khatmPerDay(int pages) {
    return 'ஒரு நாளைக்கு சுமார் $pages பக்கங்கள்';
  }

  @override
  String get zakatTitle => 'ஜகாத் கணிப்பான்';

  @override
  String get zakatSubtitle => 'நிஸாபுக்கு மேற்பட்ட சேமிப்பில் 2.5%';

  @override
  String get zakatAssets => 'உங்களிடம் உள்ளவை';

  @override
  String get zakatCash => 'ரொக்கம் & வங்கி இருப்பு';

  @override
  String get zakatGoldGrams => 'தங்கம் (கிராம்)';

  @override
  String get zakatSilverGrams => 'வெள்ளி (கிராம்)';

  @override
  String get zakatInvestments => 'முதலீடுகள் & வணிகப் பொருட்கள்';

  @override
  String get zakatReceivables => 'உங்களுக்கு வர வேண்டிய பணம்';

  @override
  String get zakatDebts => 'இப்போது செலுத்த வேண்டிய கடன்கள்';

  @override
  String get zakatPrices => 'இன்றைய விலைகள் (கிராமுக்கு)';

  @override
  String get zakatGoldPrice => 'தங்க விலை';

  @override
  String get zakatSilverPrice => 'வெள்ளி விலை';

  @override
  String get zakatNisabBasis => 'நிஸாப் அடிப்படை';

  @override
  String get zakatGoldNisab => 'தங்கம் (85 கி)';

  @override
  String get zakatSilverNisab => 'வெள்ளி (595 கி)';

  @override
  String get zakatNetWealth => 'ஜகாத் கடமையான செல்வம்';

  @override
  String get zakatNisab => 'நிஸாப்';

  @override
  String get zakatDue => 'செலுத்த வேண்டிய ஜகாத்';

  @override
  String get zakatBelowNisab => 'நிஸாபுக்குக் கீழ்: ஜகாத் கடமை இல்லை.';

  @override
  String get zakatNeedPrice =>
      'நிஸாபைக் கணக்கிட தங்கம் அல்லது வெள்ளியின் விலையை உள்ளிடவும்.';

  @override
  String get zakatDisclaimer =>
      'முழு சந்திர ஆண்டு வைத்திருந்த செல்வத்திற்கே ஜகாத் கடமையாகும். சிறப்பு நிலைகளில் ஓர் அறிஞரிடம் கேளுங்கள்.';

  @override
  String get ramadanTitle => 'ரமலான்';

  @override
  String get ramadanSubtitle => 'ஸஹர், இஃப்தார் மற்றும் உங்கள் நோன்புகள்';

  @override
  String ramadanDaysUntil(int days) {
    return 'ரமலானுக்கு $days நாட்கள்';
  }

  @override
  String ramadanDayOf(int day) {
    return 'ரமலானின் $day-ஆம் நாள்';
  }

  @override
  String get ramadanSuhoorEnds => 'ஸஹர் முடிவு';

  @override
  String get ramadanIftar => 'இஃப்தார்';

  @override
  String get ramadanUntilIftar => 'இஃப்தார் வரை';

  @override
  String get ramadanUntilSuhoor => 'ஸஹர் முடியும் வரை';

  @override
  String get ramadanFastLog => 'என் நோன்புகள்';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total நாட்கள் நோன்பு';
  }

  @override
  String get ramadanFastHint =>
      'நோன்பு நோற்றதாகக் குறிக்க ஒரு நாளைத் தட்டவும்.';

  @override
  String get ramadanSuhoorReminder => 'ஸஹர் நினைவூட்டல்';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'ரமலானில் ஃபஜ்ருக்கு 45 நிமிடங்களுக்கு முன்';

  @override
  String get ramadanSuhoorNotificationTitle => 'ஸஹர் நேரம்';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'ஃபஜ்ர் $time மணிக்கு. அதற்கு முன் உண்டு பருகுங்கள்.';
  }

  @override
  String get ramadanNeedLocation =>
      'ஸஹர் மற்றும் இஃப்தாருக்குத் தொழுகை நேரங்கள் தேவை.';

  @override
  String get ramadanDuaIftar => 'இஃப்தார் துஆ';

  @override
  String get azkarCatIftar => 'நோன்பு திறத்தல்';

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
  String get verseOfTheDay => 'இன்றைய ஆயா';

  @override
  String get shortcutsNow => 'இப்போதைக்கு';

  @override
  String get shortcutKhatmToday => 'இன்றைய குர்ஆன் வாசிப்பு';

  @override
  String get shortcutStartKhatm => 'கத்மைத் திட்டமிடு';

  @override
  String get hifzTitle => 'மனப்பாடம்';

  @override
  String get hifzSubtitle =>
      'ஆயாக்கள் மனதில் பதியும் வரை திரும்பச் சொல்லுங்கள்';

  @override
  String hifzRange(int from, int to) {
    return 'ஆயாக்கள் $from – $to';
  }

  @override
  String get hifzRepeatEach => 'ஒவ்வொரு ஆயாவையும் திரும்பச் சொல்';

  @override
  String get hifzRounds => 'முழு வரம்பையும் திரும்பச் சொல்';

  @override
  String get hifzEndless => 'நான் நிறுத்தும் வரை';

  @override
  String get hifzHideText => 'அரபி உரையை மறை';

  @override
  String get hifzHideTextHint => 'உங்களைச் சோதிக்க ஓர் ஆயாவைத் தட்டவும்';

  @override
  String get hifzStart => 'மனப்பாடத்தைத் தொடங்கு';

  @override
  String get hifzStop => 'நிறுத்து';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'ஆயா $ayah · $rep/$reps · சுற்று $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'உளூ & தொழுகை வழிகாட்டி';

  @override
  String get guideSubtitle => 'படிப்படியாக';

  @override
  String get guideWudu => 'உளூ';

  @override
  String get guideSalah => 'தொழுகை';

  @override
  String get guideNote =>
      'பொதுவான சுன்னி நடைமுறையைப் பின்பற்றுகிறது. சில விவரங்கள் மத்ஹபுகளுக்கிடையே வேறுபடும்; நீங்கள் கற்றுக்கொண்டதைப் பின்பற்றுங்கள்.';

  @override
  String guideStep(int n) {
    return 'படி $n';
  }

  @override
  String get wudu1T => 'நிய்யத்தும் பிஸ்மில்லாஹ்வும்';

  @override
  String get wudu1B =>
      'உளூ செய்ய உள்ளத்தில் நிய்யத் செய்து, பின் பிஸ்மில்லாஹ் சொல்லுங்கள்.';

  @override
  String get wudu2T => 'கைகளைக் கழுவுங்கள்';

  @override
  String get wudu2B =>
      'இரு கைகளையும் மணிக்கட்டு வரை, விரல் இடுக்குகளிலும் உட்பட, மூன்று முறை கழுவுங்கள்.';

  @override
  String get wudu3T => 'வாயைக் கொப்பளியுங்கள்';

  @override
  String get wudu3B => 'வாயில் நீர் எடுத்து சுழற்றி உமிழுங்கள், மூன்று முறை.';

  @override
  String get wudu4T => 'மூக்கைச் சுத்தம் செய்யுங்கள்';

  @override
  String get wudu4B =>
      'வலக்கையால் மூக்கில் நீர் இழுத்து இடக்கையால் சிந்துங்கள், மூன்று முறை.';

  @override
  String get wudu5T => 'முகத்தைக் கழுவுங்கள்';

  @override
  String get wudu5B =>
      'முடி வளர்ச்சி எல்லையிலிருந்து தாடை வரை, காதிலிருந்து காது வரை முழு முகத்தையும் மூன்று முறை கழுவுங்கள்.';

  @override
  String get wudu6T => 'கைகளை முழங்கை வரை கழுவுங்கள்';

  @override
  String get wudu6B =>
      'வலக்கையை விரல் நுனியிலிருந்து முழங்கை உட்பட மூன்று முறை கழுவி, பின் இடக்கையைக் கழுவுங்கள்.';

  @override
  String get wudu7T => 'தலையைத் தடவுங்கள்';

  @override
  String get wudu7B =>
      'ஈரக் கைகளால் தலையை முன்னிருந்து பின்னாகவும் மீண்டும் முன்னாகவும் ஒரு முறை தடவுங்கள்.';

  @override
  String get wudu8T => 'காதுகளைத் தடவுங்கள்';

  @override
  String get wudu8B =>
      'காதுகளின் உட்புறத்தை ஆட்காட்டி விரல்களாலும் பின்புறத்தை கட்டைவிரல்களாலும் ஒரு முறை தடவுங்கள்.';

  @override
  String get wudu9T => 'கால்களைக் கழுவுங்கள்';

  @override
  String get wudu9B =>
      'வலக்காலை கணுக்கால் உட்பட, விரல் இடுக்குகளிலும் சேர்த்து மூன்று முறை கழுவி, பின் இடக்காலைக் கழுவுங்கள்.';

  @override
  String get wudu10T => 'உளூவிற்குப் பின் துஆ';

  @override
  String get wudu10B =>
      'சாட்சி கூறி, அல்லாஹ்விடம் உங்களைத் தூய்மைப்படுத்தும்படி கேளுங்கள்.';

  @override
  String get salah1T => 'கிப்லாவை முன்னோக்குங்கள்';

  @override
  String get salah1B =>
      'உளூவுடன் கிப்லாவை முன்னோக்கி நின்று, தொழுகைக்கான நிய்யத்தை உள்ளத்தில் செய்யுங்கள்.';

  @override
  String get salah2T => 'தொடக்க தக்பீர்';

  @override
  String get salah2B => 'கைகளை உயர்த்தி, தொடங்க அல்லாஹு அக்பர் சொல்லுங்கள்.';

  @override
  String get salah3T => 'நிற்பதும் ஓதுதலும்';

  @override
  String get salah3B =>
      'வலக்கையை இடக்கை மேல் வையுங்கள். சூரா அல்-ஃபாத்திஹா ஓதி, பின் மற்றொரு சூரா அல்லது சில ஆயாக்கள் ஓதுங்கள்.';

  @override
  String get salah4T => 'ருகூஃ (குனிதல்)';

  @override
  String get salah4B =>
      'அல்லாஹு அக்பர் சொல்லி, முதுகை நேராக்கி கைகளை முழங்காலில் வைத்துக் குனியுங்கள்.';

  @override
  String get salah5T => 'ருகூவிலிருந்து எழுதல்';

  @override
  String get salah5B =>
      'முதல் வாசகத்தைச் சொல்லியபடி எழுந்து, நேராக நின்றபின் இரண்டாவதைச் சொல்லுங்கள்.';

  @override
  String get salah6T => 'ஸுஜூத் (சிரம் பணிதல்)';

  @override
  String get salah6B =>
      'அல்லாஹு அக்பர் சொல்லி, நெற்றி மற்றும் மூக்கு, இரு உள்ளங்கைகள், இரு முழங்கால்கள் மற்றும் கால் விரல்கள் தரையில் படும்படி ஸுஜூத் செய்யுங்கள்.';

  @override
  String get salah7T => 'இரு ஸுஜூதுகளுக்கிடையே அமர்தல்';

  @override
  String get salah7B =>
      'அல்லாஹு அக்பர் சொல்லி சிறிது அமர்ந்து, பின் அதேபோல் இரண்டாவது ஸுஜூத் செய்யுங்கள். இது ஒரு ரக்அத்தை நிறைவு செய்கிறது.';

  @override
  String get salah8T => 'தஷஹ்ஹுத்';

  @override
  String get salah8B =>
      'ஒவ்வொரு இரண்டாவது ரக்அத்திற்குப் பிறகும் அமர்ந்து தஷஹ்ஹுத் ஓதுங்கள்.';

  @override
  String get salah9T => 'நபியின் மீது ஸலவாத்';

  @override
  String get salah9B =>
      'இறுதி அமர்வில், தஷஹ்ஹுதுக்குப் பிறகு, நபி ﷺ அவர்கள் மீது ஸலவாத் கூறுங்கள்.';

  @override
  String get salah10T => 'முடிவு ஸலாம்';

  @override
  String get salah10B =>
      'முகத்தை வலப்புறமும் பின் இடப்புறமும் திருப்பி, ஒவ்வொரு முறையும் அஸ்ஸலாமு அலைக்கும் வரஹ்மத்துல்லாஹ் சொல்லுங்கள்.';

  @override
  String get salahRakahs =>
      'கடமையான ரக்அத்கள்: ஃபஜ்ர் 2 · லுஹர் 4 · அஸ்ர் 4 · மஃரிப் 3 · இஷா 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer முடிந்தது';
  }

  @override
  String get prayerDoneAccept => 'அல்லாஹ் உங்கள் தொழுகையை ஏற்றுக்கொள்வானாக';

  @override
  String prayerDoneToday(int count) {
    return 'இன்று: $count/5 தொழுகைகள்';
  }

  @override
  String get prayerDoneAllFive => 'இன்றைய ஐந்து தொழுகைகளும் முடிந்தன!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ஹஸனாத்';
  }

  @override
  String get prayerDoneContinue => 'தொடரவும்';

  @override
  String get prayerDoneDouble => 'x2 · விளம்பரம் பார்க்கவும்';

  @override
  String get prayerDoneDoubled => 'இரட்டிப்பானது!';

  @override
  String get alarmStop => 'நிறுத்து';

  @override
  String get alarmSwipeHint => 'நிறுத்த மேலே அல்லது கீழே ஸ்வைப் செய்யவும்';

  @override
  String get alarmOpenApp => 'ஆப்பைத் திற';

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
  String get splashAdsNotice => 'இந்தச் செயலில் விளம்பரங்கள் இருக்கலாம்';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajrக்குப் பிறகு மற்றும் $asrக்குப் பிறகு';
  }

  @override
  String get azkarDoneToday => 'இன்று முடிந்தது';

  @override
  String get skinsTitle => 'தீம்கள்';

  @override
  String get skinsSettingsSubtitle => 'செயலி தீம்கள் மற்றும் தஸ்பீஹ் மணிகள்';

  @override
  String get skinsTabApp => 'செயலி தீம்';

  @override
  String get skinsTabBeads => 'தஸ்பீஹ் மணிகள்';

  @override
  String get skinEmerald => 'மரகதம்';

  @override
  String get skinEmeraldDesc => 'மென்மையான பொன்னுடன் அடர் மரகதம்';

  @override
  String get skinDesert => 'பாலைவன அந்தி';

  @override
  String get skinDesertDesc => 'வெதுவெதுப்பான மணல், அம்பர் ஒளி, மணல் குன்றுகள்';

  @override
  String get skinMedina => 'மதீனா இரவு';

  @override
  String get skinMedinaDesc => 'நள்ளிரவு இண்டிகோ, பிறை மற்றும் நட்சத்திரங்கள்';

  @override
  String get skinAndalus => 'அண்டலூசியா மாணிக்கம்';

  @override
  String get skinAndalusDesc =>
      'குதிரைலாட வளைவுகளின் கீழ் அரக்கு நிறமும் ரோஜா பொன்னும்';

  @override
  String get skinIsfahan => 'இஸ்ஃபஹான் ஓடுகள்';

  @override
  String get skinIsfahanDesc => 'எட்டு முனை நட்சத்திரங்களுடன் பச்சை-நீல ஓடுகள்';

  @override
  String get skinAmethyst => 'செவ்வந்திக்கல்';

  @override
  String get skinAmethystDesc => 'பின்னிய வட்டங்களுடன் ஊதா இரவு';

  @override
  String get skinOnyxGold => 'கோமேதகம் & பொன்';

  @override
  String get skinOnyxGoldDesc =>
      'கருப்பு நிறம், தூய பொன் கம்பிவலை மற்றும் சட்டகம்';

  @override
  String get skinRamadan => 'ரமலான் இரவு';

  @override
  String get skinRamadanDesc =>
      'அரச நீலம், பொன் விளக்குகள், குவிமாடங்கள் மற்றும் பிறை';

  @override
  String get beadWood => 'அகில் மரம்';

  @override
  String get beadJade => 'பச்சை ஜேட்';

  @override
  String get beadOnyx => 'கருப்பு கோமேதகம்';

  @override
  String get beadLapis => 'லாப்பிஸ் லசூலி';

  @override
  String get beadCarnelian => 'சிவப்பு கார்னீலியன்';

  @override
  String get beadPearl => 'முத்து';

  @override
  String get beadAmethyst => 'செவ்வந்திக்கல்';

  @override
  String get beadTurquoise => 'பச்சை நீலக்கல்';

  @override
  String get beadTigersEye => 'புலிக்கண்';

  @override
  String get beadGolden => 'பொன் பிலிகிரி';

  @override
  String get skinInUse => 'பயன்பாட்டில்';

  @override
  String get skinApply => 'பயன்படுத்து';

  @override
  String get skinFree => 'இலவசம்';

  @override
  String get skinLocked => 'பூட்டப்பட்டது';

  @override
  String skinUnlockHasanat(String count) {
    return '$count ஹசனாத் அடையுங்கள்';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count திக்ர் அடையுங்கள்';
  }

  @override
  String get skinWatchAd => 'விளம்பரம் பாருங்கள்: 3 நாட்கள் முயற்சிக்கவும்';

  @override
  String get skinPremiumOnly => 'Premium மட்டும்';

  @override
  String get skinGetPremium => 'Premium மூலம் எப்போதும் திறக்கவும்';

  @override
  String get skinAdNotReady =>
      'விளம்பரம் இன்னும் தயாராகவில்லை. சிறிது நேரத்தில் மீண்டும் முயற்சிக்கவும்.';

  @override
  String skinUnlockedToast(String name) {
    return '$name திறக்கப்பட்டது!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'உங்கள் ஹசனாத்: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'உங்கள் திக்ர்: $count';
  }

  @override
  String get skinChooseBeads => 'மணிகளைத் தேர்ந்தெடுங்கள்';

  @override
  String skinTrialLeft(String time) {
    return 'சோதனை · $time மீதம்';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 நாட்களுக்குத் திறக்கப்பட்டது';
  }

  @override
  String get skinRamadanFreeHint => 'ஒவ்வொரு ரமலானிலும் இலவசம்';

  @override
  String get skinsTabFrames => 'சட்டகங்கள்';

  @override
  String get frameHint =>
      'சூரா தலைப்பைச் சுற்றியுள்ள சட்டகம். அனைத்தும் இலவசம்.';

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
  String get frameNone => 'சட்டகம் இல்லை';

  @override
  String get frameCartouche => 'கார்டூச்';

  @override
  String get frameClassic => 'கிளாசிக் பொன்';

  @override
  String get frameMihrab => 'மிஹ்ராப் வளைவு';

  @override
  String get frameOttoman => 'ஒட்டோமான்';

  @override
  String get frameStar => 'நட்சத்திர முனைகள்';

  @override
  String get frameVine => 'கொடி சுருள்';

  @override
  String get frameBeads => 'முத்து விளிம்பு';

  @override
  String get frameRoyal => 'அரச மகுடம்';

  @override
  String get notificationPermissionNeeded =>
      'இந்த நினைவூட்டலைப் பெற அமைப்புகளில் அறிவிப்புகளை அனுமதிக்கவும்.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'புதிய தீம்கள் மற்றும் மணிகள்: 7 நாட்கள் அனைத்தையும் இலவசமாக முயலுங்கள். $time மீதம்';
  }

  @override
  String get newBadge => 'புதிது';

  @override
  String get iapSuccessTitle => 'வாங்குதல் முடிந்தது';

  @override
  String iapSuccessBody(String product) {
    return '$product இப்போது உங்களுடையது. செயலியை ஆதரித்ததற்கு நன்றி!';
  }

  @override
  String get iapRestoredTitle => 'வாங்குதல் மீட்டெடுக்கப்பட்டது';

  @override
  String iapRestoredBody(String product) {
    return '$product இந்தச் சாதனத்தில் மீண்டும் செயலில் உள்ளது.';
  }

  @override
  String get iapFailedTitle => 'வாங்குதல் நிறைவடையவில்லை';

  @override
  String get iapFailedBody =>
      'உங்களிடம் கட்டணம் வசூலிக்கப்படவில்லை. இணைப்பையும் கட்டண முறையையும் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get iapUnlockSkins =>
      'அனைத்து தீம்களும் தஸ்பீஹ் மணிகளும் திறக்கப்பட்டன';

  @override
  String get iapChooseTheme => 'தீமைத் தேர்ந்தெடுக்கவும்';

  @override
  String get hifzGuide =>
      'மனப்பாடம் செய்ய இங்கே தட்டவும்: ஆயத்துகளை மீண்டும் கேட்டு, உங்களைச் சோதிக்க உரையை மறைக்கவும்';

  @override
  String get gotIt => 'புரிந்தது';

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
  String get alarmVibrateOnly => 'இந்தத் தொழுகைக்கு அதிர்வு மட்டும்';

  @override
  String get prayerAlertQuestion => 'தொழுகை நேரங்களை எப்படி அறிவிக்க வேண்டும்?';

  @override
  String get prayerAlertAdhan => 'அதான்';

  @override
  String get prayerAlertChangeLater =>
      'முகப்பில் ஒவ்வொரு தொழுகைக்கும் இதை மாற்றலாம்.';

  @override
  String get inviteFriends => 'நண்பர்களை அழையுங்கள்';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'அழைக்கும் ஒவ்வொரு நாளும் $points புள்ளிகள் பெறுங்கள்';
  }

  @override
  String get inviteSheetTitle => 'நண்பர்களை அழைத்து புள்ளிகள் பெறுங்கள்';

  @override
  String get inviteRewardYou => 'நீங்கள், நாளுக்கு ஒருமுறை';

  @override
  String get inviteRewardFriend => 'உங்கள் நண்பர், நிறுவும்போது';

  @override
  String get inviteDoneToday =>
      'இன்று பெற்றுவிட்டீர்கள், நாளை மீண்டும் வாருங்கள்';

  @override
  String get inviteSheetBody =>
      'உங்கள் நண்பர்கள் எந்தத் தொழுகையையும் தவறவிடாமல் இருக்க Quran Pro-வைப் பகிருங்கள். புள்ளிகள் தீம்களையும் தஸ்பீஹ் மணிகளையும் திறக்கும்.';

  @override
  String get inviteShareButton => 'அழைப்பு இணைப்பைப் பகிருங்கள்';

  @override
  String inviteShareMessage(int points, String link) {
    return 'அஸ்ஸலாமு அலைக்கும்! அதான், கிப்லா, குர்ஆனுடன் தொழுகை நேரங்களுக்கு நான் Quran Pro பயன்படுத்துகிறேன். என் இணைப்பின் மூலம் நிறுவி $points இலவசப் புள்ளிகளைப் பெறுங்கள்: $link';
  }

  @override
  String get inviteWelcomeTitle => 'உங்கள் நண்பரிடமிருந்து வரவேற்புப் பரிசு';

  @override
  String get pointsTaskInvite => 'ஒரு நண்பரை அழையுங்கள்';

  @override
  String get appNewsSetting => 'ஆப் செய்திகள்';

  @override
  String get appNewsSettingSubtitle =>
      'ஆப் புதுப்பிப்புகள் மற்றும் அவ்வப்போது நினைவூட்டல்கள்';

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
