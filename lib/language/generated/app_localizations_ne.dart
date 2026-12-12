// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get week => 'हप्ता';

  @override
  String get month => 'महिना';

  @override
  String get lifetime => 'अहिलेसम्म';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'आफ्नो कामबाट केही बेर रोकिनुहोस् र अल्लाहका लागि समय निकाल्नुहोस्।';

  @override
  String get prayerAlarmDefaultName => 'नमाज';

  @override
  String productUnavailable(Object id) {
    return 'उत्पादन $id किन्नका लागि उपलब्ध छैन।';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId को खरिद सफल भयो!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId को खरिद पुनःस्थापित भयो!';
  }

  @override
  String daysCount(Object count) {
    return '$count दिन';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'आगामी: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'मक्कासम्मको दूरी: $distance किमी';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes मिनेटपछि सम्झाउनुहोस्';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName नमाजको समय भयो';
  }

  @override
  String roundValue(Object round) {
    return 'राउन्ड: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language छानियो';
  }

  @override
  String juzNumber(Object juz) {
    return 'जुज $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'पृष्ठ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'हिज्ब $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: आयत $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count आयत';
  }

  @override
  String ayahNo(Object ayah) {
    return 'आयत नं.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total मध्ये $current आयत';
  }

  @override
  String get selectSurah => 'सूरा छान्नुहोस्';

  @override
  String get meccan => 'मक्की';

  @override
  String get medinan => 'मदनी';

  @override
  String levelNumber(Object level) {
    return 'स्तर $level';
  }

  @override
  String get surahAlBaqarah2238 => '(सुरा अल-बकरा 2:238)';

  @override
  String get text1juz => '1 जुज';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 पृष्ठ';

  @override
  String get text100dhikr => '100 जिक्र';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 पृष्ठ';

  @override
  String get text28cclearsky => '28°C - सफा आकाश';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 पृष्ठ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'बारेमा';

  @override
  String get aboutQuranPro => 'Quran Pro बारे';

  @override
  String get activity => 'गतिविधि';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'विज्ञापन लोड हुँदैछ। केही बेरमा फेरि प्रयास गर्नुहोस्।';

  @override
  String get addCustomDhikr => 'आफ्नै जिक्र थप्नुहोस्';

  @override
  String get addCustomDhikr2 => 'आफ्नै जिक्र थप्नुहोस्';

  @override
  String get addDhikr => 'जिक्र थप्नुहोस्';

  @override
  String get adjustPosition => 'स्थिति मिलाउनुहोस्';

  @override
  String get afternoon => 'अपराह्न';

  @override
  String get alMasjidAlHaram => 'अल-मस्जिद अल-हराम';

  @override
  String get alhamdulillahiRabbilAlamin => 'अल्हम्दुलिल्लाहि रब्बिल आलमीन';

  @override
  String get alignedToQibla => 'किबलातिर सोझिएको';

  @override
  String get allPraiseIsDueToAllah => 'सम्पूर्ण प्रशंसा अल्लाहकै लागि हो';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'छुटको मूल्यमा सबै प्रिमियम सुविधा';

  @override
  String get allInOneQuranApp => 'सबै-एकमै कुरआन एप';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'अल्लाह मेरा लागि पर्याप्त हुनुहुन्छ; उहाँबाहेक कुनै पूज्य छैन';

  @override
  String get allahIsTheGreatest => 'अल्लाह सबभन्दा महान् हुनुहुन्छ';

  @override
  String get allahuAkbar => 'अल्लाहु अकबर';

  @override
  String get allahummaSalliAlaMuhammad => 'अल्लाहुम्मा सल्लि अला मुहम्मद';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'स्थानको अनुमति दिनुहोस् वा वैकल्पिक तालिका प्रयोग गर्न पुनः प्रयास थिच्नुहोस्।';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'नमाजको समय र दैनिक सम्झना पाउन सूचनाको अनुमति दिनुहोस्।';

  @override
  String get allowTheAppToRunInTheBackground =>
      'एपलाई ब्याकग्राउन्डमा चल्न दिनुहोस्';

  @override
  String get app => 'एप';

  @override
  String get arabic => 'अरबी';

  @override
  String get asr => 'अस्र';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'अऊजु बिल्लाहि मिनश-शैतानिर रजीम';

  @override
  String get avg => 'औसत';

  @override
  String get ayah => 'आयत';

  @override
  String get batteryOptimization => 'ब्याट्री अप्टिमाइजेसन';

  @override
  String get beautifulWidgets => 'सुन्दर विजेट';

  @override
  String get bestValue => 'उत्कृष्ट मूल्य';

  @override
  String get blackOnyx => 'कालो ओनिक्स';

  @override
  String get bookmarks => 'बुकमार्क';

  @override
  String get brightIvoryInterface => 'उज्यालो आइभोरी इन्टरफेस';

  @override
  String get calculatingDistance => 'दूरी गणना गरिँदैछ...';

  @override
  String get calibrateYourDirection => 'आफ्नो दिशा क्यालिब्रेट गर्नुहोस्';

  @override
  String get cancel => 'रद्द';

  @override
  String get change => 'बदल्नुहोस्';

  @override
  String get changeTasbihMode => 'तस्बिह मोड बदल्ने?';

  @override
  String get chooseDhikr => 'जिक्र छान्नुहोस्';

  @override
  String get chooseDisplayLanguage => 'प्रदर्शन भाषा छान्नुहोस्';

  @override
  String get chooseTheme => 'थिम छान्नुहोस्';

  @override
  String get chooseYourPreferredLanguage => 'आफ्नो मनपर्ने भाषा छान्नुहोस्';

  @override
  String get clickOrSwipeToCount => 'गन्न ट्याप वा स्वाइप गर्नुहोस्';

  @override
  String get close => 'बन्द गर्नुहोस्';

  @override
  String get closeCustomGoal => 'आफ्नै लक्ष्य बन्द गर्नुहोस्';

  @override
  String get completeAtLeast33Dhikr => 'कम्तीमा 33 जिक्र पूरा गर्नुहोस्';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'आफ्नो हृदयलाई पवित्र कुरआनसँग जोड्नुहोस्।';

  @override
  String get continueReading => 'पढ्न जारी राख्नुहोस्';

  @override
  String get countsPerRound => 'प्रति राउन्ड गणना';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'उत्कृष्ट कारीगरीका आध्यात्मिक रत्नले आफ्नो संग्रह सजाउनुहोस्।';

  @override
  String get current => 'हालको';

  @override
  String get current2 => 'हालको';

  @override
  String get currentLocationToMecca => 'हालको स्थानदेखि मक्कासम्म';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'नयाँ मोडका लागि हालको प्रगति रिसेट हुनेछ।';

  @override
  String get currentStreak => 'हालको निरन्तरता';

  @override
  String get custom => 'आफ्नै';

  @override
  String get customDhikr => 'आफ्नै जिक्र';

  @override
  String get customGoal => 'आफ्नै लक्ष्य';

  @override
  String get customPrayerSounds => 'मनपर्ने नमाज ध्वनि';

  @override
  String get dailyGoal => 'दैनिक लक्ष्य';

  @override
  String get dailyQuests => 'दैनिक कार्य';

  @override
  String get dailyQuranReminder => 'दैनिक कुरआन सम्झना';

  @override
  String get dailyReminders => 'दैनिक सम्झना';

  @override
  String get dailyTasbih => 'दैनिक तस्बिह';

  @override
  String get dark => 'डार्क';

  @override
  String get dawn => 'भोर';

  @override
  String get debug => 'डिबग';

  @override
  String get dhikr => 'जिक्र';

  @override
  String get dhikrActivity => 'जिक्र गतिविधि';

  @override
  String get dhuAlHijjah => 'जिल्हज्ज';

  @override
  String get dhuAlQadah => 'जिल्कद';

  @override
  String get dhuhr => 'जुहर';

  @override
  String get direction => 'दिशा';

  @override
  String get disableBatteryOptimization =>
      'ब्याट्री अप्टिमाइजेसन बन्द गर्नुहोस्';

  @override
  String get disableOptimization => 'अप्टिमाइजेसन बन्द गर्नुहोस्';

  @override
  String get distance => 'दूरी';

  @override
  String get e => 'पू';

  @override
  String get eGHasbunallah => 'जस्तै: हस्बुनल्लाह';

  @override
  String get east => 'पूर्व';

  @override
  String get enableAutoStart => 'अटो-स्टार्ट सक्रिय गर्नुहोस्';

  @override
  String get enableNotifications => 'सूचना सक्रिय गर्नुहोस्';

  @override
  String get notificationsEnabled => 'सूचनाहरू सक्रिय छन्';

  @override
  String get enableReminders => 'सम्झना सक्रिय गर्नुहोस्';

  @override
  String get english => 'अंग्रेजी';

  @override
  String get enterYourName => 'आफ्नो नाम लेख्नुहोस्';

  @override
  String get equipped => 'प्रयोगमा';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'राम्रो कुरआन अनुभवका लागि चाहिने सबै कुरा।';

  @override
  String get fajr => 'फजर';

  @override
  String get feedback => 'प्रतिक्रिया';

  @override
  String get first => 'पहिलो';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'सबभन्दा सही नतिजाका लागि फोनलाई समतल र चुम्बकीय वस्तुबाट टाढा राख्नुहोस्।';

  @override
  String get free => 'निःशुल्क';

  @override
  String get fullBundle => 'पूरा बन्डल';

  @override
  String get getAnAdFreeExperienceForever =>
      'सधैंका लागि विज्ञापनरहित अनुभव पाउनुहोस्';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'पढ्ने सम्झना पाउनुहोस् र निरन्तरता कायम राख्नुहोस्।';

  @override
  String get getStarted => 'सुरु गरौं';

  @override
  String get gloryAndPraiseBeToAllah =>
      'अल्लाह पवित्र हुनुहुन्छ र सबै प्रशंसा उहाँकै लागि हो';

  @override
  String get gloryBeToAllah => 'अल्लाह पवित्र हुनुहुन्छ';

  @override
  String get gloryBeToAllahTheMagnificent => 'महान् अल्लाह पवित्र हुनुहुन्छ';

  @override
  String get goToHome => 'होममा जानुहोस्';

  @override
  String get goldenEngraved => 'सुनौलो कुँदिएको';

  @override
  String get greenJade => 'हरियो ज्याड';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'हनोई, भियतनाम';

  @override
  String get haptic => 'कम्पन';

  @override
  String get hasanatHub => 'हसनात केन्द्र';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'हस्बियल्लाहु ला इलाहा इल्ला हुवा';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'होम';

  @override
  String get howYourDataIsHandled => 'तपाईंको डेटा कसरी प्रयोग हुन्छ';

  @override
  String get iSeekForgivenessFromAllah => 'म अल्लाहसँग क्षमा माग्दछु';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'म धिक्कारिएको शैतानबाट अल्लाहको शरण माग्दछु';

  @override
  String get immediateAlerts => 'तत्काल सूचना';

  @override
  String get inTheNameOfAllah => 'अल्लाहको नाममा';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'निस्सन्देह हामी अल्लाहकै हौं र उहाँकहाँ नै फर्कनु छ';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'इन्ना लिल्लाहि व इन्ना इलैहि राजिऊन';

  @override
  String get isha => 'इशा';

  @override
  String get jumadaAlAwwal => 'जमादिउल अव्वल';

  @override
  String get jumadaAlThani => 'जमादिउस सानी';

  @override
  String get juz => 'जुज';

  @override
  String get juz2 => 'जुज';

  @override
  String get keepAdhanAlarmsReliable => 'अजान अलार्म भरपर्दो राख्नुहोस्';

  @override
  String get keepItUpYouReDoingGreat =>
      'यसै गरी जारी राख्नुहोस्! तपाईं राम्रो गर्दै हुनुहुन्छ।';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'एप बन्द हुँदा पनि अजान भरपर्दो राख्नुहोस्।';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'ला हौला वला कुव्वता इल्ला बिल्लाह';

  @override
  String get laIlahaIllallah => 'ला इलाहा इल्लल्लाह';

  @override
  String get language => 'भाषा';

  @override
  String get lapisLazuli => 'लाजवर्द';

  @override
  String get last7Days => 'पछिल्ला 7 दिन';

  @override
  String get later => 'पछि';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'कुरआनसँग तपाईंको सुन्दर यात्रा सुरु गरौं।';

  @override
  String get letSPersonalizeYourExperience =>
      'तपाईंको अनुभव\nआफ्नै अनुसार बनाऔं';

  @override
  String get light => 'लाइट';

  @override
  String get lightMode => 'लाइट मोड';

  @override
  String get listenToOrReadAnyAyahToday =>
      'आज कुनै पनि आयत सुन्नुहोस् वा पढ्नुहोस्';

  @override
  String get locating => 'स्थान पत्ता लगाइँदैछ...';

  @override
  String get location => 'स्थान';

  @override
  String get locationPermissionsAreDenied => 'स्थानको अनुमति दिइएको छैन';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'स्थानको अनुमति स्थायी रूपमा अस्वीकृत छ।';

  @override
  String get locationServicesAreDisabled => 'स्थान सेवा बन्द छ।';

  @override
  String get longestStreak => 'सबभन्दा लामो निरन्तरता';

  @override
  String get maghrib => 'मगरिब';

  @override
  String get maybeLater => 'पछि हेरौंला';

  @override
  String get meccaSaudiArabia => 'मक्का, साउदी अरब';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'हे मेरो पालनकर्ता, क्षमा गर्नुहोस् र दया गर्नुहोस्';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'हे मेरो पालनकर्ता, तपाईंले पठाउनुहुने भलाइको म खाँचोमा छु';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'हे मेरो पालनकर्ता, मेरो ज्ञान बढाउनुहोस्';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'हे मेरो पालनकर्ता, सजिलो पारिदिनुहोस्, कठिन नबनाउनुहोस्';

  @override
  String get n => 'उ';

  @override
  String get nameOptional => 'नाम (वैकल्पिक)';

  @override
  String get next => 'अर्को';

  @override
  String get nextDhikr => 'अर्को जिक्र';

  @override
  String get nextPrayer => 'अर्को नमाज';

  @override
  String get night => 'रात';

  @override
  String get nightEmeraldInterface => 'रातको एमराल्ड इन्टरफेस';

  @override
  String get noBookmarksYet => 'अहिलेसम्म कुनै बुकमार्क छैन';

  @override
  String get noon => 'मध्याह्न';

  @override
  String get north => 'उत्तर';

  @override
  String get northeast => 'उत्तर-पूर्व';

  @override
  String get northwest => 'उत्तर-पश्चिम';

  @override
  String get notificationsAlarm => 'सूचना र अलार्म';

  @override
  String get notificationsForPrayerTimes => 'नमाजको समयका सूचना';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'हे अल्लाह, मुहम्मदमाथि दरूद पठाउनुहोस्';

  @override
  String get oEverLivingOSustainer => 'हे सदा जीवित, हे सबैलाई थाम्ने';

  @override
  String get openAutoStart => 'अटो-स्टार्ट खोल्नुहोस्';

  @override
  String get optimizeAdhanPerformance => 'अजानको कार्यसम्पादन सुधार्नुहोस्';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'हे हाम्रा पालनकर्ता, हामीलाई यस संसारमा भलाइ दिनुहोस्';

  @override
  String get page => 'पृष्ठ';

  @override
  String get pearl => 'मोती';

  @override
  String get personalizeYourAdhanNotifications =>
      'अजानका सूचना आफ्नै अनुसार मिलाउनुहोस्';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'सबै प्रशंसा अल्लाहकै लागि हो, जो सारा जगत्का पालनकर्ता हुनुहुन्छ';

  @override
  String get prayerAlarms => 'नमाजका अलार्म';

  @override
  String get prayerSchedule => 'नमाजको तालिका';

  @override
  String get prayerTimeNotifications => 'नमाजको समयका सूचना';

  @override
  String get prayerTimesAreLoading => 'नमाजका समय लोड हुँदैछन्';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'नमाजको समय, किबला, कुरआन पठन र तस्बिह — सबै एउटै दैनिक साथीमा।';

  @override
  String get prayerQuranQibla => 'नमाज • कुरआन • किबला';

  @override
  String get premiumThemes => 'प्रिमियम थिम';

  @override
  String get preparingYourSpiritualJourney =>
      'तपाईंको आध्यात्मिक यात्रा तयार गरिँदैछ...';

  @override
  String get previousDhikr => 'अघिल्लो जिक्र';

  @override
  String get privacyChoices => 'गोपनीयता विकल्पहरू';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get qibla => 'किबला';

  @override
  String get qiblaFinder => 'किबला खोजक';

  @override
  String get qiblaMap => 'किब्ला नक्सा';

  @override
  String get quran => 'कुरआन';

  @override
  String get quranPlayback => 'कुरआन प्लेब्याक';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro ले नमाजको समय, किबला, कुरआन पठन र तस्बिहलाई एउटै सरल दैनिक साथीमा ल्याउँछ।';

  @override
  String get quranProPreferences => 'Quran Pro का प्राथमिकता';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro ले सुरुवाती र प्रगतिसम्बन्धी प्राथमिकता यसै डिभाइसमा सुरक्षित गर्छ। स्थिरता र गुणस्तर सुधार्न एनालिटिक्स प्रयोग हुन सक्छ।';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro ले तपाईंको तस्बिह प्रगति यसै डिभाइसमा सुरक्षित गर्छ। एपको स्थिरता र गुणस्तर सुधार्न एनालिटिक्स प्रयोग हुन सक्छ।';

  @override
  String get quranRecitation => 'कुरआन तिलावत';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'रब्बना आतिना फिद्दुन्या हसनह';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'रब्बि इन्नी लिमा अन्जल्ता इलय्या मिन खैरिन फकीर';

  @override
  String get rabbiYassirWaLaTuassir => 'रब्बि यस्सिर वला तुअस्सिर';

  @override
  String get rabbiZidniIlma => 'रब्बि जिदनी इल्मा';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'रब्बिग्फिर वरहम व अन्ता खैरुर राहिमीन';

  @override
  String get rabiAlAwwal => 'रबिउल अव्वल';

  @override
  String get rabiAlThani => 'रबिउस सानी';

  @override
  String get rateApp => 'एपलाई रेटिङ दिनुहोस्';

  @override
  String get rateQuranPro => 'Quran Pro लाई रेटिङ दिनुहोस्';

  @override
  String get readListen => 'पढ्नुहोस् र सुन्नुहोस्';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'सुन्दर तिलावतसँगै कुरआन पढ्नुहोस्।';

  @override
  String get recent => 'हालैका';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo र Huawei का लागि सिफारिस';

  @override
  String get redCarnelian => 'रातो अकीक';

  @override
  String get remindMeAt => 'यति बेला सम्झाउनुहोस्';

  @override
  String get removeAds => 'विज्ञापन हटाउनुहोस्';

  @override
  String get requestingLocationPermission => 'स्थानको अनुमति मागिँदैछ...';

  @override
  String get reset => 'रिसेट';

  @override
  String get retry => 'पुनः प्रयास';

  @override
  String get returnToCompass => 'कम्पासमा फर्कनुहोस्';

  @override
  String get s => 'द';

  @override
  String get save => 'सुरक्षित गर्नुहोस्';

  @override
  String get saveGoal => 'लक्ष्य सुरक्षित गर्नुहोस्';

  @override
  String get searchSurahNumberArabic => 'सुरा, नम्बर, अरबी खोज्नुहोस्...';

  @override
  String get searchSurah => 'सुरा खोज्नुहोस्...';

  @override
  String get selectLanguage => 'भाषा छान्नुहोस्';

  @override
  String get selectTheThemeYouLike => 'आफूलाई मनपर्ने थिम छान्नुहोस्';

  @override
  String get selectYourBead => 'आफ्नो दाना छान्नुहोस्';

  @override
  String get shop => 'पसल';

  @override
  String get shopCustomization => 'पसल र अनुकूलन';

  @override
  String get sound => 'ध्वनि';

  @override
  String get south => 'दक्षिण';

  @override
  String get southeast => 'दक्षिण-पूर्व';

  @override
  String get southwest => 'दक्षिण-पश्चिम';

  @override
  String get specialOccasionsAndMore => 'विशेष अवसर र थप धेरै';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'प्रोडक्सन लिस्टिङ तयार भएपछि स्टोर रेटिङ जोडिनेछ।';

  @override
  String get subhanallahiWaBihamdihi => 'सुब्हानल्लाहि व बिहम्दिही';

  @override
  String get subhanallahilAzim => 'सुब्हानल्लाहिल अजीम';

  @override
  String get sunset => 'सूर्यास्त';

  @override
  String get supportQuranProOnTheStore =>
      'स्टोरमा Quran Pro लाई सहयोग गर्नुहोस्';

  @override
  String get surah => 'सुरा';

  @override
  String get tasbih => 'तस्बिह';

  @override
  String get tasbihSettings => 'तस्बिह सेटिङ';

  @override
  String get tellUsWhatToImprove => 'के सुधार्ने भन्नुहोस्';

  @override
  String get termsOfUse => 'प्रयोगका सर्तहरू';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro प्रयोग गर्नुभएकोमा धन्यवाद। प्रोडक्सन स्टोर लिस्टिङ तयार भएपछि स्टोर रेटिङ जोडिनेछ।';

  @override
  String get thereIsNoDeityExceptAllah => 'अल्लाहबाहेक कुनै पूज्य छैन';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'अल्लाहविना कुनै शक्ति र सामर्थ्य छैन';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'यसले हामीलाई सम्झना मिलाउन र तपाईंको प्रगति हेर्न मद्दत गर्छ।';

  @override
  String get tigerSEye => 'बाघको आँखा';

  @override
  String get today => 'आज';

  @override
  String get total => 'जम्मा';

  @override
  String get totalHasanat => 'जम्मा हसनात';

  @override
  String get trackProgress => 'प्रगति हेर्नुहोस्';

  @override
  String get trackYourReadingAndAchievements =>
      'आफ्नो पठन र उपलब्धि हेर्नुहोस्।';

  @override
  String get tryAgain => 'फेरि प्रयास गर्नुहोस्';

  @override
  String get undo => 'पूर्ववत्';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'एपका सबै थिम र अनुकूलन अनलक गर्नुहोस्';

  @override
  String get usageGuidelines => 'प्रयोग निर्देशिका';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro लाई आदरपूर्वक व्यक्तिगत इबादत, सिकाइ र दैनिक इस्लामी दिनचर्याका लागि प्रयोग गर्नुहोस्।';

  @override
  String get viewAll => 'सबै हेर्नुहोस्';

  @override
  String get w => 'प';

  @override
  String get welcome => 'स्वागत छ';

  @override
  String get west => 'पश्चिम';

  @override
  String get yaHayyuYaQayyum => 'या हय्यु या कय्यूम';

  @override
  String get youReAllSet => 'सबै तयार छ!';

  @override
  String get yourProgress => 'तपाईंको प्रगति';

  @override
  String get continueLabel => 'जारी राख्नुहोस्';

  @override
  String get amethyst => 'अमेथिस्ट';

  @override
  String get indonesian => 'इन्डोनेसियाली';

  @override
  String get turkish => 'तुर्की';

  @override
  String get vietnamese => 'भियतनामी';

  @override
  String get turquoise => 'फिरोजा';

  @override
  String get wood => 'काठ';

  @override
  String get left => 'बाँकी';

  @override
  String get stayInspiredOnYourHomeScreen => 'होम स्क्रिनमै प्रेरणा पाउनुहोस्।';

  @override
  String get settings => 'सेटिङ';

  @override
  String get rounds => 'राउन्ड';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'नमाजको रिमाइन्डर र फुल-स्क्रिन अलार्म';

  @override
  String get holyMessage => 'दैनिक रिमाइन्डर';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'एप सम्बन्धी सबै सेटिङ एकै ठाउँमा';

  @override
  String get aboutQuranProDescription =>
      'नमाजको समय, किब्ला, कुरान पठन र तस्बीह — एउटै दैनिक साथी।';

  @override
  String get feedbackDescription =>
      'support@quranpro.app मा प्रतिक्रिया पठाउनुहोस्। तपाईंका सुझावले नमाज, कुरान, किब्ला र तस्बीह सुधार्न मद्दत गर्छन्।';

  @override
  String get stopAudio => 'अडियो रोक्नुहोस्';

  @override
  String get previousAyah => 'अघिल्लो आयत';

  @override
  String get nextAyah => 'अर्को आयत';

  @override
  String get reminderRing => 'आवाज खुला';

  @override
  String get reminderVibrate => 'कम्पन मात्र';

  @override
  String get reminderSilent => 'बन्द';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get unlimited => 'असीमित';

  @override
  String get skip => 'छोड्नुहोस्';

  @override
  String get productUnavailableFriendly =>
      'यो वस्तु अहिले उपलब्ध छैन। कृपया पछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get restorePurchases => 'खरिद पुनःप्राप्त गर्नुहोस्';

  @override
  String get calibratingCompass =>
      'क्यालिब्रेट हुँदैछ… फोनलाई ८ आकारमा घुमाउनुहोस्';

  @override
  String get estimatedLocation => 'अनुमानित स्थान';

  @override
  String get exploreMore => 'अन्वेषण';

  @override
  String get dailyToolkit => 'दैनिक इस्लामिक उपकरणहरू';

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
  String get namesOfAllah => 'अल्लाहका ९९ नाम';

  @override
  String get asmaUlHusna => 'असमाउल हुस्ना';

  @override
  String get searchNames => 'नाम वा अर्थ खोज्नुहोस्';

  @override
  String get noNamesFound => 'कुनै नाम फेला परेन';

  @override
  String get islamicCalendar => 'इस्लामी पात्रो';

  @override
  String get hijriCalendarSubtitle => 'हिजरी मितिहरू र इस्लामी कार्यक्रमहरू';

  @override
  String get upcomingIslamicEvents => 'आउँदो कार्यक्रमहरू';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनमा',
      one: 'भोलि',
      zero: 'आज',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'इस्लामी नयाँ वर्ष';

  @override
  String get eventAshura => 'आशुराको दिन';

  @override
  String get eventMawlid => 'मावलिद अन-नबी';

  @override
  String get eventIsraMiraj => 'इस्रा र मिराज';

  @override
  String get eventMidShaban => 'शाबानको मध्य';

  @override
  String get eventRamadanStart => 'रमजानको सुरुवात';

  @override
  String get eventLaylatAlQadr => 'लैलतुल कद्र';

  @override
  String get eventEidAlFitr => 'ईद अल-फित्र';

  @override
  String get eventArafah => 'अरफाको दिन';

  @override
  String get eventEidAlAdha => 'ईद अल-अजहा';

  @override
  String get hijriDateNote =>
      'हिजरी मितिहरू गणना गरिएका (उम्म अल-कुरा) हुन् र स्थानीय चन्द्र दर्शनभन्दा एक दिन फरक हुन सक्छन्।';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'तिमीहरूमध्ये उत्तम ती हुन् जसको व्यवहार र चरित्र सबैभन्दा राम्रो छ। (सहीह बुखारी)';

  @override
  String get holyMessageText2 =>
      'अल्लाहले तिमीहरूको रूप र सम्पत्ति हेर्नुहुन्न, बरु तिमीहरूको हृदय र कर्म हेर्नुहुन्छ। (मुस्लिम)';

  @override
  String get holyMessageText3 =>
      'अल्लाहलाई सबैभन्दा प्रिय कर्म ती हुन् जुन निरन्तर गरिन्छ, चाहे सानो नै किन नहोस्। (बुखारी)';

  @override
  String get holyMessageText4 =>
      'दयालुता ईमानको चिन्ह हो, र जो दयालु छैन उसमा ईमान छैन। (मुस्लिम)';

  @override
  String get holyMessageText5 =>
      'राम्रो कुरा बोल्नुहोस् वा मौन बस्नुहोस्। (बुखारी)';

  @override
  String get aboutTagline =>
      'नमाज, कुरान र अल्लाहको स्मरणका लागि तपाईंको दैनिक साथी।';

  @override
  String get aboutFeaturesTitle => 'भित्र के छ';

  @override
  String get aboutFeaturePrayerTitle => 'नमाजको समय र अजान';

  @override
  String get aboutFeaturePrayerBody =>
      'तपाईंको स्थानअनुसार सही समय, फुल-स्क्रिन अजान अलार्मसहित।';

  @override
  String get aboutFeatureQiblaTitle => 'किब्लाको दिशा';

  @override
  String get aboutFeatureQiblaBody => 'जहाँ भए पनि कअबातर्फ देखाउने कम्पास।';

  @override
  String get aboutFeatureQuranTitle => 'कुरान पढ्नुहोस्';

  @override
  String get aboutFeatureQuranBody =>
      'सबै ११४ सूरा, छोडेको ठाउँबाट सुरु गर्न बुकमार्कसहित।';

  @override
  String get aboutFeatureTasbihTitle => 'डिजिटल तस्बीह';

  @override
  String get aboutFeatureTasbihBody => 'एक ट्यापमा आफ्नो जिक्र गन्नुहोस्।';

  @override
  String get aboutFeatureNamesTitle => '९९ नाम र इस्लामी पात्रो';

  @override
  String get aboutFeatureNamesBody =>
      'असमाउल हुस्ना, हिजरी मितिहरू र इस्लामी चाडपर्व।';

  @override
  String get aboutFeatureReminderTitle => 'दैनिक रिमाइन्डर र स्ट्रिक';

  @override
  String get aboutFeatureReminderBody =>
      'हरेक दिन एउटा हदीस र निरन्तर रहन मद्दत गर्ने स्ट्रिक।';

  @override
  String get prayerTracker => 'नमाज ट्रयाकर';

  @override
  String get prayerTrackerSubtitle => 'नमाज पढिसकेपछि चिन्ह लगाउनुहोस्';

  @override
  String prayedToday(int count) {
    return 'आज $count/5 नमाज पढियो';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer पढिसकेको चिन्ह लगाउनुहोस्';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer को समय अझै भएको छैन';
  }

  @override
  String get tapTimelineToMark => 'चिन्ह लगाउन नमाजको समयमा ट्याप गर्नुहोस्';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer पढिसकेको चिन्ह लगाइयो (+10 हसनात)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनको स्ट्रिक',
      one: '१ दिनको स्ट्रिक',
      zero: 'अझै स्ट्रिक छैन',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'पूर्णता';

  @override
  String get totalPrayersLogged => 'दर्ता गरिएका नमाज';

  @override
  String get todayPrayers => 'आज';

  @override
  String get fullDayStreakHint =>
      'पाँचै नमाजमा चिन्ह लगाइएका दिनहरू स्ट्रिकमा गनिन्छन्।';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'विज्ञापनबिना आफ्नो इबादतमा पूर्ण ध्यान दिनुहोस्।';

  @override
  String get paywallChoosePlan => 'आफ्नो योजना छान्नुहोस्';

  @override
  String paywallContinue(String price) {
    return 'जारी राख्नुहोस् · $price';
  }

  @override
  String get paywallOneTimeNote => 'एक पटकको भुक्तानी। सदस्यता होइन।';

  @override
  String get paywallBenefitNoAds => 'कुनै पनि स्क्रिनमा विज्ञापन छैन';

  @override
  String get paywallBenefitFocus => 'बाधाबिना कुरान पढ्नुहोस् र नमाज पढ्नुहोस्';

  @override
  String get paywallBenefitLifetime =>
      'एक पटक तिर्नुहोस्, सधैंका लागि राख्नुहोस्';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro का भविष्यका अपडेटलाई सहयोग गर्नुहोस्';

  @override
  String get paywallLifetime => 'आजीवन';

  @override
  String get periodModeTitle => 'महिनावारी मोड';

  @override
  String get periodModeOff =>
      'नमाज नपढ्ने दिनहरूमा ट्रयाकिङ रोक्नुहोस्। तपाईंको स्ट्रिक सुरक्षित रहन्छ।';

  @override
  String periodModeOn(String date) {
    return '$date देखि सक्रिय। यी दिनहरूले तपाईंको स्ट्रिक तोड्दैनन्।';
  }

  @override
  String get periodExcusedDay => 'छुट';

  @override
  String get periodLongPressHint =>
      'मिति छुटको दिनका रूपमा चिन्ह लगाउन लामो समय थिच्नुहोस्।';

  @override
  String get fridayReminderTitle => 'जुमा मुबारक';

  @override
  String get fridayReminderBody =>
      'आज शुक्रबार: जुमाको तयारी गर्नुहोस् र सूरा अल-कह्फ पढ्नुहोस्।';

  @override
  String get fridayReminderSetting => 'शुक्रबारको रिमाइन्डर';

  @override
  String get fridayReminderSettingSubtitle =>
      'जुमा र सूरा अल-कह्फ, शुक्रबार बिहान १०:००';

  @override
  String get azkarMorning => 'बिहानका अजकार';

  @override
  String get azkarEvening => 'साँझका अजकार';

  @override
  String get azkarMorningReminderBody =>
      'बिहानको जिक्रबाट दिनको सुरुवात गर्नुहोस्।';

  @override
  String get azkarEveningReminderBody => 'साँझको जिक्रको समय भयो।';

  @override
  String get azkarReminderSetting => 'अजकार रिमाइन्डर';

  @override
  String get azkarReminderSettingSubtitle => 'बिहान ७:०० र साँझ १७:००';

  @override
  String get islamicRemindersChannel => 'इस्लामी रिमाइन्डर';

  @override
  String get addHomeWidget => 'होम स्क्रिनमा विजेट थप्नुहोस्';

  @override
  String get addHomeWidgetSubtitle => 'अर्को नमाज र काउन्टडाउन एकै नजरमा';

  @override
  String get addHomeWidgetUnsupported =>
      'तपाईंको लन्चरले एपबाट विजेट थप्न दिँदैन। होम स्क्रिन लामो थिच्नुहोस्, विजेट खोल्नुहोस् र Quran Pro छान्नुहोस्।';

  @override
  String get countdownNotification => 'सूचनामा काउन्टडाउन';

  @override
  String get countdownNotificationSubtitle =>
      'अर्को नमाज र बाँकी समय सूचना पट्टीमा राख्नुहोस्';

  @override
  String get azkarTitle => 'दुआ र अजकार';

  @override
  String get azkarSubtitle => 'हिस्न अल-मुस्लिमबाट दैनिक स्मरण';

  @override
  String azkarCount(int count) {
    return '$count अजकार';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× दोहोर्याउनुहोस्';
  }

  @override
  String get azkarTapToCount => 'गन्न कार्डमा ट्याप गर्नुहोस्';

  @override
  String get azkarDone => 'सम्पन्न';

  @override
  String get azkarAllDone =>
      'सबै सम्पन्न भयो। अल्लाहले तपाईंबाट स्वीकार गरून्।';

  @override
  String get azkarReset => 'फेरि सुरु गर्नुहोस्';

  @override
  String azkarSource(String source) {
    return 'स्रोत: $source';
  }

  @override
  String get azkarCatMorning => 'बिहान';

  @override
  String get azkarCatEvening => 'साँझ';

  @override
  String get azkarCatAfterPrayer => 'नमाजपछि';

  @override
  String get azkarCatSleep => 'सुत्नुअघि';

  @override
  String get azkarCatWaking => 'ब्युँझँदा';

  @override
  String get azkarCatAdhan => 'अजान';

  @override
  String get azkarCatWudu => 'वुजू';

  @override
  String get azkarCatMosque => 'मस्जिद';

  @override
  String get azkarCatHome => 'घरबाट निस्कँदा र प्रवेश गर्दा';

  @override
  String get azkarCatFood => 'खाना खाँदा';

  @override
  String get azkarCatTravel => 'यात्रा';

  @override
  String get azkarCatDistress => 'चिन्ता र सङ्कष्ट';

  @override
  String get azkarCatForgiveness => 'क्षमा याचना';

  @override
  String get azkarCatPraise => 'अल्लाहको महिमागान';

  @override
  String get widgetPromptTitle => 'होम स्क्रिनमै नमाजको समय';

  @override
  String get widgetPromptBody =>
      'एप नखोली अर्को नमाज र प्रत्यक्ष काउन्टडाउन हेर्नुहोस्।';

  @override
  String get widgetPromptAdd => 'विजेट थप्नुहोस्';

  @override
  String get widgetPromptLater => 'पछि';

  @override
  String get khatmTitle => 'खत्म योजना';

  @override
  String get khatmSubtitle => 'तोकिएको समयमा पूरै कुरान सम्पन्न गर्नुहोस्';

  @override
  String get khatmChoosePlan => 'कुरान सम्पन्न गर्ने अवधि';

  @override
  String khatmDays(int days) {
    return '$days दिन';
  }

  @override
  String get khatmStart => 'योजना सुरु गर्नुहोस्';

  @override
  String get khatmToday => 'आजको पठन';

  @override
  String khatmPages(int from, int to) {
    return 'पृष्ठ $from – $to';
  }

  @override
  String get khatmMarkDone => 'मैले आजको भाग पढें';

  @override
  String get khatmTodayDone => 'आजको भाग सम्पन्न भयो';

  @override
  String khatmProgress(int page) {
    return '$page / ६०४ पृष्ठ';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days दिन बाँकी';
  }

  @override
  String get khatmCurrentPage => 'पढिएका पृष्ठ';

  @override
  String get khatmFinished =>
      'तपाईंले कुरान सम्पन्न गर्नुभयो! अल्लाहले स्वीकार गरून्।';

  @override
  String get khatmStartAgain => 'नयाँ खत्म सुरु गर्नुहोस्';

  @override
  String khatmCompleted(int count) {
    return 'सम्पन्न खत्म: $count';
  }

  @override
  String get khatmChangePlan => 'योजना बदल्नुहोस्';

  @override
  String get qadaTitle => 'कजा नमाज';

  @override
  String get qadaSubtitle => 'छुटेका नमाज पूरा गर्न ट्रयाक गर्नुहोस्';

  @override
  String qadaOwedTotal(int count) {
    return '$count नमाज पूरा गर्न बाँकी';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count पूरा गरियो';
  }

  @override
  String get qadaMakeUp => 'एउटा पूरा गरें';

  @override
  String get qadaEstimate => 'छुटेका दिन थप्नुहोस्';

  @override
  String get qadaEstimateHint => 'प्रतिदिन प्रत्येक नमाजको एक-एक थप्छ';

  @override
  String get qadaDaysField => 'दिन';

  @override
  String get qadaAdd => 'थप्नुहोस्';

  @override
  String khatmPerDay(int pages) {
    return 'दिनमा लगभग $pages पृष्ठ';
  }

  @override
  String get zakatTitle => 'जकात क्याल्कुलेटर';

  @override
  String get zakatSubtitle => 'निसाबभन्दा माथिको बचतको २.५%';

  @override
  String get zakatAssets => 'तपाईंसँग भएको सम्पत्ति';

  @override
  String get zakatCash => 'नगद र बैंक मौज्दात';

  @override
  String get zakatGoldGrams => 'सुन (ग्राम)';

  @override
  String get zakatSilverGrams => 'चाँदी (ग्राम)';

  @override
  String get zakatInvestments => 'लगानी र व्यापारिक सामान';

  @override
  String get zakatReceivables => 'तपाईंले पाउनुपर्ने रकम';

  @override
  String get zakatDebts => 'अहिले तिर्नुपर्ने ऋण';

  @override
  String get zakatPrices => 'आजको मूल्य (प्रति ग्राम)';

  @override
  String get zakatGoldPrice => 'सुनको मूल्य';

  @override
  String get zakatSilverPrice => 'चाँदीको मूल्य';

  @override
  String get zakatNisabBasis => 'निसाबको आधार';

  @override
  String get zakatGoldNisab => 'सुन (८५ ग्राम)';

  @override
  String get zakatSilverNisab => 'चाँदी (५९५ ग्राम)';

  @override
  String get zakatNetWealth => 'जकात लाग्ने सम्पत्ति';

  @override
  String get zakatNisab => 'निसाब';

  @override
  String get zakatDue => 'तिर्नुपर्ने जकात';

  @override
  String get zakatBelowNisab => 'निसाबभन्दा कम: जकात लाग्दैन।';

  @override
  String get zakatNeedPrice => 'निसाब निकाल्न सुन वा चाँदीको मूल्य हाल्नुहोस्।';

  @override
  String get zakatDisclaimer =>
      'पूरा चन्द्र वर्षसम्म रहेको सम्पत्तिमा जकात लाग्छ। विशेष अवस्थामा विद्वानसँग सोध्नुहोस्।';

  @override
  String get ramadanTitle => 'रमजान';

  @override
  String get ramadanSubtitle => 'सुहूर, इफ्तार र तपाईंका रोजा';

  @override
  String ramadanDaysUntil(int days) {
    return 'रमजानसम्म $days दिन';
  }

  @override
  String ramadanDayOf(int day) {
    return 'रमजानको दिन $day';
  }

  @override
  String get ramadanSuhoorEnds => 'सुहूर समाप्त';

  @override
  String get ramadanIftar => 'इफ्तार';

  @override
  String get ramadanUntilIftar => 'इफ्तारसम्म';

  @override
  String get ramadanUntilSuhoor => 'सुहूर समाप्त हुनसम्म';

  @override
  String get ramadanFastLog => 'मेरा रोजा';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total दिन रोजा';
  }

  @override
  String get ramadanFastHint =>
      'रोजा राखेको चिन्ह लगाउन दिनमा ट्याप गर्नुहोस्।';

  @override
  String get ramadanSuhoorReminder => 'सुहूर रिमाइन्डर';

  @override
  String get ramadanSuhoorReminderSubtitle => 'रमजानमा फज्रभन्दा ४५ मिनेट अघि';

  @override
  String get ramadanSuhoorNotificationTitle => 'सुहूरको समय';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'फज्र $time बजे हो। त्यसअघि खानुहोस् र पिउनुहोस्।';
  }

  @override
  String get ramadanNeedLocation => 'सुहूर र इफ्तारका लागि नमाजको समय चाहिन्छ।';

  @override
  String get ramadanDuaIftar => 'इफ्तारको दुआ';

  @override
  String get azkarCatIftar => 'रोजा खोल्दा';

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
  String get verseOfTheDay => 'आजको आयत';

  @override
  String get shortcutsNow => 'अहिलेका लागि';

  @override
  String get shortcutKhatmToday => 'आजको कुरान पठन';

  @override
  String get shortcutStartKhatm => 'खत्म योजना बनाउनुहोस्';

  @override
  String get hifzTitle => 'कण्ठस्थ गर्नुहोस्';

  @override
  String get hifzSubtitle => 'आयतहरू मनमा नबसेसम्म दोहोर्याउनुहोस्';

  @override
  String hifzRange(int from, int to) {
    return 'आयत $from – $to';
  }

  @override
  String get hifzRepeatEach => 'प्रत्येक आयत दोहोर्याउनुहोस्';

  @override
  String get hifzRounds => 'पूरा दायरा दोहोर्याउनुहोस्';

  @override
  String get hifzEndless => 'म नरोकेसम्म';

  @override
  String get hifzHideText => 'अरबी पाठ लुकाउनुहोस्';

  @override
  String get hifzHideTextHint => 'आफूलाई जाँच्न आयतमा ट्याप गर्नुहोस्';

  @override
  String get hifzStart => 'कण्ठस्थ गर्न सुरु गर्नुहोस्';

  @override
  String get hifzStop => 'रोक्नुहोस्';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'आयत $ayah · $rep/$reps · राउन्ड $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'वुजू र नमाज गाइड';

  @override
  String get guideSubtitle => 'चरणबद्ध';

  @override
  String get guideWudu => 'वुजू';

  @override
  String get guideSalah => 'नमाज';

  @override
  String get guideNote =>
      'सुन्नी मान्यताको सामान्य अभ्यासअनुसार। मजहबहरूबीच केही विवरण फरक हुन सक्छन्; तपाईंलाई सिकाइएअनुसार गर्नुहोस्।';

  @override
  String guideStep(int n) {
    return 'चरण $n';
  }

  @override
  String get wudu1T => 'नियत र बिस्मिल्लाह';

  @override
  String get wudu1B =>
      'वुजू गर्ने नियत मनमा गर्नुहोस्, अनि बिस्मिल्लाह भन्नुहोस्।';

  @override
  String get wudu2T => 'हात धुनुहोस्';

  @override
  String get wudu2B =>
      'दुवै हात नाडीसम्म तीन पटक धुनुहोस्, औंलाहरूको बीचमा पनि।';

  @override
  String get wudu3T => 'मुख कुल्ला गर्नुहोस्';

  @override
  String get wudu3B => 'मुखमा पानी लिएर घुमाउनुहोस् र थुक्नुहोस्, तीन पटक।';

  @override
  String get wudu4T => 'नाक सफा गर्नुहोस्';

  @override
  String get wudu4B =>
      'दाहिने हातले नाकमा पानी तान्नुहोस् र देब्रे हातले फाल्नुहोस्, तीन पटक।';

  @override
  String get wudu5T => 'अनुहार धुनुहोस्';

  @override
  String get wudu5B =>
      'कपालको रेखादेखि चिउँडोसम्म र कानदेखि कानसम्म पूरै अनुहार तीन पटक धुनुहोस्।';

  @override
  String get wudu6T => 'पाखुरा धुनुहोस्';

  @override
  String get wudu6B =>
      'दाहिने पाखुरा औंलाको टुप्पोदेखि कुहिनासम्म (कुहिनासमेत) तीन पटक धुनुहोस्, त्यसपछि देब्रे।';

  @override
  String get wudu7T => 'टाउको मसह गर्नुहोस्';

  @override
  String get wudu7B =>
      'भिजेका हातले टाउकोलाई अगाडिदेखि पछाडि र फेरि अगाडि एक पटक सुम्सुम्याउनुहोस्।';

  @override
  String get wudu8T => 'कान मसह गर्नुहोस्';

  @override
  String get wudu8B =>
      'चोर औंलाले कानको भित्री भाग र बुढी औंलाले पछाडिको भाग एक पटक सुम्सुम्याउनुहोस्।';

  @override
  String get wudu9T => 'खुट्टा धुनुहोस्';

  @override
  String get wudu9B =>
      'दाहिने खुट्टा गोलिगाँठोसमेत तीन पटक धुनुहोस्, औंलाहरूको बीचमा पनि, त्यसपछि देब्रे।';

  @override
  String get wudu10T => 'वुजूपछिको दुआ';

  @override
  String get wudu10B =>
      'साक्षी दिनुहोस् र अल्लाहसँग आफूलाई पवित्र पार्न प्रार्थना गर्नुहोस्।';

  @override
  String get salah1T => 'किब्लातर्फ फर्कनुहोस्';

  @override
  String get salah1B =>
      'वुजूसहित किब्लातर्फ फर्केर उभिनुहोस् र नमाजको नियत मनमा गर्नुहोस्।';

  @override
  String get salah2T => 'तकबीर तहरीमा';

  @override
  String get salah2B => 'सुरु गर्न हात उठाउनुहोस् र अल्लाहु अकबर भन्नुहोस्।';

  @override
  String get salah3T => 'उभिनु र तिलावत';

  @override
  String get salah3B =>
      'दाहिने हात देब्रेमाथि राख्नुहोस्। सूरा अल-फातिहा पढ्नुहोस्, अनि अर्को सूरा वा केही आयत पढ्नुहोस्।';

  @override
  String get salah4T => 'रुकुअ (झुक्नु)';

  @override
  String get salah4B =>
      'अल्लाहु अकबर भन्दै पिठ्यूँ सिधा र हात घुँडामा राखेर झुक्नुहोस्।';

  @override
  String get salah5T => 'रुकुअबाट उठ्नु';

  @override
  String get salah5B =>
      'पहिलो वाक्य भन्दै उठ्नुहोस्, सिधा उभिएपछि दोस्रो वाक्य भन्नुहोस्।';

  @override
  String get salah6T => 'सजदा';

  @override
  String get salah6B =>
      'अल्लाहु अकबर भन्दै निधार र नाक, दुवै हत्केला, दुवै घुँडा र खुट्टाका औंला जमिनमा राखेर सजदा गर्नुहोस्।';

  @override
  String get salah7T => 'दुई सजदाबीच बस्नु';

  @override
  String get salah7B =>
      'अल्लाहु अकबर भन्नुहोस्, छिन बस्नुहोस्, अनि त्यसै गरी दोस्रो सजदा गर्नुहोस्। यसले एक रकअत पूरा गर्छ।';

  @override
  String get salah8T => 'तशह्हुद';

  @override
  String get salah8B => 'हरेक दोस्रो रकअतपछि बसेर तशह्हुद पढ्नुहोस्।';

  @override
  String get salah9T => 'पैगम्बरमाथि दरुद';

  @override
  String get salah9B =>
      'अन्तिम बैठकमा तशह्हुदपछि पैगम्बर ﷺ माथि दरुद पठाउनुहोस्।';

  @override
  String get salah10T => 'अन्तिम सलाम';

  @override
  String get salah10B =>
      'अनुहार दायाँ र त्यसपछि बायाँ फर्काउनुहोस्, प्रत्येक पटक अस्सलामु अलैकुम वरहमतुल्लाह भन्नुहोस्।';

  @override
  String get salahRakahs =>
      'फर्ज रकअत: फज्र २ · जुहर ४ · अस्र ४ · मगरिब ३ · इशा ४';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer सम्पन्न भयो';
  }

  @override
  String get prayerDoneAccept => 'अल्लाहले तपाईंको नमाज स्वीकार गरून्';

  @override
  String prayerDoneToday(int count) {
    return 'आज: $count/5 नमाज';
  }

  @override
  String get prayerDoneAllFive => 'आजका पाँचै नमाज सम्पन्न भए!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count हसनात';
  }

  @override
  String get prayerDoneContinue => 'जारी राख्नुहोस्';

  @override
  String get prayerDoneDouble => 'x2 · विज्ञापन हेर्नुहोस्';

  @override
  String get prayerDoneDoubled => 'दोब्बर भयो!';

  @override
  String get alarmStop => 'रोक्नुहोस्';

  @override
  String get alarmSwipeHint => 'रोक्न माथि वा तल स्वाइप गर्नुहोस्';

  @override
  String get alarmOpenApp => 'एप खोल्नुहोस्';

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
  String get splashAdsNotice => 'यो कार्यमा विज्ञापनहरू हुन सक्छन्';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr पछि र $asr पछि';
  }

  @override
  String get azkarDoneToday => 'आज सम्पन्न';

  @override
  String get skinsTitle => 'स्किनहरू';

  @override
  String get skinsSettingsSubtitle => 'एप स्किन र तस्बिह मणिहरू';

  @override
  String get skinsTabApp => 'एप स्किन';

  @override
  String get skinsTabBeads => 'तस्बिह मणिहरू';

  @override
  String get skinEmerald => 'पन्ना';

  @override
  String get skinEmeraldDesc => 'गाढा पन्ना र नरम सुनौलो';

  @override
  String get skinDesert => 'मरुभूमिको साँझ';

  @override
  String get skinDesertDesc => 'न्यानो बालुवा, अम्बर उज्यालो, बालुवाका थुप्रा';

  @override
  String get skinMedina => 'मदिनाको रात';

  @override
  String get skinMedinaDesc => 'मध्यरातको इन्डिगो, अर्धचन्द्र र ताराहरू';

  @override
  String get skinAndalus => 'अन्दालुस माणिक';

  @override
  String get skinAndalusDesc =>
      'घोडाको नाल आकारका मेहराब मुनि बरगन्डी र रोज गोल्ड';

  @override
  String get skinIsfahan => 'इस्फहानी टाइलहरू';

  @override
  String get skinIsfahanDesc => 'आठ कुने ताराहरू भएको फिरोजा टाइलको काम';

  @override
  String get skinAmethyst => 'नीलमणि';

  @override
  String get skinAmethystDesc => 'एकअर्कामा गाँसिएका गोलाहरू भएको बैजनी रात';

  @override
  String get skinOnyxGold => 'गोमेद र सुन';

  @override
  String get skinOnyxGoldDesc => 'गाढा कालो, शुद्ध सुनको जाली र फ्रेम';

  @override
  String get skinRamadan => 'रमजानको रात';

  @override
  String get skinRamadanDesc => 'शाही नीलो, सुनौला लालटिन, गुम्बज र अर्धचन्द्र';

  @override
  String get beadWood => 'अगरवुड';

  @override
  String get beadJade => 'हरियो जेड';

  @override
  String get beadOnyx => 'कालो गोमेद';

  @override
  String get beadLapis => 'लापिस लाजुली';

  @override
  String get beadCarnelian => 'रातो कार्नेलियन';

  @override
  String get beadPearl => 'मोती';

  @override
  String get beadAmethyst => 'नीलमणि';

  @override
  String get beadTurquoise => 'फिरोजा';

  @override
  String get beadTigersEye => 'टाइगर्स आई';

  @override
  String get beadGolden => 'सुनौलो फिलिग्री';

  @override
  String get skinInUse => 'प्रयोगमा छ';

  @override
  String get skinApply => 'लागू गर्नुहोस्';

  @override
  String get skinFree => 'निःशुल्क';

  @override
  String get skinLocked => 'लक गरिएको';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Hasanat पुग्नुहोस्';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count जिक्र पुग्नुहोस्';
  }

  @override
  String get skinWatchAd => 'विज्ञापन हेर्नुहोस्: ३ दिन प्रयोग गरी हेर्नुहोस्';

  @override
  String get skinPremiumOnly => 'Premium मात्र';

  @override
  String get skinGetPremium => 'Premium बाट सधैंका लागि अनलक गर्नुहोस्';

  @override
  String get skinAdNotReady =>
      'विज्ञापन अझै तयार भएको छैन। कृपया केही क्षणपछि फेरि प्रयास गर्नुहोस्।';

  @override
  String skinUnlockedToast(String name) {
    return '$name अनलक भयो!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'तपाईंको Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'तपाईंको जिक्र: $count';
  }

  @override
  String get skinChooseBeads => 'मणिहरू छान्नुहोस्';

  @override
  String skinTrialLeft(String time) {
    return 'परीक्षण · $time बाँकी';
  }

  @override
  String skinTrialToast(String name) {
    return '$name ३ दिनका लागि अनलक भयो';
  }

  @override
  String get skinRamadanFreeHint => 'हरेक रमजानमा निःशुल्क';

  @override
  String get skinsTabFrames => 'फ्रेमहरू';

  @override
  String get frameHint => 'सूराको शीर्षक वरिपरिको फ्रेम। सबै निःशुल्क।';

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
  String get frameNone => 'फ्रेम छैन';

  @override
  String get frameCartouche => 'कार्टुश';

  @override
  String get frameClassic => 'क्लासिक सुनौलो';

  @override
  String get frameMihrab => 'मिहराब मेहराब';

  @override
  String get frameOttoman => 'ओटोमन';

  @override
  String get frameStar => 'तारा टुप्पा';

  @override
  String get frameVine => 'लहराको बुट्टा';

  @override
  String get frameBeads => 'मोतीको किनारा';

  @override
  String get frameRoyal => 'शाही मुकुट';

  @override
  String get notificationPermissionNeeded =>
      'यो सम्झना पाउन सेटिङमा सूचनाहरूलाई अनुमति दिनुहोस्।';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'नयाँ थिम र मालाका दाना: ७ दिनसम्म सबै निःशुल्क प्रयोग गर्नुहोस्। $time बाँकी';
  }

  @override
  String get newBadge => 'नयाँ';

  @override
  String get iapSuccessTitle => 'खरिद सम्पन्न भयो';

  @override
  String iapSuccessBody(String product) {
    return '$product अब तपाईंको हो। एपलाई समर्थन गर्नुभएकोमा धन्यवाद!';
  }

  @override
  String get iapRestoredTitle => 'खरिद पुनर्स्थापित भयो';

  @override
  String iapRestoredBody(String product) {
    return '$product यो उपकरणमा फेरि सक्रिय छ।';
  }

  @override
  String get iapFailedTitle => 'खरिद सम्पन्न हुन सकेन';

  @override
  String get iapFailedBody =>
      'तपाईंबाट कुनै शुल्क लिइएको छैन। आफ्नो कनेक्सन र भुक्तानी विधि जाँच गरेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get iapUnlockSkins => 'सबै थिम र तस्बिह मणिहरू अनलक भए';

  @override
  String get iapChooseTheme => 'थिम छान्नुहोस्';

  @override
  String get hifzGuide =>
      'कण्ठ गर्न यहाँ ट्याप गर्नुहोस्: आयतहरू दोहोर्‍याउनुहोस् र आफैंलाई जाँच्न पाठ लुकाउनुहोस्';

  @override
  String get gotIt => 'बुझें';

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
  String get alarmVibrateOnly => 'यो नमाजका लागि कम्पन मात्र';

  @override
  String get prayerAlertQuestion => 'नमाजको समय कसरी सूचित गर्ने?';

  @override
  String get prayerAlertAdhan => 'अजान';

  @override
  String get prayerAlertChangeLater =>
      'तपाईं होममा प्रत्येक नमाजका लागि यो बदल्न सक्नुहुन्छ।';

  @override
  String get inviteFriends => 'साथीहरूलाई निम्ता दिनुहोस्';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'निम्ता दिने हरेक दिन $points पोइन्ट पाउनुहोस्';
  }

  @override
  String get inviteSheetTitle =>
      'साथीहरूलाई निम्ता दिनुहोस्, पोइन्ट कमाउनुहोस्';

  @override
  String get inviteRewardYou => 'तपाईं, दिनमा एक पटक';

  @override
  String get inviteRewardFriend => 'तपाईंको साथी, इन्स्टल गर्दा';

  @override
  String get inviteDoneToday => 'आज प्राप्त भयो, भोलि फेरि आउनुहोस्';

  @override
  String get inviteSheetBody =>
      'Quran Pro सेयर गर्नुहोस् ताकि तपाईंका साथीहरूको कुनै नमाज नछुटोस्। पोइन्टले थिम र तस्बिहका दाना अनलक गर्छ।';

  @override
  String get inviteShareButton => 'निम्ता लिङ्क सेयर गर्नुहोस्';

  @override
  String inviteShareMessage(int points, String link) {
    return 'अस्सलामु अलैकुम! म अजान, किबला र कुरआनसहित नमाजको समयका लागि Quran Pro प्रयोग गर्छु। मेरो लिङ्कबाट इन्स्टल गर्नुहोस् र $points निःशुल्क पोइन्ट पाउनुहोस्: $link';
  }

  @override
  String get inviteWelcomeTitle => 'तपाईंको साथीबाट स्वागत उपहार';

  @override
  String get pointsTaskInvite => 'एक साथीलाई निम्ता दिनुहोस्';

  @override
  String get appNewsSetting => 'एप समाचार';

  @override
  String get appNewsSettingSubtitle => 'एप अपडेट र कहिलेकाहीँ सम्झौटो';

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
