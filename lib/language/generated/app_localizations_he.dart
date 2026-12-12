// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get week => 'שבוע';

  @override
  String get month => 'חודש';

  @override
  String get lifetime => 'כל הזמן';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote => 'עצרו לרגע מעבודתכם והקדישו זמן לאללה.';

  @override
  String get prayerAlarmDefaultName => 'תפילה';

  @override
  String productUnavailable(Object id) {
    return 'המוצר $id אינו זמין לרכישה.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'רכישת $productId הושלמה בהצלחה!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'רכישת $productId שוחזרה!';
  }

  @override
  String daysCount(Object count) {
    return '$count ימים';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'הקרובה: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'מרחק ממכה: $distance ק״מ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'הזכירו לי בעוד $minutes דקות';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'הגיע זמן תפילת $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'סבב: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language נבחרה';
  }

  @override
  String juzNumber(Object juz) {
    return 'ג\'וז $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'עמוד $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'חזב $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: פסוק $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count איות';
  }

  @override
  String ayahNo(Object ayah) {
    return 'מספר Ayah: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current מתוך $total Ayahs';
  }

  @override
  String get selectSurah => 'בחירת סורה';

  @override
  String get meccan => 'מכית';

  @override
  String get medinan => 'מדינית';

  @override
  String levelNumber(Object level) {
    return 'רמה $level';
  }

  @override
  String get surahAlBaqarah2238 => '(סורת אל-בקרה 2:238)';

  @override
  String get text1juz => '1 ג\'וז';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 עמודים';

  @override
  String get text100dhikr => '100 ד\'יכר';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 עמודים';

  @override
  String get text28cclearsky => '28°C - שמיים בהירים';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 עמודים';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'אודות';

  @override
  String get aboutQuranPro => 'אודות Quran Pro';

  @override
  String get activity => 'פעילות';

  @override
  String get adIsLoadingPleaseTryAgainSoon => 'המודעה נטענת. נסו שוב בקרוב.';

  @override
  String get addCustomDhikr => 'הוספת ד\'יכר מותאם';

  @override
  String get addCustomDhikr2 => 'הוספת ד\'יכר מותאם אישית';

  @override
  String get addDhikr => 'הוספת ד\'יכר';

  @override
  String get adjustPosition => 'כוונון המיקום';

  @override
  String get afternoon => 'אחר הצהריים';

  @override
  String get alMasjidAlHaram => 'אל-מסג\'ד אל-חראם';

  @override
  String get alhamdulillahiRabbilAlamin => 'אלחמדולילהי רבי אל-עאלמין';

  @override
  String get alignedToQibla => 'מכוון לקיבלה';

  @override
  String get allPraiseIsDueToAllah => 'כל השבח לאללה';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'כל תכונות הפרימיום במחיר מוזל';

  @override
  String get allInOneQuranApp => 'אפליקציית קוראן הכול-באחד';

  @override
  String get allahIsSufficientForMeThereIsNo => 'אללה מספיק לי; אין אלוה מלבדו';

  @override
  String get allahIsTheGreatest => 'אללה הוא הגדול מכול';

  @override
  String get allahuAkbar => 'אללהו אכבר';

  @override
  String get allahummaSalliAlaMuhammad => 'אללהומא סלי עלא מוחמד';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'אפשרו הרשאת מיקום או הקישו על נסו שוב כדי להשתמש בלוח החלופי.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'אפשרו התראות כדי לקבל זמני תפילה ותזכורות יומיות.';

  @override
  String get allowTheAppToRunInTheBackground => 'אפשרו לאפליקציה לפעול ברקע';

  @override
  String get app => 'אפליקציה';

  @override
  String get arabic => 'ערבית';

  @override
  String get asr => 'עסר';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'אעוד\'ו בילהי מן א-שיטאן א-רג\'ים';

  @override
  String get avg => 'ממוצע';

  @override
  String get ayah => 'איה';

  @override
  String get batteryOptimization => 'אופטימיזציית סוללה';

  @override
  String get beautifulWidgets => 'ווידג\'טים יפים';

  @override
  String get bestValue => 'הכי משתלם';

  @override
  String get blackOnyx => 'אוניקס שחור';

  @override
  String get bookmarks => 'סימניות';

  @override
  String get brightIvoryInterface => 'ממשק שנהב בהיר';

  @override
  String get calculatingDistance => 'מחשב מרחק...';

  @override
  String get calibrateYourDirection => 'כיילו את הכיוון שלכם';

  @override
  String get cancel => 'ביטול';

  @override
  String get change => 'שינוי';

  @override
  String get changeTasbihMode => 'לשנות מצב תסביח?';

  @override
  String get chooseDhikr => 'בחירת ד\'יכר';

  @override
  String get chooseDisplayLanguage => 'בחרו שפת תצוגה';

  @override
  String get chooseTheme => 'בחירת ערכת נושא';

  @override
  String get chooseYourPreferredLanguage => 'בחרו את השפה המועדפת עליכם';

  @override
  String get clickOrSwipeToCount => 'הקישו או החליקו לספירה';

  @override
  String get close => 'סגור';

  @override
  String get closeCustomGoal => 'סגירת יעד מותאם';

  @override
  String get completeAtLeast33Dhikr => 'השלימו לפחות 33 ד\'יכר';

  @override
  String get connectYourHeartWithTheHolyQuran => 'חברו את לבכם לקוראן הקדוש.';

  @override
  String get continueReading => 'המשך קריאה';

  @override
  String get countsPerRound => 'ספירות בכל סבב';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'אצרו את האוסף שלכם באבני חן רוחניות מעשה אמן.';

  @override
  String get current => 'נוכחי';

  @override
  String get current2 => 'נוכחי';

  @override
  String get currentLocationToMecca => 'מהמיקום הנוכחי אל מכה';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'ההתקדמות הנוכחית תתאפס עבור המצב החדש.';

  @override
  String get currentStreak => 'רצף נוכחי';

  @override
  String get custom => 'מותאם אישית';

  @override
  String get customDhikr => 'ד\'יכר מותאם אישית';

  @override
  String get customGoal => 'יעד מותאם אישית';

  @override
  String get customPrayerSounds => 'צלילי תפילה מותאמים';

  @override
  String get dailyGoal => 'יעד יומי';

  @override
  String get dailyQuests => 'משימות יומיות';

  @override
  String get dailyQuranReminder => 'תזכורת קוראן יומית';

  @override
  String get dailyReminders => 'תזכורות יומיות';

  @override
  String get dailyTasbih => 'תסביח יומי';

  @override
  String get dark => 'כהה';

  @override
  String get dawn => 'שחר';

  @override
  String get debug => 'ניפוי שגיאות';

  @override
  String get dhikr => 'ד\'יכר';

  @override
  String get dhikrActivity => 'פעילות ד\'יכר';

  @override
  String get dhuAlHijjah => 'ד\'ו אל-חיג\'ה';

  @override
  String get dhuAlQadah => 'ד\'ו אל-קעדה';

  @override
  String get dhuhr => 'זוהר';

  @override
  String get direction => 'כיוון';

  @override
  String get disableBatteryOptimization => 'ביטול אופטימיזציית הסוללה';

  @override
  String get disableOptimization => 'ביטול האופטימיזציה';

  @override
  String get distance => 'מרחק';

  @override
  String get e => 'מ';

  @override
  String get eGHasbunallah => 'לדוגמה: חסבונא אללה';

  @override
  String get east => 'מזרח';

  @override
  String get enableAutoStart => 'הפעלת הפעלה אוטומטית';

  @override
  String get enableNotifications => 'הפעלת התראות';

  @override
  String get notificationsEnabled => 'ההתראות מופעלות';

  @override
  String get enableReminders => 'הפעלת תזכורות';

  @override
  String get english => 'אנגלית';

  @override
  String get enterYourName => 'הזינו את שמכם';

  @override
  String get equipped => 'בשימוש';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'כל מה שצריך לחוויית קוראן טובה יותר.';

  @override
  String get fajr => 'פג\'ר';

  @override
  String get feedback => 'משוב';

  @override
  String get first => 'ראשון';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'לתוצאות המדויקות ביותר, החזיקו את הטלפון במאוזן והרחק מחפצים מגנטיים.';

  @override
  String get free => 'חינם';

  @override
  String get fullBundle => 'חבילה מלאה';

  @override
  String get getAnAdFreeExperienceForever => 'קבלו חוויה ללא פרסומות לתמיד';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'קבלו תזכורות לקרוא ושמרו על עקביות.';

  @override
  String get getStarted => 'בואו נתחיל';

  @override
  String get gloryAndPraiseBeToAllah => 'תהילה ושבח לאללה';

  @override
  String get gloryBeToAllah => 'תהילה לאללה';

  @override
  String get gloryBeToAllahTheMagnificent => 'תהילה לאללה האדיר';

  @override
  String get goToHome => 'מעבר לדף הבית';

  @override
  String get goldenEngraved => 'חריטת זהב';

  @override
  String get greenJade => 'ירקן ירוק';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'האנוי, וייטנאם';

  @override
  String get haptic => 'רטט';

  @override
  String get hasanatHub => 'מרכז החסנאת';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'חסבי אללהו לא אילאהא אילא הוא';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'בית';

  @override
  String get howYourDataIsHandled => 'כיצד מטופלים הנתונים שלכם';

  @override
  String get iSeekForgivenessFromAllah => 'אני מבקש מחילה מאללה';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'אני מבקש מחסה באללה מן השטן הארור';

  @override
  String get immediateAlerts => 'התראות מיידיות';

  @override
  String get inTheNameOfAllah => 'בשם אללה';

  @override
  String get indeedWeBelongToAllahAndToHim => 'אכן לאללה אנו שייכים ואליו נשוב';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'אינא לילהי ואינא אילייהי ראג\'יעון';

  @override
  String get isha => 'עישא';

  @override
  String get jumadaAlAwwal => 'ג\'ומאדא אל-אוול';

  @override
  String get jumadaAlThani => 'ג\'ומאדא א-ת\'אני';

  @override
  String get juz => 'ג\'וז';

  @override
  String get juz2 => 'ג\'וז';

  @override
  String get keepAdhanAlarmsReliable => 'שמרו על אמינות התראות האד\'אן';

  @override
  String get keepItUpYouReDoingGreat => 'המשיכו כך! אתם מצוינים.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'שמרו על אמינות הקריאה לתפילה גם כשהאפליקציה סגורה.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'לא חוולא ולא קוותא אילא בילה';

  @override
  String get laIlahaIllallah => 'לא אילאהא אילא אללה';

  @override
  String get language => 'שפה';

  @override
  String get lapisLazuli => 'לאפיס לזולי';

  @override
  String get last7Days => '7 הימים האחרונים';

  @override
  String get later => 'מאוחר יותר';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'בואו נתחיל את המסע היפה שלכם עם הקוראן.';

  @override
  String get letSPersonalizeYourExperience =>
      'בואו נתאים אישית\nאת החוויה שלכם';

  @override
  String get light => 'בהיר';

  @override
  String get lightMode => 'מצב בהיר';

  @override
  String get listenToOrReadAnyAyahToday => 'האזינו או קראו איה היום';

  @override
  String get locating => 'מאתר...';

  @override
  String get location => 'מיקום';

  @override
  String get locationPermissionsAreDenied => 'הרשאות המיקום נדחו';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'הרשאות המיקום נדחו לצמיתות.';

  @override
  String get locationServicesAreDisabled => 'שירותי המיקום מושבתים.';

  @override
  String get longestStreak => 'הרצף הארוך ביותר';

  @override
  String get maghrib => 'מגריב';

  @override
  String get maybeLater => 'אולי מאוחר יותר';

  @override
  String get meccaSaudiArabia => 'מכה, ערב הסעודית';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'אדוני, מחל ורחם';

  @override
  String get myLordIAmInNeedOfWhatever => 'אדוני, זקוק אני לכל טוב שתשלח';

  @override
  String get myLordIncreaseMeInKnowledge => 'אדוני, הוסף לי דעת';

  @override
  String get myLordMakeItEasyAndDoNot => 'אדוני, הקל ואל תקשה';

  @override
  String get n => 'צ';

  @override
  String get nameOptional => 'שם (אופציונלי)';

  @override
  String get next => 'הבא';

  @override
  String get nextDhikr => 'הד\'יכר הבא';

  @override
  String get nextPrayer => 'התפילה הבאה';

  @override
  String get night => 'לילה';

  @override
  String get nightEmeraldInterface => 'ממשק אזמרגד לילי';

  @override
  String get noBookmarksYet => 'אין עדיין סימניות';

  @override
  String get noon => 'צהריים';

  @override
  String get north => 'צפון';

  @override
  String get northeast => 'צפון-מזרח';

  @override
  String get northwest => 'צפון-מערב';

  @override
  String get notificationsAlarm => 'התראות ושעון מעורר';

  @override
  String get notificationsForPrayerTimes => 'התראות לזמני התפילה';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'הו אללה, שלח ברכות על מוחמד';

  @override
  String get oEverLivingOSustainer => 'הו החי לעד, הו המקיים';

  @override
  String get openAutoStart => 'פתיחת הפעלה אוטומטית';

  @override
  String get optimizeAdhanPerformance => 'אופטימיזציה של ביצועי האד\'אן';

  @override
  String get ourLordGrantUsGoodInThisWorld => 'אדוננו, העניק לנו טוב בעולם הזה';

  @override
  String get page => 'עמוד';

  @override
  String get pearl => 'פנינה';

  @override
  String get personalizeYourAdhanNotifications =>
      'התאימו אישית את התראות האד\'אן';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'השבח לאללה, ריבון העולמים';

  @override
  String get prayerAlarms => 'התראות תפילה';

  @override
  String get prayerSchedule => 'לוח התפילות';

  @override
  String get prayerTimeNotifications => 'התראות זמני תפילה';

  @override
  String get prayerTimesAreLoading => 'זמני התפילה נטענים';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'זמני תפילה, קיבלה, קריאת קוראן ותסביח במלווה יומי אחד.';

  @override
  String get prayerQuranQibla => 'תפילה • קוראן • קיבלה';

  @override
  String get premiumThemes => 'ערכות נושא פרימיום';

  @override
  String get preparingYourSpiritualJourney => 'מכינים את המסע הרוחני שלכם...';

  @override
  String get previousDhikr => 'הד\'יכר הקודם';

  @override
  String get privacyChoices => 'אפשרויות פרטיות';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get qibla => 'קיבלה';

  @override
  String get qiblaFinder => 'מאתר הקיבלה';

  @override
  String get qiblaMap => 'מפת קיבלה';

  @override
  String get quran => 'קוראן';

  @override
  String get quranPlayback => 'השמעת הקוראן';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro מאחדת זמני תפילה, קיבלה, קריאת קוראן ותסביח למלווה יומי פשוט אחד.';

  @override
  String get quranProPreferences => 'העדפות Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro שומרת את העדפות ההיכרות וההתקדמות באופן מקומי במכשיר זה. ייתכן שייעשה שימוש בנתוני אנליטיקה לשיפור היציבות והאיכות.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro שומרת את התקדמות התסביח שלכם באופן מקומי במכשיר זה. ייתכן שייעשה שימוש בנתוני אנליטיקה לשיפור יציבות האפליקציה ואיכות המוצר.';

  @override
  String get quranRecitation => 'דקלום הקוראן';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'רבנא אתינא פיד-דוניא חסנה';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'רבי אינני לימא אנזלתא אילייא מן ח\'יירין פקיר';

  @override
  String get rabbiYassirWaLaTuassir => 'רבי יסיר ולא תעסיר';

  @override
  String get rabbiZidniIlma => 'רבי זדני עלמא';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'רבי אע\'פר וארחם ואנתא ח\'יר א-ראחמין';

  @override
  String get rabiAlAwwal => 'רביע אל-אוול';

  @override
  String get rabiAlThani => 'רביע א-ת\'אני';

  @override
  String get rateApp => 'דרגו את האפליקציה';

  @override
  String get rateQuranPro => 'דרגו את Quran Pro';

  @override
  String get readListen => 'קריאה והאזנה';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'קראו את הקוראן עם דקלומים יפים.';

  @override
  String get recent => 'אחרונים';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'מומלץ עבור Xiaomi, Oppo, Vivo ו-Huawei';

  @override
  String get redCarnelian => 'קרנליאן אדום';

  @override
  String get remindMeAt => 'הזכירו לי בשעה';

  @override
  String get removeAds => 'הסרת פרסומות';

  @override
  String get requestingLocationPermission => 'מבקש הרשאת מיקום...';

  @override
  String get reset => 'איפוס';

  @override
  String get retry => 'נסה שוב';

  @override
  String get returnToCompass => 'חזרה למצפן';

  @override
  String get s => 'ד';

  @override
  String get save => 'שמור';

  @override
  String get saveGoal => 'שמירת היעד';

  @override
  String get searchSurahNumberArabic => 'חיפוש סורה, מספר, ערבית...';

  @override
  String get searchSurah => 'חיפוש סורה...';

  @override
  String get selectLanguage => 'בחר שפה';

  @override
  String get selectTheThemeYouLike => 'בחרו את ערכת הנושא שאהבתם';

  @override
  String get selectYourBead => 'בחרו את החרוז שלכם';

  @override
  String get shop => 'חנות';

  @override
  String get shopCustomization => 'חנות והתאמה אישית';

  @override
  String get sound => 'צליל';

  @override
  String get south => 'דרום';

  @override
  String get southeast => 'דרום-מזרח';

  @override
  String get southwest => 'דרום-מערב';

  @override
  String get specialOccasionsAndMore => 'אירועים מיוחדים ועוד';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'דירוג בחנות יופעל כשדף החנות הרשמי יהיה מוכן.';

  @override
  String get subhanallahiWaBihamdihi => 'סובחאן אללהי ובחמדיהי';

  @override
  String get subhanallahilAzim => 'סובחאן אללהי אל-עט\'ים';

  @override
  String get sunset => 'שקיעה';

  @override
  String get supportQuranProOnTheStore => 'תמכו ב-Quran Pro בחנות';

  @override
  String get surah => 'סורה';

  @override
  String get tasbih => 'תסביח';

  @override
  String get tasbihSettings => 'הגדרות תסביח';

  @override
  String get tellUsWhatToImprove => 'ספרו לנו מה לשפר';

  @override
  String get termsOfUse => 'תנאי שימוש';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'תודה שאתם משתמשים ב-Quran Pro. דירוג בחנות יופעל כשדף החנות הרשמי יהיה מוכן.';

  @override
  String get thereIsNoDeityExceptAllah => 'אין אלוה מלבד אללה';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'אין כוח ואין עוצמה אלא באללה';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'זה עוזר לנו להתאים את התזכורות ולעקוב אחר ההתקדמות שלכם.';

  @override
  String get tigerSEye => 'עין הנמר';

  @override
  String get today => 'היום';

  @override
  String get total => 'סה״כ';

  @override
  String get totalHasanat => 'סך החסנאת';

  @override
  String get trackProgress => 'מעקב אחר ההתקדמות';

  @override
  String get trackYourReadingAndAchievements =>
      'עקבו אחר הקריאה וההישגים שלכם.';

  @override
  String get tryAgain => 'נסו שוב';

  @override
  String get undo => 'ביטול';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'פתחו את כל ערכות הנושא וההתאמות';

  @override
  String get usageGuidelines => 'הנחיות שימוש';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'השתמשו ב-Quran Pro בכבוד לעבודת אללה אישית, ללימוד ולשגרה אסלאמית יומית.';

  @override
  String get viewAll => 'הצגת הכול';

  @override
  String get w => 'מע';

  @override
  String get welcome => 'ברוך הבא';

  @override
  String get west => 'מערב';

  @override
  String get yaHayyuYaQayyum => 'יא חיו יא קיום';

  @override
  String get youReAllSet => 'הכול מוכן!';

  @override
  String get yourProgress => 'ההתקדמות שלכם';

  @override
  String get continueLabel => 'המשך';

  @override
  String get amethyst => 'אמטיסט';

  @override
  String get indonesian => 'אינדונזית';

  @override
  String get turkish => 'טורקית';

  @override
  String get vietnamese => 'וייטנאמית';

  @override
  String get turquoise => 'טורקיז';

  @override
  String get wood => 'עץ';

  @override
  String get left => 'נותרו';

  @override
  String get stayInspiredOnYourHomeScreen => 'הישארו מלאי השראה במסך הבית.';

  @override
  String get settings => 'הגדרות';

  @override
  String get rounds => 'סבבים';

  @override
  String get prayerRemindersFullScreenAlarm => 'תזכורות תפילה והתראה במסך מלא';

  @override
  String get holyMessage => 'תזכורת יומית';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'כל הגדרות האפליקציה במקום אחד';

  @override
  String get aboutQuranProDescription =>
      'זמני תפילה, קיבלה, קריאת Quran ו-Tasbih בליווי יומי אחד.';

  @override
  String get feedbackDescription =>
      'שלחו משוב אל support@quranpro.app. ההצעות שלכם עוזרות לשפר את התפילה, ה-Quran, הקיבלה וה-Tasbih.';

  @override
  String get stopAudio => 'עצירת האודיו';

  @override
  String get previousAyah => 'Ayah קודמת';

  @override
  String get nextAyah => 'Ayah הבאה';

  @override
  String get reminderRing => 'צליל פעיל';

  @override
  String get reminderVibrate => 'רטט בלבד';

  @override
  String get reminderSilent => 'כבוי';

  @override
  String get darkMode => 'מצב כהה';

  @override
  String get unlimited => 'ללא הגבלה';

  @override
  String get skip => 'דילוג';

  @override
  String get productUnavailableFriendly =>
      'הפריט אינו זמין כרגע. נסו שוב מאוחר יותר.';

  @override
  String get restorePurchases => 'שחזור רכישות';

  @override
  String get calibratingCompass => 'מכיל… הזיזו את הטלפון בצורת 8';

  @override
  String get estimatedLocation => 'מיקום משוער';

  @override
  String get exploreMore => 'גלו';

  @override
  String get dailyToolkit => 'כלים איסלאמיים יומיים';

  @override
  String get toolkitMore => 'עוד';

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
  String get namesOfAllah => '99 שמות Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'חיפוש שמות או משמעויות';

  @override
  String get noNamesFound => 'לא נמצאו שמות';

  @override
  String get islamicCalendar => 'לוח שנה אסלאמי';

  @override
  String get hijriCalendarSubtitle => 'תאריכי Hijri ואירועים אסלאמיים';

  @override
  String get upcomingIslamicEvents => 'אירועים קרובים';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count ימים',
      one: 'מחר',
      zero: 'היום',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ראש השנה האסלאמי';

  @override
  String get eventAshura => 'יום עאשוראא';

  @override
  String get eventMawlid => 'מולד אל-נבי';

  @override
  String get eventIsraMiraj => 'אל-אסראא ואל-מִעראג\'';

  @override
  String get eventMidShaban => 'אמצע שעבאן';

  @override
  String get eventRamadanStart => 'תחילת Ramadan';

  @override
  String get eventLaylatAlQadr => 'ליל אל-קדר';

  @override
  String get eventEidAlFitr => 'עיד אל-פיטר';

  @override
  String get eventArafah => 'יום עראפה';

  @override
  String get eventEidAlAdha => 'עיד אל-אַדְחָא';

  @override
  String get hijriDateNote =>
      'תאריכי Hijri מחושבים (אום אל-קורא) ועשויים להיות שונים ביום אחד מראיית הירח המקומית שלכם.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'הטובים שבכם הם בעלי המידות והאופי הטובים ביותר. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah אינו מביט בדמותכם וברכושכם, אלא מביט בלבבותיכם ובמעשיכם. (Muslim)';

  @override
  String get holyMessageText3 =>
      'המעשים האהובים ביותר על Allah הם אלה הקבועים ביותר, גם אם הם קטנים. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'העדינות היא סימן לאמונה, ומי שאינו עדין אין לו אמונה. (Muslim)';

  @override
  String get holyMessageText5 => 'אמרו דבר טוב או שתקו. (Bukhari)';

  @override
  String get aboutTagline => 'המלווה היומי שלכם לתפילה, ל-Quran ולזכירת Allah.';

  @override
  String get aboutFeaturesTitle => 'מה יש בפנים';

  @override
  String get aboutFeaturePrayerTitle => 'זמני תפילה ו-Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'זמנים מדויקים למיקומכם, עם התראות Adhan במסך מלא.';

  @override
  String get aboutFeatureQiblaTitle => 'כיוון הקיבלה';

  @override
  String get aboutFeatureQiblaBody =>
      'מצפן המצביע לכעבה בכל מקום שבו אתם נמצאים.';

  @override
  String get aboutFeatureQuranTitle => 'קריאת ה-Quran';

  @override
  String get aboutFeatureQuranBody =>
      'כל 114 הסורות, עם סימניות להמשך מהמקום שבו עצרתם.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih דיגיטלי';

  @override
  String get aboutFeatureTasbihBody => 'ספרו את הדהיכר שלכם בהקשה אחת.';

  @override
  String get aboutFeatureNamesTitle => '99 שמות ולוח שנה אסלאמי';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, תאריכי Hijri וחגים אסלאמיים.';

  @override
  String get aboutFeatureReminderTitle => 'תזכורות יומיות ורצפים';

  @override
  String get aboutFeatureReminderBody =>
      'חדית\' בכל יום ורצפים שעוזרים לכם להתמיד.';

  @override
  String get prayerTracker => 'מעקב תפילות';

  @override
  String get prayerTrackerSubtitle => 'סמנו תפילות לאחר שהתפללתם';

  @override
  String prayedToday(int count) {
    return '$count/5 תפילות היום';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'סימון $prayer כנתפללה';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer עדיין לא התחילה';
  }

  @override
  String get tapTimelineToMark => 'הקישו על זמן תפילה כדי לסמן';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer סומנה כנתפללה (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רצף של $count ימים',
      one: 'רצף של יום אחד',
      zero: 'אין רצף עדיין',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'שיעור השלמה';

  @override
  String get totalPrayersLogged => 'תפילות שנרשמו';

  @override
  String get todayPrayers => 'היום';

  @override
  String get fullDayStreakHint => 'רצף סופר ימים שבהם סומנו כל חמש התפילות.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => 'התמקדו לחלוטין בעבודת האל, בלי פרסומות בדרך.';

  @override
  String get paywallChoosePlan => 'בחרו תוכנית';

  @override
  String paywallContinue(String price) {
    return 'המשך · $price';
  }

  @override
  String get paywallOneTimeNote => 'תשלום חד-פעמי. לא מנוי.';

  @override
  String get paywallBenefitNoAds => 'ללא פרסומות בשום מסך';

  @override
  String get paywallBenefitFocus => 'קראו Quran והתפללו ללא הפרעות';

  @override
  String get paywallBenefitLifetime => 'משלמים פעם אחת, שומרים לתמיד';

  @override
  String get paywallBenefitSupport => 'תמכו בעדכונים עתידיים של Quran Pro';

  @override
  String get paywallLifetime => 'לכל החיים';

  @override
  String get periodModeTitle => 'מצב וסת';

  @override
  String get periodModeOff =>
      'השהו את המעקב בימים שבהם אינכן מתפללות. הרצף נשמר.';

  @override
  String periodModeOn(String date) {
    return 'פעיל מאז $date. ימים אלה לא שוברים את הרצף.';
  }

  @override
  String get periodExcusedDay => 'פטורה';

  @override
  String get periodLongPressHint =>
      'לחיצה ארוכה על תאריך מסמנת אותו כיום פטור.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'היום יום שישי: התכוננו ל-Jumu\'ah וקראו את Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'תזכורת ליום שישי';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah ו-Surah Al-Kahf, יום שישי ב-10:00';

  @override
  String get azkarMorning => 'Azkar של בוקר';

  @override
  String get azkarEvening => 'Azkar של ערב';

  @override
  String get azkarMorningReminderBody => 'התחילו את היום עם זכירת הבוקר.';

  @override
  String get azkarEveningReminderBody => 'הגיע הזמן לזכירת הערב.';

  @override
  String get azkarReminderSetting => 'תזכורות Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'בוקר 7:00 וערב 17:00';

  @override
  String get islamicRemindersChannel => 'תזכורות אסלאמיות';

  @override
  String get addHomeWidget => 'הוספת ווידג\'ט למסך הבית';

  @override
  String get addHomeWidgetSubtitle => 'התפילה הבאה וספירה לאחור במבט אחד';

  @override
  String get addHomeWidgetUnsupported =>
      'המפעיל שלכם לא יכול להוסיף ווידג\'טים מהאפליקציה. לחצו לחיצה ארוכה על מסך הבית, פתחו ווידג\'טים ובחרו Quran Pro.';

  @override
  String get countdownNotification => 'ספירה לאחור בהתראות';

  @override
  String get countdownNotificationSubtitle =>
      'הצגת התפילה הבאה והזמן שנותר בשורת ההתראות';

  @override
  String get azkarTitle => 'Duas ו-Azkar';

  @override
  String get azkarSubtitle => 'זכירה יומית מתוך Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'חזרה $count×';
  }

  @override
  String get azkarTapToCount => 'הקישו על הכרטיס כדי לספור';

  @override
  String get azkarDone => 'הושלם';

  @override
  String get azkarAllDone => 'הכול הושלם. Allah יקבל ממך.';

  @override
  String get azkarReset => 'התחלה מחדש';

  @override
  String azkarSource(String source) {
    return 'מקור: $source';
  }

  @override
  String get azkarCatMorning => 'בוקר';

  @override
  String get azkarCatEvening => 'ערב';

  @override
  String get azkarCatAfterPrayer => 'אחרי התפילה';

  @override
  String get azkarCatSleep => 'לפני השינה';

  @override
  String get azkarCatWaking => 'בהתעוררות';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'מסגד';

  @override
  String get azkarCatHome => 'יציאה מהבית וכניסה אליו';

  @override
  String get azkarCatFood => 'אכילה';

  @override
  String get azkarCatTravel => 'נסיעה';

  @override
  String get azkarCatDistress => 'חרדה וצער';

  @override
  String get azkarCatForgiveness => 'בקשת סליחה';

  @override
  String get azkarCatPraise => 'שבח ל-Allah';

  @override
  String get widgetPromptTitle => 'זמני תפילה במסך הבית';

  @override
  String get widgetPromptBody =>
      'ראו את התפילה הבאה וספירה לאחור חיה בלי לפתוח את האפליקציה.';

  @override
  String get widgetPromptAdd => 'הוספת ווידג\'ט';

  @override
  String get widgetPromptLater => 'אולי אחר כך';

  @override
  String get khatmTitle => 'מתכנן Khatm';

  @override
  String get khatmSubtitle => 'סיימו את כל ה-Quran לפי לוח זמנים';

  @override
  String get khatmChoosePlan => 'סיום ה-Quran תוך';

  @override
  String khatmDays(int days) {
    return '$days ימים';
  }

  @override
  String get khatmStart => 'התחלת תוכנית';

  @override
  String get khatmToday => 'הקריאה של היום';

  @override
  String khatmPages(int from, int to) {
    return 'עמודים $from – $to';
  }

  @override
  String get khatmMarkDone => 'קראתי את המנה של היום';

  @override
  String get khatmTodayDone => 'המנה של היום הושלמה';

  @override
  String khatmProgress(int page) {
    return '$page / 604 עמודים';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'נותרו $days ימים';
  }

  @override
  String get khatmCurrentPage => 'עמודים שנקראו';

  @override
  String get khatmFinished => 'סיימתם את ה-Quran! Allah יקבל.';

  @override
  String get khatmStartAgain => 'התחלת Khatm חדש';

  @override
  String khatmCompleted(int count) {
    return 'Khatm שהושלמו: $count';
  }

  @override
  String get khatmChangePlan => 'שינוי תוכנית';

  @override
  String get qadaTitle => 'תפילות Qada';

  @override
  String get qadaSubtitle => 'מעקב אחר תפילות שהוחמצו להשלמה';

  @override
  String qadaOwedTotal(int count) {
    return '$count תפילות להשלמה';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count הושלמו';
  }

  @override
  String get qadaMakeUp => 'הושלמה אחת';

  @override
  String get qadaEstimate => 'הוספת ימים שהוחמצו';

  @override
  String get qadaEstimateHint => 'מוסיף אחת מכל תפילה לכל יום';

  @override
  String get qadaDaysField => 'ימים';

  @override
  String get qadaAdd => 'הוספה';

  @override
  String khatmPerDay(int pages) {
    return 'כ-$pages עמודים ביום';
  }

  @override
  String get zakatTitle => 'מחשבון Zakat';

  @override
  String get zakatSubtitle => '2.5% מהחיסכון שמעל ה-nisab';

  @override
  String get zakatAssets => 'מה שבבעלותכם';

  @override
  String get zakatCash => 'מזומן ויתרות בנק';

  @override
  String get zakatGoldGrams => 'זהב (גרמים)';

  @override
  String get zakatSilverGrams => 'כסף (גרמים)';

  @override
  String get zakatInvestments => 'השקעות וסחורה';

  @override
  String get zakatReceivables => 'כסף שחייבים לכם';

  @override
  String get zakatDebts => 'חובות לפירעון מיידי';

  @override
  String get zakatPrices => 'מחירי היום (לגרם)';

  @override
  String get zakatGoldPrice => 'מחיר הזהב';

  @override
  String get zakatSilverPrice => 'מחיר הכסף';

  @override
  String get zakatNisabBasis => 'nisab לפי';

  @override
  String get zakatGoldNisab => 'זהב (85 גרם)';

  @override
  String get zakatSilverNisab => 'כסף (595 גרם)';

  @override
  String get zakatNetWealth => 'הון החייב ב-Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat לתשלום';

  @override
  String get zakatBelowNisab => 'מתחת ל-nisab: אין חובת Zakat.';

  @override
  String get zakatNeedPrice =>
      'הזינו את מחיר הזהב או הכסף כדי לחשב את ה-nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat חלה על הון שהוחזק שנה לפי הירח במלואה. במקרים מיוחדים, התייעצו עם חכם.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar והצומות שלכם';

  @override
  String ramadanDaysUntil(int days) {
    return '$days ימים עד Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'יום $day של Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'סיום Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'עד Iftar';

  @override
  String get ramadanUntilSuhoor => 'עד סיום Suhoor';

  @override
  String get ramadanFastLog => 'הצומות שלי';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total ימי צום';
  }

  @override
  String get ramadanFastHint => 'הקישו על יום כדי לסמן אותו כיום צום.';

  @override
  String get ramadanSuhoorReminder => 'תזכורת Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 דקות לפני Fajr, במהלך Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'הגיע הזמן ל-Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr ב-$time. אכלו ושתו לפני כן.';
  }

  @override
  String get ramadanNeedLocation => 'נדרשים זמני תפילה עבור Suhoor ו-Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua ב-Iftar';

  @override
  String get azkarCatIftar => 'הפסקת הצום';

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
  String get verseOfTheDay => 'Ayah של היום';

  @override
  String get shortcutsNow => 'לעת עתה';

  @override
  String get shortcutKhatmToday => 'קריאת ה-Quran של היום';

  @override
  String get shortcutStartKhatm => 'תכנון Khatm';

  @override
  String get hifzTitle => 'שינון';

  @override
  String get hifzSubtitle => 'חזרו על ה-ayahs עד שייחקקו בזיכרון';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'חזרה על כל ayah';

  @override
  String get hifzRounds => 'חזרה על כל הטווח';

  @override
  String get hifzEndless => 'עד שאעצור';

  @override
  String get hifzHideText => 'הסתרת הטקסט הערבי';

  @override
  String get hifzHideTextHint => 'הקישו על ayah כדי לבדוק את עצמכם';

  @override
  String get hifzStart => 'התחלת שינון';

  @override
  String get hifzStop => 'עצירה';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · סבב $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'מדריך Wudu ו-Salah';

  @override
  String get guideSubtitle => 'צעד אחר צעד';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'עוקב אחר הנוהג הסוני המקובל. חלק מהפרטים שונים בין האסכולות; עשו כפי שלימדו אתכם.';

  @override
  String guideStep(int n) {
    return 'שלב $n';
  }

  @override
  String get wudu1T => 'כוונה ו-Bismillah';

  @override
  String get wudu1B => 'כוונו בלבכם לבצע wudu, ואז אמרו Bismillah.';

  @override
  String get wudu2T => 'שטיפת הידיים';

  @override
  String get wudu2B =>
      'שטפו את שתי הידיים עד פרקי הידיים שלוש פעמים, גם בין האצבעות.';

  @override
  String get wudu3T => 'שטיפת הפה';

  @override
  String get wudu3B => 'קחו מים לפה, סובבו אותם ופלטו, שלוש פעמים.';

  @override
  String get wudu4T => 'שטיפת האף';

  @override
  String get wudu4B =>
      'שאפו מים לאף ביד ימין ונשפו אותם החוצה ביד שמאל, שלוש פעמים.';

  @override
  String get wudu5T => 'שטיפת הפנים';

  @override
  String get wudu5B =>
      'שטפו את כל הפנים, מקו השיער ועד הסנטר ומאוזן לאוזן, שלוש פעמים.';

  @override
  String get wudu6T => 'שטיפת הזרועות';

  @override
  String get wudu6B =>
      'שטפו את הזרוע הימנית מקצות האצבעות ועד המרפק וכולל אותו שלוש פעמים, ואז את השמאלית.';

  @override
  String get wudu7T => 'מריחת הראש';

  @override
  String get wudu7B =>
      'בידיים לחות, העבירו אותן על הראש מלפנים אחורה ובחזרה, פעם אחת.';

  @override
  String get wudu8T => 'מריחת האוזניים';

  @override
  String get wudu8B =>
      'מחו את פנים האוזניים באצבעות המורה ואת גבן באגודלים, פעם אחת.';

  @override
  String get wudu9T => 'שטיפת הרגליים';

  @override
  String get wudu9B =>
      'שטפו את כף הרגל הימנית עד הקרסול וכולל אותו שלוש פעמים, גם בין האצבעות, ואז את השמאלית.';

  @override
  String get wudu10T => 'Dua אחרי ה-wudu';

  @override
  String get wudu10B => 'העידו על האמונה וביקשו מ-Allah שיטהר אתכם.';

  @override
  String get salah1T => 'פנייה לקיבלה';

  @override
  String get salah1B => 'עמדו כשפניכם לקיבלה כשאתם ב-wudu וכוונו בלבכם לתפילה.';

  @override
  String get salah2T => 'תכביר פתיחה';

  @override
  String get salah2B => 'הרימו את הידיים ואמרו Allahu Akbar כדי להתחיל.';

  @override
  String get salah3T => 'עמידה וקריאה';

  @override
  String get salah3B =>
      'הניחו את היד הימנית על השמאלית. קראו את Surah Al-Fatiha, ואז סורה נוספת או כמה ayahs.';

  @override
  String get salah4T => 'הרכנה (rukoo)';

  @override
  String get salah4B =>
      'אמרו Allahu Akbar והתכופפו כשהגב ישר והידיים על הברכיים.';

  @override
  String get salah5T => 'קימה מה-rukoo';

  @override
  String get salah5B =>
      'קומו לעמידה תוך אמירת המשפט הראשון, ואת השני כשאתם זקופים.';

  @override
  String get salah6T => 'השתטחות (sujood)';

  @override
  String get salah6B =>
      'אמרו Allahu Akbar והשתטחו על המצח והאף, שתי כפות הידיים, שתי הברכיים ואצבעות הרגליים.';

  @override
  String get salah7T => 'ישיבה בין ההשתטחויות';

  @override
  String get salah7B =>
      'אמרו Allahu Akbar, שבו לרגע, ואז בצעו sujood שנייה באותו אופן. כך הושלמה rak\'ah אחת.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'אחרי כל rak\'ah שנייה, שבו וקראו את ה-tashahhud.';

  @override
  String get salah9T => 'ברכות על הנביא';

  @override
  String get salah9B =>
      'בישיבה האחרונה, אחרי ה-tashahhud, שלחו ברכות על הנביא ﷺ.';

  @override
  String get salah10T => 'Salam סיום';

  @override
  String get salah10B =>
      'סובבו את הפנים ימינה ואז שמאלה, ואמרו בכל פעם As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Rak\'ahs חובה: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer הושלמה';
  }

  @override
  String get prayerDoneAccept => 'שאללה יקבל את תפילתך';

  @override
  String prayerDoneToday(int count) {
    return 'היום: $count/5 תפילות';
  }

  @override
  String get prayerDoneAllFive => 'כל חמש התפילות הושלמו היום!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count חסנאת';
  }

  @override
  String get prayerDoneContinue => 'המשך';

  @override
  String get prayerDoneDouble => 'x2 · צפה בפרסומת';

  @override
  String get prayerDoneDoubled => 'הוכפל!';

  @override
  String get alarmStop => 'עצור';

  @override
  String get alarmSwipeHint => 'החלק למעלה או למטה כדי לעצור';

  @override
  String get alarmOpenApp => 'פתח אפליקציה';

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
  String get splashAdsNotice => 'פעולה זו עשויה לכלול פרסומות';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'אחרי $fajr ואחרי $asr';
  }

  @override
  String get azkarDoneToday => 'הושלם להיום';

  @override
  String get skinsTitle => 'ערכות נושא';

  @override
  String get skinsSettingsSubtitle => 'ערכות נושא ללוח והחרוזים של התסבי';

  @override
  String get skinsTabApp => 'ערכת נושא';

  @override
  String get skinsTabBeads => 'חרוזי תסבי';

  @override
  String get skinEmerald => 'אזמרגד';

  @override
  String get skinEmeraldDesc => 'אזמרגד עמוק עם זהב עדין';

  @override
  String get skinDesert => 'דמדומי מדבר';

  @override
  String get skinDesertDesc => 'חול חם, אור ענבר, דיונות';

  @override
  String get skinMedina => 'לילה במדינה';

  @override
  String get skinMedinaDesc => 'כחול-אינדיגו של חצות, סהר וכוכבים';

  @override
  String get skinAndalus => 'אודם אנדלוס';

  @override
  String get skinAndalusDesc => 'בורדו וזהב ורוד תחת קשתות פרסה';

  @override
  String get skinIsfahan => 'אריחי איספהאן';

  @override
  String get skinIsfahanDesc => 'אריחי טורקיז עם כוכבים בני שמונה קצוות';

  @override
  String get skinAmethyst => 'אמטיסט';

  @override
  String get skinAmethystDesc => 'לילה סגול עם עיגולים שזורים';

  @override
  String get skinOnyxGold => 'אוניקס וזהב';

  @override
  String get skinOnyxGoldDesc => 'שחור עמוק, סבכת זהב טהור ומסגרת';

  @override
  String get skinRamadan => 'לילה של רמדאן';

  @override
  String get skinRamadanDesc => 'כחול מלכותי, פנסי זהב, כיפות וסהר';

  @override
  String get beadWood => 'עץ עוּד';

  @override
  String get beadJade => 'ירקן ירוק';

  @override
  String get beadOnyx => 'אוניקס שחור';

  @override
  String get beadLapis => 'לאפיס לזולי';

  @override
  String get beadCarnelian => 'קרנליאן אדום';

  @override
  String get beadPearl => 'פנינה';

  @override
  String get beadAmethyst => 'אמטיסט';

  @override
  String get beadTurquoise => 'טורקיז';

  @override
  String get beadTigersEye => 'עין הנמר';

  @override
  String get beadGolden => 'פיליגרן זהוב';

  @override
  String get skinInUse => 'בשימוש';

  @override
  String get skinApply => 'החל';

  @override
  String get skinFree => 'חינם';

  @override
  String get skinLocked => 'נעול';

  @override
  String skinUnlockHasanat(String count) {
    return 'הגיעו ל-$count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'הגיעו ל-$count ד\'כר';
  }

  @override
  String get skinWatchAd => 'צפו בפרסומת: נסו ל-3 ימים';

  @override
  String get skinPremiumOnly => 'Premium בלבד';

  @override
  String get skinGetPremium => 'פתחו לתמיד עם Premium';

  @override
  String get skinAdNotReady => 'הפרסומת עדיין לא מוכנה. נסו שוב בעוד רגע.';

  @override
  String skinUnlockedToast(String name) {
    return '$name נפתח!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'ה-Hasanat שלכם: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'הד\'כר שלכם: $count';
  }

  @override
  String get skinChooseBeads => 'בחירת חרוזים';

  @override
  String skinTrialLeft(String time) {
    return 'תקופת ניסיון · נותרו $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name נפתח ל-3 ימים';
  }

  @override
  String get skinRamadanFreeHint => 'חינם בכל רמדאן';

  @override
  String get skinsTabFrames => 'מסגרות';

  @override
  String get frameHint => 'מסגרת סביב כותרת הסורה. הכול חינם.';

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
  String get frameNone => 'ללא מסגרת';

  @override
  String get frameCartouche => 'קרטוש';

  @override
  String get frameClassic => 'זהב קלאסי';

  @override
  String get frameMihrab => 'קשת מחראב';

  @override
  String get frameOttoman => 'עות\'מאני';

  @override
  String get frameStar => 'קצוות כוכב';

  @override
  String get frameVine => 'גלילי גפן';

  @override
  String get frameBeads => 'גבול פנינים';

  @override
  String get frameRoyal => 'כתר מלכותי';

  @override
  String get notificationPermissionNeeded =>
      'אפשרו התראות בהגדרות כדי לקבל תזכורת זו.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'ערכות נושא וחרוזים חדשים: נסו את כולם בחינם למשך 7 ימים. נותרו $time';
  }

  @override
  String get newBadge => 'חדש';

  @override
  String get iapSuccessTitle => 'הרכישה הושלמה';

  @override
  String iapSuccessBody(String product) {
    return '$product שלך עכשיו. תודה על התמיכה באפליקציה!';
  }

  @override
  String get iapRestoredTitle => 'הרכישה שוחזרה';

  @override
  String iapRestoredBody(String product) {
    return '$product פעיל שוב במכשיר זה.';
  }

  @override
  String get iapFailedTitle => 'הרכישה לא הושלמה';

  @override
  String get iapFailedBody =>
      'לא חויבת. בדוק את החיבור ואת אמצעי התשלום ונסה שוב.';

  @override
  String get iapUnlockSkins => 'כל ערכות הנושא וחרוזי התסביח נפתחו';

  @override
  String get iapChooseTheme => 'בחר ערכת נושא';

  @override
  String get hifzGuide =>
      'הקישו כאן לשינון: חזרו על הפסוקים והסתירו את הטקסט כדי לבחון את עצמכם';

  @override
  String get gotIt => 'הבנתי';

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
  String get alarmVibrateOnly => 'רטט בלבד לתפילה זו';

  @override
  String get prayerAlertQuestion => 'איך להתריע על זמני התפילה?';

  @override
  String get prayerAlertAdhan => 'אזאן';

  @override
  String get prayerAlertChangeLater => 'אפשר לשנות זאת לכל תפילה במסך הבית.';

  @override
  String get inviteFriends => 'הזמנת חברים';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'קבלו $points נקודות בכל יום שבו אתם מזמינים';
  }

  @override
  String get inviteSheetTitle => 'הזמינו חברים, צברו נקודות';

  @override
  String get inviteRewardYou => 'אתם, פעם ביום';

  @override
  String get inviteRewardFriend => 'החבר שלכם, כשהוא מתקין';

  @override
  String get inviteDoneToday => 'התקבל היום, חזרו מחר';

  @override
  String get inviteSheetBody =>
      'שתפו את Quran Pro כדי שהחברים שלכם לא יחמיצו אף תפילה. נקודות פותחות ערכות נושא וחרוזי תסביח.';

  @override
  String get inviteShareButton => 'שיתוף קישור הזמנה';

  @override
  String inviteShareMessage(int points, String link) {
    return 'אסלאם עליכום! אני משתמש ב-Quran Pro לזמני תפילה עם אד\'אן, קיבלה והקוראן. התקינו דרך הקישור שלי וקבלו $points נקודות בחינם: $link';
  }

  @override
  String get inviteWelcomeTitle => 'מתנת קבלת פנים מחבר';

  @override
  String get pointsTaskInvite => 'הזמנת חבר';

  @override
  String get appNewsSetting => 'חדשות האפליקציה';

  @override
  String get appNewsSettingSubtitle => 'עדכוני אפליקציה ותזכורות מדי פעם';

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
