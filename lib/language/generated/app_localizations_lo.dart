// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lao (`lo`).
class AppLocalizationsLo extends AppLocalizations {
  AppLocalizationsLo([String locale = 'lo']) : super(locale);

  @override
  String get week => 'ອາທິດ';

  @override
  String get month => 'ເດືອນ';

  @override
  String get lifetime => 'ຕະຫຼອດຊີວິດ';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'ພັກຈາກວຽກຂອງທ່ານ ແລະ ແບ່ງເວລາໃຫ້ອັລລໍຮ໌.';

  @override
  String get prayerAlarmDefaultName => 'ລະໝາດ';

  @override
  String productUnavailable(Object id) {
    return 'ຜະລິດຕະພັນ $id ບໍ່ສາມາດຊື້ໄດ້.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'ຊື້ $productId ສຳເລັດແລ້ວ!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'ກູ້ຄືນການຊື້ $productId ແລ້ວ!';
  }

  @override
  String daysCount(Object count) {
    return '$count ມື້';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ໃກ້ຮອດ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'ໄລຍະທາງໄປມັກກະຫ໌: $distance ກມ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'ເຕືອນຂ້ອຍອີກໃນ $minutes ນາທີ';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'ຮອດເວລາລະໝາດ $prayerName ແລ້ວ';
  }

  @override
  String roundValue(Object round) {
    return 'ຮອບ: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'ເລືອກ $language ແລ້ວ';
  }

  @override
  String juzNumber(Object juz) {
    return 'ຈຸສ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'ໜ້າ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ຮິສບ໌ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ອາຢັດ $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ອາຢັດ';
  }

  @override
  String ayahNo(Object ayah) {
    return 'ເລກອາຍະ: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current ຈາກ $total ອາຍະ';
  }

  @override
  String get selectSurah => 'ເລືອກຊູເລາະ';

  @override
  String get meccan => 'ມັກກະ';

  @override
  String get medinan => 'ມະດີນະ';

