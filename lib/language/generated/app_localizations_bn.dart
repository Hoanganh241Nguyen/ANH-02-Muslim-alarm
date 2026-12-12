// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get week => 'সপ্তাহ';

  @override
  String get month => 'মাস';

  @override
  String get lifetime => 'সর্বকাল';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'কাজ থেকে একটু বিরতি নিন, আল্লাহর জন্য সময় দিন।';

  @override
  String get prayerAlarmDefaultName => 'নামাজ';

  @override
  String productUnavailable(Object id) {
    return '$id পণ্যটি কেনার জন্য পাওয়া যাচ্ছে না।';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId সফলভাবে কেনা হয়েছে!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId এর ক্রয় পুনরুদ্ধার হয়েছে!';
  }

  @override
  String daysCount(Object count) {
    return '$count দিন';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'আসছে: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'মক্কার দূরত্ব: $distance কিমি';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes মিনিট পরে মনে করিয়ে দিন';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName নামাজের সময় হয়েছে';
  }

  @override
  String roundValue(Object round) {
    return 'রাউন্ড: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language নির্বাচিত হয়েছে';
  }

  @override
  String juzNumber(Object juz) {
    return 'জুজ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'হিজব $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: আয়াত $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count আয়াত';
  }

  @override
  String ayahNo(Object ayah) {
    return 'আয়াত নং: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total আয়াত';
  }

  @override
  String get selectSurah => 'সূরা নির্বাচন করুন';

  @override
  String get meccan => 'মাক্কী';

  @override
  String get medinan => 'মাদানী';

  @override
  String levelNumber(Object level) {
    return 'লেভেল $level';
  }

  @override
  String get surahAlBaqarah2238 => '(সূরা আল-বাকারা 2:238)';

  @override
  String get text1juz => '1 জুজ';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 পৃষ্ঠা';

  @override
  String get text100dhikr => '100 জিকির';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 পৃষ্ঠা';

  @override
  String get text28cclearsky => '28°C - পরিষ্কার আকাশ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 পৃষ্ঠা';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'সম্পর্কে';

  @override
  String get aboutQuranPro => 'Quran Pro সম্পর্কে';

  @override
  String get activity => 'কার্যক্রম';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'বিজ্ঞাপন লোড হচ্ছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get addCustomDhikr => 'নিজের জিকির যোগ করুন';

  @override
  String get addCustomDhikr2 => 'নিজের জিকির যোগ করুন';

  @override
  String get addDhikr => 'জিকির যোগ করুন';

  @override
  String get adjustPosition => 'অবস্থান ঠিক করুন';

  @override
  String get afternoon => 'বিকাল';

  @override
  String get alMasjidAlHaram => 'মসজিদুল হারাম';

  @override
  String get alhamdulillahiRabbilAlamin => 'আলহামদুলিল্লাহি রাব্বিল আলামিন';

  @override
  String get alignedToQibla => 'কিবলার দিকে সোজা';

  @override
  String get allPraiseIsDueToAllah => 'সমস্ত প্রশংসা আল্লাহর জন্য';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'ছাড়ের দামে সব প্রিমিয়াম সুবিধা';

  @override
  String get allInOneQuranApp => 'সব-এক-সাথে কুরআন অ্যাপ';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'আল্লাহই আমার জন্য যথেষ্ট; তিনি ছাড়া কোনো ইলাহ নেই';

  @override
  String get allahIsTheGreatest => 'আল্লাহ সবচেয়ে মহান';

  @override
  String get allahuAkbar => 'আল্লাহু আকবার';

  @override
  String get allahummaSalliAlaMuhammad => 'আল্লাহুম্মা সাল্লি আলা মুহাম্মাদ';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'লোকেশনের অনুমতি দিন, অথবা বিকল্প সময়সূচি ব্যবহার করতে আবার চেষ্টা করুন চাপুন।';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'নামাজের সময় ও দৈনিক রিমাইন্ডার পেতে নোটিফিকেশন চালু করুন।';

  @override
  String get allowTheAppToRunInTheBackground =>
      'অ্যাপটিকে ব্যাকগ্রাউন্ডে চলার অনুমতি দিন';

  @override
  String get app => 'অ্যাপ';

  @override
  String get arabic => 'আরবি';

  @override
  String get asr => 'আসর';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'আউযু বিল্লাহি মিনাশ শাইতানির রাজিম';

  @override
  String get avg => 'গড়';

  @override
  String get ayah => 'আয়াত';

  @override
  String get batteryOptimization => 'ব্যাটারি অপটিমাইজেশন';

  @override
  String get beautifulWidgets => 'সুন্দর উইজেট';

  @override
  String get bestValue => 'সেরা অফার';

  @override
  String get blackOnyx => 'কালো অনিক্স';

  @override
  String get bookmarks => 'বুকমার্ক';

  @override
  String get brightIvoryInterface => 'উজ্জ্বল আইভরি ইন্টারফেস';

  @override
  String get calculatingDistance => 'দূরত্ব হিসাব করা হচ্ছে...';

  @override
  String get calibrateYourDirection => 'আপনার দিক ক্যালিব্রেট করুন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get change => 'পরিবর্তন';

  @override
  String get changeTasbihMode => 'তাসবিহ মোড পরিবর্তন করবেন?';

  @override
  String get chooseDhikr => 'জিকির বেছে নিন';

  @override
  String get chooseDisplayLanguage => 'প্রদর্শনের ভাষা বেছে নিন';

  @override
  String get chooseTheme => 'থিম বেছে নিন';

  @override
  String get chooseYourPreferredLanguage => 'আপনার পছন্দের ভাষা বেছে নিন';

  @override
  String get clickOrSwipeToCount => 'গুনতে ট্যাপ করুন বা সোয়াইপ করুন';

  @override
  String get close => 'বন্ধ';

  @override
  String get closeCustomGoal => 'নিজের লক্ষ্য বন্ধ করুন';

  @override
  String get completeAtLeast33Dhikr => 'কমপক্ষে 33 জিকির সম্পূর্ণ করুন';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'আপনার হৃদয়কে পবিত্র কুরআনের সাথে যুক্ত করুন।';

  @override
  String get continueReading => 'পড়া চালিয়ে যান';

  @override
  String get countsPerRound => 'প্রতি রাউন্ডে গণনা';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'নিপুণভাবে গড়া আধ্যাত্মিক রত্ন দিয়ে আপনার সংগ্রহ সাজান।';

  @override
  String get current => 'বর্তমান';

  @override
  String get current2 => 'বর্তমান';

  @override
  String get currentLocationToMecca => 'বর্তমান অবস্থান থেকে মক্কা';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'নতুন মোডের জন্য বর্তমান অগ্রগতি রিসেট হবে।';

  @override
  String get currentStreak => 'বর্তমান ধারা';

  @override
  String get custom => 'নিজের মতো';

  @override
  String get customDhikr => 'নিজের জিকির';

  @override
  String get customGoal => 'নিজের লক্ষ্য';

  @override
  String get customPrayerSounds => 'পছন্দমতো আজানের শব্দ';

  @override
  String get dailyGoal => 'দৈনিক লক্ষ্য';

  @override
  String get dailyQuests => 'দৈনিক কাজ';

  @override
  String get dailyQuranReminder => 'দৈনিক কুরআন রিমাইন্ডার';

  @override
  String get dailyReminders => 'দৈনিক রিমাইন্ডার';

  @override
  String get dailyTasbih => 'দৈনিক তাসবিহ';

  @override
  String get dark => 'ডার্ক';

  @override
  String get dawn => 'ভোর';

  @override
  String get debug => 'ডিবাগ';

  @override
  String get dhikr => 'জিকির';

  @override
  String get dhikrActivity => 'জিকির কার্যক্রম';

  @override
  String get dhuAlHijjah => 'জিলহজ';

  @override
  String get dhuAlQadah => 'জিলকদ';

  @override
  String get dhuhr => 'যোহর';

  @override
  String get direction => 'দিক';

  @override
  String get disableBatteryOptimization => 'ব্যাটারি অপটিমাইজেশন বন্ধ করুন';

  @override
  String get disableOptimization => 'অপটিমাইজেশন বন্ধ করুন';

  @override
  String get distance => 'দূরত্ব';

  @override
  String get e => 'পূ';

  @override
  String get eGHasbunallah => 'যেমন: হাসবুনাল্লাহ';

  @override
  String get east => 'পূর্ব';

  @override
  String get enableAutoStart => 'অটো-স্টার্ট চালু করুন';

  @override
  String get enableNotifications => 'নোটিফিকেশন চালু করুন';

  @override
  String get notificationsEnabled => 'নোটিফিকেশন চালু আছে';

  @override
  String get enableReminders => 'রিমাইন্ডার চালু করুন';

  @override
  String get english => 'ইংরেজি';

  @override
  String get enterYourName => 'আপনার নাম লিখুন';

  @override
  String get equipped => 'ব্যবহৃত হচ্ছে';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'উন্নত কুরআন অভিজ্ঞতার জন্য যা যা দরকার, সবই।';

  @override
  String get fajr => 'ফজর';

  @override
  String get feedback => 'মতামত';

  @override
  String get first => 'প্রথম';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'সবচেয়ে নির্ভুল ফলাফলের জন্য ফোনটি সমতল রাখুন এবং চুম্বকীয় জিনিস থেকে দূরে রাখুন।';

  @override
  String get free => 'ফ্রি';

  @override
  String get fullBundle => 'সম্পূর্ণ বান্ডেল';

  @override
  String get getAnAdFreeExperienceForever =>
      'চিরকালের জন্য বিজ্ঞাপনমুক্ত অভিজ্ঞতা নিন';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'পড়ার কথা মনে করিয়ে দেওয়া হবে, নিয়মিত থাকুন।';

  @override
  String get getStarted => 'শুরু করুন';

  @override
  String get gloryAndPraiseBeToAllah => 'আল্লাহর পবিত্রতা ও প্রশংসা';

  @override
  String get gloryBeToAllah => 'আল্লাহ পবিত্র';

  @override
  String get gloryBeToAllahTheMagnificent => 'মহান আল্লাহ পবিত্র';

  @override
  String get goToHome => 'হোমে যান';

  @override
  String get goldenEngraved => 'সোনালি খোদাই';

  @override
  String get greenJade => 'সবুজ জেড';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'হ্যানয়, ভিয়েতনাম';

  @override
  String get haptic => 'কম্পন';

  @override
  String get hasanatHub => 'হাসানাত কেন্দ্র';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa =>
      'হাসবিয়াল্লাহু লা ইলাহা ইল্লা হুয়া';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'হোম';

  @override
  String get howYourDataIsHandled => 'আপনার তথ্য কীভাবে ব্যবহার হয়';

  @override
  String get iSeekForgivenessFromAllah => 'আমি আল্লাহর কাছে ক্ষমা চাই';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'আমি বিতাড়িত শয়তান থেকে আল্লাহর আশ্রয় চাই';

  @override
  String get immediateAlerts => 'তাৎক্ষণিক সতর্কবার্তা';

  @override
  String get inTheNameOfAllah => 'আল্লাহর নামে';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'নিশ্চয়ই আমরা আল্লাহর, আর তাঁরই কাছে ফিরে যাব';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'ইন্না লিল্লাহি ওয়া ইন্না ইলাইহি রাজিউন';

  @override
  String get isha => 'এশা';

  @override
  String get jumadaAlAwwal => 'জমাদিউল আউয়াল';

  @override
  String get jumadaAlThani => 'জমাদিউস সানি';

  @override
  String get juz => 'জুজ';

  @override
  String get juz2 => 'জুজ';

  @override
  String get keepAdhanAlarmsReliable => 'আজানের অ্যালার্ম নির্ভরযোগ্য রাখুন';

  @override
  String get keepItUpYouReDoingGreat => 'চালিয়ে যান! আপনি দারুণ করছেন।';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'অ্যাপ বন্ধ থাকলেও আজান নির্ভরযোগ্য রাখুন।';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'লা হাওলা ওয়ালা কুওয়াতা ইল্লা বিল্লাহ';

  @override
  String get laIlahaIllallah => 'লা ইলাহা ইল্লাল্লাহ';

  @override
  String get language => 'ভাষা';

  @override
  String get lapisLazuli => 'ল্যাপিস লাজুলি';

  @override
  String get last7Days => 'গত 7 দিন';

  @override
  String get later => 'পরে';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'কুরআনের সাথে আপনার সুন্দর যাত্রা শুরু করা যাক।';

  @override
  String get letSPersonalizeYourExperience =>
      'চলুন আপনার অভিজ্ঞতা\nসাজিয়ে নিই';

  @override
  String get light => 'লাইট';

  @override
  String get lightMode => 'লাইট মোড';

  @override
  String get listenToOrReadAnyAyahToday => 'আজ যেকোনো আয়াত পড়ুন বা শুনুন';

  @override
  String get locating => 'অবস্থান খোঁজা হচ্ছে...';

  @override
  String get location => 'অবস্থান';

  @override
  String get locationPermissionsAreDenied => 'লোকেশনের অনুমতি দেওয়া হয়নি';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'লোকেশনের অনুমতি স্থায়ীভাবে বন্ধ করা আছে।';

  @override
  String get locationServicesAreDisabled => 'লোকেশন সার্ভিস বন্ধ আছে।';

  @override
  String get longestStreak => 'দীর্ঘতম ধারা';

  @override
  String get maghrib => 'মাগরিব';

  @override
  String get maybeLater => 'পরে দেখব';

  @override
  String get meccaSaudiArabia => 'মক্কা, সৌদি আরব';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'হে আমার রব, ক্ষমা করুন ও দয়া করুন';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'হে আমার রব, আপনি যে কল্যাণ নাজিল করেন আমি তার মুখাপেক্ষী';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'হে আমার রব, আমার জ্ঞান বাড়িয়ে দিন';

  @override
  String get myLordMakeItEasyAndDoNot => 'হে আমার রব, সহজ করুন, কঠিন করবেন না';

  @override
  String get n => 'উ';

  @override
  String get nameOptional => 'নাম (ঐচ্ছিক)';

  @override
  String get next => 'পরবর্তী';

  @override
  String get nextDhikr => 'পরবর্তী জিকির';

  @override
  String get nextPrayer => 'পরবর্তী নামাজ';

  @override
  String get night => 'রাত';

  @override
  String get nightEmeraldInterface => 'রাতের পান্না ইন্টারফেস';

  @override
  String get noBookmarksYet => 'এখনো কোনো বুকমার্ক নেই';

  @override
  String get noon => 'দুপুর';

  @override
  String get north => 'উত্তর';

  @override
  String get northeast => 'উত্তর-পূর্ব';

  @override
  String get northwest => 'উত্তর-পশ্চিম';

  @override
  String get notificationsAlarm => 'নোটিফিকেশন ও অ্যালার্ম';

  @override
  String get notificationsForPrayerTimes => 'নামাজের সময়ের নোটিফিকেশন';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'হে আল্লাহ, মুহাম্মাদের উপর রহমত বর্ষণ করুন';

  @override
  String get oEverLivingOSustainer => 'হে চিরঞ্জীব, হে চিরস্থায়ী ধারক';

  @override
  String get openAutoStart => 'অটো-স্টার্ট খুলুন';

  @override
  String get optimizeAdhanPerformance => 'আজানের পারফরম্যান্স উন্নত করুন';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'হে আমাদের রব, আমাদের দুনিয়ায় কল্যাণ দিন';

  @override
  String get page => 'পৃষ্ঠা';

  @override
  String get pearl => 'মুক্তা';

  @override
  String get personalizeYourAdhanNotifications =>
      'আজানের নোটিফিকেশন নিজের মতো সাজান';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'সমস্ত প্রশংসা আল্লাহর, যিনি সকল জগতের রব';

  @override
  String get prayerAlarms => 'নামাজের অ্যালার্ম';

  @override
  String get prayerSchedule => 'নামাজের সময়সূচি';

  @override
  String get prayerTimeNotifications => 'নামাজের সময়ের নোটিফিকেশন';

  @override
  String get prayerTimesAreLoading => 'নামাজের সময় লোড হচ্ছে';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'নামাজের সময়, কিবলা, কুরআন পড়া ও তাসবিহ — সব একসাথে, প্রতিদিনের সঙ্গী।';

  @override
  String get prayerQuranQibla => 'নামাজ • কুরআন • কিবলা';

  @override
  String get premiumThemes => 'প্রিমিয়াম থিম';

  @override
  String get preparingYourSpiritualJourney =>
      'আপনার আধ্যাত্মিক যাত্রা প্রস্তুত হচ্ছে...';

  @override
  String get previousDhikr => 'আগের জিকির';

  @override
  String get privacyChoices => 'গোপনীয়তার পছন্দ';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get qibla => 'কিবলা';

  @override
  String get qiblaFinder => 'কিবলা নির্ণয়';

  @override
  String get qiblaMap => 'কিবলা মানচিত্র';

  @override
  String get quran => 'কুরআন';

  @override
  String get quranPlayback => 'কুরআন প্লেব্যাক';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro নামাজের সময়, কিবলা, কুরআন পড়া ও তাসবিহ একসাথে এনে দেয় আপনার প্রতিদিনের সহজ সঙ্গী হিসেবে।';

  @override
  String get quranProPreferences => 'Quran Pro পছন্দসমূহ';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro আপনার শুরুর সেটিংস ও অগ্রগতি এই ডিভাইসেই সংরক্ষণ করে। স্থিতিশীলতা ও মান উন্নত করতে অ্যানালিটিক্স ব্যবহার হতে পারে।';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro আপনার তাসবিহর অগ্রগতি এই ডিভাইসেই সংরক্ষণ করে। অ্যাপের স্থিতিশীলতা ও মান উন্নত করতে অ্যানালিটিক্স ব্যবহার হতে পারে।';

  @override
  String get quranRecitation => 'কুরআন তিলাওয়াত';

  @override
  String get rabbanaAtinaFidDunyaHasanah =>
      'রাব্বানা আতিনা ফিদ্দুনইয়া হাসানাহ';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'রাব্বি ইন্নি লিমা আনযালতা ইলাইয়্যা মিন খাইরিন ফাকির';

  @override
  String get rabbiYassirWaLaTuassir => 'রাব্বি ইয়াস্‌সির ওয়ালা তুআস্‌সির';

  @override
  String get rabbiZidniIlma => 'রাব্বি যিদনি ইলমা';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'রাব্বিগফির ওয়ারহাম ওয়া আনতা খাইরুর রাহিমিন';

  @override
  String get rabiAlAwwal => 'রবিউল আউয়াল';

  @override
  String get rabiAlThani => 'রবিউস সানি';

  @override
  String get rateApp => 'অ্যাপ রেট করুন';

  @override
  String get rateQuranPro => 'Quran Pro রেট করুন';

  @override
  String get readListen => 'পড়ুন ও শুনুন';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'সুন্দর তিলাওয়াতের সাথে কুরআন পড়ুন।';

  @override
  String get recent => 'সাম্প্রতিক';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo ও Huawei-এর জন্য সুপারিশকৃত';

  @override
  String get redCarnelian => 'লাল কার্নেলিয়ান';

  @override
  String get remindMeAt => 'মনে করিয়ে দিন';

  @override
  String get removeAds => 'বিজ্ঞাপন সরান';

  @override
  String get requestingLocationPermission => 'লোকেশনের অনুমতি চাওয়া হচ্ছে...';

  @override
  String get reset => 'রিসেট';

  @override
  String get retry => 'আবার চেষ্টা';

  @override
  String get returnToCompass => 'কম্পাসে ফিরুন';

  @override
  String get s => 'দ';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get saveGoal => 'লক্ষ্য সংরক্ষণ';

  @override
  String get searchSurahNumberArabic => 'সূরা, নম্বর, আরবি খুঁজুন...';

  @override
  String get searchSurah => 'সূরা খুঁজুন...';

  @override
  String get selectLanguage => 'ভাষা নির্বাচন';

  @override
  String get selectTheThemeYouLike => 'আপনার পছন্দের থিম বেছে নিন';

  @override
  String get selectYourBead => 'আপনার তাসবিহ দানা বেছে নিন';

  @override
  String get shop => 'শপ';

  @override
  String get shopCustomization => 'শপ ও কাস্টমাইজেশন';

  @override
  String get sound => 'শব্দ';

  @override
  String get south => 'দক্ষিণ';

  @override
  String get southeast => 'দক্ষিণ-পূর্ব';

  @override
  String get southwest => 'দক্ষিণ-পশ্চিম';

  @override
  String get specialOccasionsAndMore => 'বিশেষ উপলক্ষ ও আরও অনেক কিছু';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'প্রোডাকশন লিস্টিং প্রস্তুত হলে স্টোর রেটিং যুক্ত করা হবে।';

  @override
  String get subhanallahiWaBihamdihi => 'সুবহানাল্লাহি ওয়া বিহামদিহি';

  @override
  String get subhanallahilAzim => 'সুবহানাল্লাহিল আজিম';

  @override
  String get sunset => 'সূর্যাস্ত';

  @override
  String get supportQuranProOnTheStore => 'স্টোরে Quran Pro-কে সমর্থন করুন';

  @override
  String get surah => 'সূরা';

  @override
  String get tasbih => 'তাসবিহ';

  @override
  String get tasbihSettings => 'তাসবিহ সেটিংস';

  @override
  String get tellUsWhatToImprove => 'কী উন্নত করব জানান';

  @override
  String get termsOfUse => 'ব্যবহারের শর্তাবলি';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro ব্যবহারের জন্য ধন্যবাদ। প্রোডাকশন স্টোর লিস্টিং প্রস্তুত হলে স্টোর রেটিং যুক্ত করা হবে।';

  @override
  String get thereIsNoDeityExceptAllah => 'আল্লাহ ছাড়া কোনো ইলাহ নেই';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'আল্লাহর সাহায্য ছাড়া কোনো শক্তি বা ক্ষমতা নেই';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'এতে আমরা রিমাইন্ডার সাজাতে ও আপনার অগ্রগতি দেখতে পারি।';

  @override
  String get tigerSEye => 'টাইগার্স আই';

  @override
  String get today => 'আজ';

  @override
  String get total => 'মোট';

  @override
  String get totalHasanat => 'মোট হাসানাত';

  @override
  String get trackProgress => 'অগ্রগতি দেখুন';

  @override
  String get trackYourReadingAndAchievements => 'আপনার পড়া ও অর্জন দেখে নিন।';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get undo => 'ফিরিয়ে আনুন';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'অ্যাপের সব থিম ও কাস্টমাইজেশন আনলক করুন';

  @override
  String get usageGuidelines => 'ব্যবহারের নির্দেশনা';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'ব্যক্তিগত ইবাদত, শেখা ও প্রতিদিনের ইসলামি রুটিনের জন্য Quran Pro শ্রদ্ধার সাথে ব্যবহার করুন।';

  @override
  String get viewAll => 'সব দেখুন';

  @override
  String get w => 'প';

  @override
  String get welcome => 'স্বাগতম';

  @override
  String get west => 'পশ্চিম';

  @override
  String get yaHayyuYaQayyum => 'ইয়া হাইয়্যু ইয়া কাইয়্যুম';

  @override
  String get youReAllSet => 'সব প্রস্তুত!';

  @override
  String get yourProgress => 'আপনার অগ্রগতি';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get amethyst => 'অ্যামেথিস্ট';

  @override
  String get indonesian => 'ইন্দোনেশিয়ান';

  @override
  String get turkish => 'তুর্কি';

  @override
  String get vietnamese => 'ভিয়েতনামি';

  @override
  String get turquoise => 'ফিরোজা';

  @override
  String get wood => 'কাঠ';

  @override
  String get left => 'বাকি';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'আপনার হোম স্ক্রিনে অনুপ্রাণিত থাকুন।';

  @override
  String get settings => 'সেটিংস';

  @override
  String get rounds => 'রাউন্ড';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'নামাজের রিমাইন্ডার এবং ফুল-স্ক্রিন অ্যালার্ম';

  @override
  String get holyMessage => 'দৈনিক রিমাইন্ডার';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'অ্যাপের সব সেটিংস এক জায়গায়';

  @override
  String get aboutQuranProDescription =>
      'নামাজের সময়, কিবলা, Quran পাঠ ও তাসবিহ — একটি দৈনন্দিন সঙ্গীতে।';

  @override
  String get feedbackDescription =>
      'support@quranpro.app-এ মতামত পাঠান। আপনার পরামর্শ নামাজ, Quran, কিবলা ও তাসবিহ উন্নত করতে সাহায্য করে।';

  @override
  String get stopAudio => 'অডিও বন্ধ করুন';

  @override
  String get previousAyah => 'আগের আয়াত';

  @override
  String get nextAyah => 'পরের আয়াত';

  @override
  String get reminderRing => 'শব্দ চালু';

  @override
  String get reminderVibrate => 'শুধু ভাইব্রেশন';

  @override
  String get reminderSilent => 'বন্ধ';

  @override
  String get darkMode => 'ডার্ক মোড';

  @override
  String get unlimited => 'সীমাহীন';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get productUnavailableFriendly =>
      'এই আইটেমটি এখন পাওয়া যাচ্ছে না। অনুগ্রহ করে পরে আবার চেষ্টা করুন।';

  @override
  String get restorePurchases => 'ক্রয় পুনরুদ্ধার করুন';

  @override
  String get calibratingCompass =>
      'ক্যালিব্রেট হচ্ছে… আপনার ফোনটি ৮ আকৃতিতে ঘোরান';

  @override
  String get estimatedLocation => 'আনুমানিক অবস্থান';

  @override
  String get exploreMore => 'এক্সপ্লোর';

  @override
  String get dailyToolkit => 'দৈনিক ইসলামিক টুলকিট';

  @override
  String get toolkitMore => 'আরও';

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
  String get namesOfAllah => 'আল্লাহর ৯৯টি নাম';

  @override
  String get asmaUlHusna => 'আসমাউল হুসনা';

  @override
  String get searchNames => 'নাম বা অর্থ খুঁজুন';

  @override
  String get noNamesFound => 'কোনো নাম পাওয়া যায়নি';

  @override
  String get islamicCalendar => 'ইসলামিক ক্যালেন্ডার';

  @override
  String get hijriCalendarSubtitle => 'হিজরি তারিখ ও ইসলামিক ঘটনাবলি';

  @override
  String get upcomingIslamicEvents => 'আসন্ন ঘটনাবলি';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন পর',
      one: 'আগামীকাল',
      zero: 'আজ',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ইসলামিক নববর্ষ';

  @override
  String get eventAshura => 'আশুরার দিন';

  @override
  String get eventMawlid => 'মাওলিদ আন-নবী';

  @override
  String get eventIsraMiraj => 'ইসরা ও মি\'রাজ';

  @override
  String get eventMidShaban => 'শবে বরাত (মধ্য শা\'বান)';

  @override
  String get eventRamadanStart => 'রমজানের শুরু';

  @override
  String get eventLaylatAlQadr => 'লাইলাতুল কদর';

  @override
  String get eventEidAlFitr => 'ঈদুল ফিতর';

  @override
  String get eventArafah => 'আরাফার দিন';

  @override
  String get eventEidAlAdha => 'ঈদুল আযহা';

  @override
  String get hijriDateNote =>
      'হিজরি তারিখ গণনা করা (উম্মুল কুরা) এবং আপনার স্থানীয় চাঁদ দেখার থেকে এক দিন আলাদা হতে পারে।';

  @override
  String get calendarHijri => 'হিজরি';

  @override
  String get calendarGregorian => 'ইংরেজি';

  @override
  String get holyMessageText1 =>
      'তোমাদের মধ্যে সর্বোত্তম সেই ব্যক্তি, যার আচরণ ও চরিত্র সবচেয়ে সুন্দর। (সহীহ বুখারী)';

  @override
  String get holyMessageText2 =>
      'আল্লাহ তোমাদের চেহারা ও সম্পদের দিকে তাকান না, বরং তিনি তোমাদের অন্তর ও আমলের দিকে তাকান। (মুসলিম)';

  @override
  String get holyMessageText3 =>
      'আল্লাহর কাছে সবচেয়ে প্রিয় আমল হলো যা নিয়মিত করা হয়, তা ছোট হলেও। (বুখারী)';

  @override
  String get holyMessageText4 =>
      'দয়া ঈমানের নিদর্শন, আর যার দয়া নেই তার ঈমান নেই। (মুসলিম)';

  @override
  String get holyMessageText5 => 'ভালো কথা বলো, নয়তো চুপ থাকো। (বুখারী)';

  @override
  String get aboutTagline =>
      'নামাজ, Quran ও আল্লাহর স্মরণে আপনার দৈনন্দিন সঙ্গী।';

  @override
  String get aboutFeaturesTitle => 'ভেতরে যা আছে';

  @override
  String get aboutFeaturePrayerTitle => 'নামাজের সময় ও আযান';

  @override
  String get aboutFeaturePrayerBody =>
      'আপনার অবস্থানের সঠিক সময়, ফুল-স্ক্রিন আযান অ্যালার্মসহ।';

  @override
  String get aboutFeatureQiblaTitle => 'কিবলার দিক';

  @override
  String get aboutFeatureQiblaBody =>
      'যেখানেই থাকুন, কাবার দিক নির্দেশকারী কম্পাস।';

  @override
  String get aboutFeatureQuranTitle => 'Quran পড়ুন';

  @override
  String get aboutFeatureQuranBody =>
      'সব ১১৪টি সূরা, যেখানে থেমেছিলেন সেখান থেকে শুরু করতে বুকমার্কসহ।';

  @override
  String get aboutFeatureTasbihTitle => 'ডিজিটাল তাসবিহ';

  @override
  String get aboutFeatureTasbihBody => 'এক ট্যাপে আপনার যিকির গণনা করুন।';

  @override
  String get aboutFeatureNamesTitle => '৯৯ নাম ও ইসলামিক ক্যালেন্ডার';

  @override
  String get aboutFeatureNamesBody =>
      'আসমাউল হুসনা, হিজরি তারিখ ও ইসলামিক ছুটির দিন।';

  @override
  String get aboutFeatureReminderTitle => 'দৈনিক রিমাইন্ডার ও ধারাবাহিকতা';

  @override
  String get aboutFeatureReminderBody =>
      'প্রতিদিন একটি হাদিস এবং নিয়মিত থাকতে সাহায্যকারী ধারাবাহিকতা।';

  @override
  String get prayerTracker => 'নামাজ ট্র্যাকার';

  @override
  String get prayerTrackerSubtitle => 'নামাজ পড়ার পর চিহ্নিত করুন';

  @override
  String prayedToday(int count) {
    return 'আজ $count/5 পড়া হয়েছে';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer পড়া হয়েছে বলে চিহ্নিত করুন';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer এখনো শুরু হয়নি';
  }

  @override
  String get tapTimelineToMark => 'চিহ্নিত করতে নামাজের সময়ে ট্যাপ করুন';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer পড়া হয়েছে বলে চিহ্নিত (+১০ হাসানাত)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিনের ধারাবাহিকতা',
      one: '১ দিনের ধারাবাহিকতা',
      zero: 'এখনো কোনো ধারাবাহিকতা নেই',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'সম্পন্নের হার';

  @override
  String get totalPrayersLogged => 'নথিভুক্ত নামাজ';

  @override
  String get todayPrayers => 'আজ';

  @override
  String get fullDayStreakHint =>
      'ধারাবাহিকতায় সেই দিনগুলো গণনা হয় যেদিন পাঁচ ওয়াক্ত নামাজই চিহ্নিত করা হয়েছে।';

  @override
  String get paywallTitle => 'Quran Pro প্রিমিয়াম';

  @override
  String get paywallSubtitle =>
      'বিজ্ঞাপনের বাধা ছাড়াই আপনার ইবাদতে পূর্ণ মনোযোগ দিন।';

  @override
  String get paywallChoosePlan => 'আপনার প্ল্যান বেছে নিন';

  @override
  String paywallContinue(String price) {
    return 'চালিয়ে যান · $price';
  }

  @override
  String get paywallOneTimeNote => 'এককালীন পেমেন্ট। সাবস্ক্রিপশন নয়।';

  @override
  String get paywallBenefitNoAds => 'কোনো স্ক্রিনে বিজ্ঞাপন নেই';

  @override
  String get paywallBenefitFocus =>
      'বিরতি ছাড়াই Quran পড়ুন ও নামাজ আদায় করুন';

  @override
  String get paywallBenefitLifetime => 'একবার পরিশোধ করুন, চিরকাল রাখুন';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro-এর ভবিষ্যৎ আপডেটে সহায়তা করুন';

  @override
  String get paywallLifetime => 'আজীবন';

  @override
  String get periodModeTitle => 'মাসিক মোড';

  @override
  String get periodModeOff =>
      'যেসব দিন নামাজ পড়েন না সেদিন ট্র্যাকিং বিরতি দিন। আপনার ধারাবাহিকতা অক্ষুণ্ণ থাকবে।';

  @override
  String periodModeOn(String date) {
    return '$date থেকে চালু। এই দিনগুলো আপনার ধারাবাহিকতা ভাঙবে না।';
  }

  @override
  String get periodExcusedDay => 'অব্যাহতি';

  @override
  String get periodLongPressHint =>
      'কোনো তারিখকে অব্যাহতির দিন হিসেবে চিহ্নিত করতে সেটি চেপে ধরে রাখুন।';

  @override
  String get fridayReminderTitle => 'জুমুআ মুবারক';

  @override
  String get fridayReminderBody =>
      'আজ শুক্রবার: জুমুআর প্রস্তুতি নিন এবং সূরা আল-কাহফ পড়ুন।';

  @override
  String get fridayReminderSetting => 'শুক্রবারের রিমাইন্ডার';

  @override
  String get fridayReminderSettingSubtitle =>
      'জুমুআ ও সূরা আল-কাহফ, শুক্রবার সকাল ১০:০০';

  @override
  String get azkarMorning => 'সকালের আযকার';

  @override
  String get azkarEvening => 'সন্ধ্যার আযকার';

  @override
  String get azkarMorningReminderBody =>
      'সকালের যিকির দিয়ে আপনার দিন শুরু করুন।';

  @override
  String get azkarEveningReminderBody => 'সন্ধ্যার যিকিরের সময় হয়েছে।';

  @override
  String get azkarReminderSetting => 'আযকার রিমাইন্ডার';

  @override
  String get azkarReminderSettingSubtitle => 'সকাল ৭:০০ ও সন্ধ্যা ১৭:০০';

  @override
  String get islamicRemindersChannel => 'ইসলামিক রিমাইন্ডার';

  @override
  String get addHomeWidget => 'হোম স্ক্রিন উইজেট যোগ করুন';

  @override
  String get addHomeWidgetSubtitle => 'পরের নামাজ ও কাউন্টডাউন এক নজরে';

  @override
  String get addHomeWidgetUnsupported =>
      'আপনার লঞ্চার অ্যাপ থেকে উইজেট যোগ করতে পারে না। হোম স্ক্রিনে চেপে ধরুন, উইজেট খুলুন এবং Quran Pro বেছে নিন।';

  @override
  String get countdownNotification => 'নোটিফিকেশনে কাউন্টডাউন';

  @override
  String get countdownNotificationSubtitle =>
      'পরের নামাজ ও বাকি সময় নোটিফিকেশন বারে রাখুন';

  @override
  String get azkarTitle => 'দুআ ও আযকার';

  @override
  String get azkarSubtitle => 'হিসনুল মুসলিম থেকে দৈনন্দিন যিকির';

  @override
  String azkarCount(int count) {
    return '$countটি আযকার';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× পুনরাবৃত্তি';
  }

  @override
  String get azkarTapToCount => 'গণনা করতে কার্ডে ট্যাপ করুন';

  @override
  String get azkarDone => 'সম্পন্ন';

  @override
  String get azkarAllDone => 'সব সম্পন্ন। আল্লাহ আপনার পক্ষ থেকে কবুল করুন।';

  @override
  String get azkarReset => 'আবার শুরু করুন';

  @override
  String azkarSource(String source) {
    return 'সূত্র: $source';
  }

  @override
  String get azkarCatMorning => 'সকাল';

  @override
  String get azkarCatEvening => 'সন্ধ্যা';

  @override
  String get azkarCatAfterPrayer => 'নামাজের পর';

  @override
  String get azkarCatSleep => 'ঘুমানোর আগে';

  @override
  String get azkarCatWaking => 'ঘুম থেকে ওঠার সময়';

  @override
  String get azkarCatAdhan => 'আযান';

  @override
  String get azkarCatWudu => 'ওযু';

  @override
  String get azkarCatMosque => 'মসজিদ';

  @override
  String get azkarCatHome => 'বাড়ি থেকে বের হওয়া ও প্রবেশ';

  @override
  String get azkarCatFood => 'খাওয়া';

  @override
  String get azkarCatTravel => 'ভ্রমণ';

  @override
  String get azkarCatDistress => 'দুশ্চিন্তা ও দুর্দশা';

  @override
  String get azkarCatForgiveness => 'ক্ষমা প্রার্থনা';

  @override
  String get azkarCatPraise => 'আল্লাহর পবিত্রতা ঘোষণা';

  @override
  String get widgetPromptTitle => 'আপনার হোম স্ক্রিনে নামাজের সময়';

  @override
  String get widgetPromptBody =>
      'অ্যাপ না খুলেই পরের নামাজ ও লাইভ কাউন্টডাউন দেখুন।';

  @override
  String get widgetPromptAdd => 'উইজেট যোগ করুন';

  @override
  String get widgetPromptLater => 'পরে';

  @override
  String get khatmTitle => 'খতম পরিকল্পনা';

  @override
  String get khatmSubtitle => 'সময়সূচি অনুযায়ী পুরো Quran শেষ করুন';

  @override
  String get khatmChoosePlan => 'Quran শেষ করুন';

  @override
  String khatmDays(int days) {
    return '$days দিনে';
  }

  @override
  String get khatmStart => 'পরিকল্পনা শুরু করুন';

  @override
  String get khatmToday => 'আজকের পাঠ';

  @override
  String khatmPages(int from, int to) {
    return 'পৃষ্ঠা $from – $to';
  }

  @override
  String get khatmMarkDone => 'আমি আজকের অংশ পড়েছি';

  @override
  String get khatmTodayDone => 'আজকের অংশ সম্পন্ন';

  @override
  String khatmProgress(int page) {
    return '$page / ৬০৪ পৃষ্ঠা';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days দিন বাকি';
  }

  @override
  String get khatmCurrentPage => 'পড়া পৃষ্ঠা';

  @override
  String get khatmFinished => 'আপনি Quran খতম করেছেন! আল্লাহ কবুল করুন।';

  @override
  String get khatmStartAgain => 'নতুন খতম শুরু করুন';

  @override
  String khatmCompleted(int count) {
    return 'সম্পন্ন খতম: $count';
  }

  @override
  String get khatmChangePlan => 'পরিকল্পনা বদলান';

  @override
  String get qadaTitle => 'কাযা নামাজ';

  @override
  String get qadaSubtitle => 'পূরণ করার জন্য ছুটে যাওয়া নামাজের হিসাব রাখুন';

  @override
  String qadaOwedTotal(int count) {
    return 'পূরণ করার জন্য $count ওয়াক্ত নামাজ';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count পূরণ হয়েছে';
  }

  @override
  String get qadaMakeUp => 'একটি পূরণ করলাম';

  @override
  String get qadaEstimate => 'ছুটে যাওয়া দিন যোগ করুন';

  @override
  String get qadaEstimateHint =>
      'প্রতিদিনের জন্য প্রতি ওয়াক্তের একটি করে যোগ করে';

  @override
  String get qadaDaysField => 'দিন';

  @override
  String get qadaAdd => 'যোগ করুন';

  @override
  String khatmPerDay(int pages) {
    return 'প্রতিদিন প্রায় $pages পৃষ্ঠা';
  }

  @override
  String get zakatTitle => 'যাকাত ক্যালকুলেটর';

  @override
  String get zakatSubtitle => 'নিসাবের বেশি সঞ্চয়ের ২.৫%';

  @override
  String get zakatAssets => 'আপনার মালিকানাধীন সম্পদ';

  @override
  String get zakatCash => 'নগদ ও ব্যাংক ব্যালেন্স';

  @override
  String get zakatGoldGrams => 'স্বর্ণ (গ্রাম)';

  @override
  String get zakatSilverGrams => 'রৌপ্য (গ্রাম)';

  @override
  String get zakatInvestments => 'বিনিয়োগ ও ব্যবসায়িক পণ্য';

  @override
  String get zakatReceivables => 'আপনার পাওনা অর্থ';

  @override
  String get zakatDebts => 'এখনই পরিশোধযোগ্য ঋণ';

  @override
  String get zakatPrices => 'আজকের দাম (প্রতি গ্রাম)';

  @override
  String get zakatGoldPrice => 'স্বর্ণের দাম';

  @override
  String get zakatSilverPrice => 'রৌপ্যের দাম';

  @override
  String get zakatNisabBasis => 'নিসাবের ভিত্তি';

  @override
  String get zakatGoldNisab => 'স্বর্ণ (৮৫ গ্রাম)';

  @override
  String get zakatSilverNisab => 'রৌপ্য (৫৯৫ গ্রাম)';

  @override
  String get zakatNetWealth => 'যাকাতযোগ্য সম্পদ';

  @override
  String get zakatNisab => 'নিসাব';

  @override
  String get zakatDue => 'প্রদেয় যাকাত';

  @override
  String get zakatBelowNisab => 'নিসাবের নিচে: কোনো যাকাত প্রযোজ্য নয়।';

  @override
  String get zakatNeedPrice => 'নিসাব হিসাব করতে স্বর্ণ বা রৌপ্যের দাম লিখুন।';

  @override
  String get zakatDisclaimer =>
      'পূর্ণ এক চান্দ্র বছর যে সম্পদ রাখা হয়েছে তার ওপর যাকাত ফরজ। বিশেষ ক্ষেত্রে আলেমের কাছে জিজ্ঞাসা করুন।';

  @override
  String get ramadanTitle => 'রমজান';

  @override
  String get ramadanSubtitle => 'সাহরি, ইফতার ও আপনার রোজা';

  @override
  String ramadanDaysUntil(int days) {
    return 'রমজানের আর $days দিন';
  }

  @override
  String ramadanDayOf(int day) {
    return 'রমজানের $day তম দিন';
  }

  @override
  String get ramadanSuhoorEnds => 'সাহরির সময় শেষ';

  @override
  String get ramadanIftar => 'ইফতার';

  @override
  String get ramadanUntilIftar => 'ইফতার পর্যন্ত';

  @override
  String get ramadanUntilSuhoor => 'সাহরি শেষ হওয়া পর্যন্ত';

  @override
  String get ramadanFastLog => 'আমার রোজা';

  @override
  String ramadanFastCount(int count, int total) {
    return '$total দিনের মধ্যে $count দিন রোজা রাখা হয়েছে';
  }

  @override
  String get ramadanFastHint =>
      'রোজা রাখা হয়েছে বলে চিহ্নিত করতে একটি দিনে ট্যাপ করুন।';

  @override
  String get ramadanSuhoorReminder => 'সাহরির রিমাইন্ডার';

  @override
  String get ramadanSuhoorReminderSubtitle => 'রমজানে ফজরের ৪৫ মিনিট আগে';

  @override
  String get ramadanSuhoorNotificationTitle => 'সাহরির সময় হয়েছে';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'ফজর $time-এ। তার আগে খেয়ে নিন।';
  }

  @override
  String get ramadanNeedLocation =>
      'সাহরি ও ইফতারের জন্য নামাজের সময় প্রয়োজন।';

  @override
  String get ramadanDuaIftar => 'ইফতারের দুআ';

  @override
  String get azkarCatIftar => 'ইফতার করা';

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
  String get verseOfTheDay => 'আজকের আয়াত';

  @override
  String get shortcutsNow => 'এখন';

  @override
  String get shortcutKhatmToday => 'আজকের Quran পাঠ';

  @override
  String get shortcutStartKhatm => 'খতমের পরিকল্পনা করুন';

  @override
  String get hifzTitle => 'মুখস্থ করুন';

  @override
  String get hifzSubtitle => 'আয়াতগুলো মনে না থাকা পর্যন্ত পুনরাবৃত্তি করুন';

  @override
  String hifzRange(int from, int to) {
    return 'আয়াত $from – $to';
  }

  @override
  String get hifzRepeatEach => 'প্রতিটি আয়াত পুনরাবৃত্তি করুন';

  @override
  String get hifzRounds => 'পুরো অংশ পুনরাবৃত্তি করুন';

  @override
  String get hifzEndless => 'আমি থামানো পর্যন্ত';

  @override
  String get hifzHideText => 'আরবি পাঠ লুকান';

  @override
  String get hifzHideTextHint => 'নিজেকে যাচাই করতে একটি আয়াতে ট্যাপ করুন';

  @override
  String get hifzStart => 'মুখস্থ শুরু করুন';

  @override
  String get hifzStop => 'থামান';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'আয়াত $ayah · $rep/$reps · রাউন্ড $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'ওযু ও নামাজের নির্দেশিকা';

  @override
  String get guideSubtitle => 'ধাপে ধাপে';

  @override
  String get guideWudu => 'ওযু';

  @override
  String get guideSalah => 'নামাজ';

  @override
  String get guideNote =>
      'প্রচলিত সুন্নি রীতি অনুসরণ করে। কিছু বিবরণ মাযহাবভেদে ভিন্ন; আপনি যা শিখেছেন তা অনুসরণ করুন।';

  @override
  String guideStep(int n) {
    return 'ধাপ $n';
  }

  @override
  String get wudu1T => 'নিয়ত ও Bismillah';

  @override
  String get wudu1B => 'মনে মনে ওযুর নিয়ত করুন, তারপর Bismillah বলুন।';

  @override
  String get wudu2T => 'হাত ধোয়া';

  @override
  String get wudu2B => 'দুই হাত কবজি পর্যন্ত তিনবার ধুয়ে নিন, আঙুলের ফাঁকও।';

  @override
  String get wudu3T => 'কুলি করা';

  @override
  String get wudu3B => 'মুখে পানি নিয়ে ঘুরিয়ে ফেলে দিন, তিনবার।';

  @override
  String get wudu4T => 'নাকে পানি দেওয়া';

  @override
  String get wudu4B =>
      'ডান হাতে নাকে পানি টেনে নিন এবং বাম হাতে ঝেড়ে ফেলুন, তিনবার।';

  @override
  String get wudu5T => 'মুখ ধোয়া';

  @override
  String get wudu5B =>
      'চুলের গোড়া থেকে থুতনি পর্যন্ত এবং কান থেকে কান পর্যন্ত পুরো মুখ তিনবার ধুয়ে নিন।';

  @override
  String get wudu6T => 'হাত ধোয়া (কনুই সহ)';

  @override
  String get wudu6B =>
      'ডান হাত আঙুলের মাথা থেকে কনুইসহ তিনবার ধুয়ে নিন, তারপর বাম হাত।';

  @override
  String get wudu7T => 'মাথা মাসেহ';

  @override
  String get wudu7B =>
      'ভেজা হাতে মাথার সামনে থেকে পেছনে এবং আবার সামনে একবার মাসেহ করুন।';

  @override
  String get wudu8T => 'কান মাসেহ';

  @override
  String get wudu8B =>
      'তর্জনী দিয়ে কানের ভেতর এবং বুড়ো আঙুল দিয়ে কানের পিঠ একবার মাসেহ করুন।';

  @override
  String get wudu9T => 'পা ধোয়া';

  @override
  String get wudu9B =>
      'ডান পা টাখনুসহ তিনবার ধুয়ে নিন, পায়ের আঙুলের ফাঁকও, তারপর বাম পা।';

  @override
  String get wudu10T => 'ওযুর পরের দুআ';

  @override
  String get wudu10B =>
      'সাক্ষ্য দিন এবং আল্লাহর কাছে পবিত্র হওয়ার প্রার্থনা করুন।';

  @override
  String get salah1T => 'কিবলামুখী হোন';

  @override
  String get salah1B =>
      'ওযু অবস্থায় কিবলার দিকে মুখ করে দাঁড়ান এবং মনে মনে নামাজের নিয়ত করুন।';

  @override
  String get salah2T => 'তাকবিরে তাহরিমা';

  @override
  String get salah2B => 'শুরু করতে হাত তুলে Allahu Akbar বলুন।';

  @override
  String get salah3T => 'কিয়াম ও কিরাত';

  @override
  String get salah3B =>
      'ডান হাত বাম হাতের ওপর রাখুন। সূরা আল-ফাতিহা পড়ুন, তারপর অন্য একটি সূরা বা কয়েকটি আয়াত পড়ুন।';

  @override
  String get salah4T => 'রুকু (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar বলে পিঠ সোজা রেখে ও হাত হাঁটুর ওপর রেখে রুকুতে যান।';

  @override
  String get salah5T => 'রুকু থেকে ওঠা';

  @override
  String get salah5B =>
      'প্রথম বাক্যটি বলতে বলতে উঠুন, সোজা হয়ে দাঁড়িয়ে দ্বিতীয়টি বলুন।';

  @override
  String get salah6T => 'সিজদা (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar বলে কপাল ও নাক, দুই হাতের তালু, দুই হাঁটু ও পায়ের আঙুলের ওপর সিজদা করুন।';

  @override
  String get salah7T => 'দুই সিজদার মাঝে বসা';

  @override
  String get salah7B =>
      'Allahu Akbar বলে অল্প সময় সোজা হয়ে বসুন, তারপর একইভাবে দ্বিতীয় sujood করুন। এতে এক রাকাত (rak\'ah) সম্পূর্ণ হয়।';

  @override
  String get salah8T => 'তাশাহহুদ (tashahhud)';

  @override
  String get salah8B => 'প্রতি দ্বিতীয় রাকাতের পর বসে tashahhud পড়ুন।';

  @override
  String get salah9T => 'নবীর ওপর দুরুদ';

  @override
  String get salah9B => 'শেষ বৈঠকে tashahhud-এর পর নবীর ﷺ ওপর দুরুদ পাঠ করুন।';

  @override
  String get salah10T => 'সমাপনী salam';

  @override
  String get salah10B =>
      'মুখ ডানে ও তারপর বামে ফিরিয়ে প্রতিবার As-salamu alaykum wa rahmatullah বলুন।';

  @override
  String get salahRakahs =>
      'ফরজ rak\'ah: ফজর ২ · যোহর ৪ · আসর ৪ · মাগরিব ৩ · এশা ৪';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer সম্পন্ন';
  }

  @override
  String get prayerDoneAccept => 'আল্লাহ আপনার নামাজ কবুল করুন';

  @override
  String prayerDoneToday(int count) {
    return 'আজ: $count/৫ ওয়াক্ত নামাজ';
  }

  @override
  String get prayerDoneAllFive => 'আজ পাঁচ ওয়াক্ত নামাজ সম্পন্ন!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count হাসানাত';
  }

  @override
  String get prayerDoneContinue => 'চালিয়ে যান';

  @override
  String get prayerDoneDouble => 'x2 · বিজ্ঞাপন দেখুন';

  @override
  String get prayerDoneDoubled => 'দ্বিগুণ হয়েছে!';

  @override
  String get alarmStop => 'বন্ধ করুন';

  @override
  String get alarmSwipeHint => 'বন্ধ করতে উপরে বা নিচে সোয়াইপ করুন';

  @override
  String get alarmOpenApp => 'অ্যাপ খুলুন';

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
  String get splashAdsNotice => 'এই কাজে বিজ্ঞাপন থাকতে পারে';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr-এর পরে এবং $asr-এর পরে';
  }

  @override
  String get azkarDoneToday => 'আজ সম্পন্ন';

  @override
  String get skinsTitle => 'থিম';

  @override
  String get skinsSettingsSubtitle => 'অ্যাপ থিম ও তাসবিহ দানা';

  @override
  String get skinsTabApp => 'অ্যাপ থিম';

  @override
  String get skinsTabBeads => 'তাসবিহ দানা';

  @override
  String get skinEmerald => 'পান্না';

  @override
  String get skinEmeraldDesc => 'নরম সোনালির সাথে গাঢ় পান্না';

  @override
  String get skinDesert => 'মরুর গোধূলি';

  @override
  String get skinDesertDesc => 'উষ্ণ বালি, অ্যাম্বার আলো, বালিয়াড়ি';

  @override
  String get skinMedina => 'মদিনার রাত';

  @override
  String get skinMedinaDesc => 'মধ্যরাতের নীল, অর্ধচন্দ্র ও তারা';

  @override
  String get skinAndalus => 'আন্দালুস চুনি';

  @override
  String get skinAndalusDesc =>
      'ঘোড়ার খুরাকৃতি খিলানের নিচে বারগান্ডি ও রোজ গোল্ড';

  @override
  String get skinIsfahan => 'ইসফাহানের টাইলস';

  @override
  String get skinIsfahanDesc => 'আট কোণা তারা সহ ফিরোজা টাইলের কাজ';

  @override
  String get skinAmethyst => 'অ্যামেথিস্ট';

  @override
  String get skinAmethystDesc => 'আন্তঃসংযুক্ত বৃত্ত সহ বেগুনি রাত';

  @override
  String get skinOnyxGold => 'গোমেদ ও সোনা';

  @override
  String get skinOnyxGoldDesc => 'কুচকুচে কালো, খাঁটি সোনালি জালি ও ফ্রেম';

  @override
  String get skinRamadan => 'রমজানের রাত';

  @override
  String get skinRamadanDesc =>
      'রাজকীয় নীল, সোনালি ফানুস, গম্বুজ ও অর্ধচন্দ্র';

  @override
  String get beadWood => 'আগর কাঠ';

  @override
  String get beadJade => 'সবুজ জেড';

  @override
  String get beadOnyx => 'কালো গোমেদ';

  @override
  String get beadLapis => 'ল্যাপিস লাজুলি';

  @override
  String get beadCarnelian => 'লাল আকিক';

  @override
  String get beadPearl => 'মুক্তা';

  @override
  String get beadAmethyst => 'অ্যামেথিস্ট';

  @override
  String get beadTurquoise => 'ফিরোজা';

  @override
  String get beadTigersEye => 'বাঘের চোখ';

  @override
  String get beadGolden => 'সোনালি ফিলিগ্রি';

  @override
  String get skinInUse => 'ব্যবহারে আছে';

  @override
  String get skinApply => 'প্রয়োগ করুন';

  @override
  String get skinFree => 'বিনামূল্যে';

  @override
  String get skinLocked => 'লক করা';

  @override
  String skinUnlockHasanat(String count) {
    return '$count হাসানাত অর্জন করুন';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count যিকির অর্জন করুন';
  }

  @override
  String get skinWatchAd => 'বিজ্ঞাপন দেখুন: ৩ দিনের জন্য ব্যবহার করুন';

  @override
  String get skinPremiumOnly => 'শুধুমাত্র Premium';

  @override
  String get skinGetPremium => 'Premium দিয়ে চিরতরে আনলক করুন';

  @override
  String get skinAdNotReady =>
      'বিজ্ঞাপন এখনও প্রস্তুত নয়। একটু পরে আবার চেষ্টা করুন।';

  @override
  String skinUnlockedToast(String name) {
    return '$name আনলক হয়েছে!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'আপনার হাসানাত: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'আপনার যিকির: $count';
  }

  @override
  String get skinChooseBeads => 'দানা বেছে নিন';

  @override
  String skinTrialLeft(String time) {
    return 'ট্রায়াল · $time বাকি';
  }

  @override
  String skinTrialToast(String name) {
    return '$name ৩ দিনের জন্য আনলক হয়েছে';
  }

  @override
  String get skinRamadanFreeHint => 'প্রতি রমজানে বিনামূল্যে';

  @override
  String get skinsTabFrames => 'ফ্রেম';

  @override
  String get frameHint => 'সূরার শিরোনামের চারপাশে ফ্রেম। সবই বিনামূল্যে।';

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
  String get frameNone => 'কোনো ফ্রেম নেই';

  @override
  String get frameCartouche => 'কার্টুশ';

  @override
  String get frameClassic => 'ক্লাসিক সোনালি';

  @override
  String get frameMihrab => 'মিহরাব খিলান';

  @override
  String get frameOttoman => 'অটোমান';

  @override
  String get frameStar => 'তারকা প্রান্ত';

  @override
  String get frameVine => 'লতাপাতার নকশা';

  @override
  String get frameBeads => 'মুক্তার পাড়';

  @override
  String get frameRoyal => 'রাজকীয় মুকুট';

  @override
  String get notificationPermissionNeeded =>
      'এই রিমাইন্ডার পেতে সেটিংসে নোটিফিকেশনের অনুমতি দিন।';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'নতুন থিম ও পুঁতি: ৭ দিন সবকিছু বিনামূল্যে ব্যবহার করুন। বাকি $time';
  }

  @override
  String get newBadge => 'নতুন';

  @override
  String get iapSuccessTitle => 'ক্রয় সম্পন্ন হয়েছে';

  @override
  String iapSuccessBody(String product) {
    return '$product এখন আপনার। অ্যাপটিকে সমর্থন করার জন্য ধন্যবাদ!';
  }

  @override
  String get iapRestoredTitle => 'ক্রয় পুনরুদ্ধার হয়েছে';

  @override
  String iapRestoredBody(String product) {
    return '$product এই ডিভাইসে আবার সক্রিয় হয়েছে।';
  }

  @override
  String get iapFailedTitle => 'ক্রয় সম্পন্ন হয়নি';

  @override
  String get iapFailedBody =>
      'আপনার কাছ থেকে কোনো অর্থ কাটা হয়নি। সংযোগ ও পেমেন্ট পদ্ধতি দেখে আবার চেষ্টা করুন।';

  @override
  String get iapUnlockSkins => 'সব থিম ও তাসবিহ পুঁতি আনলক হয়েছে';

  @override
  String get iapChooseTheme => 'একটি থিম বেছে নিন';

  @override
  String get hifzGuide =>
      'মুখস্থ করতে এখানে চাপুন: আয়াত বারবার শুনুন এবং নিজেকে যাচাই করতে লেখা লুকান';

  @override
  String get gotIt => 'বুঝেছি';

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
  String get alarmVibrateOnly => 'এই নামাজে শুধু ভাইব্রেশন';

  @override
  String get prayerAlertQuestion => 'নামাজের সময় কীভাবে জানাবে?';

  @override
  String get prayerAlertAdhan => 'আজান';

  @override
  String get prayerAlertChangeLater =>
      'হোম স্ক্রিনে প্রতিটি নামাজের জন্য এটি বদলাতে পারবেন।';

  @override
  String get inviteFriends => 'বন্ধুদের আমন্ত্রণ জানান';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'যেদিন আমন্ত্রণ জানাবেন, সেদিন $points পয়েন্ট পাবেন';
  }

  @override
  String get inviteSheetTitle => 'বন্ধুদের আমন্ত্রণ জানান, পয়েন্ট অর্জন করুন';

  @override
  String get inviteRewardYou => 'আপনি, দিনে একবার';

  @override
  String get inviteRewardFriend => 'আপনার বন্ধু, ইনস্টল করলে';

  @override
  String get inviteDoneToday => 'আজ পেয়েছেন, আগামীকাল আবার আসুন';

  @override
  String get inviteSheetBody =>
      'Quran Pro শেয়ার করুন যাতে আপনার বন্ধুরা কোনো নামাজ মিস না করেন। পয়েন্ট দিয়ে থিম ও তাসবিহের দানা আনলক হয়।';

  @override
  String get inviteShareButton => 'আমন্ত্রণ লিংক শেয়ার করুন';

  @override
  String inviteShareMessage(int points, String link) {
    return 'আসসালামু আলাইকুম! আমি আজান, কিবলা ও কুরআনসহ নামাজের সময়ের জন্য Quran Pro ব্যবহার করি। আমার লিংক দিয়ে ইনস্টল করে $points ফ্রি পয়েন্ট নিন: $link';
  }

  @override
  String get inviteWelcomeTitle => 'আপনার বন্ধুর পক্ষ থেকে স্বাগত উপহার';

  @override
  String get pointsTaskInvite => 'একজন বন্ধুকে আমন্ত্রণ জানান';

  @override
  String get appNewsSetting => 'অ্যাপের খবর';

  @override
  String get appNewsSettingSubtitle => 'অ্যাপ আপডেট ও মাঝেমধ্যে রিমাইন্ডার';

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
