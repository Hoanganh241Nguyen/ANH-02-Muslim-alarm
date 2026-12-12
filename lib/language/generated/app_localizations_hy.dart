// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get week => 'Շաբաթ';

  @override
  String get month => 'Ամիս';

  @override
  String get lifetime => 'Ողջ ժամանակը';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ընդմիջեք ձեր գործը և ժամանակ հատկացրեք Ալլահին։';

  @override
  String get prayerAlarmDefaultName => 'Աղոթք';

  @override
  String productUnavailable(Object id) {
    return '$id ապրանքը հասանելի չէ գնման համար։';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId-ի գնումը հաջողվեց!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId-ի գնումը վերականգնվեց!';
  }

  @override
  String daysCount(Object count) {
    return '$count օր';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ՄՈՏԱԿԱ՝ $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Հեռավորությունը մինչև Մեքքա՝ $distance կմ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Հիշեցնել $minutes րոպեից';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName աղոթքի ժամն է';
  }

  @override
  String roundValue(Object round) {
    return 'Շրջան՝ $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Ընտրվեց $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Ջուզ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Էջ $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Հիզբ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName՝ այա $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count այա';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Այահ №: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current՝ $total Այահից';
  }

  @override
  String get selectSurah => 'Ընտրել Սուրա';

  @override
  String get meccan => 'ՄԵԿԿԱԿԱՆ';

  @override
  String get medinan => 'ՄԵԴԻՆԱԿԱՆ';

  @override
  String levelNumber(Object level) {
    return 'ՄԱԿԱՐԴԱԿ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Ալ-Բաքարա սուրա 2:238)';

  @override
  String get text1juz => '1 ջուզ';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 էջ';

  @override
  String get text100dhikr => '100 զիկր';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 էջ';

  @override
  String get text28cclearsky => '28°C - Պարզ երկինք';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 էջ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Հավելվածի մասին';

  @override
  String get aboutQuranPro => 'Quran Pro-ի մասին';

  @override
  String get activity => 'Ակտիվություն';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Գովազդը բեռնվում է։ Խնդրում ենք շուտով նորից փորձել։';

  @override
  String get addCustomDhikr => 'Ավելացնել սեփական զիկր';

  @override
  String get addCustomDhikr2 => 'Ավելացնել Սեփական Զիկր';

  @override
  String get addDhikr => 'Ավելացնել զիկր';

  @override
  String get adjustPosition => 'ԿԱՐԳԱՎՈՐԵԼ ԴԻՐՔԸ';

  @override
  String get afternoon => 'ԿԵՍՕՐԻՑ ՀԵՏՈ';

  @override
  String get alMasjidAlHaram => 'Ալ-Մասջիդ ալ-Հարամ';

  @override
  String get alhamdulillahiRabbilAlamin => 'Ալհամդուլիլլահի Ռաբբիլ Ալամին';

  @override
  String get alignedToQibla => 'ՈՒՂՂՎԱԾ Է ԴԵՊԻ ԿԻԲԼԱ';

  @override
  String get allPraiseIsDueToAllah => 'Ամբողջ գովքը Ալլահինն է';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Բոլոր պրեմիում հնարավորությունները զեղչված գնով';

  @override
  String get allInOneQuranApp => 'Ամեն ինչ մեկ Ղուրան հավելվածում';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Ալլահը բավական է ինձ համար, Նրանից բացի աստվածություն չկա';

  @override
  String get allahIsTheGreatest => 'Ալլահն ամենամեծն է';

  @override
  String get allahuAkbar => 'Ալլահու Աքբար';

  @override
  String get allahummaSalliAlaMuhammad => 'Ալլահումմա սալլի ալա Մուհամմադ';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Թույլատրեք տեղորոշումը կամ սեղմեք «Կրկնել»՝ պահեստային ժամանակացույցն օգտագործելու համար։';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Թույլատրեք ծանուցումները՝ աղոթքի ժամերն ու ամենօրյա հիշեցումները ստանալու համար։';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Թույլատրել հավելվածին աշխատել ֆոնային ռեժիմում';

  @override
  String get app => 'Հավելված';

  @override
  String get arabic => 'Արաբերեն';

  @override
  String get asr => 'Ասր';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Աուզու բիլլահի մին աշ-շայթանիր ռաջիմ';

  @override
  String get avg => 'Միջին';

  @override
  String get ayah => 'Այա';

  @override
  String get batteryOptimization => 'Մարտկոցի օպտիմալացում';

  @override
  String get beautifulWidgets => 'Գեղեցիկ վիջեթներ';

  @override
  String get bestValue => 'ԼԱՎԱԳՈՒՅՆ ԱՌԱՋԱՐԿ';

  @override
  String get blackOnyx => 'Սև օնիքս';

  @override
  String get bookmarks => 'Էջանիշեր';

  @override
  String get brightIvoryInterface => 'Պայծառ փղոսկրյա միջերես';

  @override
  String get calculatingDistance => 'Հեռավորությունը հաշվարկվում է...';

  @override
  String get calibrateYourDirection => 'Ճշգրտեք ձեր ուղղությունը';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get change => 'Փոխել';

  @override
  String get changeTasbihMode => 'Փոխե՞լ թասբիհի ռեժիմը';

  @override
  String get chooseDhikr => 'Ընտրեք զիկրը';

  @override
  String get chooseDisplayLanguage => 'Ընտրեք ցուցադրման լեզուն';

  @override
  String get chooseTheme => 'Ընտրել թեման';

  @override
  String get chooseYourPreferredLanguage => 'Ընտրեք ձեր նախընտրած լեզուն';

  @override
  String get clickOrSwipeToCount => 'Հաշվելու համար սեղմեք կամ սահեցրեք';

  @override
  String get close => 'Փակել';

  @override
  String get closeCustomGoal => 'Փակել սեփական նպատակը';

  @override
  String get completeAtLeast33Dhikr => 'Կատարեք առնվազն 33 զիկր';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Կապեք ձեր սիրտը Սուրբ Ղուրանի հետ։';

  @override
  String get continueReading => 'Շարունակել ընթերցումը';

  @override
  String get countsPerRound => 'Հաշվարկների քանակը շրջանում';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Համալրեք ձեր հավաքածուն վարպետորեն մշակված հոգևոր քարերով։';

  @override
  String get current => 'ԸՆԹԱՑԻԿ';

  @override
  String get current2 => 'Ընթացիկ';

  @override
  String get currentLocationToMecca => 'Ընթացիկ դիրքից մինչև Մեքքա';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Ընթացիկ առաջընթացը կզրոյացվի նոր ռեժիմի համար։';

  @override
  String get currentStreak => 'Ընթացիկ շարք';

  @override
  String get custom => 'Սեփական';

  @override
  String get customDhikr => 'Սեփական զիկր';

  @override
  String get customGoal => 'Սեփական նպատակ';

  @override
  String get customPrayerSounds => 'Աղոթքի սեփական ձայներ';

  @override
  String get dailyGoal => 'Օրական նպատակ';

  @override
  String get dailyQuests => 'Օրական առաջադրանքներ';

  @override
  String get dailyQuranReminder => 'Ղուրանի ամենօրյա հիշեցում';

  @override
  String get dailyReminders => 'Ամենօրյա հիշեցումներ';

  @override
  String get dailyTasbih => 'Օրական թասբիհ';

  @override
  String get dark => 'Մուգ';

  @override
  String get dawn => 'ԱՐՇԱԼՈՒՅՍ';

  @override
  String get debug => 'Վրիպազերծում';

  @override
  String get dhikr => 'Զիկր';

  @override
  String get dhikrActivity => 'Զիկրի ակտիվություն';

  @override
  String get dhuAlHijjah => 'Զու ալ-Հիջջա';

  @override
  String get dhuAlQadah => 'Զու ալ-Քադա';

  @override
  String get dhuhr => 'Զուհր';

  @override
  String get direction => 'ՈՒՂՂՈՒԹՅՈՒՆ';

  @override
  String get disableBatteryOptimization => 'Անջատել մարտկոցի օպտիմալացումը';

  @override
  String get disableOptimization => 'ԱՆՋԱՏԵԼ ՕՊՏԻՄԱԼԱՑՈՒՄԸ';

  @override
  String get distance => 'ՀԵՌԱՎՈՐՈՒԹՅՈՒՆ';

  @override
  String get e => 'Ար';

  @override
  String get eGHasbunallah => 'օր. ՀասբունԱլլահ';

  @override
  String get east => 'Արևելք';

  @override
  String get enableAutoStart => 'Միացնել ավտոմատ մեկնարկը';

  @override
  String get enableNotifications => 'Միացնել ծանուցումները';

  @override
  String get notificationsEnabled => 'Ծանուցումները միացված են';

  @override
  String get enableReminders => 'Միացնել հիշեցումները';

  @override
  String get english => 'Անգլերեն';

  @override
  String get enterYourName => 'Մուտքագրեք ձեր անունը';

  @override
  String get equipped => 'ԿԻՐԱՌՎԱԾ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Ամեն ինչ՝ Ղուրանի ավելի լավ փորձառության համար։';

  @override
  String get fajr => 'Ֆաջր';

  @override
  String get feedback => 'Հետադարձ կապ';

  @override
  String get first => 'Առաջին';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Առավել ճշգրիտ արդյունքի համար հեռախոսը պահեք հորիզոնական և հեռու մագնիսական առարկաներից։';

  @override
  String get free => 'Անվճար';

  @override
  String get fullBundle => 'Ամբողջական փաթեթ';

  @override
  String get getAnAdFreeExperienceForever => 'Ընդմիշտ ազատվեք գովազդից';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Ստացեք հիշեցումներ՝ ընթերցելու և հետևողական մնալու համար։';

  @override
  String get getStarted => 'Սկսել';

  @override
  String get gloryAndPraiseBeToAllah => 'Փառք և գովք Ալլահին';

  @override
  String get gloryBeToAllah => 'Փառք Ալլահին';

  @override
  String get gloryBeToAllahTheMagnificent => 'Փառք Ալլահին՝ Մեծագույնին';

  @override
  String get goToHome => 'Անցնել գլխավոր էջ';

  @override
  String get goldenEngraved => 'Ոսկե փորագրված';

  @override
  String get greenJade => 'Կանաչ նեֆրիտ';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Հանոյ, Վիետնամ';

  @override
  String get haptic => 'Թրթռում';

  @override
  String get hasanatHub => 'Հասանաթի կենտրոն';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Հասբիյալլահու լա իլահա իլլա Հուվա';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Գլխավոր';

  @override
  String get howYourDataIsHandled => 'Ինչպես են մշակվում ձեր տվյալները';

  @override
  String get iSeekForgivenessFromAllah => 'Ներում եմ հայցում Ալլահից';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Ապավինում եմ Ալլահին անիծյալ սատանայից';

  @override
  String get immediateAlerts => 'Անհապաղ ծանուցումներ';

  @override
  String get inTheNameOfAllah => 'Ալլահի անունով';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Արդարև, մենք Ալլահինն ենք և Նրան ենք վերադառնալու';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Իննա լիլլահի վա իննա իլայհի ռաջիուն';

  @override
  String get isha => 'Իշա';

  @override
  String get jumadaAlAwwal => 'Ջումադա ալ-Ավվալ';

  @override
  String get jumadaAlThani => 'Ջումադա ալ-Թանի';

  @override
  String get juz => 'ՋՈՒԶ';

  @override
  String get juz2 => 'Ջուզ';

  @override
  String get keepAdhanAlarmsReliable =>
      'Ապահովեք ազանի ազդանշանների հուսալիությունը';

  @override
  String get keepItUpYouReDoingGreat => 'Շարունակեք այդպես! Դուք հիանալի եք։';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Աղոթքի կանչերը հուսալի կմնան նույնիսկ երբ հավելվածը փակ է։';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Լա հաուլա վա լա քուվվաթա իլլա բիլլահ';

  @override
  String get laIlahaIllallah => 'Լա իլահա իլլալլահ';

  @override
  String get language => 'Լեզու';

  @override
  String get lapisLazuli => 'Լազուրիտ';

  @override
  String get last7Days => 'Վերջին 7 օրը';

  @override
  String get later => 'ԱՎԵԼԻ ՈՒՇ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Սկսենք ձեր գեղեցիկ ճանապարհորդությունը Ղուրանի հետ։';

  @override
  String get letSPersonalizeYourExperience =>
      'Անհատականացնենք\nձեր փորձառությունը';

  @override
  String get light => 'Բաց';

  @override
  String get lightMode => 'Բաց ռեժիմ';

  @override
  String get listenToOrReadAnyAyahToday => 'Այսօր լսեք կամ կարդացեք որևէ այա';

  @override
  String get locating => 'Տեղորոշում...';

  @override
  String get location => 'Տեղադրություն';

  @override
  String get locationPermissionsAreDenied =>
      'Տեղորոշման թույլտվությունը մերժված է';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Տեղորոշման թույլտվությունը մշտապես մերժված է։';

  @override
  String get locationServicesAreDisabled =>
      'Տեղորոշման ծառայություններն անջատված են։';

  @override
  String get longestStreak => 'Ամենաերկար շարք';

  @override
  String get maghrib => 'Մաղրիբ';

  @override
  String get maybeLater => 'Միգուցե ավելի ուշ';

  @override
  String get meccaSaudiArabia => 'Մեքքա, Սաուդյան Արաբիա';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Տեր իմ, ներիր և ողորմիր';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Տեր իմ, ես կարիք ունեմ այն բարիքի, որ Դու իջեցնում ես';

  @override
  String get myLordIncreaseMeInKnowledge => 'Տեր իմ, ավելացրու իմ գիտելիքը';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Տեր իմ, դյուրին դարձրու և մի դժվարացրու';

  @override
  String get n => 'Հս';

  @override
  String get nameOptional => 'Անուն (ըստ ցանկության)';

  @override
  String get next => 'Հաջորդ';

  @override
  String get nextDhikr => 'Հաջորդ զիկրը';

  @override
  String get nextPrayer => 'ՀԱՋՈՐԴ ԱՂՈԹՔԸ';

  @override
  String get night => 'ԳԻՇԵՐ';

  @override
  String get nightEmeraldInterface => 'Գիշերային զմրուխտե միջերես';

  @override
  String get noBookmarksYet => 'Դեռ էջանիշեր չկան';

  @override
  String get noon => 'ԿԵՍՕՐ';

  @override
  String get north => 'Հյուսիս';

  @override
  String get northeast => 'Հյուսիս-արևելք';

  @override
  String get northwest => 'Հյուսիս-արևմուտք';

  @override
  String get notificationsAlarm => 'Ծանուցումներ և ազդանշան';

  @override
  String get notificationsForPrayerTimes => 'Ծանուցումներ աղոթքի ժամերի մասին';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'Ով Ալլահ, օրհնիր Մուհամմադին';

  @override
  String get oEverLivingOSustainer => 'Ով Հավերժ Կենդանի, ով Ամենապահ';

  @override
  String get openAutoStart => 'ԲԱՑԵԼ ԱՎՏՈՄԱՏ ՄԵԿՆԱՐԿԸ';

  @override
  String get optimizeAdhanPerformance => 'Օպտիմալացնել ազանի աշխատանքը';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Տեր մեր, բարիք շնորհիր մեզ այս աշխարհում';

  @override
  String get page => 'ԷՋ';

  @override
  String get pearl => 'Մարգարիտ';

  @override
  String get personalizeYourAdhanNotifications =>
      'Անհատականացրեք ազանի ծանուցումները';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Գովք Ալլահին՝ աշխարհների Տիրոջը';

  @override
  String get prayerAlarms => 'Աղոթքի ազդանշաններ';

  @override
  String get prayerSchedule => 'Աղոթքի ժամանակացույց';

  @override
  String get prayerTimeNotifications => 'Աղոթքի ժամի ծանուցումներ';

  @override
  String get prayerTimesAreLoading => 'Աղոթքի ժամերը բեռնվում են';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Աղոթքի ժամեր, կիբլա, Ղուրանի ընթերցում և թասբիհ՝ մեկ ամենօրյա ուղեկցի մեջ։';

  @override
  String get prayerQuranQibla => 'ԱՂՈԹՔ • ՂՈՒՐԱՆ • ԿԻԲԼԱ';

  @override
  String get premiumThemes => 'Պրեմիում թեմաներ';

  @override
  String get preparingYourSpiritualJourney =>
      'Պատրաստվում է ձեր հոգևոր ճանապարհորդությունը...';

  @override
  String get previousDhikr => 'Նախորդ զիկրը';

  @override
  String get privacyChoices => 'Գաղտնիության ընտրություններ';

  @override
  String get privacyPolicy => 'Գաղտնիության քաղաքականություն';

  @override
  String get qibla => 'Կիբլա';

  @override
  String get qiblaFinder => 'Կիբլայի որոնիչ';

  @override
  String get qiblaMap => 'Քիբլայի քարտեզ';

  @override
  String get quran => 'Ղուրան';

  @override
  String get quranPlayback => 'Ղուրանի նվագարկում';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro-ն միավորում է աղոթքի ժամերը, կիբլան, Ղուրանի ընթերցումը և թասբիհը մեկ պարզ ամենօրյա ուղեկցի մեջ։';

  @override
  String get quranProPreferences => 'Quran Pro-ի կարգավորումներ';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro-ն ծանոթացման և առաջընթացի կարգավորումները պահում է այս սարքում։ Կայունությունն ու որակը բարելավելու համար կարող է օգտագործվել վերլուծություն։';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro-ն ձեր թասբիհի առաջընթացը պահում է այս սարքում։ Հավելվածի կայունությունն ու արտադրանքի որակը բարելավելու համար կարող է օգտագործվել վերլուծություն։';

  @override
  String get quranRecitation => 'Ղուրանի ընթերցանություն';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Ռաբբանա աթինա ֆիդ-դունյա հասանա';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Ռաբբի իննի լիմա անզալթա իլայյա մին խայրին ֆաքիր';

  @override
  String get rabbiYassirWaLaTuassir => 'Ռաբբի յասսիր վա լա թուասսիր';

  @override
  String get rabbiZidniIlma => 'Ռաբբի զիդնի իլմա';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Ռաբբիղֆիր վարհամ վա անթա խայրուր ռահիմին';

  @override
  String get rabiAlAwwal => 'Ռաբի ալ-Ավվալ';

  @override
  String get rabiAlThani => 'Ռաբի ալ-Թանի';

  @override
  String get rateApp => 'Գնահատել հավելվածը';

  @override
  String get rateQuranPro => 'Գնահատել Quran Pro-ն';

  @override
  String get readListen => 'Կարդալ և լսել';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Կարդացեք Ղուրանը գեղեցիկ ընթերցումներով։';

  @override
  String get recent => 'Վերջինները';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Խորհուրդ է տրվում Xiaomi, Oppo, Vivo և Huawei սարքերի համար';

  @override
  String get redCarnelian => 'Կարմիր սարդիոն';

  @override
  String get remindMeAt => 'Հիշեցնել ժամը';

  @override
  String get removeAds => 'Հեռացնել գովազդը';

  @override
  String get requestingLocationPermission =>
      'Հայցվում է տեղորոշման թույլտվություն...';

  @override
  String get reset => 'Զրոյացնել';

  @override
  String get retry => 'Կրկնել';

  @override
  String get returnToCompass => 'Վերադառնալ կողմնացույցին';

  @override
  String get s => 'Հվ';

  @override
  String get save => 'Պահպանել';

  @override
  String get saveGoal => 'Պահպանել նպատակը';

  @override
  String get searchSurahNumberArabic => 'Որոնել սուրա, համար, արաբերեն...';

  @override
  String get searchSurah => 'Որոնել սուրա...';

  @override
  String get selectLanguage => 'Ընտրել լեզուն';

  @override
  String get selectTheThemeYouLike => 'Ընտրեք ձեր նախընտրած թեման';

  @override
  String get selectYourBead => 'Ընտրեք ձեր հատիկը';

  @override
  String get shop => 'Խանութ';

  @override
  String get shopCustomization => 'Խանութ և անհատականացում';

  @override
  String get sound => 'Ձայն';

  @override
  String get south => 'Հարավ';

  @override
  String get southeast => 'Հարավ-արևելք';

  @override
  String get southwest => 'Հարավ-արևմուտք';

  @override
  String get specialOccasionsAndMore => 'Հատուկ առիթներ և ավելին';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Խանութի գնահատականը կմիացվի, երբ պաշտոնական էջը պատրաստ լինի։';

  @override
  String get subhanallahiWaBihamdihi => 'Սուբհանալլահի վա բիհամդիհի';

  @override
  String get subhanallahilAzim => 'Սուբհանալլահիլ Ազիմ';

  @override
  String get sunset => 'ՄԱՅՐԱՄՈՒՏ';

  @override
  String get supportQuranProOnTheStore => 'Աջակցեք Quran Pro-ին խանութում';

  @override
  String get surah => 'Սուրա';

  @override
  String get tasbih => 'Թասբիհ';

  @override
  String get tasbihSettings => 'Թասբիհի կարգավորումներ';

  @override
  String get tellUsWhatToImprove => 'Ասեք մեզ՝ ինչ բարելավել';

  @override
  String get termsOfUse => 'Օգտագործման պայմաններ';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Շնորհակալություն Quran Pro-ից օգտվելու համար։ Խանութի գնահատականը կմիացվի, երբ պաշտոնական էջը պատրաստ լինի։';

  @override
  String get thereIsNoDeityExceptAllah => 'Ալլահից բացի աստվածություն չկա';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Չկա զորություն և ուժ, բացի Ալլահից';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Սա օգնում է անհատականացնել հիշեցումները և հետևել ձեր առաջընթացին։';

  @override
  String get tigerSEye => 'Վագրի աչք';

  @override
  String get today => 'Այսօր';

  @override
  String get total => 'Ընդամենը';

  @override
  String get totalHasanat => 'ԸՆԴՀԱՆՈՒՐ ՀԱՍԱՆԱԹ';

  @override
  String get trackProgress => 'Հետևել առաջընթացին';

  @override
  String get trackYourReadingAndAchievements =>
      'Հետևեք ձեր ընթերցումներին և ձեռքբերումներին։';

  @override
  String get tryAgain => 'Կրկին փորձել';

  @override
  String get undo => 'Հետարկել';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Բացեք հավելվածի բոլոր թեմաներն ու անհատականացումները';

  @override
  String get usageGuidelines => 'Օգտագործման ուղեցույց';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Օգտագործեք Quran Pro-ն հարգանքով՝ անձնական երկրպագության, ուսուցման և ամենօրյա իսլամական սովորույթների համար։';

  @override
  String get viewAll => 'Տեսնել բոլորը';

  @override
  String get w => 'Ամ';

  @override
  String get welcome => 'Բարի գալուստ';

  @override
  String get west => 'Արևմուտք';

  @override
  String get yaHayyuYaQayyum => 'Յա Հայյու Յա Քայյում';

  @override
  String get youReAllSet => 'Ամեն ինչ պատրաստ է!';

  @override
  String get yourProgress => 'Ձեր առաջընթացը';

  @override
  String get continueLabel => 'Շարունակել';

  @override
  String get amethyst => 'Ամեթիստ';

  @override
  String get indonesian => 'Ինդոնեզերեն';

  @override
  String get turkish => 'Թուրքերեն';

  @override
  String get vietnamese => 'Վիետնամերեն';

  @override
  String get turquoise => 'Փիրուզ';

  @override
  String get wood => 'Փայտ';

  @override
  String get left => 'մնաց';

  @override
  String get stayInspiredOnYourHomeScreen => 'Ոգեշնչվեք ձեր գլխավոր էկրանին։';

  @override
  String get settings => 'Կարգավորումներ';

  @override
  String get rounds => 'Շրջաններ';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Աղոթքի հիշեցումներ և լիաէկրան զարթուցիչ';

  @override
  String get holyMessage => 'Օրվա հիշեցում';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Հավելվածի բոլոր կարգավորումները մեկ տեղում';

  @override
  String get aboutQuranProDescription =>
      'Աղոթքի ժամեր, Քիբլա, Quran-ի ընթերցում և Թասբիհ՝ մեկ օրական ուղեկցի մեջ։';

  @override
  String get feedbackDescription =>
      'Ուղարկեք ձեր կարծիքը support@quranpro.app հասցեով։ Ձեր առաջարկները օգնում են բարելավել Աղոթքը, Quran-ը, Քիբլան և Թասբիհը։';

  @override
  String get stopAudio => 'Կանգնեցնել ձայնը';

  @override
  String get previousAyah => 'Նախորդ այահ';

  @override
  String get nextAyah => 'Հաջորդ այահ';

  @override
  String get reminderRing => 'Ձայնը միացված է';

  @override
  String get reminderVibrate => 'Միայն թրթռոց';

  @override
  String get reminderSilent => 'Անջատված';

  @override
  String get darkMode => 'Մութ ռեժիմ';

  @override
  String get unlimited => 'Անսահման';

  @override
  String get skip => 'Բաց թողնել';

  @override
  String get productUnavailableFriendly =>
      'Այս ապրանքը այժմ հասանելի չէ։ Խնդրում ենք փորձել ավելի ուշ։';

  @override
  String get restorePurchases => 'Վերականգնել գնումները';

  @override
  String get calibratingCompass => 'Չափաբերում… շարժեք հեռախոսը 8 թվի ձևով';

  @override
  String get estimatedLocation => 'Մոտավոր տեղադրություն';

  @override
  String get exploreMore => 'Բացահայտել';

  @override
  String get dailyToolkit => 'Ամենօրյա իսլամական գործիքներ';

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
  String get namesOfAllah => 'Ալլահի 99 անունները';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Որոնել անուններ կամ իմաստներ';

  @override
  String get noNamesFound => 'Անուններ չեն գտնվել';

  @override
  String get islamicCalendar => 'Իսլամական օրացույց';

  @override
  String get hijriCalendarSubtitle =>
      'Hijri ամսաթվեր և իսլամական իրադարձություններ';

  @override
  String get upcomingIslamicEvents => 'Առաջիկա իրադարձություններ';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count օրից',
      one: 'Վաղը',
      zero: 'Այսօր',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Իսլամական Նոր տարի';

  @override
  String get eventAshura => 'Աշուրայի օրը';

  @override
  String get eventMawlid => 'Մավլիդ ան-Նաբի';

  @override
  String get eventIsraMiraj => 'Իսրա և Միրաջ';

  @override
  String get eventMidShaban => 'Շաբանի կեսը';

  @override
  String get eventRamadanStart => 'Ramadan-ի սկիզբ';

  @override
  String get eventLaylatAlQadr => 'Լայլաթ ալ-Քադր';

  @override
  String get eventEidAlFitr => 'Իդ ալ-Ֆիտր';

  @override
  String get eventArafah => 'Արաֆայի օրը';

  @override
  String get eventEidAlAdha => 'Իդ ալ-Ադհա';

  @override
  String get hijriDateNote =>
      'Hijri ամսաթվերը հաշվարկված են (Ումմ ալ-Քուրա) և կարող են մեկ օրով տարբերվել տեղական նորալուսնի դիտարկումից։';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Ձեզանից լավագույնները նրանք են, ովքեր ունեն լավագույն վարքն ու բնավորությունը։ (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Ալլահը չի նայում ձեր տեսքին և ունեցվածքին, այլ նայում է ձեր սրտերին և գործերին։ (Muslim)';

  @override
  String get holyMessageText3 =>
      'Ալլահին ամենասիրելի գործերը ամենահետևողականներն են, թեկուզ փոքր լինեն։ (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Բարությունը հավատքի նշան է, և ով բարի չէ, հավատք չունի։ (Muslim)';

  @override
  String get holyMessageText5 => 'Բարի խոսք ասա կամ լռիր։ (Bukhari)';

  @override
  String get aboutTagline =>
      'Ձեր օրական ուղեկիցը աղոթքի, Quran-ի և Ալլահին հիշատակելու համար։';

  @override
  String get aboutFeaturesTitle => 'Ինչ կա ներսում';

  @override
  String get aboutFeaturePrayerTitle => 'Աղոթքի ժամեր և Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Ճշգրիտ ժամեր ձեր վայրի համար՝ լիաէկրան Adhan զարթուցիչներով։';

  @override
  String get aboutFeatureQiblaTitle => 'Քիբլայի ուղղություն';

  @override
  String get aboutFeatureQiblaBody =>
      'Կողմնացույց, որը ցույց է տալիս Քաաբայի ուղղությունը ցանկացած տեղից։';

  @override
  String get aboutFeatureQuranTitle => 'Կարդալ Quran-ը';

  @override
  String get aboutFeatureQuranBody =>
      'Բոլոր 114 սուրաները՝ էջանիշերով, որպեսզի շարունակեք այնտեղից, որտեղ կանգ եք առել։';

  @override
  String get aboutFeatureTasbihTitle => 'Թվային Թասբիհ';

  @override
  String get aboutFeatureTasbihBody => 'Հաշվեք ձեր dhikr-ը մեկ հպումով։';

  @override
  String get aboutFeatureNamesTitle => '99 անուն և իսլամական օրացույց';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri ամսաթվեր և իսլամական տոներ։';

  @override
  String get aboutFeatureReminderTitle => 'Օրական հիշեցումներ և շարքեր';

  @override
  String get aboutFeatureReminderBody =>
      'Ամեն օր մեկ հադիս և շարքեր, որոնք օգնում են հետևողական մնալ։';

  @override
  String get prayerTracker => 'Աղոթքի հետագծում';

  @override
  String get prayerTrackerSubtitle => 'Նշեք աղոթքները կատարելուց հետո';

  @override
  String prayedToday(int count) {
    return 'Այսօր կատարված՝ $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Նշել $prayer-ը որպես կատարված';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer-ի ժամը դեռ չի սկսվել';
  }

  @override
  String get tapTimelineToMark => 'Հպեք աղոթքի ժամին՝ նշելու համար';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer-ը նշված է որպես կատարված (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count օրվա շարք',
      one: '1 օրվա շարք',
      zero: 'Դեռ շարք չկա',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Կատարում';

  @override
  String get totalPrayersLogged => 'Գրանցված աղոթքներ';

  @override
  String get todayPrayers => 'Այսօր';

  @override
  String get fullDayStreakHint =>
      'Շարքը հաշվում է այն օրերը, երբ նշված են բոլոր հինգ աղոթքները։';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Կենտրոնացեք ձեր երկրպագության վրա՝ առանց գովազդի։';

  @override
  String get paywallChoosePlan => 'Ընտրեք ձեր փաթեթը';

  @override
  String paywallContinue(String price) {
    return 'Շարունակել · $price';
  }

  @override
  String get paywallOneTimeNote => 'Միանվագ վճար։ Բաժանորդագրություն չէ։';

  @override
  String get paywallBenefitNoAds => 'Առանց գովազդի բոլոր էկրաններին';

  @override
  String get paywallBenefitFocus =>
      'Կարդացեք Quran-ը և աղոթեք առանց ընդհատումների';

  @override
  String get paywallBenefitLifetime => 'Վճարեք մեկ անգամ, պահեք ընդմիշտ';

  @override
  String get paywallBenefitSupport =>
      'Աջակցեք Quran Pro-ի ապագա թարմացումներին';

  @override
  String get paywallLifetime => 'Ցմահ';

  @override
  String get periodModeTitle => 'Դաշտանի ռեժիմ';

  @override
  String get periodModeOff =>
      'Դադարեցրեք հետագծումը այն օրերին, երբ չեք աղոթում։ Ձեր շարքը պահպանվում է։';

  @override
  String periodModeOn(String date) {
    return 'Միացված է $date-ից։ Այս օրերը չեն խզում ձեր շարքը։';
  }

  @override
  String get periodExcusedDay => 'Ազատված';

  @override
  String get periodLongPressHint =>
      'Երկար սեղմեք ամսաթվի վրա՝ այն ազատված օր նշելու համար։';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Ուրբաթ է. պատրաստվեք Jumu\'ah-ին և կարդացեք Surah Al-Kahf-ը։';

  @override
  String get fridayReminderSetting => 'Ուրբաթի հիշեցում';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah և Surah Al-Kahf, ուրբաթ 10:00';

  @override
  String get azkarMorning => 'Առավոտյան Azkar';

  @override
  String get azkarEvening => 'Երեկոյան Azkar';

  @override
  String get azkarMorningReminderBody =>
      'Սկսեք ձեր օրը առավոտյան հիշատակությամբ։';

  @override
  String get azkarEveningReminderBody => 'Երեկոյան հիշատակության ժամն է։';

  @override
  String get azkarReminderSetting => 'Azkar հիշեցումներ';

  @override
  String get azkarReminderSettingSubtitle => 'Առավոտյան 7:00 և երեկոյան 17:00';

  @override
  String get islamicRemindersChannel => 'Իսլամական հիշեցումներ';

  @override
  String get addHomeWidget => 'Ավելացնել վիջեթ գլխավոր էկրանին';

  @override
  String get addHomeWidgetSubtitle =>
      'Հաջորդ աղոթքը և հետհաշվարկը մեկ հայացքով';

  @override
  String get addHomeWidgetUnsupported =>
      'Ձեր լաունչերը չի կարող վիջեթներ ավելացնել հավելվածից։ Երկար սեղմեք գլխավոր էկրանին, բացեք Վիջեթները և ընտրեք Quran Pro։';

  @override
  String get countdownNotification => 'Հետհաշվարկ ծանուցումներում';

  @override
  String get countdownNotificationSubtitle =>
      'Ցուցադրել հաջորդ աղոթքը և մնացած ժամանակը ծանուցումների գոտում';

  @override
  String get azkarTitle => 'Dua և Azkar';

  @override
  String get azkarSubtitle => 'Օրական հիշատակություններ Hisn al-Muslim-ից';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Կրկնել $count×';
  }

  @override
  String get azkarTapToCount => 'Հպեք քարտին՝ հաշվելու համար';

  @override
  String get azkarDone => 'Պատրաստ է';

  @override
  String get azkarAllDone => 'Ամեն ինչ կատարված է։ Թող Ալլահը ընդունի ձեզանից։';

  @override
  String get azkarReset => 'Սկսել նորից';

  @override
  String azkarSource(String source) {
    return 'Աղբյուր՝ $source';
  }

  @override
  String get azkarCatMorning => 'Առավոտ';

  @override
  String get azkarCatEvening => 'Երեկո';

  @override
  String get azkarCatAfterPrayer => 'Աղոթքից հետո';

  @override
  String get azkarCatSleep => 'Քնելուց առաջ';

  @override
  String get azkarCatWaking => 'Արթնանալիս';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Մզկիթ';

  @override
  String get azkarCatHome => 'Տնից դուրս գալ և տուն մտնել';

  @override
  String get azkarCatFood => 'Ուտելիս';

  @override
  String get azkarCatTravel => 'Ճանապարհորդություն';

  @override
  String get azkarCatDistress => 'Անհանգստություն և նեղություն';

  @override
  String get azkarCatForgiveness => 'Ներում խնդրել';

  @override
  String get azkarCatPraise => 'Ալլահին փառաբանել';

  @override
  String get widgetPromptTitle => 'Աղոթքի ժամերը ձեր գլխավոր էկրանին';

  @override
  String get widgetPromptBody =>
      'Տեսեք հաջորդ աղոթքը և կենդանի հետհաշվարկը առանց հավելվածը բացելու։';

  @override
  String get widgetPromptAdd => 'Ավելացնել վիջեթ';

  @override
  String get widgetPromptLater => 'Գուցե ավելի ուշ';

  @override
  String get khatmTitle => 'Khatm պլանավորիչ';

  @override
  String get khatmSubtitle => 'Ավարտեք ամբողջ Quran-ը ժամանակացույցով';

  @override
  String get khatmChoosePlan => 'Ավարտել Quran-ը';

  @override
  String khatmDays(int days) {
    return '$days օրում';
  }

  @override
  String get khatmStart => 'Սկսել պլանը';

  @override
  String get khatmToday => 'Այսօրվա ընթերցանությունը';

  @override
  String khatmPages(int from, int to) {
    return 'Էջեր $from – $to';
  }

  @override
  String get khatmMarkDone => 'Ես կարդացի այսօրվա բաժինը';

  @override
  String get khatmTodayDone => 'Այսօրվա բաժինը կատարված է';

  @override
  String khatmProgress(int page) {
    return '$page / 604 էջ';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Մնացել է $days օր';
  }

  @override
  String get khatmCurrentPage => 'Կարդացված էջեր';

  @override
  String get khatmFinished => 'Դուք ավարտեցիք Quran-ը։ Թող Ալլահը ընդունի։';

  @override
  String get khatmStartAgain => 'Սկսել նոր Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Ավարտված Khatm-եր՝ $count';
  }

  @override
  String get khatmChangePlan => 'Փոխել պլանը';

  @override
  String get qadaTitle => 'Qada աղոթքներ';

  @override
  String get qadaSubtitle =>
      'Հետևեք բաց թողած աղոթքներին՝ դրանք փոխհատուցելու համար';

  @override
  String qadaOwedTotal(int count) {
    return '$count աղոթք փոխհատուցելու';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count փոխհատուցված';
  }

  @override
  String get qadaMakeUp => 'Մեկը փոխհատուցեցի';

  @override
  String get qadaEstimate => 'Ավելացնել բաց թողած օրեր';

  @override
  String get qadaEstimateHint =>
      'Ավելացնում է յուրաքանչյուր աղոթքից մեկական՝ օրվա համար';

  @override
  String get qadaDaysField => 'Օրեր';

  @override
  String get qadaAdd => 'Ավելացնել';

  @override
  String khatmPerDay(int pages) {
    return 'Օրական մոտ $pages էջ';
  }

  @override
  String get zakatTitle => 'Zakat հաշվիչ';

  @override
  String get zakatSubtitle => 'Nisab-ից ավելի խնայողությունների 2,5%-ը';

  @override
  String get zakatAssets => 'Ինչ ունեք';

  @override
  String get zakatCash => 'Կանխիկ և բանկային մնացորդներ';

  @override
  String get zakatGoldGrams => 'Ոսկի (գրամ)';

  @override
  String get zakatSilverGrams => 'Արծաթ (գրամ)';

  @override
  String get zakatInvestments => 'Ներդրումներ և առևտրային ապրանքներ';

  @override
  String get zakatReceivables => 'Ձեզ պարտք գումար';

  @override
  String get zakatDebts => 'Վճարման ենթակա պարտքեր';

  @override
  String get zakatPrices => 'Այսօրվա գները (մեկ գրամի համար)';

  @override
  String get zakatGoldPrice => 'Ոսկու գին';

  @override
  String get zakatSilverPrice => 'Արծաթի գին';

  @override
  String get zakatNisabBasis => 'Nisab-ը հիմնված է';

  @override
  String get zakatGoldNisab => 'Ոսկի (85 գ)';

  @override
  String get zakatSilverNisab => 'Արծաթ (595 գ)';

  @override
  String get zakatNetWealth => 'Zakat-ին ենթակա հարստություն';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Վճարման ենթակա Zakat';

  @override
  String get zakatBelowNisab => 'Nisab-ից ցածր է. Zakat պարտադիր չէ։';

  @override
  String get zakatNeedPrice =>
      'Մուտքագրեք ոսկու կամ արծաթի գինը՝ nisab-ը հաշվելու համար։';

  @override
  String get zakatDisclaimer =>
      'Zakat-ը պարտադիր է մեկ ամբողջ լուսնային տարի պահված հարստության համար։ Հատուկ դեպքերում հարցրեք գիտնականի։';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar և ձեր պահքերը';

  @override
  String ramadanDaysUntil(int days) {
    return '$days օր մինչև Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan-ի $day-րդ օրը';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor-ի ավարտ';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Մինչև Iftar';

  @override
  String get ramadanUntilSuhoor => 'Մինչև Suhoor-ի ավարտը';

  @override
  String get ramadanFastLog => 'Իմ պահքերը';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total օր պահք';
  }

  @override
  String get ramadanFastHint => 'Հպեք օրվան՝ այն որպես պահված նշելու համար։';

  @override
  String get ramadanSuhoorReminder => 'Suhoor հիշեցում';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Fajr-ից 45 րոպե առաջ՝ Ramadan-ի ընթացքում';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor-ի ժամն է';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr-ը $time-ին է։ Կերեք և խմեք մինչ այդ։';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor-ի և Iftar-ի համար անհրաժեշտ են աղոթքի ժամերը։';

  @override
  String get ramadanDuaIftar => 'Dua Iftar-ի ժամանակ';

  @override
  String get azkarCatIftar => 'Պահքը բացելը';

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
  String get verseOfTheDay => 'Օրվա այահը';

  @override
  String get shortcutsNow => 'Առայժմ';

  @override
  String get shortcutKhatmToday => 'Այսօրվա Quran-ի ընթերցանությունը';

  @override
  String get shortcutStartKhatm => 'Պլանավորել khatm';

  @override
  String get hifzTitle => 'Անգիր սովորել';

  @override
  String get hifzSubtitle => 'Կրկնեք այահները, մինչև մնան ձեր մեջ';

  @override
  String hifzRange(int from, int to) {
    return 'Այահներ $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Կրկնել յուրաքանչյուր այահ';

  @override
  String get hifzRounds => 'Կրկնել ամբողջ միջակայքը';

  @override
  String get hifzEndless => 'Մինչև կանգնեցնեմ';

  @override
  String get hifzHideText => 'Թաքցնել արաբերեն տեքստը';

  @override
  String get hifzHideTextHint => 'Հպեք այահին՝ ինքներդ ստուգելու համար';

  @override
  String get hifzStart => 'Սկսել անգիր սովորելը';

  @override
  String get hifzStop => 'Կանգնեցնել';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Այահ $ayah · $rep/$reps · շրջան $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu-ի և Salah-ի ուղեցույց';

  @override
  String get guideSubtitle => 'Քայլ առ քայլ';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Հետևում է սուննիական ընդհանուր սովորույթին։ Որոշ մանրամասներ տարբերվում են դպրոցների միջև. հետևեք այն, ինչ ձեզ սովորեցրել են։';

  @override
  String guideStep(int n) {
    return 'Քայլ $n';
  }

  @override
  String get wudu1T => 'Մտադրություն և Bismillah';

  @override
  String get wudu1B => 'Սրտում մտադրվեք կատարել wudu, ապա ասեք Bismillah։';

  @override
  String get wudu2T => 'Լվանալ ձեռքերը';

  @override
  String get wudu2B =>
      'Լվացեք երկու ձեռքերը մինչև դաստակները երեք անգամ՝ նաև մատների արանքը։';

  @override
  String get wudu3T => 'Ողողել բերանը';

  @override
  String get wudu3B => 'Ջուր վերցրեք բերանը, պտտեցրեք և թքեք, երեք անգամ։';

  @override
  String get wudu4T => 'Ողողել քիթը';

  @override
  String get wudu4B =>
      'Աջ ձեռքով ջուր ներշնչեք քթի մեջ և ձախ ձեռքով փչեք, երեք անգամ։';

  @override
  String get wudu5T => 'Լվանալ դեմքը';

  @override
  String get wudu5B =>
      'Լվացեք ամբողջ դեմքը՝ մազերի գծից մինչև կզակ և ականջից ականջ, երեք անգամ։';

  @override
  String get wudu6T => 'Լվանալ ձեռքերը մինչև արմունկները';

  @override
  String get wudu6B =>
      'Լվացեք աջ ձեռքը մատների ծայրից մինչև արմունկը՝ արմունկը ներառյալ, երեք անգամ, ապա ձախը։';

  @override
  String get wudu7T => 'Սրբել գլուխը';

  @override
  String get wudu7B =>
      'Թաց ձեռքերով սրբեք գլուխը առջևից հետ և նորից առաջ, մեկ անգամ։';

  @override
  String get wudu8T => 'Սրբել ականջները';

  @override
  String get wudu8B =>
      'Ցուցամատներով սրբեք ականջների ներսը, իսկ բութ մատներով՝ հետևի մասը, մեկ անգամ։';

  @override
  String get wudu9T => 'Լվանալ ոտքերը';

  @override
  String get wudu9B =>
      'Լվացեք աջ ոտքը մինչև կոճը՝ կոճը ներառյալ, երեք անգամ, նաև մատների արանքը, ապա ձախը։';

  @override
  String get wudu10T => 'Dua wudu-ից հետո';

  @override
  String get wudu10B => 'Վկայեք և խնդրեք Ալլահից, որ մաքրի ձեզ։';

  @override
  String get salah1T => 'Դառնալ դեպի Քիբլա';

  @override
  String get salah1B =>
      'Կանգնեք դեպի Քիբլա wudu-ով և սրտում մտադրվեք աղոթքի համար։';

  @override
  String get salah2T => 'Սկզբնական takbir';

  @override
  String get salah2B =>
      'Բարձրացրեք ձեռքերը և ասեք Allahu Akbar՝ սկսելու համար։';

  @override
  String get salah3T => 'Կանգնած ընթերցանություն';

  @override
  String get salah3B =>
      'Աջ ձեռքը դրեք ձախի վրա։ Կարդացեք Surah Al-Fatiha-ն, ապա մեկ այլ սուրա կամ մի քանի այահ։';

  @override
  String get salah4T => 'Խոնարհում (rukoo)';

  @override
  String get salah4B =>
      'Ասեք Allahu Akbar և խոնարհվեք՝ մեջքը ուղիղ, ձեռքերը ծնկների վրա։';

  @override
  String get salah5T => 'Վեր կենալ rukoo-ից';

  @override
  String get salah5B =>
      'Վեր կացեք՝ ասելով առաջին արտահայտությունը, ապա երկրորդը՝ ուղիղ կանգնելուց հետո։';

  @override
  String get salah6T => 'Երկրպագություն (sujood)';

  @override
  String get salah6B =>
      'Ասեք Allahu Akbar և երկրպագեք՝ ճակատով և քթով, երկու ափերով, երկու ծնկներով և ոտքերի մատներով։';

  @override
  String get salah7T => 'Նստել երկու sujood-ների միջև';

  @override
  String get salah7B =>
      'Ասեք Allahu Akbar, կարճ նստեք, ապա նույն կերպ կատարեք երկրորդ sujood-ը։ Սա մեկ rak\'ah ավարտում է։';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Յուրաքանչյուր երկրորդ rak\'ah-ից հետո նստեք և կարդացեք tashahhud-ը։';

  @override
  String get salah9T => 'Օրհնություն Մարգարեի վրա';

  @override
  String get salah9B =>
      'Վերջին նստելիս, tashahhud-ից հետո, օրհնություն խնդրեք Մարգարեի ﷺ վրա։';

  @override
  String get salah10T => 'Եզրափակիչ salam';

  @override
  String get salah10B =>
      'Դեմքը դարձրեք աջ, ապա ձախ՝ ամեն անգամ ասելով As-salamu alaykum wa rahmatullah։';

  @override
  String get salahRakahs =>
      'Պարտադիր rak\'ah-եր՝ Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer-ը կատարված է';
  }

  @override
  String get prayerDoneAccept => 'Թող Ալլահը ընդունի ձեր աղոթքը';

  @override
  String prayerDoneToday(int count) {
    return 'Այսօր՝ $count/5 աղոթք';
  }

  @override
  String get prayerDoneAllFive => 'Այսօր բոլոր հինգ աղոթքները կատարված են։';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count հասանաթ';
  }

  @override
  String get prayerDoneContinue => 'Շարունակել';

  @override
  String get prayerDoneDouble => 'x2 · Դիտել գովազդ';

  @override
  String get prayerDoneDoubled => 'Կրկնապատկվեց։';

  @override
  String get alarmStop => 'ԿԱՆԳՆԵՑՆԵԼ';

  @override
  String get alarmSwipeHint => 'Կանգնեցնելու համար սահեցրեք վերև կամ ներքև';

  @override
  String get alarmOpenApp => 'Բացել հավելվածը';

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
  String get splashAdsNotice => 'Այս գործողությունը կարող է պարունակել գովազդ';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr-ից հետո և $asr-ից հետո';
  }

  @override
  String get azkarDoneToday => 'Այսօր կատարված է';

  @override
  String get skinsTitle => 'Ոճեր';

  @override
  String get skinsSettingsSubtitle => 'Հավելվածի ոճեր և թասբիհի ուլունքներ';

  @override
  String get skinsTabApp => 'Հավելվածի ոճ';

  @override
  String get skinsTabBeads => 'Թասբիհի ուլունքներ';

  @override
  String get skinEmerald => 'Զմրուխտ';

  @override
  String get skinEmeraldDesc => 'Խոր զմրուխտ՝ մեղմ ոսկով';

  @override
  String get skinDesert => 'Անապատի մայրամուտ';

  @override
  String get skinDesertDesc => 'Տաք ավազ, սաթե լույս, ավազաթմբեր';

  @override
  String get skinMedina => 'Մեդինայի գիշեր';

  @override
  String get skinMedinaDesc => 'Կեսգիշերային ինդիգո, կիսալուսին և աստղեր';

  @override
  String get skinAndalus => 'Անդալուսյան ռուբին';

  @override
  String get skinAndalusDesc => 'Բորդո և վարդագույն ոսկի պայտաձև կամարների տակ';

  @override
  String get skinIsfahan => 'Սպահանի սալիկներ';

  @override
  String get skinIsfahanDesc => 'Փիրուզագույն սալիկներ՝ ութաթև աստղերով';

  @override
  String get skinAmethyst => 'Ամեթիստ';

  @override
  String get skinAmethystDesc =>
      'Մանուշակագույն գիշեր՝ միահյուսված շրջանակներով';

  @override
  String get skinOnyxGold => 'Օնիքս և ոսկի';

  @override
  String get skinOnyxGoldDesc =>
      'Սև ինչպես բոսորը, մաքուր ոսկե վանդակ և շրջանակ';

  @override
  String get skinRamadan => 'Ռամադանի գիշեր';

  @override
  String get skinRamadanDesc =>
      'Թագավորական կապույտ, ոսկե լապտերներ, գմբեթներ և կիսալուսին';

  @override
  String get beadWood => 'Ագարի փայտ';

  @override
  String get beadJade => 'Կանաչ նեֆրիտ';

  @override
  String get beadOnyx => 'Սև օնիքս';

  @override
  String get beadLapis => 'Լազուրիտ';

  @override
  String get beadCarnelian => 'Կարմիր կարնեոլ';

  @override
  String get beadPearl => 'Մարգարիտ';

  @override
  String get beadAmethyst => 'Ամեթիստ';

  @override
  String get beadTurquoise => 'Փիրուզ';

  @override
  String get beadTigersEye => 'Վագրի աչք';

  @override
  String get beadGolden => 'Ոսկե ֆիլիգրան';

  @override
  String get skinInUse => 'Օգտագործվում է';

  @override
  String get skinApply => 'Կիրառել';

  @override
  String get skinFree => 'Անվճար';

  @override
  String get skinLocked => 'Փակ';

  @override
  String skinUnlockHasanat(String count) {
    return 'Հասեք $count Hasanat-ի';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Հասեք $count ձիքրի';
  }

  @override
  String get skinWatchAd => 'Դիտեք գովազդ՝ փորձեք 3 օր';

  @override
  String get skinPremiumOnly => 'Միայն Premium';

  @override
  String get skinGetPremium => 'Բացեք ընդմիշտ Premium-ով';

  @override
  String get skinAdNotReady =>
      'Գովազդը դեռ պատրաստ չէ։ Խնդրում ենք փորձել մի փոքր ուշ։';

  @override
  String skinUnlockedToast(String name) {
    return '$name-ը բացվեց։';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Ձեր Hasanat-ը՝ $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Ձեր ձիքրը՝ $count';
  }

  @override
  String get skinChooseBeads => 'Ընտրեք ուլունքներ';

  @override
  String skinTrialLeft(String time) {
    return 'Փորձաշրջան · մնաց $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name-ը բացվեց 3 օրով';
  }

  @override
  String get skinRamadanFreeHint => 'Անվճար ամեն Ռամադանին';

  @override
  String get skinsTabFrames => 'Շրջանակներ';

  @override
  String get frameHint => 'Շրջանակ սուրայի վերնագրի շուրջ։ Բոլորն անվճար են։';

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
  String get frameNone => 'Առանց շրջանակի';

  @override
  String get frameCartouche => 'Կարտուշ';

  @override
  String get frameClassic => 'Դասական ոսկի';

  @override
  String get frameMihrab => 'Միհրաբի կամար';

  @override
  String get frameOttoman => 'Օսմանյան';

  @override
  String get frameStar => 'Աստղաձև ծայրեր';

  @override
  String get frameVine => 'Որթի նախշ';

  @override
  String get frameBeads => 'Մարգարտե եզր';

  @override
  String get frameRoyal => 'Թագավորական թագ';

  @override
  String get notificationPermissionNeeded =>
      'Թույլատրեք ծանուցումները Կարգավորումներում՝ այս հիշեցումը ստանալու համար։';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Նոր թեմաներ և ուլունքներ՝ փորձեք բոլորը անվճար 7 օր։ Մնաց $time';
  }

  @override
  String get newBadge => 'ՆՈՐ';

  @override
  String get iapSuccessTitle => 'Գնումը կատարված է';

  @override
  String iapSuccessBody(String product) {
    return '$product-ն այժմ ձերն է։ Շնորհակալություն հավելվածին աջակցելու համար։';
  }

  @override
  String get iapRestoredTitle => 'Գնումը վերականգնված է';

  @override
  String iapRestoredBody(String product) {
    return '$product-ը կրկին ակտիվ է այս սարքում։';
  }

  @override
  String get iapFailedTitle => 'Գնումը չկատարվեց';

  @override
  String get iapFailedBody =>
      'Ձեզնից գումար չի գանձվել։ Ստուգեք կապը և վճարման եղանակը, ապա կրկին փորձեք։';

  @override
  String get iapUnlockSkins => 'Բոլոր թեմաներն ու թասբիհի հատիկները բացված են';

  @override
  String get iapChooseTheme => 'Ընտրեք թեմա';

  @override
  String get hifzGuide =>
      'Հպեք այստեղ՝ անգիր սովորելու համար. կրկնեք այաները և թաքցրեք տեքստը՝ ինքներդ ձեզ ստուգելու համար';

  @override
  String get gotIt => 'Հասկանալի է';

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
  String get alarmVibrateOnly => 'Միայն թրթռոց այս աղոթքի համար';

  @override
  String get prayerAlertQuestion => 'Ինչպե՞ս տեղեկացնել աղոթքի ժամերի մասին';

  @override
  String get prayerAlertAdhan => 'Ազան';

  @override
  String get prayerAlertChangeLater =>
      'Կարող եք փոխել սա յուրաքանչյուր աղոթքի համար գլխավոր էկրանին։';

  @override
  String get inviteFriends => 'Հրավիրել ընկերների';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Ստացեք $points միավոր ամեն օր, երբ հրավիրում եք';
  }

  @override
  String get inviteSheetTitle => 'Հրավիրեք ընկերների, վաստակեք միավորներ';

  @override
  String get inviteRewardYou => 'Դուք՝ օրը մեկ անգամ';

  @override
  String get inviteRewardFriend => 'Ձեր ընկերը՝ տեղադրելիս';

  @override
  String get inviteDoneToday => 'Այսօր ստացված է, վերադարձեք վաղը';

  @override
  String get inviteSheetBody =>
      'Կիսվեք Quran Pro-ով, որ ձեր ընկերները երբեք բաց չթողնեն աղոթքը։ Միավորները բացում են թեմաներ և թասբիհի հատիկներ։';

  @override
  String get inviteShareButton => 'Կիսվել հրավերի հղումով';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ասսալամու ալեյքում։ Ես օգտագործում եմ Quran Pro-ն աղոթքի ժամերի համար՝ ազանով, կիբլայով և Ղուրանով։ Տեղադրեք իմ հղումով և ստացեք $points անվճար միավոր՝ $link';
  }

  @override
  String get inviteWelcomeTitle => 'Ողջույնի նվեր ձեր ընկերոջից';

  @override
  String get pointsTaskInvite => 'Հրավիրել ընկերոջ';

  @override
  String get appNewsSetting => 'Հավելվածի նորություններ';

  @override
  String get appNewsSettingSubtitle =>
      'Հավելվածի թարմացումներ և երբեմն հիշեցումներ';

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