  @override
  String levelNumber(Object level) {
    return 'ລະດັບ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(ຊູເລາະ ອານ-ບາເກາະເລາະ 2:238)';

  @override
  String get text1juz => '1 ຈຸສ';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 ໜ້າ';

  @override
  String get text100dhikr => '100 ຊິກຣ໌';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 ໜ້າ';

  @override
  String get text28cclearsky => '28°C - ທ້ອງຟ້າແຈ່ມໃສ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 ໜ້າ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'ກ່ຽວກັບ';

  @override
  String get aboutQuranPro => 'ກ່ຽວກັບ Quran Pro';

  @override
  String get activity => 'ກິດຈະກຳ';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'ກຳລັງໂຫຼດໂຄສະນາ. ກະລຸນາລອງໃໝ່ໃນອີກບໍ່ດົນ.';

  @override
  String get addCustomDhikr => 'ເພີ່ມຊິກຣ໌ກຳນົດເອງ';

  @override
  String get addCustomDhikr2 => 'ເພີ່ມຊິກຣ໌ກຳນົດເອງ';

  @override
  String get addDhikr => 'ເພີ່ມຊິກຣ໌';

  @override
  String get adjustPosition => 'ປັບຕຳແໜ່ງ';

  @override
  String get afternoon => 'ຕອນບ່າຍ';

  @override
  String get alMasjidAlHaram => 'ອານ-ມັສຈິດ ອານ-ຮາຣອມ';

  @override
  String get alhamdulillahiRabbilAlamin => 'ອັນຮໍາດຸລິນລາຮິ ຣັບບິນ ອາລາມີນ';

  @override
  String get alignedToQibla => 'ຫັນຕົງກັບກິບລັດແລ້ວ';

  @override
  String get allPraiseIsDueToAllah => 'ການສັນລະເສີນທັງໝົດເປັນຂອງອັລລໍຮ໌';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'ຄຸນສົມບັດພຣີເມຍມທັງໝົດໃນລາຄາຫຼຸດ';

  @override
  String get allInOneQuranApp => 'ແອັບກຸຣອານຄົບຈົບໃນອັນດຽວ';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'ອັລລໍຮ໌ພຽງພໍສຳລັບຂ້ອຍແລ້ວ ບໍ່ມີພຣະເຈົ້າອື່ນນອກຈາກພຣະອົງ';

  @override
  String get allahIsTheGreatest => 'ອັລລໍຮ໌ຊົງຍິ່ງໃຫຍ່ທີ່ສຸດ';

  @override
  String get allahuAkbar => 'ອັລລໍຮູ ອັກບັຣ໌';

  @override
  String get allahummaSalliAlaMuhammad => 'ອັລລໍຮຸມມາ ຊັນລີ ອາລາ ມູຮໍາມັດ';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'ອະນຸຍາດສິດເຂົ້າເຖິງທີ່ຕັ້ງ ຫຼື ແຕະລອງໃໝ່ ເພື່ອໃຊ້ຕາຕະລາງສຳຮອງ.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'ອະນຸຍາດການແຈ້ງເຕືອນ ເພື່ອຮັບເວລາລະໝາດ ແລະ ການເຕືອນປະຈຳວັນ.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'ອະນຸຍາດໃຫ້ແອັບເຮັດວຽກຢູ່ເບື້ອງຫຼັງ';

  @override
  String get app => 'ແອັບ';

  @override
  String get arabic => 'ອາຣັບ';

  @override
  String get asr => 'ອັສຣ໌';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'ອາອູຊຸ ບິນລາຮິ ມິນ ອັຊ-ຊັຍຕໍານິຣ໌ ຣໍຈີມ';

  @override
  String get avg => 'ສະເລ່ຍ';

  @override
  String get ayah => 'ອາຢັດ';

  @override
  String get batteryOptimization => 'ການປັບແຕ່ງແບັດເຕີຣີ';

  @override
  String get beautifulWidgets => 'ວິດເຈັດສວຍງາມ';

  @override
  String get bestValue => 'ຄຸ້ມຄ່າທີ່ສຸດ';

  @override
  String get blackOnyx => 'ໂອນິກສີດຳ';

  @override
  String get bookmarks => 'ບຸກມາກ';

  @override
  String get brightIvoryInterface => 'ໜ້າຈໍສີງາຊ້າງສົດໃສ';

  @override
  String get calculatingDistance => 'ກຳລັງຄຳນວນໄລຍະທາງ...';

  @override
  String get calibrateYourDirection => 'ປັບທິດທາງຂອງທ່ານ';

  @override
  String get cancel => 'ຍົກເລີກ';

  @override
  String get change => 'ປ່ຽນ';

  @override
  String get changeTasbihMode => 'ປ່ຽນໂໝດຕັສບີຫ໌ບໍ?';

  @override
  String get chooseDhikr => 'ເລືອກຊິກຣ໌';

  @override
  String get chooseDisplayLanguage => 'ເລືອກພາສາທີ່ສະແດງ';

  @override
  String get chooseTheme => 'ເລືອກຮູບແບບ';

  @override
  String get chooseYourPreferredLanguage => 'ເລືອກພາສາທີ່ທ່ານມັກ';

  @override
  String get clickOrSwipeToCount => 'ກົດ ຫຼື ປັດເພື່ອນັບ';

  @override
  String get close => 'ປິດ';

  @override
  String get closeCustomGoal => 'ປິດເປົ້າໝາຍກຳນົດເອງ';

  @override
  String get completeAtLeast33Dhikr => 'ເຮັດຊິກຣ໌ຢ່າງໜ້ອຍ 33 ຄັ້ງ';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'ເຊື່ອມຫົວໃຈຂອງທ່ານກັບກຸຣອານອັນສັກສິດ.';

  @override
  String get continueReading => 'ອ່ານຕໍ່';

  @override
  String get countsPerRound => 'ຈຳນວນນັບຕໍ່ຮອບ';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'ຈັດຄັງສະສົມຂອງທ່ານດ້ວຍແກ້ວມະນີທາງຈິດວິນຍານທີ່ປະດິດຢ່າງປານີດ.';

  @override
  String get current => 'ປັດຈຸບັນ';

  @override
  String get current2 => 'ປັດຈຸບັນ';

  @override
  String get currentLocationToMecca => 'ຈາກທີ່ຕັ້ງປັດຈຸບັນໄປມັກກະຫ໌';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'ຄວາມຄືບໜ້າປັດຈຸບັນຈະຖືກຕັ້ງໃໝ່ສຳລັບໂໝດໃໝ່.';

  @override
  String get currentStreak => 'ຕໍ່ເນື່ອງປັດຈຸບັນ';

  @override
  String get custom => 'ກຳນົດເອງ';

  @override
  String get customDhikr => 'ຊິກຣ໌ກຳນົດເອງ';

  @override
  String get customGoal => 'ເປົ້າໝາຍກຳນົດເອງ';

  @override
  String get customPrayerSounds => 'ສຽງລະໝາດກຳນົດເອງ';

  @override
  String get dailyGoal => 'ເປົ້າໝາຍປະຈຳວັນ';

  @override
  String get dailyQuests => 'ພາລະກິດປະຈຳວັນ';

  @override
  String get dailyQuranReminder => 'ການເຕືອນອ່ານກຸຣອານປະຈຳວັນ';

  @override
  String get dailyReminders => 'ການເຕືອນປະຈຳວັນ';

  @override
  String get dailyTasbih => 'ຕັສບີຫ໌ປະຈຳວັນ';

  @override
  String get dark => 'ມືດ';

  @override
  String get dawn => 'ຮຸ່ງເຊົ້າ';

  @override
  String get debug => 'ດີບັກ';

  @override
  String get dhikr => 'ຊິກຣ໌';

  @override
  String get dhikrActivity => 'ກິດຈະກຳຊິກຣ໌';

  @override
  String get dhuAlHijjah => 'ຊຸ ອານ-ຮິຈຈະຫ໌';

  @override
  String get dhuAlQadah => 'ຊຸ ອານ-ກັອດດະຫ໌';

  @override
  String get dhuhr => 'ຊູຮຣ໌';

  @override
  String get direction => 'ທິດທາງ';

  @override
  String get disableBatteryOptimization => 'ປິດການປັບແຕ່ງແບັດເຕີຣີ';

  @override
  String get disableOptimization => 'ປິດການປັບແຕ່ງ';

  @override
  String get distance => 'ໄລຍະທາງ';

  @override
  String get e => 'ອ';

  @override
  String get eGHasbunallah => 'ຕົວຢ່າງ: ຮັສບຸນັລລໍຮ໌';

  @override
  String get east => 'ຕາເວັນອອກ';

  @override
  String get enableAutoStart => 'ເປີດການເລີ່ມອັດຕະໂນມັດ';

  @override
  String get enableNotifications => 'ເປີດການແຈ້ງເຕືອນ';

  @override
  String get notificationsEnabled => 'ເປີດການແຈ້ງເຕືອນແລ້ວ';

  @override
  String get enableReminders => 'ເປີດການເຕືອນ';

  @override
  String get english => 'ອັງກິດ';

  @override
  String get enterYourName => 'ໃສ່ຊື່ຂອງທ່ານ';

  @override
  String get equipped => 'ກຳລັງໃຊ້';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'ທຸກສິ່ງທີ່ທ່ານຕ້ອງການເພື່ອປະສົບການກຸຣອານທີ່ດີກວ່າ.';

  @override
  String get fajr => 'ຟັຈຣ໌';

  @override
  String get feedback => 'ຄຳຕິຊົມ';

  @override
  String get first => 'ທຳອິດ';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ເພື່ອຜົນທີ່ແມ່ນຍຳທີ່ສຸດ ໃຫ້ວາງໂທລະສັບຂອງທ່ານໃຫ້ຮາບພຽງ ແລະ ຫ່າງຈາກວັດຖຸແມ່ເຫຼັກ.';

  @override
  String get free => 'ຟຣີ';

  @override
  String get fullBundle => 'ຊຸດເຕັມ';

  @override
  String get getAnAdFreeExperienceForever =>
      'ຮັບປະສົບການທີ່ບໍ່ມີໂຄສະນາຕະຫຼອດໄປ';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'ຮັບການເຕືອນໃຫ້ອ່ານ ແລະ ຮັກສາຄວາມສະໝ່ຳສະເໝີ.';

  @override
  String get getStarted => 'ເລີ່ມຕົ້ນ';

  @override
  String get gloryAndPraiseBeToAllah =>
      'ມະຫາບໍລິສຸດ ແລະ ການສັນລະເສີນເປັນຂອງອັລລໍຮ໌';

  @override
  String get gloryBeToAllah => 'ມະຫາບໍລິສຸດແດ່ອັລລໍຮ໌';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'ມະຫາບໍລິສຸດແດ່ອັລລໍຮ໌ຜູ້ຊົງຍິ່ງໃຫຍ່';

  @override
  String get goToHome => 'ໄປໜ້າຫຼັກ';

  @override
  String get goldenEngraved => 'ສະຫຼັກລາຍທອງ';

  @override
  String get greenJade => 'ຫຍົກສີຂຽວ';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ຮ່າໂນ້ຍ, ຫວຽດນາມ';

  @override
  String get haptic => 'ການສັ່ນ';

  @override
  String get hasanatHub => 'ສູນຮາຊານາດ';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ຮັສບີຢັລລໍຮູ ລາ ອິລາຮາ ອິນລາ ຮູວາ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ໜ້າຫຼັກ';

  @override
  String get howYourDataIsHandled => 'ຂໍ້ມູນຂອງທ່ານຖືກຈັດການແນວໃດ';

  @override
  String get iSeekForgivenessFromAllah => 'ຂ້ອຍຂໍອະໄພໂທດຈາກອັລລໍຮ໌';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ຂ້ອຍຂໍຄວາມຄຸ້ມຄອງຈາກອັລລໍຮ໌ໃຫ້ພົ້ນຈາກຊັຍຕໍານຜູ້ຖືກສາບແຊ່ງ';

  @override
  String get immediateAlerts => 'ການແຈ້ງເຕືອນທັນທີ';

  @override
  String get inTheNameOfAllah => 'ໃນພຣະນາມຂອງອັລລໍຮ໌';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ແທ້ຈິງ ພວກເຮົາເປັນຂອງອັລລໍຮ໌ ແລະ ຈະກັບຄືນສູ່ພຣະອົງ';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'ອິນນາ ລິນລາຮິ ວະ ອິນນາ ອິລັຍຮິ ຣໍຈິອູນ';

  @override
  String get isha => 'ອິຊາ';

  @override
  String get jumadaAlAwwal => 'ຈຸມາດາ ອານ-ອາວັນ';

  @override
  String get jumadaAlThani => 'ຈຸມາດາ ອານ-ຊານີ';

  @override
  String get juz => 'ຈຸສ';

  @override
  String get juz2 => 'ຈຸສ';

  @override
  String get keepAdhanAlarmsReliable => 'ຮັກສາໃຫ້ໂມງປຸກອາຊານເຊື່ອຖືໄດ້';

  @override
  String get keepItUpYouReDoingGreat => 'ສູ້ຕໍ່ໄປ! ທ່ານເຮັດໄດ້ດີຫຼາຍ.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'ຮັກສາໃຫ້ການເອີ້ນອາຊານເຊື່ອຖືໄດ້ ເຖິງແມ່ນວ່າແອັບຈະຖືກປິດ.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'ລາ ເຮົາລາ ວະ ລາ ກຸວວາຕາ ອິນລາ ບິນລາຮ໌';

  @override
  String get laIlahaIllallah => 'ລາ ອິລາຮາ ອິນລັລລໍຮ໌';

  @override
  String get language => 'ພາສາ';

  @override
  String get lapisLazuli => 'ລາພິສ ລາຊູລີ';

  @override
  String get last7Days => '7 ມື້ຜ່ານມາ';

  @override
  String get later => 'ພາຍຫຼັງ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'ມາເລີ່ມການເດີນທາງອັນງົດງາມຂອງທ່ານກັບກຸຣອານກັນເທາະ.';

  @override
  String get letSPersonalizeYourExperience =>
      'ມາປັບແຕ່ງປະສົບການ\nຂອງທ່ານກັນເທາະ';

  @override
  String get light => 'ແຈ້ງ';

  @override
  String get lightMode => 'ໂໝດແຈ້ງ';

  @override
  String get listenToOrReadAnyAyahToday => 'ຟັງ ຫຼື ອ່ານອາຢັດໃດກໍໄດ້ໃນມື້ນີ້';

  @override
  String get locating => 'ກຳລັງຫາທີ່ຕັ້ງ...';

  @override
  String get location => 'ທີ່ຕັ້ງ';

  @override
  String get locationPermissionsAreDenied => 'ສິດເຂົ້າເຖິງທີ່ຕັ້ງຖືກປະຕິເສດ';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'ສິດເຂົ້າເຖິງທີ່ຕັ້ງຖືກປະຕິເສດຖາວອນ.';

  @override
  String get locationServicesAreDisabled => 'ບໍລິການທີ່ຕັ້ງຖືກປິດ.';

  @override
  String get longestStreak => 'ຕໍ່ເນື່ອງດົນທີ່ສຸດ';

  @override
  String get maghrib => 'ມັຄຣິບ';

  @override
  String get maybeLater => 'ໄວ້ພາຍຫຼັງ';

  @override
  String get meccaSaudiArabia => 'ມັກກະຫ໌, ຊາອຸດີອາຣະເບຍ';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'ໂອ້ພຣະຜູ້ເປັນເຈົ້າຂອງຂ້ອຍ ຂໍຊົງອະໄພ ແລະ ເມດຕາ';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'ໂອ້ພຣະຜູ້ເປັນເຈົ້າຂອງຂ້ອຍ ຂ້ອຍຕ້ອງການສິ່ງດີທີ່ພຣະອົງປະທານລົງມາ';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'ໂອ້ພຣະຜູ້ເປັນເຈົ້າຂອງຂ້ອຍ ຂໍຊົງເພີ່ມພູນຄວາມຮູ້ແກ່ຂ້ອຍ';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'ໂອ້ພຣະຜູ້ເປັນເຈົ້າຂອງຂ້ອຍ ຂໍຊົງເຮັດໃຫ້ງ່າຍ ຢ່າເຮັດໃຫ້ຍາກ';

  @override
  String get n => 'ໜ';

  @override
  String get nameOptional => 'ຊື່ (ບໍ່ບັງຄັບ)';

  @override
  String get next => 'ຕໍ່ໄປ';

  @override
  String get nextDhikr => 'ຊິກຣ໌ຕໍ່ໄປ';

  @override
  String get nextPrayer => 'ລະໝາດຕໍ່ໄປ';

  @override
  String get night => 'ກາງຄືນ';

  @override
  String get nightEmeraldInterface => 'ໜ້າຈໍມໍລະກົດຍາມກາງຄືນ';

  @override
  String get noBookmarksYet => 'ຍັງບໍ່ມີບຸກມາກ';

  @override
  String get noon => 'ຕອນທ່ຽງ';

  @override
  String get north => 'ເໜືອ';

  @override
  String get northeast => 'ຕາເວັນອອກສ່ຽງເໜືອ';

  @override
  String get northwest => 'ຕາເວັນຕົກສ່ຽງເໜືອ';

  @override
  String get notificationsAlarm => 'ການແຈ້ງເຕືອນ ແລະ ໂມງປຸກ';

  @override
  String get notificationsForPrayerTimes => 'ການແຈ້ງເຕືອນສຳລັບເວລາລະໝາດ';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'ໂອ້ອັລລໍຮ໌ ຂໍຊົງປະທານພອນແກ່ມູຮໍາມັດ';

  @override
  String get oEverLivingOSustainer =>
      'ໂອ້ຜູ້ຊົງມີຊີວິດນິລັນດອນ ໂອ້ຜູ້ຊົງຄ້ຳຈຸນ';

  @override
  String get openAutoStart => 'ເປີດການຕັ້ງຄ່າເລີ່ມອັດຕະໂນມັດ';

  @override
  String get optimizeAdhanPerformance => 'ປັບປະສິດທິພາບອາຊານ';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'ໂອ້ພຣະຜູ້ເປັນເຈົ້າຂອງພວກເຮົາ ຂໍຊົງປະທານສິ່ງດີແກ່ພວກເຮົາໃນໂລກນີ້';

  @override
  String get page => 'ໜ້າ';

  @override
  String get pearl => 'ໄຂ່ມຸກ';

  @override
  String get personalizeYourAdhanNotifications =>
      'ປັບແຕ່ງການແຈ້ງເຕືອນອາຊານຂອງທ່ານ';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'ການສັນລະເສີນເປັນຂອງອັລລໍຮ໌ ພຣະຜູ້ອະພິບານແຫ່ງສາກົນໂລກ';

  @override
  String get prayerAlarms => 'ໂມງປຸກລະໝາດ';

  @override
  String get prayerSchedule => 'ຕາຕະລາງລະໝາດ';

  @override
  String get prayerTimeNotifications => 'ການແຈ້ງເຕືອນເວລາລະໝາດ';

  @override
  String get prayerTimesAreLoading => 'ກຳລັງໂຫຼດເວລາລະໝາດ';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'ເວລາລະໝາດ, ກິບລັດ, ການອ່ານກຸຣອານ ແລະ ຕັສບີຫ໌ ໃນເພື່ອນຄູ່ໃຈປະຈຳວັນອັນດຽວ.';

  @override
  String get prayerQuranQibla => 'ລະໝາດ • ກຸຣອານ • ກິບລັດ';

  @override
  String get premiumThemes => 'ຮູບແບບພຣີເມຍມ';

  @override
  String get preparingYourSpiritualJourney =>
      'ກຳລັງກຽມການເດີນທາງທາງຈິດວິນຍານຂອງທ່ານ...';

  @override
  String get previousDhikr => 'ຊິກຣ໌ກ່ອນໜ້າ';

  @override
  String get privacyChoices => 'ຕົວເລືອກຄວາມເປັນສ່ວນຕົວ';

  @override
  String get privacyPolicy => 'ນະໂຍບາຍຄວາມເປັນສ່ວນຕົວ';

  @override
  String get qibla => 'ກິບລັດ';

  @override
  String get qiblaFinder => 'ເຄື່ອງຫາກິບລັດ';

  @override
  String get qiblaMap => 'ແຜນທີ່ກິບລະ';

  @override
  String get quran => 'ກຸຣອານ';

  @override
  String get quranPlayback => 'ການຫຼິ້ນສຽງກຸຣອານ';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro ນຳເອົາເວລາລະໝາດ, ກິບລັດ, ການອ່ານກຸຣອານ ແລະ ຕັສບີຫ໌ ມາລວມໄວ້ໃນເພື່ອນຄູ່ໃຈປະຈຳວັນອັນງ່າຍດາຍອັນດຽວ.';

  @override
  String get quranProPreferences => 'ການຕັ້ງຄ່າ Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro ເກັບການຕັ້ງຄ່າເລີ່ມຕົ້ນ ແລະ ຄວາມຄືບໜ້າໄວ້ໃນເຄື່ອງນີ້. ອາດມີການໃຊ້ຂໍ້ມູນວິເຄາະເພື່ອປັບປຸງຄວາມສະຖຽນ ແລະ ຄຸນນະພາບ.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro ເກັບຄວາມຄືບໜ້າຕັສບີຫ໌ຂອງທ່ານໄວ້ໃນເຄື່ອງນີ້. ອາດມີການໃຊ້ຂໍ້ມູນວິເຄາະເພື່ອປັບປຸງຄວາມສະຖຽນຂອງແອັບ ແລະ ຄຸນນະພາບຜະລິດຕະພັນ.';

  @override
  String get quranRecitation => 'ການອ່ານທຳນອງກຸຣອານ';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ຣັບບານາ ອາຕີນາ ຟິດ-ດຸນຢາ ຮາຊານະຫ໌';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ຣັບບີ ອິນນີ ລີມາ ອັນຊັລຕາ ອິລັຍຢາ ມິນ ໄຄຣິນ ຟາກີຣ໌';

  @override
  String get rabbiYassirWaLaTuassir => 'ຣັບບີ ຢັສສິຣ໌ ວະ ລາ ຕຸອັສສິຣ໌';

  @override
  String get rabbiZidniIlma => 'ຣັບບີ ຊິດນີ ອິລມາ';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ຣັບບິຄຟິຣ໌ ວັຣຮໍາ ວະ ອັນຕາ ໄຄຣຸຣ໌ ຣໍຮີມີນ';

  @override
  String get rabiAlAwwal => 'ຣາບີ ອານ-ອາວັນ';

  @override
  String get rabiAlThani => 'ຣາບີ ອານ-ຊານີ';

  @override
  String get rateApp => 'ໃຫ້ຄະແນນແອັບ';

  @override
  String get rateQuranPro => 'ໃຫ້ຄະແນນ Quran Pro';

  @override
  String get readListen => 'ອ່ານ ແລະ ຟັງ';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'ອ່ານກຸຣອານພ້ອມສຽງອ່ານທຳນອງອັນໄພເລາະ.';

  @override
  String get recent => 'ຫຼ້າສຸດ';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'ແນະນຳສຳລັບ Xiaomi, Oppo, Vivo ແລະ Huawei';

  @override
  String get redCarnelian => 'ຄາເນລຽນສີແດງ';

  @override
  String get remindMeAt => 'ເຕືອນຂ້ອຍເວລາ';

  @override
  String get removeAds => 'ລຶບໂຄສະນາ';

  @override
  String get requestingLocationPermission => 'ກຳລັງຂໍສິດເຂົ້າເຖິງທີ່ຕັ້ງ...';

  @override
  String get reset => 'ຕັ້ງໃໝ່';

  @override
  String get retry => 'ລອງໃໝ່';

  @override
  String get returnToCompass => 'ກັບໄປໜ້າເຂັມທິດ';

  @override
  String get s => 'ໃຕ້';

  @override
  String get save => 'ບັນທຶກ';

  @override
  String get saveGoal => 'ບັນທຶກເປົ້າໝາຍ';

  @override
  String get searchSurahNumberArabic => 'ຄົ້ນຫາຊູເລາະ, ເລກ, ອາຣັບ...';

  @override
  String get searchSurah => 'ຄົ້ນຫາຊູເລາະ...';

  @override
  String get selectLanguage => 'ເລືອກພາສາ';

  @override
  String get selectTheThemeYouLike => 'ເລືອກຮູບແບບທີ່ທ່ານມັກ';

  @override
  String get selectYourBead => 'ເລືອກລູກປັດຂອງທ່ານ';

  @override
  String get shop => 'ຮ້ານຄ້າ';

  @override
  String get shopCustomization => 'ຮ້ານຄ້າ ແລະ ການປັບແຕ່ງ';

  @override
  String get sound => 'ສຽງ';

  @override
  String get south => 'ໃຕ້';

  @override
  String get southeast => 'ຕາເວັນອອກສ່ຽງໃຕ້';

  @override
  String get southwest => 'ຕາເວັນຕົກສ່ຽງໃຕ້';

  @override
  String get specialOccasionsAndMore => 'ໂອກາດພິເສດ ແລະ ອື່ນໆ';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'ການໃຫ້ຄະແນນໃນຮ້ານຈະເຊື່ອມຕໍ່ເມື່ອລາຍການໃນຮ້ານພ້ອມແລ້ວ.';

  @override
  String get subhanallahiWaBihamdihi => 'ຊຸບຮານັລລໍຮິ ວະ ບີຮໍາດິຮິ';

  @override
  String get subhanallahilAzim => 'ຊຸບຮານັລລໍຮິນ ອາຊີມ';

  @override
  String get sunset => 'ຕາເວັນຕົກດິນ';

  @override
  String get supportQuranProOnTheStore => 'ສະໜັບສະໜູນ Quran Pro ໃນຮ້ານຄ້າ';

  @override
  String get surah => 'ຊູເລາະ';

  @override
  String get tasbih => 'ຕັສບີຫ໌';

  @override
  String get tasbihSettings => 'ການຕັ້ງຄ່າຕັສບີຫ໌';

  @override
  String get tellUsWhatToImprove => 'ບອກພວກເຮົາວ່າຄວນປັບປຸງຫຍັງ';

  @override
  String get termsOfUse => 'ເງື່ອນໄຂການນຳໃຊ້';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'ຂອບໃຈທີ່ໃຊ້ Quran Pro. ການໃຫ້ຄະແນນໃນຮ້ານຈະເຊື່ອມຕໍ່ເມື່ອລາຍການໃນຮ້ານພ້ອມແລ້ວ.';

  @override
  String get thereIsNoDeityExceptAllah => 'ບໍ່ມີພຣະເຈົ້າອື່ນນອກຈາກອັລລໍຮ໌';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'ບໍ່ມີອຳນາດ ແລະ ພະລັງໃດ ນອກຈາກດ້ວຍອັລລໍຮ໌';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ສິ່ງນີ້ຊ່ວຍໃຫ້ພວກເຮົາປັບການເຕືອນ ແລະ ຕິດຕາມຄວາມຄືບໜ້າຂອງທ່ານ.';

  @override
  String get tigerSEye => 'ຕາເສືອ';

  @override
  String get today => 'ມື້ນີ້';

  @override
  String get total => 'ລວມ';

  @override
  String get totalHasanat => 'ຮາຊານາດລວມ';

  @override
  String get trackProgress => 'ຕິດຕາມຄວາມຄືບໜ້າ';

  @override
  String get trackYourReadingAndAchievements =>
      'ຕິດຕາມການອ່ານ ແລະ ຜົນສຳເລັດຂອງທ່ານ.';

  @override
  String get tryAgain => 'ລອງອີກຄັ້ງ';

  @override
  String get undo => 'ຍົກເລີກການເຮັດ';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'ປົດລັອກຮູບແບບ ແລະ ການປັບແຕ່ງແອັບທັງໝົດ';

  @override
  String get usageGuidelines => 'ຄຳແນະນຳການນຳໃຊ້';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'ກະລຸນາໃຊ້ Quran Pro ດ້ວຍຄວາມເຄົາລົບ ສຳລັບການອິບາດັດສ່ວນຕົວ, ການສຶກສາ ແລະ ກິດວັດອິສລາມປະຈຳວັນ.';

  @override
  String get viewAll => 'ເບິ່ງທັງໝົດ';

  @override
  String get w => 'ຕ';

  @override
  String get welcome => 'ຍິນດີຕ້ອນຮັບ';

  @override
  String get west => 'ຕາເວັນຕົກ';

  @override
  String get yaHayyuYaQayyum => 'ຢາ ຮັຢຢູ ຢາ ກັຢຢູມ';

  @override
  String get youReAllSet => 'ພ້ອມແລ້ວ!';

  @override
  String get yourProgress => 'ຄວາມຄືບໜ້າຂອງທ່ານ';

  @override
  String get continueLabel => 'ສືບຕໍ່';

  @override
  String get amethyst => 'ອະເມທິສ';

  @override
  String get indonesian => 'ອິນໂດເນເຊຍ';

  @override
  String get turkish => 'ຕວກກີ';

  @override
  String get vietnamese => 'ຫວຽດນາມ';

  @override
  String get turquoise => 'ເທີຄວອຍ';

  @override
  String get wood => 'ໄມ້';

  @override
  String get left => 'ເຫຼືອ';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'ຮັບແຮງບັນດານໃຈຢູ່ໜ້າຈໍຫຼັກຂອງທ່ານ.';

  @override
  String get settings => 'ການຕັ້ງຄ່າ';

  @override
  String get rounds => 'ຮອບ';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'ການເຕືອນລະຫມາດ ແລະ ໂມງປຸກເຕັມຈໍ';

  @override
  String get holyMessage => 'ການເຕືອນປະຈຳວັນ';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'ການຕັ້ງຄ່າແອັບທັງໝົດຢູ່ບ່ອນດຽວ';

  @override
  String get aboutQuranProDescription =>
      'ເວລາລະຫມາດ, ກິບລະ, ການອ່ານ Quran ແລະ ຕັສບີຮ໌ ໃນເພື່ອນຮ່ວມທາງປະຈຳວັນດຽວ.';

  @override
  String get feedbackDescription =>
      'ສົ່ງຄຳຕິຊົມໄປທີ່ support@quranpro.app. ຄຳແນະນຳຂອງທ່ານຊ່ວຍປັບປຸງລະຫມາດ, Quran, ກິບລະ ແລະ ຕັສບີຮ໌.';

  @override
  String get stopAudio => 'ຢຸດສຽງ';

  @override
  String get previousAyah => 'ອາຍະກ່ອນໜ້າ';

  @override
  String get nextAyah => 'ອາຍະຖັດໄປ';

  @override
  String get reminderRing => 'ເປີດສຽງ';

  @override
  String get reminderVibrate => 'ສັ່ນເທົ່ານັ້ນ';

  @override
  String get reminderSilent => 'ປິດ';

  @override
  String get darkMode => 'ໂໝດມືດ';

  @override
  String get unlimited => 'ບໍ່ຈຳກັດ';

  @override
  String get skip => 'ຂ້າມ';

  @override
  String get productUnavailableFriendly =>
      'ລາຍການນີ້ບໍ່ສາມາດໃຊ້ໄດ້ໃນຕອນນີ້. ກະລຸນາລອງໃໝ່ພາຍຫຼັງ.';

  @override
  String get restorePurchases => 'ກູ້ຄືນການຊື້';

  @override
  String get calibratingCompass =>
      'ກຳລັງປັບທິດ… ເຄື່ອນໂທລະສັບຂອງທ່ານເປັນຮູບເລກ 8';

  @override
  String get estimatedLocation => 'ສະຖານທີ່ໂດຍປະມານ';

  @override
  String get exploreMore => 'ສຳຫຼວດ';

  @override
  String get dailyToolkit => 'ເຄື່ອງມືອິດສະລາມປະຈຳວັນ';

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
  String get namesOfAllah => '99 ພະນາມຂອງອັລລອຮ໌';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'ຄົ້ນຫາຊື່ ຫຼື ຄວາມໝາຍ';

  @override
  String get noNamesFound => 'ບໍ່ພົບຊື່';

  @override
  String get islamicCalendar => 'ປະຕິທິນອິດສະລາມ';

  @override
  String get hijriCalendarSubtitle => 'ວັນທີ Hijri ແລະ ເທດສະການອິດສະລາມ';

  @override
  String get upcomingIslamicEvents => 'ເຫດການທີ່ຈະມາເຖິງ';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ໃນອີກ $count ມື້',
      one: 'ມື້ອື່ນ',
      zero: 'ມື້ນີ້',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ປີໃໝ່ອິດສະລາມ';

  @override
  String get eventAshura => 'ວັນອາຊູຣອ';

  @override
  String get eventMawlid => 'ເມົາລິດ ອັນ-ນະບີ';

  @override
  String get eventIsraMiraj => 'ອິສຣອ ແລະ ມິອຣອຈ';

  @override
  String get eventMidShaban => 'ກາງເດືອນຊະອະບານ';

  @override
  String get eventRamadanStart => 'ເລີ່ມ Ramadan';

  @override
  String get eventLaylatAlQadr => 'ຄືນລັຍລະຕຸລ ກອດຣ໌';

  @override
  String get eventEidAlFitr => 'ອີດ ອັລ-ຟິຕຣ໌';

  @override
  String get eventArafah => 'ວັນອະຣະຟະ';

  @override
  String get eventEidAlAdha => 'ອີດ ອັລ-ອັດຮາ';

  @override
  String get hijriDateNote =>
      'ວັນທີ Hijri ຖືກຄິດໄລ່ (ອຸມ ອັລ-ກຸຣອ) ແລະ ອາດຕ່າງຈາກການເບິ່ງດວງຈັນໃນທ້ອງຖິ່ນຂອງທ່ານໜຶ່ງວັນ.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'ຜູ້ທີ່ດີທີ່ສຸດໃນບັນດາພວກເຈົ້າ ແມ່ນຜູ້ທີ່ມີມາລະຍາດ ແລະ ອຸປະນິໄສທີ່ດີທີ່ສຸດ. (ສະຫະຮີຫ໌ ບຸຄໍຣີ)';

  @override
  String get holyMessageText2 =>
      'ອັລລອຮ໌ບໍ່ໄດ້ເບິ່ງຮູບຮ່າງ ແລະ ຊັບສິນຂອງພວກເຈົ້າ ແຕ່ພຣະອົງເບິ່ງຫົວໃຈ ແລະ ການກະທຳຂອງພວກເຈົ້າ. (ມຸສລິມ)';

  @override
  String get holyMessageText3 =>
      'ການກະທຳທີ່ອັລລອຮ໌ຮັກທີ່ສຸດ ແມ່ນການກະທຳທີ່ເຮັດຢ່າງຕໍ່ເນື່ອງທີ່ສຸດ ເຖິງວ່າຈະນ້ອຍກໍຕາມ. (ບຸຄໍຣີ)';

  @override
  String get holyMessageText4 =>
      'ຄວາມເມດຕາເປັນເຄື່ອງໝາຍຂອງສັດທາ ແລະ ຜູ້ໃດບໍ່ມີເມດຕາ ຜູ້ນັ້ນບໍ່ມີສັດທາ. (ມຸສລິມ)';

  @override
  String get holyMessageText5 => 'ຈົ່ງເວົ້າຄຳດີ ຫຼື ຈົ່ງມິດງຽບ. (ບຸຄໍຣີ)';

  @override
  String get aboutTagline =>
      'ເພື່ອນຮ່ວມທາງປະຈຳວັນຂອງທ່ານສຳລັບລະຫມາດ, Quran ແລະ ການລະນຶກເຖິງອັລລອຮ໌.';

  @override
  String get aboutFeaturesTitle => 'ມີຫຍັງຢູ່ຂ້າງໃນ';

  @override
  String get aboutFeaturePrayerTitle => 'ເວລາລະຫມາດ ແລະ Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'ເວລາທີ່ຖືກຕ້ອງຕາມສະຖານທີ່ຂອງທ່ານ ພ້ອມໂມງປຸກ Adhan ເຕັມຈໍ.';

  @override
  String get aboutFeatureQiblaTitle => 'ທິດກິບລະ';

  @override
  String get aboutFeatureQiblaBody =>
      'ເຂັມທິດຊີ້ໄປຫາກະອ໌ບະຮ໌ ບໍ່ວ່າທ່ານຢູ່ບ່ອນໃດ.';

  @override
  String get aboutFeatureQuranTitle => 'ອ່ານ Quran';

  @override
  String get aboutFeatureQuranBody =>
      'ທັງ 114 ຊູເລາະ ພ້ອມບຸກມາກເພື່ອອ່ານຕໍ່ຈາກບ່ອນທີ່ຢຸດໄວ້.';

  @override
  String get aboutFeatureTasbihTitle => 'ຕັສບີຮ໌ດິຈິຕອນ';

  @override
  String get aboutFeatureTasbihBody => 'ນັບ dhikr ຂອງທ່ານດ້ວຍການແຕະດຽວ.';

  @override
  String get aboutFeatureNamesTitle => '99 ພະນາມ ແລະ ປະຕິທິນອິດສະລາມ';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, ວັນທີ Hijri ແລະ ວັນສຳຄັນອິດສະລາມ.';

  @override
  String get aboutFeatureReminderTitle => 'ການເຕືອນປະຈຳວັນ ແລະ ຕິດຕໍ່ກັນ';

  @override
  String get aboutFeatureReminderBody =>
      'ຮາດີດໜຶ່ງບົດທຸກວັນ ແລະ ສະຖິຕິຕິດຕໍ່ກັນທີ່ຊ່ວຍໃຫ້ທ່ານຕໍ່ເນື່ອງ.';

  @override
  String get prayerTracker => 'ຕິດຕາມການລະຫມາດ';

  @override
  String get prayerTrackerSubtitle => 'ໝາຍລະຫມາດເມື່ອລະຫມາດແລ້ວ';

  @override
  String prayedToday(int count) {
    return 'ລະຫມາດແລ້ວ $count/5 ມື້ນີ້';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'ໝາຍ $prayer ວ່າລະຫມາດແລ້ວ';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer ຍັງບໍ່ເລີ່ມ';
  }

  @override
  String get tapTimelineToMark => 'ແຕະເວລາລະມາດເພື່ອໝາຍ';

  @override
  String prayedHasanat(String prayer) {
    return 'ໝາຍ $prayer ວ່າລະຫມາດແລ້ວ (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ຕໍ່ເນື່ອງ $count ມື້',
      one: 'ຕໍ່ເນື່ອງ 1 ມື້',
      zero: 'ຍັງບໍ່ມີຊຸດຕໍ່ເນື່ອງ',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'ຄວາມສຳເລັດ';

  @override
  String get totalPrayersLogged => 'ລະຫມາດທີ່ບັນທຶກ';

  @override
  String get todayPrayers => 'ມື້ນີ້';

  @override
  String get fullDayStreakHint => 'ຊຸດຕໍ່ເນື່ອງນັບມື້ທີ່ໝາຍລະຫມາດຄົບທັງຫ້າ.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'ຕັ້ງໃຈກັບການນະມັດສະການຂອງທ່ານຢ່າງເຕັມທີ່ ໂດຍບໍ່ມີໂຄສະນາ.';

  @override
  String get paywallChoosePlan => 'ເລືອກແພັກເກັດຂອງທ່ານ';

  @override
  String paywallContinue(String price) {
    return 'ສືບຕໍ່ · $price';
  }

  @override
  String get paywallOneTimeNote => 'ຈ່າຍຄັ້ງດຽວ. ບໍ່ແມ່ນການສະໝັກສະມາຊິກ.';

  @override
  String get paywallBenefitNoAds => 'ບໍ່ມີໂຄສະນາໃນທຸກໜ້າຈໍ';

  @override
  String get paywallBenefitFocus => 'ອ່ານ Quran ແລະ ລະຫມາດໂດຍບໍ່ຖືກລົບກວນ';

  @override
  String get paywallBenefitLifetime => 'ຈ່າຍຄັ້ງດຽວ ໃຊ້ໄດ້ຕະຫຼອດໄປ';

  @override
  String get paywallBenefitSupport => 'ສະໜັບສະໜູນການອັບເດດ Quran Pro ໃນອະນາຄົດ';

  @override
  String get paywallLifetime => 'ຕະຫຼອດຊີວິດ';

  @override
  String get periodModeTitle => 'ໂໝດປະຈຳເດືອນ';

  @override
  String get periodModeOff =>
      'ຢຸດຕິດຕາມໃນມື້ທີ່ທ່ານບໍ່ລະຫມາດ. ຊຸດຕໍ່ເນື່ອງຂອງທ່ານຍັງຄົງຢູ່.';

  @override
  String periodModeOn(String date) {
    return 'ເປີດຕັ້ງແຕ່ $date. ມື້ເຫຼົ່ານີ້ບໍ່ເຮັດໃຫ້ຊຸດຕໍ່ເນື່ອງຂາດ.';
  }

  @override
  String get periodExcusedDay => 'ໄດ້ຮັບການຍົກເວັ້ນ';

  @override
  String get periodLongPressHint =>
      'ກົດຄ້າງທີ່ວັນທີເພື່ອໝາຍເປັນມື້ທີ່ໄດ້ຮັບການຍົກເວັ້ນ.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'ມື້ນີ້ວັນສຸກ: ກຽມຕົວສຳລັບ Jumu\'ah ແລະ ອ່ານ Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'ການເຕືອນວັນສຸກ';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah ແລະ Surah Al-Kahf, ວັນສຸກ 10:00';

  @override
  String get azkarMorning => 'Azkar ຕອນເຊົ້າ';

  @override
  String get azkarEvening => 'Azkar ຕອນແລງ';

  @override
  String get azkarMorningReminderBody =>
      'ເລີ່ມຕົ້ນມື້ຂອງທ່ານດ້ວຍການລະນຶກຕອນເຊົ້າ.';

  @override
  String get azkarEveningReminderBody => 'ເຖິງເວລາລະນຶກຕອນແລງແລ້ວ.';

  @override
  String get azkarReminderSetting => 'ການເຕືອນ Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'ເຊົ້າ 7:00 ແລະ ແລງ 17:00';

  @override
  String get islamicRemindersChannel => 'ການເຕືອນອິດສະລາມ';

  @override
  String get addHomeWidget => 'ເພີ່ມວິດເຈັດໜ້າຈໍຫຼັກ';

  @override
  String get addHomeWidgetSubtitle =>
      'ລະຫມາດຖັດໄປ ແລະ ການນັບຖອຍຫຼັງ ເບິ່ງໄດ້ໃນເບິ່ງດຽວ';

  @override
  String get addHomeWidgetUnsupported =>
      'ລັນເຊີຂອງທ່ານບໍ່ສາມາດເພີ່ມວິດເຈັດຈາກແອັບໄດ້. ກົດຄ້າງໜ້າຈໍຫຼັກ, ເປີດວິດເຈັດ ແລ້ວເລືອກ Quran Pro.';

  @override
  String get countdownNotification => 'ນັບຖອຍຫຼັງໃນການແຈ້ງເຕືອນ';

  @override
  String get countdownNotificationSubtitle =>
      'ເກັບລະຫມາດຖັດໄປ ແລະ ເວລາທີ່ເຫຼືອໄວ້ໃນແຖບແຈ້ງເຕືອນ';

  @override
  String get azkarTitle => 'Dua ແລະ Azkar';

  @override
  String get azkarSubtitle => 'ການລະນຶກປະຈຳວັນຈາກ Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'ເຮັດຊ້ຳ $count×';
  }

  @override
  String get azkarTapToCount => 'ແຕະບັດເພື່ອນັບ';

  @override
  String get azkarDone => 'ສຳເລັດ';

  @override
  String get azkarAllDone => 'ສຳເລັດທັງໝົດ. ຂໍໃຫ້ອັລລອຮ໌ຮັບຈາກທ່ານ.';

  @override
  String get azkarReset => 'ເລີ່ມໃໝ່';

  @override
  String azkarSource(String source) {
    return 'ແຫຼ່ງທີ່ມາ: $source';
  }

  @override
  String get azkarCatMorning => 'ຕອນເຊົ້າ';

  @override
  String get azkarCatEvening => 'ຕອນແລງ';

  @override
  String get azkarCatAfterPrayer => 'ຫຼັງລະຫມາດ';

  @override
  String get azkarCatSleep => 'ກ່ອນນອນ';

  @override
  String get azkarCatWaking => 'ເມື່ອຕື່ນນອນ';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'ມັດສະຍິດ';

  @override
  String get azkarCatHome => 'ອອກ ແລະ ເຂົ້າເຮືອນ';

  @override
  String get azkarCatFood => 'ການກິນ';

  @override
  String get azkarCatTravel => 'ການເດີນທາງ';

  @override
  String get azkarCatDistress => 'ຄວາມກັງວົນ ແລະ ທຸກໂສກ';

  @override
  String get azkarCatForgiveness => 'ການຂໍອະໄພໂທດ';

  @override
  String get azkarCatPraise => 'ການສັນລະເສີນອັລລອຮ໌';

  @override
  String get widgetPromptTitle => 'ເວລາລະຫມາດຢູ່ໜ້າຈໍຫຼັກ';

  @override
  String get widgetPromptBody =>
      'ເບິ່ງລະຫມາດຖັດໄປ ແລະ ການນັບຖອຍຫຼັງສົດໆ ໂດຍບໍ່ຕ້ອງເປີດແອັບ.';

  @override
  String get widgetPromptAdd => 'ເພີ່ມວິດເຈັດ';

  @override
  String get widgetPromptLater => 'ໄວ້ກ່ອນ';

  @override
  String get khatmTitle => 'ຕົວວາງແຜນ Khatm';

  @override
  String get khatmSubtitle => 'ອ່ານ Quran ຈົບທັງເຫຼັ້ມຕາມກຳນົດ';

  @override
  String get khatmChoosePlan => 'ອ່ານ Quran ໃຫ້ຈົບໃນ';

  @override
  String khatmDays(int days) {
    return '$days ມື້';
  }

  @override
  String get khatmStart => 'ເລີ່ມແຜນ';

  @override
  String get khatmToday => 'ການອ່ານມື້ນີ້';

  @override
  String khatmPages(int from, int to) {
    return 'ໜ້າ $from – $to';
  }

  @override
  String get khatmMarkDone => 'ຂ້ອຍອ່ານສ່ວນຂອງມື້ນີ້ແລ້ວ';

  @override
  String get khatmTodayDone => 'ສ່ວນຂອງມື້ນີ້ສຳເລັດແລ້ວ';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ໜ້າ';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'ເຫຼືອ $days ມື້';
  }

