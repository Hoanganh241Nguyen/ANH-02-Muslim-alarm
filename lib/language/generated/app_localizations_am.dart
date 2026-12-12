// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get week => 'ሳምንት';

  @override
  String get month => 'ወር';

  @override
  String get lifetime => 'ሁሉም ጊዜ';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote => 'ከሥራዎ ትንሽ አረፍ ይበሉና ለአላህ ጊዜ ይስጡ።';

  @override
  String get prayerAlarmDefaultName => 'ሶላት';

  @override
  String productUnavailable(Object id) {
    return 'ምርት $id ለግዢ አይገኝም።';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'የ$productId ግዢ ተሳክቷል!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'የ$productId ግዢ ተመልሷል!';
  }

  @override
  String daysCount(Object count) {
    return '$count ቀናት';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ቀጣይ፡ $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'ወደ መካ ያለው ርቀት፡ $distance ኪሜ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'ከ$minutes ደቂቃ በኋላ አስታውሰኝ';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'የ$prayerName ሶላት ጊዜ ደርሷል';
  }

  @override
  String roundValue(Object round) {
    return 'ዙር፡ $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language ተመርጧል';
  }

  @override
  String juzNumber(Object juz) {
    return 'ጁዝ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'ገጽ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ሒዝብ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName፡ አያ $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count አያዎች';
  }

  @override
  String ayahNo(Object ayah) {
    return 'የአያ ቁጥር: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current ከ$total አያዎች';
  }

  @override
  String get selectSurah => 'ሱራ ይምረጡ';

  @override
  String get meccan => 'መካ';

  @override
  String get medinan => 'መዲና';

  @override
  String levelNumber(Object level) {
    return 'ደረጃ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(ሱራ አል-በቀራ 2:238)';

  @override
  String get text1juz => '1 ጁዝ';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 ገጾች';

  @override
  String get text100dhikr => '100 ዚክር';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 ገጾች';

  @override
  String get text28cclearsky => '28°C - ጥርት ያለ ሰማይ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 ገጾች';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'ስለ መተግበሪያው';

  @override
  String get aboutQuranPro => 'ስለ Quran Pro';

  @override
  String get activity => 'እንቅስቃሴ';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'ማስታወቂያ እየተጫነ ነው። እባክዎ ከጥቂት ቆይታ በኋላ ይሞክሩ።';

  @override
  String get addCustomDhikr => 'የራስዎን ዚክር ያክሉ';

  @override
  String get addCustomDhikr2 => 'የራስዎን ዚክር ያክሉ';

  @override
  String get addDhikr => 'ዚክር ያክሉ';

  @override
  String get adjustPosition => 'አቀማመጥን ያስተካክሉ';

  @override
  String get afternoon => 'ከሰዓት';

  @override
  String get alMasjidAlHaram => 'አል-መስጂድ አል-ሐራም';

  @override
  String get alhamdulillahiRabbilAlamin => 'አልሐምዱሊላሂ ረቢል ዓለሚን';

  @override
  String get alignedToQibla => 'ወደ ቂብላ ተስተካክሏል';

  @override
  String get allPraiseIsDueToAllah => 'ምስጋና ሁሉ ለአላህ ነው';

  @override
  String get allPremiumFeaturesAtADiscountedPrice => 'ሁሉም ፕሪሚየም ባህሪያት በቅናሽ ዋጋ';

  @override
  String get allInOneQuranApp => 'ሁሉን አቀፍ የቁርኣን መተግበሪያ';

  @override
  String get allahIsSufficientForMeThereIsNo => 'አላህ ይበቃኛል፤ ከእርሱ በቀር አምላክ የለም';

  @override
  String get allahIsTheGreatest => 'አላህ ታላቁ ነው';

  @override
  String get allahuAkbar => 'አላሁ አክበር';

  @override
  String get allahummaSalliAlaMuhammad => 'አላሁመ ሰሊ ዓላ ሙሐመድ';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'የአካባቢ ፈቃድ ይፍቀዱ ወይም አማራጭ መርሃ ግብሩን ለመጠቀም «እንደገና ሞክር»ን ይንኩ።';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'የሶላት ጊዜያትንና ዕለታዊ ማስታወሻዎችን ለመቀበል ማሳወቂያዎችን ይፍቀዱ።';

  @override
  String get allowTheAppToRunInTheBackground => 'መተግበሪያው በጀርባ እንዲሠራ ይፍቀዱ';

  @override
  String get app => 'መተግበሪያ';

  @override
  String get arabic => 'ዐረብኛ';

  @override
  String get asr => 'አስር';

  @override
  String get auzuBillahiMinAshShaytanirRajim => 'አዑዙ ቢላሂ ሚነሽ ሸይጣኒር ረጂም';

  @override
  String get avg => 'አማካይ';

  @override
  String get ayah => 'አያ';

  @override
  String get batteryOptimization => 'የባትሪ ማሻሻያ';

  @override
  String get beautifulWidgets => 'ውብ ዊጀቶች';

  @override
  String get bestValue => 'ምርጥ ዋጋ';

  @override
  String get blackOnyx => 'ጥቁር ኦኒክስ';

  @override
  String get bookmarks => 'ዕልባቶች';

  @override
  String get brightIvoryInterface => 'ብሩህ የዝሆን ጥርስ መልክ';

  @override
  String get calculatingDistance => 'ርቀት እየተሰላ ነው...';

  @override
  String get calibrateYourDirection => 'አቅጣጫዎን ያስተካክሉ';

  @override
  String get cancel => 'ይቅር';

  @override
  String get change => 'ቀይር';

  @override
  String get changeTasbihMode => 'የተስቢህ ሁነታ ይቀየር?';

  @override
  String get chooseDhikr => 'ዚክር ይምረጡ';

  @override
  String get chooseDisplayLanguage => 'የማሳያ ቋንቋ ይምረጡ';

  @override
  String get chooseTheme => 'ገጽታ ይምረጡ';

  @override
  String get chooseYourPreferredLanguage => 'የሚመርጡትን ቋንቋ ይምረጡ';

  @override
  String get clickOrSwipeToCount => 'ለመቁጠር ይንኩ ወይም ያንሸራትቱ';

  @override
  String get close => 'ዝጋ';

  @override
  String get closeCustomGoal => 'ብጁ ግብን ዝጋ';

  @override
  String get completeAtLeast33Dhikr => 'ቢያንስ 33 ዚክር ያጠናቅቁ';

  @override
  String get connectYourHeartWithTheHolyQuran => 'ልብዎን ከቅዱስ ቁርኣን ጋር ያገናኙ።';

  @override
  String get continueReading => 'ንባብን ይቀጥሉ';

  @override
  String get countsPerRound => 'በአንድ ዙር ቆጠራ';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'ስብስብዎን በጥበብ በተሠሩ መንፈሳዊ ዕንቁዎች ያሳምሩ።';

  @override
  String get current => 'አሁን ያለው';

  @override
  String get current2 => 'አሁን ያለው';

  @override
  String get currentLocationToMecca => 'ከአሁኑ አካባቢ ወደ መካ';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'አሁን ያለው ዕድገት ለአዲሱ ሁነታ ዜሮ ይሆናል።';

  @override
  String get currentStreak => 'አሁን ያለው ተከታታይ';

  @override
  String get custom => 'ብጁ';

  @override
  String get customDhikr => 'ብጁ ዚክር';

  @override
  String get customGoal => 'ብጁ ግብ';

  @override
  String get customPrayerSounds => 'ብጁ የሶላት ድምፆች';

  @override
  String get dailyGoal => 'ዕለታዊ ግብ';

  @override
  String get dailyQuests => 'ዕለታዊ ተግባራት';

  @override
  String get dailyQuranReminder => 'ዕለታዊ የቁርኣን ማስታወሻ';

  @override
  String get dailyReminders => 'ዕለታዊ ማስታወሻዎች';

  @override
  String get dailyTasbih => 'ዕለታዊ ተስቢህ';

  @override
  String get dark => 'ጨለማ';

  @override
  String get dawn => 'ንጋት';

  @override
  String get debug => 'ማረሚያ';

  @override
  String get dhikr => 'ዚክር';

  @override
  String get dhikrActivity => 'የዚክር እንቅስቃሴ';

  @override
  String get dhuAlHijjah => 'ዙል-ሒጃ';

  @override
  String get dhuAlQadah => 'ዙል-ቂዕዳ';

  @override
  String get dhuhr => 'ዙህር';

  @override
  String get direction => 'አቅጣጫ';

  @override
  String get disableBatteryOptimization => 'የባትሪ ማሻሻያን ያጥፉ';

  @override
  String get disableOptimization => 'ማሻሻያን አጥፋ';

  @override
  String get distance => 'ርቀት';

  @override
  String get e => 'ምሥ';

  @override
  String get eGHasbunallah => 'ለምሳሌ ሐስቡናላህ';

  @override
  String get east => 'ምሥራቅ';

  @override
  String get enableAutoStart => 'ራስ-ሰር ጅምርን አንቃ';

  @override
  String get enableNotifications => 'ማሳወቂያዎችን አንቃ';

  @override
  String get notificationsEnabled => 'ማሳወቂያዎች በርተዋል';

  @override
  String get enableReminders => 'ማስታወሻዎችን አንቃ';

  @override
  String get english => 'እንግሊዝኛ';

  @override
  String get enterYourName => 'ስምዎን ያስገቡ';

  @override
  String get equipped => 'በጥቅም ላይ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'ለተሻለ የቁርኣን ተሞክሮ የሚያስፈልግዎ ሁሉ።';

  @override
  String get fajr => 'ፈጅር';

  @override
  String get feedback => 'አስተያየት';

  @override
  String get first => 'መጀመሪያ';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ለተሻለ ትክክለኛነት ስልክዎን አግድም ይያዙት፤ ከመግነጢሳዊ ነገሮችም ያርቁት።';

  @override
  String get free => 'ነጻ';

  @override
  String get fullBundle => 'ሙሉ ጥቅል';

  @override
  String get getAnAdFreeExperienceForever => 'ለዘላለም ከማስታወቂያ ነጻ ተሞክሮ ያግኙ';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'እንዲያነቡ ማስታወሻ ያግኙ፤ ቀጣይነትም ይኑርዎት።';

  @override
  String get getStarted => 'ይጀምሩ';

  @override
  String get gloryAndPraiseBeToAllah => 'አላህ የጠራ ነው፤ ምስጋናም ለእርሱ ይሁን';

  @override
  String get gloryBeToAllah => 'አላህ ከሁሉ የጠራ ነው';

  @override
  String get gloryBeToAllahTheMagnificent => 'ታላቁ አላህ ከሁሉ የጠራ ነው';

  @override
  String get goToHome => 'ወደ መነሻ ይሂዱ';

  @override
  String get goldenEngraved => 'በወርቅ የተቀረጸ';

  @override
  String get greenJade => 'አረንጓዴ ጃድ';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ሃኖይ፣ ቬትናም';

  @override
  String get haptic => 'ንዝረት';

  @override
  String get hasanatHub => 'የሐሰናት ማዕከል';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ሐስቢየላሁ ላ ኢላሀ ኢላ ሁወ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'መነሻ';

  @override
  String get howYourDataIsHandled => 'ውሂብዎ እንዴት እንደሚያዝ';

  @override
  String get iSeekForgivenessFromAllah => 'ከአላህ ምሕረትን እለምናለሁ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed => 'ከተረገመው ሰይጣን በአላህ እጠበቃለሁ';

  @override
  String get immediateAlerts => 'ፈጣን ማንቂያዎች';

  @override
  String get inTheNameOfAllah => 'በአላህ ስም';

  @override
  String get indeedWeBelongToAllahAndToHim => 'እኛ የአላህ ነን፤ ወደ እርሱም እንመለሳለን';

  @override
  String get innaLillahiWaInnaIlayhiRajiun => 'ኢና ሊላሂ ወኢና ኢለይሂ ራጅዑን';

  @override
  String get isha => 'ኢሻ';

  @override
  String get jumadaAlAwwal => 'ጁማዳ አል-አወል';

  @override
  String get jumadaAlThani => 'ጁማዳ አል-ሳኒ';

  @override
  String get juz => 'ጁዝ';

  @override
  String get juz2 => 'ጁዝ';

  @override
  String get keepAdhanAlarmsReliable => 'የአዛን ማንቂያዎች አስተማማኝ ይሁኑ';

  @override
  String get keepItUpYouReDoingGreat => 'ቀጥሉበት! በጣም ጥሩ እየሠሩ ነው።';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'መተግበሪያው ሲዘጋም እንኳ አዛን አስተማማኝ ሆኖ ይቀጥል።';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'ላ ሐውለ ወላ ቁወተ ኢላ ቢላህ';

  @override
  String get laIlahaIllallah => 'ላ ኢላሀ ኢለላህ';

  @override
  String get language => 'ቋንቋ';

  @override
  String get lapisLazuli => 'ላፒስ ላዙሊ';

  @override
  String get last7Days => 'ያለፉት 7 ቀናት';

  @override
  String get later => 'በኋላ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe => 'ከቁርኣን ጋር ውብ ጉዞዎን እንጀምር።';

  @override
  String get letSPersonalizeYourExperience => 'ተሞክሮዎን\nለእርስዎ እናብጅ';

  @override
  String get light => 'ብሩህ';

  @override
  String get lightMode => 'ብሩህ ሁነታ';

  @override
  String get listenToOrReadAnyAyahToday => 'ዛሬ ማንኛውንም አያ ያዳምጡ ወይም ያንብቡ';

  @override
  String get locating => 'አካባቢ እየተፈለገ ነው...';

  @override
  String get location => 'አካባቢ';

  @override
  String get locationPermissionsAreDenied => 'የአካባቢ ፈቃዶች ተከልክለዋል';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'የአካባቢ ፈቃዶች በቋሚነት ተከልክለዋል።';

  @override
  String get locationServicesAreDisabled => 'የአካባቢ አገልግሎቶች ጠፍተዋል።';

  @override
  String get longestStreak => 'ረጅሙ ተከታታይ';

  @override
  String get maghrib => 'መግሪብ';

  @override
  String get maybeLater => 'ምናልባት በኋላ';

  @override
  String get meccaSaudiArabia => 'መካ፣ ሳውዲ ዓረቢያ';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'ጌታዬ ሆይ፣ ማርልኝ እዘንልኝም';

  @override
  String get myLordIAmInNeedOfWhatever => 'ጌታዬ ሆይ፣ ከምታወርድልኝ በጎ ነገር ሁሉ ችግረኛ ነኝ';

  @override
  String get myLordIncreaseMeInKnowledge => 'ጌታዬ ሆይ፣ ዕውቀቴን ጨምርልኝ';

  @override
  String get myLordMakeItEasyAndDoNot => 'ጌታዬ ሆይ፣ አቅልልልኝ፤ አታክብድብኝም';

  @override
  String get n => 'ሰ';

  @override
  String get nameOptional => 'ስም (አማራጭ)';

  @override
  String get next => 'ቀጣይ';

  @override
  String get nextDhikr => 'ቀጣይ ዚክር';

  @override
  String get nextPrayer => 'ቀጣይ ሶላት';

  @override
  String get night => 'ሌሊት';

  @override
  String get nightEmeraldInterface => 'የሌሊት ኤመራልድ መልክ';

  @override
  String get noBookmarksYet => 'እስካሁን ዕልባት የለም';

  @override
  String get noon => 'ቀትር';

  @override
  String get north => 'ሰሜን';

  @override
  String get northeast => 'ሰሜን ምሥራቅ';

  @override
  String get northwest => 'ሰሜን ምዕራብ';

  @override
  String get notificationsAlarm => 'ማሳወቂያዎችና ማንቂያ';

  @override
  String get notificationsForPrayerTimes => 'ለሶላት ጊዜያት ማሳወቂያዎች';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'አላህ ሆይ፣ በሙሐመድ ላይ ሰላትን አውርድ';

  @override
  String get oEverLivingOSustainer => 'ሕያው ሆይ፣ ሁሉን አስተዳዳሪ ሆይ';

  @override
  String get openAutoStart => 'ራስ-ሰር ጅምርን ክፈት';

  @override
  String get optimizeAdhanPerformance => 'የአዛን አፈጻጸምን ያሻሽሉ';

  @override
  String get ourLordGrantUsGoodInThisWorld => 'ጌታችን ሆይ፣ በዚህ ዓለም መልካምን ስጠን';

  @override
  String get page => 'ገጽ';

  @override
  String get pearl => 'ዕንቁ';

  @override
  String get personalizeYourAdhanNotifications => 'የአዛን ማሳወቂያዎችዎን ያብጁ';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'ምስጋና ለዓለማት ጌታ ለአላህ ይሁን';

  @override
  String get prayerAlarms => 'የሶላት ማንቂያዎች';

  @override
  String get prayerSchedule => 'የሶላት መርሃ ግብር';

  @override
  String get prayerTimeNotifications => 'የሶላት ጊዜ ማሳወቂያዎች';

  @override
  String get prayerTimesAreLoading => 'የሶላት ጊዜያት እየተጫኑ ናቸው';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'የሶላት ጊዜያት፣ ቂብላ፣ የቁርኣን ንባብና ተስቢህ በአንድ ዕለታዊ አጋር።';

  @override
  String get prayerQuranQibla => 'ሶላት • ቁርኣን • ቂብላ';

  @override
  String get premiumThemes => 'ፕሪሚየም ገጽታዎች';

  @override
  String get preparingYourSpiritualJourney => 'መንፈሳዊ ጉዞዎ እየተዘጋጀ ነው...';

  @override
  String get previousDhikr => 'ቀዳሚ ዚክር';

  @override
  String get privacyChoices => 'የግላዊነት ምርጫዎች';

  @override
  String get privacyPolicy => 'የግላዊነት ፖሊሲ';

  @override
  String get qibla => 'ቂብላ';

  @override
  String get qiblaFinder => 'የቂብላ መፈለጊያ';

  @override
  String get qiblaMap => 'የቂብላ ካርታ';

  @override
  String get quran => 'ቁርኣን';

  @override
  String get quranPlayback => 'የቁርኣን ማጫወቻ';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro የሶላት ጊዜያትን፣ ቂብላን፣ የቁርኣን ንባብንና ተስቢህን በአንድ ቀላል ዕለታዊ አጋር ያሰባስባል።';

  @override
  String get quranProPreferences => 'የQuran Pro ምርጫዎች';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro የመግቢያና የዕድገት ምርጫዎችን በዚህ መሣሪያ ላይ ያስቀምጣል። ትንታኔ የመረጋጋትና የጥራት መሻሻል ላይ ሊውል ይችላል።';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro የተስቢህ ዕድገትዎን በዚህ መሣሪያ ላይ ያስቀምጣል። ትንታኔ የመተግበሪያውን መረጋጋትና የምርት ጥራት ለማሻሻል ሊውል ይችላል።';

  @override
  String get quranRecitation => 'የቁርኣን ቅራአት';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ረበና አቲና ፊድ-ዱንያ ሐሰና';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ረቢ ኢኒ ሊማ አንዘልተ ኢለየ ሚን ኸይሪን ፈቂር';

  @override
  String get rabbiYassirWaLaTuassir => 'ረቢ የሲር ወላ ቱዐሲር';

  @override
  String get rabbiZidniIlma => 'ረቢ ዚድኒ ዒልማ';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ረቢግፊር ወርሐም ወአንተ ኸይሩር ራሒሚን';

  @override
  String get rabiAlAwwal => 'ረቢዕ አል-አወል';

  @override
  String get rabiAlThani => 'ረቢዕ አል-ሳኒ';

  @override
  String get rateApp => 'መተግበሪያውን ደረጃ ይስጡ';

  @override
  String get rateQuranPro => 'Quran Pro ን ደረጃ ይስጡ';

  @override
  String get readListen => 'ያንብቡና ያዳምጡ';

  @override
  String get readTheQuranWithBeautifulRecitations => 'ቁርኣንን በውብ ቅራአት ያንብቡ።';

  @override
  String get recent => 'የቅርብ ጊዜ';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'ለXiaomi፣ Oppo፣ Vivo እና Huawei ይመከራል';

  @override
  String get redCarnelian => 'ቀይ ካርኒሊያን';

  @override
  String get remindMeAt => 'አስታውሰኝ በ';

  @override
  String get removeAds => 'ማስታወቂያዎችን አስወግድ';

  @override
  String get requestingLocationPermission => 'የአካባቢ ፈቃድ እየተጠየቀ ነው...';

  @override
  String get reset => 'ዳግም አስጀምር';

  @override
  String get retry => 'እንደገና ሞክር';

  @override
  String get returnToCompass => 'ወደ ኮምፓስ ተመለስ';

  @override
  String get s => 'ደ';

  @override
  String get save => 'አስቀምጥ';

  @override
  String get saveGoal => 'ግብን አስቀምጥ';

  @override
  String get searchSurahNumberArabic => 'ሱራ፣ ቁጥር፣ ዐረብኛ ይፈልጉ...';

  @override
  String get searchSurah => 'ሱራ ይፈልጉ...';

  @override
  String get selectLanguage => 'ቋንቋ ይምረጡ';

  @override
  String get selectTheThemeYouLike => 'የሚወዱትን ገጽታ ይምረጡ';

  @override
  String get selectYourBead => 'ዶቃዎን ይምረጡ';

  @override
  String get shop => 'መደብር';

  @override
  String get shopCustomization => 'መደብርና ማበጃጀት';

  @override
  String get sound => 'ድምፅ';

  @override
  String get south => 'ደቡብ';

  @override
  String get southeast => 'ደቡብ ምሥራቅ';

  @override
  String get southwest => 'ደቡብ ምዕራብ';

  @override
  String get specialOccasionsAndMore => 'ልዩ አጋጣሚዎችና ሌሎችም';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'የመደብር ደረጃ አሰጣጥ የምርቱ ዝርዝር ገጽ ሲዘጋጅ ይገናኛል።';

  @override
  String get subhanallahiWaBihamdihi => 'ሱብሓነላሂ ወቢሐምዲሂ';

  @override
  String get subhanallahilAzim => 'ሱብሓነላሂል ዐዚም';

  @override
  String get sunset => 'ምሽት';

  @override
  String get supportQuranProOnTheStore => 'Quran Pro ን በመደብር ይደግፉ';

  @override
  String get surah => 'ሱራ';

  @override
  String get tasbih => 'ተስቢህ';

  @override
  String get tasbihSettings => 'የተስቢህ ቅንብሮች';

  @override
  String get tellUsWhatToImprove => 'ምን እንደሚሻሻል ይንገሩን';

  @override
  String get termsOfUse => 'የአጠቃቀም ውሎች';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro ን ስለተጠቀሙ እናመሰግናለን። የመደብር ደረጃ አሰጣጥ የምርቱ ዝርዝር ገጽ ሲዘጋጅ ይገናኛል።';

  @override
  String get thereIsNoDeityExceptAllah => 'ከአላህ በቀር አምላክ የለም';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough => 'ከአላህ በቀር ኃይልም ችሎታም የለም';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ይህ ማስታወሻዎችን ለማበጀትና ዕድገትዎን ለመከታተል ይረዳናል።';

  @override
  String get tigerSEye => 'የነብር ዓይን';

  @override
  String get today => 'ዛሬ';

  @override
  String get total => 'ጠቅላላ';

  @override
  String get totalHasanat => 'ጠቅላላ ሐሰናት';

  @override
  String get trackProgress => 'ዕድገትን ይከታተሉ';

  @override
  String get trackYourReadingAndAchievements => 'ንባብዎንና ስኬቶችዎን ይከታተሉ።';

  @override
  String get tryAgain => 'እንደገና ይሞክሩ';

  @override
  String get undo => 'ቀልብስ';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'ሁሉንም የመተግበሪያ ገጽታዎችና ማበጃጀቶች ይክፈቱ';

  @override
  String get usageGuidelines => 'የአጠቃቀም መመሪያዎች';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro ን ለግል ዒባዳ፣ ለትምህርትና ለዕለታዊ ኢስላማዊ ተግባራት በአክብሮት ይጠቀሙ።';

  @override
  String get viewAll => 'ሁሉንም ይመልከቱ';

  @override
  String get w => 'ምዕ';

  @override
  String get welcome => 'እንኳን በደህና መጡ';

  @override
  String get west => 'ምዕራብ';

  @override
  String get yaHayyuYaQayyum => 'ያ ሐዩ ያ ቀዩም';

  @override
  String get youReAllSet => 'ሁሉም ተዘጋጅቷል!';

  @override
  String get yourProgress => 'የእርስዎ ዕድገት';

  @override
  String get continueLabel => 'ቀጥል';

  @override
  String get amethyst => 'አሜቲስት';

  @override
  String get indonesian => 'ኢንዶኔዥያኛ';

  @override
  String get turkish => 'ቱርክኛ';

  @override
  String get vietnamese => 'ቬትናምኛ';

  @override
  String get turquoise => 'ቱርኳዝ';

  @override
  String get wood => 'እንጨት';

  @override
  String get left => 'ቀርቷል';

  @override
  String get stayInspiredOnYourHomeScreen => 'በመነሻ ገጽዎ ላይ መነሳሳትዎን ይቀጥሉ።';

  @override
  String get settings => 'ቅንብሮች';

  @override
  String get rounds => 'ዙሮች';

  @override
  String get prayerRemindersFullScreenAlarm => 'የሶላት ማስታወሻዎች እና የሙሉ ማያ ማንቂያ';

  @override
  String get holyMessage => 'ዕለታዊ ማስታወሻ';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'ሁሉም የመተግበሪያ ቅንብሮች በአንድ ቦታ';

  @override
  String get aboutQuranProDescription =>
      'የሶላት ሰዓት፣ ቂብላ፣ ቁርአን ንባብ እና ተስቢህ በአንድ ዕለታዊ ጓደኛ።';

  @override
  String get feedbackDescription =>
      'አስተያየትዎን ወደ support@quranpro.app ይላኩ። ጥቆማዎችዎ ሶላትን፣ ቁርአንን፣ ቂብላንና ተስቢህን ለማሻሻል ይረዳሉ።';

  @override
  String get stopAudio => 'ድምጽ አቁም';

  @override
  String get previousAyah => 'ቀዳሚ አያ';

  @override
  String get nextAyah => 'ቀጣይ አያ';

  @override
  String get reminderRing => 'ድምጽ በርቷል';

  @override
  String get reminderVibrate => 'ንዝረት ብቻ';

  @override
  String get reminderSilent => 'ጠፍቷል';

  @override
  String get darkMode => 'ጨለማ ሁነታ';

  @override
  String get unlimited => 'ያልተገደበ';

  @override
  String get skip => 'ዝለል';

  @override
  String get productUnavailableFriendly =>
      'ይህ ንጥል አሁን አይገኝም። እባክዎ ቆይተው ደግመው ይሞክሩ።';

  @override
  String get restorePurchases => 'ግዢዎችን መልስ';

  @override
  String get calibratingCompass => 'በማስተካከል ላይ… ስልክዎን በ8 ቅርጽ ያንቀሳቅሱ';

  @override
  String get estimatedLocation => 'የተገመተ አካባቢ';

  @override
  String get exploreMore => 'ያስሱ';

  @override
  String get dailyToolkit => 'የዕለት ተዕለት እስላማዊ መሳሪያዎች';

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
  String get namesOfAllah => '99 የአላህ ስሞች';

  @override
  String get asmaUlHusna => 'አስማኡል ሁስና';

  @override
  String get searchNames => 'ስሞችን ወይም ትርጉሞችን ይፈልጉ';

  @override
  String get noNamesFound => 'ምንም ስም አልተገኘም';

  @override
  String get islamicCalendar => 'የኢስላም ዘመን አቆጣጠር';

  @override
  String get hijriCalendarSubtitle => 'የሒጅራ ቀናት እና የኢስላም በዓላት';

  @override
  String get upcomingIslamicEvents => 'መጪ ክስተቶች';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በ$count ቀናት ውስጥ',
      one: 'ነገ',
      zero: 'ዛሬ',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'የኢስላም አዲስ ዓመት';

  @override
  String get eventAshura => 'የአሹራ ቀን';

  @override
  String get eventMawlid => 'መውሊድ አን-ነቢ';

  @override
  String get eventIsraMiraj => 'ኢስራእ እና ሚዕራጅ';

  @override
  String get eventMidShaban => 'የሸዕባን አጋማሽ';

  @override
  String get eventRamadanStart => 'የረመዳን መጀመሪያ';

  @override
  String get eventLaylatAlQadr => 'ለይለቱል ቀድር';

  @override
  String get eventEidAlFitr => 'ዒድ አል-ፊጥር';

  @override
  String get eventArafah => 'የዐረፋ ቀን';

  @override
  String get eventEidAlAdha => 'ዒድ አል-አድሐ';

  @override
  String get hijriDateNote =>
      'የሒጅራ ቀናት የሚሰሉት (ኡም አል-ቁራ) ሲሆን በአካባቢዎ ከሚታየው ጨረቃ ጋር በአንድ ቀን ሊለያዩ ይችላሉ።';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'ከእናንተ መካከል ምርጦቹ መልካም ስነምግባርና ባህሪ ያላቸው ናቸው። (ሶሒሕ ቡኻሪ)';

  @override
  String get holyMessageText2 =>
      'አላህ ወደ መልክዎቻችሁና ሀብቶቻችሁ አይመለከትም፣ ነገር ግን ወደ ልቦቻችሁና ሥራዎቻችሁ ይመለከታል። (ሙስሊም)';

  @override
  String get holyMessageText3 =>
      'ወደ አላህ በጣም የተወደዱ ሥራዎች ትንሽ ቢሆኑም እንኳ በጣም ቀጣይነት ያላቸው ናቸው። (ቡኻሪ)';

  @override
  String get holyMessageText4 =>
      'ርኅራኄ የእምነት ምልክት ነው፣ ርኅሩኅ ያልሆነ ሰው እምነት የለውም። (ሙስሊም)';

  @override
  String get holyMessageText5 => 'መልካም ቃል ተናገሩ ወይም ዝም በሉ። (ቡኻሪ)';

  @override
  String get aboutTagline => 'ለሶላት፣ ለቁርአን እና አላህን ለማስታወስ ዕለታዊ ጓደኛዎ።';

  @override
  String get aboutFeaturesTitle => 'ውስጥ ያለው';

  @override
  String get aboutFeaturePrayerTitle => 'የሶላት ሰዓት እና አዛን';

  @override
  String get aboutFeaturePrayerBody =>
      'ለአካባቢዎ ትክክለኛ ሰዓት፣ ከሙሉ ማያ አዛን ማንቂያዎች ጋር።';

  @override
  String get aboutFeatureQiblaTitle => 'የቂብላ አቅጣጫ';

  @override
  String get aboutFeatureQiblaBody => 'የትም ቢሆኑ ወደ ካዕባ የሚያመለክት ኮምፓስ።';

  @override
  String get aboutFeatureQuranTitle => 'ቁርአን ያንብቡ';

  @override
  String get aboutFeatureQuranBody => 'ሁሉም 114 ሱራዎች፣ ያቆሙበት ለመቀጠል ዕልባቶች ያሉት።';

  @override
  String get aboutFeatureTasbihTitle => 'ዲጂታል ተስቢህ';

  @override
  String get aboutFeatureTasbihBody => 'ዚክርዎን በአንድ መታ ይቁጠሩ።';

  @override
  String get aboutFeatureNamesTitle => '99 ስሞች እና የኢስላም ዘመን አቆጣጠር';

  @override
  String get aboutFeatureNamesBody => 'አስማኡል ሁስና፣ የሒጅራ ቀናት እና የኢስላም በዓላት።';

  @override
  String get aboutFeatureReminderTitle => 'ዕለታዊ ማስታወሻዎች እና ተከታታይነት';

  @override
  String get aboutFeatureReminderBody =>
      'በየቀኑ ሐዲስ እና ወጥነት እንዲኖርዎ የሚረዳ ተከታታይነት።';

  @override
  String get prayerTracker => 'የሶላት መከታተያ';

  @override
  String get prayerTrackerSubtitle => 'ሶላት ከሰገዱ በኋላ ምልክት ያድርጉ';

  @override
  String prayedToday(int count) {
    return 'ዛሬ $count/5 ተሰግዷል';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer እንደተሰገደ ምልክት አድርግ';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer ገና አልጀመረም';
  }

  @override
  String get tapTimelineToMark => 'ለማመልከት የሶላት ሰዓት ይንኩ';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer እንደተሰገደ ምልክት ተደርጓል (+10 ሐሰና)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'የ$count ቀን ተከታታይነት',
      one: 'የ1 ቀን ተከታታይነት',
      zero: 'ተከታታይነት የለም',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'ማጠናቀቅ';

  @override
  String get totalPrayersLogged => 'የተመዘገቡ ሶላቶች';

  @override
  String get todayPrayers => 'ዛሬ';

  @override
  String get fullDayStreakHint =>
      'ተከታታይነት አምስቱም ሶላቶች ምልክት የተደረገባቸውን ቀናት ይቆጥራል።';

  @override
  String get paywallTitle => 'Quran Pro ፕሪሚየም';

  @override
  String get paywallSubtitle => 'ያለ ማስታወቂያ ጣልቃ ገብነት በአምልኮዎ ላይ ሙሉ በሙሉ ያተኩሩ።';

  @override
  String get paywallChoosePlan => 'ዕቅድዎን ይምረጡ';

  @override
  String paywallContinue(String price) {
    return 'ቀጥል · $price';
  }

  @override
  String get paywallOneTimeNote => 'የአንድ ጊዜ ክፍያ። ምዝገባ አይደለም።';

  @override
  String get paywallBenefitNoAds => 'በየትኛውም ማያ ላይ ማስታወቂያ የለም';

  @override
  String get paywallBenefitFocus => 'ያለ መስተጓጎል ቁርአን ያንብቡ እና ይስግዱ';

  @override
  String get paywallBenefitLifetime => 'አንዴ ይክፈሉ፣ ለዘላለም ያቆዩት';

  @override
  String get paywallBenefitSupport => 'የQuran Pro የወደፊት ዝማኔዎችን ይደግፉ';

  @override
  String get paywallLifetime => 'ዕድሜ ልክ';

  @override
  String get periodModeTitle => 'የወር አበባ ሁነታ';

  @override
  String get periodModeOff => 'በማይሰግዱባቸው ቀናት ክትትልን ያቁሙ። ተከታታይነትዎ ይጠበቃል።';

  @override
  String periodModeOn(String date) {
    return 'ከ$date ጀምሮ በርቷል። እነዚህ ቀናት ተከታታይነትዎን አያቋርጡም።';
  }

  @override
  String get periodExcusedDay => 'ምክንያታዊ ቀን';

  @override
  String get periodLongPressHint => 'ቀንን እንደ ምክንያታዊ ቀን ምልክት ለማድረግ ረጅም ጊዜ ይጫኑት።';

  @override
  String get fridayReminderTitle => 'ጁሙዓ ሙባረክ';

  @override
  String get fridayReminderBody => 'አርብ ነው፡ ለጁሙዓ ይዘጋጁ እና ሱራ አል-ካህፍን ያንብቡ።';

  @override
  String get fridayReminderSetting => 'የአርብ ማስታወሻ';

  @override
  String get fridayReminderSettingSubtitle => 'ጁሙዓ እና ሱራ አል-ካህፍ፣ አርብ 10:00';

  @override
  String get azkarMorning => 'የጠዋት አዝካር';

  @override
  String get azkarEvening => 'የማታ አዝካር';

  @override
  String get azkarMorningReminderBody => 'ቀንዎን በጠዋት ዚክር ይጀምሩ።';

  @override
  String get azkarEveningReminderBody => 'የማታ ዚክር ጊዜ ነው።';

  @override
  String get azkarReminderSetting => 'የአዝካር ማስታወሻዎች';

  @override
  String get azkarReminderSettingSubtitle => 'ጠዋት 7:00 እና ማታ 17:00';

  @override
  String get islamicRemindersChannel => 'የኢስላም ማስታወሻዎች';

  @override
  String get addHomeWidget => 'የመነሻ ማያ ዊጅት ጨምር';

  @override
  String get addHomeWidgetSubtitle => 'ቀጣዩ ሶላት እና ቆጠራ በጨረፍታ';

  @override
  String get addHomeWidgetUnsupported =>
      'የእርስዎ ላውንቸር ከመተግበሪያው ዊጅት መጨመር አይችልም። የመነሻ ማያውን ረጅም ጊዜ ይጫኑ፣ ዊጅቶችን ይክፈቱ እና Quran Pro ይምረጡ።';

  @override
  String get countdownNotification => 'በማሳወቂያዎች ውስጥ ቆጠራ';

  @override
  String get countdownNotificationSubtitle =>
      'ቀጣዩን ሶላት እና የቀረውን ጊዜ በማሳወቂያ አሞሌ ውስጥ ያቆዩ';

  @override
  String get azkarTitle => 'ዱዓዎች እና አዝካር';

  @override
  String get azkarSubtitle => 'ዕለታዊ ዚክር ከሒስን አል-ሙስሊም';

  @override
  String azkarCount(int count) {
    return '$count አዝካር';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× ድገም';
  }

  @override
  String get azkarTapToCount => 'ለመቁጠር ካርዱን መታ ያድርጉ';

  @override
  String get azkarDone => 'ተጠናቋል';

  @override
  String get azkarAllDone => 'ሁሉም ተጠናቋል። አላህ ከእርስዎ ይቀበል።';

  @override
  String get azkarReset => 'እንደገና ጀምር';

  @override
  String azkarSource(String source) {
    return 'ምንጭ: $source';
  }

  @override
  String get azkarCatMorning => 'ጠዋት';

  @override
  String get azkarCatEvening => 'ማታ';

  @override
  String get azkarCatAfterPrayer => 'ከሶላት በኋላ';

  @override
  String get azkarCatSleep => 'ከመተኛት በፊት';

  @override
  String get azkarCatWaking => 'ሲነቁ';

  @override
  String get azkarCatAdhan => 'አዛን';

  @override
  String get azkarCatWudu => 'ውዱእ';

  @override
  String get azkarCatMosque => 'መስጂድ';

  @override
  String get azkarCatHome => 'ከቤት ሲወጡና ሲገቡ';

  @override
  String get azkarCatFood => 'ሲመገቡ';

  @override
  String get azkarCatTravel => 'ጉዞ';

  @override
  String get azkarCatDistress => 'ጭንቀት እና ሐዘን';

  @override
  String get azkarCatForgiveness => 'ምሕረት መጠየቅ';

  @override
  String get azkarCatPraise => 'አላህን ማወደስ';

  @override
  String get widgetPromptTitle => 'የሶላት ሰዓት በመነሻ ማያዎ ላይ';

  @override
  String get widgetPromptBody => 'መተግበሪያውን ሳይከፍቱ ቀጣዩን ሶላት እና ቀጥታ ቆጠራ ይመልከቱ።';

  @override
  String get widgetPromptAdd => 'ዊጅት ጨምር';

  @override
  String get widgetPromptLater => 'ቆይቶ';

  @override
  String get khatmTitle => 'የኸትም እቅድ አውጪ';

  @override
  String get khatmSubtitle => 'ሙሉውን ቁርአን በጊዜ ሰሌዳ ጨርሱ';

  @override
  String get khatmChoosePlan => 'ቁርአንን በዚህ ጊዜ ጨርስ';

  @override
  String khatmDays(int days) {
    return '$days ቀናት';
  }

  @override
  String get khatmStart => 'ዕቅድ ጀምር';

  @override
  String get khatmToday => 'የዛሬ ንባብ';

  @override
  String khatmPages(int from, int to) {
    return 'ገጾች $from – $to';
  }

  @override
  String get khatmMarkDone => 'የዛሬን ክፍል አንብቤያለሁ';

  @override
  String get khatmTodayDone => 'የዛሬ ክፍል ተጠናቋል';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ገጾች';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days ቀናት ቀሩ';
  }

  @override
  String get khatmCurrentPage => 'የተነበቡ ገጾች';

  @override
  String get khatmFinished => 'ቁርአንን ጨርሰዋል! አላህ ይቀበል።';

  @override
  String get khatmStartAgain => 'አዲስ ኸትም ጀምር';

  @override
  String khatmCompleted(int count) {
    return 'የተጠናቀቁ ኸትሞች: $count';
  }

  @override
  String get khatmChangePlan => 'ዕቅድ ቀይር';

  @override
  String get qadaTitle => 'የቀዷ ሶላቶች';

  @override
  String get qadaSubtitle => 'ለመካስ የናፈቁ ሶላቶችን ይከታተሉ';

  @override
  String qadaOwedTotal(int count) {
    return '$count ሶላቶች ለመካስ';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count ተክሰዋል';
  }

  @override
  String get qadaMakeUp => 'አንዱን ከስ';

  @override
  String get qadaEstimate => 'የናፈቁ ቀናትን ጨምር';

  @override
  String get qadaEstimateHint => 'በቀን ከእያንዳንዱ ሶላት አንድ ይጨምራል';

  @override
  String get qadaDaysField => 'ቀናት';

  @override
  String get qadaAdd => 'ጨምር';

  @override
  String khatmPerDay(int pages) {
    return 'በቀን በግምት $pages ገጾች';
  }

  @override
  String get zakatTitle => 'የዘካ ማስሊያ';

  @override
  String get zakatSubtitle => 'ከኒሳብ በላይ ካለው ቁጠባ 2.5%';

  @override
  String get zakatAssets => 'የእርስዎ ሀብት';

  @override
  String get zakatCash => 'ጥሬ ገንዘብ እና የባንክ ቀሪ ሂሳብ';

  @override
  String get zakatGoldGrams => 'ወርቅ (ግራም)';

  @override
  String get zakatSilverGrams => 'ብር (ግራም)';

  @override
  String get zakatInvestments => 'ኢንቨስትመንቶች እና የንግድ ዕቃዎች';

  @override
  String get zakatReceivables => 'የሚከፈልዎት ገንዘብ';

  @override
  String get zakatDebts => 'አሁን የሚከፈሉ ዕዳዎች';

  @override
  String get zakatPrices => 'የዛሬ ዋጋዎች (በግራም)';

  @override
  String get zakatGoldPrice => 'የወርቅ ዋጋ';

  @override
  String get zakatSilverPrice => 'የብር ዋጋ';

  @override
  String get zakatNisabBasis => 'ኒሳብ የተመሠረተው በ';

  @override
  String get zakatGoldNisab => 'ወርቅ (85 ግ)';

  @override
  String get zakatSilverNisab => 'ብር (595 ግ)';

  @override
  String get zakatNetWealth => 'ዘካ የሚወጣበት ሀብት';

  @override
  String get zakatNisab => 'ኒሳብ';

  @override
  String get zakatDue => 'የሚከፈል ዘካ';

  @override
  String get zakatBelowNisab => 'ከኒሳብ በታች: ምንም ዘካ አይከፈልም።';

  @override
  String get zakatNeedPrice => 'ኒሳቡን ለማስላት የወርቅ ወይም የብር ዋጋ ያስገቡ።';

  @override
  String get zakatDisclaimer =>
      'ዘካ የሚከፈለው ሙሉ የጨረቃ ዓመት በተያዘ ሀብት ላይ ነው። ለልዩ ሁኔታዎች ዓሊምን ይጠይቁ።';

  @override
  String get ramadanTitle => 'ረመዳን';

  @override
  String get ramadanSubtitle => 'ሱሁር፣ ኢፍጣር እና ጾሞችዎ';

  @override
  String ramadanDaysUntil(int days) {
    return 'እስከ ረመዳን $days ቀናት';
  }

  @override
  String ramadanDayOf(int day) {
    return 'የረመዳን ቀን $day';
  }

  @override
  String get ramadanSuhoorEnds => 'ሱሁር ያበቃል';

  @override
  String get ramadanIftar => 'ኢፍጣር';

  @override
  String get ramadanUntilIftar => 'እስከ ኢፍጣር';

  @override
  String get ramadanUntilSuhoor => 'ሱሁር እስኪያበቃ';

  @override
  String get ramadanFastLog => 'ጾሞቼ';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total ቀናት ተጾመዋል';
  }

  @override
  String get ramadanFastHint => 'ቀንን እንደተጾመ ምልክት ለማድረግ መታ ያድርጉት።';

  @override
  String get ramadanSuhoorReminder => 'የሱሁር ማስታወሻ';

  @override
  String get ramadanSuhoorReminderSubtitle => 'ከፈጅር 45 ደቂቃ በፊት፣ በረመዳን ወቅት';

  @override
  String get ramadanSuhoorNotificationTitle => 'የሱሁር ጊዜ';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'ፈጅር $time ላይ ነው። ከዚያ በፊት ይብሉ ይጠጡ።';
  }

  @override
  String get ramadanNeedLocation => 'ለሱሁር እና ለኢፍጣር የሶላት ሰዓት ያስፈልጋል።';

  @override
  String get ramadanDuaIftar => 'የኢፍጣር ዱዓ';

  @override
  String get azkarCatIftar => 'ጾም መፍታት';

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
  String get verseOfTheDay => 'የቀኑ አያ';

  @override
  String get shortcutsNow => 'ለአሁን';

  @override
  String get shortcutKhatmToday => 'የዛሬ የቁርአን ንባብ';

  @override
  String get shortcutStartKhatm => 'ኸትም ያቅዱ';

  @override
  String get hifzTitle => 'ሸምድድ';

  @override
  String get hifzSubtitle => 'አያዎችን እስኪቀሩ ድረስ ይድገሙ';

  @override
  String hifzRange(int from, int to) {
    return 'አያዎች $from – $to';
  }

  @override
  String get hifzRepeatEach => 'እያንዳንዱን አያ ድገም';

  @override
  String get hifzRounds => 'ሙሉውን ክልል ድገም';

  @override
  String get hifzEndless => 'እስካቆም ድረስ';

  @override
  String get hifzHideText => 'የዐረብኛውን ጽሑፍ ደብቅ';

  @override
  String get hifzHideTextHint => 'ራስዎን ለመፈተሽ አያን መታ ያድርጉ';

  @override
  String get hifzStart => 'መሸምደድ ጀምር';

  @override
  String get hifzStop => 'አቁም';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'አያ $ayah · $rep/$reps · ዙር $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'የውዱእ እና ሶላት መመሪያ';

  @override
  String get guideSubtitle => 'ደረጃ በደረጃ';

  @override
  String get guideWudu => 'ውዱእ';

  @override
  String get guideSalah => 'ሶላት';

  @override
  String get guideNote =>
      'የተለመደውን የሱኒ አሠራር ይከተላል። አንዳንድ ዝርዝሮች በመዝሀቦች መካከል ይለያያሉ፤ የተማሩትን ይከተሉ።';

  @override
  String guideStep(int n) {
    return 'ደረጃ $n';
  }

  @override
  String get wudu1T => 'niyyah እና Bismillah';

  @override
  String get wudu1B => 'ውዱእ ለማድረግ በልብዎ niyyah ያድርጉ፣ ከዚያ Bismillah ይበሉ።';

  @override
  String get wudu2T => 'እጆችን ይታጠቡ';

  @override
  String get wudu2B => 'ሁለቱንም እጆች እስከ አንጓ ድረስ ሦስት ጊዜ ይታጠቡ፣ በጣቶች መካከልም።';

  @override
  String get wudu3T => 'አፍን ያጉመጥምጡ';

  @override
  String get wudu3B => 'ውሃ ወደ አፍ ወስደው አሽከርክረው ይትፉት፣ ሦስት ጊዜ።';

  @override
  String get wudu4T => 'አፍንጫን ያጠቡ';

  @override
  String get wudu4B => 'በቀኝ እጅ ውሃን ወደ አፍንጫ ስበው በግራ እጅ ይንፉት፣ ሦስት ጊዜ።';

  @override
  String get wudu5T => 'ፊትን ይታጠቡ';

  @override
  String get wudu5B => 'መላውን ፊት ከጸጉር መስመር እስከ አገጭ እና ከጆሮ እስከ ጆሮ ሦስት ጊዜ ይታጠቡ።';

  @override
  String get wudu6T => 'ክንዶችን ይታጠቡ';

  @override
  String get wudu6B =>
      'ቀኝ ክንድን ከጣት ጫፍ እስከ ክርን ድረስ ክርንን ጨምሮ ሦስት ጊዜ ይታጠቡ፣ ከዚያ ግራውን።';

  @override
  String get wudu7T => 'ራስን ያብሱ';

  @override
  String get wudu7B => 'በርጥብ እጆች ራስን ከፊት ወደ ኋላ እና ወደ ፊት አንድ ጊዜ ያብሱ።';

  @override
  String get wudu8T => 'ጆሮዎችን ያብሱ';

  @override
  String get wudu8B => 'የጆሮን ውስጥ በጠቋሚ ጣቶች እና ጀርባውን በአውራ ጣቶች አንድ ጊዜ ያብሱ።';

  @override
  String get wudu9T => 'እግሮችን ይታጠቡ';

  @override
  String get wudu9B =>
      'ቀኝ እግርን እስከ ቁርጭምጭሚት ድረስ ቁርጭምጭሚትን ጨምሮ ሦስት ጊዜ ይታጠቡ፣ በእግር ጣቶች መካከልም፣ ከዚያ ግራውን።';

  @override
  String get wudu10T => 'ከውዱእ በኋላ ዱዓ';

  @override
  String get wudu10B => 'ይመስክሩ እና አላህ እንዲያጸዳዎት ይጠይቁ።';

  @override
  String get salah1T => 'ወደ ቂብላ ይዙሩ';

  @override
  String get salah1B => 'ውዱእ ኖሮዎት ወደ ቂብላ ዞረው ይቁሙ እና ለሶላቱ በልብዎ niyyah ያድርጉ።';

  @override
  String get salah2T => 'የመክፈቻ takbir';

  @override
  String get salah2B => 'እጆችዎን ከፍ አድርገው ለመጀመር Allahu Akbar ይበሉ።';

  @override
  String get salah3T => 'መቆም እና ቂራአት';

  @override
  String get salah3B =>
      'ቀኝ እጅን በግራ ላይ ያድርጉ። ሱራ አል-ፋቲሐን ከዚያ ሌላ ሱራ ወይም ጥቂት አያዎችን ይቅሩ።';

  @override
  String get salah4T => 'ሩኩዕ (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar ይበሉ እና ጀርባዎ ቀጥ ብሎ እጆች በጉልበት ላይ ሆነው ጎንበስ ይበሉ።';

  @override
  String get salah5T => 'ከrukoo መነሳት';

  @override
  String get salah5B => 'የመጀመሪያውን ሐረግ እያሉ ይነሱ፣ ቀጥ ብለው ሲቆሙ ሁለተኛውን ይበሉ።';

  @override
  String get salah6T => 'ሱጁድ (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar ይበሉ እና በግንባር እና አፍንጫ፣ በሁለቱም መዳፎች፣ በሁለቱም ጉልበቶች እና በእግር ጣቶች ላይ ይስገዱ።';

  @override
  String get salah7T => 'በሁለቱ ሱጁዶች መካከል መቀመጥ';

  @override
  String get salah7B =>
      'Allahu Akbar ይበሉ፣ ለአፍታ ተቀምጠው በተመሳሳይ መንገድ ሁለተኛ sujood ያድርጉ። ይህ አንድ rak\'ah ይሞላል።';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'ከእያንዳንዱ ሁለተኛ rak\'ah በኋላ ተቀምጠው tashahhud ይቅሩ።';

  @override
  String get salah9T => 'በነብዩ ላይ ሶላዋት';

  @override
  String get salah9B => 'በመጨረሻው መቀመጥ ከtashahhud በኋላ በነብዩ ﷺ ላይ ሶላዋት ያውርዱ።';

  @override
  String get salah10T => 'የመዝጊያ salam';

  @override
  String get salah10B =>
      'ፊትዎን ወደ ቀኝ ከዚያ ወደ ግራ አዙረው በእያንዳንዱ ጊዜ As-salamu alaykum wa rahmatullah ይበሉ።';

  @override
  String get salahRakahs =>
      'የግዴታ rak\'ah: ፈጅር 2 · ዘህር 4 · ዐስር 4 · መግሪብ 3 · ዒሻእ 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ተጠናቀቀ';
  }

  @override
  String get prayerDoneAccept => 'አላህ ሶላትዎን ይቀበል';

  @override
  String prayerDoneToday(int count) {
    return 'ዛሬ፦ $count/5 ሶላቶች';
  }

  @override
  String get prayerDoneAllFive => 'ዛሬ አምስቱም ሶላቶች ተጠናቅቀዋል!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ሐሰናት';
  }

  @override
  String get prayerDoneContinue => 'ቀጥል';

  @override
  String get prayerDoneDouble => 'x2 · ማስታወቂያ ይመልከቱ';

  @override
  String get prayerDoneDoubled => 'ተደርቧል!';

  @override
  String get alarmStop => 'አቁም';

  @override
  String get alarmSwipeHint => 'ለማቆም ወደ ላይ ወይም ወደ ታች ይጥረጉ';

  @override
  String get alarmOpenApp => 'መተግበሪያውን ክፈት';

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
  String get splashAdsNotice => 'ይህ እርምጃ ማስታወቂያዎችን ሊይዝ ይችላል';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'ከ$fajr በኋላ እና ከ$asr በኋላ';
  }

  @override
  String get azkarDoneToday => 'ዛሬ ተጠናቅቋል';

  @override
  String get skinsTitle => 'ገጽታዎች';

  @override
  String get skinsSettingsSubtitle => 'የመተግበሪያ ገጽታዎች እና የተስቢህ ዶቃዎች';

  @override
  String get skinsTabApp => 'የመተግበሪያ ገጽታ';

  @override
  String get skinsTabBeads => 'የተስቢህ ዶቃዎች';

  @override
  String get skinEmerald => 'ኤመራልድ';

  @override
  String get skinEmeraldDesc => 'ጥልቅ ኤመራልድ ከለስላሳ ወርቅ ጋር';

  @override
  String get skinDesert => 'የበረሃ ምሽት';

  @override
  String get skinDesertDesc => 'ሞቃት አሸዋ፣ ብርቱካናማ ብርሃን፣ ክምሮች';

  @override
  String get skinMedina => 'የመዲና ሌሊት';

  @override
  String get skinMedinaDesc => 'ጥልቅ ሰማያዊ፣ ጨረቃ እና ከዋክብት';

  @override
  String get skinAndalus => 'የአንዳሉስ ሩቢ';

  @override
  String get skinAndalusDesc => 'ቀይ ወይን እና ሮዝ ወርቅ በፈረስ ጫማ ቅስቶች ስር';

  @override
  String get skinIsfahan => 'የኢስፋሃን ሰቆች';

  @override
  String get skinIsfahanDesc => 'ቱርኳይዝ ሰቅ ባለስምንት ጫፍ ከዋክብት ጋር';

  @override
  String get skinAmethyst => 'አሜቲስት';

  @override
  String get skinAmethystDesc => 'ወይን ጠጅ ሌሊት ከተጠላለፉ ክበቦች ጋር';

  @override
  String get skinOnyxGold => 'ኦኒክስ እና ወርቅ';

  @override
  String get skinOnyxGoldDesc => 'ጥቁር፣ ንጹህ የወርቅ ጥልፍ እና ክፈፍ';

  @override
  String get skinRamadan => 'የረመዳን ሌሊት';

  @override
  String get skinRamadanDesc => 'ንጉሣዊ ሰማያዊ፣ ወርቃማ መብራቶች፣ ጉልላቶች እና ጨረቃ';

  @override
  String get beadWood => 'ዑድ';

  @override
  String get beadJade => 'አረንጓዴ ጄድ';

  @override
  String get beadOnyx => 'ጥቁር ኦኒክስ';

  @override
  String get beadLapis => 'ላፒስ ላዙሊ';

  @override
  String get beadCarnelian => 'ቀይ ካርኔሊያን';

  @override
  String get beadPearl => 'ዕንቁ';

  @override
  String get beadAmethyst => 'አሜቲስት';

  @override
  String get beadTurquoise => 'ቱርኳይዝ';

  @override
  String get beadTigersEye => 'የነብር ዓይን';

  @override
  String get beadGolden => 'ወርቃማ ፊሊግሪ';

  @override
  String get skinInUse => 'በአገልግሎት ላይ';

  @override
  String get skinApply => 'ተግብር';

  @override
  String get skinFree => 'ነጻ';

  @override
  String get skinLocked => 'ተቆልፏል';

  @override
  String skinUnlockHasanat(String count) {
    return '$count ሐሰናት ይድረሱ';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count ዚክር ይድረሱ';
  }

  @override
  String get skinWatchAd => 'ማስታወቂያ ይመልከቱ፡ ለ3 ቀናት ይሞክሩት';

  @override
  String get skinPremiumOnly => 'ለPremium ብቻ';

  @override
  String get skinGetPremium => 'በPremium ለዘላለም ይክፈቱ';

  @override
  String get skinAdNotReady => 'ማስታወቂያው ገና አልተዘጋጀም። እባክዎ ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String skinUnlockedToast(String name) {
    return '$name ተከፍቷል!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'የእርስዎ ሐሰናት፡ $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'የእርስዎ ዚክር፡ $count';
  }

  @override
  String get skinChooseBeads => 'ዶቃዎችን ይምረጡ';

  @override
  String skinTrialLeft(String time) {
    return 'ሙከራ · $time ቀርቷል';
  }

  @override
  String skinTrialToast(String name) {
    return '$name ለ3 ቀናት ተከፍቷል';
  }

  @override
  String get skinRamadanFreeHint => 'በየረመዳኑ ነጻ';

  @override
  String get skinsTabFrames => 'ክፈፎች';

  @override
  String get frameHint => 'በሱራ ርዕስ ዙሪያ ያለ ክፈፍ። ሁሉም ነጻ።';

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
  String get frameNone => 'ክፈፍ የለም';

  @override
  String get frameCartouche => 'ካርቱሽ';

  @override
  String get frameClassic => 'ክላሲክ ወርቅ';

  @override
  String get frameMihrab => 'የሚህራብ ቅስት';

  @override
  String get frameOttoman => 'ኦቶማን';

  @override
  String get frameStar => 'የኮከብ ጫፎች';

  @override
  String get frameVine => 'የወይን ጥምጥም';

  @override
  String get frameBeads => 'የዕንቁ ጠርዝ';

  @override
  String get frameRoyal => 'ንጉሣዊ ዘውድ';

  @override
  String get notificationPermissionNeeded =>
      'ይህን አስታዋሽ ለማግኘት በቅንብሮች ውስጥ ማሳወቂያዎችን ይፍቀዱ።';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'አዲስ ገጽታዎችና ዶቃዎች፦ ሁሉንም ለ7 ቀናት በነጻ ይሞክሩ። $time ቀርቷል';
  }

  @override
  String get newBadge => 'አዲስ';

  @override
  String get iapSuccessTitle => 'ግዢው ተጠናቋል';

  @override
  String iapSuccessBody(String product) {
    return '$product አሁን የእርስዎ ነው። መተግበሪያውን ስለደገፉ እናመሰግናለን!';
  }

  @override
  String get iapRestoredTitle => 'ግዢው ተመልሷል';

  @override
  String iapRestoredBody(String product) {
    return '$product በዚህ መሣሪያ ላይ እንደገና ንቁ ነው።';
  }

  @override
  String get iapFailedTitle => 'ግዢው አልተሳካም';

  @override
  String get iapFailedBody =>
      'ገንዘብ አልተቀነሰብዎትም። ግንኙነትዎን እና የክፍያ ዘዴዎን ያረጋግጡ፣ ከዚያ እንደገና ይሞክሩ።';

  @override
  String get iapUnlockSkins => 'ሁሉም ገጽታዎች እና የሰብሐ ዶቃዎች ተከፍተዋል';

  @override
  String get iapChooseTheme => 'ገጽታ ይምረጡ';

  @override
  String get hifzGuide => 'ለመሸምደድ እዚህ ይንኩ፦ አንቀጾችን ይድገሙ እና ራስዎን ለመፈተን ጽሑፉን ይደብቁ';

  @override
  String get gotIt => 'ገባኝ';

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
  String get alarmVibrateOnly => 'ለዚህ ሶላት ንዝረት ብቻ';

  @override
  String get prayerAlertQuestion => 'የሶላት ጊዜዎች እንዴት ያሳውቁዎት?';

  @override
  String get prayerAlertAdhan => 'አዛን';

  @override
  String get prayerAlertChangeLater => 'ይህን ለእያንዳንዱ ሶላት በመነሻ ገጽ ላይ መቀየር ይችላሉ።';

  @override
  String get inviteFriends => 'ጓደኞችን ይጋብዙ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'በጋበዙ ቁጥር በቀን $points ነጥቦችን ያግኙ';
  }

  @override
  String get inviteSheetTitle => 'ጓደኞችን ይጋብዙ፣ ነጥቦችን ያግኙ';

  @override
  String get inviteRewardYou => 'እርስዎ፣ በቀን አንድ ጊዜ';

  @override
  String get inviteRewardFriend => 'ጓደኛዎ፣ ሲጭኑት';

  @override
  String get inviteDoneToday => 'ዛሬ ተቀብለዋል፣ ነገ ይመለሱ';

  @override
  String get inviteSheetBody =>
      'ጓደኞችዎ ሶላት እንዳያመልጣቸው Quran Proን ያጋሩ። ነጥቦች ገጽታዎችንና የተስቢህ ዶቃዎችን ይከፍታሉ።';

  @override
  String get inviteShareButton => 'የግብዣ ሊንክ ያጋሩ';

  @override
  String inviteShareMessage(int points, String link) {
    return 'አሰላሙ ዐለይኩም! የሶላት ጊዜያትን ከአዛን፣ ቂብላና ቁርኣን ጋር ለማግኘት Quran Proን እጠቀማለሁ። በእኔ ሊንክ ጭነው $points ነጻ ነጥቦችን ያግኙ፦ $link';
  }

  @override
  String get inviteWelcomeTitle => 'ከጓደኛዎ የእንኳን ደህና መጡ ስጦታ';

  @override
  String get pointsTaskInvite => 'ጓደኛ ይጋብዙ';

  @override
  String get appNewsSetting => 'የመተግበሪያ ዜና';

  @override
  String get appNewsSettingSubtitle => 'የመተግበሪያ ዝማኔዎች እና አልፎ አልፎ ማስታወሻዎች';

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
