// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get lifetime => 'Lifetime';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Take a pause from your work and make time for Allah.';

  @override
  String get prayerAlarmDefaultName => 'Prayer';

  @override
  String productUnavailable(Object id) {
    return 'Product $id not available for purchase.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Purchase of $productId successful!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Purchase of $productId restored!';
  }

  @override
  String daysCount(Object count) {
    return '$count Days';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'UPCOMING: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Distance to Mecca: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Remind me after $minutes minutes';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'It is time for $prayerName prayer';
  }

  @override
  String roundValue(Object round) {
    return 'Round: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language selected';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Page $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Verse $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ayahs';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah No: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current of $total Ayahs';
  }

  @override
  String get selectSurah => 'Select Surah';

  @override
  String get meccan => 'MECCAN';

  @override
  String get medinan => 'MEDINAN';

  @override
  String levelNumber(Object level) {
    return 'LEVEL $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Surah Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 Juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 pages';

  @override
  String get text100dhikr => '100 Dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 pages';

  @override
  String get text28cclearsky => '28°C - Clear Sky';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 pages';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'About';

  @override
  String get aboutQuranPro => 'About Quran Pro';

  @override
  String get activity => 'Activity';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Ad is loading. Please try again soon.';

  @override
  String get addCustomDhikr => 'Add custom dhikr';

  @override
  String get addCustomDhikr2 => 'Add Custom Dhikr';

  @override
  String get addDhikr => 'Add Dhikr';

  @override
  String get adjustPosition => 'ADJUST POSITION';

  @override
  String get afternoon => 'AFTERNOON';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ALIGNED TO QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'All praise is due to Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'All premium features at a discounted price';

  @override
  String get allInOneQuranApp => 'All-in-one Quran App';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah is sufficient for me; there is no deity except Him';

  @override
  String get allahIsTheGreatest => 'Allah is the Greatest';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Allow location permission or tap retry to use the fallback schedule.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Allow notifications to receive prayer times and daily reminders.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Allow the app to run in the background';

  @override
  String get app => 'App';

  @override
  String get arabic => 'Arabic';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Avg';

  @override
  String get ayah => 'Ayah';

  @override
  String get batteryOptimization => 'Battery Optimization';

  @override
  String get beautifulWidgets => 'Beautiful Widgets';

  @override
  String get bestValue => 'BEST VALUE';

  @override
  String get blackOnyx => 'Black Onyx';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get brightIvoryInterface => 'Bright ivory interface';

  @override
  String get calculatingDistance => 'Calculating distance...';

  @override
  String get calibrateYourDirection => 'Calibrate your direction';

  @override
  String get cancel => 'Cancel';

  @override
  String get change => 'Change';

  @override
  String get changeTasbihMode => 'Change Tasbih mode?';

  @override
  String get chooseDhikr => 'Choose Dhikr';

  @override
  String get chooseDisplayLanguage => 'Choose display language';

  @override
  String get chooseTheme => 'Choose Theme';

  @override
  String get chooseYourPreferredLanguage => 'Choose your preferred language';

  @override
  String get clickOrSwipeToCount => 'Click or swipe to count';

  @override
  String get close => 'Close';

  @override
  String get closeCustomGoal => 'Close custom goal';

  @override
  String get completeAtLeast33Dhikr => 'Complete at least 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Connect your heart with the Holy Quran.';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get countsPerRound => 'Counts per round';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Curate your collection with master-crafted spiritual gems.';

  @override
  String get current => 'CURRENT';

  @override
  String get current2 => 'Current';

  @override
  String get currentLocationToMecca => 'Current Location to Mecca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Current progress will reset for the new mode.';

  @override
  String get currentStreak => 'Current Streak';

  @override
  String get custom => 'Custom';

  @override
  String get customDhikr => 'Custom dhikr';

  @override
  String get customGoal => 'Custom Goal';

  @override
  String get customPrayerSounds => 'Custom Prayer Sounds';

  @override
  String get dailyGoal => 'Daily Goal';

  @override
  String get dailyQuests => 'Daily Quests';

  @override
  String get dailyQuranReminder => 'Daily Quran reminder';

  @override
  String get dailyReminders => 'Daily Reminders';

  @override
  String get dailyTasbih => 'Daily Tasbih';

  @override
  String get dark => 'Dark';

  @override
  String get dawn => 'DAWN';

  @override
  String get debug => 'Debug';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Dhikr activity';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'DIRECTION';

  @override
  String get disableBatteryOptimization => 'Disable Battery Optimization';

  @override
  String get disableOptimization => 'DISABLE OPTIMIZATION';

  @override
  String get distance => 'DISTANCE';

  @override
  String get e => 'E';

  @override
  String get eGHasbunallah => 'e.g. HasbunAllah';

  @override
  String get east => 'East';

  @override
  String get enableAutoStart => 'Enable Auto-start';

  @override
  String get enableNotifications => 'Enable Notifications';

  @override
  String get notificationsEnabled => 'Notifications enabled';

  @override
  String get enableReminders => 'Enable Reminders';

  @override
  String get english => 'English';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get equipped => 'EQUIPPED';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Everything you need for a better Quran experience.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Feedback';

  @override
  String get first => 'First';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'For the most accurate results, keep your phone flat and away from magnetic objects.';

  @override
  String get free => 'Free';

  @override
  String get fullBundle => 'Full Bundle';

  @override
  String get getAnAdFreeExperienceForever =>
      'Get an ad-free experience forever';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Get reminded to read and stay consistent.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get gloryAndPraiseBeToAllah => 'Glory and praise be to Allah';

  @override
  String get gloryBeToAllah => 'Glory be to Allah';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Glory be to Allah, the Magnificent';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get goldenEngraved => 'Golden Engraved';

  @override
  String get greenJade => 'Green Jade';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Haptic';

  @override
  String get hasanatHub => 'Hasanat Hub';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Home';

  @override
  String get howYourDataIsHandled => 'How your data is handled';

  @override
  String get iSeekForgivenessFromAllah => 'I seek forgiveness from Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'I seek refuge in Allah from the accursed Satan';

  @override
  String get immediateAlerts => 'Immediate alerts';

  @override
  String get inTheNameOfAllah => 'In the name of Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Indeed we belong to Allah and to Him we return';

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
  String get keepAdhanAlarmsReliable => 'Keep adhan alarms reliable';

  @override
  String get keepItUpYouReDoingGreat => 'Keep it up! You\'re doing great.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Keep prayer calls reliable even when the app is closed.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Language';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get later => 'LATER';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Let\'s begin your beautiful journey with the Quran.';

  @override
  String get letSPersonalizeYourExperience =>
      'Let\'s personalize\nyour experience';

  @override
  String get light => 'Light';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get listenToOrReadAnyAyahToday => 'Listen to or read any Ayah today';

  @override
  String get locating => 'Locating...';

  @override
  String get location => 'Location';

  @override
  String get locationPermissionsAreDenied => 'Location permissions are denied';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Location permissions are permanently denied.';

  @override
  String get locationServicesAreDisabled => 'Location services are disabled.';

  @override
  String get longestStreak => 'Longest Streak';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Maybe later';

  @override
  String get meccaSaudiArabia => 'Mecca, Saudi Arabia';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'My Lord, forgive and have mercy';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'My Lord, I am in need of whatever good You send down';

  @override
  String get myLordIncreaseMeInKnowledge => 'My Lord, increase me in knowledge';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'My Lord, make it easy and do not make it difficult';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Name (Optional)';

  @override
  String get next => 'Next';

  @override
  String get nextDhikr => 'Next dhikr';

  @override
  String get nextPrayer => 'NEXT PRAYER';

  @override
  String get night => 'NIGHT';

  @override
  String get nightEmeraldInterface => 'Night emerald interface';

  @override
  String get noBookmarksYet => 'No bookmarks yet';

  @override
  String get noon => 'NOON';

  @override
  String get north => 'North';

  @override
  String get northeast => 'Northeast';

  @override
  String get northwest => 'Northwest';

  @override
  String get notificationsAlarm => 'Notifications & Alarm';

  @override
  String get notificationsForPrayerTimes => 'Notifications for prayer times';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'O Allah, send blessings upon Muhammad';

  @override
  String get oEverLivingOSustainer => 'O Ever-Living, O Sustainer';

  @override
  String get openAutoStart => 'OPEN AUTO-START';

  @override
  String get optimizeAdhanPerformance => 'Optimize Adhan Performance';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Our Lord, grant us good in this world';

  @override
  String get page => 'PAGE';

  @override
  String get pearl => 'Pearl';

  @override
  String get personalizeYourAdhanNotifications =>
      'Personalize your Adhan notifications';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Praise be to Allah, Lord of the worlds';

  @override
  String get prayerAlarms => 'Prayer Alarms';

  @override
  String get prayerSchedule => 'Prayer Schedule';

  @override
  String get prayerTimeNotifications => 'Prayer time notifications';

  @override
  String get prayerTimesAreLoading => 'Prayer times are loading';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Prayer Times, Qibla, Quran reading, and Tasbih in one daily companion.';

  @override
  String get prayerQuranQibla => 'PRAYER • QURAN • QIBLA';

  @override
  String get premiumThemes => 'Premium Themes';

  @override
  String get preparingYourSpiritualJourney =>
      'Preparing your spiritual journey...';

  @override
  String get previousDhikr => 'Previous dhikr';

  @override
  String get privacyChoices => 'Privacy choices';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Qibla Finder';

  @override
  String get qiblaMap => 'Qibla Map';

  @override
  String get quran => 'Quran';

  @override
  String get quranPlayback => 'Quran Playback';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro brings Prayer Times, Qibla, Quran reading, and Tasbih into one simple daily companion.';

  @override
  String get quranProPreferences => 'Quran Pro preferences';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro stores onboarding and progress preferences locally on this device. Analytics may be used to improve stability and quality.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro stores your Tasbih progress locally on this device. Analytics may be used to improve app stability and product quality.';

  @override
  String get quranRecitation => 'Quran Recitation';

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
  String get rateApp => 'Rate app';

  @override
  String get rateQuranPro => 'Rate Quran Pro';

  @override
  String get readListen => 'Read & Listen';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Read the Quran with beautiful recitations.';

  @override
  String get recent => 'Recent';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Recommended for Xiaomi, Oppo, Vivo and Huawei';

  @override
  String get redCarnelian => 'Red Carnelian';

  @override
  String get remindMeAt => 'Remind Me At';

  @override
  String get removeAds => 'Remove Ads';

  @override
  String get requestingLocationPermission =>
      'Requesting location permission...';

  @override
  String get reset => 'Reset';

  @override
  String get retry => 'Retry';

  @override
  String get returnToCompass => 'Return to Compass';

  @override
  String get s => 'S';

  @override
  String get save => 'Save';

  @override
  String get saveGoal => 'Save Goal';

  @override
  String get searchSurahNumberArabic => 'Search surah, number, Arabic...';

  @override
  String get searchSurah => 'Search Surah...';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get selectTheThemeYouLike => 'Select the theme you like';

  @override
  String get selectYourBead => 'Select Your Bead';

  @override
  String get shop => 'Shop';

  @override
  String get shopCustomization => 'Shop & Customization';

  @override
  String get sound => 'Sound';

  @override
  String get south => 'South';

  @override
  String get southeast => 'Southeast';

  @override
  String get southwest => 'Southwest';

  @override
  String get specialOccasionsAndMore => 'Special occasions and more';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Store rating will be connected when the production listing is ready.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SUNSET';

  @override
  String get supportQuranProOnTheStore => 'Support Quran Pro on the store';

  @override
  String get surah => 'Surah';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Tasbih Settings';

  @override
  String get tellUsWhatToImprove => 'Tell us what to improve';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Thanks for using Quran Pro. Store rating will be connected when the production store listing is ready.';

  @override
  String get thereIsNoDeityExceptAllah => 'There is no deity except Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'There is no power nor strength except through Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'This helps us customize reminders and track your progress.';

  @override
  String get tigerSEye => 'Tiger\'s Eye';

  @override
  String get today => 'Today';

  @override
  String get total => 'Total';

  @override
  String get totalHasanat => 'TOTAL HASANAT';

  @override
  String get trackProgress => 'Track Progress';

  @override
  String get trackYourReadingAndAchievements =>
      'Track your reading and achievements.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get undo => 'Undo';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Unlock all app themes and customizations';

  @override
  String get usageGuidelines => 'Usage guidelines';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Use Quran Pro respectfully for personal worship, learning, and daily Islamic routines.';

  @override
  String get viewAll => 'View All';

  @override
  String get w => 'W';

  @override
  String get welcome => 'Welcome';

  @override
  String get west => 'West';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'You\'re All Set!';

  @override
  String get yourProgress => 'Your Progress';

  @override
  String get continueLabel => 'Continue';

  @override
  String get amethyst => 'Amethyst';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get turkish => 'Turkish';

  @override
  String get vietnamese => 'Vietnamese';

  @override
  String get turquoise => 'Turquoise';

  @override
  String get wood => 'Wood';

  @override
  String get left => 'left';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Stay inspired on your home screen.';

  @override
  String get settings => 'Settings';

  @override
  String get rounds => 'Rounds';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Prayer reminders and full-screen alarm';

  @override
  String get holyMessage => 'Daily Reminder';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'All app settings in one place';

  @override
  String get aboutQuranProDescription =>
      'Prayer times, Qibla, Quran reading and Tasbih in one daily companion.';

  @override
  String get feedbackDescription =>
      'Send feedback to support@quranpro.app. Your suggestions help improve Prayer, Quran, Qibla and Tasbih.';

  @override
  String get stopAudio => 'Stop audio';

  @override
  String get previousAyah => 'Previous ayah';

  @override
  String get nextAyah => 'Next ayah';

  @override
  String get reminderRing => 'Sound on';

  @override
  String get reminderVibrate => 'Vibrate only';

  @override
  String get reminderSilent => 'Off';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get unlimited => 'Unlimited';

  @override
  String get skip => 'Skip';

  @override
  String get productUnavailableFriendly =>
      'This item is not available right now. Please try again later.';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get calibratingCompass => 'Calibrating… move your phone in a figure 8';

  @override
  String get estimatedLocation => 'Estimated location';

  @override
  String get exploreMore => 'Explore';

  @override
  String get dailyToolkit => 'Daily Islamic Toolkit';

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
  String get namesOfAllah => '99 Names of Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Search names or meanings';

  @override
  String get noNamesFound => 'No names found';

  @override
  String get islamicCalendar => 'Islamic Calendar';

  @override
  String get hijriCalendarSubtitle => 'Hijri dates & Islamic events';

  @override
  String get upcomingIslamicEvents => 'Upcoming events';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Islamic New Year';

  @override
  String get eventAshura => 'Day of Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra and Mi\'raj';

  @override
  String get eventMidShaban => 'Mid-Sha\'ban';

  @override
  String get eventRamadanStart => 'Start of Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Day of Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri dates are calculated (Umm al-Qura) and may differ by a day from your local moon sighting.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'The best among you are those who have the best manners and character. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah does not look at your forms and possessions, but He looks at your hearts and your deeds. (Muslim)';

  @override
  String get holyMessageText3 =>
      'The most beloved of deeds to Allah are those that are most consistent, even if they are small. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Kindness is a mark of faith, and whoever is not kind has no faith. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Speak a good word or remain silent. (Bukhari)';

  @override
  String get aboutTagline =>
      'Your daily companion for prayer, the Quran and remembrance of Allah.';

  @override
  String get aboutFeaturesTitle => 'What\'s inside';

  @override
  String get aboutFeaturePrayerTitle => 'Prayer times & Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Accurate times for your location, with full-screen Adhan alarms.';

  @override
  String get aboutFeatureQiblaTitle => 'Qibla direction';

  @override
  String get aboutFeatureQiblaBody =>
      'A compass pointing to the Kaaba wherever you are.';

  @override
  String get aboutFeatureQuranTitle => 'Read the Quran';

  @override
  String get aboutFeatureQuranBody =>
      'All 114 surahs, with bookmarks to pick up where you left off.';

  @override
  String get aboutFeatureTasbihTitle => 'Digital Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Count your dhikr with a single tap.';

  @override
  String get aboutFeatureNamesTitle => '99 Names & Islamic calendar';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri dates and Islamic holidays.';

  @override
  String get aboutFeatureReminderTitle => 'Daily reminders & streaks';

  @override
  String get aboutFeatureReminderBody =>
      'A hadith every day and streaks that help you stay consistent.';

  @override
  String get prayerTracker => 'Prayer Tracker';

  @override
  String get prayerTrackerSubtitle => 'Mark prayers once prayed';

  @override
  String prayedToday(int count) {
    return '$count/5 prayed today';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Mark $prayer as prayed';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer has not started yet';
  }

  @override
  String get tapTimelineToMark => 'Tap a prayer time above to mark it';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer marked as prayed (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
      one: '1-day streak',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Completion';

  @override
  String get totalPrayersLogged => 'Prayers logged';

  @override
  String get todayPrayers => 'Today';

  @override
  String get fullDayStreakHint =>
      'A streak counts days with all five prayers marked.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Focus fully on your worship, with no ads in the way.';

  @override
  String get paywallChoosePlan => 'Choose your plan';

  @override
  String paywallContinue(String price) {
    return 'Continue · $price';
  }

  @override
  String get paywallOneTimeNote => 'One-time payment. Not a subscription.';

  @override
  String get paywallBenefitNoAds => 'No ads on any screen';

  @override
  String get paywallBenefitFocus =>
      'Read the Quran and pray without interruptions';

  @override
  String get paywallBenefitLifetime => 'Pay once, keep it forever';

  @override
  String get paywallBenefitSupport => 'Support future updates of Quran Pro';

  @override
  String get paywallLifetime => 'Lifetime';

  @override
  String get periodModeTitle => 'Period mode';

  @override
  String get periodModeOff =>
      'Pause tracking on days you do not pray. Your streak is kept.';

  @override
  String periodModeOn(String date) {
    return 'On since $date. These days do not break your streak.';
  }

  @override
  String get periodExcusedDay => 'Excused';

  @override
  String get periodLongPressHint =>
      'Long-press a date to mark it as an excused day.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'It\'s Friday: get ready for Jumu\'ah and read Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Friday reminder';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah and Surah Al-Kahf, Friday 10:00';

  @override
  String get azkarMorning => 'Morning azkar';

  @override
  String get azkarEvening => 'Evening azkar';

  @override
  String get azkarMorningReminderBody =>
      'Start your day with the morning remembrance.';

  @override
  String get azkarEveningReminderBody => 'Time for the evening remembrance.';

  @override
  String get azkarReminderSetting => 'Azkar reminders';

  @override
  String get azkarReminderSettingSubtitle => 'Morning 7:00 and evening 17:00';

  @override
  String get islamicRemindersChannel => 'Islamic reminders';

  @override
  String get addHomeWidget => 'Add home screen widget';

  @override
  String get addHomeWidgetSubtitle => 'Next prayer and countdown at a glance';

  @override
  String get addHomeWidgetUnsupported =>
      'Your launcher can\'t add widgets from the app. Long-press the home screen, open Widgets and pick Quran Pro.';

  @override
  String get countdownNotification => 'Countdown in notifications';

  @override
  String get countdownNotificationSubtitle =>
      'Keep the next prayer and time left in the notification bar';

  @override
  String get azkarTitle => 'Duas & Azkar';

  @override
  String get azkarSubtitle => 'Daily remembrance from Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Repeat $count×';
  }

  @override
  String get azkarTapToCount => 'Tap the card to count';

  @override
  String get azkarDone => 'Done';

  @override
  String get azkarAllDone => 'All done. May Allah accept it from you.';

  @override
  String get azkarReset => 'Start over';

  @override
  String azkarSource(String source) {
    return 'Source: $source';
  }

  @override
  String get azkarCatMorning => 'Morning';

  @override
  String get azkarCatEvening => 'Evening';

  @override
  String get azkarCatAfterPrayer => 'After prayer';

  @override
  String get azkarCatSleep => 'Before sleep';

  @override
  String get azkarCatWaking => 'On waking up';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mosque';

  @override
  String get azkarCatHome => 'Leaving & entering home';

  @override
  String get azkarCatFood => 'Eating';

  @override
  String get azkarCatTravel => 'Travel';

  @override
  String get azkarCatDistress => 'Anxiety & distress';

  @override
  String get azkarCatForgiveness => 'Seeking forgiveness';

  @override
  String get azkarCatPraise => 'Glorifying Allah';

  @override
  String get widgetPromptTitle => 'Prayer times on your home screen';

  @override
  String get widgetPromptBody =>
      'See the next prayer and a live countdown without opening the app.';

  @override
  String get widgetPromptAdd => 'Add widget';

  @override
  String get widgetPromptLater => 'Maybe later';

  @override
  String get khatmTitle => 'Khatm planner';

  @override
  String get khatmSubtitle => 'Finish the whole Quran on schedule';

  @override
  String get khatmChoosePlan => 'Finish the Quran in';

  @override
  String khatmDays(int days) {
    return '$days days';
  }

  @override
  String get khatmStart => 'Start plan';

  @override
  String get khatmToday => 'Today\'s reading';

  @override
  String khatmPages(int from, int to) {
    return 'Pages $from – $to';
  }

  @override
  String get khatmMarkDone => 'I read today\'s portion';

  @override
  String get khatmTodayDone => 'Today\'s portion is done';

  @override
  String khatmProgress(int page) {
    return '$page / 604 pages';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days days left';
  }

  @override
  String get khatmCurrentPage => 'Pages read';

  @override
  String get khatmFinished => 'You finished the Quran! May Allah accept it.';

  @override
  String get khatmStartAgain => 'Start a new khatm';

  @override
  String khatmCompleted(int count) {
    return 'Completed khatms: $count';
  }

  @override
  String get khatmChangePlan => 'Change plan';

  @override
  String get qadaTitle => 'Qada prayers';

  @override
  String get qadaSubtitle => 'Track missed prayers to make up';

  @override
  String qadaOwedTotal(int count) {
    return '$count prayers to make up';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count made up';
  }

  @override
  String get qadaMakeUp => 'Made up one';

  @override
  String get qadaEstimate => 'Add missed days';

  @override
  String get qadaEstimateHint => 'Adds one of each prayer per day';

  @override
  String get qadaDaysField => 'Days';

  @override
  String get qadaAdd => 'Add';

  @override
  String khatmPerDay(int pages) {
    return 'About $pages pages a day';
  }

  @override
  String get zakatTitle => 'Zakat calculator';

  @override
  String get zakatSubtitle => '2.5% of savings above the nisab';

  @override
  String get zakatAssets => 'What you own';

  @override
  String get zakatCash => 'Cash & bank balances';

  @override
  String get zakatGoldGrams => 'Gold (grams)';

  @override
  String get zakatSilverGrams => 'Silver (grams)';

  @override
  String get zakatInvestments => 'Investments & trade goods';

  @override
  String get zakatReceivables => 'Money owed to you';

  @override
  String get zakatDebts => 'Debts due now';

  @override
  String get zakatPrices => 'Today\'s prices (per gram)';

  @override
  String get zakatGoldPrice => 'Gold price';

  @override
  String get zakatSilverPrice => 'Silver price';

  @override
  String get zakatNisabBasis => 'Nisab based on';

  @override
  String get zakatGoldNisab => 'Gold (85 g)';

  @override
  String get zakatSilverNisab => 'Silver (595 g)';

  @override
  String get zakatNetWealth => 'Zakatable wealth';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat due';

  @override
  String get zakatBelowNisab => 'Below the nisab: no zakat is due.';

  @override
  String get zakatNeedPrice =>
      'Enter the price of gold or silver to work out the nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat is due on wealth held for a full lunar year. For special cases, ask a scholar.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, iftar and your fasts';

  @override
  String ramadanDaysUntil(int days) {
    return '$days days until Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Day $day of Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor ends';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Until iftar';

  @override
  String get ramadanUntilSuhoor => 'Until suhoor ends';

  @override
  String get ramadanFastLog => 'My fasts';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total days fasted';
  }

  @override
  String get ramadanFastHint => 'Tap a day to mark it fasted.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor reminder';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutes before Fajr, during Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Time for suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr is at $time. Eat and drink before then.';
  }

  @override
  String get ramadanNeedLocation =>
      'Prayer times are needed for suhoor and iftar.';

  @override
  String get ramadanDuaIftar => 'Dua at iftar';

  @override
  String get azkarCatIftar => 'Breaking the fast';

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
  String get verseOfTheDay => 'Ayah of the day';

  @override
  String get shortcutsNow => 'For now';

  @override
  String get shortcutKhatmToday => 'Today\'s Quran reading';

  @override
  String get shortcutStartKhatm => 'Plan a khatm';

  @override
  String get hifzTitle => 'Memorize';

  @override
  String get hifzSubtitle => 'Repeat ayahs until they stay with you';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Repeat each ayah';

  @override
  String get hifzRounds => 'Repeat the whole range';

  @override
  String get hifzEndless => 'Until I stop';

  @override
  String get hifzHideText => 'Hide the Arabic text';

  @override
  String get hifzHideTextHint => 'Tap an ayah to check yourself';

  @override
  String get hifzStart => 'Start memorizing';

  @override
  String get hifzStop => 'Stop';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · round $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu & Salah guide';

  @override
  String get guideSubtitle => 'Step by step';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Follows common Sunni practice. Some details differ between schools; follow what you were taught.';

  @override
  String guideStep(int n) {
    return 'Step $n';
  }

  @override
  String get wudu1T => 'Intention and Bismillah';

  @override
  String get wudu1B =>
      'Make the intention in your heart to perform wudu, then say Bismillah.';

  @override
  String get wudu2T => 'Wash the hands';

  @override
  String get wudu2B =>
      'Wash both hands up to the wrists three times, between the fingers too.';

  @override
  String get wudu3T => 'Rinse the mouth';

  @override
  String get wudu3B =>
      'Take water into the mouth, swirl it and spit it out, three times.';

  @override
  String get wudu4T => 'Rinse the nose';

  @override
  String get wudu4B =>
      'Sniff water into the nose with the right hand and blow it out with the left, three times.';

  @override
  String get wudu5T => 'Wash the face';

  @override
  String get wudu5B =>
      'Wash the whole face, from the hairline to the chin and from ear to ear, three times.';

  @override
  String get wudu6T => 'Wash the arms';

  @override
  String get wudu6B =>
      'Wash the right arm from the fingertips up to and including the elbow three times, then the left.';

  @override
  String get wudu7T => 'Wipe the head';

  @override
  String get wudu7B =>
      'With wet hands, wipe the head from the front to the back and back again, once.';

  @override
  String get wudu8T => 'Wipe the ears';

  @override
  String get wudu8B =>
      'Wipe the inside of the ears with the index fingers and the back with the thumbs, once.';

  @override
  String get wudu9T => 'Wash the feet';

  @override
  String get wudu9B =>
      'Wash the right foot up to and including the ankle three times, between the toes too, then the left.';

  @override
  String get wudu10T => 'Dua after wudu';

  @override
  String get wudu10B => 'Bear witness and ask Allah to purify you.';

  @override
  String get salah1T => 'Face the Qibla';

  @override
  String get salah1B =>
      'Stand facing the Qibla with wudu and make the intention for the prayer in your heart.';

  @override
  String get salah2T => 'Opening takbir';

  @override
  String get salah2B => 'Raise your hands and say Allahu Akbar to begin.';

  @override
  String get salah3T => 'Standing and recitation';

  @override
  String get salah3B =>
      'Place the right hand over the left. Recite Surah Al-Fatiha, then another surah or some ayahs.';

  @override
  String get salah4T => 'Bowing (rukoo)';

  @override
  String get salah4B =>
      'Say Allahu Akbar and bow with the back straight and hands on the knees.';

  @override
  String get salah5T => 'Rising from rukoo';

  @override
  String get salah5B =>
      'Rise to standing while saying the first phrase, then the second once upright.';

  @override
  String get salah6T => 'Prostration (sujood)';

  @override
  String get salah6B =>
      'Say Allahu Akbar and prostrate on forehead and nose, both palms, both knees and the toes.';

  @override
  String get salah7T => 'Sitting between the prostrations';

  @override
  String get salah7B =>
      'Say Allahu Akbar, sit up briefly, then make a second sujood the same way. That completes one rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'After every second rak\'ah, sit and recite the tashahhud.';

  @override
  String get salah9T => 'Blessings on the Prophet';

  @override
  String get salah9B =>
      'In the final sitting, after the tashahhud, send blessings on the Prophet ﷺ.';

  @override
  String get salah10T => 'Closing salam';

  @override
  String get salah10B =>
      'Turn your face to the right and then to the left, saying As-salamu alaykum wa rahmatullah each time.';

  @override
  String get salahRakahs =>
      'Obligatory rak\'ahs: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer done';
  }

  @override
  String get prayerDoneAccept => 'May Allah accept your prayer';

  @override
  String prayerDoneToday(int count) {
    return 'Today: $count/5 prayers';
  }

  @override
  String get prayerDoneAllFive => 'All five prayers done today!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Continue';

  @override
  String get prayerDoneDouble => 'x2 · Watch an ad';

  @override
  String get prayerDoneDoubled => 'Doubled!';

  @override
  String get alarmStop => 'STOP';

  @override
  String get alarmSwipeHint => 'Swipe up or down to stop';

  @override
  String get alarmOpenApp => 'Open app';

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
  String get splashAdsNotice => 'This action may contain ads';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'After $fajr and after $asr';
  }

  @override
  String get azkarDoneToday => 'Done today';

  @override
  String get skinsTitle => 'Skins';

  @override
  String get skinsSettingsSubtitle => 'App skins and tasbih beads';

  @override
  String get skinsTabApp => 'App skin';

  @override
  String get skinsTabBeads => 'Tasbih beads';

  @override
  String get skinEmerald => 'Emerald';

  @override
  String get skinEmeraldDesc => 'Deep emerald with soft gold';

  @override
  String get skinDesert => 'Desert Dusk';

  @override
  String get skinDesertDesc => 'Warm sand, amber light, dunes';

  @override
  String get skinMedina => 'Medina Night';

  @override
  String get skinMedinaDesc => 'Midnight indigo, crescent and stars';

  @override
  String get skinAndalus => 'Andalus Ruby';

  @override
  String get skinAndalusDesc => 'Burgundy and rose gold under horseshoe arches';

  @override
  String get skinIsfahan => 'Isfahan Tiles';

  @override
  String get skinIsfahanDesc => 'Turquoise tilework with eight-pointed stars';

  @override
  String get skinAmethyst => 'Amethyst';

  @override
  String get skinAmethystDesc => 'Violet night with interlaced circles';

  @override
  String get skinOnyxGold => 'Onyx & Gold';

  @override
  String get skinOnyxGoldDesc => 'Jet black, pure gold lattice and frame';

  @override
  String get skinRamadan => 'Ramadan Night';

  @override
  String get skinRamadanDesc =>
      'Royal blue, golden lanterns, domes and crescent';

  @override
  String get beadWood => 'Agarwood';

  @override
  String get beadJade => 'Green Jade';

  @override
  String get beadOnyx => 'Black Onyx';

  @override
  String get beadLapis => 'Lapis Lazuli';

  @override
  String get beadCarnelian => 'Red Carnelian';

  @override
  String get beadPearl => 'Pearl';

  @override
  String get beadAmethyst => 'Amethyst';

  @override
  String get beadTurquoise => 'Turquoise';

  @override
  String get beadTigersEye => 'Tiger\'s Eye';

  @override
  String get beadGolden => 'Golden Filigree';

  @override
  String get skinInUse => 'In use';

  @override
  String get skinApply => 'Apply';

  @override
  String get skinFree => 'Free';

  @override
  String get skinLocked => 'Locked';

  @override
  String skinUnlockHasanat(String count) {
    return 'Reach $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Reach $count dhikr';
  }

  @override
  String get skinWatchAd => 'Watch an ad: try it for 3 days';

  @override
  String get skinPremiumOnly => 'Premium only';

  @override
  String get skinGetPremium => 'Unlock forever with Premium';

  @override
  String get skinAdNotReady =>
      'The ad isn\'t ready yet. Please try again in a moment.';

  @override
  String skinUnlockedToast(String name) {
    return '$name unlocked!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Your Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Your dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Choose beads';

  @override
  String skinTrialLeft(String time) {
    return 'Trial · $time left';
  }

  @override
  String skinTrialToast(String name) {
    return '$name unlocked for 3 days';
  }

  @override
  String get skinRamadanFreeHint => 'Free every Ramadan';

  @override
  String get skinsTabFrames => 'Frames';

  @override
  String get frameHint => 'Frame around the surah title. All free.';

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
  String get frameNone => 'No frame';

  @override
  String get frameCartouche => 'Cartouche';

  @override
  String get frameClassic => 'Classic gold';

  @override
  String get frameMihrab => 'Mihrab arch';

  @override
  String get frameOttoman => 'Ottoman';

  @override
  String get frameStar => 'Star ends';

  @override
  String get frameVine => 'Vine scroll';

  @override
  String get frameBeads => 'Pearl border';

  @override
  String get frameRoyal => 'Royal crown';

  @override
  String get notificationPermissionNeeded =>
      'Allow notifications in Settings to get this reminder.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'New themes & beads: try them all free for 7 days. $time left';
  }

  @override
  String get newBadge => 'NEW';

  @override
  String get iapSuccessTitle => 'Purchase complete';

  @override
  String iapSuccessBody(String product) {
    return '$product is now yours. Thank you for supporting the app!';
  }

  @override
  String get iapRestoredTitle => 'Purchase restored';

  @override
  String iapRestoredBody(String product) {
    return '$product is active again on this device.';
  }

  @override
  String get iapFailedTitle => 'Purchase didn\'t go through';

  @override
  String get iapFailedBody =>
      'You have not been charged. Check your connection and payment method, then try again.';

  @override
  String get iapUnlockSkins => 'Every theme and tasbih bead unlocked';

  @override
  String get iapChooseTheme => 'Choose a theme';

  @override
  String get hifzGuide =>
      'Tap here to memorize: repeat ayahs and hide the text to test yourself';

  @override
  String get gotIt => 'Got it';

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
  String get alarmVibrateOnly => 'Vibrate only for this prayer';

  @override
  String get prayerAlertQuestion => 'How should prayer times alert you?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'You can change this for each prayer on Home.';

  @override
  String get inviteFriends => 'Invite friends';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Get $points Points each day you invite';
  }

  @override
  String get inviteSheetTitle => 'Invite friends, earn Points';

  @override
  String get inviteRewardYou => 'You, once a day';

  @override
  String get inviteRewardFriend => 'Your friend, when they install';

  @override
  String get inviteDoneToday => 'Received today, come back tomorrow';

  @override
  String get inviteSheetBody =>
      'Share Quran Pro so your friends never miss a prayer. Points unlock skins and tasbih beads.';

  @override
  String get inviteShareButton => 'Share invite link';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! I use Quran Pro for prayer times with adhan, Qibla and the Quran. Install it with my link and get $points free Points: $link';
  }

  @override
  String get inviteWelcomeTitle => 'A welcome gift from your friend';

  @override
  String get pointsTaskInvite => 'Invite a friend';

  @override
  String get appNewsSetting => 'App news';

  @override
  String get appNewsSettingSubtitle => 'App updates and occasional reminders';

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