  @override
  String get khatmCurrentPage => 'ໜ້າທີ່ອ່ານແລ້ວ';

  @override
  String get khatmFinished => 'ທ່ານອ່ານ Quran ຈົບແລ້ວ! ຂໍໃຫ້ອັລລອຮ໌ຮັບ.';

  @override
  String get khatmStartAgain => 'ເລີ່ມ khatm ໃໝ່';

  @override
  String khatmCompleted(int count) {
    return 'khatm ທີ່ສຳເລັດ: $count';
  }

  @override
  String get khatmChangePlan => 'ປ່ຽນແຜນ';

  @override
  String get qadaTitle => 'ລະຫມາດ Qada';

  @override
  String get qadaSubtitle => 'ຕິດຕາມລະຫມາດທີ່ພາດເພື່ອຊົດເຊີຍ';

  @override
  String qadaOwedTotal(int count) {
    return 'ຕ້ອງຊົດເຊີຍ $count ລະຫມາດ';
  }

  @override
  String qadaMadeUp(int count) {
    return 'ຊົດເຊີຍແລ້ວ $count';
  }

  @override
  String get qadaMakeUp => 'ຊົດເຊີຍໜຶ່ງ';

  @override
  String get qadaEstimate => 'ເພີ່ມມື້ທີ່ພາດ';

