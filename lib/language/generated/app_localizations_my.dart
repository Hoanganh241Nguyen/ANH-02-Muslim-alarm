// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get week => 'အပတ်';

  @override
  String get month => 'လ';

  @override
  String get lifetime => 'တစ်သက်တာ';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'အလုပ်ကို ခဏရပ်ပြီး အလ္လာဟ်အတွက် အချိန်ပေးပါ။';

  @override
  String get prayerAlarmDefaultName => 'ဆွလာသ်';

  @override
  String productUnavailable(Object id) {
    return 'ထုတ်ကုန် $id ကို ဝယ်ယူ၍ မရပါ။';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId ဝယ်ယူမှု အောင်မြင်ပါပြီ!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId ဝယ်ယူမှုကို ပြန်လည်ရယူပြီးပါပြီ!';
  }

  @override
  String daysCount(Object count) {
    return '$count ရက်';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'လာမည့်: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'မက္ကာသို့ အကွာအဝေး: $distance ကီလိုမီတာ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes မိနစ်အကြာတွင် သတိပေးပါ';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName ဆွလာသ် အချိန်ရောက်ပါပြီ';
  }

  @override
  String roundValue(Object round) {
    return 'အကြိမ်: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language ကို ရွေးထားသည်';
  }

  @override
  String juzNumber(Object juz) {
    return 'ဂျုဇ် $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'စာမျက်နှာ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ဟိဇ်ဗ် $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: အာယသ် $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return 'အာယသ် $count ခု';
  }

  @override
  String ayahNo(Object ayah) {
    return 'အာယတ် အမှတ်: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total ခုအနက် $current အာယတ်';
  }

  @override
  String get selectSurah => 'ဆူရာ ရွေးပါ';

  @override
  String get meccan => 'မက္ကာ';

  @override
  String get medinan => 'မဒီနာ';

  @override
  String levelNumber(Object level) {
    return 'အဆင့် $level';
  }

  @override
  String get surahAlBaqarah2238 => '(စူရာ အလ်-ဗကရာ 2:238)';

  @override
  String get text1juz => 'ဂျုဇ် 1';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => 'စာမျက်နှာ 10';

  @override
  String get text100dhikr => 'ဇိကရ် 100';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => 'စာမျက်နှာ 20';

  @override
  String get text28cclearsky => '28°C - ကောင်းကင်သာယာ';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => 'စာမျက်နှာ 5';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'အကြောင်း';

  @override
  String get aboutQuranPro => 'Quran Pro အကြောင်း';

  @override
  String get activity => 'လှုပ်ရှားမှု';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'ကြော်ငြာ ဖွင့်နေသည်။ ခဏနေ ပြန်ကြိုးစားပါ။';

  @override
  String get addCustomDhikr => 'စိတ်ကြိုက် ဇိကရ် ထည့်ရန်';

  @override
  String get addCustomDhikr2 => 'စိတ်ကြိုက် ဇိကရ် ထည့်ရန်';

  @override
  String get addDhikr => 'ဇိကရ် ထည့်ရန်';

  @override
  String get adjustPosition => 'တည်နေရာ ချိန်ညှိရန်';

  @override
  String get afternoon => 'မွန်းလွဲ';

  @override
  String get alMasjidAlHaram => 'အလ်-မတ်စ်ဂျိဒ်လ် ဟရာမ်';

  @override
  String get alhamdulillahiRabbilAlamin => 'အလ်ဟမ်ဒုလိလ္လာဟိ ရဗ္ဗိလ် အာလမီန်';

  @override
  String get alignedToQibla => 'ကိဗ်လာနှင့် ကိုက်ညီပြီ';

  @override
  String get allPraiseIsDueToAllah =>
      'ချီးမွမ်းခြင်းအပေါင်းသည် အလ္လာဟ်အတွက်သာ ဖြစ်သည်';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'ပရီမီယံ လုပ်ဆောင်ချက်အားလုံး လျှော့စျေးဖြင့်';

  @override
  String get allInOneQuranApp => 'အားလုံးပါဝင်သော ကုရ်အာန် အက်ပ်';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'အလ္လာဟ်သည် ကျွန်ုပ်အတွက် လုံလောက်၏; ထိုအရှင်မှတစ်ပါး ကိုးကွယ်ရာမရှိ';

  @override
  String get allahIsTheGreatest => 'အလ္လာဟ်သည် အကြီးမြတ်ဆုံး ဖြစ်သည်';

  @override
  String get allahuAkbar => 'အလ္လာဟု အက်ဗရ်';

  @override
  String get allahummaSalliAlaMuhammad => 'အလ္လာဟုမ္မ ဆွလ္လိ အလာ မုဟမ္မဒ်';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'တည်နေရာ ခွင့်ပြုချက် ပေးပါ၊ သို့မဟုတ် အရံအချိန်ဇယားကို သုံးရန် ပြန်ကြိုးစားရန်ကို နှိပ်ပါ။';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'ဆွလာသ်အချိန်များနှင့် နေ့စဉ် သတိပေးချက်များ ရရှိရန် အသိပေးချက်များကို ခွင့်ပြုပါ။';

  @override
  String get allowTheAppToRunInTheBackground =>
      'အက်ပ်ကို နောက်ကွယ်တွင် လည်ပတ်ခွင့်ပြုပါ';

  @override
  String get app => 'အက်ပ်';

  @override
  String get arabic => 'အာရဗီ';

  @override
  String get asr => 'အဆရ်';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'အအူဇု ဗိလ္လာဟိ မိနရှ် ရှိုင်တွာနိရ် ရဂျီမ်';

  @override
  String get avg => 'ပျမ်းမျှ';

  @override
  String get ayah => 'အာယသ်';

  @override
  String get batteryOptimization => 'ဘက်ထရီ ချွေတာမှု';

  @override
  String get beautifulWidgets => 'လှပသော ဝိဂျက်များ';

  @override
  String get bestValue => 'အတန်ဖိုးအရှိဆုံး';

  @override
  String get blackOnyx => 'အနက်ရောင် အွန်းနစ်';

  @override
  String get bookmarks => 'မှတ်သားချက်များ';

  @override
  String get brightIvoryInterface => 'တောက်ပသော ဆင်စွယ်ရောင် အင်တာဖေ့စ်';

  @override
  String get calculatingDistance => 'အကွာအဝေး တွက်ချက်နေသည်...';

  @override
  String get calibrateYourDirection => 'သင့်ဦးတည်ရာကို ချိန်ညှိပါ';

  @override
  String get cancel => 'ပယ်ဖျက်ရန်';

  @override
  String get change => 'ပြောင်းရန်';

  @override
  String get changeTasbihMode => 'တစ်ဗီး မုဒ် ပြောင်းမလား?';

  @override
  String get chooseDhikr => 'ဇိကရ် ရွေးပါ';

  @override
  String get chooseDisplayLanguage => 'ပြသမည့် ဘာသာစကား ရွေးပါ';

  @override
  String get chooseTheme => 'အပြင်အဆင် ရွေးပါ';

  @override
  String get chooseYourPreferredLanguage => 'သင်နှစ်သက်ရာ ဘာသာစကားကို ရွေးပါ';

  @override
  String get clickOrSwipeToCount => 'ရေတွက်ရန် နှိပ်ပါ သို့မဟုတ် ပွတ်ဆွဲပါ';

  @override
  String get close => 'ပိတ်ရန်';

  @override
  String get closeCustomGoal => 'စိတ်ကြိုက် ပန်းတိုင်ကို ပိတ်ရန်';

  @override
  String get completeAtLeast33Dhikr =>
      'အနည်းဆုံး ဇိကရ် 33 ကြိမ် ပြီးအောင်လုပ်ပါ';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'သင့်နှလုံးသားကို မြင့်မြတ်သော ကုရ်အာန်နှင့် ချိတ်ဆက်ပါ။';

  @override
  String get continueReading => 'ဆက်ဖတ်ရန်';

  @override
  String get countsPerRound => 'တစ်ကြိမ်လျှင် အရေအတွက်';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'ကျွမ်းကျင်စွာ ပြုလုပ်ထားသော ဝိညာဉ်ရေး ကျောက်မျက်များဖြင့် သင့်စုစည်းမှုကို စီစဉ်ပါ။';

  @override
  String get current => 'လက်ရှိ';

  @override
  String get current2 => 'လက်ရှိ';

  @override
  String get currentLocationToMecca => 'လက်ရှိတည်နေရာမှ မက္ကာသို့';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'မုဒ်အသစ်အတွက် လက်ရှိတိုးတက်မှုကို ပြန်လည်သတ်မှတ်ပါမည်။';

  @override
  String get currentStreak => 'လက်ရှိ ဆက်တိုက်စံချိန်';

  @override
  String get custom => 'စိတ်ကြိုက်';

  @override
  String get customDhikr => 'စိတ်ကြိုက် ဇိကရ်';

  @override
  String get customGoal => 'စိတ်ကြိုက် ပန်းတိုင်';

  @override
  String get customPrayerSounds => 'စိတ်ကြိုက် ဆွလာသ် အသံများ';

  @override
  String get dailyGoal => 'နေ့စဉ် ပန်းတိုင်';

  @override
  String get dailyQuests => 'နေ့စဉ် စိန်ခေါ်မှုများ';

  @override
  String get dailyQuranReminder => 'နေ့စဉ် ကုရ်အာန် သတိပေးချက်';

  @override
  String get dailyReminders => 'နေ့စဉ် သတိပေးချက်များ';

  @override
  String get dailyTasbih => 'နေ့စဉ် တစ်ဗီး';

  @override
  String get dark => 'အမှောင်';

  @override
  String get dawn => 'အရုဏ်ဦး';

  @override
  String get debug => 'အမှားရှာဖွေခြင်း';

  @override
  String get dhikr => 'ဇိကရ်';

  @override
  String get dhikrActivity => 'ဇိကရ် လှုပ်ရှားမှု';

  @override
  String get dhuAlHijjah => 'ဇုလ်ဟဂျ်';

  @override
  String get dhuAlQadah => 'ဇုလ်ကအ်ဒဟ်';

  @override
  String get dhuhr => 'ဇူဟရ်';

  @override
  String get direction => 'ဦးတည်ရာ';

  @override
  String get disableBatteryOptimization => 'ဘက်ထရီ ချွေတာမှုကို ပိတ်ပါ';

  @override
  String get disableOptimization => 'ချွေတာမှု ပိတ်ရန်';

  @override
  String get distance => 'အကွာအဝေး';

  @override
  String get e => 'ရှေ့';

  @override
  String get eGHasbunallah => 'ဥပမာ- ဟတ်စ်ဗုနလ္လာဟ်';

  @override
  String get east => 'အရှေ့';

  @override
  String get enableAutoStart => 'အလိုအလျောက်စတင်ခြင်း ဖွင့်ပါ';

  @override
  String get enableNotifications => 'အသိပေးချက်များ ဖွင့်ပါ';

  @override
  String get notificationsEnabled => 'အသိပေးချက်များ ဖွင့်ထားသည်';

  @override
  String get enableReminders => 'သတိပေးချက်များ ဖွင့်ပါ';

  @override
  String get english => 'အင်္ဂလိပ်';

  @override
  String get enterYourName => 'သင့်နာမည် ထည့်ပါ';

  @override
  String get equipped => 'တပ်ဆင်ထားသည်';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'ပိုမိုကောင်းမွန်သော ကုရ်အာန် အတွေ့အကြုံအတွက် လိုအပ်သမျှ။';

  @override
  String get fajr => 'ဖဂျရ်';

  @override
  String get feedback => 'အကြံပြုချက်';

  @override
  String get first => 'ပထမ';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'အတိကျဆုံး ရလဒ်ရရှိရန် ဖုန်းကို ပြားပြားထားပြီး သံလိုက်ပစ္စည်းများနှင့် ဝေးဝေးထားပါ။';

  @override
  String get free => 'အခမဲ့';

  @override
  String get fullBundle => 'အစုံလိုက် ပက်ကေ့ဂျ်';

  @override
  String get getAnAdFreeExperienceForever =>
      'ကြော်ငြာကင်းသော အတွေ့အကြုံကို အမြဲရယူပါ';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'ဖတ်ရန် သတိပေးခံယူပြီး ပုံမှန် ဆက်လုပ်ပါ။';

  @override
  String get getStarted => 'စတင်ရန်';

  @override
  String get gloryAndPraiseBeToAllah =>
      'အလ္လာဟ် စင်ကြယ်တော်မူ၏၊ ချီးမွမ်းခြင်းအပေါင်းလည်း ထိုအရှင်အတွက်သာ';

  @override
  String get gloryBeToAllah => 'အလ္လာဟ် စင်ကြယ်တော်မူ၏';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'ကြီးကျယ်မြင့်မြတ်တော်မူသော အလ္လာဟ် စင်ကြယ်တော်မူ၏';

  @override
  String get goToHome => 'ပင်မစာမျက်နှာသို့';

  @override
  String get goldenEngraved => 'ရွှေထွင်းထားသော';

  @override
  String get greenJade => 'စိမ်းရောင် ကျောက်စိမ်း';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ဟနွိုင်း၊ ဗီယက်နမ်';

  @override
  String get haptic => 'တုန်ခါမှု';

  @override
  String get hasanatHub => 'ဟာစနာသ် စင်တာ';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ဟတ်စ်ဗိယလ္လာဟု လာအိလာဟ အိလ္လာ ဟုဝ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ပင်မ';

  @override
  String get howYourDataIsHandled => 'သင့်ဒေတာကို မည်သို့ ကိုင်တွယ်သည်';

  @override
  String get iSeekForgivenessFromAllah =>
      'ကျွန်ုပ် အလ္လာဟ်ထံ လွတ်ငြိမ်းချမ်းသာခွင့် တောင်းခံပါ၏';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ကျိန်စာသင့်သော ရှိုင်တွာန်မှ အလ္လာဟ်ထံ ခိုလှုံပါ၏';

  @override
  String get immediateAlerts => 'ချက်ချင်း သတိပေးချက်များ';

  @override
  String get inTheNameOfAllah => 'အလ္လာဟ်၏ နာမတော်ဖြင့်';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ဧကန်စင်စစ် ကျွန်ုပ်တို့သည် အလ္လာဟ်ပိုင် ဖြစ်ပြီး ထိုအရှင်ထံသို့ပင် ပြန်ကြရမည်';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'အင်န္နာ လိလ္လာဟိ ဝအင်န္နာ အိလိုင်ဟိ ရာဂျိအူန်';

  @override
  String get isha => 'အီရှာ';

  @override
  String get jumadaAlAwwal => 'ဂျုမာဒလ် အောင်ဝလ်';

  @override
  String get jumadaAlThani => 'ဂျုမာဒစ် စာနီ';

  @override
  String get juz => 'ဂျုဇ်';

  @override
  String get juz2 => 'ဂျုဇ်';

  @override
  String get keepAdhanAlarmsReliable =>
      'အဇာန် နှိုးစက်များ ယုံကြည်စိတ်ချရအောင် ထားပါ';

  @override
  String get keepItUpYouReDoingGreat => 'ဆက်လုပ်ပါ! သင် အရမ်းကောင်းနေပါပြီ။';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'အက်ပ်ပိတ်ထားချိန်တွင်ပင် အဇာန်ခေါ်ဆိုမှုများ ယုံကြည်စိတ်ချရအောင် ထားပါ။';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'လာ ဟောင်လ ဝလာ ကူဝ်ဝသ အိလ္လာ ဗိလ္လာဟ်';

  @override
  String get laIlahaIllallah => 'လာ အိလာဟ အိလ္လလ္လာဟ်';

  @override
  String get language => 'ဘာသာစကား';

  @override
  String get lapisLazuli => 'လာပစ် လာဇူလီ';

  @override
  String get last7Days => 'နောက်ဆုံး 7 ရက်';

  @override
  String get later => 'နောက်မှ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'ကုရ်အာန်နှင့်အတူ သင့်၏ လှပသော ခရီးကို စတင်ကြစို့။';

  @override
  String get letSPersonalizeYourExperience =>
      'သင့်အတွေ့အကြုံကို\nစိတ်ကြိုက် ပြင်ဆင်ကြစို့';

  @override
  String get light => 'အလင်း';

  @override
  String get lightMode => 'အလင်းမုဒ်';

  @override
  String get listenToOrReadAnyAyahToday =>
      'ယနေ့ အာယသ်တစ်ခုခုကို နားထောင်ပါ သို့မဟုတ် ဖတ်ပါ';

  @override
  String get locating => 'တည်နေရာ ရှာနေသည်...';

  @override
  String get location => 'တည်နေရာ';

  @override
  String get locationPermissionsAreDenied =>
      'တည်နေရာ ခွင့်ပြုချက် ငြင်းပယ်ခံရသည်';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'တည်နေရာ ခွင့်ပြုချက်ကို အပြီးအပိုင် ငြင်းပယ်ထားသည်။';

  @override
  String get locationServicesAreDisabled =>
      'တည်နေရာ ဝန်ဆောင်မှုများ ပိတ်ထားသည်။';

  @override
  String get longestStreak => 'အရှည်ဆုံး ဆက်တိုက်စံချိန်';

  @override
  String get maghrib => 'မဂ်ရိဗ်';

  @override
  String get maybeLater => 'နောက်မှလုပ်မည်';

  @override
  String get meccaSaudiArabia => 'မက္ကာ၊ ဆော်ဒီအာရေဗျ';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'အကျွန်ုပ်၏ အရှင်သခင်၊ ခွင့်လွှတ်ပြီး ကရုဏာပြုတော်မူပါ';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'အကျွန်ုပ်၏ အရှင်သခင်၊ အရှင်ချပေးသော ကောင်းမြတ်မှုကို အကျွန်ုပ် လိုအပ်ပါ၏';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'အကျွန်ုပ်၏ အရှင်သခင်၊ အကျွန်ုပ်၏ အသိပညာကို တိုးပွားစေတော်မူပါ';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'အကျွန်ုပ်၏ အရှင်သခင်၊ လွယ်ကူစေတော်မူပါ၊ ခက်ခဲမစေပါနှင့်';

  @override
  String get n => 'မြ';

  @override
  String get nameOptional => 'နာမည် (ရွေးချယ်နိုင်)';

  @override
  String get next => 'နောက်တစ်ခု';

  @override
  String get nextDhikr => 'နောက် ဇိကရ်';

  @override
  String get nextPrayer => 'နောက် ဆွလာသ်';

  @override
  String get night => 'ည';

  @override
  String get nightEmeraldInterface => 'ညမြကျောက် အင်တာဖေ့စ်';

  @override
  String get noBookmarksYet => 'မှတ်သားချက် မရှိသေးပါ';

  @override
  String get noon => 'မွန်းတည့်';

  @override
  String get north => 'မြောက်';

  @override
  String get northeast => 'အရှေ့မြောက်';

  @override
  String get northwest => 'အနောက်မြောက်';

  @override
  String get notificationsAlarm => 'အသိပေးချက်နှင့် နှိုးစက်';

  @override
  String get notificationsForPrayerTimes =>
      'ဆွလာသ်အချိန်များအတွက် အသိပေးချက်များ';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'အို အလ္လာဟ်၊ မုဟမ္မဒ်အပေါ် ကောင်းချီးပေးသနားတော်မူပါ';

  @override
  String get oEverLivingOSustainer =>
      'အို ထာဝရရှင်သန်တော်မူသောအရှင်၊ အို အားလုံးကို ထိန်းသိမ်းတော်မူသောအရှင်';

  @override
  String get openAutoStart => 'အလိုအလျောက်စတင်ခြင်း ဖွင့်ရန်';

  @override
  String get optimizeAdhanPerformance => 'အဇာန် စွမ်းဆောင်ရည် မြှင့်တင်ရန်';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'အကျွန်ုပ်တို့၏ အရှင်သခင်၊ ဤလောကတွင် ကောင်းမြတ်မှုကို ချပေးတော်မူပါ';

  @override
  String get page => 'စာမျက်နှာ';

  @override
  String get pearl => 'ပုလဲ';

  @override
  String get personalizeYourAdhanNotifications =>
      'သင့် အဇာန် အသိပေးချက်များကို စိတ်ကြိုက် ပြင်ဆင်ပါ';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'စကြဝဠာအပေါင်း၏ အရှင်သခင် အလ္လာဟ်အား ချီးမွမ်းပါ၏';

  @override
  String get prayerAlarms => 'ဆွလာသ် နှိုးစက်များ';

  @override
  String get prayerSchedule => 'ဆွလာသ် အချိန်ဇယား';

  @override
  String get prayerTimeNotifications => 'ဆွလာသ်အချိန် အသိပေးချက်များ';

  @override
  String get prayerTimesAreLoading => 'ဆွလာသ်အချိန်များ ဖွင့်နေသည်';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'ဆွလာသ်အချိန်များ၊ ကိဗ်လာ၊ ကုရ်အာန်ဖတ်ရှုခြင်းနှင့် တစ်ဗီးကို နေ့စဉ်အဖော် တစ်ခုတည်းတွင်။';

  @override
  String get prayerQuranQibla => 'ဆွလာသ် • ကုရ်အာန် • ကိဗ်လာ';

  @override
  String get premiumThemes => 'ပရီမီယံ အပြင်အဆင်များ';

  @override
  String get preparingYourSpiritualJourney =>
      'သင့်ဝိညာဉ်ရေး ခရီးကို ပြင်ဆင်နေသည်...';

  @override
  String get previousDhikr => 'ယခင် ဇိကရ်';

  @override
  String get privacyChoices => 'ကိုယ်ရေးလုံခြုံမှု ရွေးချယ်စရာများ';

  @override
  String get privacyPolicy => 'ကိုယ်ရေးအချက်အလက် မူဝါဒ';

  @override
  String get qibla => 'ကိဗ်လာ';

  @override
  String get qiblaFinder => 'ကိဗ်လာ ရှာဖွေစနစ်';

  @override
  String get qiblaMap => 'ကိဗ်လာ မြေပုံ';

  @override
  String get quran => 'ကုရ်အာန်';

  @override
  String get quranPlayback => 'ကုရ်အာန် ဖွင့်ခြင်း';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro သည် ဆွလာသ်အချိန်များ၊ ကိဗ်လာ၊ ကုရ်အာန်ဖတ်ရှုခြင်းနှင့် တစ်ဗီးကို ရိုးရှင်းသော နေ့စဉ်အဖော်တစ်ခုတည်းအဖြစ် စုစည်းပေးသည်။';

  @override
  String get quranProPreferences => 'Quran Pro ဦးစားပေး ဆက်တင်များ';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro သည် မိတ်ဆက်နှင့် တိုးတက်မှု ဆက်တင်များကို ဤစက်ပစ္စည်းအတွင်း၌သာ သိမ်းဆည်းသည်။ တည်ငြိမ်မှုနှင့် အရည်အသွေး တိုးတက်စေရန် ခွဲခြမ်းစိတ်ဖြာမှုများ အသုံးပြုနိုင်သည်။';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro သည် သင့် တစ်ဗီး တိုးတက်မှုကို ဤစက်ပစ္စည်းအတွင်း၌သာ သိမ်းဆည်းသည်။ အက်ပ်တည်ငြိမ်မှုနှင့် ထုတ်ကုန်အရည်အသွေး တိုးတက်စေရန် ခွဲခြမ်းစိတ်ဖြာမှုများ အသုံးပြုနိုင်သည်။';

  @override
  String get quranRecitation => 'ကုရ်အာန် ရွတ်ဖတ်ခြင်း';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ရဗ္ဗနာ အာတိနာ ဖစ်ဒ်ဒုန်ယာ ဟစနဟ်';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'ရဗ္ဗိ အင်န္နီ လိမာ အန်ဇလ်တ အိလိုင်ယ မင် ခိုင်ရင် ဖကီရ်';

  @override
  String get rabbiYassirWaLaTuassir => 'ရဗ္ဗိ ယဆ်ဆိရ် ဝလာ တုအဆ်ဆိရ်';

  @override
  String get rabbiZidniIlma => 'ရဗ္ဗိ ဇိဒ်နီ အိလ်မာ';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'ရဗ္ဗိဂ်ဖိရ် ဝရ်ဟမ် ဝအန်တ ခိုင်ရုရ် ရာဟိမီန်';

  @override
  String get rabiAlAwwal => 'ရဗီအုလ် အောင်ဝလ်';

  @override
  String get rabiAlThani => 'ရဗီအုစ် စာနီ';

  @override
  String get rateApp => 'အက်ပ်ကို အဆင့်သတ်မှတ်ရန်';

  @override
  String get rateQuranPro => 'Quran Pro ကို အဆင့်သတ်မှတ်ရန်';

  @override
  String get readListen => 'ဖတ်ရန် နှင့် နားထောင်ရန်';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'လှပသော ရွတ်ဖတ်သံများနှင့်အတူ ကုရ်အာန်ကို ဖတ်ပါ။';

  @override
  String get recent => 'မကြာသေးမီက';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo နှင့် Huawei အတွက် အကြံပြုထားသည်';

  @override
  String get redCarnelian => 'အနီရောင် ကာနေးလီးယမ်';

  @override
  String get remindMeAt => 'သတိပေးမည့် အချိန်';

  @override
  String get removeAds => 'ကြော်ငြာများ ဖယ်ရှားရန်';

  @override
  String get requestingLocationPermission =>
      'တည်နေရာ ခွင့်ပြုချက် တောင်းခံနေသည်...';

  @override
  String get reset => 'ပြန်လည်သတ်မှတ်ရန်';

  @override
  String get retry => 'ပြန်ကြိုးစားရန်';

  @override
  String get returnToCompass => 'သံလိုက်အိမ်မြှောင်သို့ ပြန်သွားရန်';

  @override
  String get s => 'တ';

  @override
  String get save => 'သိမ်းရန်';

  @override
  String get saveGoal => 'ပန်းတိုင် သိမ်းရန်';

  @override
  String get searchSurahNumberArabic => 'စူရာ၊ နံပါတ်၊ အာရဗီ ရှာရန်...';

  @override
  String get searchSurah => 'စူရာ ရှာရန်...';

  @override
  String get selectLanguage => 'ဘာသာစကား ရွေးရန်';

  @override
  String get selectTheThemeYouLike => 'သင်နှစ်သက်သော အပြင်အဆင်ကို ရွေးပါ';

  @override
  String get selectYourBead => 'သင့် စိပ်ပုတီးစေ့ ရွေးပါ';

  @override
  String get shop => 'ဆိုင်';

  @override
  String get shopCustomization => 'ဆိုင်နှင့် စိတ်ကြိုက်ပြင်ဆင်မှု';

  @override
  String get sound => 'အသံ';

  @override
  String get south => 'တောင်';

  @override
  String get southeast => 'အရှေ့တောင်';

  @override
  String get southwest => 'အနောက်တောင်';

  @override
  String get specialOccasionsAndMore => 'အထူးအခါသမယများနှင့် အခြားများစွာ';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'ထုတ်ကုန်စာရင်း အဆင်သင့်ဖြစ်သည့်အခါ စတိုးအဆင့်သတ်မှတ်ချက်ကို ချိတ်ဆက်ပေးပါမည်။';

  @override
  String get subhanallahiWaBihamdihi => 'စုဗ်ဟာနလ္လာဟိ ဝဗိဟမ်ဒိဟီ';

  @override
  String get subhanallahilAzim => 'စုဗ်ဟာနလ္လာဟိလ် အဇီမ်';

  @override
  String get sunset => 'နေဝင်';

  @override
  String get supportQuranProOnTheStore => 'စတိုးတွင် Quran Pro ကို ပံ့ပိုးပါ';

  @override
  String get surah => 'စူရာ';

  @override
  String get tasbih => 'တစ်ဗီး';

  @override
  String get tasbihSettings => 'တစ်ဗီး ဆက်တင်များ';

  @override
  String get tellUsWhatToImprove => 'ဘာတွေ တိုးတက်စေချင်လဲ ပြောပြပါ';

  @override
  String get termsOfUse => 'အသုံးပြုမှု စည်းမျဉ်းများ';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro ကို အသုံးပြုသည့်အတွက် ကျေးဇူးတင်ပါသည်။ ထုတ်ကုန်စတိုးစာရင်း အဆင်သင့်ဖြစ်သည့်အခါ စတိုးအဆင့်သတ်မှတ်ချက်ကို ချိတ်ဆက်ပေးပါမည်။';

  @override
  String get thereIsNoDeityExceptAllah =>
      'အလ္လာဟ်မှတစ်ပါး ကိုးကွယ်ထိုက်သောအရှင် မရှိပါ';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'အလ္လာဟ်မှတစ်ပါး တန်ခိုးနှင့် စွမ်းအား မရှိပါ';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ဤအချက်သည် သတိပေးချက်များကို စိတ်ကြိုက်ပြင်ဆင်ရန်နှင့် သင့်တိုးတက်မှုကို မှတ်တမ်းတင်ရန် ကူညီပေးသည်။';

  @override
  String get tigerSEye => 'ကျားမျက်လုံးကျောက်';

  @override
  String get today => 'ယနေ့';

  @override
  String get total => 'စုစုပေါင်း';

  @override
  String get totalHasanat => 'စုစုပေါင်း ဟာစနာသ်';

  @override
  String get trackProgress => 'တိုးတက်မှု မှတ်တမ်းတင်ရန်';

  @override
  String get trackYourReadingAndAchievements =>
      'သင့်ဖတ်ရှုမှုနှင့် အောင်မြင်မှုများကို မှတ်တမ်းတင်ပါ။';

  @override
  String get tryAgain => 'ထပ်ကြိုးစားပါ';

  @override
  String get undo => 'နောက်ပြန်ရန်';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'အက်ပ် အပြင်အဆင်နှင့် စိတ်ကြိုက်ပြင်ဆင်မှုအားလုံးကို ဖွင့်ပါ';

  @override
  String get usageGuidelines => 'အသုံးပြုမှု လမ်းညွှန်ချက်များ';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'ကိုယ်ပိုင်ဝတ်ပြုမှု၊ သင်ယူမှုနှင့် နေ့စဉ် အစ္စလာမ့်လုပ်ငန်းစဉ်များအတွက် Quran Pro ကို လေးစားစွာ အသုံးပြုပါ။';

  @override
  String get viewAll => 'အားလုံးကြည့်ရန်';

  @override
  String get w => 'နောက်';

  @override
  String get welcome => 'ကြိုဆိုပါသည်';

  @override
  String get west => 'အနောက်';

  @override
  String get yaHayyuYaQayyum => 'ယာ ဟယ်ယု ယာ ကယ်ယူမ်';

  @override
  String get youReAllSet => 'အဆင်သင့် ဖြစ်ပါပြီ!';

  @override
  String get yourProgress => 'သင့် တိုးတက်မှု';

  @override
  String get continueLabel => 'ဆက်လုပ်ရန်';

  @override
  String get amethyst => 'ခရမ်းရောင် ကျောက်သလင်း';

  @override
  String get indonesian => 'အင်ဒိုနီးရှား';

  @override
  String get turkish => 'တူရကီ';

  @override
  String get vietnamese => 'ဗီယက်နမ်';

  @override
  String get turquoise => 'တာကွိုက်စ် ကျောက်';

  @override
  String get wood => 'သစ်သား';

  @override
  String get left => 'ကျန်';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'ပင်မစာမျက်နှာတွင် စိတ်ဓာတ်ခွန်အား ရယူပါ။';

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get rounds => 'အကြိမ်များ';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'ဆုတောင်းချိန် သတိပေးချက်နှင့် မျက်နှာပြင်အပြည့် နှိုးစက်';

  @override
  String get holyMessage => 'နေ့စဉ် သတိပေးချက်';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'အက်ပ်ဆက်တင်အားလုံး တစ်နေရာတည်း';

  @override
  String get aboutQuranProDescription =>
      'ဆုတောင်းချိန်၊ ကိဗ်လာ၊ ကုရ်အာန်ဖတ်ခြင်းနှင့် တက်စ်ဗီဟ် တစ်ခုတည်းသော နေ့စဉ်အဖော်။';

  @override
  String get feedbackDescription =>
      'support@quranpro.app သို့ အကြံပြုချက်ပို့ပါ။ သင့်အကြံပြုချက်များက ဆုတောင်း၊ ကုရ်အာန်၊ ကိဗ်လာနှင့် တက်စ်ဗီဟ်ကို တိုးတက်စေပါသည်။';

  @override
  String get stopAudio => 'အသံရပ်ရန်';

  @override
  String get previousAyah => 'ယခင် အာယတ်';

  @override
  String get nextAyah => 'နောက် အာယတ်';

  @override
  String get reminderRing => 'အသံဖွင့်';

  @override
  String get reminderVibrate => 'တုန်ခါရုံသာ';

  @override
  String get reminderSilent => 'ပိတ်';

  @override
  String get darkMode => 'အမှောင်မုဒ်';

  @override
  String get unlimited => 'အကန့်အသတ်မရှိ';

  @override
  String get skip => 'ကျော်ရန်';

  @override
  String get productUnavailableFriendly =>
      'ဤပစ္စည်းကို ယခုမရနိုင်ပါ။ နောက်မှ ထပ်ကြိုးစားပါ။';

  @override
  String get restorePurchases => 'ဝယ်ယူမှုများ ပြန်လည်ရယူရန်';

  @override
  String get calibratingCompass => 'ချိန်ညှိနေသည်… ဖုန်းကို ၈ ပုံစံ လှုပ်ပါ';

  @override
  String get estimatedLocation => 'ခန့်မှန်းတည်နေရာ';

  @override
  String get exploreMore => 'ရှာဖွေရန်';

  @override
  String get dailyToolkit => 'နေ့စဉ် အစ္စလာမ် ကိရိယာများ';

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
  String get namesOfAllah => 'အလ္လာဟ်၏ အမည်တော် ၉၉ ပါး';

  @override
  String get asmaUlHusna => 'အသ်မာအ်ဥလ်-ဟုစ်နာ';

  @override
  String get searchNames => 'အမည် သို့မဟုတ် အဓိပ္ပာယ် ရှာရန်';

  @override
  String get noNamesFound => 'အမည် မတွေ့ပါ';

  @override
  String get islamicCalendar => 'အစ္စလာမ့် ပြက္ခဒိန်';

  @override
  String get hijriCalendarSubtitle =>
      'ဟိဂျ်ရီရက်စွဲများနှင့် အစ္စလာမ့်ပွဲတော်များ';

  @override
  String get upcomingIslamicEvents => 'လာမည့် ပွဲတော်များ';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ရက်အကြာ',
      one: 'မနက်ဖြန်',
      zero: 'ယနေ့',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'အစ္စလာမ့် နှစ်သစ်ကူး';

  @override
  String get eventAshura => 'အာရှူရာ နေ့';

  @override
  String get eventMawlid => 'မဝ်လိဒ် အန်-နဘီ';

  @override
  String get eventIsraMiraj => 'အစ်စရာနှင့် မိအ်ရာဂျ်';

  @override
  String get eventMidShaban => 'ရှအ်ဘာန် လလယ်';

  @override
  String get eventRamadanStart => 'ရမ်ဇာန် စတင်ခြင်း';

  @override
  String get eventLaylatAlQadr => 'လိုင်လတ်အလ်-ကဒ်ရ်';

  @override
  String get eventEidAlFitr => 'အီဒ်အလ်-ဖိတ်ရ်';

  @override
  String get eventArafah => 'အရဖာ နေ့';

  @override
  String get eventEidAlAdha => 'အီဒ်အလ်-အဒ်ဟာ';

  @override
  String get hijriDateNote =>
      'ဟိဂျ်ရီရက်စွဲများကို တွက်ချက်ထားခြင်း (ဥမ္မ အလ်-ကုရာ) ဖြစ်ပြီး ဒေသတွင်း လမြင်ချိန်နှင့် တစ်ရက်ကွာနိုင်ပါသည်။';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'သင်တို့အနက် အကောင်းဆုံးသူမှာ အကျင့်စာရိတ္တ အကောင်းဆုံးသူများ ဖြစ်သည်။ (စဟီဟ် ဗုခါရီ)';

  @override
  String get holyMessageText2 =>
      'အလ္လာဟ်သည် သင်တို့၏ ရုပ်ရည်နှင့် ပစ္စည်းဥစ္စာကို မကြည့်ပါ။ သင်တို့၏ နှလုံးသားနှင့် ကောင်းမှုများကို ကြည့်တော်မူသည်။ (မုစ်လင်မ်)';

  @override
  String get holyMessageText3 =>
      'အလ္လာဟ်ထံ အချစ်ဆုံး ကောင်းမှုများမှာ သေးငယ်စေကာမူ အဆက်မပြတ် ပြုလုပ်သောအရာများ ဖြစ်သည်။ (ဗုခါရီ)';

  @override
  String get holyMessageText4 =>
      'ကြင်နာမှုသည် အီမာန်၏ လက္ခဏာဖြစ်ပြီး ကြင်နာမှုမရှိသူတွင် အီမာန်မရှိ။ (မုစ်လင်မ်)';

  @override
  String get holyMessageText5 =>
      'ကောင်းသောစကားပြောပါ သို့မဟုတ် တိတ်ဆိတ်နေပါ။ (ဗုခါရီ)';

  @override
  String get aboutTagline =>
      'ဆုတောင်း၊ ကုရ်အာန်နှင့် အလ္လာဟ်ကို အောက်မေ့ခြင်းအတွက် သင်၏ နေ့စဉ်အဖော်။';

  @override
  String get aboutFeaturesTitle => 'ပါဝင်သည်များ';

  @override
  String get aboutFeaturePrayerTitle => 'ဆုတောင်းချိန်နှင့် အဇာန်';

  @override
  String get aboutFeaturePrayerBody =>
      'သင့်တည်နေရာအတွက် တိကျသော အချိန်များနှင့် မျက်နှာပြင်အပြည့် အဇာန်နှိုးစက်များ။';

  @override
  String get aboutFeatureQiblaTitle => 'ကိဗ်လာ လားရာ';

  @override
  String get aboutFeatureQiblaBody =>
      'သင်ဘယ်မှာရှိရှိ ကအ်ဗဟ်ကို ညွှန်ပြသော သံလိုက်အိမ်မြှောင်။';

  @override
  String get aboutFeatureQuranTitle => 'ကုရ်အာန် ဖတ်ရန်';

  @override
  String get aboutFeatureQuranBody =>
      'ဆူရာ ၁၁၄ ခုလုံးနှင့် ရပ်ထားရာမှ ဆက်ဖတ်ရန် စာညှပ်များ။';

  @override
  String get aboutFeatureTasbihTitle => 'ဒစ်ဂျစ်တယ် တက်စ်ဗီဟ်';

  @override
  String get aboutFeatureTasbihBody =>
      'တစ်ချက်တို့ရုံဖြင့် သင့်ဇိက်ရ်ကို ရေတွက်ပါ။';

  @override
  String get aboutFeatureNamesTitle =>
      'အမည်တော် ၉၉ ပါးနှင့် အစ္စလာမ့်ပြက္ခဒိန်';

  @override
  String get aboutFeatureNamesBody =>
      'အသ်မာအ်ဥလ်-ဟုစ်နာ၊ ဟိဂျ်ရီရက်စွဲများနှင့် အစ္စလာမ့်ပွဲတော်များ။';

  @override
  String get aboutFeatureReminderTitle =>
      'နေ့စဉ် သတိပေးချက်နှင့် ဆက်တိုက်မှတ်တမ်း';

  @override
  String get aboutFeatureReminderBody =>
      'နေ့စဉ် ဟဒီးသ်တစ်ခုနှင့် မပြတ်စဉ်ဆက်လုပ်ရန် ကူညီသော ဆက်တိုက်မှတ်တမ်းများ။';

  @override
  String get prayerTracker => 'ဆုတောင်း မှတ်တမ်း';

  @override
  String get prayerTrackerSubtitle => 'ဆုတောင်းပြီးသောအခါ အမှတ်ခြစ်ပါ';

  @override
  String prayedToday(int count) {
    return 'ယနေ့ $count/5 ဆုတောင်းပြီး';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer ကို ဆုတောင်းပြီးအဖြစ် မှတ်ပါ';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer အချိန် မစသေးပါ';
  }

  @override
  String get tapTimelineToMark => 'မှတ်သားရန် ဆုတောင်းချိန်ကို နှိပ်ပါ';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer ကို ဆုတောင်းပြီးအဖြစ် မှတ်ပြီး (+၁၀ ဟသနတ်)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ရက်ဆက်တိုက်',
      one: '၁ ရက်ဆက်တိုက်',
      zero: 'ဆက်တိုက်မှတ်တမ်း မရှိသေးပါ',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'ပြီးမြောက်မှု';

  @override
  String get totalPrayersLogged => 'မှတ်တမ်းတင်ထားသော ဆုတောင်းများ';

  @override
  String get todayPrayers => 'ယနေ့';

  @override
  String get fullDayStreakHint =>
      'ဆုတောင်းငါးချိန်လုံး မှတ်ထားသော ရက်များကို ဆက်တိုက်မှတ်တမ်းတွင် ရေတွက်သည်။';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'ကြော်ငြာမရှိဘဲ သင့်ဝတ်ပြုကိုးကွယ်မှုကို အပြည့်အဝ အာရုံစိုက်ပါ။';

  @override
  String get paywallChoosePlan => 'သင့်အစီအစဉ်ကို ရွေးပါ';

  @override
  String paywallContinue(String price) {
    return 'ဆက်လက်ရန် · $price';
  }

  @override
  String get paywallOneTimeNote =>
      'တစ်ကြိမ်တည်း ပေးချေမှု။ စာရင်းသွင်းမှု မဟုတ်ပါ။';

  @override
  String get paywallBenefitNoAds => 'မည်သည့်စာမျက်နှာတွင်မျှ ကြော်ငြာမရှိ';

  @override
  String get paywallBenefitFocus =>
      'အနှောင့်အယှက်မရှိ ကုရ်အာန်ဖတ်ပြီး ဆုတောင်းပါ';

  @override
  String get paywallBenefitLifetime => 'တစ်ကြိမ်ပေးပြီး ထာဝရ အသုံးပြုပါ';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro ၏ အနာဂတ် အပ်ဒိတ်များကို ပံ့ပိုးပါ';

  @override
  String get paywallLifetime => 'တစ်သက်တာ';

  @override
  String get periodModeTitle => 'ရာသီမုဒ်';

  @override
  String get periodModeOff =>
      'ဆုတောင်းမပြုသောရက်များတွင် မှတ်တမ်းကို ခေတ္တရပ်ပါ။ သင့်ဆက်တိုက်မှတ်တမ်း ဆက်ရှိနေမည်။';

  @override
  String periodModeOn(String date) {
    return '$date မှစ၍ ဖွင့်ထားသည်။ ဤရက်များက သင့်ဆက်တိုက်မှတ်တမ်းကို မဖြတ်ပါ။';
  }

  @override
  String get periodExcusedDay => 'ကင်းလွတ်ခွင့်';

  @override
  String get periodLongPressHint =>
      'ရက်စွဲကို ကင်းလွတ်ခွင့်ရက်အဖြစ်မှတ်ရန် ဖိထားပါ။';

  @override
  String get fridayReminderTitle => 'ဂျုမ်မုအဗ် မုဘာရက်';

  @override
  String get fridayReminderBody =>
      'ယနေ့ သောကြာနေ့: ဂျုမ်မုအဗ်အတွက် ပြင်ဆင်ပြီး ဆူရာအလ်-ကဟ်ဖ် ဖတ်ပါ။';

  @override
  String get fridayReminderSetting => 'သောကြာနေ့ သတိပေးချက်';

  @override
  String get fridayReminderSettingSubtitle =>
      'ဂျုမ်မုအဗ်နှင့် ဆူရာအလ်-ကဟ်ဖ်၊ သောကြာနံနက် ၁၀:၀၀';

  @override
  String get azkarMorning => 'နံနက် အစ်ကာရ်';

  @override
  String get azkarEvening => 'ညနေ အစ်ကာရ်';

  @override
  String get azkarMorningReminderBody => 'နံနက်ဇိက်ရ်ဖြင့် သင့်နေ့ကို စတင်ပါ။';

  @override
  String get azkarEveningReminderBody => 'ညနေဇိက်ရ်အတွက် အချိန်ရောက်ပါပြီ။';

  @override
  String get azkarReminderSetting => 'အစ်ကာရ် သတိပေးချက်များ';

  @override
  String get azkarReminderSettingSubtitle => 'နံနက် ၇:၀၀ နှင့် ညနေ ၁၇:၀၀';

  @override
  String get islamicRemindersChannel => 'အစ္စလာမ့် သတိပေးချက်များ';

  @override
  String get addHomeWidget => 'ပင်မစာမျက်နှာတွင် ဝစ်ဂျက်ထည့်ရန်';

  @override
  String get addHomeWidgetSubtitle =>
      'နောက်ဆုတောင်းချိန်နှင့် ရေတွက်နေချိန်ကို တစ်ချက်တည်း ကြည့်ပါ';

  @override
  String get addHomeWidgetUnsupported =>
      'သင့် launcher က အက်ပ်မှ ဝစ်ဂျက်မထည့်နိုင်ပါ။ ပင်မစာမျက်နှာကို ဖိထားပြီး Widgets ကိုဖွင့်ကာ Quran Pro ကို ရွေးပါ။';

  @override
  String get countdownNotification => 'အသိပေးချက်တွင် ရေတွက်ချိန်';

  @override
  String get countdownNotificationSubtitle =>
      'နောက်ဆုတောင်းချိန်နှင့် ကျန်ချိန်ကို အသိပေးဘားတွင် ထားပါ';

  @override
  String get azkarTitle => 'ဒူအာနှင့် အစ်ကာရ်';

  @override
  String get azkarSubtitle => 'ဟစ်စ်န် အလ်-မုစ်လင်မ်မှ နေ့စဉ်ဇိက်ရ်';

  @override
  String azkarCount(int count) {
    return 'အစ်ကာရ် $count ခု';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× ထပ်ရန်';
  }

  @override
  String get azkarTapToCount => 'ရေတွက်ရန် ကတ်ကို တို့ပါ';

  @override
  String get azkarDone => 'ပြီးပြီ';

  @override
  String get azkarAllDone =>
      'အားလုံးပြီးပါပြီ။ အလ္လာဟ်က သင့်ထံမှ လက်ခံတော်မူပါစေ။';

  @override
  String get azkarReset => 'ပြန်စရန်';

  @override
  String azkarSource(String source) {
    return 'ရင်းမြစ်: $source';
  }

  @override
  String get azkarCatMorning => 'နံနက်';

  @override
  String get azkarCatEvening => 'ညနေ';

  @override
  String get azkarCatAfterPrayer => 'ဆုတောင်းပြီးနောက်';

  @override
  String get azkarCatSleep => 'အိပ်ခါနီး';

  @override
  String get azkarCatWaking => 'အိပ်ရာနိုးချိန်';

  @override
  String get azkarCatAdhan => 'အဇာန်';

  @override
  String get azkarCatWudu => 'ဝုဇူ';

  @override
  String get azkarCatMosque => 'ဗလီ';

  @override
  String get azkarCatHome => 'အိမ်မှထွက်ခြင်းနှင့် ဝင်ခြင်း';

  @override
  String get azkarCatFood => 'အစားအစာစားခြင်း';

  @override
  String get azkarCatTravel => 'ခရီးသွားခြင်း';

  @override
  String get azkarCatDistress => 'စိတ်ပူပန်မှုနှင့် ဒုက္ခ';

  @override
  String get azkarCatForgiveness => 'ခွင့်လွှတ်ခြင်းတောင်းခံခြင်း';

  @override
  String get azkarCatPraise => 'အလ္လာဟ်ကို ချီးမွမ်းခြင်း';

  @override
  String get widgetPromptTitle => 'ပင်မစာမျက်နှာတွင် ဆုတောင်းချိန်';

  @override
  String get widgetPromptBody =>
      'အက်ပ်မဖွင့်ဘဲ နောက်ဆုတောင်းချိန်နှင့် တိုက်ရိုက်ရေတွက်ချိန်ကို ကြည့်ပါ။';

  @override
  String get widgetPromptAdd => 'ဝစ်ဂျက်ထည့်ရန်';

  @override
  String get widgetPromptLater => 'နောက်မှ';

  @override
  String get khatmTitle => 'ခတ်မ် အစီအစဉ်';

  @override
  String get khatmSubtitle => 'ကုရ်အာန်တစ်ခုလုံးကို အချိန်မီ အပြီးသတ်ပါ';

  @override
  String get khatmChoosePlan => 'ကုရ်အာန်ကို အပြီးသတ်ရန်';

  @override
  String khatmDays(int days) {
    return '$days ရက်';
  }

  @override
  String get khatmStart => 'အစီအစဉ် စတင်ရန်';

  @override
  String get khatmToday => 'ယနေ့ ဖတ်ရန်';

  @override
  String khatmPages(int from, int to) {
    return 'စာမျက်နှာ $from – $to';
  }

  @override
  String get khatmMarkDone => 'ယနေ့အပိုင်း ဖတ်ပြီးပါပြီ';

  @override
  String get khatmTodayDone => 'ယနေ့အပိုင်း ပြီးပါပြီ';

  @override
  String khatmProgress(int page) {
    return '$page / ၆၀၄ စာမျက်နှာ';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days ရက် ကျန်သည်';
  }

  @override
  String get khatmCurrentPage => 'ဖတ်ပြီးသော စာမျက်နှာများ';

  @override
  String get khatmFinished =>
      'သင် ကုရ်အာန်ကို အပြီးသတ်ပါပြီ! အလ္လာဟ်က လက်ခံတော်မူပါစေ။';

  @override
  String get khatmStartAgain => 'ခတ်မ်အသစ် စတင်ရန်';

  @override
  String khatmCompleted(int count) {
    return 'ပြီးစီးသော ခတ်မ်: $count';
  }

  @override
  String get khatmChangePlan => 'အစီအစဉ် ပြောင်းရန်';

  @override
  String get qadaTitle => 'ကဒါ ဆုတောင်းများ';

  @override
  String get qadaSubtitle => 'လွတ်သွားသော ဆုတောင်းများကို အစားချေရန် မှတ်ပါ';

  @override
  String qadaOwedTotal(int count) {
    return 'အစားချေရန် ဆုတောင်း $count ချိန်';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count ချိန် အစားချေပြီး';
  }

  @override
  String get qadaMakeUp => 'တစ်ချိန် အစားချေပြီး';

  @override
  String get qadaEstimate => 'လွတ်သွားသောရက်များ ထည့်ရန်';

  @override
  String get qadaEstimateHint =>
      'တစ်ရက်လျှင် ဆုတောင်းတစ်မျိုးစီ တစ်ချိန်စီ ထည့်သည်';

  @override
  String get qadaDaysField => 'ရက်';

  @override
  String get qadaAdd => 'ထည့်ရန်';

  @override
  String khatmPerDay(int pages) {
    return 'တစ်ရက်လျှင် စာမျက်နှာ $pages ခန့်';
  }

  @override
  String get zakatTitle => 'ဇကာသ် တွက်ချက်စက်';

  @override
  String get zakatSubtitle => 'နိစ်ဆာဘ်ထက်ကျော်သော စုဆောင်းငွေ၏ ၂.၅%';

  @override
  String get zakatAssets => 'သင်ပိုင်ဆိုင်သည်များ';

  @override
  String get zakatCash => 'ငွေသားနှင့် ဘဏ်လက်ကျန်';

  @override
  String get zakatGoldGrams => 'ရွှေ (ဂရမ်)';

  @override
  String get zakatSilverGrams => 'ငွေ (ဂရမ်)';

  @override
  String get zakatInvestments =>
      'ရင်းနှီးမြှုပ်နှံမှုနှင့် ကုန်သွယ်ကုန်ပစ္စည်း';

  @override
  String get zakatReceivables => 'သင့်ထံ ပေးရန်ကျန်သောငွေ';

  @override
  String get zakatDebts => 'ယခုပေးရမည့် အကြွေး';

  @override
  String get zakatPrices => 'ယနေ့ဈေးနှုန်း (တစ်ဂရမ်)';

  @override
  String get zakatGoldPrice => 'ရွှေဈေး';

  @override
  String get zakatSilverPrice => 'ငွေဈေး';

  @override
  String get zakatNisabBasis => 'နိစ်ဆာဘ် အခြေခံ';

  @override
  String get zakatGoldNisab => 'ရွှေ (၈၅ ဂရမ်)';

  @override
  String get zakatSilverNisab => 'ငွေ (၅၉၅ ဂရမ်)';

  @override
  String get zakatNetWealth => 'ဇကာသ်ပေးရမည့် စည်းစိမ်';

  @override
  String get zakatNisab => 'နိစ်ဆာဘ်';

  @override
  String get zakatDue => 'ပေးရမည့် ဇကာသ်';

  @override
  String get zakatBelowNisab => 'နိစ်ဆာဘ်အောက်: ဇကာသ် ပေးရန်မလို။';

  @override
  String get zakatNeedPrice =>
      'နိစ်ဆာဘ်တွက်ရန် ရွှေ သို့မဟုတ် ငွေဈေးကို ထည့်ပါ။';

  @override
  String get zakatDisclaimer =>
      'လပြက္ခဒိန်တစ်နှစ်ပြည့်အောင် ထားရှိသော စည်းစိမ်ကို ဇကာသ်ပေးရမည်။ အထူးအခြေအနေများတွင် ပညာရှင်ကို မေးပါ။';

  @override
  String get ramadanTitle => 'ရမ်ဇာန်';

  @override
  String get ramadanSubtitle => 'စဟူရ်၊ အီဖ်တာနှင့် သင်၏ အစာအဖြတ်များ';

  @override
  String ramadanDaysUntil(int days) {
    return 'ရမ်ဇာန်သို့ $days ရက်';
  }

  @override
  String ramadanDayOf(int day) {
    return 'ရမ်ဇာန် ရက် $day';
  }

  @override
  String get ramadanSuhoorEnds => 'စဟူရ် ပြီးဆုံးချိန်';

  @override
  String get ramadanIftar => 'အီဖ်တာ';

  @override
  String get ramadanUntilIftar => 'အီဖ်တာအထိ';

  @override
  String get ramadanUntilSuhoor => 'စဟူရ်ပြီးဆုံးချိန်အထိ';

  @override
  String get ramadanFastLog => 'ကျွန်ုပ်၏ အစာအဖြတ်များ';

  @override
  String ramadanFastCount(int count, int total) {
    return 'အစာဝတ် $count / $total ရက်';
  }

  @override
  String get ramadanFastHint => 'အစာဝတ်ကြောင်း မှတ်ရန် ရက်ကို တို့ပါ။';

  @override
  String get ramadanSuhoorReminder => 'စဟူရ် သတိပေးချက်';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'ရမ်ဇာန်တွင် ဖဂျ်ရ်မတိုင်မီ ၄၅ မိနစ်';

  @override
  String get ramadanSuhoorNotificationTitle => 'စဟူရ်စားချိန်';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'ဖဂျ်ရ်သည် $time တွင်ဖြစ်သည်။ ထိုမတိုင်မီ စားသောက်ပါ။';
  }

  @override
  String get ramadanNeedLocation =>
      'စဟူရ်နှင့် အီဖ်တာအတွက် ဆုတောင်းချိန်များ လိုအပ်သည်။';

  @override
  String get ramadanDuaIftar => 'အီဖ်တာ ဒူအာ';

  @override
  String get azkarCatIftar => 'အစာဖြေခြင်း';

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
  String get verseOfTheDay => 'ယနေ့၏ အာယတ်';

  @override
  String get shortcutsNow => 'ယခုအတွက်';

  @override
  String get shortcutKhatmToday => 'ယနေ့ ကုရ်အာန်ဖတ်ရန်';

  @override
  String get shortcutStartKhatm => 'ခတ်မ် စီစဉ်ရန်';

  @override
  String get hifzTitle => 'အလွတ်ကျက်ရန်';

  @override
  String get hifzSubtitle => 'အာယတ်များ စိတ်ထဲမှတ်မိသည်အထိ ထပ်ခါထပ်ခါ ရွတ်ပါ';

  @override
  String hifzRange(int from, int to) {
    return 'အာယတ် $from – $to';
  }

  @override
  String get hifzRepeatEach => 'အာယတ်တိုင်း ထပ်ရွတ်ရန်';

  @override
  String get hifzRounds => 'အပိုင်းအားလုံး ထပ်ရွတ်ရန်';

  @override
  String get hifzEndless => 'ကျွန်ုပ်မရပ်မချင်း';

  @override
  String get hifzHideText => 'အာရဗီစာသား ဖျောက်ရန်';

  @override
  String get hifzHideTextHint => 'ကိုယ့်ကိုယ်ကို စစ်ရန် အာယတ်ကို တို့ပါ';

  @override
  String get hifzStart => 'အလွတ်ကျက်ခြင်း စတင်ရန်';

  @override
  String get hifzStop => 'ရပ်ရန်';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'အာယတ် $ayah · $rep/$reps · အကြိမ် $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'ဝုဇူနှင့် ဆုတောင်း လမ်းညွှန်';

  @override
  String get guideSubtitle => 'အဆင့်ဆင့်';

  @override
  String get guideWudu => 'ဝုဇူ';

  @override
  String get guideSalah => 'ဆုတောင်း (ဆလာ)';

  @override
  String get guideNote =>
      'ဘုံ ဆွန်နီ အလေ့အကျင့်အတိုင်း ဖြစ်သည်။ ဂိုဏ်းများကြား အသေးစိတ်အချို့ ကွာခြားနိုင်သည်၊ သင်သင်ကြားခဲ့သည့်အတိုင်း လိုက်နာပါ။';

  @override
  String guideStep(int n) {
    return 'အဆင့် $n';
  }

  @override
  String get wudu1T => 'နီယတ်နှင့် ဗစ်စ်မီလ္လာဟ်';

  @override
  String get wudu1B =>
      'ဝုဇူပြုရန် နှလုံးသားထဲတွင် နီယတ်ထားပြီး ဗစ်စ်မီလ္လာဟ် ဟုဆိုပါ။';

  @override
  String get wudu2T => 'လက်ဆေးပါ';

  @override
  String get wudu2B =>
      'လက်နှစ်ဖက်စလုံးကို လက်ကောက်ဝတ်အထိ သုံးကြိမ်ဆေးပါ၊ လက်ချောင်းကြားများလည်း ဆေးပါ။';

  @override
  String get wudu3T => 'ပါးစပ်ဆေးပါ';

  @override
  String get wudu3B => 'ပါးစပ်ထဲ ရေထည့်ပြီး လှုပ်ကာ ထွေးထုတ်ပါ၊ သုံးကြိမ်။';

  @override
  String get wudu4T => 'နှာခေါင်းဆေးပါ';

  @override
  String get wudu4B =>
      'ညာလက်ဖြင့် နှာခေါင်းထဲ ရေစုပ်ပြီး ဘယ်လက်ဖြင့် ချေထုတ်ပါ၊ သုံးကြိမ်။';

  @override
  String get wudu5T => 'မျက်နှာဆေးပါ';

  @override
  String get wudu5B =>
      'ဆံပင်စပြတ်မှ မေးစေ့အထိနှင့် နားတစ်ဖက်မှ တစ်ဖက်အထိ မျက်နှာတစ်ခုလုံး သုံးကြိမ်ဆေးပါ။';

  @override
  String get wudu6T => 'လက်မောင်းဆေးပါ';

  @override
  String get wudu6B =>
      'ညာလက်ကို လက်ချောင်းထိပ်မှ တံတောင်ဆစ်အထိ (တံတောင်ဆစ်ပါ) သုံးကြိမ်ဆေးပြီး ဘယ်လက်ကိုလည်း ဆေးပါ။';

  @override
  String get wudu7T => 'ဦးခေါင်းကို လက်ဖြင့်သုတ်ပါ';

  @override
  String get wudu7B =>
      'လက်စို့စို့ဖြင့် ဦးခေါင်းကို ရှေ့မှနောက်၊ နောက်မှရှေ့ တစ်ကြိမ် သုတ်ပါ။';

  @override
  String get wudu8T => 'နားကို လက်ဖြင့်သုတ်ပါ';

  @override
  String get wudu8B =>
      'နားအတွင်းပိုင်းကို လက်ညှိုးဖြင့်၊ နောက်ပိုင်းကို လက်မဖြင့် တစ်ကြိမ်သုတ်ပါ။';

  @override
  String get wudu9T => 'ခြေဆေးပါ';

  @override
  String get wudu9B =>
      'ညာခြေကို ခြေကျင်းဝတ်အထိ (ခြေကျင်းဝတ်ပါ) သုံးကြိမ်ဆေးပါ၊ ခြေချောင်းကြားလည်းဆေးပြီး ဘယ်ခြေကိုလည်း ဆေးပါ။';

  @override
  String get wudu10T => 'ဝုဇူပြီးနောက် ဒူအာ';

  @override
  String get wudu10B =>
      'သက်သေခံချက်ပြုပြီး အလ္လာဟ်အား သင့်ကို သန့်စင်စေရန် တောင်းဆိုပါ။';

  @override
  String get salah1T => 'ကိဗ်လာဘက်လှည့်ပါ';

  @override
  String get salah1B =>
      'ဝုဇူပြုပြီး ကိဗ်လာဘက်လှည့်ကာ ရပ်ပြီး နှလုံးသားထဲတွင် ဆုတောင်းအတွက် နီယတ်ထားပါ။';

  @override
  String get salah2T => 'အစပြု တက်ဗီရ်';

  @override
  String get salah2B => 'စတင်ရန် လက်နှစ်ဖက်မြှောက်ပြီး အလ္လာဟု အက်ဘာ ဟုဆိုပါ။';

  @override
  String get salah3T => 'ရပ်ခြင်းနှင့် ရွတ်ဆိုခြင်း';

  @override
  String get salah3B =>
      'ညာလက်ကို ဘယ်လက်ပေါ်တင်ပါ။ ဆူရာအလ်-ဖာတိဟာ ရွတ်ပြီး အခြားဆူရာ သို့မဟုတ် အာယတ်အချို့ ရွတ်ပါ။';

  @override
  String get salah4T => 'ရုကူအ် (ကိုင်းညွှတ်ခြင်း)';

  @override
  String get salah4B =>
      'အလ္လာဟု အက်ဘာ ဟုဆိုပြီး ကျောမတ်မတ်၊ လက်များကို ဒူးပေါ်တင်ကာ ကိုင်းညွှတ်ပါ။';

  @override
  String get salah5T => 'ရုကူအ်မှ ထခြင်း';

  @override
  String get salah5B =>
      'ပထမစကားစုကို ဆိုရင်း ထပြီး မတ်မတ်ရပ်ပြီးနောက် ဒုတိယစကားစုကို ဆိုပါ။';

  @override
  String get salah6T => 'ဆုဂျူဒ် (ဦးခိုက်ခြင်း)';

  @override
  String get salah6B =>
      'အလ္လာဟု အက်ဘာ ဟုဆိုပြီး နဖူးနှင့်နှာခေါင်း၊ လက်ဝါးနှစ်ဖက်၊ ဒူးနှစ်ဖက်နှင့် ခြေချောင်းများကို မြေပေါ်ထားကာ ဦးခိုက်ပါ။';

  @override
  String get salah7T => 'ဆုဂျူဒ်နှစ်ကြိမ်ကြား ထိုင်ခြင်း';

  @override
  String get salah7B =>
      'အလ္လာဟု အက်ဘာ ဟုဆိုပြီး ခဏထိုင်ကာ ဒုတိယဆုဂျူဒ်ကို ထိုနည်းတူ ပြုလုပ်ပါ။ ဤသို့ဖြင့် ရကအတ် တစ်ခု ပြီးဆုံးသည်။';

  @override
  String get salah8T => 'တရှဟ်ဟုဒ်';

  @override
  String get salah8B => 'ဒုတိယရကအတ်တိုင်းပြီးနောက် ထိုင်ပြီး တရှဟ်ဟုဒ် ရွတ်ပါ။';

  @override
  String get salah9T => 'ပရောဖက်အား ဆုတောင်းပေးခြင်း';

  @override
  String get salah9B =>
      'နောက်ဆုံးထိုင်ချိန်တွင် တရှဟ်ဟုဒ်ပြီးနောက် ပရောဖက်မြတ် ﷺ အား ကောင်းချီးပေးရန် ဆုတောင်းပါ။';

  @override
  String get salah10T => 'အဆုံးသတ် ဆလာမ်';

  @override
  String get salah10B =>
      'မျက်နှာကို ညာဘက်နှင့် ထို့နောက် ဘယ်ဘက်လှည့်ပြီး အကြိမ်တိုင်း အဿလာမု အလိုင်ကွမ် ဝရဟ်မတုလ္လာဟ် ဟုဆိုပါ။';

  @override
  String get salahRakahs =>
      'မဖြစ်မနေ ရကအတ်များ: ဖဂျ်ရ် ၂ · ဇုဟ်ရ် ၄ · အဆ်ရ် ၄ · မဂ်ရိဘ် ၃ · အီရှာ ၄';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ပြီးပါပြီ';
  }

  @override
  String get prayerDoneAccept => 'အလ္လာဟ်က သင့်ဆုတောင်းနမာဇ်ကို လက်ခံပါစေ';

  @override
  String prayerDoneToday(int count) {
    return 'ယနေ့ - နမာဇ် $count/5 ကြိမ်';
  }

  @override
  String get prayerDoneAllFive => 'ယနေ့ ငါးကြိမ်သော နမာဇ်အားလုံး ပြီးပါပြီ။';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ဟာဆာနတ်';
  }

  @override
  String get prayerDoneContinue => 'ဆက်လက်ရန်';

  @override
  String get prayerDoneDouble => 'x2 · ကြော်ငြာကြည့်ရန်';

  @override
  String get prayerDoneDoubled => 'နှစ်ဆဖြစ်ပါပြီ။';

  @override
  String get alarmStop => 'ရပ်ရန်';

  @override
  String get alarmSwipeHint => 'ရပ်ရန် အပေါ် သို့မဟုတ် အောက်သို့ ပွတ်ဆွဲပါ';

  @override
  String get alarmOpenApp => 'အက်ပ်ဖွင့်ရန်';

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
  String get splashAdsNotice => 'ဤလုပ်ဆောင်ချက်တွင် ကြော်ငြာများ ပါဝင်နိုင်သည်';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr နောက်နှင့် $asr နောက်';
  }

  @override
  String get azkarDoneToday => 'ယနေ့ ပြီးပါပြီ';

  @override
  String get skinsTitle => 'အသွင်များ';

  @override
  String get skinsSettingsSubtitle =>
      'အက်ပ်အသွင်များနှင့် တက်စ်ဘီ ပုတီးလုံးများ';

  @override
  String get skinsTabApp => 'အက်ပ်အသွင်';

  @override
  String get skinsTabBeads => 'တက်စ်ဘီ ပုတီးလုံးများ';

  @override
  String get skinEmerald => 'မြကျောက်စိမ်း';

  @override
  String get skinEmeraldDesc =>
      'နက်ရှိုင်းသော မြကျောက်စိမ်းနှင့် နူးညံ့သော ရွှေရောင်';

  @override
  String get skinDesert => 'သဲကန္တာရ ညနေစောင်း';

  @override
  String get skinDesertDesc => 'နွေးထွေးသော သဲ၊ ရွှေဝါအလင်း၊ သဲတောင်စောင်းများ';

  @override
  String get skinMedina => 'မဒီနာ ည';

  @override
  String get skinMedinaDesc =>
      'သန်းခေါင်ယံ အင်ဒီဂိုရောင်၊ လခြမ်းနှင့် ကြယ်များ';

  @override
  String get skinAndalus => 'အန်ဒါလုစ် ပတ္တမြား';

  @override
  String get skinAndalusDesc =>
      'မြင်းခွာပုံ ထိုးထွက်များအောက်ရှိ အနီရင့်နှင့် ပန်းရောင်ရွှေ';

  @override
  String get skinIsfahan => 'အစ်စဖာဟန် ကြွေပြားများ';

  @override
  String get skinIsfahanDesc =>
      'ရှစ်ဖက်ကြယ်များပါ တာကွိုက်စ်ရောင် ကြွေပြားလက်ရာ';

  @override
  String get skinAmethyst => 'အမီသစ်';

  @override
  String get skinAmethystDesc => 'ဆက်စပ်နေသော စက်ဝိုင်းများပါ ခရမ်းရောင်ည';

  @override
  String get skinOnyxGold => 'အွန်နစ်နှင့် ရွှေ';

  @override
  String get skinOnyxGoldDesc => 'မဲနက်၊ စစ်စစ်ရွှေရောင် ကွက်ကွက်နှင့် ဘောင်';

  @override
  String get skinRamadan => 'ရမ်ဇာန် ည';

  @override
  String get skinRamadanDesc =>
      'တော်ဝင်အပြာ၊ ရွှေမီးအိမ်များ၊ ခုံးများနှင့် လခြမ်း';

  @override
  String get beadWood => 'အဂါးဝုဒ်';

  @override
  String get beadJade => 'စိမ်းသော ဂျိတ်';

  @override
  String get beadOnyx => 'အနက်ရောင် အွန်နစ်';

  @override
  String get beadLapis => 'လပ်ပီစ် လာဇူလီ';

  @override
  String get beadCarnelian => 'အနီရောင် ကာနီလီယန်';

  @override
  String get beadPearl => 'ပုလဲ';

  @override
  String get beadAmethyst => 'အမီသစ်';

  @override
  String get beadTurquoise => 'တာကွိုက်စ်';

  @override
  String get beadTigersEye => 'ကျားမျက်လုံးကျောက်';

  @override
  String get beadGolden => 'ရွှေဖီလီဂရီ';

  @override
  String get skinInUse => 'သုံးနေသည်';

  @override
  String get skinApply => 'အသုံးပြုမည်';

  @override
  String get skinFree => 'အခမဲ့';

  @override
  String get skinLocked => 'လော့ခ်ချထားသည်';

  @override
  String skinUnlockHasanat(String count) {
    return 'Hasanat $count ရယူပါ';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'ဇိက်ရ် $count ပြီးအောင်လုပ်ပါ';
  }

  @override
  String get skinWatchAd => 'ကြော်ငြာကြည့်ပါ- ၃ ရက် စမ်းသုံးပါ';

  @override
  String get skinPremiumOnly => 'Premium သာ';

  @override
  String get skinGetPremium => 'Premium ဖြင့် အပြီးသတ် ဖွင့်ပါ';

  @override
  String get skinAdNotReady => 'ကြော်ငြာ မအဆင်သင့်သေးပါ။ ခဏနေမှ ထပ်ကြိုးစားပါ။';

  @override
  String skinUnlockedToast(String name) {
    return '$name ဖွင့်ပြီးပါပြီ။';
  }

  @override
  String skinYourHasanat(String count) {
    return 'သင့် Hasanat- $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'သင့် ဇိက်ရ်- $count';
  }

  @override
  String get skinChooseBeads => 'ပုတီးလုံးများ ရွေးပါ';

  @override
  String skinTrialLeft(String time) {
    return 'စမ်းသုံး · $time ကျန်';
  }

  @override
  String skinTrialToast(String name) {
    return '$name ကို ၃ ရက် ဖွင့်ပြီးပါပြီ';
  }

  @override
  String get skinRamadanFreeHint => 'ရမ်ဇာန်တိုင်း အခမဲ့';

  @override
  String get skinsTabFrames => 'ဘောင်များ';

  @override
  String get frameHint => 'စူရဟ်ခေါင်းစဉ်ပတ်လည် ဘောင်။ အားလုံး အခမဲ့။';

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
  String get frameNone => 'ဘောင်မရှိ';

  @override
  String get frameCartouche => 'ကာတူးရှ်';

  @override
  String get frameClassic => 'ရှေးရိုးရွှေ';

  @override
  String get frameMihrab => 'မိဟ်ရာဘ် ခုံး';

  @override
  String get frameOttoman => 'အော့တိုမန်';

  @override
  String get frameStar => 'ကြယ်ထိပ်များ';

  @override
  String get frameVine => 'နွယ်ပင်ရစ်';

  @override
  String get frameBeads => 'ပုလဲအနား';

  @override
  String get frameRoyal => 'တော်ဝင်သရဖူ';

  @override
  String get notificationPermissionNeeded =>
      'ဤသတိပေးချက် ရရန် ဆက်တင်တွင် အကြောင်းကြားချက်များကို ခွင့်ပြုပါ။';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'အပြင်အဆင်နှင့် ပုတီးစေ့အသစ်များ- ရက် 7 ရက် အခမဲ့ စမ်းသုံးပါ။ $time ကျန်';
  }

  @override
  String get newBadge => 'အသစ်';

  @override
  String get iapSuccessTitle => 'ဝယ်ယူမှု ပြီးပါပြီ';

  @override
  String iapSuccessBody(String product) {
    return '$product ကို သင် ရရှိပါပြီ။ အက်ပ်ကို ကူညီပံ့ပိုးသည့်အတွက် ကျေးဇူးတင်ပါသည်။';
  }

  @override
  String get iapRestoredTitle => 'ဝယ်ယူမှု ပြန်လည်ရရှိပါပြီ';

  @override
  String iapRestoredBody(String product) {
    return '$product ကို ဤစက်တွင် ပြန်သုံးနိုင်ပါပြီ။';
  }

  @override
  String get iapFailedTitle => 'ဝယ်ယူမှု မအောင်မြင်ပါ';

  @override
  String get iapFailedBody =>
      'သင့်ထံမှ ငွေမကောက်ခံထားပါ။ အင်တာနက်နှင့် ငွေပေးချေမှုနည်းလမ်းကို စစ်ပြီး ထပ်ကြိုးစားပါ။';

  @override
  String get iapUnlockSkins =>
      'အပြင်အဆင်အားလုံးနှင့် တက်စ်ဘီ ပုတီးစေ့များ ဖွင့်ပြီး';

  @override
  String get iapChooseTheme => 'အပြင်အဆင် ရွေးပါ';

  @override
  String get hifzGuide =>
      'အလွတ်ကျက်ရန် ဤနေရာကို နှိပ်ပါ- အာယတ်များကို ထပ်ခါထပ်ခါနားထောင်ပြီး မိမိကိုယ်ကို စစ်ဆေးရန် စာသားကို ဖျောက်ထားပါ';

  @override
  String get gotIt => 'နားလည်ပါပြီ';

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
  String get alarmVibrateOnly => 'ဤဆုတောင်းချိန်အတွက် တုန်ခါမှုသာ';

  @override
  String get prayerAlertQuestion => 'ဆုတောင်းချိန်ကို ဘယ်လိုအသိပေးရမလဲ?';

  @override
  String get prayerAlertAdhan => 'အဇာန်';

  @override
  String get prayerAlertChangeLater =>
      'ပင်မစာမျက်နှာတွင် ဆုတောင်းချိန်တစ်ခုချင်းအတွက် ပြောင်းနိုင်သည်။';

  @override
  String get inviteFriends => 'သူငယ်ချင်းများကို ဖိတ်ပါ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'ဖိတ်သည့်နေ့တိုင်း $points ပွိုင့် ရယူပါ';
  }

  @override
  String get inviteSheetTitle => 'သူငယ်ချင်းများကို ဖိတ်ပြီး ပွိုင့်ရယူပါ';

  @override
  String get inviteRewardYou => 'သင်၊ တစ်နေ့တစ်ကြိမ်';

  @override
  String get inviteRewardFriend => 'သင့်သူငယ်ချင်း၊ ထည့်သွင်းသည့်အခါ';

  @override
  String get inviteDoneToday => 'ယနေ့ ရရှိပြီးပါပြီ၊ မနက်ဖြန် ပြန်လာပါ';

  @override
  String get inviteSheetBody =>
      'သင့်သူငယ်ချင်းများ ဆွလာသ် မလွတ်စေရန် Quran Pro ကို မျှဝေပါ။ ပွိုင့်များဖြင့် အပြင်အဆင်များနှင့် တစ်ဗီးပုတီးစေ့များကို ဖွင့်နိုင်သည်။';

  @override
  String get inviteShareButton => 'ဖိတ်ကြားလင့်ခ် မျှဝေရန်';

  @override
  String inviteShareMessage(int points, String link) {
    return 'အဿလာမုအလိုင်းကွမ်! ကျွန်ုပ်သည် အဇာန်၊ ကိဗ်လာနှင့် ကုရ်အာန်ပါဝင်သော ဆွလာသ်အချိန်များအတွက် Quran Pro ကို သုံးပါသည်။ ကျွန်ုပ်၏လင့်ခ်ဖြင့် ထည့်သွင်းပြီး အခမဲ့ ပွိုင့် $points ရယူပါ- $link';
  }

  @override
  String get inviteWelcomeTitle => 'သင့်သူငယ်ချင်းထံမှ ကြိုဆိုလက်ဆောင်';

  @override
  String get pointsTaskInvite => 'သူငယ်ချင်းတစ်ဦးကို ဖိတ်ပါ';

  @override
  String get appNewsSetting => 'အက်ပ်သတင်းများ';

  @override
  String get appNewsSettingSubtitle =>
      'အက်ပ်အပ်ဒိတ်များနှင့် ရံဖန်ရံခါ သတိပေးချက်များ';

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
