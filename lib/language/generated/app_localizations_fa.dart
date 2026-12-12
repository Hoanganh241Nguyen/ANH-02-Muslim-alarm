// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get week => 'هفته';

  @override
  String get month => 'ماه';

  @override
  String get lifetime => 'کل زمان';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'کمی از کار خود فاصله بگیرید و برای الله وقت بگذارید.';

  @override
  String get prayerAlarmDefaultName => 'نماز';

  @override
  String productUnavailable(Object id) {
    return 'محصول $id برای خرید در دسترس نیست.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'خرید $productId با موفقیت انجام شد!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'خرید $productId بازیابی شد!';
  }

  @override
  String daysCount(Object count) {
    return '$count روز';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'نماز بعدی: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'فاصله تا مکه: $distance کیلومتر';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes دقیقه دیگر یادآوری کن';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'وقت نماز $prayerName فرا رسید';
  }

  @override
  String roundValue(Object round) {
    return 'دور: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language انتخاب شد';
  }

  @override
  String juzNumber(Object juz) {
    return 'جزء $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'صفحه $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'حزب $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: آیه $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count آیه';
  }

  @override
  String ayahNo(Object ayah) {
    return 'شماره آیه: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current از $total آیه';
  }

  @override
  String get selectSurah => 'انتخاب سوره';

  @override
  String get meccan => 'مکی';

  @override
  String get medinan => 'مدنی';

  @override
  String levelNumber(Object level) {
    return 'سطح $level';
  }

  @override
  String get surahAlBaqarah2238 => '(سوره بقره 2:238)';

  @override
  String get text1juz => '1 جزء';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 صفحه';

  @override
  String get text100dhikr => '100 ذکر';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 صفحه';

  @override
  String get text28cclearsky => '28°C - آسمان صاف';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 صفحه';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'درباره';

  @override
  String get aboutQuranPro => 'درباره Quran Pro';

  @override
  String get activity => 'فعالیت';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'تبلیغ در حال بارگذاری است. لطفاً کمی بعد دوباره تلاش کنید.';

  @override
  String get addCustomDhikr => 'افزودن ذکر دلخواه';

  @override
  String get addCustomDhikr2 => 'افزودن ذکر دلخواه';

  @override
  String get addDhikr => 'افزودن ذکر';

  @override
  String get adjustPosition => 'تنظیم موقعیت';

  @override
  String get afternoon => 'بعدازظهر';

  @override
  String get alMasjidAlHaram => 'المسجد الحرام';

  @override
  String get alhamdulillahiRabbilAlamin => 'الحمد لله رب العالمین';

  @override
  String get alignedToQibla => 'رو به قبله';

  @override
  String get allPraiseIsDueToAllah => 'همه ستایش‌ها از آنِ الله است';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'همه امکانات ویژه با قیمت تخفیف‌خورده';

  @override
  String get allInOneQuranApp => 'اپلیکیشن جامع قرآن';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'الله برای من کافی است؛ هیچ معبودی جز او نیست';

  @override
  String get allahIsTheGreatest => 'الله بزرگ‌ترین است';

  @override
  String get allahuAkbar => 'الله اکبر';

  @override
  String get allahummaSalliAlaMuhammad => 'اللهم صل علی محمد';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'دسترسی به موقعیت مکانی را اجازه دهید یا برای استفاده از برنامه پیش‌فرض، تلاش دوباره را بزنید.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'برای دریافت اوقات نماز و یادآورهای روزانه، اعلان‌ها را اجازه دهید.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'اجازه دهید برنامه در پس‌زمینه اجرا شود';

  @override
  String get app => 'برنامه';

  @override
  String get arabic => 'عربی';

  @override
  String get asr => 'عصر';

  @override
  String get auzuBillahiMinAshShaytanirRajim => 'اعوذ بالله من الشیطان الرجیم';

  @override
  String get avg => 'میانگین';

  @override
  String get ayah => 'آیه';

  @override
  String get batteryOptimization => 'بهینه‌سازی باتری';

  @override
  String get beautifulWidgets => 'ویجت‌های زیبا';

  @override
  String get bestValue => 'بهترین ارزش';

  @override
  String get blackOnyx => 'اونیکس سیاه';

  @override
  String get bookmarks => 'نشانک‌ها';

  @override
  String get brightIvoryInterface => 'رابط روشن عاجی';

  @override
  String get calculatingDistance => 'در حال محاسبه فاصله...';

  @override
  String get calibrateYourDirection => 'جهت خود را کالیبره کنید';

  @override
  String get cancel => 'لغو';

  @override
  String get change => 'تغییر';

  @override
  String get changeTasbihMode => 'حالت تسبیح تغییر کند؟';

  @override
  String get chooseDhikr => 'انتخاب ذکر';

  @override
  String get chooseDisplayLanguage => 'انتخاب زبان نمایش';

  @override
  String get chooseTheme => 'انتخاب پوسته';

  @override
  String get chooseYourPreferredLanguage => 'زبان مورد نظر خود را انتخاب کنید';

  @override
  String get clickOrSwipeToCount => 'برای شمردن ضربه بزنید یا بکشید';

  @override
  String get close => 'بستن';

  @override
  String get closeCustomGoal => 'بستن هدف دلخواه';

  @override
  String get completeAtLeast33Dhikr => 'حداقل 33 ذکر را کامل کنید';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'قلب خود را با قرآن کریم پیوند دهید.';

  @override
  String get continueReading => 'ادامه خواندن';

  @override
  String get countsPerRound => 'تعداد در هر دور';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'مجموعه خود را با گوهرهای معنوی استادانه بسازید.';

  @override
  String get current => 'فعلی';

  @override
  String get current2 => 'فعلی';

  @override
  String get currentLocationToMecca => 'از موقعیت فعلی تا مکه';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'پیشرفت فعلی برای حالت جدید بازنشانی می‌شود.';

  @override
  String get currentStreak => 'زنجیره فعلی';

  @override
  String get custom => 'دلخواه';

  @override
  String get customDhikr => 'ذکر دلخواه';

  @override
  String get customGoal => 'هدف دلخواه';

  @override
  String get customPrayerSounds => 'صداهای اذان دلخواه';

  @override
  String get dailyGoal => 'هدف روزانه';

  @override
  String get dailyQuests => 'مأموریت‌های روزانه';

  @override
  String get dailyQuranReminder => 'یادآور روزانه قرآن';

  @override
  String get dailyReminders => 'یادآورهای روزانه';

  @override
  String get dailyTasbih => 'تسبیح روزانه';

  @override
  String get dark => 'تیره';

  @override
  String get dawn => 'سپیده‌دم';

  @override
  String get debug => 'اشکال‌زدایی';

  @override
  String get dhikr => 'ذکر';

  @override
  String get dhikrActivity => 'فعالیت ذکر';

  @override
  String get dhuAlHijjah => 'ذوالحجه';

  @override
  String get dhuAlQadah => 'ذوالقعده';

  @override
  String get dhuhr => 'ظهر';

  @override
  String get direction => 'جهت';

  @override
  String get disableBatteryOptimization => 'غیرفعال کردن بهینه‌سازی باتری';

  @override
  String get disableOptimization => 'غیرفعال کردن بهینه‌سازی';

  @override
  String get distance => 'فاصله';

  @override
  String get e => 'خ';

  @override
  String get eGHasbunallah => 'مثلاً حسبنا الله';

  @override
  String get east => 'شرق';

  @override
  String get enableAutoStart => 'فعال کردن اجرای خودکار';

  @override
  String get enableNotifications => 'فعال کردن اعلان‌ها';

  @override
  String get notificationsEnabled => 'اعلان‌ها فعال شد';

  @override
  String get enableReminders => 'فعال کردن یادآورها';

  @override
  String get english => 'انگلیسی';

  @override
  String get enterYourName => 'نام خود را وارد کنید';

  @override
  String get equipped => 'انتخاب‌شده';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'هر آنچه برای تجربه بهتر قرآن نیاز دارید.';

  @override
  String get fajr => 'فجر';

  @override
  String get feedback => 'بازخورد';

  @override
  String get first => 'اولین';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'برای دقیق‌ترین نتیجه، گوشی را صاف نگه دارید و از اجسام مغناطیسی دور کنید.';

  @override
  String get free => 'رایگان';

  @override
  String get fullBundle => 'بسته کامل';

  @override
  String get getAnAdFreeExperienceForever =>
      'برای همیشه تجربه‌ای بدون تبلیغ داشته باشید';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'یادآوری بگیرید تا بخوانید و پیوسته بمانید.';

  @override
  String get getStarted => 'شروع کنید';

  @override
  String get gloryAndPraiseBeToAllah => 'پاکی و ستایش از آنِ الله است';

  @override
  String get gloryBeToAllah => 'پاک و منزه است الله';

  @override
  String get gloryBeToAllahTheMagnificent => 'پاک و منزه است الله عظیم';

  @override
  String get goToHome => 'رفتن به خانه';

  @override
  String get goldenEngraved => 'حکاکی طلایی';

  @override
  String get greenJade => 'یشم سبز';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'هانوی، ویتنام';

  @override
  String get haptic => 'لرزش';

  @override
  String get hasanatHub => 'مرکز حسنات';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'حسبی الله لا إله إلا هو';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'خانه';

  @override
  String get howYourDataIsHandled => 'داده‌های شما چگونه مدیریت می‌شود';

  @override
  String get iSeekForgivenessFromAllah => 'از الله آمرزش می‌خواهم';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'از شیطان رانده‌شده به الله پناه می‌برم';

  @override
  String get immediateAlerts => 'هشدارهای فوری';

  @override
  String get inTheNameOfAllah => 'به نام الله';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ما از آنِ الله هستیم و به سوی او بازمی‌گردیم';

  @override
  String get innaLillahiWaInnaIlayhiRajiun => 'إنا لله وإنا إلیه راجعون';

  @override
  String get isha => 'عشاء';

  @override
  String get jumadaAlAwwal => 'جمادی‌الاول';

  @override
  String get jumadaAlThani => 'جمادی‌الثانی';

  @override
  String get juz => 'جزء';

  @override
  String get juz2 => 'جزء';

  @override
  String get keepAdhanAlarmsReliable => 'اذان‌ها را قابل اعتماد نگه دارید';

  @override
  String get keepItUpYouReDoingGreat => 'ادامه بده! عالی پیش می‌روی.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'اذان را حتی وقتی برنامه بسته است قابل اعتماد نگه دارید.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'لا حول ولا قوة إلا بالله';

  @override
  String get laIlahaIllallah => 'لا إله إلا الله';

  @override
  String get language => 'زبان';

  @override
  String get lapisLazuli => 'لاجورد';

  @override
  String get last7Days => '7 روز گذشته';

  @override
  String get later => 'بعداً';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'بیایید سفر زیبای شما با قرآن را آغاز کنیم.';

  @override
  String get letSPersonalizeYourExperience =>
      'بیایید تجربه شما را\nشخصی‌سازی کنیم';

  @override
  String get light => 'روشن';

  @override
  String get lightMode => 'حالت روشن';

  @override
  String get listenToOrReadAnyAyahToday => 'امروز یک آیه بخوانید یا گوش دهید';

  @override
  String get locating => 'در حال مکان‌یابی...';

  @override
  String get location => 'موقعیت';

  @override
  String get locationPermissionsAreDenied => 'دسترسی به موقعیت مکانی رد شد';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'دسترسی به موقعیت مکانی برای همیشه رد شده است.';

  @override
  String get locationServicesAreDisabled => 'سرویس موقعیت مکانی غیرفعال است.';

  @override
  String get longestStreak => 'طولانی‌ترین زنجیره';

  @override
  String get maghrib => 'مغرب';

  @override
  String get maybeLater => 'شاید بعداً';

  @override
  String get meccaSaudiArabia => 'مکه، عربستان سعودی';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'پروردگارا، بیامرز و رحم کن';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'پروردگارا، به هر خیری که بر من فرو فرستی نیازمندم';

  @override
  String get myLordIncreaseMeInKnowledge => 'پروردگارا، بر دانشم بیفزا';

  @override
  String get myLordMakeItEasyAndDoNot => 'پروردگارا، آسان کن و دشوار مگردان';

  @override
  String get n => 'ش';

  @override
  String get nameOptional => 'نام (اختیاری)';

  @override
  String get next => 'بعدی';

  @override
  String get nextDhikr => 'ذکر بعدی';

  @override
  String get nextPrayer => 'نماز بعدی';

  @override
  String get night => 'شب';

  @override
  String get nightEmeraldInterface => 'رابط زمردی شب';

  @override
  String get noBookmarksYet => 'هنوز نشانکی نیست';

  @override
  String get noon => 'نیم‌روز';

  @override
  String get north => 'شمال';

  @override
  String get northeast => 'شمال شرقی';

  @override
  String get northwest => 'شمال غربی';

  @override
  String get notificationsAlarm => 'اعلان‌ها و هشدار';

  @override
  String get notificationsForPrayerTimes => 'اعلان برای اوقات نماز';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'بار الها، بر محمد درود فرست';

  @override
  String get oEverLivingOSustainer => 'ای زنده، ای پاینده';

  @override
  String get openAutoStart => 'باز کردن اجرای خودکار';

  @override
  String get optimizeAdhanPerformance => 'بهینه‌سازی عملکرد اذان';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'پروردگارا، در این دنیا به ما نیکی عطا کن';

  @override
  String get page => 'صفحه';

  @override
  String get pearl => 'مروارید';

  @override
  String get personalizeYourAdhanNotifications =>
      'اعلان‌های اذان خود را شخصی‌سازی کنید';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'ستایش از آنِ الله، پروردگار جهانیان است';

  @override
  String get prayerAlarms => 'هشدارهای نماز';

  @override
  String get prayerSchedule => 'برنامه اوقات نماز';

  @override
  String get prayerTimeNotifications => 'اعلان اوقات نماز';

  @override
  String get prayerTimesAreLoading => 'اوقات نماز در حال بارگذاری است';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'اوقات نماز، قبله، خواندن قرآن و تسبیح در یک همراه روزانه.';

  @override
  String get prayerQuranQibla => 'نماز • قرآن • قبله';

  @override
  String get premiumThemes => 'پوسته‌های ویژه';

  @override
  String get preparingYourSpiritualJourney =>
      'در حال آماده‌سازی سفر معنوی شما...';

  @override
  String get previousDhikr => 'ذکر قبلی';

  @override
  String get privacyChoices => 'گزینه‌های حریم خصوصی';

  @override
  String get privacyPolicy => 'سیاست حریم خصوصی';

  @override
  String get qibla => 'قبله';

  @override
  String get qiblaFinder => 'قبله‌نما';

  @override
  String get qiblaMap => 'نقشه قبله';

  @override
  String get quran => 'قرآن';

  @override
  String get quranPlayback => 'پخش قرآن';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro اوقات نماز، قبله، خواندن قرآن و تسبیح را در یک همراه ساده روزانه گرد هم می‌آورد.';

  @override
  String get quranProPreferences => 'تنظیمات Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro تنظیمات آشنایی و پیشرفت را به‌صورت محلی روی همین دستگاه ذخیره می‌کند. ممکن است از تحلیل داده برای بهبود پایداری و کیفیت استفاده شود.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro پیشرفت تسبیح شما را به‌صورت محلی روی همین دستگاه ذخیره می‌کند. ممکن است از تحلیل داده برای بهبود پایداری و کیفیت برنامه استفاده شود.';

  @override
  String get quranRecitation => 'تلاوت قرآن';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ربنا آتنا فی الدنیا حسنة';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'رب إنی لما أنزلت إلیّ من خیر فقیر';

  @override
  String get rabbiYassirWaLaTuassir => 'رب یسر ولا تعسر';

  @override
  String get rabbiZidniIlma => 'رب زدنی علماً';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'رب اغفر وارحم وأنت خیر الراحمین';

  @override
  String get rabiAlAwwal => 'ربیع‌الاول';

  @override
  String get rabiAlThani => 'ربیع‌الثانی';

  @override
  String get rateApp => 'امتیاز به برنامه';

  @override
  String get rateQuranPro => 'امتیاز به Quran Pro';

  @override
  String get readListen => 'خواندن و شنیدن';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'قرآن را با تلاوت‌های زیبا بخوانید.';

  @override
  String get recent => 'اخیر';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'پیشنهادشده برای شیائومی، اوپو، ویوو و هواوی';

  @override
  String get redCarnelian => 'عقیق سرخ';

  @override
  String get remindMeAt => 'یادآوری در ساعت';

  @override
  String get removeAds => 'حذف تبلیغات';

  @override
  String get requestingLocationPermission =>
      'در حال درخواست دسترسی به موقعیت...';

  @override
  String get reset => 'بازنشانی';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get returnToCompass => 'بازگشت به قطب‌نما';

  @override
  String get s => 'ج';

  @override
  String get save => 'ذخیره';

  @override
  String get saveGoal => 'ذخیره هدف';

  @override
  String get searchSurahNumberArabic => 'جستجوی سوره، شماره، عربی...';

  @override
  String get searchSurah => 'جستجوی سوره...';

  @override
  String get selectLanguage => 'انتخاب زبان';

  @override
  String get selectTheThemeYouLike => 'پوسته دلخواه خود را انتخاب کنید';

  @override
  String get selectYourBead => 'دانه تسبیح خود را انتخاب کنید';

  @override
  String get shop => 'فروشگاه';

  @override
  String get shopCustomization => 'فروشگاه و شخصی‌سازی';

  @override
  String get sound => 'صدا';

  @override
  String get south => 'جنوب';

  @override
  String get southeast => 'جنوب شرقی';

  @override
  String get southwest => 'جنوب غربی';

  @override
  String get specialOccasionsAndMore => 'مناسبت‌های ویژه و بیشتر';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'امتیازدهی در فروشگاه پس از آماده شدن نسخه نهایی فعال می‌شود.';

  @override
  String get subhanallahiWaBihamdihi => 'سبحان الله وبحمده';

  @override
  String get subhanallahilAzim => 'سبحان الله العظیم';

  @override
  String get sunset => 'غروب';

  @override
  String get supportQuranProOnTheStore => 'از Quran Pro در فروشگاه حمایت کنید';

  @override
  String get surah => 'سوره';

  @override
  String get tasbih => 'تسبیح';

  @override
  String get tasbihSettings => 'تنظیمات تسبیح';

  @override
  String get tellUsWhatToImprove => 'بگویید چه چیزی را بهتر کنیم';

  @override
  String get termsOfUse => 'شرایط استفاده';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'از استفاده شما از Quran Pro سپاسگزاریم. امتیازدهی در فروشگاه پس از آماده شدن نسخه نهایی فعال می‌شود.';

  @override
  String get thereIsNoDeityExceptAllah => 'هیچ معبودی جز الله نیست';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'هیچ نیرو و توانی جز به یاری الله نیست';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'این کمک می‌کند یادآورها را شخصی کنیم و پیشرفت شما را دنبال کنیم.';

  @override
  String get tigerSEye => 'چشم ببر';

  @override
  String get today => 'امروز';

  @override
  String get total => 'کل';

  @override
  String get totalHasanat => 'کل حسنات';

  @override
  String get trackProgress => 'پیگیری پیشرفت';

  @override
  String get trackYourReadingAndAchievements =>
      'خواندن و دستاوردهای خود را دنبال کنید.';

  @override
  String get tryAgain => 'تلاش دوباره';

  @override
  String get undo => 'بازگردانی';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'باز کردن همه پوسته‌ها و شخصی‌سازی‌های برنامه';

  @override
  String get usageGuidelines => 'راهنمای استفاده';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'از Quran Pro با احترام برای عبادت شخصی، یادگیری و برنامه‌های روزانه اسلامی استفاده کنید.';

  @override
  String get viewAll => 'مشاهده همه';

  @override
  String get w => 'ب';

  @override
  String get welcome => 'خوش آمدید';

  @override
  String get west => 'غرب';

  @override
  String get yaHayyuYaQayyum => 'یا حی یا قیوم';

  @override
  String get youReAllSet => 'همه چیز آماده است!';

  @override
  String get yourProgress => 'پیشرفت شما';

  @override
  String get continueLabel => 'ادامه';

  @override
  String get amethyst => 'آمتیست';

  @override
  String get indonesian => 'اندونزیایی';

  @override
  String get turkish => 'ترکی';

  @override
  String get vietnamese => 'ویتنامی';

  @override
  String get turquoise => 'فیروزه';

  @override
  String get wood => 'چوب';

  @override
  String get left => 'مانده';

  @override
  String get stayInspiredOnYourHomeScreen => 'در صفحه اصلی خود الهام بگیرید.';

  @override
  String get settings => 'تنظیمات';

  @override
  String get rounds => 'دورها';

  @override
  String get prayerRemindersFullScreenAlarm => 'یادآوری نماز و هشدار تمام‌صفحه';

  @override
  String get holyMessage => 'یادآوری روزانه';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'همه تنظیمات برنامه در یک جا';

  @override
  String get aboutQuranProDescription =>
      'اوقات نماز، قبله، خواندن قرآن و تسبیح در یک همراه روزانه.';

  @override
  String get feedbackDescription =>
      'بازخورد خود را به support@quranpro.app بفرستید. پیشنهادهای شما به بهبود نماز، قرآن، قبله و تسبیح کمک می‌کند.';

  @override
  String get stopAudio => 'توقف صدا';

  @override
  String get previousAyah => 'آیه قبلی';

  @override
  String get nextAyah => 'آیه بعدی';

  @override
  String get reminderRing => 'صدا روشن';

  @override
  String get reminderVibrate => 'فقط لرزش';

  @override
  String get reminderSilent => 'خاموش';

  @override
  String get darkMode => 'حالت تاریک';

  @override
  String get unlimited => 'نامحدود';

  @override
  String get skip => 'رد کردن';

  @override
  String get productUnavailableFriendly =>
      'این مورد در حال حاضر در دسترس نیست. لطفاً بعداً دوباره تلاش کنید.';

  @override
  String get restorePurchases => 'بازیابی خریدها';

  @override
  String get calibratingCompass =>
      'در حال کالیبره… گوشی را به شکل عدد ۸ حرکت دهید';

  @override
  String get estimatedLocation => 'موقعیت تقریبی';

  @override
  String get exploreMore => 'کاوش';

  @override
  String get dailyToolkit => 'ابزارهای اسلامی روزانه';

  @override
  String get toolkitMore => 'بیشتر';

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
  String get namesOfAllah => '۹۹ نام الله';

  @override
  String get asmaUlHusna => 'اسماء الحسنی';

  @override
  String get searchNames => 'جستجوی نام‌ها یا معانی';

  @override
  String get noNamesFound => 'نامی یافت نشد';

  @override
  String get islamicCalendar => 'تقویم اسلامی';

  @override
  String get hijriCalendarSubtitle => 'تاریخ‌های هجری و مناسبت‌های اسلامی';

  @override
  String get upcomingIslamicEvents => 'رویدادهای پیش‌رو';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز دیگر',
      one: 'فردا',
      zero: 'امروز',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'آغاز سال نو هجری';

  @override
  String get eventAshura => 'روز عاشورا';

  @override
  String get eventMawlid => 'میلاد پیامبر';

  @override
  String get eventIsraMiraj => 'اسرا و معراج';

  @override
  String get eventMidShaban => 'نیمه شعبان';

  @override
  String get eventRamadanStart => 'آغاز رمضان';

  @override
  String get eventLaylatAlQadr => 'شب قدر';

  @override
  String get eventEidAlFitr => 'عید فطر';

  @override
  String get eventArafah => 'روز عرفه';

  @override
  String get eventEidAlAdha => 'عید قربان';

  @override
  String get hijriDateNote =>
      'تاریخ‌های هجری محاسبه‌شده‌اند (ام‌القری) و ممکن است یک روز با رؤیت هلال محلی شما تفاوت داشته باشند.';

  @override
  String get calendarHijri => 'هجری قمری';

  @override
  String get calendarGregorian => 'میلادی';

  @override
  String get holyMessageText1 =>
      'بهترینِ شما کسانی هستند که اخلاق و رفتارشان از همه نیکوتر باشد. (صحیح بخاری)';

  @override
  String get holyMessageText2 =>
      'الله به چهره‌ها و دارایی‌های شما نمی‌نگرد، بلکه به دل‌ها و کردار شما می‌نگرد. (مسلم)';

  @override
  String get holyMessageText3 =>
      'محبوب‌ترین کارها نزد الله پایدارترین آن‌هاست، هرچند اندک باشد. (بخاری)';

  @override
  String get holyMessageText4 =>
      'مهربانی نشانه ایمان است و هر که مهربان نباشد ایمان ندارد. (مسلم)';

  @override
  String get holyMessageText5 => 'سخن نیک بگو یا خاموش بمان. (بخاری)';

  @override
  String get aboutTagline => 'همراه روزانه شما برای نماز، قرآن و یاد الله.';

  @override
  String get aboutFeaturesTitle => 'امکانات برنامه';

  @override
  String get aboutFeaturePrayerTitle => 'اوقات نماز و اذان';

  @override
  String get aboutFeaturePrayerBody =>
      'اوقات دقیق برای موقعیت شما، با هشدارهای اذان تمام‌صفحه.';

  @override
  String get aboutFeatureQiblaTitle => 'جهت قبله';

  @override
  String get aboutFeatureQiblaBody =>
      'قطب‌نمایی که هر کجا باشید به سوی کعبه است.';

  @override
  String get aboutFeatureQuranTitle => 'خواندن قرآن';

  @override
  String get aboutFeatureQuranBody =>
      'هر ۱۱۴ سوره، با نشانک برای ادامه از جایی که ماندید.';

  @override
  String get aboutFeatureTasbihTitle => 'تسبیح دیجیتال';

  @override
  String get aboutFeatureTasbihBody => 'ذکر خود را با یک لمس بشمارید.';

  @override
  String get aboutFeatureNamesTitle => '۹۹ نام و تقویم اسلامی';

  @override
  String get aboutFeatureNamesBody =>
      'اسماء الحسنی، تاریخ‌های هجری و مناسبت‌های اسلامی.';

  @override
  String get aboutFeatureReminderTitle => 'یادآوری‌های روزانه و تداوم';

  @override
  String get aboutFeatureReminderBody =>
      'هر روز یک حدیث و تداومی که به پایداری شما کمک می‌کند.';

  @override
  String get prayerTracker => 'ردیاب نماز';

  @override
  String get prayerTrackerSubtitle => 'نمازها را پس از خواندن علامت بزنید';

  @override
  String prayedToday(int count) {
    return '$count/۵ نماز امروز خوانده شد';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'علامت‌گذاری $prayer به‌عنوان خوانده‌شده';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'وقت $prayer هنوز نرسیده است';
  }

  @override
  String get tapTimelineToMark => 'برای علامت‌گذاری روی وقت نماز بزنید';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer خوانده‌شده علامت خورد (+۱۰ حسنات)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تداوم $count روزه',
      one: 'تداوم ۱ روزه',
      zero: 'هنوز تداومی نیست',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'تکمیل';

  @override
  String get totalPrayersLogged => 'نمازهای ثبت‌شده';

  @override
  String get todayPrayers => 'امروز';

  @override
  String get fullDayStreakHint =>
      'تداوم، روزهایی را می‌شمارد که هر پنج نماز علامت خورده باشد.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'کاملاً بر عبادت خود تمرکز کنید، بدون تبلیغات مزاحم.';

  @override
  String get paywallChoosePlan => 'طرح خود را انتخاب کنید';

  @override
  String paywallContinue(String price) {
    return 'ادامه · $price';
  }

  @override
  String get paywallOneTimeNote => 'پرداخت یک‌باره. اشتراک نیست.';

  @override
  String get paywallBenefitNoAds => 'بدون تبلیغات در هیچ صفحه‌ای';

  @override
  String get paywallBenefitFocus => 'قرآن بخوانید و بدون وقفه نماز بگذارید';

  @override
  String get paywallBenefitLifetime =>
      'یک بار بپردازید، برای همیشه داشته باشید';

  @override
  String get paywallBenefitSupport =>
      'از به‌روزرسانی‌های آینده Quran Pro حمایت کنید';

  @override
  String get paywallLifetime => 'مادام‌العمر';

  @override
  String get periodModeTitle => 'حالت عادت ماهانه';

  @override
  String get periodModeOff =>
      'ردیابی را در روزهایی که نماز نمی‌خوانید متوقف کنید. تداوم شما حفظ می‌شود.';

  @override
  String periodModeOn(String date) {
    return 'روشن از $date. این روزها تداوم شما را نمی‌شکنند.';
  }

  @override
  String get periodExcusedDay => 'معذور';

  @override
  String get periodLongPressHint =>
      'برای علامت‌گذاری یک تاریخ به‌عنوان روز معذور، آن را نگه دارید.';

  @override
  String get fridayReminderTitle => 'جمعه مبارک';

  @override
  String get fridayReminderBody =>
      'امروز جمعه است: برای نماز جمعه آماده شوید و سوره الکهف را بخوانید.';

  @override
  String get fridayReminderSetting => 'یادآوری جمعه';

  @override
  String get fridayReminderSettingSubtitle =>
      'نماز جمعه و سوره الکهف، جمعه ساعت ۱۰:۰۰';

  @override
  String get azkarMorning => 'اذکار صبح';

  @override
  String get azkarEvening => 'اذکار عصر';

  @override
  String get azkarMorningReminderBody => 'روز خود را با ذکر صبحگاهی آغاز کنید.';

  @override
  String get azkarEveningReminderBody => 'وقت ذکر عصرگاهی است.';

  @override
  String get azkarReminderSetting => 'یادآوری اذکار';

  @override
  String get azkarReminderSettingSubtitle => 'صبح ۷:۰۰ و عصر ۱۷:۰۰';

  @override
  String get islamicRemindersChannel => 'یادآوری‌های اسلامی';

  @override
  String get addHomeWidget => 'افزودن ویجت به صفحه اصلی';

  @override
  String get addHomeWidgetSubtitle => 'نماز بعدی و شمارش معکوس در یک نگاه';

  @override
  String get addHomeWidgetUnsupported =>
      'لانچر شما نمی‌تواند از داخل برنامه ویجت اضافه کند. صفحه اصلی را نگه دارید، ویجت‌ها را باز کنید و Quran Pro را انتخاب کنید.';

  @override
  String get countdownNotification => 'شمارش معکوس در اعلان‌ها';

  @override
  String get countdownNotificationSubtitle =>
      'نماز بعدی و زمان باقی‌مانده را در نوار اعلان نگه دارید';

  @override
  String get azkarTitle => 'دعاها و اذکار';

  @override
  String get azkarSubtitle => 'ذکر روزانه از حصن المسلم';

  @override
  String azkarCount(int count) {
    return '$count ذکر';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× تکرار';
  }

  @override
  String get azkarTapToCount => 'برای شمارش روی کارت بزنید';

  @override
  String get azkarDone => 'انجام شد';

  @override
  String get azkarAllDone => 'همه انجام شد. الله از شما بپذیرد.';

  @override
  String get azkarReset => 'شروع دوباره';

  @override
  String azkarSource(String source) {
    return 'منبع: $source';
  }

  @override
  String get azkarCatMorning => 'صبح';

  @override
  String get azkarCatEvening => 'عصر';

  @override
  String get azkarCatAfterPrayer => 'بعد از نماز';

  @override
  String get azkarCatSleep => 'پیش از خواب';

  @override
  String get azkarCatWaking => 'هنگام بیدار شدن';

  @override
  String get azkarCatAdhan => 'اذان';

  @override
  String get azkarCatWudu => 'وضو';

  @override
  String get azkarCatMosque => 'مسجد';

  @override
  String get azkarCatHome => 'خروج از خانه و ورود به آن';

  @override
  String get azkarCatFood => 'خوردن';

  @override
  String get azkarCatTravel => 'سفر';

  @override
  String get azkarCatDistress => 'اضطراب و گرفتاری';

  @override
  String get azkarCatForgiveness => 'طلب آمرزش';

  @override
  String get azkarCatPraise => 'تسبیح و ستایش الله';

  @override
  String get widgetPromptTitle => 'اوقات نماز در صفحه اصلی شما';

  @override
  String get widgetPromptBody =>
      'نماز بعدی و شمارش معکوس زنده را بدون باز کردن برنامه ببینید.';

  @override
  String get widgetPromptAdd => 'افزودن ویجت';

  @override
  String get widgetPromptLater => 'شاید بعداً';

  @override
  String get khatmTitle => 'برنامه‌ریز ختم';

  @override
  String get khatmSubtitle => 'کل قرآن را طبق برنامه ختم کنید';

  @override
  String get khatmChoosePlan => 'ختم قرآن در';

  @override
  String khatmDays(int days) {
    return '$days روز';
  }

  @override
  String get khatmStart => 'شروع برنامه';

  @override
  String get khatmToday => 'تلاوت امروز';

  @override
  String khatmPages(int from, int to) {
    return 'صفحه‌های $from – $to';
  }

  @override
  String get khatmMarkDone => 'بخش امروز را خواندم';

  @override
  String get khatmTodayDone => 'بخش امروز انجام شد';

  @override
  String khatmProgress(int page) {
    return '$page / ۶۰۴ صفحه';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days روز مانده';
  }

  @override
  String get khatmCurrentPage => 'صفحه‌های خوانده‌شده';

  @override
  String get khatmFinished => 'قرآن را ختم کردید! الله از شما بپذیرد.';

  @override
  String get khatmStartAgain => 'شروع ختم جدید';

  @override
  String khatmCompleted(int count) {
    return 'ختم‌های کامل‌شده: $count';
  }

  @override
  String get khatmChangePlan => 'تغییر برنامه';

  @override
  String get qadaTitle => 'نمازهای قضا';

  @override
  String get qadaSubtitle => 'نمازهای ازدست‌رفته را برای قضا ثبت کنید';

  @override
  String qadaOwedTotal(int count) {
    return '$count نماز برای قضا';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count قضا شد';
  }

  @override
  String get qadaMakeUp => 'یکی قضا کردم';

  @override
  String get qadaEstimate => 'افزودن روزهای ازدست‌رفته';

  @override
  String get qadaEstimateHint => 'برای هر روز یک نماز از هر وقت اضافه می‌کند';

  @override
  String get qadaDaysField => 'روز';

  @override
  String get qadaAdd => 'افزودن';

  @override
  String khatmPerDay(int pages) {
    return 'حدود $pages صفحه در روز';
  }

  @override
  String get zakatTitle => 'ماشین‌حساب زکات';

  @override
  String get zakatSubtitle => '۲٫۵٪ از پس‌انداز بیش از نصاب';

  @override
  String get zakatAssets => 'دارایی‌های شما';

  @override
  String get zakatCash => 'پول نقد و موجودی بانکی';

  @override
  String get zakatGoldGrams => 'طلا (گرم)';

  @override
  String get zakatSilverGrams => 'نقره (گرم)';

  @override
  String get zakatInvestments => 'سرمایه‌گذاری‌ها و کالاهای تجاری';

  @override
  String get zakatReceivables => 'پولی که به شما بدهکارند';

  @override
  String get zakatDebts => 'بدهی‌های سررسیدشده';

  @override
  String get zakatPrices => 'قیمت‌های امروز (هر گرم)';

  @override
  String get zakatGoldPrice => 'قیمت طلا';

  @override
  String get zakatSilverPrice => 'قیمت نقره';

  @override
  String get zakatNisabBasis => 'نصاب بر اساس';

  @override
  String get zakatGoldNisab => 'طلا (۸۵ گرم)';

  @override
  String get zakatSilverNisab => 'نقره (۵۹۵ گرم)';

  @override
  String get zakatNetWealth => 'ثروت مشمول زکات';

  @override
  String get zakatNisab => 'نصاب';

  @override
  String get zakatDue => 'زکات واجب';

  @override
  String get zakatBelowNisab => 'کمتر از نصاب: زکاتی واجب نیست.';

  @override
  String get zakatNeedPrice =>
      'برای محاسبه نصاب، قیمت طلا یا نقره را وارد کنید.';

  @override
  String get zakatDisclaimer =>
      'زکات بر ثروتی واجب است که یک سال قمری کامل نگهداری شده باشد. برای موارد خاص از یک عالم بپرسید.';

  @override
  String get ramadanTitle => 'رمضان';

  @override
  String get ramadanSubtitle => 'سحری، افطار و روزه‌های شما';

  @override
  String ramadanDaysUntil(int days) {
    return '$days روز تا رمضان';
  }

  @override
  String ramadanDayOf(int day) {
    return 'روز $day رمضان';
  }

  @override
  String get ramadanSuhoorEnds => 'پایان سحری';

  @override
  String get ramadanIftar => 'افطار';

  @override
  String get ramadanUntilIftar => 'تا افطار';

  @override
  String get ramadanUntilSuhoor => 'تا پایان سحری';

  @override
  String get ramadanFastLog => 'روزه‌های من';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total روز روزه';
  }

  @override
  String get ramadanFastHint =>
      'برای علامت‌گذاری یک روز به‌عنوان روزه‌گرفته، روی آن بزنید.';

  @override
  String get ramadanSuhoorReminder => 'یادآوری سحری';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '۴۵ دقیقه پیش از اذان صبح، در ماه رمضان';

  @override
  String get ramadanSuhoorNotificationTitle => 'وقت سحری';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'اذان صبح ساعت $time است. پیش از آن بخورید و بنوشید.';
  }

  @override
  String get ramadanNeedLocation => 'برای سحری و افطار به اوقات نماز نیاز است.';

  @override
  String get ramadanDuaIftar => 'دعای افطار';

  @override
  String get azkarCatIftar => 'افطار کردن';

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
  String get verseOfTheDay => 'آیه روز';

  @override
  String get shortcutsNow => 'اکنون';

  @override
  String get shortcutKhatmToday => 'تلاوت قرآن امروز';

  @override
  String get shortcutStartKhatm => 'برنامه‌ریزی ختم';

  @override
  String get hifzTitle => 'حفظ';

  @override
  String get hifzSubtitle => 'آیه‌ها را تکرار کنید تا در ذهنتان بمانند';

  @override
  String hifzRange(int from, int to) {
    return 'آیه‌های $from – $to';
  }

  @override
  String get hifzRepeatEach => 'تکرار هر آیه';

  @override
  String get hifzRounds => 'تکرار کل محدوده';

  @override
  String get hifzEndless => 'تا زمانی که متوقف کنم';

  @override
  String get hifzHideText => 'پنهان کردن متن عربی';

  @override
  String get hifzHideTextHint => 'برای آزمودن خود روی یک آیه بزنید';

  @override
  String get hifzStart => 'شروع حفظ';

  @override
  String get hifzStop => 'توقف';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'آیه $ayah · $rep/$reps · دور $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'راهنمای وضو و نماز';

  @override
  String get guideSubtitle => 'گام به گام';

  @override
  String get guideWudu => 'وضو';

  @override
  String get guideSalah => 'نماز';

  @override
  String get guideNote =>
      'مطابق رویه رایج اهل سنت است. برخی جزئیات میان مذاهب متفاوت است؛ آنچه را آموخته‌اید دنبال کنید.';

  @override
  String guideStep(int n) {
    return 'گام $n';
  }

  @override
  String get wudu1T => 'نیت و بسم‌الله';

  @override
  String get wudu1B => 'در دل نیت وضو کنید و سپس بگویید بسم‌الله.';

  @override
  String get wudu2T => 'شستن دست‌ها';

  @override
  String get wudu2B => 'هر دو دست را تا مچ سه بار بشویید، میان انگشتان را هم.';

  @override
  String get wudu3T => 'مضمضه';

  @override
  String get wudu3B => 'آب را در دهان بگردانید و بیرون بریزید، سه بار.';

  @override
  String get wudu4T => 'استنشاق';

  @override
  String get wudu4B =>
      'با دست راست آب را به بینی بکشید و با دست چپ بیرون بدهید، سه بار.';

  @override
  String get wudu5T => 'شستن صورت';

  @override
  String get wudu5B =>
      'تمام صورت را از رستنگاه مو تا چانه و از گوش تا گوش سه بار بشویید.';

  @override
  String get wudu6T => 'شستن بازوها';

  @override
  String get wudu6B =>
      'دست راست را از نوک انگشتان تا آرنج (با آرنج) سه بار بشویید، سپس دست چپ را.';

  @override
  String get wudu7T => 'مسح سر';

  @override
  String get wudu7B =>
      'با دست‌های تر، سر را از جلو به عقب و دوباره به جلو یک بار مسح کنید.';

  @override
  String get wudu8T => 'مسح گوش‌ها';

  @override
  String get wudu8B =>
      'داخل گوش‌ها را با انگشت‌های اشاره و پشت آن‌ها را با شست‌ها یک بار مسح کنید.';

  @override
  String get wudu9T => 'شستن پاها';

  @override
  String get wudu9B =>
      'پای راست را تا مچ (با مچ) سه بار بشویید، میان انگشتان پا را هم، سپس پای چپ را.';

  @override
  String get wudu10T => 'دعای بعد از وضو';

  @override
  String get wudu10B => 'شهادت بدهید و از الله بخواهید شما را پاک گرداند.';

  @override
  String get salah1T => 'رو به قبله ایستادن';

  @override
  String get salah1B => 'با وضو رو به قبله بایستید و در دل نیت نماز کنید.';

  @override
  String get salah2T => 'تکبیرة الاحرام';

  @override
  String get salah2B => 'دست‌ها را بالا ببرید و برای آغاز بگویید الله اکبر.';

  @override
  String get salah3T => 'قیام و قرائت';

  @override
  String get salah3B =>
      'دست راست را بر چپ بگذارید. سوره الفاتحه و سپس سوره‌ای دیگر یا چند آیه بخوانید.';

  @override
  String get salah4T => 'رکوع';

  @override
  String get salah4B =>
      'بگویید الله اکبر و با پشت صاف و دست‌ها بر زانوها به رکوع بروید.';

  @override
  String get salah5T => 'برخاستن از رکوع';

  @override
  String get salah5B =>
      'هنگام برخاستن عبارت اول را بگویید و پس از ایستادن کامل عبارت دوم را.';

  @override
  String get salah6T => 'سجود';

  @override
  String get salah6B =>
      'بگویید الله اکبر و بر پیشانی و بینی، هر دو کف دست، هر دو زانو و انگشتان پا سجده کنید.';

  @override
  String get salah7T => 'نشستن میان دو سجده';

  @override
  String get salah7B =>
      'بگویید الله اکبر، کوتاه بنشینید و سجده دوم را به همان شکل انجام دهید. با این، یک رکعت کامل می‌شود.';

  @override
  String get salah8T => 'تشهد';

  @override
  String get salah8B => 'پس از هر دو رکعت بنشینید و تشهد بخوانید.';

  @override
  String get salah9T => 'صلوات بر پیامبر';

  @override
  String get salah9B => 'در نشستن آخر، پس از تشهد، بر پیامبر ﷺ صلوات بفرستید.';

  @override
  String get salah10T => 'سلام پایانی';

  @override
  String get salah10B =>
      'صورت را به راست و سپس به چپ بگردانید و هر بار بگویید السلام علیکم و رحمة الله.';

  @override
  String get salahRakahs =>
      'رکعت‌های واجب: فجر ۲ · ظهر ۴ · عصر ۴ · مغرب ۳ · عشاء ۴';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ادا شد';
  }

  @override
  String get prayerDoneAccept => 'خداوند نمازتان را قبول کند';

  @override
  String prayerDoneToday(int count) {
    return 'امروز: $count از ۵ نماز';
  }

  @override
  String get prayerDoneAllFive => 'هر پنج نماز امروز ادا شد!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count حسنات';
  }

  @override
  String get prayerDoneContinue => 'ادامه';

  @override
  String get prayerDoneDouble => 'x2 · تماشای تبلیغ';

  @override
  String get prayerDoneDoubled => 'دو برابر شد!';

  @override
  String get alarmStop => 'توقف';

  @override
  String get alarmSwipeHint => 'برای توقف به بالا یا پایین بکشید';

  @override
  String get alarmOpenApp => 'باز کردن برنامه';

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
  String get splashAdsNotice => 'این عملیات ممکن است شامل تبلیغات باشد';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'بعد از $fajr و بعد از $asr';
  }

  @override
  String get azkarDoneToday => 'امروز انجام شد';

  @override
  String get skinsTitle => 'پوسته‌ها';

  @override
  String get skinsSettingsSubtitle => 'پوسته‌های برنامه و دانه‌های تسبیح';

  @override
  String get skinsTabApp => 'پوستهٔ برنامه';

  @override
  String get skinsTabBeads => 'دانه‌های تسبیح';

  @override
  String get skinEmerald => 'زمرد';

  @override
  String get skinEmeraldDesc => 'زمردی عمیق با طلایی ملایم';

  @override
  String get skinDesert => 'غروب کویر';

  @override
  String get skinDesertDesc => 'شن گرم، نور کهربایی، تپه‌های ماسه‌ای';

  @override
  String get skinMedina => 'شب مدینه';

  @override
  String get skinMedinaDesc => 'نیلی نیمه‌شب، هلال و ستارگان';

  @override
  String get skinAndalus => 'یاقوت اندلس';

  @override
  String get skinAndalusDesc => 'ارغوانی و طلای صورتی زیر طاق‌های نعل‌اسبی';

  @override
  String get skinIsfahan => 'کاشی‌های اصفهان';

  @override
  String get skinIsfahanDesc => 'کاشی‌کاری فیروزه‌ای با ستاره‌های هشت‌پر';

  @override
  String get skinAmethyst => 'آمتیست';

  @override
  String get skinAmethystDesc => 'شب بنفش با دایره‌های درهم‌تنیده';

  @override
  String get skinOnyxGold => 'عقیق سیاه و طلا';

  @override
  String get skinOnyxGoldDesc => 'سیاه مطلق، شبکه و قاب از طلای ناب';

  @override
  String get skinRamadan => 'شب رمضان';

  @override
  String get skinRamadanDesc => 'آبی سلطنتی، فانوس‌های طلایی، گنبدها و هلال';

  @override
  String get beadWood => 'عود';

  @override
  String get beadJade => 'یشم سبز';

  @override
  String get beadOnyx => 'عقیق سیاه';

  @override
  String get beadLapis => 'لاجورد';

  @override
  String get beadCarnelian => 'عقیق سرخ';

  @override
  String get beadPearl => 'مروارید';

  @override
  String get beadAmethyst => 'آمتیست';

  @override
  String get beadTurquoise => 'فیروزه';

  @override
  String get beadTigersEye => 'چشم ببر';

  @override
  String get beadGolden => 'فیلیگران طلایی';

  @override
  String get skinInUse => 'در حال استفاده';

  @override
  String get skinApply => 'اعمال';

  @override
  String get skinFree => 'رایگان';

  @override
  String get skinLocked => 'قفل';

  @override
  String skinUnlockHasanat(String count) {
    return 'به $count حسنات برسید';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'به $count ذکر برسید';
  }

  @override
  String get skinWatchAd => 'تماشای تبلیغ: ۳ روز امتحان کنید';

  @override
  String get skinPremiumOnly => 'فقط پریمیوم';

  @override
  String get skinGetPremium => 'برای همیشه با Premium باز کنید';

  @override
  String get skinAdNotReady =>
      'تبلیغ هنوز آماده نیست. لطفاً کمی بعد دوباره امتحان کنید.';

  @override
  String skinUnlockedToast(String name) {
    return '$name باز شد!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'حسنات شما: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'ذکر شما: $count';
  }

  @override
  String get skinChooseBeads => 'انتخاب دانه‌ها';

  @override
  String skinTrialLeft(String time) {
    return 'آزمایشی · $time مانده';
  }

  @override
  String skinTrialToast(String name) {
    return '$name برای ۳ روز باز شد';
  }

  @override
  String get skinRamadanFreeHint => 'هر رمضان رایگان';

  @override
  String get skinsTabFrames => 'قاب‌ها';

  @override
  String get frameHint => 'قاب دور عنوان سوره. همه رایگان.';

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
  String get frameNone => 'بدون قاب';

  @override
  String get frameCartouche => 'کارتوش';

  @override
  String get frameClassic => 'طلایی کلاسیک';

  @override
  String get frameMihrab => 'طاق محراب';

  @override
  String get frameOttoman => 'عثمانی';

  @override
  String get frameStar => 'انتهای ستاره‌ای';

  @override
  String get frameVine => 'پیچک';

  @override
  String get frameBeads => 'حاشیهٔ مروارید';

  @override
  String get frameRoyal => 'تاج سلطنتی';

  @override
  String get notificationPermissionNeeded =>
      'برای دریافت این یادآوری، اعلان‌ها را در تنظیمات مجاز کنید.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'تم‌ها و دانه‌های جدید: همه را ۷ روز رایگان امتحان کنید. $time مانده';
  }

  @override
  String get newBadge => 'جدید';

  @override
  String get iapSuccessTitle => 'خرید انجام شد';

  @override
  String iapSuccessBody(String product) {
    return '$product اکنون برای شماست. از حمایت شما از برنامه سپاسگزاریم!';
  }

  @override
  String get iapRestoredTitle => 'خرید بازیابی شد';

  @override
  String iapRestoredBody(String product) {
    return '$product دوباره روی این دستگاه فعال است.';
  }

  @override
  String get iapFailedTitle => 'خرید انجام نشد';

  @override
  String get iapFailedBody =>
      'مبلغی از شما کسر نشده است. اتصال و روش پرداخت خود را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get iapUnlockSkins => 'همه پوسته‌ها و دانه‌های تسبیح باز شدند';

  @override
  String get iapChooseTheme => 'یک پوسته انتخاب کنید';

  @override
  String get hifzGuide =>
      'برای حفظ کردن اینجا بزنید: آیات را تکرار کنید و متن را پنهان کنید تا خود را بسنجید';

  @override
  String get gotIt => 'متوجه شدم';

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
  String get alarmVibrateOnly => 'فقط لرزش برای این نماز';

  @override
  String get prayerAlertQuestion => 'اوقات نماز چگونه به شما اطلاع دهد؟';

  @override
  String get prayerAlertAdhan => 'اذان';

  @override
  String get prayerAlertChangeLater =>
      'می‌توانید این را برای هر نماز در صفحه اصلی تغییر دهید.';

  @override
  String get inviteFriends => 'دعوت از دوستان';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'هر روز که دعوت کنید $points امتیاز بگیرید';
  }

  @override
  String get inviteSheetTitle => 'دوستان را دعوت کنید، امتیاز بگیرید';

  @override
  String get inviteRewardYou => 'شما، روزی یک بار';

  @override
  String get inviteRewardFriend => 'دوست شما، هنگام نصب';

  @override
  String get inviteDoneToday => 'امروز دریافت شد، فردا برگردید';

  @override
  String get inviteSheetBody =>
      'Quran Pro را به اشتراک بگذارید تا دوستانتان هیچ نمازی را از دست ندهند. امتیازها پوسته‌ها و دانه‌های تسبیح را باز می‌کنند.';

  @override
  String get inviteShareButton => 'اشتراک‌گذاری لینک دعوت';

  @override
  String inviteShareMessage(int points, String link) {
    return 'السلام علیکم! من از Quran Pro برای اوقات نماز با اذان، قبله و قرآن استفاده می‌کنم. با لینک من نصبش کن و $points امتیاز رایگان بگیر: $link';
  }

  @override
  String get inviteWelcomeTitle => 'هدیه خوش‌آمدگویی از دوستتان';

  @override
  String get pointsTaskInvite => 'دعوت از یک دوست';

  @override
  String get appNewsSetting => 'اخبار برنامه';

  @override
  String get appNewsSettingSubtitle =>
      'به‌روزرسانی‌های برنامه و یادآوری‌های گاه‌به‌گاه';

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