  @override
  String get qadaEstimateHint => 'ເພີ່ມລະຫມາດລະໜຶ່ງຕໍ່ມື້';

  @override
  String get qadaDaysField => 'ມື້';

  @override
  String get qadaAdd => 'ເພີ່ມ';

  @override
  String khatmPerDay(int pages) {
    return 'ປະມານ $pages ໜ້າຕໍ່ມື້';
  }

  @override
  String get zakatTitle => 'ເຄື່ອງຄິດໄລ່ Zakat';

  @override
  String get zakatSubtitle => '2.5% ຂອງເງິນເກັບທີ່ເກີນ nisab';

  @override
  String get zakatAssets => 'ສິ່ງທີ່ທ່ານມີ';

  @override
  String get zakatCash => 'ເງິນສົດ ແລະ ຍອດເງິນທະນາຄານ';

  @override
  String get zakatGoldGrams => 'ຄຳ (ກຣາມ)';

  @override
  String get zakatSilverGrams => 'ເງິນ (ກຣາມ)';

  @override
  String get zakatInvestments => 'ການລົງທຶນ ແລະ ສິນຄ້າການຄ້າ';

  @override
  String get zakatReceivables => 'ເງິນທີ່ຄົນອື່ນຕິດໜີ້ທ່ານ';

