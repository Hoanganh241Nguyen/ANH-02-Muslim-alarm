// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get week => 'सप्ताह';

  @override
  String get month => 'महीना';

  @override
  String get lifetime => 'कुल';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'अपने काम से थोड़ा रुकिए और अल्लाह के लिए वक़्त निकालिए।';

  @override
  String get prayerAlarmDefaultName => 'नमाज़';

  @override
  String productUnavailable(Object id) {
    return 'प्रोडक्ट $id ख़रीद के लिए उपलब्ध नहीं है।';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId की ख़रीद कामयाब रही!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId की ख़रीद बहाल हो गई!';
  }

  @override
  String daysCount(Object count) {
    return '$count दिन';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'आने वाली नमाज़: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'मक्का से दूरी: $distance किमी';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes मिनट बाद याद दिलाएँ';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName की नमाज़ का वक़्त हो गया है';
  }

  @override
  String roundValue(Object round) {
    return 'राउंड: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language चुनी गई';
  }

  @override
  String juzNumber(Object juz) {
    return 'जुज़ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'पेज $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'हिज़्ब $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: आयत $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count आयतें';
  }

  @override
  String ayahNo(Object ayah) {
    return 'आयत संख्या: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total में से $current आयतें';
  }

  @override
  String get selectSurah => 'सूरह चुनें';

  @override
  String get meccan => 'मक्की';

  @override
  String get medinan => 'मदनी';

  @override
  String levelNumber(Object level) {
    return 'लेवल $level';
  }

  @override
  String get surahAlBaqarah2238 => '(सूरह अल-बक़रह 2:238)';

  @override
  String get text1juz => '1 जुज़';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 पेज';

  @override
  String get text100dhikr => '100 ज़िक्र';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 पेज';

  @override
  String get text28cclearsky => '28°C - साफ़ आसमान';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 पेज';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'परिचय';

  @override
  String get aboutQuranPro => 'Quran Pro के बारे में';

  @override
  String get activity => 'गतिविधि';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'विज्ञापन लोड हो रहा है। थोड़ी देर बाद कोशिश करें।';

  @override
  String get addCustomDhikr => 'अपना ज़िक्र जोड़ें';

  @override
  String get addCustomDhikr2 => 'अपना ज़िक्र जोड़ें';

  @override
  String get addDhikr => 'ज़िक्र जोड़ें';

  @override
  String get adjustPosition => 'पोज़िशन ठीक करें';

  @override
  String get afternoon => 'दोपहर बाद';

  @override
  String get alMasjidAlHaram => 'अल-मस्जिद अल-हराम';

  @override
  String get alhamdulillahiRabbilAlamin => 'अल्हम्दुलिल्लाहि रब्बिल आलमीन';

  @override
  String get alignedToQibla => 'क़िबला की सीध में';

  @override
  String get allPraiseIsDueToAllah => 'सारी तारीफ़ अल्लाह के लिए है';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'सभी प्रीमियम फ़ीचर रियायती क़ीमत पर';

  @override
  String get allInOneQuranApp => 'ऑल-इन-वन क़ुरआन ऐप';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'अल्लाह मेरे लिए काफ़ी है; उसके सिवा कोई माबूद नहीं';

  @override
  String get allahIsTheGreatest => 'अल्लाह सबसे बड़ा है';

  @override
  String get allahuAkbar => 'अल्लाहु अकबर';

  @override
  String get allahummaSalliAlaMuhammad => 'अल्लाहुम्मा सल्लि अला मुहम्मद';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'लोकेशन की अनुमति दें या फ़ॉलबैक शेड्यूल इस्तेमाल करने के लिए दोबारा कोशिश करें पर टैप करें।';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'नमाज़ के अवक़ात और रोज़ाना रिमाइंडर पाने के लिए नोटिफ़िकेशन की अनुमति दें।';

  @override
  String get allowTheAppToRunInTheBackground => 'ऐप को बैकग्राउंड में चलने दें';

  @override
  String get app => 'ऐप';

  @override
  String get arabic => 'अरबी';

  @override
  String get asr => 'अस्र';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'अऊज़ु बिल्लाहि मिनश-शैतानिर रजीम';

  @override
  String get avg => 'औसत';

  @override
  String get ayah => 'आयत';

  @override
  String get batteryOptimization => 'बैटरी ऑप्टिमाइज़ेशन';

  @override
  String get beautifulWidgets => 'ख़ूबसूरत विजेट';

  @override
  String get bestValue => 'सबसे किफ़ायती';

  @override
  String get blackOnyx => 'काला ओनिक्स';

  @override
  String get bookmarks => 'बुकमार्क';

  @override
  String get brightIvoryInterface => 'चमकीला आइवरी इंटरफ़ेस';

  @override
  String get calculatingDistance => 'दूरी का हिसाब लगाया जा रहा है...';

  @override
  String get calibrateYourDirection => 'अपनी दिशा कैलिब्रेट करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get change => 'बदलें';

  @override
  String get changeTasbihMode => 'तस्बीह मोड बदलें?';

  @override
  String get chooseDhikr => 'ज़िक्र चुनें';

  @override
  String get chooseDisplayLanguage => 'डिस्प्ले भाषा चुनें';

  @override
  String get chooseTheme => 'थीम चुनें';

  @override
  String get chooseYourPreferredLanguage => 'अपनी पसंदीदा भाषा चुनें';

  @override
  String get clickOrSwipeToCount => 'गिनने के लिए टैप या स्वाइप करें';

  @override
  String get close => 'बंद करें';

  @override
  String get closeCustomGoal => 'कस्टम लक्ष्य बंद करें';

  @override
  String get completeAtLeast33Dhikr => 'कम से कम 33 ज़िक्र पूरे करें';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'अपने दिल को क़ुरआन-ए-पाक से जोड़ें।';

  @override
  String get continueReading => 'पढ़ना जारी रखें';

  @override
  String get countsPerRound => 'हर राउंड में गिनती';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'बेहतरीन कारीगरी वाले रूहानी नगीनों से अपना कलेक्शन सजाएँ।';

  @override
  String get current => 'मौजूदा';

  @override
  String get current2 => 'मौजूदा';

  @override
  String get currentLocationToMecca => 'मौजूदा जगह से मक्का तक';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'नए मोड के लिए मौजूदा प्रगति रीसेट हो जाएगी।';

  @override
  String get currentStreak => 'मौजूदा स्ट्रीक';

  @override
  String get custom => 'कस्टम';

  @override
  String get customDhikr => 'अपना ज़िक्र';

  @override
  String get customGoal => 'कस्टम लक्ष्य';

  @override
  String get customPrayerSounds => 'नमाज़ की कस्टम आवाज़ें';

  @override
  String get dailyGoal => 'रोज़ाना का लक्ष्य';

  @override
  String get dailyQuests => 'रोज़ाना के मिशन';

  @override
  String get dailyQuranReminder => 'रोज़ाना क़ुरआन रिमाइंडर';

  @override
  String get dailyReminders => 'रोज़ाना रिमाइंडर';

  @override
  String get dailyTasbih => 'रोज़ाना तस्बीह';

  @override
  String get dark => 'डार्क';

  @override
  String get dawn => 'सहर';

  @override
  String get debug => 'डीबग';

  @override
  String get dhikr => 'ज़िक्र';

  @override
  String get dhikrActivity => 'ज़िक्र गतिविधि';

  @override
  String get dhuAlHijjah => 'ज़िल-हिज्जा';

  @override
  String get dhuAlQadah => 'ज़िल-क़ादा';

  @override
  String get dhuhr => 'ज़ुहर';

  @override
  String get direction => 'दिशा';

  @override
  String get disableBatteryOptimization => 'बैटरी ऑप्टिमाइज़ेशन बंद करें';

  @override
  String get disableOptimization => 'ऑप्टिमाइज़ेशन बंद करें';

  @override
  String get distance => 'दूरी';

  @override
  String get e => 'पू';

  @override
  String get eGHasbunallah => 'मसलन हस्बुनल्लाह';

  @override
  String get east => 'पूर्व';

  @override
  String get enableAutoStart => 'ऑटो-स्टार्ट चालू करें';

  @override
  String get enableNotifications => 'नोटिफ़िकेशन चालू करें';

  @override
  String get notificationsEnabled => 'सूचनाएँ चालू हैं';

  @override
  String get enableReminders => 'रिमाइंडर चालू करें';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get enterYourName => 'अपना नाम लिखें';

  @override
  String get equipped => 'इस्तेमाल में';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'बेहतर क़ुरआन तजरबे के लिए हर ज़रूरी चीज़।';

  @override
  String get fajr => 'फ़ज्र';

  @override
  String get feedback => 'फ़ीडबैक';

  @override
  String get first => 'पहला';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'सबसे सही नतीजों के लिए फ़ोन को समतल और चुम्बकीय चीज़ों से दूर रखें।';

  @override
  String get free => 'मुफ़्त';

  @override
  String get fullBundle => 'पूरा बंडल';

  @override
  String get getAnAdFreeExperienceForever =>
      'हमेशा के लिए विज्ञापन-मुक्त तजरबा पाएँ';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'पढ़ने की याद पाएँ और पाबंदी बनाए रखें।';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get gloryAndPraiseBeToAllah =>
      'अल्लाह पाक है और सारी तारीफ़ उसी के लिए है';

  @override
  String get gloryBeToAllah => 'अल्लाह पाक है';

  @override
  String get gloryBeToAllahTheMagnificent => 'अल्लाह पाक है, जो अज़मत वाला है';

  @override
  String get goToHome => 'होम पर जाएँ';

  @override
  String get goldenEngraved => 'सुनहरी नक़्क़ाशी';

  @override
  String get greenJade => 'हरा जेड';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'हनोई, वियतनाम';

  @override
  String get haptic => 'कंपन';

  @override
  String get hasanatHub => 'हसनात केंद्र';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'हस्बियल्लाहु ला इलाहा इल्ला हुवा';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'होम';

  @override
  String get howYourDataIsHandled => 'आपका डेटा कैसे इस्तेमाल होता है';

  @override
  String get iSeekForgivenessFromAllah => 'मैं अल्लाह से मग़फ़िरत माँगता हूँ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'मैं मरदूद शैतान से अल्लाह की पनाह माँगता हूँ';

  @override
  String get immediateAlerts => 'फ़ौरन अलर्ट';

  @override
  String get inTheNameOfAllah => 'अल्लाह के नाम से';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'बेशक हम अल्लाह के हैं और उसी की तरफ़ लौटना है';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'इन्ना लिल्लाहि व इन्ना इलैहि राजिऊन';

  @override
  String get isha => 'इशा';

  @override
  String get jumadaAlAwwal => 'जमादी-उल-अव्वल';

  @override
  String get jumadaAlThani => 'जमादी-उस-सानी';

  @override
  String get juz => 'जुज़';

  @override
  String get juz2 => 'जुज़';

  @override
  String get keepAdhanAlarmsReliable => 'अज़ान अलार्म भरोसेमंद बनाए रखें';

  @override
  String get keepItUpYouReDoingGreat =>
      'इसी तरह जारी रखें! आप बहुत अच्छा कर रहे हैं।';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'ऐप बंद होने पर भी अज़ान भरोसेमंद रखें।';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'ला हौला वला क़ुव्वता इल्ला बिल्लाह';

  @override
  String get laIlahaIllallah => 'ला इलाहा इल्लल्लाह';

  @override
  String get language => 'भाषा';

  @override
  String get lapisLazuli => 'लाजवर्द';

  @override
  String get last7Days => 'पिछले 7 दिन';

  @override
  String get later => 'बाद में';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'आइए क़ुरआन के साथ आपका ख़ूबसूरत सफ़र शुरू करें।';

  @override
  String get letSPersonalizeYourExperience =>
      'आइए आपका तजरबा\nआपके मुताबिक़ बनाएँ';

  @override
  String get light => 'लाइट';

  @override
  String get lightMode => 'लाइट मोड';

  @override
  String get listenToOrReadAnyAyahToday => 'आज कोई भी आयत सुनें या पढ़ें';

  @override
  String get locating => 'जगह पता की जा रही है...';

  @override
  String get location => 'लोकेशन';

  @override
  String get locationPermissionsAreDenied => 'लोकेशन की अनुमति नहीं दी गई';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'लोकेशन की अनुमति हमेशा के लिए बंद कर दी गई है।';

  @override
  String get locationServicesAreDisabled => 'लोकेशन सेवाएँ बंद हैं।';

  @override
  String get longestStreak => 'सबसे लंबी स्ट्रीक';

  @override
  String get maghrib => 'मग़रिब';

  @override
  String get maybeLater => 'फिर कभी';

  @override
  String get meccaSaudiArabia => 'मक्का, सऊदी अरब';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'ऐ मेरे रब, माफ़ फ़रमा और रहम फ़रमा';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'ऐ मेरे रब, तू जो भलाई नाज़िल करे मैं उसका मोहताज हूँ';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'ऐ मेरे रब, मेरे इल्म में इज़ाफ़ा फ़रमा';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'ऐ मेरे रब, आसान फ़रमा और मुश्किल न फ़रमा';

  @override
  String get n => 'उ';

  @override
  String get nameOptional => 'नाम (वैकल्पिक)';

  @override
  String get next => 'अगला';

  @override
  String get nextDhikr => 'अगला ज़िक्र';

  @override
  String get nextPrayer => 'अगली नमाज़';

  @override
  String get night => 'रात';

  @override
  String get nightEmeraldInterface => 'गहरा एमराल्ड इंटरफ़ेस';

  @override
  String get noBookmarksYet => 'अभी कोई बुकमार्क नहीं';

  @override
  String get noon => 'दोपहर';

  @override
  String get north => 'उत्तर';

  @override
  String get northeast => 'उत्तर-पूर्व';

  @override
  String get northwest => 'उत्तर-पश्चिम';

  @override
  String get notificationsAlarm => 'नोटिफ़िकेशन और अलार्म';

  @override
  String get notificationsForPrayerTimes => 'नमाज़ के अवक़ात के नोटिफ़िकेशन';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'ऐ अल्लाह, मुहम्मद पर दरूद भेज';

  @override
  String get oEverLivingOSustainer => 'ऐ ज़िंदा रहने वाले, ऐ क़ायम रखने वाले';

  @override
  String get openAutoStart => 'ऑटो-स्टार्ट खोलें';

  @override
  String get optimizeAdhanPerformance => 'अज़ान की परफ़ॉर्मेंस बेहतर करें';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'ऐ हमारे रब, हमें दुनिया में भलाई अता फ़रमा';

  @override
  String get page => 'पेज';

  @override
  String get pearl => 'मोती';

  @override
  String get personalizeYourAdhanNotifications =>
      'अज़ान के नोटिफ़िकेशन अपने मुताबिक़ बनाएँ';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'सारी तारीफ़ अल्लाह के लिए है, जो सारे जहानों का रब है';

  @override
  String get prayerAlarms => 'नमाज़ के अलार्म';

  @override
  String get prayerSchedule => 'नमाज़ का शेड्यूल';

  @override
  String get prayerTimeNotifications => 'नमाज़ के वक़्त के नोटिफ़िकेशन';

  @override
  String get prayerTimesAreLoading => 'नमाज़ के अवक़ात लोड हो रहे हैं';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'नमाज़ के अवक़ात, क़िबला, क़ुरआन की तिलावत और तस्बीह — सब एक रोज़ाना साथी में।';

  @override
  String get prayerQuranQibla => 'नमाज़ • क़ुरआन • क़िबला';

  @override
  String get premiumThemes => 'प्रीमियम थीम';

  @override
  String get preparingYourSpiritualJourney =>
      'आपका रूहानी सफ़र तैयार किया जा रहा है...';

  @override
  String get previousDhikr => 'पिछला ज़िक्र';

  @override
  String get privacyChoices => 'गोपनीयता विकल्प';

  @override
  String get privacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get qibla => 'क़िबला';

  @override
  String get qiblaFinder => 'क़िबला फ़ाइंडर';

  @override
  String get qiblaMap => 'क़िबला नक्शा';

  @override
  String get quran => 'क़ुरआन';

  @override
  String get quranPlayback => 'क़ुरआन प्लेबैक';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro नमाज़ के अवक़ात, क़िबला, क़ुरआन की तिलावत और तस्बीह को एक आसान रोज़ाना साथी में लाता है।';

  @override
  String get quranProPreferences => 'Quran Pro की सेटिंग्स';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro ऑनबोर्डिंग और प्रगति से जुड़ी सेटिंग्स इसी डिवाइस पर सेव करता है। स्थिरता और क्वालिटी बेहतर करने के लिए एनालिटिक्स इस्तेमाल हो सकता है।';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro आपकी तस्बीह की प्रगति इसी डिवाइस पर सेव करता है। ऐप की स्थिरता और क्वालिटी बेहतर करने के लिए एनालिटिक्स इस्तेमाल हो सकता है।';

  @override
  String get quranRecitation => 'क़ुरआन की तिलावत';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'रब्बना आतिना फ़िद-दुनिया हसनह';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'रब्बि इन्नी लिमा अंज़ल्ता इलय्या मिन ख़ैरिन फ़क़ीर';

  @override
  String get rabbiYassirWaLaTuassir => 'रब्बि यस्सिर वला तुअस्सिर';

  @override
  String get rabbiZidniIlma => 'रब्बि ज़िदनी इल्मा';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'रब्बिग़्फ़िर वरहम व अन्ता ख़ैरुर राहिमीन';

  @override
  String get rabiAlAwwal => 'रबीउल अव्वल';

  @override
  String get rabiAlThani => 'रबीउस सानी';

  @override
  String get rateApp => 'ऐप को रेटिंग दें';

  @override
  String get rateQuranPro => 'Quran Pro को रेटिंग दें';

  @override
  String get readListen => 'पढ़ें और सुनें';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'ख़ूबसूरत तिलावत के साथ क़ुरआन पढ़ें।';

  @override
  String get recent => 'हाल ही में';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo और Huawei के लिए सुझाया गया';

  @override
  String get redCarnelian => 'लाल अक़ीक़';

  @override
  String get remindMeAt => 'इस वक़्त याद दिलाएँ';

  @override
  String get removeAds => 'विज्ञापन हटाएँ';

  @override
  String get requestingLocationPermission =>
      'लोकेशन की अनुमति माँगी जा रही है...';

  @override
  String get reset => 'रीसेट';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get returnToCompass => 'कम्पास पर वापस जाएँ';

  @override
  String get s => 'द';

  @override
  String get save => 'सहेजें';

  @override
  String get saveGoal => 'लक्ष्य सेव करें';

  @override
  String get searchSurahNumberArabic => 'सूरह, नंबर, अरबी खोजें...';

  @override
  String get searchSurah => 'सूरह खोजें...';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get selectTheThemeYouLike => 'अपनी पसंद की थीम चुनें';

  @override
  String get selectYourBead => 'अपना दाना चुनें';

  @override
  String get shop => 'दुकान';

  @override
  String get shopCustomization => 'शॉप और कस्टमाइज़ेशन';

  @override
  String get sound => 'आवाज़';

  @override
  String get south => 'दक्षिण';

  @override
  String get southeast => 'दक्षिण-पूर्व';

  @override
  String get southwest => 'दक्षिण-पश्चिम';

  @override
  String get specialOccasionsAndMore => 'ख़ास मौक़े और बहुत कुछ';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'प्रोडक्शन लिस्टिंग तैयार होने पर स्टोर रेटिंग जोड़ दी जाएगी।';

  @override
  String get subhanallahiWaBihamdihi => 'सुब्हानल्लाहि व बिहम्दिही';

  @override
  String get subhanallahilAzim => 'सुब्हानल्लाहिल अज़ीम';

  @override
  String get sunset => 'ग़ुरूब';

  @override
  String get supportQuranProOnTheStore => 'स्टोर पर Quran Pro का साथ दें';

  @override
  String get surah => 'सूरह';

  @override
  String get tasbih => 'तस्बीह';

  @override
  String get tasbihSettings => 'तस्बीह सेटिंग्स';

  @override
  String get tellUsWhatToImprove => 'बताइए क्या बेहतर करें';

  @override
  String get termsOfUse => 'इस्तेमाल की शर्तें';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro इस्तेमाल करने के लिए शुक्रिया। प्रोडक्शन स्टोर लिस्टिंग तैयार होने पर स्टोर रेटिंग जोड़ दी जाएगी।';

  @override
  String get thereIsNoDeityExceptAllah => 'अल्लाह के सिवा कोई माबूद नहीं';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'अल्लाह के सिवा न कोई ज़ोर है न ताक़त';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'इससे हम रिमाइंडर आपके मुताबिक़ बनाते हैं और आपकी प्रगति ट्रैक करते हैं।';

  @override
  String get tigerSEye => 'बाघ की आँख';

  @override
  String get today => 'आज';

  @override
  String get total => 'कुल';

  @override
  String get totalHasanat => 'कुल हसनात';

  @override
  String get trackProgress => 'प्रगति ट्रैक करें';

  @override
  String get trackYourReadingAndAchievements =>
      'अपनी तिलावत और उपलब्धियाँ ट्रैक करें।';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String get undo => 'वापस लें';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'ऐप की सभी थीम और कस्टमाइज़ेशन अनलॉक करें';

  @override
  String get usageGuidelines => 'इस्तेमाल के दिशानिर्देश';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro को अदब के साथ निजी इबादत, सीखने और रोज़ाना इस्लामी अमल के लिए इस्तेमाल करें।';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get w => 'प';

  @override
  String get welcome => 'स्वागत है';

  @override
  String get west => 'पश्चिम';

  @override
  String get yaHayyuYaQayyum => 'या हय्यु या क़य्यूम';

  @override
  String get youReAllSet => 'सब तैयार है!';

  @override
  String get yourProgress => 'आपकी प्रगति';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get amethyst => 'जामुनिया';

  @override
  String get indonesian => 'इंडोनेशियाई';

  @override
  String get turkish => 'तुर्की';

  @override
  String get vietnamese => 'वियतनामी';

  @override
  String get turquoise => 'फ़िरोज़ा';

  @override
  String get wood => 'लकड़ी';

  @override
  String get left => 'शेष';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'अपनी होम स्क्रीन पर प्रेरित रहें।';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get rounds => 'राउंड';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'नमाज़ रिमाइंडर और फ़ुल-स्क्रीन अलार्म';

  @override
  String get holyMessage => 'दैनिक रिमाइंडर';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'ऐप की सभी सेटिंग्स एक ही जगह';

  @override
  String get aboutQuranProDescription =>
      'नमाज़ के समय, क़िबला, क़ुरान पढ़ना और तस्बीह एक दैनिक साथी में।';

  @override
  String get feedbackDescription =>
      'support@quranpro.app पर फ़ीडबैक भेजें। आपके सुझाव नमाज़, क़ुरान, क़िबला और तस्बीह को बेहतर बनाने में मदद करते हैं।';

  @override
  String get stopAudio => 'ऑडियो रोकें';

  @override
  String get previousAyah => 'पिछली आयत';

  @override
  String get nextAyah => 'अगली आयत';

  @override
  String get reminderRing => 'आवाज़ चालू';

  @override
  String get reminderVibrate => 'सिर्फ़ वाइब्रेट';

  @override
  String get reminderSilent => 'बंद';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get unlimited => 'असीमित';

  @override
  String get skip => 'छोड़ें';

  @override
  String get productUnavailableFriendly =>
      'यह आइटम अभी उपलब्ध नहीं है। कृपया बाद में फिर कोशिश करें।';

  @override
  String get restorePurchases => 'खरीदारी बहाल करें';

  @override
  String get calibratingCompass =>
      'कैलिब्रेट हो रहा है… अपने फ़ोन को 8 के आकार में घुमाएँ';

  @override
  String get estimatedLocation => 'अनुमानित स्थान';

  @override
  String get exploreMore => 'खोजें';

  @override
  String get dailyToolkit => 'दैनिक इस्लामी टूलकिट';

  @override
  String get toolkitMore => 'और देखें';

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
  String get namesOfAllah => 'अल्लाह के 99 नाम';

  @override
  String get asmaUlHusna => 'अस्मा उल-हुस्ना';

  @override
  String get searchNames => 'नाम या अर्थ खोजें';

  @override
  String get noNamesFound => 'कोई नाम नहीं मिला';

  @override
  String get islamicCalendar => 'इस्लामी कैलेंडर';

  @override
  String get hijriCalendarSubtitle => 'हिजरी तिथियाँ और इस्लामी आयोजन';

  @override
  String get upcomingIslamicEvents => 'आने वाले आयोजन';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन में',
      one: 'कल',
      zero: 'आज',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'इस्लामी नववर्ष';

  @override
  String get eventAshura => 'आशूरा का दिन';

  @override
  String get eventMawlid => 'मौलिद अन-नबी';

  @override
  String get eventIsraMiraj => 'इसरा और मेराज';

  @override
  String get eventMidShaban => 'मध्य शाबान';

  @override
  String get eventRamadanStart => 'रमज़ान की शुरुआत';

  @override
  String get eventLaylatAlQadr => 'लैलतुल क़द्र';

  @override
  String get eventEidAlFitr => 'ईद-उल-फ़ित्र';

  @override
  String get eventArafah => 'अरफ़ा का दिन';

  @override
  String get eventEidAlAdha => 'ईद-उल-अज़हा';

  @override
  String get hijriDateNote =>
      'हिजरी तिथियाँ गणना से (उम्म अल-क़ुरा) निकाली जाती हैं और आपके स्थानीय चाँद दिखने से एक दिन का अंतर हो सकता है।';

  @override
  String get calendarHijri => 'हिजरी';

  @override
  String get calendarGregorian => 'ग्रेगोरियन';

  @override
  String get holyMessageText1 =>
      'तुम में सबसे अच्छे वे हैं जिनका आचरण और चरित्र सबसे अच्छा है। (सहीह बुख़ारी)';

  @override
  String get holyMessageText2 =>
      'अल्लाह तुम्हारी सूरतों और धन-संपत्ति को नहीं देखता, बल्कि वह तुम्हारे दिलों और तुम्हारे कर्मों को देखता है। (मुस्लिम)';

  @override
  String get holyMessageText3 =>
      'अल्लाह को सबसे प्रिय कर्म वे हैं जो सबसे निरंतर हों, चाहे छोटे ही क्यों न हों। (बुख़ारी)';

  @override
  String get holyMessageText4 =>
      'नरमी ईमान की निशानी है, और जो नरम नहीं उसमें ईमान नहीं। (मुस्लिम)';

  @override
  String get holyMessageText5 => 'अच्छी बात कहो या चुप रहो। (बुख़ारी)';

  @override
  String get aboutTagline =>
      'नमाज़, क़ुरान और अल्लाह की याद के लिए आपका दैनिक साथी।';

  @override
  String get aboutFeaturesTitle => 'अंदर क्या है';

  @override
  String get aboutFeaturePrayerTitle => 'नमाज़ के समय और अज़ान';

  @override
  String get aboutFeaturePrayerBody =>
      'आपकी लोकेशन के सटीक समय, फ़ुल-स्क्रीन अज़ान अलार्म के साथ।';

  @override
  String get aboutFeatureQiblaTitle => 'क़िबले की दिशा';

  @override
  String get aboutFeatureQiblaBody =>
      'आप जहाँ भी हों, काबा की ओर इशारा करने वाला कम्पास।';

  @override
  String get aboutFeatureQuranTitle => 'क़ुरान पढ़ें';

  @override
  String get aboutFeatureQuranBody =>
      'सभी 114 सूरतें, जहाँ छोड़ा था वहीं से शुरू करने के लिए बुकमार्क के साथ।';

  @override
  String get aboutFeatureTasbihTitle => 'डिजिटल तस्बीह';

  @override
  String get aboutFeatureTasbihBody => 'एक ही टैप से अपना ज़िक्र गिनें।';

  @override
  String get aboutFeatureNamesTitle => '99 नाम और इस्लामी कैलेंडर';

  @override
  String get aboutFeatureNamesBody =>
      'अस्मा उल-हुस्ना, हिजरी तिथियाँ और इस्लामी त्योहार।';

  @override
  String get aboutFeatureReminderTitle => 'दैनिक रिमाइंडर और स्ट्रीक';

  @override
  String get aboutFeatureReminderBody =>
      'रोज़ एक हदीस और नियमित रहने में मदद करने वाली स्ट्रीक।';

  @override
  String get prayerTracker => 'नमाज़ ट्रैकर';

  @override
  String get prayerTrackerSubtitle => 'नमाज़ पढ़ने के बाद चिह्नित करें';

  @override
  String prayedToday(int count) {
    return 'आज $count/5 नमाज़ें पढ़ीं';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer को पढ़ी हुई चिह्नित करें';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer का समय अभी शुरू नहीं हुआ';
  }

  @override
  String get tapTimelineToMark =>
      'चिह्नित करने के लिए नमाज़ के समय पर टैप करें';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer पढ़ी हुई चिह्नित (+10 हसनात)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन की स्ट्रीक',
      one: '1 दिन की स्ट्रीक',
      zero: 'अभी कोई स्ट्रीक नहीं',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'पूर्णता';

  @override
  String get totalPrayersLogged => 'दर्ज की गई नमाज़ें';

  @override
  String get todayPrayers => 'आज';

  @override
  String get fullDayStreakHint =>
      'स्ट्रीक में वे दिन गिने जाते हैं जिनमें पाँचों नमाज़ें चिह्नित हों।';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'विज्ञापनों के बिना अपनी इबादत पर पूरा ध्यान दें।';

  @override
  String get paywallChoosePlan => 'अपना प्लान चुनें';

  @override
  String paywallContinue(String price) {
    return 'जारी रखें · $price';
  }

  @override
  String get paywallOneTimeNote => 'एक बार का भुगतान। सब्सक्रिप्शन नहीं।';

  @override
  String get paywallBenefitNoAds => 'किसी भी स्क्रीन पर विज्ञापन नहीं';

  @override
  String get paywallBenefitFocus =>
      'बिना रुकावट क़ुरान पढ़ें और नमाज़ अदा करें';

  @override
  String get paywallBenefitLifetime => 'एक बार भुगतान करें, हमेशा के लिए रखें';

  @override
  String get paywallBenefitSupport => 'Quran Pro के भावी अपडेट का समर्थन करें';

  @override
  String get paywallLifetime => 'आजीवन';

  @override
  String get periodModeTitle => 'मासिक धर्म मोड';

  @override
  String get periodModeOff =>
      'जिन दिनों आप नमाज़ नहीं पढ़तीं, उन दिनों ट्रैकिंग रोक दें। आपकी स्ट्रीक बनी रहती है।';

  @override
  String periodModeOn(String date) {
    return '$date से चालू। ये दिन आपकी स्ट्रीक नहीं तोड़ते।';
  }

  @override
  String get periodExcusedDay => 'छूट';

  @override
  String get periodLongPressHint =>
      'किसी तारीख़ को छूट के दिन के रूप में चिह्नित करने के लिए देर तक दबाएँ।';

  @override
  String get fridayReminderTitle => 'जुमुआ मुबारक';

  @override
  String get fridayReminderBody =>
      'आज जुमा है: जुमुआ की तैयारी करें और सूरह अल-कहफ़ पढ़ें।';

  @override
  String get fridayReminderSetting => 'जुमा रिमाइंडर';

  @override
  String get fridayReminderSettingSubtitle =>
      'जुमुआ और सूरह अल-कहफ़, शुक्रवार 10:00';

  @override
  String get azkarMorning => 'सुबह के अज़कार';

  @override
  String get azkarEvening => 'शाम के अज़कार';

  @override
  String get azkarMorningReminderBody =>
      'अपने दिन की शुरुआत सुबह के ज़िक्र से करें।';

  @override
  String get azkarEveningReminderBody => 'शाम के ज़िक्र का समय हो गया है।';

  @override
  String get azkarReminderSetting => 'अज़कार रिमाइंडर';

  @override
  String get azkarReminderSettingSubtitle => 'सुबह 7:00 और शाम 17:00';

  @override
  String get islamicRemindersChannel => 'इस्लामी रिमाइंडर';

  @override
  String get addHomeWidget => 'होम स्क्रीन विजेट जोड़ें';

  @override
  String get addHomeWidgetSubtitle => 'अगली नमाज़ और काउंटडाउन एक नज़र में';

  @override
  String get addHomeWidgetUnsupported =>
      'आपका लॉन्चर ऐप से विजेट नहीं जोड़ सकता। होम स्क्रीन को देर तक दबाएँ, विजेट खोलें और Quran Pro चुनें।';

  @override
  String get countdownNotification => 'नोटिफ़िकेशन में काउंटडाउन';

  @override
  String get countdownNotificationSubtitle =>
      'अगली नमाज़ और बचा हुआ समय नोटिफ़िकेशन बार में रखें';

  @override
  String get azkarTitle => 'दुआएँ और अज़कार';

  @override
  String get azkarSubtitle => 'हिस्न अल-मुस्लिम से दैनिक ज़िक्र';

  @override
  String azkarCount(int count) {
    return '$count अज़कार';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× दोहराएँ';
  }

  @override
  String get azkarTapToCount => 'गिनने के लिए कार्ड पर टैप करें';

  @override
  String get azkarDone => 'पूरा हुआ';

  @override
  String get azkarAllDone => 'सब पूरा हुआ। अल्लाह आपसे क़बूल फ़रमाए।';

  @override
  String get azkarReset => 'फिर से शुरू करें';

  @override
  String azkarSource(String source) {
    return 'स्रोत: $source';
  }

  @override
  String get azkarCatMorning => 'सुबह';

  @override
  String get azkarCatEvening => 'शाम';

  @override
  String get azkarCatAfterPrayer => 'नमाज़ के बाद';

  @override
  String get azkarCatSleep => 'सोने से पहले';

  @override
  String get azkarCatWaking => 'जागते समय';

  @override
  String get azkarCatAdhan => 'अज़ान';

  @override
  String get azkarCatWudu => 'वुज़ू';

  @override
  String get azkarCatMosque => 'मस्जिद';

  @override
  String get azkarCatHome => 'घर से निकलना और घर में आना';

  @override
  String get azkarCatFood => 'खाना खाते समय';

  @override
  String get azkarCatTravel => 'सफ़र';

  @override
  String get azkarCatDistress => 'चिंता और परेशानी';

  @override
  String get azkarCatForgiveness => 'माफ़ी माँगना';

  @override
  String get azkarCatPraise => 'अल्लाह की तस्बीह';

  @override
  String get widgetPromptTitle => 'आपकी होम स्क्रीन पर नमाज़ के समय';

  @override
  String get widgetPromptBody =>
      'ऐप खोले बिना अगली नमाज़ और लाइव काउंटडाउन देखें।';

  @override
  String get widgetPromptAdd => 'विजेट जोड़ें';

  @override
  String get widgetPromptLater => 'शायद बाद में';

  @override
  String get khatmTitle => 'ख़त्म प्लानर';

  @override
  String get khatmSubtitle => 'पूरा क़ुरान समय पर ख़त्म करें';

  @override
  String get khatmChoosePlan => 'क़ुरान ख़त्म करें';

  @override
  String khatmDays(int days) {
    return '$days दिन में';
  }

  @override
  String get khatmStart => 'प्लान शुरू करें';

  @override
  String get khatmToday => 'आज की तिलावत';

  @override
  String khatmPages(int from, int to) {
    return 'पन्ने $from – $to';
  }

  @override
  String get khatmMarkDone => 'मैंने आज का हिस्सा पढ़ लिया';

  @override
  String get khatmTodayDone => 'आज का हिस्सा पूरा हुआ';

  @override
  String khatmProgress(int page) {
    return '$page / 604 पन्ने';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days दिन बाकी';
  }

  @override
  String get khatmCurrentPage => 'पढ़े गए पन्ने';

  @override
  String get khatmFinished => 'आपने क़ुरान ख़त्म कर लिया! अल्लाह क़बूल फ़रमाए।';

  @override
  String get khatmStartAgain => 'नया ख़त्म शुरू करें';

  @override
  String khatmCompleted(int count) {
    return 'पूरे किए गए ख़त्म: $count';
  }

  @override
  String get khatmChangePlan => 'प्लान बदलें';

  @override
  String get qadaTitle => 'क़ज़ा नमाज़ें';

  @override
  String get qadaSubtitle => 'छूटी हुई नमाज़ों को अदा करने के लिए ट्रैक करें';

  @override
  String qadaOwedTotal(int count) {
    return '$count नमाज़ें अदा करनी हैं';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count अदा कीं';
  }

  @override
  String get qadaMakeUp => 'एक अदा की';

  @override
  String get qadaEstimate => 'छूटे हुए दिन जोड़ें';

  @override
  String get qadaEstimateHint => 'हर दिन की हर नमाज़ में से एक जोड़ता है';

  @override
  String get qadaDaysField => 'दिन';

  @override
  String get qadaAdd => 'जोड़ें';

  @override
  String khatmPerDay(int pages) {
    return 'लगभग $pages पन्ने प्रतिदिन';
  }

  @override
  String get zakatTitle => 'ज़कात कैलकुलेटर';

  @override
  String get zakatSubtitle => 'निसाब से ऊपर की बचत का 2.5%';

  @override
  String get zakatAssets => 'आपके पास क्या है';

  @override
  String get zakatCash => 'नक़द और बैंक बैलेंस';

  @override
  String get zakatGoldGrams => 'सोना (ग्राम)';

  @override
  String get zakatSilverGrams => 'चाँदी (ग्राम)';

  @override
  String get zakatInvestments => 'निवेश और व्यापारिक माल';

  @override
  String get zakatReceivables => 'आपको मिलने वाली रकम';

  @override
  String get zakatDebts => 'अभी देय कर्ज़';

  @override
  String get zakatPrices => 'आज के भाव (प्रति ग्राम)';

  @override
  String get zakatGoldPrice => 'सोने का भाव';

  @override
  String get zakatSilverPrice => 'चाँदी का भाव';

  @override
  String get zakatNisabBasis => 'निसाब का आधार';

  @override
  String get zakatGoldNisab => 'सोना (85 ग्राम)';

  @override
  String get zakatSilverNisab => 'चाँदी (595 ग्राम)';

  @override
  String get zakatNetWealth => 'ज़कात योग्य संपत्ति';

  @override
  String get zakatNisab => 'निसाब';

  @override
  String get zakatDue => 'देय ज़कात';

  @override
  String get zakatBelowNisab => 'निसाब से कम: कोई ज़कात वाजिब नहीं।';

  @override
  String get zakatNeedPrice =>
      'निसाब निकालने के लिए सोने या चाँदी का भाव दर्ज करें।';

  @override
  String get zakatDisclaimer =>
      'ज़कात उस संपत्ति पर वाजिब है जो पूरे एक चंद्र वर्ष तक रखी गई हो। विशेष मामलों में किसी आलिम से पूछें।';

  @override
  String get ramadanTitle => 'रमज़ान';

  @override
  String get ramadanSubtitle => 'सहरी, इफ़्तार और आपके रोज़े';

  @override
  String ramadanDaysUntil(int days) {
    return 'रमज़ान में $days दिन बाकी';
  }

  @override
  String ramadanDayOf(int day) {
    return 'रमज़ान का दिन $day';
  }

  @override
  String get ramadanSuhoorEnds => 'सहरी खत्म होती है';

  @override
  String get ramadanIftar => 'इफ़्तार';

  @override
  String get ramadanUntilIftar => 'इफ़्तार तक';

  @override
  String get ramadanUntilSuhoor => 'सहरी खत्म होने तक';

  @override
  String get ramadanFastLog => 'मेरे रोज़े';

  @override
  String ramadanFastCount(int count, int total) {
    return '$total में से $count दिन रोज़े';
  }

  @override
  String get ramadanFastHint =>
      'रोज़ा चिह्नित करने के लिए किसी दिन पर टैप करें।';

  @override
  String get ramadanSuhoorReminder => 'सहरी रिमाइंडर';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'रमज़ान में फ़ज्र से 45 मिनट पहले';

  @override
  String get ramadanSuhoorNotificationTitle => 'सहरी का समय';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'फ़ज्र $time बजे है। उससे पहले खा-पी लें।';
  }

  @override
  String get ramadanNeedLocation =>
      'सहरी और इफ़्तार के लिए नमाज़ के समय ज़रूरी हैं।';

  @override
  String get ramadanDuaIftar => 'इफ़्तार की दुआ';

  @override
  String get azkarCatIftar => 'रोज़ा खोलना';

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
  String get verseOfTheDay => 'आज की आयत';

  @override
  String get shortcutsNow => 'अभी के लिए';

  @override
  String get shortcutKhatmToday => 'आज की क़ुरान तिलावत';

  @override
  String get shortcutStartKhatm => 'ख़त्म की योजना बनाएँ';

  @override
  String get hifzTitle => 'याद करें';

  @override
  String get hifzSubtitle => 'आयतों को तब तक दोहराएँ जब तक वे याद न हो जाएँ';

  @override
  String hifzRange(int from, int to) {
    return 'आयतें $from – $to';
  }

  @override
  String get hifzRepeatEach => 'हर आयत दोहराएँ';

  @override
  String get hifzRounds => 'पूरी सीमा दोहराएँ';

  @override
  String get hifzEndless => 'जब तक मैं रोकूँ';

  @override
  String get hifzHideText => 'अरबी पाठ छिपाएँ';

  @override
  String get hifzHideTextHint => 'खुद को जाँचने के लिए आयत पर टैप करें';

  @override
  String get hifzStart => 'याद करना शुरू करें';

  @override
  String get hifzStop => 'रोकें';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'आयत $ayah · $rep/$reps · राउंड $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'वुज़ू और नमाज़ गाइड';

  @override
  String get guideSubtitle => 'क़दम-दर-क़दम';

  @override
  String get guideWudu => 'वुज़ू';

  @override
  String get guideSalah => 'नमाज़';

  @override
  String get guideNote =>
      'आम सुन्नी तरीक़े पर आधारित। कुछ बातें मसलकों में अलग हैं; जो आपको सिखाया गया है उसी पर चलें।';

  @override
  String guideStep(int n) {
    return 'चरण $n';
  }

  @override
  String get wudu1T => 'नीयत और बिस्मिल्लाह';

  @override
  String get wudu1B => 'दिल में वुज़ू की नीयत करें, फिर बिस्मिल्लाह कहें।';

  @override
  String get wudu2T => 'हाथ धोना';

  @override
  String get wudu2B => 'दोनों हाथ कलाई तक तीन बार धोएँ, उँगलियों के बीच भी।';

  @override
  String get wudu3T => 'कुल्ली करना';

  @override
  String get wudu3B => 'मुँह में पानी लें, घुमाएँ और थूक दें, तीन बार।';

  @override
  String get wudu4T => 'नाक में पानी डालना';

  @override
  String get wudu4B =>
      'दाएँ हाथ से नाक में पानी चढ़ाएँ और बाएँ हाथ से साफ़ करें, तीन बार।';

  @override
  String get wudu5T => 'चेहरा धोना';

  @override
  String get wudu5B =>
      'पूरा चेहरा, बालों की जड़ से ठोड़ी तक और एक कान से दूसरे कान तक, तीन बार धोएँ।';

  @override
  String get wudu6T => 'बाँहें धोना';

  @override
  String get wudu6B =>
      'दाईं बाँह उँगलियों के सिरे से कोहनी समेत तीन बार धोएँ, फिर बाईं।';

  @override
  String get wudu7T => 'सिर का मसह';

  @override
  String get wudu7B =>
      'गीले हाथों से सिर पर आगे से पीछे और फिर वापस आगे हाथ फेरें, एक बार।';

  @override
  String get wudu8T => 'कानों का मसह';

  @override
  String get wudu8B =>
      'शहादत की उँगलियों से कानों का अंदरूनी हिस्सा और अँगूठों से पिछला हिस्सा पोंछें, एक बार।';

  @override
  String get wudu9T => 'पैर धोना';

  @override
  String get wudu9B =>
      'दायाँ पैर टखने समेत तीन बार धोएँ, पैर की उँगलियों के बीच भी, फिर बायाँ।';

  @override
  String get wudu10T => 'वुज़ू के बाद की दुआ';

  @override
  String get wudu10B => 'शहादत पढ़ें और अल्लाह से पाक करने की दुआ करें।';

  @override
  String get salah1T => 'क़िबले की ओर रुख़ करें';

  @override
  String get salah1B =>
      'वुज़ू के साथ क़िबले की ओर मुँह करके खड़े हों और दिल में नमाज़ की नीयत करें।';

  @override
  String get salah2T => 'तकबीर-ए-तहरीमा';

  @override
  String get salah2B => 'हाथ उठाएँ और शुरू करने के लिए अल्लाहु अकबर कहें।';

  @override
  String get salah3T => 'क़ियाम और क़िरात';

  @override
  String get salah3B =>
      'दायाँ हाथ बाएँ हाथ पर रखें। सूरह अल-फ़ातिहा पढ़ें, फिर कोई और सूरह या कुछ आयतें पढ़ें।';

  @override
  String get salah4T => 'रुकूअ';

  @override
  String get salah4B =>
      'अल्लाहु अकबर कहें और पीठ सीधी रखकर, हाथ घुटनों पर रखते हुए झुकें।';

  @override
  String get salah5T => 'रुकूअ से उठना';

  @override
  String get salah5B =>
      'पहला वाक्य कहते हुए खड़े हों, फिर सीधे खड़े होकर दूसरा वाक्य कहें।';

  @override
  String get salah6T => 'सजदा';

  @override
  String get salah6B =>
      'अल्लाहु अकबर कहें और माथे व नाक, दोनों हथेलियों, दोनों घुटनों और पैर की उँगलियों पर सजदा करें।';

  @override
  String get salah7T => 'दो सजदों के बीच बैठना';

  @override
  String get salah7B =>
      'अल्लाहु अकबर कहें, थोड़ी देर बैठें, फिर उसी तरह दूसरा सजदा करें। इससे एक रकअत पूरी होती है।';

  @override
  String get salah8T => 'तशह्हुद';

  @override
  String get salah8B => 'हर दूसरी रकअत के बाद बैठें और तशह्हुद पढ़ें।';

  @override
  String get salah9T => 'नबी ﷺ पर दुरूद';

  @override
  String get salah9B =>
      'आख़िरी बैठक में, तशह्हुद के बाद, नबी ﷺ पर दुरूद भेजें।';

  @override
  String get salah10T => 'आख़िरी सलाम';

  @override
  String get salah10B =>
      'चेहरा पहले दाएँ फिर बाएँ फेरें और हर बार अस्सलामु अलैकुम व रहमतुल्लाह कहें।';

  @override
  String get salahRakahs =>
      'फ़र्ज़ रकअतें: फ़ज्र 2 · ज़ुहर 4 · असर 4 · मग़रिब 3 · इशा 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer पूरी हुई';
  }

  @override
  String get prayerDoneAccept => 'अल्लाह आपकी नमाज़ क़ुबूल करे';

  @override
  String prayerDoneToday(int count) {
    return 'आज: $count/5 नमाज़ें';
  }

  @override
  String get prayerDoneAllFive => 'आज की पाँचों नमाज़ें पूरी हुईं!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count हसनात';
  }

  @override
  String get prayerDoneContinue => 'जारी रखें';

  @override
  String get prayerDoneDouble => 'x2 · विज्ञापन देखें';

  @override
  String get prayerDoneDoubled => 'दोगुना हुआ!';

  @override
  String get alarmStop => 'रोकें';

  @override
  String get alarmSwipeHint => 'रोकने के लिए ऊपर या नीचे स्वाइप करें';

  @override
  String get alarmOpenApp => 'ऐप खोलें';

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
  String get splashAdsNotice => 'इस कार्रवाई में विज्ञापन हो सकते हैं';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr के बाद और $asr के बाद';
  }

  @override
  String get azkarDoneToday => 'आज पूरा हुआ';

  @override
  String get skinsTitle => 'स्किन';

  @override
  String get skinsSettingsSubtitle => 'ऐप स्किन और तस्बीह के मनके';

  @override
  String get skinsTabApp => 'ऐप स्किन';

  @override
  String get skinsTabBeads => 'तस्बीह के मनके';

  @override
  String get skinEmerald => 'पन्ना हरा';

  @override
  String get skinEmeraldDesc => 'गहरा पन्ना हरा, हल्के सुनहरे रंग के साथ';

  @override
  String get skinDesert => 'रेगिस्तानी साँझ';

  @override
  String get skinDesertDesc => 'गर्म रेत, अंबर रोशनी, टीले';

  @override
  String get skinMedina => 'मदीना की रात';

  @override
  String get skinMedinaDesc => 'आधी रात का नीला, हिलाल और तारे';

  @override
  String get skinAndalus => 'अंदलुस माणिक';

  @override
  String get skinAndalusDesc => 'नेहरी मेहराबों के नीचे बरगंडी और रोज़ गोल्ड';

  @override
  String get skinIsfahan => 'इस्फ़हान की टाइलें';

  @override
  String get skinIsfahanDesc => 'आठ कोनों वाले तारों के साथ फ़िरोज़ी टाइलकारी';

  @override
  String get skinAmethyst => 'नीलम';

  @override
  String get skinAmethystDesc => 'गुँथे हुए घेरों वाली बैंगनी रात';

  @override
  String get skinOnyxGold => 'गोमेद और सोना';

  @override
  String get skinOnyxGoldDesc => 'गहरा काला, शुद्ध सुनहरी जाली और फ्रेम';

  @override
  String get skinRamadan => 'रमज़ान की रात';

  @override
  String get skinRamadanDesc => 'शाही नीला, सुनहरे फ़ानूस, गुंबद और हिलाल';

  @override
  String get beadWood => 'ऊद की लकड़ी';

  @override
  String get beadJade => 'हरा जेड';

  @override
  String get beadOnyx => 'काला गोमेद';

  @override
  String get beadLapis => 'लाजवर्द';

  @override
  String get beadCarnelian => 'लाल अक़ीक़';

  @override
  String get beadPearl => 'मोती';

  @override
  String get beadAmethyst => 'नीलम';

  @override
  String get beadTurquoise => 'फ़िरोज़ा';

  @override
  String get beadTigersEye => 'टाइगर आई';

  @override
  String get beadGolden => 'सुनहरी जालीदार';

  @override
  String get skinInUse => 'उपयोग में';

  @override
  String get skinApply => 'लागू करें';

  @override
  String get skinFree => 'मुफ़्त';

  @override
  String get skinLocked => 'लॉक';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Hasanat तक पहुँचें';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count ज़िक्र तक पहुँचें';
  }

  @override
  String get skinWatchAd => 'विज्ञापन देखें: 3 दिन आज़माएँ';

  @override
  String get skinPremiumOnly => 'केवल Premium';

  @override
  String get skinGetPremium => 'Premium के साथ हमेशा के लिए अनलॉक करें';

  @override
  String get skinAdNotReady =>
      'विज्ञापन अभी तैयार नहीं है। कृपया थोड़ी देर में फिर कोशिश करें।';

  @override
  String skinUnlockedToast(String name) {
    return '$name अनलॉक हो गया!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'आपके Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'आपका ज़िक्र: $count';
  }

  @override
  String get skinChooseBeads => 'मनके चुनें';

  @override
  String skinTrialLeft(String time) {
    return 'ट्रायल · $time शेष';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 दिन के लिए अनलॉक हुआ';
  }

  @override
  String get skinRamadanFreeHint => 'हर रमज़ान में मुफ़्त';

  @override
  String get skinsTabFrames => 'फ्रेम';

  @override
  String get frameHint => 'सूरह के शीर्षक के चारों ओर फ्रेम। सभी मुफ़्त।';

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
  String get frameNone => 'कोई फ्रेम नहीं';

  @override
  String get frameCartouche => 'कार्टूश';

  @override
  String get frameClassic => 'क्लासिक सुनहरा';

  @override
  String get frameMihrab => 'मेहराब';

  @override
  String get frameOttoman => 'उस्मानी';

  @override
  String get frameStar => 'सितारा सिरे';

  @override
  String get frameVine => 'बेल की नक़्क़ाशी';

  @override
  String get frameBeads => 'मोतियों की किनारी';

  @override
  String get frameRoyal => 'शाही ताज';

  @override
  String get notificationPermissionNeeded =>
      'यह रिमाइंडर पाने के लिए सेटिंग्स में नोटिफ़िकेशन की अनुमति दें।';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'नई थीम और मनके: 7 दिनों तक सब मुफ़्त आज़माएँ। $time शेष';
  }

  @override
  String get newBadge => 'नया';

  @override
  String get iapSuccessTitle => 'खरीदारी पूरी हुई';

  @override
  String iapSuccessBody(String product) {
    return '$product अब आपका है। ऐप का समर्थन करने के लिए धन्यवाद!';
  }

  @override
  String get iapRestoredTitle => 'खरीदारी बहाल हुई';

  @override
  String iapRestoredBody(String product) {
    return '$product इस डिवाइस पर फिर से सक्रिय है।';
  }

  @override
  String get iapFailedTitle => 'खरीदारी पूरी नहीं हो सकी';

  @override
  String get iapFailedBody =>
      'आपसे कोई शुल्क नहीं लिया गया है। अपना कनेक्शन और भुगतान विधि जाँचें, फिर दोबारा कोशिश करें।';

  @override
  String get iapUnlockSkins => 'सभी थीम और तस्बीह के मनके अनलॉक हो गए';

  @override
  String get iapChooseTheme => 'थीम चुनें';

  @override
  String get hifzGuide =>
      'याद करने के लिए यहाँ टैप करें: आयतें दोहराएँ और खुद को जाँचने के लिए टेक्स्ट छिपाएँ';

  @override
  String get gotIt => 'समझ गया';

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
  String get alarmVibrateOnly => 'इस नमाज़ के लिए सिर्फ़ वाइब्रेट';

  @override
  String get prayerAlertQuestion => 'नमाज़ के समय की सूचना कैसे दें?';

  @override
  String get prayerAlertAdhan => 'अज़ान';

  @override
  String get prayerAlertChangeLater =>
      'आप होम पर हर नमाज़ के लिए इसे बदल सकते हैं।';

  @override
  String get inviteFriends => 'दोस्तों को बुलाएँ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'जिस दिन बुलाएँ, उस दिन $points पॉइंट पाएँ';
  }

  @override
  String get inviteSheetTitle => 'दोस्तों को बुलाएँ, पॉइंट कमाएँ';

  @override
  String get inviteRewardYou => 'आप, दिन में एक बार';

  @override
  String get inviteRewardFriend => 'आपका दोस्त, इंस्टॉल करने पर';

  @override
  String get inviteDoneToday => 'आज मिल गया, कल फिर आएँ';

  @override
  String get inviteSheetBody =>
      'Quran Pro शेयर करें ताकि आपके दोस्तों की कोई नमाज़ न छूटे। पॉइंट से थीम और तस्बीह के दाने अनलॉक होते हैं।';

  @override
  String get inviteShareButton => 'न्योता लिंक शेयर करें';

  @override
  String inviteShareMessage(int points, String link) {
    return 'अस्सलामु अलैकुम! मैं अज़ान, क़िबला और क़ुरआन के साथ नमाज़ के वक़्त के लिए Quran Pro इस्तेमाल करता हूँ। मेरे लिंक से इंस्टॉल करें और $points मुफ़्त पॉइंट पाएँ: $link';
  }

  @override
  String get inviteWelcomeTitle => 'आपके दोस्त की ओर से स्वागत तोहफ़ा';

  @override
  String get pointsTaskInvite => 'एक दोस्त को बुलाएँ';

  @override
  String get appNewsSetting => 'ऐप समाचार';

  @override
  String get appNewsSettingSubtitle => 'ऐप अपडेट और कभी-कभार रिमाइंडर';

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
