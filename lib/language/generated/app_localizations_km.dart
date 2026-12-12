// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get week => 'សប្តាហ៍';

  @override
  String get month => 'ខែ';

  @override
  String get lifetime => 'ពេញមួយជីវិត';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'សម្រាកពីការងាររបស់អ្នកបន្តិច ហើយចំណាយពេលសម្រាប់អល់ឡោះ។';

  @override
  String get prayerAlarmDefaultName => 'សឡាត់';

  @override
  String productUnavailable(Object id) {
    return 'ផលិតផល $id មិនអាចទិញបានទេ។';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'ការទិញ $productId បានជោគជ័យ!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'ការទិញ $productId ត្រូវបានស្តារឡើងវិញ!';
  }

  @override
  String daysCount(Object count) {
    return '$count ថ្ងៃ';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ជិតដល់៖ $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'ចម្ងាយទៅម៉ាក្កះ៖ $distance គម';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'រំលឹកខ្ញុំក្រោយ $minutes នាទី';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'ដល់ពេលសឡាត់ $prayerName ហើយ';
  }

  @override
  String roundValue(Object round) {
    return 'ជុំ៖ $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'បានជ្រើសរើស $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'ជូស $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'ទំព័រ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ហ៊ីហ្ស៊ុប $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName៖ អាយ៉ាត់ $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return 'អាយ៉ាត់ $count';
  }

  @override
  String ayahNo(Object ayah) {
    return 'លេខអាយ៉ះ៖ $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current ក្នុងចំណោម $total អាយ៉ះ';
  }

  @override
  String get selectSurah => 'ជ្រើសរើសសូរ៉ះ';

  @override
  String get meccan => 'មេកកា';

  @override
  String get medinan => 'មេឌីណា';

  @override
  String levelNumber(Object level) {
    return 'កម្រិត $level';
  }

  @override
  String get surahAlBaqarah2238 => '(ស៊ូរ៉ោះ អាល់-បាកករ៉ោះ 2:238)';

  @override
  String get text1juz => '1 ជូស';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 ទំព័រ';

  @override
  String get text100dhikr => '100 ហ្ស៊ីគើរ';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 ទំព័រ';

  @override
  String get text28cclearsky => '28°C - មេឃស្រឡះ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 ទំព័រ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'អំពី';

  @override
  String get aboutQuranPro => 'អំពី Quran Pro';

  @override
  String get activity => 'សកម្មភាព';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'ការផ្សាយពាណិជ្ជកម្មកំពុងផ្ទុក។ សូមព្យាយាមម្តងទៀតបន្តិចទៀត។';

  @override
  String get addCustomDhikr => 'បន្ថែមហ្ស៊ីគើរតាមចិត្ត';

  @override
  String get addCustomDhikr2 => 'បន្ថែមហ្ស៊ីគើរតាមចិត្ត';

  @override
  String get addDhikr => 'បន្ថែមហ្ស៊ីគើរ';

  @override
  String get adjustPosition => 'កែតម្រូវទីតាំង';

  @override
  String get afternoon => 'រសៀល';

  @override
  String get alMasjidAlHaram => 'អាល់-ម៉ាស្ជិទ អាល់-ហារ៉ាម';

  @override
  String get alhamdulillahiRabbilAlamin =>
      'អាល់ហាំឌូលីល់ឡាហ៊ី រ៉ាប់ប៊ិល អាឡាមីន';

  @override
  String get alignedToQibla => 'ត្រង់ទៅគីបឡាហើយ';

  @override
  String get allPraiseIsDueToAllah => 'ការសរសើរទាំងអស់សម្រាប់អល់ឡោះ';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'មុខងារពិសេសទាំងអស់ក្នុងតម្លៃបញ្ចុះ';

  @override
  String get allInOneQuranApp => 'កម្មវិធីគួរអានពេញលេញក្នុងមួយ';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'អល់ឡោះគ្រប់គ្រាន់សម្រាប់ខ្ញុំ គ្មានព្រះជាម្ចាស់ណាក្រៅពីទ្រង់ឡើយ';

  @override
  String get allahIsTheGreatest => 'អល់ឡោះមហាធំធេងបំផុត';

  @override
  String get allahuAkbar => 'អល់ឡោហ៊ូ អាកបារ';

  @override
  String get allahummaSalliAlaMuhammad => 'អល់ឡោហ៊ុមម៉ា សល់លី អាឡា មូហាំម៉ាត់';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'សូមអនុញ្ញាតសិទ្ធិទីតាំង ឬចុចព្យាយាមឡើងវិញ ដើម្បីប្រើកាលវិភាគបម្រុង។';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'អនុញ្ញាតការជូនដំណឹង ដើម្បីទទួលម៉ោងសឡាត់ និងការរំលឹកប្រចាំថ្ងៃ។';

  @override
  String get allowTheAppToRunInTheBackground =>
      'អនុញ្ញាតឲ្យកម្មវិធីដំណើរការនៅផ្ទៃខាងក្រោយ';

  @override
  String get app => 'កម្មវិធី';

  @override
  String get arabic => 'អារ៉ាប់';

  @override
  String get asr => 'អាសើរ';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'អាអ៊ូហ្ស៊ូ ប៊ិលឡាហ៊ី មិន អាស់-ស្ហៃតានីរ រ៉ាជីម';

  @override
  String get avg => 'មធ្យម';

  @override
  String get ayah => 'អាយ៉ាត់';

  @override
  String get batteryOptimization => 'ការបង្កើនប្រសិទ្ធភាពថ្ម';

  @override
  String get beautifulWidgets => 'វិដជិតស្អាតៗ';

  @override
  String get bestValue => 'តម្លៃល្អបំផុត';

  @override
  String get blackOnyx => 'អូនីកខ្មៅ';

  @override
  String get bookmarks => 'ចំណាំ';

  @override
  String get brightIvoryInterface => 'ផ្ទៃប្រទាក់ភ្លឺពណ៌ភ្លុក';

  @override
  String get calculatingDistance => 'កំពុងគណនាចម្ងាយ...';

  @override
  String get calibrateYourDirection => 'ក្រិតទិសដៅរបស់អ្នក';

  @override
  String get cancel => 'បោះបង់';

  @override
  String get change => 'ប្តូរ';

  @override
  String get changeTasbihMode => 'ប្តូររបៀបតាស់ប៊ីះ?';

  @override
  String get chooseDhikr => 'ជ្រើសរើសហ្ស៊ីគើរ';

  @override
  String get chooseDisplayLanguage => 'ជ្រើសរើសភាសាបង្ហាញ';

  @override
  String get chooseTheme => 'ជ្រើសរើសរចនាបថ';

  @override
  String get chooseYourPreferredLanguage => 'ជ្រើសរើសភាសាដែលអ្នកចូលចិត្ត';

  @override
  String get clickOrSwipeToCount => 'ចុច ឬអូសដើម្បីរាប់';

  @override
  String get close => 'បិទ';

  @override
  String get closeCustomGoal => 'បិទគោលដៅតាមចិត្ត';

  @override
  String get completeAtLeast33Dhikr => 'បំពេញហ្ស៊ីគើរយ៉ាងតិច 33';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'ភ្ជាប់ដួងចិត្តរបស់អ្នកជាមួយគួរអានដ៏ពិសិដ្ឋ។';

  @override
  String get continueReading => 'បន្តការអាន';

  @override
  String get countsPerRound => 'ចំនួនរាប់ក្នុងមួយជុំ';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'រៀបចំបណ្តុំរបស់អ្នកជាមួយត្បូងខាងវិញ្ញាណដែលបង្កើតដោយជាងជំនាញ។';

  @override
  String get current => 'បច្ចុប្បន្ន';

  @override
  String get current2 => 'បច្ចុប្បន្ន';

  @override
  String get currentLocationToMecca => 'ពីទីតាំងបច្ចុប្បន្នទៅម៉ាក្កះ';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'វឌ្ឍនភាពបច្ចុប្បន្ននឹងកំណត់ឡើងវិញសម្រាប់របៀបថ្មី។';

  @override
  String get currentStreak => 'ថ្ងៃជាប់គ្នាបច្ចុប្បន្ន';

  @override
  String get custom => 'តាមចិត្ត';

  @override
  String get customDhikr => 'ហ្ស៊ីគើរតាមចិត្ត';

  @override
  String get customGoal => 'គោលដៅតាមចិត្ត';

  @override
  String get customPrayerSounds => 'សំឡេងសឡាត់តាមចិត្ត';

  @override
  String get dailyGoal => 'គោលដៅប្រចាំថ្ងៃ';

  @override
  String get dailyQuests => 'បេសកកម្មប្រចាំថ្ងៃ';

  @override
  String get dailyQuranReminder => 'ការរំលឹកគួរអានប្រចាំថ្ងៃ';

  @override
  String get dailyReminders => 'ការរំលឹកប្រចាំថ្ងៃ';

  @override
  String get dailyTasbih => 'តាស់ប៊ីះប្រចាំថ្ងៃ';

  @override
  String get dark => 'ងងឹត';

  @override
  String get dawn => 'ព្រឹកព្រលឹម';

  @override
  String get debug => 'ដេប៊ុក';

  @override
  String get dhikr => 'ហ្ស៊ីគើរ';

  @override
  String get dhikrActivity => 'សកម្មភាពហ្ស៊ីគើរ';

  @override
  String get dhuAlHijjah => 'ហ្ស៊ូ អាល់-ហិជ្ជះ';

  @override
  String get dhuAlQadah => 'ហ្ស៊ូ អាល់-កៈដះ';

  @override
  String get dhuhr => 'ហ្ស៊ូហឺរ';

  @override
  String get direction => 'ទិសដៅ';

  @override
  String get disableBatteryOptimization => 'បិទការបង្កើនប្រសិទ្ធភាពថ្ម';

  @override
  String get disableOptimization => 'បិទការបង្កើនប្រសិទ្ធភាព';

  @override
  String get distance => 'ចម្ងាយ';

  @override
  String get e => 'ក';

  @override
  String get eGHasbunallah => 'ឧ. ហាស់ប៊ូនអល់ឡោះ';

  @override
  String get east => 'កើត';

  @override
  String get enableAutoStart => 'បើកការចាប់ផ្តើមស្វ័យប្រវត្តិ';

  @override
  String get enableNotifications => 'បើកការជូនដំណឹង';

  @override
  String get notificationsEnabled => 'បានបើកការជូនដំណឹង';

  @override
  String get enableReminders => 'បើកការរំលឹក';

  @override
  String get english => 'អង់គ្លេស';

  @override
  String get enterYourName => 'បញ្ចូលឈ្មោះរបស់អ្នក';

  @override
  String get equipped => 'កំពុងប្រើ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'អ្វីៗគ្រប់យ៉ាងដែលអ្នកត្រូវការសម្រាប់បទពិសោធន៍គួរអានកាន់តែប្រសើរ។';

  @override
  String get fajr => 'ហ្វាជើរ';

  @override
  String get feedback => 'មតិយោបល់';

  @override
  String get first => 'ដំបូង';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ដើម្បីលទ្ធផលត្រឹមត្រូវបំផុត សូមដាក់ទូរស័ព្ទរបស់អ្នកឲ្យរាបស្មើ និងឆ្ងាយពីវត្ថុមេដែក។';

  @override
  String get free => 'ឥតគិតថ្លៃ';

  @override
  String get fullBundle => 'កញ្ចប់ពេញលេញ';

  @override
  String get getAnAdFreeExperienceForever =>
      'ទទួលបទពិសោធន៍គ្មានការផ្សាយពាណិជ្ជកម្មជារៀងរហូត';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'ទទួលការរំលឹកឲ្យអាន និងរក្សាភាពទៀងទាត់។';

  @override
  String get getStarted => 'ចាប់ផ្តើម';

  @override
  String get gloryAndPraiseBeToAllah => 'មហាបរិសុទ្ធ និងការសរសើរដល់អល់ឡោះ';

  @override
  String get gloryBeToAllah => 'មហាបរិសុទ្ធដល់អល់ឡោះ';

  @override
  String get gloryBeToAllahTheMagnificent => 'មហាបរិសុទ្ធដល់អល់ឡោះដ៏មហិមា';

  @override
  String get goToHome => 'ទៅទំព័រដើម';

  @override
  String get goldenEngraved => 'ចម្លាក់មាស';

  @override
  String get greenJade => 'ជេដបៃតង';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ហាណូយ វៀតណាម';

  @override
  String get haptic => 'ការញ័រ';

  @override
  String get hasanatHub => 'មជ្ឈមណ្ឌលហាសាណាត់';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa =>
      'ហាស់ប៊ីយ៉ាល់ឡោហ៊ូ ឡា អ៊ីឡាហា អ៊ិលឡា ហ៊ូវ៉ា';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ទំព័រដើម';

  @override
  String get howYourDataIsHandled => 'របៀបដែលទិន្នន័យរបស់អ្នកត្រូវបានដោះស្រាយ';

  @override
  String get iSeekForgivenessFromAllah => 'ខ្ញុំសុំការអភ័យទោសពីអល់ឡោះ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ខ្ញុំសុំពឹងអល់ឡោះឲ្យផុតពីស្ហៃតានដ៏ត្រូវបណ្តាសា';

  @override
  String get immediateAlerts => 'ការជូនដំណឹងភ្លាមៗ';

  @override
  String get inTheNameOfAllah => 'ក្នុងនាមអល់ឡោះ';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ពិតណាស់ យើងជារបស់អល់ឡោះ ហើយយើងនឹងវិលត្រឡប់ទៅកាន់ទ្រង់វិញ';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'អ៊ិនណា លីល់ឡាហ៊ី វ៉ា អ៊ិនណា អ៊ីឡៃហ៊ី រ៉ាជីអ៊ូន';

  @override
  String get isha => 'អ៊ីស្ហា';

  @override
  String get jumadaAlAwwal => 'ជូម៉ាដា អាល់-អាវ៉ាល់';

  @override
  String get jumadaAlThani => 'ជូម៉ាដា អាល់-សានី';

  @override
  String get juz => 'ជូស';

  @override
  String get juz2 => 'ជូស';

  @override
  String get keepAdhanAlarmsReliable =>
      'រក្សាម៉ោងរោទ៍អាហ្សានឲ្យដំណើរការជឿជាក់បាន';

  @override
  String get keepItUpYouReDoingGreat => 'បន្តទៀត! អ្នកកំពុងធ្វើបានល្អណាស់។';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'រក្សាការហៅអាហ្សានឲ្យដំណើរការជឿជាក់បាន ទោះកម្មវិធីត្រូវបានបិទក៏ដោយ។';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'ឡា ហៅឡា វ៉ា ឡា គូវ្វាតា អ៊ិលឡា ប៊ិលឡាះ';

  @override
  String get laIlahaIllallah => 'ឡា អ៊ីឡាហា អ៊ិលឡល់ឡោះ';

  @override
  String get language => 'ភាសា';

  @override
  String get lapisLazuli => 'ឡាពីស ឡាហ្ស៊ូលី';

  @override
  String get last7Days => '7 ថ្ងៃចុងក្រោយ';

  @override
  String get later => 'ពេលក្រោយ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'តោះចាប់ផ្តើមដំណើរដ៏ស្រស់ស្អាតរបស់អ្នកជាមួយគួរអាន។';

  @override
  String get letSPersonalizeYourExperience =>
      'តោះកំណត់បទពិសោធន៍\nរបស់អ្នកតាមបំណង';

  @override
  String get light => 'ភ្លឺ';

  @override
  String get lightMode => 'របៀបភ្លឺ';

  @override
  String get listenToOrReadAnyAyahToday => 'ស្តាប់ ឬអានអាយ៉ាត់ណាមួយថ្ងៃនេះ';

  @override
  String get locating => 'កំពុងកំណត់ទីតាំង...';

  @override
  String get location => 'ទីតាំង';

  @override
  String get locationPermissionsAreDenied => 'សិទ្ធិទីតាំងត្រូវបានបដិសេធ';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'សិទ្ធិទីតាំងត្រូវបានបដិសេធជាអចិន្ត្រៃយ៍។';

  @override
  String get locationServicesAreDisabled => 'សេវាកម្មទីតាំងត្រូវបានបិទ។';

  @override
  String get longestStreak => 'ថ្ងៃជាប់គ្នាយូរបំផុត';

  @override
  String get maghrib => 'ម៉ាហ្គ្រិប';

  @override
  String get maybeLater => 'ប្រហែលពេលក្រោយ';

  @override
  String get meccaSaudiArabia => 'ម៉ាក្កះ អារ៉ាប៊ីសាអូឌីត';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'ឱម្ចាស់របស់ខ្ញុំ សូមអភ័យទោស និងអាណិតមេត្តា';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'ឱម្ចាស់របស់ខ្ញុំ ខ្ញុំត្រូវការនូវប្រការល្អដែលទ្រង់បញ្ចុះមក';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'ឱម្ចាស់របស់ខ្ញុំ សូមបន្ថែមចំណេះដឹងដល់ខ្ញុំ';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'ឱម្ចាស់របស់ខ្ញុំ សូមធ្វើឲ្យងាយស្រួល កុំធ្វើឲ្យពិបាក';

  @override
  String get n => 'ជ';

  @override
  String get nameOptional => 'ឈ្មោះ (ស្រេចចិត្ត)';

  @override
  String get next => 'បន្ទាប់';

  @override
  String get nextDhikr => 'ហ្ស៊ីគើរបន្ទាប់';

  @override
  String get nextPrayer => 'សឡាត់បន្ទាប់';

  @override
  String get night => 'យប់';

  @override
  String get nightEmeraldInterface => 'ផ្ទៃប្រទាក់មរកតយប់';

  @override
  String get noBookmarksYet => 'មិនទាន់មានចំណាំនៅឡើយទេ';

  @override
  String get noon => 'ថ្ងៃត្រង់';

  @override
  String get north => 'ជើង';

  @override
  String get northeast => 'ឦសាន';

  @override
  String get northwest => 'ពាយ័ព្យ';

  @override
  String get notificationsAlarm => 'ការជូនដំណឹង និងម៉ោងរោទ៍';

  @override
  String get notificationsForPrayerTimes => 'ការជូនដំណឹងសម្រាប់ម៉ោងសឡាត់';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'ឱអល់ឡោះ សូមប្រទានពរជ័យដល់មូហាំម៉ាត់';

  @override
  String get oEverLivingOSustainer =>
      'ឱព្រះដ៏មានជីវិតអមតៈ ឱព្រះដ៏ទ្រទ្រង់អ្វីៗទាំងអស់';

  @override
  String get openAutoStart => 'បើកការកំណត់ចាប់ផ្តើមស្វ័យប្រវត្តិ';

  @override
  String get optimizeAdhanPerformance => 'បង្កើនប្រសិទ្ធភាពដំណើរការអាហ្សាន';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'ឱម្ចាស់របស់យើង សូមប្រទានប្រការល្អដល់យើងក្នុងលោកិយនេះ';

  @override
  String get page => 'ទំព័រ';

  @override
  String get pearl => 'គជ់';

  @override
  String get personalizeYourAdhanNotifications =>
      'កំណត់ការជូនដំណឹងអាហ្សានតាមចិត្តអ្នក';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'ការសរសើរសម្រាប់អល់ឡោះ ម្ចាស់នៃពិភពទាំងអស់';

  @override
  String get prayerAlarms => 'ម៉ោងរោទ៍សឡាត់';

  @override
  String get prayerSchedule => 'កាលវិភាគសឡាត់';

  @override
  String get prayerTimeNotifications => 'ការជូនដំណឹងម៉ោងសឡាត់';

  @override
  String get prayerTimesAreLoading => 'កំពុងផ្ទុកម៉ោងសឡាត់';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'ម៉ោងសឡាត់ គីបឡា ការអានគួរអាន និងតាស់ប៊ីះ ក្នុងដៃគូប្រចាំថ្ងៃតែមួយ។';

  @override
  String get prayerQuranQibla => 'សឡាត់ • គួរអាន • គីបឡា';

  @override
  String get premiumThemes => 'រចនាបថពិសេស';

  @override
  String get preparingYourSpiritualJourney =>
      'កំពុងរៀបចំដំណើរខាងវិញ្ញាណរបស់អ្នក...';

  @override
  String get previousDhikr => 'ហ្ស៊ីគើរមុន';

  @override
  String get privacyChoices => 'ជម្រើសឯកជនភាព';

  @override
  String get privacyPolicy => 'គោលការណ៍ឯកជនភាព';

  @override
  String get qibla => 'គីបឡា';

  @override
  String get qiblaFinder => 'ឧបករណ៍រកគីបឡា';

  @override
  String get qiblaMap => 'ផែនទីគីប្លា';

  @override
  String get quran => 'គួរអាន';

  @override
  String get quranPlayback => 'ការចាក់សំឡេងគួរអាន';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro នាំមកនូវម៉ោងសឡាត់ គីបឡា ការអានគួរអាន និងតាស់ប៊ីះ ក្នុងដៃគូប្រចាំថ្ងៃដ៏សាមញ្ញតែមួយ។';

  @override
  String get quranProPreferences => 'ការកំណត់ចំណូលចិត្ត Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro រក្សាទុកការកំណត់ចាប់ផ្តើម និងវឌ្ឍនភាពនៅលើឧបករណ៍នេះ។ ទិន្នន័យវិភាគអាចត្រូវបានប្រើដើម្បីកែលម្អស្ថិរភាព និងគុណភាព។';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro រក្សាទុកវឌ្ឍនភាពតាស់ប៊ីះរបស់អ្នកនៅលើឧបករណ៍នេះ។ ទិន្នន័យវិភាគអាចត្រូវបានប្រើដើម្បីកែលម្អស្ថិរភាពកម្មវិធី និងគុណភាពផលិតផល។';

  @override
  String get quranRecitation => 'ការសូត្រគួរអាន';

  @override
  String get rabbanaAtinaFidDunyaHasanah =>
      'រ៉ាប់បាណា អាទីណា ហ្វិដ-ឌុនយ៉ា ហាសាណះ';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'រ៉ាប់ប៊ី អ៊ិននី លីម៉ា អាន់សាល់តា អ៊ីឡៃយ៉ា មិន ខយរិន ហ្វាកៀរ';

  @override
  String get rabbiYassirWaLaTuassir => 'រ៉ាប់ប៊ី យ៉ាស់ស៊ីរ វ៉ា ឡា ទូអាស់ស៊ីរ';

  @override
  String get rabbiZidniIlma => 'រ៉ាប់ប៊ី ហ្ស៊ីដនី អ៊ិលម៉ា';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'រ៉ាប់ប៊ិគហ្វិរ វ៉ារហាំ វ៉ា អាន់តា ខយរូរ រ៉ាហ៊ីមីន';

  @override
  String get rabiAlAwwal => 'រ៉ាប៊ី អាល់-អាវ៉ាល់';

  @override
  String get rabiAlThani => 'រ៉ាប៊ី អាល់-សានី';

  @override
  String get rateApp => 'វាយតម្លៃកម្មវិធី';

  @override
  String get rateQuranPro => 'វាយតម្លៃ Quran Pro';

  @override
  String get readListen => 'អាន និងស្តាប់';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'អានគួរអានជាមួយការសូត្រដ៏ពីរោះ។';

  @override
  String get recent => 'ថ្មីៗ';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'ណែនាំសម្រាប់ Xiaomi, Oppo, Vivo និង Huawei';

  @override
  String get redCarnelian => 'កាណេលៀនក្រហម';

  @override
  String get remindMeAt => 'រំលឹកខ្ញុំនៅម៉ោង';

  @override
  String get removeAds => 'ដកការផ្សាយពាណិជ្ជកម្ម';

  @override
  String get requestingLocationPermission => 'កំពុងស្នើសិទ្ធិទីតាំង...';

  @override
  String get reset => 'កំណត់ឡើងវិញ';

  @override
  String get retry => 'ព្យាយាមឡើងវិញ';

  @override
  String get returnToCompass => 'ត្រឡប់ទៅត្រីវិស័យ';

  @override
  String get s => 'ត';

  @override
  String get save => 'រក្សាទុក';

  @override
  String get saveGoal => 'រក្សាទុកគោលដៅ';

  @override
  String get searchSurahNumberArabic => 'ស្វែងរកស៊ូរ៉ោះ លេខ អារ៉ាប់...';

  @override
  String get searchSurah => 'ស្វែងរកស៊ូរ៉ោះ...';

  @override
  String get selectLanguage => 'ជ្រើសរើសភាសា';

  @override
  String get selectTheThemeYouLike => 'ជ្រើសរើសរចនាបថដែលអ្នកចូលចិត្ត';

  @override
  String get selectYourBead => 'ជ្រើសរើសគ្រាប់តាស់ប៊ីះរបស់អ្នក';

  @override
  String get shop => 'ហាង';

  @override
  String get shopCustomization => 'ហាង និងការតុបតែង';

  @override
  String get sound => 'សំឡេង';

  @override
  String get south => 'ត្បូង';

  @override
  String get southeast => 'អាគ្នេយ៍';

  @override
  String get southwest => 'និរតី';

  @override
  String get specialOccasionsAndMore => 'ឱកាសពិសេស និងច្រើនទៀត';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'ការវាយតម្លៃក្នុងហាងនឹងត្រូវភ្ជាប់ នៅពេលបញ្ជីផលិតកម្មរួចរាល់។';

  @override
  String get subhanallahiWaBihamdihi => 'ស៊ូបហានអល់ឡោហ៊ី វ៉ា ប៊ីហាំឌីហ៊ី';

  @override
  String get subhanallahilAzim => 'ស៊ូបហានអល់ឡោហ៊ិល អាហ្ស៊ីម';

  @override
  String get sunset => 'ថ្ងៃលិច';

  @override
  String get supportQuranProOnTheStore => 'គាំទ្រ Quran Pro នៅក្នុងហាង';

  @override
  String get surah => 'ស៊ូរ៉ោះ';

  @override
  String get tasbih => 'តាស់ប៊ីះ';

  @override
  String get tasbihSettings => 'ការកំណត់តាស់ប៊ីះ';

  @override
  String get tellUsWhatToImprove => 'ប្រាប់យើងពីអ្វីដែលត្រូវកែលម្អ';

  @override
  String get termsOfUse => 'លក្ខខណ្ឌប្រើប្រាស់';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'អរគុណដែលបានប្រើ Quran Pro។ ការវាយតម្លៃក្នុងហាងនឹងត្រូវភ្ជាប់ នៅពេលបញ្ជីហាងផលិតកម្មរួចរាល់។';

  @override
  String get thereIsNoDeityExceptAllah => 'គ្មានព្រះជាម្ចាស់ណាក្រៅពីអល់ឡោះ';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'គ្មានអំណាច និងកម្លាំងណាក្រៅពីអល់ឡោះ';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'នេះជួយយើងកំណត់ការរំលឹក និងតាមដានវឌ្ឍនភាពរបស់អ្នក។';

  @override
  String get tigerSEye => 'ភ្នែកខ្លា';

  @override
  String get today => 'ថ្ងៃនេះ';

  @override
  String get total => 'សរុប';

  @override
  String get totalHasanat => 'ហាសាណាត់សរុប';

  @override
  String get trackProgress => 'តាមដានវឌ្ឍនភាព';

  @override
  String get trackYourReadingAndAchievements =>
      'តាមដានការអាន និងសមិទ្ធផលរបស់អ្នក។';

  @override
  String get tryAgain => 'ព្យាយាមម្តងទៀត';

  @override
  String get undo => 'មិនធ្វើវិញ';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'ដោះសោរចនាបថ និងការតុបតែងកម្មវិធីទាំងអស់';

  @override
  String get usageGuidelines => 'គោលការណ៍ណែនាំការប្រើប្រាស់';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'សូមប្រើ Quran Pro ដោយគោរព សម្រាប់ការគោរពប្រណិប័តន៍ផ្ទាល់ខ្លួន ការសិក្សា និងទម្លាប់អ៊ីស្លាមប្រចាំថ្ងៃ។';

  @override
  String get viewAll => 'មើលទាំងអស់';

  @override
  String get w => 'ល';

  @override
  String get welcome => 'សូមស្វាគមន៍';

  @override
  String get west => 'លិច';

  @override
  String get yaHayyuYaQayyum => 'យ៉ា ហៃយូ យ៉ា កយយូម';

  @override
  String get youReAllSet => 'រួចរាល់ហើយ!';

  @override
  String get yourProgress => 'វឌ្ឍនភាពរបស់អ្នក';

  @override
  String get continueLabel => 'បន្ត';

  @override
  String get amethyst => 'អាមេទីស';

  @override
  String get indonesian => 'ឥណ្ឌូនេស៊ី';

  @override
  String get turkish => 'តួកគី';

  @override
  String get vietnamese => 'វៀតណាម';

  @override
  String get turquoise => 'ទួកកូអ៊ីស';

  @override
  String get wood => 'ឈើ';

  @override
  String get left => 'នៅសល់';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'ទទួលបានការបំផុសគំនិតនៅលើអេក្រង់ដើមរបស់អ្នក។';

  @override
  String get settings => 'ការកំណត់';

  @override
  String get rounds => 'ជុំ';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'ការរំលឹកការសូត្រសឡាត និងម៉ោងរោទ៍ពេញអេក្រង់';

  @override
  String get holyMessage => 'ការរំលឹកប្រចាំថ្ងៃ';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'ការកំណត់កម្មវិធីទាំងអស់នៅកន្លែងតែមួយ';

  @override
  String get aboutQuranProDescription =>
      'ម៉ោងសឡាត គីប្លា ការអានគម្ពីរ Quran និងតាសប៊ីហ៍ នៅក្នុងដៃគូប្រចាំថ្ងៃតែមួយ។';

  @override
  String get feedbackDescription =>
      'ផ្ញើមតិកែលម្អទៅ support@quranpro.app។ ការណែនាំរបស់អ្នកជួយកែលម្អសឡាត Quran គីប្លា និងតាសប៊ីហ៍។';

  @override
  String get stopAudio => 'បញ្ឈប់សំឡេង';

  @override
  String get previousAyah => 'អាយ៉ះមុន';

  @override
  String get nextAyah => 'អាយ៉ះបន្ទាប់';

  @override
  String get reminderRing => 'បើកសំឡេង';

  @override
  String get reminderVibrate => 'ញ័រតែប៉ុណ្ណោះ';

  @override
  String get reminderSilent => 'បិទ';

  @override
  String get darkMode => 'ម៉ូដងងឹត';

  @override
  String get unlimited => 'គ្មានកំណត់';

  @override
  String get skip => 'រំលង';

  @override
  String get productUnavailableFriendly =>
      'ទំនិញនេះមិនមានទេនៅពេលនេះ។ សូមព្យាយាមម្តងទៀតនៅពេលក្រោយ។';

  @override
  String get restorePurchases => 'ស្ដារការទិញ';

  @override
  String get calibratingCompass =>
      'កំពុងកែតម្រូវ… ផ្លាស់ទីទូរស័ព្ទរបស់អ្នកជាលេខ 8';

  @override
  String get estimatedLocation => 'ទីតាំងប៉ាន់ស្មាន';

  @override
  String get exploreMore => 'ស្វែងរក';

  @override
  String get dailyToolkit => 'ឧបករណ៍អ៊ីស្លាមប្រចាំថ្ងៃ';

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
  String get namesOfAllah => 'ព្រះនាមទាំង 99 របស់អល់ឡោះ';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'ស្វែងរកឈ្មោះ ឬអត្ថន័យ';

  @override
  String get noNamesFound => 'រកមិនឃើញឈ្មោះទេ';

  @override
  String get islamicCalendar => 'ប្រតិទិនអ៊ីស្លាម';

  @override
  String get hijriCalendarSubtitle =>
      'កាលបរិច្ឆេទ Hijri និងព្រឹត្តិការណ៍អ៊ីស្លាម';

  @override
  String get upcomingIslamicEvents => 'ព្រឹត្តិការណ៍ខាងមុខ';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ក្នុងរយៈពេល $count ថ្ងៃ',
      one: 'ថ្ងៃស្អែក',
      zero: 'ថ្ងៃនេះ',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ចូលឆ្នាំថ្មីអ៊ីស្លាម';

  @override
  String get eventAshura => 'ថ្ងៃអាស៊ូរ៉ា';

  @override
  String get eventMawlid => 'មាវលីដ អាន់-នាប៊ី';

  @override
  String get eventIsraMiraj => 'អ៊ីស្រា និងមីរ៉ាជ';

  @override
  String get eventMidShaban => 'កណ្តាលខែសាអ្បាន';

  @override
  String get eventRamadanStart => 'ការចាប់ផ្តើម Ramadan';

  @override
  String get eventLaylatAlQadr => 'ឡៃឡាតុល កទ្រ';

  @override
  String get eventEidAlFitr => 'អេដអាល់-ហ្វិតរ៍';

  @override
  String get eventArafah => 'ថ្ងៃអារ៉ាហ្វះ';

  @override
  String get eventEidAlAdha => 'អេដអាល់-អាដហា';

  @override
  String get hijriDateNote =>
      'កាលបរិច្ឆេទ Hijri ត្រូវបានគណនា (អ៊ុម អាល់-គូរ៉ា) ហើយអាចខុសគ្នាមួយថ្ងៃពីការមើលព្រះច័ន្ទក្នុងតំបន់របស់អ្នក។';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'អ្នកដែលល្អបំផុតក្នុងចំណោមអ្នករាល់គ្នា គឺអ្នកដែលមានសីលធម៌ និងចរិតល្អបំផុត។ (សាហ៊ីហ៍ ប៊ូខារី)';

  @override
  String get holyMessageText2 =>
      'អល់ឡោះមិនទតមើលរូបរាង និងទ្រព្យសម្បត្តិរបស់អ្នកទេ ប៉ុន្តែទ្រង់ទតមើលចិត្ត និងអំពើរបស់អ្នក។ (មូស្លីម)';

  @override
  String get holyMessageText3 =>
      'អំពើដែលអល់ឡោះស្រឡាញ់បំផុត គឺអំពើដែលធ្វើជាប្រចាំបំផុត ទោះបីតិចក៏ដោយ។ (ប៊ូខារី)';

  @override
  String get holyMessageText4 =>
      'ភាពស្លូតបូតជាសញ្ញានៃជំនឿ ហើយអ្នកណាគ្មានភាពស្លូតបូត អ្នកនោះគ្មានជំនឿទេ។ (មូស្លីម)';

  @override
  String get holyMessageText5 => 'ចូរនិយាយពាក្យល្អ ឬនៅស្ងៀម។ (ប៊ូខារី)';

  @override
  String get aboutTagline =>
      'ដៃគូប្រចាំថ្ងៃរបស់អ្នកសម្រាប់សឡាត Quran និងការរំលឹកដល់អល់ឡោះ។';

  @override
  String get aboutFeaturesTitle => 'មានអ្វីខ្លះនៅខាងក្នុង';

  @override
  String get aboutFeaturePrayerTitle => 'ម៉ោងសឡាត និង Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'ម៉ោងត្រឹមត្រូវតាមទីតាំងរបស់អ្នក ជាមួយម៉ោងរោទ៍ Adhan ពេញអេក្រង់។';

  @override
  String get aboutFeatureQiblaTitle => 'ទិសគីប្លា';

  @override
  String get aboutFeatureQiblaBody =>
      'ត្រីវិស័យចង្អុលទៅកាអ្បះ មិនថាអ្នកនៅទីណាទេ។';

  @override
  String get aboutFeatureQuranTitle => 'អាន Quran';

  @override
  String get aboutFeatureQuranBody =>
      'សូរ៉ះទាំង 114 ជាមួយចំណាំទំព័រ ដើម្បីបន្តពីកន្លែងដែលអ្នកឈប់។';

  @override
  String get aboutFeatureTasbihTitle => 'តាសប៊ីហ៍ឌីជីថល';

  @override
  String get aboutFeatureTasbihBody => 'រាប់ dhikr របស់អ្នកដោយប៉ះតែម្តង។';

  @override
  String get aboutFeatureNamesTitle => 'ព្រះនាមទាំង 99 និងប្រតិទិនអ៊ីស្លាម';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna កាលបរិច្ឆេទ Hijri និងបុណ្យអ៊ីស្លាម។';

  @override
  String get aboutFeatureReminderTitle => 'ការរំលឹកប្រចាំថ្ងៃ និងស៊េរី';

  @override
  String get aboutFeatureReminderBody =>
      'ហាឌីស៊ីតមួយរៀងរាល់ថ្ងៃ និងស៊េរីដែលជួយឱ្យអ្នកបន្តជាប់ជានិច្ច។';

  @override
  String get prayerTracker => 'កម្មវិធីតាមដានសឡាត';

  @override
  String get prayerTrackerSubtitle => 'សម្គាល់សឡាតនៅពេលសូត្ររួច';

  @override
  String prayedToday(int count) {
    return 'បានសូត្រសឡាត $count/5 ថ្ងៃនេះ';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'សម្គាល់ $prayer ថាបានសូត្រ';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer មិនទាន់ចាប់ផ្តើមទេ';
  }

  @override
  String get tapTimelineToMark => 'ចុចលើម៉ោងសឡាតដើម្បីសម្គាល់';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer ត្រូវបានសម្គាល់ថាបានសូត្រ (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ស៊េរី $count ថ្ងៃ',
      one: 'ស៊េរី 1 ថ្ងៃ',
      zero: 'មិនទាន់មានស៊េរី',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'អត្រាបញ្ចប់';

  @override
  String get totalPrayersLogged => 'សឡាតដែលបានកត់ត្រា';

  @override
  String get todayPrayers => 'ថ្ងៃនេះ';

  @override
  String get fullDayStreakHint => 'ស៊េរីរាប់ថ្ងៃដែលបានសម្គាល់សឡាតទាំងប្រាំ។';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'ផ្តោតលើការគោរពប្រណិប័តន៍របស់អ្នកទាំងស្រុង ដោយគ្មានការផ្សាយពាណិជ្ជកម្ម។';

  @override
  String get paywallChoosePlan => 'ជ្រើសរើសគម្រោងរបស់អ្នក';

  @override
  String paywallContinue(String price) {
    return 'បន្ត · $price';
  }

  @override
  String get paywallOneTimeNote => 'ការបង់ប្រាក់តែម្តង។ មិនមែនជាការជាវទេ។';

  @override
  String get paywallBenefitNoAds => 'គ្មានការផ្សាយពាណិជ្ជកម្មនៅលើអេក្រង់ណាមួយ';

  @override
  String get paywallBenefitFocus => 'អាន Quran និងសូត្រសឡាតដោយគ្មានការរំខាន';

  @override
  String get paywallBenefitLifetime => 'បង់តែម្តង រក្សាទុកជារៀងរហូត';

  @override
  String get paywallBenefitSupport =>
      'គាំទ្រការអាប់ដេតនាពេលអនាគតរបស់ Quran Pro';

  @override
  String get paywallLifetime => 'ពេញមួយជីវិត';

  @override
  String get periodModeTitle => 'ម៉ូដរដូវ';

  @override
  String get periodModeOff =>
      'ផ្អាកការតាមដានក្នុងថ្ងៃដែលអ្នកមិនសូត្រសឡាត។ ស៊េរីរបស់អ្នកត្រូវបានរក្សាទុក។';

  @override
  String periodModeOn(String date) {
    return 'បើកតាំងពី $date។ ថ្ងៃទាំងនេះមិនកាត់ផ្តាច់ស៊េរីរបស់អ្នកទេ។';
  }

  @override
  String get periodExcusedDay => 'ទទួលការលើកលែង';

  @override
  String get periodLongPressHint =>
      'ចុចឱ្យយូរលើកាលបរិច្ឆេទ ដើម្បីសម្គាល់ជាថ្ងៃទទួលការលើកលែង។';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'ថ្ងៃសុក្រ៖ ត្រៀមខ្លួនសម្រាប់ Jumu\'ah និងអាន Surah Al-Kahf។';

  @override
  String get fridayReminderSetting => 'ការរំលឹកថ្ងៃសុក្រ';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah និង Surah Al-Kahf ថ្ងៃសុក្រ ម៉ោង 10:00';

  @override
  String get azkarMorning => 'Azkar ពេលព្រឹក';

  @override
  String get azkarEvening => 'Azkar ពេលល្ងាច';

  @override
  String get azkarMorningReminderBody =>
      'ចាប់ផ្តើមថ្ងៃរបស់អ្នកជាមួយការរំលឹកពេលព្រឹក។';

  @override
  String get azkarEveningReminderBody => 'ដល់ពេលរំលឹកពេលល្ងាចហើយ។';

  @override
  String get azkarReminderSetting => 'ការរំលឹក Azkar';

  @override
  String get azkarReminderSettingSubtitle =>
      'ព្រឹកម៉ោង 7:00 និងល្ងាចម៉ោង 17:00';

  @override
  String get islamicRemindersChannel => 'ការរំលឹកអ៊ីស្លាម';

  @override
  String get addHomeWidget => 'បន្ថែមវិដជេតទៅអេក្រង់ដើម';

  @override
  String get addHomeWidgetSubtitle => 'សឡាតបន្ទាប់ និងការរាប់ថយក្រោយមើលភ្លាមៗ';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcher របស់អ្នកមិនអាចបន្ថែមវិដជេតពីកម្មវិធីបានទេ។ ចុចអេក្រង់ដើមឱ្យយូរ បើកវិដជេត ហើយជ្រើសរើស Quran Pro។';

  @override
  String get countdownNotification => 'ការរាប់ថយក្រោយក្នុងការជូនដំណឹង';

  @override
  String get countdownNotificationSubtitle =>
      'រក្សាសឡាតបន្ទាប់ និងពេលវេលាដែលនៅសល់ក្នុងរបារជូនដំណឹង';

  @override
  String get azkarTitle => 'Dua និង Azkar';

  @override
  String get azkarSubtitle => 'ការរំលឹកប្រចាំថ្ងៃពី Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'ធ្វើម្តងទៀត $count×';
  }

  @override
  String get azkarTapToCount => 'ប៉ះកាតដើម្បីរាប់';

  @override
  String get azkarDone => 'រួចរាល់';

  @override
  String get azkarAllDone => 'រួចរាល់ទាំងអស់។ សូមឱ្យអល់ឡោះទទួលពីអ្នក។';

  @override
  String get azkarReset => 'ចាប់ផ្តើមឡើងវិញ';

  @override
  String azkarSource(String source) {
    return 'ប្រភព៖ $source';
  }

  @override
  String get azkarCatMorning => 'ព្រឹក';

  @override
  String get azkarCatEvening => 'ល្ងាច';

  @override
  String get azkarCatAfterPrayer => 'ក្រោយសឡាត';

  @override
  String get azkarCatSleep => 'មុនគេង';

  @override
  String get azkarCatWaking => 'ពេលភ្ញាក់';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'វិហារអ៊ីស្លាម';

  @override
  String get azkarCatHome => 'ចេញពី និងចូលផ្ទះ';

  @override
  String get azkarCatFood => 'ការបរិភោគ';

  @override
  String get azkarCatTravel => 'ការធ្វើដំណើរ';

  @override
  String get azkarCatDistress => 'ការថប់បារម្ភ និងទុក្ខលំបាក';

  @override
  String get azkarCatForgiveness => 'ការសុំអភ័យទោស';

  @override
  String get azkarCatPraise => 'ការសរសើរអល់ឡោះ';

  @override
  String get widgetPromptTitle => 'ម៉ោងសឡាតនៅលើអេក្រង់ដើម';

  @override
  String get widgetPromptBody =>
      'មើលសឡាតបន្ទាប់ និងការរាប់ថយក្រោយបន្តផ្ទាល់ ដោយមិនចាំបាច់បើកកម្មវិធី។';

  @override
  String get widgetPromptAdd => 'បន្ថែមវិដជេត';

  @override
  String get widgetPromptLater => 'ពេលក្រោយ';

  @override
  String get khatmTitle => 'កម្មវិធីរៀបចំ Khatm';

  @override
  String get khatmSubtitle => 'អាន Quran ឱ្យចប់តាមកាលវិភាគ';

  @override
  String get khatmChoosePlan => 'អាន Quran ឱ្យចប់ក្នុងរយៈពេល';

  @override
  String khatmDays(int days) {
    return '$days ថ្ងៃ';
  }

  @override
  String get khatmStart => 'ចាប់ផ្តើមគម្រោង';

  @override
  String get khatmToday => 'ការអានថ្ងៃនេះ';

  @override
  String khatmPages(int from, int to) {
    return 'ទំព័រ $from – $to';
  }

  @override
  String get khatmMarkDone => 'ខ្ញុំបានអានចំណែកថ្ងៃនេះ';

  @override
  String get khatmTodayDone => 'ចំណែកថ្ងៃនេះបានរួចរាល់';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ទំព័រ';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'នៅសល់ $days ថ្ងៃ';
  }

  @override
  String get khatmCurrentPage => 'ទំព័រដែលបានអាន';

  @override
  String get khatmFinished => 'អ្នកបានអាន Quran ចប់ហើយ! សូមឱ្យអល់ឡោះទទួល។';

  @override
  String get khatmStartAgain => 'ចាប់ផ្តើម khatm ថ្មី';

  @override
  String khatmCompleted(int count) {
    return 'khatm ដែលបានបញ្ចប់៖ $count';
  }

  @override
  String get khatmChangePlan => 'ប្តូរគម្រោង';

  @override
  String get qadaTitle => 'សឡាត Qada';

  @override
  String get qadaSubtitle => 'តាមដានសឡាតដែលខកខាន ដើម្បីសូត្រសងវិញ';

  @override
  String qadaOwedTotal(int count) {
    return 'សឡាត $count ត្រូវសូត្រសង';
  }

  @override
  String qadaMadeUp(int count) {
    return 'បានសូត្រសង $count';
  }

  @override
  String get qadaMakeUp => 'សូត្រសងមួយ';

  @override
  String get qadaEstimate => 'បន្ថែមថ្ងៃដែលខកខាន';

  @override
  String get qadaEstimateHint => 'បន្ថែមសឡាតនីមួយៗមួយក្នុងមួយថ្ងៃ';

  @override
  String get qadaDaysField => 'ថ្ងៃ';

  @override
  String get qadaAdd => 'បន្ថែម';

  @override
  String khatmPerDay(int pages) {
    return 'ប្រហែល $pages ទំព័រក្នុងមួយថ្ងៃ';
  }

  @override
  String get zakatTitle => 'កម្មវិធីគណនា Zakat';

  @override
  String get zakatSubtitle => '2.5% នៃប្រាក់សន្សំលើសពី nisab';

  @override
  String get zakatAssets => 'អ្វីដែលអ្នកមាន';

  @override
  String get zakatCash => 'សាច់ប្រាក់ និងសមតុល្យធនាគារ';

  @override
  String get zakatGoldGrams => 'មាស (ក្រាម)';

  @override
  String get zakatSilverGrams => 'ប្រាក់ (ក្រាម)';

  @override
  String get zakatInvestments => 'ការវិនិយោគ និងទំនិញពាណិជ្ជកម្ម';

  @override
  String get zakatReceivables => 'ប្រាក់ដែលគេជំពាក់អ្នក';

  @override
  String get zakatDebts => 'បំណុលដែលដល់កំណត់ឥឡូវនេះ';

  @override
  String get zakatPrices => 'តម្លៃថ្ងៃនេះ (ក្នុងមួយក្រាម)';

  @override
  String get zakatGoldPrice => 'តម្លៃមាស';

  @override
  String get zakatSilverPrice => 'តម្លៃប្រាក់';

  @override
  String get zakatNisabBasis => 'Nisab ផ្អែកលើ';

  @override
  String get zakatGoldNisab => 'មាស (85 ក្រាម)';

  @override
  String get zakatSilverNisab => 'ប្រាក់ (595 ក្រាម)';

  @override
  String get zakatNetWealth => 'ទ្រព្យដែលត្រូវបង់ Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat ដែលត្រូវបង់';

  @override
  String get zakatBelowNisab => 'ក្រោម nisab៖ មិនចាំបាច់បង់ zakat ទេ។';

  @override
  String get zakatNeedPrice => 'បញ្ចូលតម្លៃមាស ឬប្រាក់ ដើម្បីគណនា nisab។';

  @override
  String get zakatDisclaimer =>
      'Zakat ត្រូវបង់លើទ្រព្យដែលរក្សាទុកពេញមួយឆ្នាំតាមច័ន្ទគតិ។ សម្រាប់ករណីពិសេស សូមសួរអ្នកប្រាជ្ញ។';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar និងការបួសរបស់អ្នក';

  @override
  String ramadanDaysUntil(int days) {
    return 'នៅសល់ $days ថ្ងៃដល់ Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'ថ្ងៃទី $day នៃ Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor បញ្ចប់';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'ដល់ Iftar';

  @override
  String get ramadanUntilSuhoor => 'ដល់ Suhoor បញ្ចប់';

  @override
  String get ramadanFastLog => 'ការបួសរបស់ខ្ញុំ';

  @override
  String ramadanFastCount(int count, int total) {
    return 'បានបួស $count / $total ថ្ងៃ';
  }

  @override
  String get ramadanFastHint => 'ប៉ះថ្ងៃមួយដើម្បីសម្គាល់ថាបានបួស។';

  @override
  String get ramadanSuhoorReminder => 'ការរំលឹក Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 នាទីមុន Fajr ក្នុងអំឡុង Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'ដល់ពេល Suhoor ហើយ';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr នៅម៉ោង $time។ សូមញ៉ាំ និងផឹកមុនពេលនោះ។';
  }

  @override
  String get ramadanNeedLocation => 'ត្រូវការម៉ោងសឡាតសម្រាប់ Suhoor និង Iftar។';

  @override
  String get ramadanDuaIftar => 'Dua ពេល Iftar';

  @override
  String get azkarCatIftar => 'ការបើកបួស';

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
  String get verseOfTheDay => 'Ayah ប្រចាំថ្ងៃ';

  @override
  String get shortcutsNow => 'ឥឡូវនេះ';

  @override
  String get shortcutKhatmToday => 'ការអាន Quran ថ្ងៃនេះ';

  @override
  String get shortcutStartKhatm => 'រៀបចំ khatm';

  @override
  String get hifzTitle => 'ទន្ទេញ';

  @override
  String get hifzSubtitle => 'អានអាយ៉ះម្តងហើយម្តងទៀតរហូតដល់ចាំ';

  @override
  String hifzRange(int from, int to) {
    return 'អាយ៉ះ $from – $to';
  }

  @override
  String get hifzRepeatEach => 'អានអាយ៉ះនីមួយៗម្តងទៀត';

  @override
  String get hifzRounds => 'អានជួរទាំងមូលម្តងទៀត';

  @override
  String get hifzEndless => 'រហូតដល់ខ្ញុំឈប់';

  @override
  String get hifzHideText => 'លាក់អត្ថបទអារ៉ាប់';

  @override
  String get hifzHideTextHint => 'ប៉ះអាយ៉ះមួយដើម្បីពិនិត្យខ្លួនឯង';

  @override
  String get hifzStart => 'ចាប់ផ្តើមទន្ទេញ';

  @override
  String get hifzStop => 'ឈប់';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'អាយ៉ះ $ayah · $rep/$reps · ជុំទី $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'មគ្គុទេសក៍ Wudu និងសឡាត';

  @override
  String get guideSubtitle => 'ម្តងមួយជំហាន';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'សឡាត';

  @override
  String get guideNote =>
      'ធ្វើតាមការអនុវត្តទូទៅរបស់ស៊ុននី។ ព័ត៌មានលម្អិតមួយចំនួនខុសគ្នារវាងមាស្ហាប់ សូមធ្វើតាមអ្វីដែលអ្នកបានរៀន។';

  @override
  String guideStep(int n) {
    return 'ជំហានទី $n';
  }

  @override
  String get wudu1T => 'ចេតនា និង Bismillah';

  @override
  String get wudu1B =>
      'ដាក់ចេតនាក្នុងចិត្តដើម្បីធ្វើ wudu បន្ទាប់មកនិយាយ Bismillah។';

  @override
  String get wudu2T => 'លាងដៃ';

  @override
  String get wudu2B => 'លាងដៃទាំងពីរដល់កដៃបីដង រួមទាំងចន្លោះម្រាមដៃផង។';

  @override
  String get wudu3T => 'ខ្ពុរមាត់';

  @override
  String get wudu3B => 'ដាក់ទឹកក្នុងមាត់ ក្រឡុក ហើយស្តោះចេញ បីដង។';

  @override
  String get wudu4T => 'លាងច្រមុះ';

  @override
  String get wudu4B =>
      'ស្រូបទឹកចូលច្រមុះដោយដៃស្តាំ ហើយសម្រាក់ចេញដោយដៃឆ្វេង បីដង។';

  @override
  String get wudu5T => 'លាងមុខ';

  @override
  String get wudu5B =>
      'លាងមុខទាំងមូល ចាប់ពីគែមសក់ដល់ចង្កា និងពីត្រចៀកមួយទៅត្រចៀកមួយ បីដង។';

  @override
  String get wudu6T => 'លាងដៃដល់ទ្រនុង';

  @override
  String get wudu6B =>
      'លាងដៃស្តាំពីចុងម្រាមដៃរហូតដល់ទ្រនុងដៃរួមទាំងទ្រនុងបីដង បន្ទាប់មកដៃឆ្វេង។';

  @override
  String get wudu7T => 'ជូតក្បាល';

  @override
  String get wudu7B => 'ដោយដៃសើម ជូតក្បាលពីមុខទៅក្រោយ ហើយត្រឡប់មកមុខវិញ មួយដង។';

  @override
  String get wudu8T => 'ជូតត្រចៀក';

  @override
  String get wudu8B =>
      'ជូតខាងក្នុងត្រចៀកដោយម្រាមចង្អុល និងខាងក្រោយដោយមេដៃ មួយដង។';

  @override
  String get wudu9T => 'លាងជើង';

  @override
  String get wudu9B =>
      'លាងជើងស្តាំរហូតដល់កជើងរួមទាំងកជើងបីដង រួមទាំងចន្លោះម្រាមជើងផង បន្ទាប់មកជើងឆ្វេង។';

  @override
  String get wudu10T => 'Dua បន្ទាប់ពី wudu';

  @override
  String get wudu10B => 'ធ្វើសាក្សី ហើយសូមអល់ឡោះជម្រះអ្នក។';

  @override
  String get salah1T => 'បែរមុខទៅគីប្លា';

  @override
  String get salah1B =>
      'ឈរបែរមុខទៅគីប្លាជាមួយ wudu ហើយដាក់ចេតនាសឡាតក្នុងចិត្ត។';

  @override
  String get salah2T => 'Takbir ចាប់ផ្តើម';

  @override
  String get salah2B => 'លើកដៃឡើង ហើយនិយាយ Allahu Akbar ដើម្បីចាប់ផ្តើម។';

  @override
  String get salah3T => 'ឈរ និងសូត្រ';

  @override
  String get salah3B =>
      'ដាក់ដៃស្តាំលើដៃឆ្វេង។ សូត្រ Surah Al-Fatiha បន្ទាប់មកសូរ៉ះផ្សេង ឬអាយ៉ះខ្លះ។';

  @override
  String get salah4T => 'ឱនកាយ (rukoo)';

  @override
  String get salah4B =>
      'និយាយ Allahu Akbar ហើយឱនកាយដោយខ្នងត្រង់ និងដៃលើជង្គង់។';

  @override
  String get salah5T => 'ងើបពី rukoo';

  @override
  String get salah5B =>
      'ងើបឈរពេលនិយាយឃ្លាទីមួយ បន្ទាប់មកនិយាយឃ្លាទីពីរនៅពេលឈរត្រង់។';

  @override
  String get salah6T => 'ក្រាប (sujood)';

  @override
  String get salah6B =>
      'និយាយ Allahu Akbar ហើយក្រាបដោយថ្ងាស និងច្រមុះ បាតដៃទាំងពីរ ជង្គង់ទាំងពីរ និងម្រាមជើង។';

  @override
  String get salah7T => 'អង្គុយរវាង sujood ទាំងពីរ';

  @override
  String get salah7B =>
      'និយាយ Allahu Akbar អង្គុយមួយភ្លែត បន្ទាប់មកធ្វើ sujood ទីពីរតាមរបៀបដូចគ្នា។ នោះបញ្ចប់ rak\'ah មួយ។';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'ក្រោយ rak\'ah ទីពីរនីមួយៗ អង្គុយ ហើយសូត្រ tashahhud។';

  @override
  String get salah9T => 'ការសូមពរដល់ព្យាការី';

  @override
  String get salah9B =>
      'ក្នុងការអង្គុយចុងក្រោយ បន្ទាប់ពី tashahhud សូមពរដល់ព្យាការី ﷺ។';

  @override
  String get salah10T => 'Salam បញ្ចប់';

  @override
  String get salah10B =>
      'បែរមុខទៅស្តាំ ហើយបន្ទាប់មកទៅឆ្វេង ដោយនិយាយ As-salamu alaykum wa rahmatullah រាល់ពេល។';

  @override
  String get salahRakahs =>
      'Rak\'ah កាតព្វកិច្ច៖ Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return 'បានសម្រាប់ $prayer';
  }

  @override
  String get prayerDoneAccept => 'សូមអល់ឡោះទទួលសឡាតរបស់អ្នក';

  @override
  String prayerDoneToday(int count) {
    return 'ថ្ងៃនេះ៖ សឡាត $count/5';
  }

  @override
  String get prayerDoneAllFive => 'បានសឡាតទាំងប្រាំនៅថ្ងៃនេះ!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ហាសាណាត';
  }

  @override
  String get prayerDoneContinue => 'បន្ត';

  @override
  String get prayerDoneDouble => 'x2 · មើលពាណិជ្ជកម្ម';

  @override
  String get prayerDoneDoubled => 'ទ្វេដងហើយ!';

  @override
  String get alarmStop => 'ឈប់';

  @override
  String get alarmSwipeHint => 'អូសឡើងលើ ឬចុះក្រោមដើម្បីឈប់';

  @override
  String get alarmOpenApp => 'បើកកម្មវិធី';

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
  String get splashAdsNotice => 'សកម្មភាពនេះអាចមានពាណិជ្ជកម្ម';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'បន្ទាប់ពី$fajr និងបន្ទាប់ពី$asr';
  }

  @override
  String get azkarDoneToday => 'បានធ្វើហើយថ្ងៃនេះ';

  @override
  String get skinsTitle => 'រចនាប័ទ្ម';

  @override
  String get skinsSettingsSubtitle => 'រចនាប័ទ្មកម្មវិធី និងគ្រាប់ទាស្ប៊ីហ៍';

  @override
  String get skinsTabApp => 'រចនាប័ទ្មកម្មវិធី';

  @override
  String get skinsTabBeads => 'គ្រាប់ទាស្ប៊ីហ៍';

  @override
  String get skinEmerald => 'ត្បូងមរកត';

  @override
  String get skinEmeraldDesc => 'មរកតចាស់ជាមួយមាសទន់';

  @override
  String get skinDesert => 'ព្រលប់វាលខ្សាច់';

  @override
  String get skinDesertDesc => 'ខ្សាច់កក់ក្ដៅ ពន្លឺអំពើរ ទួលខ្សាច់';

  @override
  String get skinMedina => 'រាត្រីម៉ាឌីណះ';

  @override
  String get skinMedinaDesc =>
      'ពណ៌ឥណ្ឌីហ្គោអធ្រាត្រ ព្រះច័ន្ទកន្ត្រាក់ និងផ្កាយ';

  @override
  String get skinAndalus => 'ត្បូងទទឹមអាន់ដាលូស';

  @override
  String get skinAndalusDesc =>
      'ពណ៌ក្រហមស្រាទំពាំងបាយជូរ និងមាសផ្កាឈូក នៅក្រោមក្លោងទ្វារក្បាលសេះ';

  @override
  String get skinIsfahan => 'ក្បឿងអ៊ីស្ហ្វាហាន';

  @override
  String get skinIsfahanDesc => 'ក្បឿងពណ៌ទួគ័រ្វយ៉ូសជាមួយផ្កាយប្រាំបីជ្រុង';

  @override
  String get skinAmethyst => 'ត្បូងអម៉ែទីស';

  @override
  String get skinAmethystDesc => 'រាត្រីពណ៌ស្វាយជាមួយរង្វង់ឆ្លាក់ជាប់គ្នា';

  @override
  String get skinOnyxGold => 'អូនីក្ស និងមាស';

  @override
  String get skinOnyxGoldDesc => 'ខ្មៅងងឹត បន្ទះឈើមាសសុទ្ធ និងស៊ុម';

  @override
  String get skinRamadan => 'រាត្រីរ៉ាម៉ាដាន';

  @override
  String get skinRamadanDesc => 'ខៀវរាជ ចង្កៀងមាស ដំបូលមូល និងព្រះច័ន្ទ';

  @override
  String get beadWood => 'ឈើអាហ្គារ៉ូ';

  @override
  String get beadJade => 'ត្បូងជេដពណ៌បៃតង';

  @override
  String get beadOnyx => 'ត្បូងអូនីក្សខ្មៅ';

  @override
  String get beadLapis => 'ឡាពីស ឡាហ្សូលី';

  @override
  String get beadCarnelian => 'ត្បូងកាណេលៀនក្រហម';

  @override
  String get beadPearl => 'ត្បូងមុក្តា';

  @override
  String get beadAmethyst => 'ត្បូងអម៉ែទីស';

  @override
  String get beadTurquoise => 'ត្បូងទួគ័រ្វយ៉ូស';

  @override
  String get beadTigersEye => 'ភ្នែកខ្លា';

  @override
  String get beadGolden => 'ក្បាច់មាស';

  @override
  String get skinInUse => 'កំពុងប្រើ';

  @override
  String get skinApply => 'ប្រើ';

  @override
  String get skinFree => 'ឥតគិតថ្លៃ';

  @override
  String get skinLocked => 'ចាក់សោ';

  @override
  String skinUnlockHasanat(String count) {
    return 'ឈានដល់ Hasanat $count';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'ឈានដល់ទិក្រ $count';
  }

  @override
  String get skinWatchAd => 'មើលពាណិជ្ជកម្ម៖ សាកល្បង ៣ ថ្ងៃ';

  @override
  String get skinPremiumOnly => 'សម្រាប់ Premium ប៉ុណ្ណោះ';

  @override
  String get skinGetPremium => 'ដោះសោជារៀងរហូតជាមួយ Premium';

  @override
  String get skinAdNotReady =>
      'ពាណិជ្ជកម្មមិនទាន់រួចរាល់ទេ។ សូមព្យាយាមម្ដងទៀតបន្តិចទៀត។';

  @override
  String skinUnlockedToast(String name) {
    return '$name ត្រូវបានដោះសោ!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat របស់អ្នក៖ $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'ទិក្ររបស់អ្នក៖ $count';
  }

  @override
  String get skinChooseBeads => 'ជ្រើសរើសគ្រាប់';

  @override
  String skinTrialLeft(String time) {
    return 'សាកល្បង · នៅសល់ $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name ត្រូវបានដោះសោ ៣ ថ្ងៃ';
  }

  @override
  String get skinRamadanFreeHint => 'ឥតគិតថ្លៃរៀងរាល់ខែរ៉ាម៉ាដាន';

  @override
  String get skinsTabFrames => 'ស៊ុម';

  @override
  String get frameHint => 'ស៊ុមជុំវិញចំណងជើងស៊ូរ៉ះ។ ឥតគិតថ្លៃទាំងអស់។';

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
  String get frameNone => 'គ្មានស៊ុម';

  @override
  String get frameCartouche => 'កាតូស';

  @override
  String get frameClassic => 'មាសបុរាណ';

  @override
  String get frameMihrab => 'ក្លោងមីហ្រាប';

  @override
  String get frameOttoman => 'អូតូម៉ង់';

  @override
  String get frameStar => 'ចុងផ្កាយ';

  @override
  String get frameVine => 'ក្បាច់វល្លិ';

  @override
  String get frameBeads => 'ស៊ុមត្បូងមុក្តា';

  @override
  String get frameRoyal => 'មកុដរាជ';

  @override
  String get notificationPermissionNeeded =>
      'សូមអនុញ្ញាតការជូនដំណឹងក្នុងការកំណត់ ដើម្បីទទួលការរំលឹកនេះ។';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'ស្បែក និងគ្រាប់ថ្មី៖ សាកល្បងទាំងអស់ដោយឥតគិតថ្លៃ 7 ថ្ងៃ។ នៅសល់ $time';
  }

  @override
  String get newBadge => 'ថ្មី';

  @override
  String get iapSuccessTitle => 'ការទិញបានបញ្ចប់';

  @override
  String iapSuccessBody(String product) {
    return '$product ឥឡូវនេះជារបស់អ្នកហើយ។ សូមអរគុណដែលគាំទ្រកម្មវិធី!';
  }

  @override
  String get iapRestoredTitle => 'ការទិញបានស្ដារឡើងវិញ';

  @override
  String iapRestoredBody(String product) {
    return '$product ដំណើរការម្ដងទៀតនៅលើឧបករណ៍នេះ។';
  }

  @override
  String get iapFailedTitle => 'ការទិញមិនបានជោគជ័យ';

  @override
  String get iapFailedBody =>
      'គ្មានការកាត់ប្រាក់ពីអ្នកទេ។ សូមពិនិត្យការតភ្ជាប់ និងវិធីបង់ប្រាក់ រួចព្យាយាមម្ដងទៀត។';

  @override
  String get iapUnlockSkins => 'បានដោះសោរាល់ស្បែក និងគ្រាប់តាស្ប៊ីហ៍ទាំងអស់';

  @override
  String get iapChooseTheme => 'ជ្រើសរើសស្បែក';

  @override
  String get hifzGuide =>
      'ចុចទីនេះដើម្បីទន្ទេញ៖ ធ្វើម្ដងទៀតនូវអាយ៉ាត់ ហើយលាក់អត្ថបទដើម្បីសាកល្បងខ្លួនឯង';

  @override
  String get gotIt => 'យល់ហើយ';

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
  String get alarmVibrateOnly => 'ញ័រតែប៉ុណ្ណោះសម្រាប់ការបួងសួងនេះ';

  @override
  String get prayerAlertQuestion => 'តើត្រូវជូនដំណឹងម៉ោងបួងសួងយ៉ាងដូចម្តេច?';

  @override
  String get prayerAlertAdhan => 'អាហ្សាន';

  @override
  String get prayerAlertChangeLater =>
      'អ្នកអាចប្តូរវាសម្រាប់ការបួងសួងនីមួយៗនៅលើទំព័រដើម។';

  @override
  String get inviteFriends => 'អញ្ជើញមិត្តភក្តិ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'ទទួលបាន $points ពិន្ទុ រៀងរាល់ថ្ងៃដែលអ្នកអញ្ជើញ';
  }

  @override
  String get inviteSheetTitle => 'អញ្ជើញមិត្តភក្តិ ទទួលបានពិន្ទុ';

  @override
  String get inviteRewardYou => 'អ្នក ម្ដងក្នុងមួយថ្ងៃ';

  @override
  String get inviteRewardFriend => 'មិត្តរបស់អ្នក ពេលដំឡើង';

  @override
  String get inviteDoneToday => 'បានទទួលហើយថ្ងៃនេះ សូមត្រឡប់មកវិញថ្ងៃស្អែក';

  @override
  String get inviteSheetBody =>
      'ចែករំលែក Quran Pro ដើម្បីកុំឲ្យមិត្តភក្តិរបស់អ្នករំលងសឡាត់។ ពិន្ទុអាចដោះសោរូបរាង និងគ្រាប់តាស់ប៊ីះ។';

  @override
  String get inviteShareButton => 'ចែករំលែកតំណអញ្ជើញ';

  @override
  String inviteShareMessage(int points, String link) {
    return 'អាស្សាឡាមូអាឡៃគុំ! ខ្ញុំប្រើ Quran Pro សម្រាប់ម៉ោងសឡាត់ ជាមួយអាហ្សាន គីបឡា និងគួរអាន។ ដំឡើងតាមតំណរបស់ខ្ញុំ ហើយទទួលបាន $points ពិន្ទុឥតគិតថ្លៃ៖ $link';
  }

  @override
  String get inviteWelcomeTitle => 'កាដូស្វាគមន៍ពីមិត្តរបស់អ្នក';

  @override
  String get pointsTaskInvite => 'អញ្ជើញមិត្តម្នាក់';

  @override
  String get appNewsSetting => 'ព័ត៌មានកម្មវិធី';

  @override
  String get appNewsSettingSubtitle =>
      'បច្ចុប្បន្នភាពកម្មវិធី និងការរំលឹកម្ដងម្កាល';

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