  @override
  String get zakatDebts => 'ໜີ້ທີ່ຕ້ອງຈ່າຍດຽວນີ້';

  @override
  String get zakatPrices => 'ລາຄາມື້ນີ້ (ຕໍ່ກຣາມ)';

  @override
  String get zakatGoldPrice => 'ລາຄາຄຳ';

  @override
  String get zakatSilverPrice => 'ລາຄາເງິນ';

  @override
  String get zakatNisabBasis => 'Nisab ອີງຕາມ';

  @override
  String get zakatGoldNisab => 'ຄຳ (85 ກ.)';

  @override
  String get zakatSilverNisab => 'ເງິນ (595 ກ.)';

  @override
  String get zakatNetWealth => 'ຊັບສິນທີ່ຕ້ອງເສຍ Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat ທີ່ຕ້ອງຈ່າຍ';

  @override
  String get zakatBelowNisab => 'ຕ່ຳກວ່າ nisab: ບໍ່ຕ້ອງຈ່າຍ zakat.';

  @override
  String get zakatNeedPrice => 'ປ້ອນລາຄາຄຳ ຫຼື ເງິນ ເພື່ອຄິດໄລ່ nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat ຕ້ອງຈ່າຍສຳລັບຊັບສິນທີ່ຖືຄອບຄົບໜຶ່ງປີຈັນທະຄະຕິ. ສຳລັບກໍລະນີພິເສດ ກະລຸນາຖາມນັກວິຊາການ.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar ແລະ ການຖືສິນອົດຂອງທ່ານ';

