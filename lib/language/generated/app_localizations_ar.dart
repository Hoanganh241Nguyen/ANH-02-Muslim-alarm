// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get week => 'الأسبوع';

  @override
  String get month => 'الشهر';

  @override
  String get lifetime => 'مدى الحياة';

  @override
  String get appTitle => 'Quran Pro: القرآن المجيد';

  @override
  String get prayerAlarmDefaultQuote => 'توقف قليلًا عن عملك وخصص وقتًا لله.';

  @override
  String get prayerAlarmDefaultName => 'الصلاة';

  @override
  String productUnavailable(Object id) {
    return 'المنتج $id غير متاح للشراء.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'تم شراء $productId بنجاح!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'تمت استعادة شراء $productId!';
  }

  @override
  String daysCount(Object count) {
    return '$count يوم';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'القادم: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'المسافة إلى مكة: $distance كم';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'ذكّرني بعد $minutes دقيقة';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'حان وقت صلاة $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'الجولة: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'تم اختيار $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'الجزء $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'الصفحة $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'الحزب $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: الآية $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count آية';
  }

  @override
  String ayahNo(Object ayah) {
    return 'رقم الآية: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current من $total آية';
  }

  @override
  String get selectSurah => 'اختر السورة';

  @override
  String get meccan => 'مكية';

  @override
  String get medinan => 'مدنية';

  @override
  String levelNumber(Object level) {
    return 'المستوى $level';
  }

  @override
  String get surahAlBaqarah2238 => '(سورة البقرة 2:238)';

  @override
  String get text1juz => '1 جزء';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 صفحات';

  @override
  String get text100dhikr => '100 ذكر';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 صفحة';

  @override
  String get text28cclearsky => '28°C - سماء صافية';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 صفحات';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'حول';

  @override
  String get aboutQuranPro => 'حول Quran Pro';

  @override
  String get activity => 'النشاط';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'يتم تحميل الإعلان. حاول مرة أخرى قريبًا.';

  @override
  String get addCustomDhikr => 'إضافة ذكر مخصص';

  @override
  String get addCustomDhikr2 => 'إضافة ذكر مخصص';

  @override
  String get addDhikr => 'إضافة ذكر';

  @override
  String get adjustPosition => 'اضبط الموضع';

  @override
  String get afternoon => 'بعد الظهر';

  @override
  String get alMasjidAlHaram => 'المسجد الحرام';

  @override
  String get alhamdulillahiRabbilAlamin => 'الحمد لله رب العالمين';

  @override
  String get alignedToQibla => 'متجه نحو القبلة';

  @override
  String get allPraiseIsDueToAllah => 'الحمد كله لله';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'كل الميزات المميزة بسعر مخفض';

  @override
  String get allInOneQuranApp => 'تطبيق قرآن شامل';

  @override
  String get allahIsSufficientForMeThereIsNo => 'حسبي الله، لا إله إلا هو';

  @override
  String get allahIsTheGreatest => 'الله أكبر من كل شيء';

  @override
  String get allahuAkbar => 'الله أكبر';

  @override
  String get allahummaSalliAlaMuhammad => 'اللهم صل على محمد';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'اسمح بالموقع أو اضغط إعادة المحاولة لاستخدام الجدول الاحتياطي.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'اسمح بالإشعارات لاستقبال أوقات الصلاة والتذكيرات اليومية.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'اسمح للتطبيق بالعمل في الخلفية';

  @override
  String get app => 'التطبيق';

  @override
  String get arabic => 'العربية';

  @override
  String get asr => 'العصر';

  @override
  String get auzuBillahiMinAshShaytanirRajim => 'أعوذ بالله من الشيطان الرجيم';

  @override
  String get avg => 'المتوسط';

  @override
  String get ayah => 'آية';

  @override
  String get batteryOptimization => 'تحسين البطارية';

  @override
  String get beautifulWidgets => 'ودجات جميلة';

  @override
  String get bestValue => 'أفضل قيمة';

  @override
  String get blackOnyx => 'أونيكس أسود';

  @override
  String get bookmarks => 'الإشارات المرجعية';

  @override
  String get brightIvoryInterface => 'واجهة عاجية مشرقة';

  @override
  String get calculatingDistance => 'جارٍ حساب المسافة...';

  @override
  String get calibrateYourDirection => 'معايرة الاتجاه';

  @override
  String get cancel => 'إلغاء';

  @override
  String get change => 'تغيير';

  @override
  String get changeTasbihMode => 'تغيير وضع التسبيح؟';

  @override
  String get chooseDhikr => 'اختر الذكر';

  @override
  String get chooseDisplayLanguage => 'اختر لغة العرض';

  @override
  String get chooseTheme => 'اختر المظهر';

  @override
  String get chooseYourPreferredLanguage => 'اختر لغتك المفضلة';

  @override
  String get clickOrSwipeToCount => 'اضغط أو اسحب للعد';

  @override
  String get close => 'إغلاق';

  @override
  String get closeCustomGoal => 'إغلاق الهدف المخصص';

  @override
  String get completeAtLeast33Dhikr => 'أكمل 33 ذكرًا على الأقل';

  @override
  String get connectYourHeartWithTheHolyQuran => 'صل قلبك بالقرآن الكريم.';

  @override
  String get continueReading => 'متابعة القراءة';

  @override
  String get countsPerRound => 'العدد في كل جولة';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'نسِّق مجموعتك بأحجار روحانية مصنوعة بإتقان.';

  @override
  String get current => 'الحالي';

  @override
  String get current2 => 'الحالي';

  @override
  String get currentLocationToMecca => 'الموقع الحالي إلى مكة';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'سيتم إعادة ضبط التقدم الحالي للوضع الجديد.';

  @override
  String get currentStreak => 'السلسلة الحالية';

  @override
  String get custom => 'مخصص';

  @override
  String get customDhikr => 'ذكر مخصص';

  @override
  String get customGoal => 'هدف مخصص';

  @override
  String get customPrayerSounds => 'أصوات أذان مخصصة';

  @override
  String get dailyGoal => 'الهدف اليومي';

  @override
  String get dailyQuests => 'مهام يومية';

  @override
  String get dailyQuranReminder => 'تذكير يومي بالقرآن';

  @override
  String get dailyReminders => 'تذكيرات يومية';

  @override
  String get dailyTasbih => 'تسبيح يومي';

  @override
  String get dark => 'داكن';

  @override
  String get dawn => 'الفجر';

  @override
  String get debug => 'تصحيح الأخطاء';

  @override
  String get dhikr => 'ذكر';

  @override
  String get dhikrActivity => 'نشاط الذكر';

  @override
  String get dhuAlHijjah => 'ذو الحجة';

  @override
  String get dhuAlQadah => 'ذو القعدة';

  @override
  String get dhuhr => 'الظهر';

  @override
  String get direction => 'الاتجاه';

  @override
  String get disableBatteryOptimization => 'إيقاف تحسين البطارية';

  @override
  String get disableOptimization => 'إيقاف التحسين';

  @override
  String get distance => 'المسافة';

  @override
  String get e => 'ق';

  @override
  String get eGHasbunallah => 'مثال: حسبنا الله';

  @override
  String get east => 'الشرق';

  @override
  String get enableAutoStart => 'تفعيل التشغيل التلقائي';

  @override
  String get enableNotifications => 'تفعيل الإشعارات';

  @override
  String get notificationsEnabled => 'تم تفعيل الإشعارات';

  @override
  String get enableReminders => 'تفعيل التذكيرات';

  @override
  String get english => 'الإنجليزية';

  @override
  String get enterYourName => 'أدخل اسمك';

  @override
  String get equipped => 'مستخدم';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'كل ما تحتاجه لتجربة قرآن أفضل.';

  @override
  String get fajr => 'الفجر';

  @override
  String get feedback => 'ملاحظات';

  @override
  String get first => 'الأول';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'للحصول على أدق النتائج، ضع هاتفك بشكل مسطح وبعيدًا عن الأجسام المغناطيسية.';

  @override
  String get free => 'مجاني';

  @override
  String get fullBundle => 'الحزمة الكاملة';

  @override
  String get getAnAdFreeExperienceForever =>
      'احصل على تجربة بلا إعلانات إلى الأبد';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'احصل على تذكيرات للقراءة والاستمرار.';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get gloryAndPraiseBeToAllah => 'تنزيه لله وحمد له';

  @override
  String get gloryBeToAllah => 'تنزيه لله عن كل نقص';

  @override
  String get gloryBeToAllahTheMagnificent => 'تنزيه لله العظيم عن كل نقص';

  @override
  String get goToHome => 'الذهاب إلى الرئيسية';

  @override
  String get goldenEngraved => 'منقوش ذهبي';

  @override
  String get greenJade => 'يشم أخضر';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'هانوي، فيتنام';

  @override
  String get haptic => 'اهتزاز';

  @override
  String get hasanatHub => 'مركز الحسنات';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'حسبي الله لا إله إلا هو';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'الرئيسية';

  @override
  String get howYourDataIsHandled => 'كيف تتم معالجة بياناتك';

  @override
  String get iSeekForgivenessFromAllah => 'أطلب المغفرة من الله';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'أحتمي بالله من الشيطان الرجيم';

  @override
  String get immediateAlerts => 'تنبيهات فورية';

  @override
  String get inTheNameOfAllah => 'باسم الله';

  @override
  String get indeedWeBelongToAllahAndToHim => 'إنا لله وإليه مرجعنا';

  @override
  String get innaLillahiWaInnaIlayhiRajiun => 'إنا لله وإنا إليه راجعون';

  @override
  String get isha => 'العشاء';

  @override
  String get jumadaAlAwwal => 'جمادى الأولى';

  @override
  String get jumadaAlThani => 'جمادى الآخرة';

  @override
  String get juz => 'الجزء';

  @override
  String get juz2 => 'جزء';

  @override
  String get keepAdhanAlarmsReliable => 'حافظ على موثوقية منبهات الأذان';

  @override
  String get keepItUpYouReDoingGreat => 'واصل! أداؤك رائع.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'حافظ على وصول تنبيهات الأذان حتى عند إغلاق التطبيق.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'لا حول ولا قوة إلا بالله';

  @override
  String get laIlahaIllallah => 'لا إله إلا الله';

  @override
  String get language => 'اللغة';

  @override
  String get lapisLazuli => 'لازورد';

  @override
  String get last7Days => 'آخر 7 أيام';

  @override
  String get later => 'لاحقًا';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'لنبدأ رحلتك الجميلة مع القرآن.';

  @override
  String get letSPersonalizeYourExperience => 'لنخصص\nتجربتك';

  @override
  String get light => 'فاتح';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get listenToOrReadAnyAyahToday => 'استمع إلى أي آية أو اقرأها اليوم';

  @override
  String get locating => 'جارٍ تحديد الموقع...';

  @override
  String get location => 'الموقع';

  @override
  String get locationPermissionsAreDenied => 'تم رفض أذونات الموقع';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'تم رفض أذونات الموقع نهائيًا.';

  @override
  String get locationServicesAreDisabled => 'خدمات الموقع معطلة.';

  @override
  String get longestStreak => 'أطول سلسلة';

  @override
  String get maghrib => 'المغرب';

  @override
  String get maybeLater => 'ربما لاحقًا';

  @override
  String get meccaSaudiArabia => 'مكة المكرمة، السعودية';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'رب اغفر وارحم';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'رب إني محتاج إلى ما تنزله عليَّ من خير';

  @override
  String get myLordIncreaseMeInKnowledge => 'رب زدني علمًا';

  @override
  String get myLordMakeItEasyAndDoNot => 'رب يسر ولا تعسر';

  @override
  String get n => 'ش';

  @override
  String get nameOptional => 'الاسم (اختياري)';

  @override
  String get next => 'التالي';

  @override
  String get nextDhikr => 'الذكر التالي';

  @override
  String get nextPrayer => 'الصلاة القادمة';

  @override
  String get night => 'الليل';

  @override
  String get nightEmeraldInterface => 'واجهة زمردية ليلية';

  @override
  String get noBookmarksYet => 'لا توجد إشارات بعد';

  @override
  String get noon => 'الظهيرة';

  @override
  String get north => 'شمال';

  @override
  String get northeast => 'شمال شرق';

  @override
  String get northwest => 'شمال غرب';

  @override
  String get notificationsAlarm => 'الإشعارات والمنبه';

  @override
  String get notificationsForPrayerTimes => 'إشعارات مواقيت الصلاة';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'اللهم صل على محمد';

  @override
  String get oEverLivingOSustainer => 'يا حي يا قيوم';

  @override
  String get openAutoStart => 'فتح التشغيل التلقائي';

  @override
  String get optimizeAdhanPerformance => 'تحسين أداء الأذان';

  @override
  String get ourLordGrantUsGoodInThisWorld => 'ربنا آتنا في الدنيا حسنة';

  @override
  String get page => 'الصفحة';

  @override
  String get pearl => 'لؤلؤ';

  @override
  String get personalizeYourAdhanNotifications => 'خصص إشعارات الأذان';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'الحمد لله رب العالمين';

  @override
  String get prayerAlarms => 'منبهات الصلاة';

  @override
  String get prayerSchedule => 'جدول الصلاة';

  @override
  String get prayerTimeNotifications => 'إشعارات أوقات الصلاة';

  @override
  String get prayerTimesAreLoading => 'جارٍ تحميل أوقات الصلاة';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'مواقيت الصلاة والقبلة وقراءة القرآن والتسبيح في رفيق يومي واحد.';

  @override
  String get prayerQuranQibla => 'الصلاة • القرآن • القبلة';

  @override
  String get premiumThemes => 'سمات مميزة';

  @override
  String get preparingYourSpiritualJourney => 'نجهز رحلتك الروحانية...';

  @override
  String get previousDhikr => 'الذكر السابق';

  @override
  String get privacyChoices => 'خيارات الخصوصية';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get qibla => 'القبلة';

  @override
  String get qiblaFinder => 'محدد القبلة';

  @override
  String get qiblaMap => 'خريطة القبلة';

  @override
  String get quran => 'القرآن';

  @override
  String get quranPlayback => 'تشغيل القرآن';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'يجمع Quran Pro مواقيت الصلاة والقبلة وقراءة القرآن والتسبيح في رفيق يومي بسيط.';

  @override
  String get quranProPreferences => 'تفضيلات Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'يحفظ Quran Pro تفضيلات التهيئة والتقدم محليًا على هذا الجهاز. قد تُستخدم التحليلات لتحسين الاستقرار والجودة.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'يحفظ Quran Pro تقدمك في التسبيح محليًا على هذا الجهاز. قد تُستخدم التحليلات لتحسين استقرار التطبيق وجودة المنتج.';

  @override
  String get quranRecitation => 'تلاوة القرآن';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'ربنا آتنا في الدنيا حسنة';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'رب إني لما أنزلت إليَّ من خير فقير';

  @override
  String get rabbiYassirWaLaTuassir => 'رب يسر ولا تعسر';

  @override
  String get rabbiZidniIlma => 'رب زدني علمًا';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'رب اغفر وارحم وأنت خير الراحمين';

  @override
  String get rabiAlAwwal => 'ربيع الأول';

  @override
  String get rabiAlThani => 'ربيع الآخر';

  @override
  String get rateApp => 'قيّم التطبيق';

  @override
  String get rateQuranPro => 'قيِّم Quran Pro';

  @override
  String get readListen => 'اقرأ واستمع';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'اقرأ القرآن مع تلاوات عذبة.';

  @override
  String get recent => 'الأخيرة';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'موصى به لأجهزة Xiaomi وOppo وVivo وHuawei';

  @override
  String get redCarnelian => 'عقيق أحمر';

  @override
  String get remindMeAt => 'ذكرني في';

  @override
  String get removeAds => 'إزالة الإعلانات';

  @override
  String get requestingLocationPermission => 'جارٍ طلب إذن الموقع...';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get returnToCompass => 'العودة إلى البوصلة';

  @override
  String get s => 'ج';

  @override
  String get save => 'حفظ';

  @override
  String get saveGoal => 'حفظ الهدف';

  @override
  String get searchSurahNumberArabic => 'ابحث عن سورة أو رقم أو نص عربي...';

  @override
  String get searchSurah => 'ابحث عن سورة...';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get selectTheThemeYouLike => 'اختر المظهر الذي يعجبك';

  @override
  String get selectYourBead => 'اختر خرزتك';

  @override
  String get shop => 'المتجر';

  @override
  String get shopCustomization => 'المتجر والتخصيص';

  @override
  String get sound => 'الصوت';

  @override
  String get south => 'جنوب';

  @override
  String get southeast => 'جنوب شرق';

  @override
  String get southwest => 'جنوب غرب';

  @override
  String get specialOccasionsAndMore => 'مناسبات خاصة والمزيد';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'سيتم تفعيل تقييم المتجر عند جاهزية النسخة الإنتاجية.';

  @override
  String get subhanallahiWaBihamdihi => 'سبحان الله وبحمده';

  @override
  String get subhanallahilAzim => 'سبحان الله العظيم';

  @override
  String get sunset => 'الغروب';

  @override
  String get supportQuranProOnTheStore => 'ادعم Quran Pro في المتجر';

  @override
  String get surah => 'سورة';

  @override
  String get tasbih => 'تسبيح';

  @override
  String get tasbihSettings => 'إعدادات التسبيح';

  @override
  String get tellUsWhatToImprove => 'أخبرنا بما يجب تحسينه';

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'شكرًا لاستخدامك Quran Pro. سيتم تفعيل تقييم المتجر عند جاهزية صفحة التطبيق في المتجر.';

  @override
  String get thereIsNoDeityExceptAllah => 'لا إله إلا الله';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'لا حول ولا قوة إلا بالله';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'يساعدنا ذلك على تخصيص التذكيرات وتتبع تقدمك.';

  @override
  String get tigerSEye => 'عين النمر';

  @override
  String get today => 'اليوم';

  @override
  String get total => 'الإجمالي';

  @override
  String get totalHasanat => 'إجمالي الحسنات';

  @override
  String get trackProgress => 'تتبع التقدم';

  @override
  String get trackYourReadingAndAchievements => 'تابع قراءتك وإنجازاتك.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get undo => 'تراجع';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'افتح جميع مظاهر التطبيق وتخصيصاته';

  @override
  String get usageGuidelines => 'إرشادات الاستخدام';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'استخدم Quran Pro باحترام للعبادة الشخصية والتعلم والأعمال الإسلامية اليومية.';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get w => 'غ';

  @override
  String get welcome => 'مرحبًا';

  @override
  String get west => 'غرب';

  @override
  String get yaHayyuYaQayyum => 'يا حي يا قيوم';

  @override
  String get youReAllSet => 'أنت جاهز!';

  @override
  String get yourProgress => 'تقدمك';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get amethyst => 'جمشت';

  @override
  String get indonesian => 'الإندونيسية';

  @override
  String get turkish => 'التركية';

  @override
  String get vietnamese => 'الفيتنامية';

  @override
  String get turquoise => 'فيروز';

  @override
  String get wood => 'خشب';

  @override
  String get left => 'متبقي';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'ابقَ مُلهَماً على شاشتك الرئيسية.';

  @override
  String get settings => 'الإعدادات';

  @override
  String get rounds => 'الجولات';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'تنبيهات الصلاة والمنبّه بملء الشاشة';

  @override
  String get holyMessage => 'التذكير اليومي';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'جميع إعدادات التطبيق في مكان واحد';

  @override
  String get aboutQuranProDescription =>
      'مواقيت الصلاة والقبلة وقراءة القرآن والتسبيح في رفيق يومي واحد.';

  @override
  String get feedbackDescription =>
      'أرسل ملاحظاتك إلى support@quranpro.app. اقتراحاتك تساعد في تحسين الصلاة والقرآن والقبلة والتسبيح.';

  @override
  String get stopAudio => 'إيقاف الصوت';

  @override
  String get previousAyah => 'الآية السابقة';

  @override
  String get nextAyah => 'الآية التالية';

  @override
  String get reminderRing => 'الصوت مفعّل';

  @override
  String get reminderVibrate => 'اهتزاز فقط';

  @override
  String get reminderSilent => 'متوقف';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get unlimited => 'غير محدود';

  @override
  String get skip => 'تخطي';

  @override
  String get productUnavailableFriendly =>
      'هذا العنصر غير متاح حالياً. يرجى المحاولة لاحقاً.';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get calibratingCompass => 'جارٍ المعايرة… حرّك هاتفك على شكل الرقم 8';

  @override
  String get estimatedLocation => 'موقع تقديري';

  @override
  String get exploreMore => 'استكشف';

  @override
  String get dailyToolkit => 'أدواتك الإسلامية اليومية';

  @override
  String get toolkitMore => 'المزيد';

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
  String get namesOfAllah => 'أسماء الله الـ99';

  @override
  String get asmaUlHusna => 'أسماء الله الحسنى';

  @override
  String get searchNames => 'ابحث عن الأسماء أو المعاني';

  @override
  String get noNamesFound => 'لم يتم العثور على أسماء';

  @override
  String get islamicCalendar => 'التقويم الإسلامي';

  @override
  String get hijriCalendarSubtitle => 'التواريخ الهجرية والمناسبات الإسلامية';

  @override
  String get upcomingIslamicEvents => 'المناسبات القادمة';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count أيام',
      two: 'بعد يومين',
      one: 'غداً',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'رأس السنة الهجرية';

  @override
  String get eventAshura => 'يوم عاشوراء';

  @override
  String get eventMawlid => 'المولد النبوي';

  @override
  String get eventIsraMiraj => 'الإسراء والمعراج';

  @override
  String get eventMidShaban => 'ليلة النصف من شعبان';

  @override
  String get eventRamadanStart => 'بداية رمضان';

  @override
  String get eventLaylatAlQadr => 'ليلة القدر';

  @override
  String get eventEidAlFitr => 'عيد الفطر';

  @override
  String get eventArafah => 'يوم عرفة';

  @override
  String get eventEidAlAdha => 'عيد الأضحى';

  @override
  String get hijriDateNote =>
      'التواريخ الهجرية محسوبة (أم القرى) وقد تختلف بيوم واحد عن رؤية الهلال في بلدك.';

  @override
  String get calendarHijri => 'هجري';

  @override
  String get calendarGregorian => 'ميلادي';

  @override
  String get holyMessageText1 => 'خيركم أحسنكم أخلاقاً. (صحيح البخاري)';

  @override
  String get holyMessageText2 =>
      'إن الله لا ينظر إلى صوركم وأموالكم، ولكن ينظر إلى قلوبكم وأعمالكم. (مسلم)';

  @override
  String get holyMessageText3 =>
      'أحب الأعمال إلى الله أدومها وإن قلّ. (البخاري)';

  @override
  String get holyMessageText4 =>
      'الرفق من الإيمان، ومن لا رفق له لا إيمان له. (مسلم)';

  @override
  String get holyMessageText5 => 'قل خيراً أو اصمت. (البخاري)';

  @override
  String get aboutTagline => 'رفيقك اليومي للصلاة والقرآن وذكر الله.';

  @override
  String get aboutFeaturesTitle => 'ماذا بداخله';

  @override
  String get aboutFeaturePrayerTitle => 'مواقيت الصلاة والأذان';

  @override
  String get aboutFeaturePrayerBody =>
      'مواقيت دقيقة لموقعك، مع منبّهات أذان بملء الشاشة.';

  @override
  String get aboutFeatureQiblaTitle => 'اتجاه القبلة';

  @override
  String get aboutFeatureQiblaBody => 'بوصلة تشير إلى الكعبة أينما كنت.';

  @override
  String get aboutFeatureQuranTitle => 'اقرأ القرآن';

  @override
  String get aboutFeatureQuranBody =>
      'جميع السور الـ114، مع علامات مرجعية لتكمل من حيث توقفت.';

  @override
  String get aboutFeatureTasbihTitle => 'مسبحة رقمية';

  @override
  String get aboutFeatureTasbihBody => 'عدّ أذكارك بنقرة واحدة.';

  @override
  String get aboutFeatureNamesTitle => 'الأسماء الـ99 والتقويم الإسلامي';

  @override
  String get aboutFeatureNamesBody =>
      'أسماء الله الحسنى والتواريخ الهجرية والمناسبات الإسلامية.';

  @override
  String get aboutFeatureReminderTitle => 'تذكيرات يومية وسلاسل الأيام';

  @override
  String get aboutFeatureReminderBody =>
      'حديث كل يوم وسلاسل أيام تعينك على المداومة.';

  @override
  String get prayerTracker => 'متتبّع الصلاة';

  @override
  String get prayerTrackerSubtitle => 'علّم على الصلوات بعد أدائها';

  @override
  String prayedToday(int count) {
    return 'صُلّي $count/5 اليوم';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'تحديد صلاة $prayer كمؤداة';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'لم يحن وقت $prayer بعد';
  }

  @override
  String get tapTimelineToMark => 'اضغط على وقت الصلاة لتعليمها';

  @override
  String prayedHasanat(String prayer) {
    return 'تم تحديد $prayer كمؤداة (+10 حسنات)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count أيام',
      two: 'سلسلة يومين',
      one: 'سلسلة يوم واحد',
      zero: 'لا توجد سلسلة بعد',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'الإنجاز';

  @override
  String get totalPrayersLogged => 'الصلوات المسجّلة';

  @override
  String get todayPrayers => 'اليوم';

  @override
  String get fullDayStreakHint =>
      'تُحتسب السلسلة للأيام التي عُلّمت فيها الصلوات الخمس.';

  @override
  String get paywallTitle => 'Quran Pro بريميوم';

  @override
  String get paywallSubtitle =>
      'ركّز على عبادتك بالكامل دون إعلانات تعترض طريقك.';

  @override
  String get paywallChoosePlan => 'اختر خطتك';

  @override
  String paywallContinue(String price) {
    return 'متابعة · $price';
  }

  @override
  String get paywallOneTimeNote => 'دفعة واحدة. ليس اشتراكاً.';

  @override
  String get paywallBenefitNoAds => 'بلا إعلانات في أي شاشة';

  @override
  String get paywallBenefitFocus => 'اقرأ القرآن وصلِّ دون انقطاع';

  @override
  String get paywallBenefitLifetime => 'ادفع مرة واحدة واحتفظ به للأبد';

  @override
  String get paywallBenefitSupport => 'ادعم التحديثات المستقبلية لـ Quran Pro';

  @override
  String get paywallLifetime => 'مدى الحياة';

  @override
  String get periodModeTitle => 'وضع العذر الشرعي';

  @override
  String get periodModeOff =>
      'أوقف التتبع في الأيام التي لا تصلي فيها. تبقى سلسلتك محفوظة.';

  @override
  String periodModeOn(String date) {
    return 'مفعّل منذ $date. هذه الأيام لا تقطع سلسلتك.';
  }

  @override
  String get periodExcusedDay => 'معذور';

  @override
  String get periodLongPressHint => 'اضغط مطولاً على تاريخ لتحديده كيوم معذور.';

  @override
  String get fridayReminderTitle => 'جمعة مباركة';

  @override
  String get fridayReminderBody =>
      'إنه يوم الجمعة: استعدّ لصلاة الجمعة واقرأ سورة الكهف.';

  @override
  String get fridayReminderSetting => 'تذكير الجمعة';

  @override
  String get fridayReminderSettingSubtitle =>
      'الجمعة وسورة الكهف، الجمعة 10:00';

  @override
  String get azkarMorning => 'أذكار الصباح';

  @override
  String get azkarEvening => 'أذكار المساء';

  @override
  String get azkarMorningReminderBody => 'ابدأ يومك بأذكار الصباح.';

  @override
  String get azkarEveningReminderBody => 'حان وقت أذكار المساء.';

  @override
  String get azkarReminderSetting => 'تذكيرات الأذكار';

  @override
  String get azkarReminderSettingSubtitle => 'الصباح 7:00 والمساء 17:00';

  @override
  String get islamicRemindersChannel => 'تذكيرات إسلامية';

  @override
  String get addHomeWidget => 'إضافة أداة إلى الشاشة الرئيسية';

  @override
  String get addHomeWidgetSubtitle =>
      'الصلاة القادمة والعد التنازلي بنظرة واحدة';

  @override
  String get addHomeWidgetUnsupported =>
      'لا يمكن لواجهة هاتفك إضافة الأدوات من التطبيق. اضغط مطولاً على الشاشة الرئيسية، وافتح الأدوات واختر Quran Pro.';

  @override
  String get countdownNotification => 'العد التنازلي في الإشعارات';

  @override
  String get countdownNotificationSubtitle =>
      'أبقِ الصلاة القادمة والوقت المتبقي في شريط الإشعارات';

  @override
  String get azkarTitle => 'الأدعية والأذكار';

  @override
  String get azkarSubtitle => 'ذكر يومي من حصن المسلم';

  @override
  String azkarCount(int count) {
    return '$count ذكر';
  }

  @override
  String azkarRepeat(int count) {
    return 'كرّر $count×';
  }

  @override
  String get azkarTapToCount => 'اضغط على البطاقة للعدّ';

  @override
  String get azkarDone => 'تم';

  @override
  String get azkarAllDone => 'تم الكل. تقبّل الله منك.';

  @override
  String get azkarReset => 'البدء من جديد';

  @override
  String azkarSource(String source) {
    return 'المصدر: $source';
  }

  @override
  String get azkarCatMorning => 'الصباح';

  @override
  String get azkarCatEvening => 'المساء';

  @override
  String get azkarCatAfterPrayer => 'بعد الصلاة';

  @override
  String get azkarCatSleep => 'قبل النوم';

  @override
  String get azkarCatWaking => 'عند الاستيقاظ';

  @override
  String get azkarCatAdhan => 'الأذان';

  @override
  String get azkarCatWudu => 'الوضوء';

  @override
  String get azkarCatMosque => 'المسجد';

  @override
  String get azkarCatHome => 'الخروج من المنزل والدخول إليه';

  @override
  String get azkarCatFood => 'الطعام';

  @override
  String get azkarCatTravel => 'السفر';

  @override
  String get azkarCatDistress => 'القلق والكرب';

  @override
  String get azkarCatForgiveness => 'الاستغفار';

  @override
  String get azkarCatPraise => 'تسبيح الله';

  @override
  String get widgetPromptTitle => 'مواقيت الصلاة على شاشتك الرئيسية';

  @override
  String get widgetPromptBody =>
      'شاهد الصلاة القادمة وعداً تنازلياً مباشراً دون فتح التطبيق.';

  @override
  String get widgetPromptAdd => 'إضافة الأداة';

  @override
  String get widgetPromptLater => 'لاحقاً';

  @override
  String get khatmTitle => 'مخطط الختمة';

  @override
  String get khatmSubtitle => 'أتمّ القرآن كاملاً وفق جدول';

  @override
  String get khatmChoosePlan => 'أتمّ القرآن في';

  @override
  String khatmDays(int days) {
    return '$days يوماً';
  }

  @override
  String get khatmStart => 'ابدأ الخطة';

  @override
  String get khatmToday => 'ورد اليوم';

  @override
  String khatmPages(int from, int to) {
    return 'الصفحات $from – $to';
  }

  @override
  String get khatmMarkDone => 'قرأت ورد اليوم';

  @override
  String get khatmTodayDone => 'اكتمل ورد اليوم';

  @override
  String khatmProgress(int page) {
    return '$page / 604 صفحة';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'متبقٍ $days يوماً';
  }

  @override
  String get khatmCurrentPage => 'الصفحات المقروءة';

  @override
  String get khatmFinished => 'لقد ختمتَ القرآن! تقبّل الله منك.';

  @override
  String get khatmStartAgain => 'ابدأ ختمة جديدة';

  @override
  String khatmCompleted(int count) {
    return 'الختمات المكتملة: $count';
  }

  @override
  String get khatmChangePlan => 'تغيير الخطة';

  @override
  String get qadaTitle => 'صلوات القضاء';

  @override
  String get qadaSubtitle => 'تتبّع الصلوات الفائتة لقضائها';

  @override
  String qadaOwedTotal(int count) {
    return '$count صلاة للقضاء';
  }

  @override
  String qadaMadeUp(int count) {
    return 'تم قضاء $count';
  }

  @override
  String get qadaMakeUp => 'قضيتُ واحدة';

  @override
  String get qadaEstimate => 'إضافة أيام فائتة';

  @override
  String get qadaEstimateHint => 'يضيف صلاة من كل فرض عن كل يوم';

  @override
  String get qadaDaysField => 'الأيام';

  @override
  String get qadaAdd => 'إضافة';

  @override
  String khatmPerDay(int pages) {
    return 'حوالي $pages صفحات في اليوم';
  }

  @override
  String get zakatTitle => 'حاسبة الزكاة';

  @override
  String get zakatSubtitle => '2.5% من المدخرات فوق النصاب';

  @override
  String get zakatAssets => 'ما تملكه';

  @override
  String get zakatCash => 'النقد والأرصدة البنكية';

  @override
  String get zakatGoldGrams => 'الذهب (غرام)';

  @override
  String get zakatSilverGrams => 'الفضة (غرام)';

  @override
  String get zakatInvestments => 'الاستثمارات وعروض التجارة';

  @override
  String get zakatReceivables => 'الأموال المستحقة لك';

  @override
  String get zakatDebts => 'الديون الحالّة';

  @override
  String get zakatPrices => 'أسعار اليوم (للغرام)';

  @override
  String get zakatGoldPrice => 'سعر الذهب';

  @override
  String get zakatSilverPrice => 'سعر الفضة';

  @override
  String get zakatNisabBasis => 'النصاب بحسب';

  @override
  String get zakatGoldNisab => 'الذهب (85 غ)';

  @override
  String get zakatSilverNisab => 'الفضة (595 غ)';

  @override
  String get zakatNetWealth => 'المال الخاضع للزكاة';

  @override
  String get zakatNisab => 'النصاب';

  @override
  String get zakatDue => 'الزكاة المستحقة';

  @override
  String get zakatBelowNisab => 'أقل من النصاب: لا زكاة مستحقة.';

  @override
  String get zakatNeedPrice => 'أدخل سعر الذهب أو الفضة لحساب النصاب.';

  @override
  String get zakatDisclaimer =>
      'تجب الزكاة على المال الذي حال عليه حول قمري كامل. للحالات الخاصة، اسأل أهل العلم.';

  @override
  String get ramadanTitle => 'رمضان';

  @override
  String get ramadanSubtitle => 'السحور والإفطار وصيامك';

  @override
  String ramadanDaysUntil(int days) {
    return '$days يوماً حتى رمضان';
  }

  @override
  String ramadanDayOf(int day) {
    return 'اليوم $day من رمضان';
  }

  @override
  String get ramadanSuhoorEnds => 'ينتهي السحور';

  @override
  String get ramadanIftar => 'الإفطار';

  @override
  String get ramadanUntilIftar => 'حتى الإفطار';

  @override
  String get ramadanUntilSuhoor => 'حتى انتهاء السحور';

  @override
  String get ramadanFastLog => 'صيامي';

  @override
  String ramadanFastCount(int count, int total) {
    return 'صمتَ $count / $total يوماً';
  }

  @override
  String get ramadanFastHint => 'اضغط على يوم لتحديده كمصوم.';

  @override
  String get ramadanSuhoorReminder => 'تذكير السحور';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'قبل الفجر بـ45 دقيقة، خلال رمضان';

  @override
  String get ramadanSuhoorNotificationTitle => 'حان وقت السحور';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'الفجر عند $time. كُل واشرب قبل ذلك.';
  }

  @override
  String get ramadanNeedLocation => 'مواقيت الصلاة مطلوبة للسحور والإفطار.';

  @override
  String get ramadanDuaIftar => 'دعاء الإفطار';

  @override
  String get azkarCatIftar => 'الإفطار';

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
  String get verseOfTheDay => 'آية اليوم';

  @override
  String get shortcutsNow => 'الآن';

  @override
  String get shortcutKhatmToday => 'ورد القرآن اليوم';

  @override
  String get shortcutStartKhatm => 'خطّط لختمة';

  @override
  String get hifzTitle => 'الحفظ';

  @override
  String get hifzSubtitle => 'كرّر الآيات حتى تثبت في ذاكرتك';

  @override
  String hifzRange(int from, int to) {
    return 'الآيات $from – $to';
  }

  @override
  String get hifzRepeatEach => 'كرّر كل آية';

  @override
  String get hifzRounds => 'كرّر النطاق كاملاً';

  @override
  String get hifzEndless => 'حتى أتوقف';

  @override
  String get hifzHideText => 'إخفاء النص العربي';

  @override
  String get hifzHideTextHint => 'اضغط على آية لاختبار نفسك';

  @override
  String get hifzStart => 'ابدأ الحفظ';

  @override
  String get hifzStop => 'إيقاف';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'الآية $ayah · $rep/$reps · الجولة $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'دليل الوضوء والصلاة';

  @override
  String get guideSubtitle => 'خطوة بخطوة';

  @override
  String get guideWudu => 'الوضوء';

  @override
  String get guideSalah => 'الصلاة';

  @override
  String get guideNote =>
      'يتبع الممارسة السنية الشائعة. تختلف بعض التفاصيل بين المذاهب؛ فاتبع ما تعلّمته.';

  @override
  String guideStep(int n) {
    return 'الخطوة $n';
  }

  @override
  String get wudu1T => 'النية والبسملة';

  @override
  String get wudu1B => 'انوِ الوضوء في قلبك، ثم قل Bismillah.';

  @override
  String get wudu2T => 'غسل اليدين';

  @override
  String get wudu2B =>
      'اغسل كلتا اليدين إلى الرسغين ثلاث مرات، وخلّل بين الأصابع.';

  @override
  String get wudu3T => 'المضمضة';

  @override
  String get wudu3B => 'أدخل الماء في الفم وحرّكه ثم ابصقه، ثلاث مرات.';

  @override
  String get wudu4T => 'الاستنشاق';

  @override
  String get wudu4B =>
      'استنشق الماء في الأنف باليد اليمنى واستنثره باليسرى، ثلاث مرات.';

  @override
  String get wudu5T => 'غسل الوجه';

  @override
  String get wudu5B =>
      'اغسل الوجه كله من منبت الشعر إلى الذقن ومن الأذن إلى الأذن، ثلاث مرات.';

  @override
  String get wudu6T => 'غسل الذراعين';

  @override
  String get wudu6B =>
      'اغسل الذراع اليمنى من أطراف الأصابع إلى المرفق مع المرفق ثلاث مرات، ثم اليسرى.';

  @override
  String get wudu7T => 'مسح الرأس';

  @override
  String get wudu7B =>
      'بيدين مبلولتين امسح الرأس من الأمام إلى الخلف ثم إلى الأمام، مرة واحدة.';

  @override
  String get wudu8T => 'مسح الأذنين';

  @override
  String get wudu8B =>
      'امسح باطن الأذنين بالسبابتين وظاهرهما بالإبهامين، مرة واحدة.';

  @override
  String get wudu9T => 'غسل القدمين';

  @override
  String get wudu9B =>
      'اغسل القدم اليمنى إلى الكعب مع الكعب ثلاث مرات، وخلّل بين الأصابع، ثم اليسرى.';

  @override
  String get wudu10T => 'دعاء بعد الوضوء';

  @override
  String get wudu10B => 'اشهد واسأل الله أن يطهّرك.';

  @override
  String get salah1T => 'استقبال القبلة';

  @override
  String get salah1B => 'قف مستقبلاً القبلة على وضوء وانوِ الصلاة في قلبك.';

  @override
  String get salah2T => 'تكبيرة الإحرام';

  @override
  String get salah2B => 'ارفع يديك وقل Allahu Akbar لتبدأ.';

  @override
  String get salah3T => 'القيام والقراءة';

  @override
  String get salah3B =>
      'ضع اليد اليمنى على اليسرى. اقرأ سورة الفاتحة ثم سورة أخرى أو بعض الآيات.';

  @override
  String get salah4T => 'الركوع (rukoo)';

  @override
  String get salah4B =>
      'قل Allahu Akbar واركع مع استقامة الظهر ووضع اليدين على الركبتين.';

  @override
  String get salah5T => 'الرفع من الركوع';

  @override
  String get salah5B =>
      'ارفع إلى القيام قائلاً العبارة الأولى، ثم الثانية عند الاعتدال.';

  @override
  String get salah6T => 'السجود (sujood)';

  @override
  String get salah6B =>
      'قل Allahu Akbar واسجد على الجبهة والأنف والكفين والركبتين وأطراف القدمين.';

  @override
  String get salah7T => 'الجلوس بين السجدتين';

  @override
  String get salah7B =>
      'قل Allahu Akbar واجلس قليلاً ثم اسجد سجدة ثانية بالطريقة نفسها. بذلك تتم ركعة (rak\'ah) واحدة.';

  @override
  String get salah8T => 'التشهد (tashahhud)';

  @override
  String get salah8B => 'بعد كل ركعتين اجلس واقرأ tashahhud.';

  @override
  String get salah9T => 'الصلاة على النبي';

  @override
  String get salah9B => 'في الجلوس الأخير بعد tashahhud صلِّ على النبي ﷺ.';

  @override
  String get salah10T => 'التسليم (salam)';

  @override
  String get salah10B =>
      'التفت بوجهك يميناً ثم يساراً قائلاً في كل مرة As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'عدد الركعات (rak\'ah) المفروضة: الفجر 2 · الظهر 4 · العصر 4 · المغرب 3 · العشاء 4';

  @override
  String prayerDoneTitle(String prayer) {
    return 'تمت صلاة $prayer';
  }

  @override
  String get prayerDoneAccept => 'تقبّل الله صلاتك';

  @override
  String prayerDoneToday(int count) {
    return 'اليوم: $count/5 صلوات';
  }

  @override
  String get prayerDoneAllFive => 'أتممت الصلوات الخمس اليوم!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count حسنات';
  }

  @override
  String get prayerDoneContinue => 'متابعة';

  @override
  String get prayerDoneDouble => 'x2 · شاهد إعلانًا';

  @override
  String get prayerDoneDoubled => 'تضاعفت!';

  @override
  String get alarmStop => 'إيقاف';

  @override
  String get alarmSwipeHint => 'اسحب لأعلى أو لأسفل للإيقاف';

  @override
  String get alarmOpenApp => 'فتح التطبيق';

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
  String get splashAdsNotice => 'قد يحتوي هذا الإجراء على إعلانات';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'بعد $fajr وبعد $asr';
  }

  @override
  String get azkarDoneToday => 'تم اليوم';

  @override
  String get skinsTitle => 'المظهر';

  @override
  String get skinsSettingsSubtitle => 'مظاهر التطبيق وحبات المسبحة';

  @override
  String get skinsTabApp => 'مظهر التطبيق';

  @override
  String get skinsTabBeads => 'حبات المسبحة';

  @override
  String get skinEmerald => 'الزمرد';

  @override
  String get skinEmeraldDesc => 'زمردي عميق مع ذهبي ناعم';

  @override
  String get skinDesert => 'غروب الصحراء';

  @override
  String get skinDesertDesc => 'رمال دافئة وضوء كهرماني وكثبان';

  @override
  String get skinMedina => 'ليالي المدينة';

  @override
  String get skinMedinaDesc => 'نيلي منتصف الليل مع الهلال والنجوم';

  @override
  String get skinAndalus => 'ياقوت الأندلس';

  @override
  String get skinAndalusDesc => 'عنابي وذهبي وردي تحت أقواس حدوة الفرس';

  @override
  String get skinIsfahan => 'بلاط أصفهان';

  @override
  String get skinIsfahanDesc => 'بلاط فيروزي بنجوم ثمانية';

  @override
  String get skinAmethyst => 'الجمشت';

  @override
  String get skinAmethystDesc => 'ليل بنفسجي بدوائر متشابكة';

  @override
  String get skinOnyxGold => 'العقيق والذهب';

  @override
  String get skinOnyxGoldDesc => 'أسود فاحم مع شبكة وإطار من الذهب الخالص';

  @override
  String get skinRamadan => 'ليالي رمضان';

  @override
  String get skinRamadanDesc => 'أزرق ملكي وفوانيس ذهبية وقباب وهلال';

  @override
  String get beadWood => 'العود';

  @override
  String get beadJade => 'اليشم الأخضر';

  @override
  String get beadOnyx => 'العقيق الأسود';

  @override
  String get beadLapis => 'اللازورد';

  @override
  String get beadCarnelian => 'العقيق الأحمر';

  @override
  String get beadPearl => 'اللؤلؤ';

  @override
  String get beadAmethyst => 'الجمشت';

  @override
  String get beadTurquoise => 'الفيروز';

  @override
  String get beadTigersEye => 'عين النمر';

  @override
  String get beadGolden => 'المخرّم الذهبي';

  @override
  String get skinInUse => 'قيد الاستخدام';

  @override
  String get skinApply => 'تطبيق';

  @override
  String get skinFree => 'مجاني';

  @override
  String get skinLocked => 'مقفل';

  @override
  String skinUnlockHasanat(String count) {
    return 'اجمع $count حسنة';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'أكمل $count ذكر';
  }

  @override
  String get skinWatchAd => 'شاهد إعلانًا: جرّبه لمدة 3 أيام';

  @override
  String get skinPremiumOnly => 'للمميزين فقط';

  @override
  String get skinGetPremium => 'افتحه للأبد مع Premium';

  @override
  String get skinAdNotReady => 'الإعلان غير جاهز بعد. حاول مرة أخرى بعد لحظات.';

  @override
  String skinUnlockedToast(String name) {
    return 'تم فتح $name!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'حسناتك: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'أذكارك: $count';
  }

  @override
  String get skinChooseBeads => 'اختر الحبات';

  @override
  String skinTrialLeft(String time) {
    return 'تجربة · متبقٍ $time';
  }

  @override
  String skinTrialToast(String name) {
    return 'تم فتح $name لمدة 3 أيام';
  }

  @override
  String get skinRamadanFreeHint => 'مجاني في كل رمضان';

  @override
  String get skinsTabFrames => 'الإطارات';

  @override
  String get frameHint => 'إطار حول اسم السورة. جميعها مجانية.';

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
  String get frameNone => 'بدون إطار';

  @override
  String get frameCartouche => 'خرطوشة';

  @override
  String get frameClassic => 'ذهبي كلاسيكي';

  @override
  String get frameMihrab => 'قوس المحراب';

  @override
  String get frameOttoman => 'عثماني';

  @override
  String get frameStar => 'أطراف نجمية';

  @override
  String get frameVine => 'زخرفة الكرمة';

  @override
  String get frameBeads => 'إطار اللؤلؤ';

  @override
  String get frameRoyal => 'التاج الملكي';

  @override
  String get notificationPermissionNeeded =>
      'اسمح بالإشعارات من الإعدادات لتصلك هذه التذكيرات.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'مظاهر وحبات جديدة: جرّبها كلها مجانًا لمدة 7 أيام. متبقٍ $time';
  }

  @override
  String get newBadge => 'جديد';

  @override
  String get iapSuccessTitle => 'تمت عملية الشراء';

  @override
  String iapSuccessBody(String product) {
    return '$product أصبح لك الآن. شكرًا لدعمك التطبيق!';
  }

  @override
  String get iapRestoredTitle => 'تمت استعادة المشتريات';

  @override
  String iapRestoredBody(String product) {
    return '$product مفعّل مجددًا على هذا الجهاز.';
  }

  @override
  String get iapFailedTitle => 'تعذّرت عملية الشراء';

  @override
  String get iapFailedBody =>
      'لم يتم خصم أي مبلغ منك. تحقق من اتصالك وطريقة الدفع ثم حاول مرة أخرى.';

  @override
  String get iapUnlockSkins => 'تم فتح جميع السمات وخرز المسبحة';

  @override
  String get iapChooseTheme => 'اختر سمة';

  @override
  String get hifzGuide => 'اضغط هنا للحفظ: كرّر الآيات وأخفِ النص لتختبر نفسك';

  @override
  String get gotIt => 'فهمت';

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
  String get alarmVibrateOnly => 'اهتزاز فقط لهذه الصلاة';

  @override
  String get prayerAlertQuestion => 'كيف تريد التنبيه بأوقات الصلاة؟';

  @override
  String get prayerAlertAdhan => 'الأذان';

  @override
  String get prayerAlertChangeLater =>
      'يمكنك تغيير ذلك لكل صلاة من الشاشة الرئيسية.';

  @override
  String get inviteFriends => 'ادعُ أصدقاءك';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'احصل على $points نقطة كل يوم تدعو فيه';
  }

  @override
  String get inviteSheetTitle => 'ادعُ أصدقاءك واكسب النقاط';

  @override
  String get inviteRewardYou => 'أنت، مرة واحدة يوميًا';

  @override
  String get inviteRewardFriend => 'صديقك، عند التثبيت';

  @override
  String get inviteDoneToday => 'تم الاستلام اليوم، عُد غدًا';

  @override
  String get inviteSheetBody =>
      'شارك Quran Pro حتى لا تفوت أصدقاءك أي صلاة. النقاط تفتح السمات وحبات التسبيح.';

  @override
  String get inviteShareButton => 'شارك رابط الدعوة';

  @override
  String inviteShareMessage(int points, String link) {
    return 'السلام عليكم! أستخدم Quran Pro لمواقيت الصلاة مع الأذان والقبلة والقرآن. ثبّته عبر رابطي واحصل على $points نقطة مجانًا: $link';
  }

  @override
  String get inviteWelcomeTitle => 'هدية ترحيب من صديقك';

  @override
  String get pointsTaskInvite => 'ادعُ صديقًا';

  @override
  String get appNewsSetting => 'أخبار التطبيق';

  @override
  String get appNewsSettingSubtitle => 'تحديثات التطبيق وتذكيرات من حين لآخر';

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