  @override
  String ramadanDaysUntil(int days) {
    return 'ອີກ $days ມື້ຈະຮອດ Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'ມື້ທີ $day ຂອງ Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor ສິ້ນສຸດ';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'ຈົນຮອດ Iftar';

  @override
  String get ramadanUntilSuhoor => 'ຈົນກວ່າ Suhoor ສິ້ນສຸດ';

  @override
  String get ramadanFastLog => 'ການຖືສິນອົດຂອງຂ້ອຍ';

  @override
  String ramadanFastCount(int count, int total) {
    return 'ຖືສິນອົດແລ້ວ $count / $total ມື້';
  }

  @override
  String get ramadanFastHint => 'ແຕະມື້ເພື່ອໝາຍວ່າຖືສິນອົດແລ້ວ.';

  @override
  String get ramadanSuhoorReminder => 'ການເຕືອນ Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 ນາທີກ່ອນ Fajr ໃນລະຫວ່າງ Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'ເຖິງເວລາ Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr ເວລາ $time. ກິນ ແລະ ດື່ມກ່ອນເວລານັ້ນ.';
  }

  @override
  String get ramadanNeedLocation => 'ຕ້ອງການເວລາລະຫມາດສຳລັບ Suhoor ແລະ Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua ຕອນ Iftar';

  @override
  String get azkarCatIftar => 'ການເປີດຖືສິນອົດ';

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
  String get verseOfTheDay => 'Ayah ປະຈຳວັນ';

  @override
  String get shortcutsNow => 'ຕອນນີ້';

  @override
  String get shortcutKhatmToday => 'ການອ່ານ Quran ມື້ນີ້';

  @override
  String get shortcutStartKhatm => 'ວາງແຜນ khatm';

  @override
  String get hifzTitle => 'ທ່ອງຈຳ';

  @override
  String get hifzSubtitle => 'ເຮັດຊ້ຳອາຍະຈົນກວ່າຈະຈື່ໄດ້';

  @override
  String hifzRange(int from, int to) {
    return 'ອາຍະ $from – $to';
  }

  @override
  String get hifzRepeatEach => 'ເຮັດຊ້ຳແຕ່ລະອາຍະ';

  @override
  String get hifzRounds => 'ເຮັດຊ້ຳທັງຊ່ວງ';

  @override
  String get hifzEndless => 'ຈົນກວ່າຂ້ອຍຈະຢຸດ';

  @override
  String get hifzHideText => 'ເຊື່ອງຂໍ້ຄວາມພາສາອາຣັບ';

  @override
  String get hifzHideTextHint => 'ແຕະອາຍະເພື່ອກວດສອບຕົນເອງ';

  @override
  String get hifzStart => 'ເລີ່ມທ່ອງຈຳ';

  @override
  String get hifzStop => 'ຢຸດ';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'ອາຍະ $ayah · $rep/$reps · ຮອບທີ $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'ຄູ່ມື Wudu ແລະ ລະຫມາດ';

  @override
  String get guideSubtitle => 'ເທື່ອລະຂັ້ນຕອນ';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'ລະຫມາດ';

  @override
  String get guideNote =>
      'ຕາມການປະຕິບັດທົ່ວໄປຂອງຊຸນນີ. ລາຍລະອຽດບາງຢ່າງແຕກຕ່າງກັນລະຫວ່າງມັສຮັບ; ໃຫ້ປະຕິບັດຕາມສິ່ງທີ່ທ່ານໄດ້ຮຽນມາ.';

  @override
  String guideStep(int n) {
    return 'ຂັ້ນຕອນທີ $n';
  }

  @override
  String get wudu1T => 'ເນຍະ ແລະ Bismillah';

  @override
  String get wudu1B => 'ຕັ້ງເນຍະໃນໃຈເພື່ອເຮັດ wudu ແລ້ວເວົ້າ Bismillah.';

  @override
  String get wudu2T => 'ລ້າງມື';

  @override
  String get wudu2B => 'ລ້າງມືທັງສອງຂ້າງເຖິງຂໍ້ມືສາມເທື່ອ ລວມທັງລະຫວ່າງນິ້ວມື.';

  @override
  String get wudu3T => 'ກ້ວນປາກ';

  @override
  String get wudu3B => 'ເອົານ້ຳເຂົ້າປາກ ກ້ວນ ແລ້ວຖ່າຍອອກ ສາມເທື່ອ.';

  @override
  String get wudu4T => 'ລ້າງດັງ';

  @override
  String get wudu4B =>
      'ສູດນ້ຳເຂົ້າດັງດ້ວຍມືຂວາ ແລະ ສັ່ງອອກດ້ວຍມືຊ້າຍ ສາມເທື່ອ.';

  @override
  String get wudu5T => 'ລ້າງໜ້າ';

  @override
  String get wudu5B =>
      'ລ້າງໜ້າທັງໝົດ ຈາກແນວຜົມເຖິງຄາງ ແລະ ຈາກຫູຂ້າງໜຶ່ງຫາອີກຂ້າງ ສາມເທື່ອ.';

  @override
  String get wudu6T => 'ລ້າງແຂນ';

  @override
  String get wudu6B =>
      'ລ້າງແຂນຂວາຈາກປາຍນິ້ວຮອດສອກລວມທັງສອກສາມເທື່ອ ແລ້ວແຂນຊ້າຍ.';

  @override
  String get wudu7T => 'ລູບຫົວ';

  @override
  String get wudu7B =>
      'ດ້ວຍມືທີ່ປຽກ ລູບຫົວຈາກໜ້າໄປຫຼັງ ແລະ ກັບມາໜ້າອີກ ໜຶ່ງເທື່ອ.';

  @override
  String get wudu8T => 'ລູບຫູ';

  @override
  String get wudu8B =>
      'ລູບດ້ານໃນຂອງຫູດ້ວຍນິ້ວຊີ້ ແລະ ດ້ານຫຼັງດ້ວຍນິ້ວໂປ້ ໜຶ່ງເທື່ອ.';

  @override
  String get wudu9T => 'ລ້າງຕີນ';

  @override
  String get wudu9B =>
      'ລ້າງຕີນຂວາຮອດຂໍ້ຕີນລວມທັງຂໍ້ຕີນສາມເທື່ອ ລວມທັງລະຫວ່າງນິ້ວຕີນ ແລ້ວຕີນຊ້າຍ.';

  @override
  String get wudu10T => 'Dua ຫຼັງ wudu';

  @override
  String get wudu10B => 'ກ່າວຢືນຢັນສັດທາ ແລະ ຂໍໃຫ້ອັລລອຮ໌ຊຳລະທ່ານ.';

  @override
  String get salah1T => 'ຫັນໜ້າໄປທາງກິບລະ';

  @override
  String get salah1B => 'ຢືນຫັນໜ້າໄປທາງກິບລະດ້ວຍ wudu ແລະ ຕັ້ງເນຍະລະຫມາດໃນໃຈ.';

  @override
  String get salah2T => 'Takbir ເລີ່ມຕົ້ນ';

  @override
  String get salah2B => 'ຍົກມືຂຶ້ນ ແລະ ເວົ້າ Allahu Akbar ເພື່ອເລີ່ມ.';

  @override
  String get salah3T => 'ຢືນ ແລະ ອ່ານ';

  @override
  String get salah3B =>
      'ວາງມືຂວາທັບມືຊ້າຍ. ອ່ານ Surah Al-Fatiha ແລ້ວອ່ານຊູເລາະອື່ນ ຫຼື ບາງອາຍະ.';

  @override
  String get salah4T => 'ກົ້ມ (rukoo)';

  @override
  String get salah4B =>
      'ເວົ້າ Allahu Akbar ແລ້ວກົ້ມໂດຍຫຼັງຊື່ ແລະ ມືວາງເທິງຫົວເຂົ່າ.';

  @override
  String get salah5T => 'ຢືດຂຶ້ນຈາກ rukoo';

  @override
  String get salah5B =>
      'ຢືດຂຶ້ນຢືນໃນຂະນະທີ່ເວົ້າປະໂຫຍກທຳອິດ ແລ້ວເວົ້າປະໂຫຍກທີສອງເມື່ອຢືນຊື່.';

  @override
  String get salah6T => 'ກົ້ມກາບ (sujood)';

  @override
  String get salah6B =>
      'ເວົ້າ Allahu Akbar ແລ້ວກົ້ມກາບດ້ວຍໜ້າຜາກ ແລະ ດັງ, ຝ່າມືທັງສອງ, ຫົວເຂົ່າທັງສອງ ແລະ ນິ້ວຕີນ.';

  @override
  String get salah7T => 'ນັ່ງລະຫວ່າງ sujood ທັງສອງ';

  @override
  String get salah7B =>
      'ເວົ້າ Allahu Akbar ນັ່ງຂຶ້ນຊົ່ວຄູ່ ແລ້ວເຮັດ sujood ທີສອງແບບດຽວກັນ. ນັ້ນຈົບໜຶ່ງ rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'ຫຼັງທຸກ rak\'ah ທີສອງ ໃຫ້ນັ່ງ ແລະ ອ່ານ tashahhud.';

  @override
  String get salah9T => 'ການອວຍພອນຕໍ່ສາສະດາ';

  @override
  String get salah9B =>
      'ໃນການນັ່ງຄັ້ງສຸດທ້າຍ ຫຼັງ tashahhud ໃຫ້ອວຍພອນຕໍ່ສາສະດາ ﷺ.';

  @override
  String get salah10T => 'Salam ປິດທ້າຍ';

  @override
  String get salah10B =>
      'ຫັນໜ້າໄປທາງຂວາ ແລ້ວທາງຊ້າຍ ໂດຍເວົ້າ As-salamu alaykum wa rahmatullah ທຸກຄັ້ງ.';

  @override
  String get salahRakahs =>
      'Rak\'ah ທີ່ເປັນຟັຣດູ: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ສຳເລັດແລ້ວ';
  }

  @override
  String get prayerDoneAccept => 'ຂໍໃຫ້ອັນລໍຮ໌ຮັບການຄ໌ລະຫມາດຂອງທ່ານ';

  @override
  String prayerDoneToday(int count) {
    return 'ມື້ນີ້: $count/5 ການລະຫມາດ';
  }

  @override
  String get prayerDoneAllFive => 'ລະຫມາດຄົບທັງຫ້າເວລາມື້ນີ້ແລ້ວ!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ຮະສະນາດ';
  }

  @override
  String get prayerDoneContinue => 'ສືບຕໍ່';

  @override
  String get prayerDoneDouble => 'x2 · ເບິ່ງໂຄສະນາ';

  @override
  String get prayerDoneDoubled => 'ເພີ່ມເປັນສອງເທົ່າແລ້ວ!';

  @override
  String get alarmStop => 'ຢຸດ';

  @override
  String get alarmSwipeHint => 'ປັດຂຶ້ນ ຫຼື ລົງເພື່ອຢຸດ';

  @override
  String get alarmOpenApp => 'ເປີດແອັບ';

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
  String get splashAdsNotice => 'ການດຳເນີນການນີ້ອາດມີໂຄສະນາ';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'ຫຼັງ $fajr ແລະ ຫຼັງ $asr';
  }

  @override
  String get azkarDoneToday => 'ສຳເລັດມື້ນີ້ແລ້ວ';

  @override
  String get skinsTitle => 'ສະກິນ';

  @override
  String get skinsSettingsSubtitle => 'ສະກິນແອັບ ແລະ ລູກປະຄຳທັດສະບີຮ໌';

  @override
  String get skinsTabApp => 'ສະກິນແອັບ';

  @override
  String get skinsTabBeads => 'ລູກປະຄຳທັດສະບີຮ໌';

  @override
  String get skinEmerald => 'ມໍລະກົດ';

  @override
  String get skinEmeraldDesc => 'ສີມໍລະກົດເຂັ້ມກັບສີທອງອ່ອນ';

  @override
  String get skinDesert => 'ຄ່ຳທະເລຊາຍ';

  @override
  String get skinDesertDesc => 'ດິນຊາຍອົບອຸ່ນ, ແສງສີອຳພັນ, ເນີນຊາຍ';

  @override
  String get skinMedina => 'ຄືນເມດີນາ';

  @override
  String get skinMedinaDesc => 'ສີຄາມເຂັ້ມກາງຄືນ, ຈັນເສັ້ຽວ ແລະ ດາວ';

  @override
  String get skinAndalus => 'ທັບທິມອັນດາລຸສ';

  @override
  String get skinAndalusDesc => 'ສີແດງເຫຼົ້າແວງ ແລະ ທອງໂຣສ ໃຕ້ຊຸ້ມໂຄ້ງເກີບມ້າ';

  @override
  String get skinIsfahan => 'ກະເບື້ອງອີສຟາຮານ';

  @override
  String get skinIsfahanDesc => 'ກະເບື້ອງສີຟ້າເທີຄວອຍ ກັບດາວແປດແຉກ';

  @override
  String get skinAmethyst => 'ອະເມທີດ';

  @override
  String get skinAmethystDesc => 'ຄືນສີມ່ວງກັບວົງມົນທີ່ຖັກຕິດກັນ';

  @override
  String get skinOnyxGold => 'ໂອນິກ ແລະ ທອງ';

  @override
  String get skinOnyxGoldDesc => 'ດຳສະນິດ, ລວດລາຍຕາຂ່າຍ ແລະ ກອບທອງຄຳແທ້';

  @override
  String get skinRamadan => 'ຄືນຣອມະດອນ';

  @override
  String get skinRamadanDesc => 'ສີຟ້າຣາຊະ, ໂຄມໄຟທອງ, ໂດມ ແລະ ຈັນເສັ້ຽວ';

  @override
  String get beadWood => 'ໄມ້ຫອມ (ອາກາວູດ)';

  @override
  String get beadJade => 'ຫຍົກສີຂຽວ';

  @override
  String get beadOnyx => 'ໂອນິກດຳ';

  @override
  String get beadLapis => 'ລາປິສ ລາຊູລີ';

  @override
  String get beadCarnelian => 'ຄາເນເລຍສີແດງ';

  @override
  String get beadPearl => 'ໄຂ່ມຸກ';

  @override
  String get beadAmethyst => 'ອະເມທີດ';

  @override
  String get beadTurquoise => 'ເທີຄວອຍ';

  @override
  String get beadTigersEye => 'ຕາເສືອ';

  @override
  String get beadGolden => 'ລວດລາຍທອງ';

  @override
  String get skinInUse => 'ກຳລັງໃຊ້';

  @override
  String get skinApply => 'ນຳໃຊ້';

  @override
  String get skinFree => 'ຟຣີ';

  @override
  String get skinLocked => 'ລັອກ';

  @override
  String skinUnlockHasanat(String count) {
    return 'ບັນລຸ $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'ບັນລຸ $count ດິກຣ໌';
  }

  @override
  String get skinWatchAd => 'ເບິ່ງໂຄສະນາ: ລອງໃຊ້ 3 ມື້';

  @override
  String get skinPremiumOnly => 'ສະເພາະ Premium';

  @override
  String get skinGetPremium => 'ປົດລັອກຖາວອນດ້ວຍ Premium';

  @override
  String get skinAdNotReady => 'ໂຄສະນາຍັງບໍ່ພ້ອມ. ກະລຸນາລອງໃໝ່ອີກຄັ້ງໃນໄວໆນີ້.';

  @override
  String skinUnlockedToast(String name) {
    return 'ປົດລັອກ $name ແລ້ວ!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat ຂອງທ່ານ: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'ດິກຣ໌ຂອງທ່ານ: $count';
  }

  @override
  String get skinChooseBeads => 'ເລືອກລູກປະຄຳ';

  @override
  String skinTrialLeft(String time) {
    return 'ທົດລອງ · ເຫຼືອ $time';
  }

  @override
  String skinTrialToast(String name) {
    return 'ປົດລັອກ $name 3 ມື້ແລ້ວ';
  }

  @override
  String get skinRamadanFreeHint => 'ຟຣີທຸກເດືອນຣອມະດອນ';

  @override
  String get skinsTabFrames => 'ກອບ';

  @override
  String get frameHint => 'ກອບອ້ອມຊື່ສູຣະ. ຟຣີທັງໝົດ.';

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
  String get frameNone => 'ບໍ່ມີກອບ';

  @override
  String get frameCartouche => 'ກາຕູດ';

  @override
  String get frameClassic => 'ທອງຄລາສສິກ';

  @override
  String get frameMihrab => 'ໂຄ້ງມີຮາບ';

  @override
  String get frameOttoman => 'ອອດໂຕມັນ';

  @override
  String get frameStar => 'ປາຍດາວ';

  @override
  String get frameVine => 'ລາຍເຄືອ';

  @override
  String get frameBeads => 'ຂອບໄຂ່ມຸກ';

  @override
  String get frameRoyal => 'ມົງກຸດຣາຊະ';

  @override
  String get notificationPermissionNeeded =>
      'ກະລຸນາອະນຸຍາດການແຈ້ງເຕືອນໃນການຕັ້ງຄ່າ ເພື່ອຮັບການເຕືອນນີ້.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'ຮູບແບບ ແລະ ລູກປັດໃໝ່: ທົດລອງທັງໝົດຟຣີ 7 ມື້. ເຫຼືອ $time';
  }

  @override
  String get newBadge => 'ໃໝ່';

  @override
  String get iapSuccessTitle => 'ການຊື້ສຳເລັດແລ້ວ';

  @override
  String iapSuccessBody(String product) {
    return '$product ເປັນຂອງທ່ານແລ້ວ. ຂອບໃຈທີ່ສະໜັບສະໜູນແອັບ!';
  }

  @override
  String get iapRestoredTitle => 'ກູ້ຄືນການຊື້ແລ້ວ';

  @override
  String iapRestoredBody(String product) {
    return '$product ໃຊ້ງານໄດ້ອີກຄັ້ງໃນອຸປະກອນນີ້.';
  }

  @override
  String get iapFailedTitle => 'ການຊື້ບໍ່ສຳເລັດ';

  @override
  String get iapFailedBody =>
      'ທ່ານບໍ່ໄດ້ຖືກຫັກເງິນ. ກະລຸນາກວດສອບການເຊື່ອມຕໍ່ ແລະ ວິທີຊຳລະເງິນ ແລ້ວລອງໃໝ່.';

  @override
  String get iapUnlockSkins => 'ປົດລັອກທຸກທີມ ແລະ ລູກປະຄຳຕັສບີຮ໌ແລ້ວ';

  @override
  String get iapChooseTheme => 'ເລືອກທີມ';

  @override
  String get hifzGuide =>
      'ແຕະບ່ອນນີ້ເພື່ອທ່ອງຈຳ: ຟັງອາຍະຊ້ຳ ແລະ ເຊື່ອງຂໍ້ຄວາມເພື່ອທົດສອບຕົນເອງ';

  @override
  String get gotIt => 'ເຂົ້າໃຈແລ້ວ';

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
  String get alarmVibrateOnly => 'ສັ່ນເທົ່ານັ້ນສຳລັບການລະໝາດນີ້';

  @override
  String get prayerAlertQuestion => 'ຈະແຈ້ງເວລາລະໝາດແນວໃດ?';

  @override
  String get prayerAlertAdhan => 'ອາຊານ';

  @override
  String get prayerAlertChangeLater =>
      'ທ່ານສາມາດປ່ຽນໄດ້ສຳລັບແຕ່ລະເວລາໃນໜ້າຫຼັກ.';

  @override
  String get inviteFriends => 'ເຊີນໝູ່';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'ຮັບ $points ຄະແນນທຸກມື້ທີ່ທ່ານເຊີນ';
  }

  @override
  String get inviteSheetTitle => 'ເຊີນໝູ່, ຮັບຄະແນນ';

  @override
  String get inviteRewardYou => 'ທ່ານ, ມື້ລະເທື່ອ';

  @override
  String get inviteRewardFriend => 'ໝູ່ຂອງທ່ານ, ເມື່ອຕິດຕັ້ງ';

  @override
  String get inviteDoneToday => 'ໄດ້ຮັບແລ້ວມື້ນີ້, ກັບມາໃໝ່ມື້ອື່ນ';

  @override
  String get inviteSheetBody =>
      'ແບ່ງປັນ Quran Pro ເພື່ອໃຫ້ໝູ່ຂອງທ່ານບໍ່ພາດການລະໝາດ. ຄະແນນໃຊ້ປົດລັອກທີມ ແລະ ລູກປັດຕັສບີຫ໌.';

  @override
  String get inviteShareButton => 'ແບ່ງປັນລິ້ງເຊີນ';

  @override
  String inviteShareMessage(int points, String link) {
    return 'ອັສສະລາມຸອະລັຍກຸມ! ຂ້ອຍໃຊ້ Quran Pro ສຳລັບເວລາລະໝາດ ພ້ອມອາຊານ, ກິບລັດ ແລະ ກຸຣອານ. ຕິດຕັ້ງຜ່ານລິ້ງຂອງຂ້ອຍ ແລ້ວຮັບ $points ຄະແນນຟຣີ: $link';
  }

  @override
  String get inviteWelcomeTitle => 'ຂອງຂວັນຕ້ອນຮັບຈາກໝູ່ຂອງທ່ານ';

  @override
  String get pointsTaskInvite => 'ເຊີນໝູ່ຄົນໜຶ່ງ';

  @override
  String get appNewsSetting => 'ຂ່າວແອັບ';

  @override
  String get appNewsSettingSubtitle => 'ອັບເດດແອັບ ແລະ ການແຈ້ງເຕືອນເປັນບາງຄັ້ງ';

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
