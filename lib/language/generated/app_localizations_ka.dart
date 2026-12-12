// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get week => 'კვირა';

  @override
  String get month => 'თვე';

  @override
  String get lifetime => 'მთელი დრო';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'შეისვენეთ საქმეებისგან და დრო დაუთმეთ ალლაჰს.';

  @override
  String get prayerAlarmDefaultName => 'ნამაზი';

  @override
  String productUnavailable(Object id) {
    return 'პროდუქტი $id შესაძენად მიუწვდომელია.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId-ის შეძენა წარმატებულია!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId-ის შენაძენი აღდგენილია!';
  }

  @override
  String daysCount(Object count) {
    return '$count დღე';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'მოახლოებული: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'მანძილი მექამდე: $distance კმ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'შემახსენე $minutes წუთში';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName ნამაზის დროა';
  }

  @override
  String roundValue(Object round) {
    return 'წრე: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'არჩეულია $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'ჯუზი $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'გვერდი $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ჰიზბი $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: აიათი $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count აიათი';
  }

  @override
  String ayahNo(Object ayah) {
    return 'აიათის ნომერი: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total აიათი';
  }

  @override
  String get selectSurah => 'აირჩიეთ სურა';

  @override
  String get meccan => 'მექური';

  @override
  String get medinan => 'მედინური';

  @override
  String levelNumber(Object level) {
    return 'დონე $level';
  }

  @override
  String get surahAlBaqarah2238 => '(სურა ალ-ბაყარა 2:238)';

  @override
  String get text1juz => '1 ჯუზი';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 გვერდი';

  @override
  String get text100dhikr => '100 ზიქრი';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 გვერდი';

  @override
  String get text28cclearsky => '28°C - მოწმენდილი ცა';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 გვერდი';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'აპის შესახებ';

  @override
  String get aboutQuranPro => 'Quran Pro-ს შესახებ';

  @override
  String get activity => 'აქტივობა';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'რეკლამა იტვირთება. სცადეთ ცოტა ხანში.';

  @override
  String get addCustomDhikr => 'საკუთარი ზიქრის დამატება';

  @override
  String get addCustomDhikr2 => 'საკუთარი ზიქრის დამატება';

  @override
  String get addDhikr => 'ზიქრის დამატება';

  @override
  String get adjustPosition => 'პოზიციის დარეგულირება';

  @override
  String get afternoon => 'ნაშუადღევი';

  @override
  String get alMasjidAlHaram => 'ალ-მასჯიდ ალ-ჰარამი';

  @override
  String get alhamdulillahiRabbilAlamin => 'ალჰამდულილლაჰი რაბბილ ალამინ';

  @override
  String get alignedToQibla => 'მიმართულია ყიბლისკენ';

  @override
  String get allPraiseIsDueToAllah => 'ყოველგვარი ქება ალლაჰს ეკუთვნის';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'ყველა პრემიუმ ფუნქცია შეღავათიან ფასად';

  @override
  String get allInOneQuranApp => 'ყურანის ერთიანი აპი';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'ალლაჰი მეყოფა; არ არსებობს ღვთაება მის გარდა';

  @override
  String get allahIsTheGreatest => 'ალლაჰი უდიდესია';

  @override
  String get allahuAkbar => 'ალლაჰუ აქბარ';

  @override
  String get allahummaSalliAlaMuhammad => 'ალლაჰუმმა სალლი ალა მუჰამმად';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'დაუშვით მდებარეობაზე წვდომა ან შეეხეთ „ხელახლა ცდას“, რომ სარეზერვო განრიგი გამოიყენოთ.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'ჩართეთ შეტყობინებები, რომ მიიღოთ ნამაზის დრო და ყოველდღიური შეხსენებები.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'დაუშვით აპის ფონურ რეჟიმში მუშაობა';

  @override
  String get app => 'აპი';

  @override
  String get arabic => 'არაბული';

  @override
  String get asr => 'ასრი';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'აუზუ ბილლაჰი მინ აშ-შაითანირ რაჯიმ';

  @override
  String get avg => 'საშ.';

  @override
  String get ayah => 'აიათი';

  @override
  String get batteryOptimization => 'ბატარეის ოპტიმიზაცია';

  @override
  String get beautifulWidgets => 'ლამაზი ვიჯეტები';

  @override
  String get bestValue => 'საუკეთესო შეთავაზება';

  @override
  String get blackOnyx => 'შავი ონიქსი';

  @override
  String get bookmarks => 'სანიშნეები';

  @override
  String get brightIvoryInterface => 'ღია, სპილოს ძვლის ფერის ინტერფეისი';

  @override
  String get calculatingDistance => 'მანძილი გამოითვლება...';

  @override
  String get calibrateYourDirection => 'დააკალიბრეთ მიმართულება';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get change => 'შეცვლა';

  @override
  String get changeTasbihMode => 'შევცვალოთ თასბიჰის რეჟიმი?';

  @override
  String get chooseDhikr => 'აირჩიეთ ზიქრი';

  @override
  String get chooseDisplayLanguage => 'აირჩიეთ ინტერფეისის ენა';

  @override
  String get chooseTheme => 'აირჩიეთ თემა';

  @override
  String get chooseYourPreferredLanguage => 'აირჩიეთ თქვენთვის სასურველი ენა';

  @override
  String get clickOrSwipeToCount => 'დასათვლელად შეეხეთ ან გადაუსვით';

  @override
  String get close => 'დახურვა';

  @override
  String get closeCustomGoal => 'მორგებული მიზნის დახურვა';

  @override
  String get completeAtLeast33Dhikr => 'შეასრულეთ სულ მცირე 33 ზიქრი';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'დააკავშირეთ თქვენი გული წმინდა ყურანთან.';

  @override
  String get continueReading => 'კითხვის გაგრძელება';

  @override
  String get countsPerRound => 'დათვლა ერთ წრეზე';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'შეავსეთ კოლექცია ოსტატურად შექმნილი სულიერი თვლებით.';

  @override
  String get current => 'მიმდინარე';

  @override
  String get current2 => 'მიმდინარე';

  @override
  String get currentLocationToMecca => 'მიმდინარე მდებარეობიდან მექამდე';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'მიმდინარე პროგრესი ახალი რეჟიმისთვის განულდება.';

  @override
  String get currentStreak => 'მიმდინარე სერია';

  @override
  String get custom => 'მორგებული';

  @override
  String get customDhikr => 'საკუთარი ზიქრი';

  @override
  String get customGoal => 'მორგებული მიზანი';

  @override
  String get customPrayerSounds => 'ნამაზის საკუთარი ხმები';

  @override
  String get dailyGoal => 'დღიური მიზანი';

  @override
  String get dailyQuests => 'დღიური დავალებები';

  @override
  String get dailyQuranReminder => 'ყურანის ყოველდღიური შეხსენება';

  @override
  String get dailyReminders => 'ყოველდღიური შეხსენებები';

  @override
  String get dailyTasbih => 'დღიური თასბიჰი';

  @override
  String get dark => 'მუქი';

  @override
  String get dawn => 'გამთენიება';

  @override
  String get debug => 'გამართვა';

  @override
  String get dhikr => 'ზიქრი';

  @override
  String get dhikrActivity => 'ზიქრის აქტივობა';

  @override
  String get dhuAlHijjah => 'ზულ-ჰიჯა';

  @override
  String get dhuAlQadah => 'ზულ-ყაადა';

  @override
  String get dhuhr => 'ზუჰრი';

  @override
  String get direction => 'მიმართულება';

  @override
  String get disableBatteryOptimization => 'ბატარეის ოპტიმიზაციის გამორთვა';

  @override
  String get disableOptimization => 'ოპტიმიზაციის გამორთვა';

  @override
  String get distance => 'მანძილი';

  @override
  String get e => 'ა';

  @override
  String get eGHasbunallah => 'მაგ. ჰასბუნალლაჰ';

  @override
  String get east => 'აღმოსავლეთი';

  @override
  String get enableAutoStart => 'ავტოგაშვების ჩართვა';

  @override
  String get enableNotifications => 'შეტყობინებების ჩართვა';

  @override
  String get notificationsEnabled => 'შეტყობინებები ჩართულია';

  @override
  String get enableReminders => 'შეხსენებების ჩართვა';

  @override
  String get english => 'ინგლისური';

  @override
  String get enterYourName => 'შეიყვანეთ თქვენი სახელი';

  @override
  String get equipped => 'გამოყენებაშია';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'ყველაფერი, რაც ყურანთან უკეთესი კავშირისთვის გჭირდებათ.';

  @override
  String get fajr => 'ფაჯრი';

  @override
  String get feedback => 'უკუკავშირი';

  @override
  String get first => 'პირველი';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ყველაზე ზუსტი შედეგისთვის დაიჭირეთ ტელეფონი ჰორიზონტალურად, მაგნიტური საგნებისგან მოშორებით.';

  @override
  String get free => 'უფასო';

  @override
  String get fullBundle => 'სრული პაკეტი';

  @override
  String get getAnAdFreeExperienceForever => 'სამუდამოდ დაემშვიდობეთ რეკლამებს';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'მიიღეთ შეხსენებები კითხვაზე და შეინარჩუნეთ თანმიმდევრულობა.';

  @override
  String get getStarted => 'დაწყება';

  @override
  String get gloryAndPraiseBeToAllah => 'დიდება და ქება ალლაჰს';

  @override
  String get gloryBeToAllah => 'დიდება ალლაჰს';

  @override
  String get gloryBeToAllahTheMagnificent => 'დიდება ალლაჰს, უდიდებულესს';

  @override
  String get goToHome => 'მთავარზე გადასვლა';

  @override
  String get goldenEngraved => 'ოქროთი გრავირებული';

  @override
  String get greenJade => 'მწვანე ნეფრიტი';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ჰანოი, ვიეტნამი';

  @override
  String get haptic => 'ვიბრაცია';

  @override
  String get hasanatHub => 'ჰასანათის ცენტრი';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ჰასბიალლაჰუ ლა ილაჰა ილლა ჰუვა';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'მთავარი';

  @override
  String get howYourDataIsHandled => 'როგორ მუშავდება თქვენი მონაცემები';

  @override
  String get iSeekForgivenessFromAllah => 'შენდობას ვთხოვ ალლაჰს';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ალლაჰს შევეფარები დაწყევლილი სატანისგან';

  @override
  String get immediateAlerts => 'მყისიერი შეტყობინებები';

  @override
  String get inTheNameOfAllah => 'ალლაჰის სახელით';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'ჭეშმარიტად, ალლაჰს ვეკუთვნით და მასთან დავბრუნდებით';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'ინნა ლილლაჰი ვა ინნა ილაიჰი რაჯიუნ';

  @override
  String get isha => 'იშა';

  @override
  String get jumadaAlAwwal => 'ჯუმადა ალ-ავვალი';

  @override
  String get jumadaAlThani => 'ჯუმადა ალ-თანი';

  @override
  String get juz => 'ჯუზი';

  @override
  String get juz2 => 'ჯუზი';

  @override
  String get keepAdhanAlarmsReliable =>
      'შეინარჩუნეთ აზანის სიგნალების საიმედოობა';

  @override
  String get keepItUpYouReDoingGreat => 'განაგრძეთ! შესანიშნავად გამოგდით.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'აზანი საიმედოდ იმუშაოს მაშინაც, როცა აპი დახურულია.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'ლა ჰაულა ვა ლა ყუვვათა ილლა ბილლაჰ';

  @override
  String get laIlahaIllallah => 'ლა ილაჰა ილლალლაჰ';

  @override
  String get language => 'ენა';

  @override
  String get lapisLazuli => 'ლაზურიტი';

  @override
  String get last7Days => 'ბოლო 7 დღე';

  @override
  String get later => 'მოგვიანებით';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'დავიწყოთ თქვენი მშვენიერი მოგზაურობა ყურანთან ერთად.';

  @override
  String get letSPersonalizeYourExperience =>
      'მოვარგოთ აპი\nთქვენს საჭიროებებს';

  @override
  String get light => 'ღია';

  @override
  String get lightMode => 'ღია რეჟიმი';

  @override
  String get listenToOrReadAnyAyahToday =>
      'მოისმინეთ ან წაიკითხეთ ნებისმიერი აიათი დღეს';

  @override
  String get locating => 'მდებარეობის დადგენა...';

  @override
  String get location => 'მდებარეობა';

  @override
  String get locationPermissionsAreDenied => 'მდებარეობაზე წვდომა აკრძალულია';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'მდებარეობაზე წვდომა სამუდამოდ აკრძალულია.';

  @override
  String get locationServicesAreDisabled => 'გეოლოკაციის სერვისები გამორთულია.';

  @override
  String get longestStreak => 'ყველაზე გრძელი სერია';

  @override
  String get maghrib => 'მაღრიბი';

  @override
  String get maybeLater => 'იქნებ მოგვიანებით';

  @override
  String get meccaSaudiArabia => 'მექა, საუდის არაბეთი';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'უფალო ჩემო, მაპატიე და შემიწყალე';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'უფალო ჩემო, მჭირდება ყოველი სიკეთე, რასაც ჩამომივლენ';

  @override
  String get myLordIncreaseMeInKnowledge => 'უფალო ჩემო, შემძინე ცოდნა';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'უფალო ჩემო, გამიადვილე და ნუ გამიძნელებ';

  @override
  String get n => 'ჩ';

  @override
  String get nameOptional => 'სახელი (არასავალდებულო)';

  @override
  String get next => 'შემდეგი';

  @override
  String get nextDhikr => 'შემდეგი ზიქრი';

  @override
  String get nextPrayer => 'შემდეგი ნამაზი';

  @override
  String get night => 'ღამე';

  @override
  String get nightEmeraldInterface => 'ღამის ზურმუხტისფერი ინტერფეისი';

  @override
  String get noBookmarksYet => 'სანიშნეები ჯერ არ არის';

  @override
  String get noon => 'შუადღე';

  @override
  String get north => 'ჩრდილოეთი';

  @override
  String get northeast => 'ჩრდილო-აღმოსავლეთი';

  @override
  String get northwest => 'ჩრდილო-დასავლეთი';

  @override
  String get notificationsAlarm => 'შეტყობინებები და მაღვიძარა';

  @override
  String get notificationsForPrayerTimes => 'შეტყობინებები ნამაზის დროზე';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'ჰოი ალლაჰ, აკურთხე მუჰამმადი';

  @override
  String get oEverLivingOSustainer => 'ჰოი მარადცოცხალო, ჰოი მარადმყოფო';

  @override
  String get openAutoStart => 'ავტოგაშვების გახსნა';

  @override
  String get optimizeAdhanPerformance => 'აზანის მუშაობის ოპტიმიზაცია';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'უფალო ჩვენო, მოგვმადლე სიკეთე ამ ქვეყნად';

  @override
  String get page => 'გვერდი';

  @override
  String get pearl => 'მარგალიტი';

  @override
  String get personalizeYourAdhanNotifications =>
      'მოირგეთ აზანის შეტყობინებები';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'ქება ალლაჰს, სამყაროთა უფალს';

  @override
  String get prayerAlarms => 'ნამაზის მაღვიძარები';

  @override
  String get prayerSchedule => 'ნამაზის განრიგი';

  @override
  String get prayerTimeNotifications => 'ნამაზის დროის შეტყობინებები';

  @override
  String get prayerTimesAreLoading => 'ნამაზის დრო იტვირთება';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'ნამაზის დრო, ყიბლა, ყურანის კითხვა და თასბიჰი ერთ ყოველდღიურ თანამგზავრში.';

  @override
  String get prayerQuranQibla => 'ნამაზი • ყურანი • ყიბლა';

  @override
  String get premiumThemes => 'პრემიუმ თემები';

  @override
  String get preparingYourSpiritualJourney =>
      'მზადდება თქვენი სულიერი მოგზაურობა...';

  @override
  String get previousDhikr => 'წინა ზიქრი';

  @override
  String get privacyChoices => 'კონფიდენციალურობის არჩევანი';

  @override
  String get privacyPolicy => 'კონფიდენციალურობის პოლიტიკა';

  @override
  String get qibla => 'ყიბლა';

  @override
  String get qiblaFinder => 'ყიბლის საძიებელი';

  @override
  String get qiblaMap => 'ყიბლას რუკა';

  @override
  String get quran => 'ყურანი';

  @override
  String get quranPlayback => 'ყურანის დაკვრა';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro აერთიანებს ნამაზის დროს, ყიბლას, ყურანის კითხვასა და თასბიჰს ერთ მარტივ ყოველდღიურ თანამგზავრში.';

  @override
  String get quranProPreferences => 'Quran Pro-ს პარამეტრები';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro ინახავს გაცნობისა და პროგრესის პარამეტრებს ლოკალურად ამ მოწყობილობაზე. ანალიტიკა შესაძლოა გამოყენებულ იქნეს სტაბილურობისა და ხარისხის გასაუმჯობესებლად.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro ინახავს თქვენი თასბიჰის პროგრესს ლოკალურად ამ მოწყობილობაზე. ანალიტიკა შესაძლოა გამოყენებულ იქნეს აპის სტაბილურობისა და პროდუქტის ხარისხის გასაუმჯობესებლად.';

  @override
  String get quranRecitation => 'ყურანის რეციტაცია';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'რაბბანა ათინა ფიდ-დუნია ჰასანა';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'რაბბი ინნი ლიმა ანზალთა ილაია მინ ხაირინ ფაყირ';

  @override
  String get rabbiYassirWaLaTuassir => 'რაბბი იასსირ ვა ლა თუასსირ';

  @override
  String get rabbiZidniIlma => 'რაბბი ზიდნი ილმა';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'რაბბიღფირ ვარჰამ ვა ანთა ხაირურ რაჰიმინ';

  @override
  String get rabiAlAwwal => 'რაბი ალ-ავვალი';

  @override
  String get rabiAlThani => 'რაბი ალ-თანი';

  @override
  String get rateApp => 'შეაფასეთ აპი';

  @override
  String get rateQuranPro => 'შეაფასეთ Quran Pro';

  @override
  String get readListen => 'წაიკითხეთ და მოისმინეთ';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'იკითხეთ ყურანი მშვენიერი რეციტაციებით.';

  @override
  String get recent => 'ბოლოდროინდელი';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'რეკომენდებულია Xiaomi, Oppo, Vivo და Huawei მოწყობილობებისთვის';

  @override
  String get redCarnelian => 'წითელი სარდიონი';

  @override
  String get remindMeAt => 'შემახსენე';

  @override
  String get removeAds => 'რეკლამის მოხსნა';

  @override
  String get requestingLocationPermission =>
      'მდებარეობაზე ნებართვის მოთხოვნა...';

  @override
  String get reset => 'განულება';

  @override
  String get retry => 'ხელახლა ცდა';

  @override
  String get returnToCompass => 'კომპასზე დაბრუნება';

  @override
  String get s => 'ს';

  @override
  String get save => 'შენახვა';

  @override
  String get saveGoal => 'მიზნის შენახვა';

  @override
  String get searchSurahNumberArabic => 'მოძებნეთ სურა, ნომერი, არაბული...';

  @override
  String get searchSurah => 'მოძებნეთ სურა...';

  @override
  String get selectLanguage => 'აირჩიეთ ენა';

  @override
  String get selectTheThemeYouLike => 'აირჩიეთ თემა, რომელიც მოგწონთ';

  @override
  String get selectYourBead => 'აირჩიეთ თქვენი მძივი';

  @override
  String get shop => 'მაღაზია';

  @override
  String get shopCustomization => 'მაღაზია და პერსონალიზაცია';

  @override
  String get sound => 'ხმა';

  @override
  String get south => 'სამხრეთი';

  @override
  String get southeast => 'სამხრეთ-აღმოსავლეთი';

  @override
  String get southwest => 'სამხრეთ-დასავლეთი';

  @override
  String get specialOccasionsAndMore => 'განსაკუთრებული დღეები და სხვა';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'მაღაზიაში შეფასება ხელმისაწვდომი გახდება, როცა გამოქვეყნების გვერდი მზად იქნება.';

  @override
  String get subhanallahiWaBihamdihi => 'სუბჰანალლაჰი ვა ბიჰამდიჰი';

  @override
  String get subhanallahilAzim => 'სუბჰანალლაჰილ აზიმ';

  @override
  String get sunset => 'მზის ჩასვლა';

  @override
  String get supportQuranProOnTheStore =>
      'მხარი დაუჭირეთ Quran Pro-ს მაღაზიაში';

  @override
  String get surah => 'სურა';

  @override
  String get tasbih => 'თასბიჰი';

  @override
  String get tasbihSettings => 'თასბიჰის პარამეტრები';

  @override
  String get tellUsWhatToImprove => 'გვითხარით, რა გავაუმჯობესოთ';

  @override
  String get termsOfUse => 'მოხმარების პირობები';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'მადლობა Quran Pro-ს გამოყენებისთვის. მაღაზიაში შეფასება ხელმისაწვდომი გახდება, როცა გამოქვეყნების გვერდი მზად იქნება.';

  @override
  String get thereIsNoDeityExceptAllah => 'არ არსებობს ღვთაება ალლაჰის გარდა';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'არ არსებობს ძალა და შესაძლებლობა ალლაჰის გარეშე';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ეს დაგვეხმარება შეხსენებების მორგებასა და თქვენი პროგრესის თვალყურის დევნებაში.';

  @override
  String get tigerSEye => 'ვეფხვის თვალი';

  @override
  String get today => 'დღეს';

  @override
  String get total => 'სულ';

  @override
  String get totalHasanat => 'სულ ჰასანათი';

  @override
  String get trackProgress => 'თვალი ადევნეთ პროგრესს';

  @override
  String get trackYourReadingAndAchievements =>
      'თვალი ადევნეთ თქვენს კითხვასა და მიღწევებს.';

  @override
  String get tryAgain => 'სცადეთ ხელახლა';

  @override
  String get undo => 'მოქმედების დაბრუნება';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'გახსენით აპის ყველა თემა და პერსონალიზაცია';

  @override
  String get usageGuidelines => 'გამოყენების წესები';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'გამოიყენეთ Quran Pro პატივისცემით პირადი თაყვანისცემის, სწავლისა და ყოველდღიური ისლამური რუტინისთვის.';

  @override
  String get viewAll => 'ყველას ნახვა';

  @override
  String get w => 'დ';

  @override
  String get welcome => 'მოგესალმებით';

  @override
  String get west => 'დასავლეთი';

  @override
  String get yaHayyuYaQayyum => 'ია ჰაიუ ია ყაიუმ';

  @override
  String get youReAllSet => 'ყველაფერი მზადაა!';

  @override
  String get yourProgress => 'თქვენი პროგრესი';

  @override
  String get continueLabel => 'გაგრძელება';

  @override
  String get amethyst => 'ამეთვისტო';

  @override
  String get indonesian => 'ინდონეზიური';

  @override
  String get turkish => 'თურქული';

  @override
  String get vietnamese => 'ვიეტნამური';

  @override
  String get turquoise => 'ფირუზი';

  @override
  String get wood => 'ხე';

  @override
  String get left => 'დარჩა';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'დარჩით შთაგონებული მთავარ ეკრანზე.';

  @override
  String get settings => 'პარამეტრები';

  @override
  String get rounds => 'წრეები';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'ლოცვის შეხსენებები და სრულეკრანიანი მაღვიძარა';

  @override
  String get holyMessage => 'ყოველდღიური შეხსენება';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'აპის ყველა პარამეტრი ერთ ადგილას';

  @override
  String get aboutQuranProDescription =>
      'ლოცვის დრო, ყიბლა, Quran-ის კითხვა და თასბიჰი ერთ ყოველდღიურ თანამგზავრში.';

  @override
  String get feedbackDescription =>
      'გამოგვიგზავნეთ უკუკავშირი: support@quranpro.app. თქვენი შეთავაზებები გვეხმარება ლოცვის, Quran-ის, ყიბლასა და თასბიჰის გაუმჯობესებაში.';

  @override
  String get stopAudio => 'აუდიოს გაჩერება';

  @override
  String get previousAyah => 'წინა აიათი';

  @override
  String get nextAyah => 'შემდეგი აიათი';

  @override
  String get reminderRing => 'ხმა ჩართულია';

  @override
  String get reminderVibrate => 'მხოლოდ ვიბრაცია';

  @override
  String get reminderSilent => 'გამორთულია';

  @override
  String get darkMode => 'მუქი რეჟიმი';

  @override
  String get unlimited => 'შეუზღუდავი';

  @override
  String get skip => 'გამოტოვება';

  @override
  String get productUnavailableFriendly =>
      'ეს პროდუქტი ამჟამად მიუწვდომელია. სცადეთ მოგვიანებით.';

  @override
  String get restorePurchases => 'შენაძენების აღდგენა';

  @override
  String get calibratingCompass =>
      'კალიბრაცია… გადაადგილეთ ტელეფონი რვიანის ფორმით';

  @override
  String get estimatedLocation => 'სავარაუდო მდებარეობა';

  @override
  String get exploreMore => 'გაიგეთ მეტი';

  @override
  String get dailyToolkit => 'ყოველდღიური ისლამური ხელსაწყოები';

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
  String get namesOfAllah => 'ალლაჰის 99 სახელი';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'მოძებნეთ სახელი ან მნიშვნელობა';

  @override
  String get noNamesFound => 'სახელები ვერ მოიძებნა';

  @override
  String get islamicCalendar => 'ისლამური კალენდარი';

  @override
  String get hijriCalendarSubtitle =>
      'Hijri თარიღები და ისლამური დღესასწაულები';

  @override
  String get upcomingIslamicEvents => 'მომავალი მოვლენები';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count დღეში',
      one: 'ხვალ',
      zero: 'დღეს',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ისლამური ახალი წელი';

  @override
  String get eventAshura => 'აშურას დღე';

  @override
  String get eventMawlid => 'მავლიდ ან-ნაბი';

  @override
  String get eventIsraMiraj => 'ისრა და მიგრაჯი';

  @override
  String get eventMidShaban => 'შაბანის შუა რიცხვები';

  @override
  String get eventRamadanStart => 'Ramadan-ის დასაწყისი';

  @override
  String get eventLaylatAlQadr => 'ლაილათ ალ-ყადრი';

  @override
  String get eventEidAlFitr => 'ყურბან-ბაირამი (ჩიდ ალ-ფითრი)';

  @override
  String get eventArafah => 'არაფათის დღე';

  @override
  String get eventEidAlAdha => 'ჩიდ ალ-ადჰა';

  @override
  String get hijriDateNote =>
      'Hijri თარიღები გამოთვლილია (უმ ალ-ყურა) და შეიძლება ერთი დღით განსხვავდებოდეს თქვენს ადგილზე მთვარის დაკვირვებისგან.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'თქვენგან საუკეთესონი არიან ისინი, ვისაც საუკეთესო ზნე და ხასიათი აქვთ. (საჰიჰ ბუხარი)';

  @override
  String get holyMessageText2 =>
      'ალლაჰი არ უყურებს თქვენს გარეგნობასა და ქონებას, არამედ უყურებს თქვენს გულებსა და საქმეებს. (მუსლიმი)';

  @override
  String get holyMessageText3 =>
      'ალლაჰისთვის ყველაზე საყვარელი საქმეები ის არის, რომელიც ყველაზე მუდმივია, თუნდაც მცირე იყოს. (ბუხარი)';

  @override
  String get holyMessageText4 =>
      'სიკეთე რწმენის ნიშანია და ვისაც სიკეთე არ აქვს, რწმენაც არ აქვს. (მუსლიმი)';

  @override
  String get holyMessageText5 => 'თქვი კეთილი სიტყვა ან დადუმდი. (ბუხარი)';

  @override
  String get aboutTagline =>
      'თქვენი ყოველდღიური თანამგზავრი ლოცვაში, Quran-სა და ალლაჰის მოხსენიებაში.';

  @override
  String get aboutFeaturesTitle => 'რას შეიცავს';

  @override
  String get aboutFeaturePrayerTitle => 'ლოცვის დრო და Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'ზუსტი დრო თქვენი მდებარეობისთვის, სრულეკრანიანი Adhan-ის მაღვიძარებით.';

  @override
  String get aboutFeatureQiblaTitle => 'ყიბლას მიმართულება';

  @override
  String get aboutFeatureQiblaBody =>
      'კომპასი, რომელიც კაბისკენ მიუთითებს, სადაც არ უნდა იყოთ.';

  @override
  String get aboutFeatureQuranTitle => 'Quran-ის კითხვა';

  @override
  String get aboutFeatureQuranBody =>
      'ყველა 114 სურა, სანიშნეებით, რომ გააგრძელოთ იქიდან, სადაც შეჩერდით.';

  @override
  String get aboutFeatureTasbihTitle => 'ციფრული თასბიჰი';

  @override
  String get aboutFeatureTasbihBody => 'დათვალეთ თქვენი ზიქრი ერთი შეხებით.';

  @override
  String get aboutFeatureNamesTitle => '99 სახელი და ისლამური კალენდარი';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri თარიღები და ისლამური დღესასწაულები.';

  @override
  String get aboutFeatureReminderTitle => 'ყოველდღიური შეხსენებები და სერიები';

  @override
  String get aboutFeatureReminderBody =>
      'ყოველდღე ჰადისი და სერიები, რომლებიც მუდმივობაში დაგეხმარებათ.';

  @override
  String get prayerTracker => 'ლოცვის ტრეკერი';

  @override
  String get prayerTrackerSubtitle => 'მონიშნეთ ლოცვა შესრულების შემდეგ';

  @override
  String prayedToday(int count) {
    return 'დღეს შესრულებულია $count/5 ლოცვა';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer-ის შესრულებულად მონიშვნა';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer-ის დრო ჯერ არ დამდგარა';
  }

  @override
  String get tapTimelineToMark => 'შესანიშნად შეეხეთ ლოცვის დროს';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer მონიშნულია შესრულებულად (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-დღიანი სერია',
      one: '1-დღიანი სერია',
      zero: 'სერია ჯერ არ არის',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'შესრულება';

  @override
  String get totalPrayersLogged => 'აღრიცხული ლოცვები';

  @override
  String get todayPrayers => 'დღეს';

  @override
  String get fullDayStreakHint =>
      'სერიაში ითვლება დღეები, როცა მონიშნულია ხუთივე ლოცვა.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'მთლიანად ყურადღება გაამახვილეთ თაყვანისცემაზე, რეკლამის გარეშე.';

  @override
  String get paywallChoosePlan => 'აირჩიეთ გეგმა';

  @override
  String paywallContinue(String price) {
    return 'გაგრძელება · $price';
  }

  @override
  String get paywallOneTimeNote => 'ერთჯერადი გადახდა. არ არის გამოწერა.';

  @override
  String get paywallBenefitNoAds => 'რეკლამა არცერთ ეკრანზე';

  @override
  String get paywallBenefitFocus => 'იკითხეთ Quran და ილოცეთ შეფერხების გარეშე';

  @override
  String get paywallBenefitLifetime => 'გადაიხადეთ ერთხელ, გქონდეთ სამუდამოდ';

  @override
  String get paywallBenefitSupport =>
      'დაუჭირეთ მხარი Quran Pro-ს მომავალ განახლებებს';

  @override
  String get paywallLifetime => 'სამუდამო';

  @override
  String get periodModeTitle => 'ციკლის რეჟიმი';

  @override
  String get periodModeOff =>
      'დააპაუზეთ თვალყურის დევნება იმ დღეებში, როცა არ ლოცულობთ. თქვენი სერია შენარჩუნდება.';

  @override
  String periodModeOn(String date) {
    return 'ჩართულია $date-დან. ეს დღეები სერიას არ წყვეტს.';
  }

  @override
  String get periodExcusedDay => 'გამონაკლისი';

  @override
  String get periodLongPressHint =>
      'ხანგრძლივად დააჭირეთ თარიღს, რომ გამონაკლის დღედ მონიშნოთ.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'პარასკევია: მოემზადეთ Jumu\'ah-სთვის და წაიკითხეთ Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'პარასკევის შეხსენება';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah და Surah Al-Kahf, პარასკევს 10:00';

  @override
  String get azkarMorning => 'დილის Azkar';

  @override
  String get azkarEvening => 'საღამოს Azkar';

  @override
  String get azkarMorningReminderBody => 'დაიწყეთ დღე დილის მოხსენიებით.';

  @override
  String get azkarEveningReminderBody => 'საღამოს მოხსენიების დროა.';

  @override
  String get azkarReminderSetting => 'Azkar-ის შეხსენებები';

  @override
  String get azkarReminderSettingSubtitle => 'დილის 7:00 და საღამოს 17:00';

  @override
  String get islamicRemindersChannel => 'ისლამური შეხსენებები';

  @override
  String get addHomeWidget => 'ვიჯეტის დამატება მთავარ ეკრანზე';

  @override
  String get addHomeWidgetSubtitle => 'შემდეგი ლოცვა და უკუთვლა ერთი შეხედვით';

  @override
  String get addHomeWidgetUnsupported =>
      'თქვენი ლაუნჩერი ვერ ამატებს ვიჯეტებს აპიდან. ხანგრძლივად დააჭირეთ მთავარ ეკრანს, გახსენით ვიჯეტები და აირჩიეთ Quran Pro.';

  @override
  String get countdownNotification => 'უკუთვლა შეტყობინებებში';

  @override
  String get countdownNotificationSubtitle =>
      'შემდეგი ლოცვა და დარჩენილი დრო შეტყობინებების პანელში';

  @override
  String get azkarTitle => 'Dua და Azkar';

  @override
  String get azkarSubtitle => 'ყოველდღიური მოხსენიება Hisn al-Muslim-დან';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'გაიმეორეთ $count×';
  }

  @override
  String get azkarTapToCount => 'დათვლისთვის შეეხეთ ბარათს';

  @override
  String get azkarDone => 'დასრულდა';

  @override
  String get azkarAllDone => 'ყველაფერი დასრულდა. ალლაჰმა მიგიღოთ.';

  @override
  String get azkarReset => 'თავიდან დაწყება';

  @override
  String azkarSource(String source) {
    return 'წყარო: $source';
  }

  @override
  String get azkarCatMorning => 'დილა';

  @override
  String get azkarCatEvening => 'საღამო';

  @override
  String get azkarCatAfterPrayer => 'ლოცვის შემდეგ';

  @override
  String get azkarCatSleep => 'ძილის წინ';

  @override
  String get azkarCatWaking => 'გაღვიძებისას';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'მეჩეთი';

  @override
  String get azkarCatHome => 'სახლიდან გასვლა და შესვლა';

  @override
  String get azkarCatFood => 'ჭამა';

  @override
  String get azkarCatTravel => 'მოგზაურობა';

  @override
  String get azkarCatDistress => 'შფოთვა და ტანჯვა';

  @override
  String get azkarCatForgiveness => 'პატიების თხოვნა';

  @override
  String get azkarCatPraise => 'ალლაჰის დიდება';

  @override
  String get widgetPromptTitle => 'ლოცვის დრო მთავარ ეკრანზე';

  @override
  String get widgetPromptBody =>
      'ნახეთ შემდეგი ლოცვა და ცოცხალი უკუთვლა აპის გახსნის გარეშე.';

  @override
  String get widgetPromptAdd => 'ვიჯეტის დამატება';

  @override
  String get widgetPromptLater => 'მოგვიანებით';

  @override
  String get khatmTitle => 'Khatm-ის დამგეგმავი';

  @override
  String get khatmSubtitle => 'დაასრულეთ მთელი Quran გრაფიკით';

  @override
  String get khatmChoosePlan => 'Quran-ის დასრულება';

  @override
  String khatmDays(int days) {
    return '$days დღეში';
  }

  @override
  String get khatmStart => 'გეგმის დაწყება';

  @override
  String get khatmToday => 'დღევანდელი კითხვა';

  @override
  String khatmPages(int from, int to) {
    return 'გვერდები $from – $to';
  }

  @override
  String get khatmMarkDone => 'დღევანდელი ნაწილი წავიკითხე';

  @override
  String get khatmTodayDone => 'დღევანდელი ნაწილი შესრულებულია';

  @override
  String khatmProgress(int page) {
    return '$page / 604 გვერდი';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'დარჩა $days დღე';
  }

  @override
  String get khatmCurrentPage => 'წაკითხული გვერდები';

  @override
  String get khatmFinished => 'თქვენ დაასრულეთ Quran! ალლაჰმა მიგიღოთ.';

  @override
  String get khatmStartAgain => 'ახალი khatm-ის დაწყება';

  @override
  String khatmCompleted(int count) {
    return 'დასრულებული khatm-ები: $count';
  }

  @override
  String get khatmChangePlan => 'გეგმის შეცვლა';

  @override
  String get qadaTitle => 'Qada ლოცვები';

  @override
  String get qadaSubtitle => 'აღრიცხეთ გამოტოვებული ლოცვები აღსადგენად';

  @override
  String qadaOwedTotal(int count) {
    return 'აღსადგენია $count ლოცვა';
  }

  @override
  String qadaMadeUp(int count) {
    return 'აღდგენილია $count';
  }

  @override
  String get qadaMakeUp => 'ერთი აღვადგინე';

  @override
  String get qadaEstimate => 'გამოტოვებული დღეების დამატება';

  @override
  String get qadaEstimateHint => 'ამატებს თითო ლოცვას დღეში';

  @override
  String get qadaDaysField => 'დღეები';

  @override
  String get qadaAdd => 'დამატება';

  @override
  String khatmPerDay(int pages) {
    return 'დღეში დაახლოებით $pages გვერდი';
  }

  @override
  String get zakatTitle => 'Zakat-ის კალკულატორი';

  @override
  String get zakatSubtitle => 'დანაზოგის 2.5% nisab-ზე მეტი ნაწილიდან';

  @override
  String get zakatAssets => 'რაც გაგაჩნიათ';

  @override
  String get zakatCash => 'ნაღდი ფული და საბანკო ნაშთები';

  @override
  String get zakatGoldGrams => 'ოქრო (გრამი)';

  @override
  String get zakatSilverGrams => 'ვერცხლი (გრამი)';

  @override
  String get zakatInvestments => 'ინვესტიციები და სავაჭრო საქონელი';

  @override
  String get zakatReceivables => 'თქვენთვის გადასახდელი ფული';

  @override
  String get zakatDebts => 'ახლა გადასახდელი ვალები';

  @override
  String get zakatPrices => 'დღევანდელი ფასები (გრამზე)';

  @override
  String get zakatGoldPrice => 'ოქროს ფასი';

  @override
  String get zakatSilverPrice => 'ვერცხლის ფასი';

  @override
  String get zakatNisabBasis => 'Nisab დაფუძნებულია';

  @override
  String get zakatGoldNisab => 'ოქრო (85 გ)';

  @override
  String get zakatSilverNisab => 'ვერცხლი (595 გ)';

  @override
  String get zakatNetWealth => 'Zakat-ის დაქვემდებარებული ქონება';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'გადასახდელი Zakat';

  @override
  String get zakatBelowNisab => 'Nisab-ზე ნაკლებია: Zakat არ არის გადასახდელი.';

  @override
  String get zakatNeedPrice =>
      'Nisab-ის გამოსათვლელად შეიყვანეთ ოქროს ან ვერცხლის ფასი.';

  @override
  String get zakatDisclaimer =>
      'Zakat გადაიხდება სრული მთვარის წლის განმავლობაში დაგროვილ ქონებაზე. განსაკუთრებულ შემთხვევებში მიმართეთ მეცნიერს.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar და თქვენი მარხვა';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan-მდე დარჩა $days დღე';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan-ის $day-ე დღე';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor მთავრდება';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar-მდე';

  @override
  String get ramadanUntilSuhoor => 'Suhoor-ის დასრულებამდე';

  @override
  String get ramadanFastLog => 'ჩემი მარხვა';

  @override
  String ramadanFastCount(int count, int total) {
    return 'მარხული $count / $total დღე';
  }

  @override
  String get ramadanFastHint => 'შეეხეთ დღეს, რომ მარხულად მონიშნოთ.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor-ის შეხსენება';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Fajr-მდე 45 წუთით ადრე, Ramadan-ის განმავლობაში';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor-ის დროა';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr არის $time-ზე. იჭამეთ და დალიეთ მანამდე.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor-ისა და Iftar-ისთვის საჭიროა ლოცვის დრო.';

  @override
  String get ramadanDuaIftar => 'Dua Iftar-ზე';

  @override
  String get azkarCatIftar => 'მარხვის გახსნა';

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
  String get verseOfTheDay => 'დღის Ayah';

  @override
  String get shortcutsNow => 'ახლა';

  @override
  String get shortcutKhatmToday => 'დღევანდელი Quran-ის კითხვა';

  @override
  String get shortcutStartKhatm => 'Khatm-ის დაგეგმვა';

  @override
  String get hifzTitle => 'დაზეპირება';

  @override
  String get hifzSubtitle => 'გაიმეორეთ აიათები, სანამ არ დაგამახსოვრდებათ';

  @override
  String hifzRange(int from, int to) {
    return 'აიათები $from – $to';
  }

  @override
  String get hifzRepeatEach => 'თითოეული აიათის გამეორება';

  @override
  String get hifzRounds => 'მთელი დიაპაზონის გამეორება';

  @override
  String get hifzEndless => 'სანამ არ გავჩერდები';

  @override
  String get hifzHideText => 'არაბული ტექსტის დამალვა';

  @override
  String get hifzHideTextHint => 'შეეხეთ აიათს თვითშემოწმებისთვის';

  @override
  String get hifzStart => 'დაზეპირების დაწყება';

  @override
  String get hifzStop => 'გაჩერება';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'აიათი $ayah · $rep/$reps · წრე $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu და ლოცვის გზამკვლევი';

  @override
  String get guideSubtitle => 'ეტაპობრივად';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'ლოცვა';

  @override
  String get guideNote =>
      'მოცემულია ხშირი სუნიტური პრაქტიკის მიხედვით. სკოლებს შორის ზოგი დეტალი განსხვავდება; მიჰყევით იმას, რაც გასწავლეს.';

  @override
  String guideStep(int n) {
    return 'ნაბიჯი $n';
  }

  @override
  String get wudu1T => 'განზრახვა და Bismillah';

  @override
  String get wudu1B => 'გულში განიზრახეთ wudu-ს აღება, შემდეგ თქვით Bismillah.';

  @override
  String get wudu2T => 'ხელების დაბანა';

  @override
  String get wudu2B => 'დაიბანეთ ორივე ხელი მაჯებამდე სამჯერ, თითებს შორისაც.';

  @override
  String get wudu3T => 'პირის გამოავლება';

  @override
  String get wudu3B => 'პირში წყალი აიღეთ, ამოავლეთ და გადმოანთხიეთ, სამჯერ.';

  @override
  String get wudu4T => 'ცხვირის გამოავლება';

  @override
  String get wudu4B =>
      'მარჯვენა ხელით წყალი ცხვირში ჩაისუნთქეთ და მარცხენათი ამოაფშვინეთ, სამჯერ.';

  @override
  String get wudu5T => 'სახის დაბანა';

  @override
  String get wudu5B =>
      'დაიბანეთ მთელი სახე, თმის ხაზიდან ნიკაპამდე და ყურიდან ყურამდე, სამჯერ.';

  @override
  String get wudu6T => 'მკლავების დაბანა';

  @override
  String get wudu6B =>
      'დაიბანეთ მარჯვენა მკლავი თითის წვერებიდან იდაყვის ჩათვლით სამჯერ, შემდეგ მარცხენა.';

  @override
  String get wudu7T => 'თავის მოსვა';

  @override
  String get wudu7B =>
      'სველი ხელებით მოისვით თავი წინიდან უკან და უკან დაბრუნებით, ერთხელ.';

  @override
  String get wudu8T => 'ყურების მოსვა';

  @override
  String get wudu8B =>
      'საჩვენებელი თითებით მოისვით ყურების შიგნითა მხარე, ცერებით კი უკანა, ერთხელ.';

  @override
  String get wudu9T => 'ფეხების დაბანა';

  @override
  String get wudu9B =>
      'დაიბანეთ მარჯვენა ფეხი კოჭის ჩათვლით სამჯერ, თითებს შორისაც, შემდეგ მარცხენა.';

  @override
  String get wudu10T => 'Dua wudu-ს შემდეგ';

  @override
  String get wudu10B => 'დაადასტურეთ რწმენა და სთხოვეთ ალლაჰს განწმენდა.';

  @override
  String get salah1T => 'ყიბლასკენ მიბრუნება';

  @override
  String get salah1B => 'wudu-თი დადექით ყიბლასკენ და გულში განიზრახეთ ლოცვა.';

  @override
  String get salah2T => 'საწყისი takbir';

  @override
  String get salah2B => 'ასწიეთ ხელები და თქვით Allahu Akbar დასაწყებად.';

  @override
  String get salah3T => 'დგომა და კითხვა';

  @override
  String get salah3B =>
      'მარჯვენა ხელი მარცხენაზე დააწყვეთ. წაიკითხეთ Surah Al-Fatiha, შემდეგ სხვა სურა ან რამდენიმე აიათი.';

  @override
  String get salah4T => 'მოხრა (rukoo)';

  @override
  String get salah4B =>
      'თქვით Allahu Akbar და მოიხარეთ სწორი ზურგით, ხელები მუხლებზე.';

  @override
  String get salah5T => 'rukoo-დან ადგომა';

  @override
  String get salah5B =>
      'ადექით და თქვით პირველი ფრაზა, სწორად დადგომის შემდეგ კი მეორე.';

  @override
  String get salah6T => 'მიწამდე დახრა (sujood)';

  @override
  String get salah6B =>
      'თქვით Allahu Akbar და დაემხეთ შუბლით და ცხვირით, ორივე ხელისგულით, ორივე მუხლით და ფეხის თითებით.';

  @override
  String get salah7T => 'ჯდომა ორ sujood-ს შორის';

  @override
  String get salah7B =>
      'თქვით Allahu Akbar, ცოტა ხნით დაჯექით, შემდეგ ანალოგიურად შეასრულეთ მეორე sujood. ეს ერთ rak\'ah-ს ასრულებს.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'ყოველი მეორე rak\'ah-ის შემდეგ დაჯექით და წაიკითხეთ tashahhud.';

  @override
  String get salah9T => 'ლოცვა-კურთხევა შუამდგომელზე';

  @override
  String get salah9B =>
      'ბოლო ჯდომისას, tashahhud-ის შემდეგ, თქვით კურთხევა წინასწარმეტყველზე ﷺ.';

  @override
  String get salah10T => 'დამასრულებელი salam';

  @override
  String get salah10B =>
      'მიაბრუნეთ სახე მარჯვნივ და შემდეგ მარცხნივ და ორივეჯერ თქვით As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'სავალდებულო rak\'ah-ები: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer შესრულებულია';
  }

  @override
  String get prayerDoneAccept => 'ალაჰმა მიიღოს თქვენი ლოცვა';

  @override
  String prayerDoneToday(int count) {
    return 'დღეს: $count/5 ლოცვა';
  }

  @override
  String get prayerDoneAllFive => 'დღეს ხუთივე ლოცვა შესრულებულია!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ჰასანათი';
  }

  @override
  String get prayerDoneContinue => 'გაგრძელება';

  @override
  String get prayerDoneDouble => 'x2 · რეკლამის ნახვა';

  @override
  String get prayerDoneDoubled => 'გაორმაგდა!';

  @override
  String get alarmStop => 'გაჩერება';

  @override
  String get alarmSwipeHint => 'გასაჩერებლად გადაფურცლეთ ზემოთ ან ქვემოთ';

  @override
  String get alarmOpenApp => 'აპის გახსნა';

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
  String get splashAdsNotice => 'ეს მოქმედება შეიძლება შეიცავდეს რეკლამას';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr-ის შემდეგ და $asr-ის შემდეგ';
  }

  @override
  String get azkarDoneToday => 'დღეს შესრულებულია';

  @override
  String get skinsTitle => 'თემები';

  @override
  String get skinsSettingsSubtitle => 'აპის თემები და თასბიჰის მძივები';

  @override
  String get skinsTabApp => 'აპის თემა';

  @override
  String get skinsTabBeads => 'თასბიჰის მძივები';

  @override
  String get skinEmerald => 'ზურმუხტი';

  @override
  String get skinEmeraldDesc => 'ღრმა ზურმუხტი რბილი ოქროთი';

  @override
  String get skinDesert => 'უდაბნოს მწუხრი';

  @override
  String get skinDesertDesc => 'თბილი ქვიშა, ქარვისფერი შუქი, დიუნები';

  @override
  String get skinMedina => 'მედინას ღამე';

  @override
  String get skinMedinaDesc => 'შუაღამის ინდიგო, ნახევარმთვარე და ვარსკვლავები';

  @override
  String get skinAndalus => 'ანდალუსიური ლალი';

  @override
  String get skinAndalusDesc =>
      'ბორდო და ვარდისფერი ოქრო ცხენისნალისებრი თაღების ქვეშ';

  @override
  String get skinIsfahan => 'ისფაჰანის კრამიტი';

  @override
  String get skinIsfahanDesc => 'ფირუზისფერი კრამიტი რვაქიმიანი ვარსკვლავებით';

  @override
  String get skinAmethyst => 'ამეთვისტო';

  @override
  String get skinAmethystDesc => 'იისფერი ღამე გადახლართული წრეებით';

  @override
  String get skinOnyxGold => 'ონიქსი და ოქრო';

  @override
  String get skinOnyxGoldDesc => 'მუქი შავი, წმინდა ოქროს მესერი და ჩარჩო';

  @override
  String get skinRamadan => 'რამადანის ღამე';

  @override
  String get skinRamadanDesc =>
      'სამეფო ლურჯი, ოქროს ფარნები, გუმბათები და ნახევარმთვარე';

  @override
  String get beadWood => 'აგარის ხე';

  @override
  String get beadJade => 'მწვანე ნეფრიტი';

  @override
  String get beadOnyx => 'შავი ონიქსი';

  @override
  String get beadLapis => 'ლაჟვარდი';

  @override
  String get beadCarnelian => 'წითელი სარდიონი';

  @override
  String get beadPearl => 'მარგალიტი';

  @override
  String get beadAmethyst => 'ამეთვისტო';

  @override
  String get beadTurquoise => 'ფირუზი';

  @override
  String get beadTigersEye => 'ვეფხვის თვალი';

  @override
  String get beadGolden => 'ოქროს ფილიგრანი';

  @override
  String get skinInUse => 'გამოიყენება';

  @override
  String get skinApply => 'გამოყენება';

  @override
  String get skinFree => 'უფასო';

  @override
  String get skinLocked => 'დაბლოკილი';

  @override
  String skinUnlockHasanat(String count) {
    return 'მიაღწიეთ $count Hasanat-ს';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'მიაღწიეთ $count ზიქრს';
  }

  @override
  String get skinWatchAd => 'უყურეთ რეკლამას: სცადეთ 3 დღით';

  @override
  String get skinPremiumOnly => 'მხოლოდ Premium';

  @override
  String get skinGetPremium => 'გახსენით სამუდამოდ Premium-ით';

  @override
  String get skinAdNotReady => 'რეკლამა ჯერ მზად არ არის. სცადეთ ცოტა ხანში.';

  @override
  String skinUnlockedToast(String name) {
    return '$name გაიხსნა!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'თქვენი Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'თქვენი ზიქრი: $count';
  }

  @override
  String get skinChooseBeads => 'აირჩიეთ მძივები';

  @override
  String skinTrialLeft(String time) {
    return 'საცდელი · დარჩა $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name გაიხსნა 3 დღით';
  }

  @override
  String get skinRamadanFreeHint => 'უფასოა ყოველ რამადანს';

  @override
  String get skinsTabFrames => 'ჩარჩოები';

  @override
  String get frameHint => 'ჩარჩო სურას სათაურის გარშემო. ყველა უფასოა.';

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
  String get frameNone => 'ჩარჩოს გარეშე';

  @override
  String get frameCartouche => 'კარტუში';

  @override
  String get frameClassic => 'კლასიკური ოქრო';

  @override
  String get frameMihrab => 'მიჰრაბის თაღი';

  @override
  String get frameOttoman => 'ოსმალური';

  @override
  String get frameStar => 'ვარსკვლავისებრი ბოლოები';

  @override
  String get frameVine => 'ვაზის ორნამენტი';

  @override
  String get frameBeads => 'მარგალიტის ჩარჩო';

  @override
  String get frameRoyal => 'სამეფო გვირგვინი';

  @override
  String get notificationPermissionNeeded =>
      'ამ შეხსენების მისაღებად პარამეტრებში ჩართეთ შეტყობინებები.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'ახალი თემები და მძივები: სცადეთ ყველა უფასოდ 7 დღით. დარჩა $time';
  }

  @override
  String get newBadge => 'ახალი';

  @override
  String get iapSuccessTitle => 'შეძენა დასრულდა';

  @override
  String iapSuccessBody(String product) {
    return '$product ახლა თქვენია. გმადლობთ აპლიკაციის მხარდაჭერისთვის!';
  }

  @override
  String get iapRestoredTitle => 'შეძენა აღდგა';

  @override
  String iapRestoredBody(String product) {
    return '$product ამ მოწყობილობაზე ისევ აქტიურია.';
  }

  @override
  String get iapFailedTitle => 'შეძენა ვერ განხორციელდა';

  @override
  String get iapFailedBody =>
      'თანხა არ ჩამოგჭრიათ. შეამოწმეთ კავშირი და გადახდის მეთოდი და სცადეთ ხელახლა.';

  @override
  String get iapUnlockSkins => 'ყველა თემა და თესბიჰის ბურთულა განბლოკილია';

  @override
  String get iapChooseTheme => 'აირჩიეთ თემა';

  @override
  String get hifzGuide =>
      'შეეხეთ აქ დასამახსოვრებლად: გაიმეორეთ აიები და დამალეთ ტექსტი თავის შესამოწმებლად';

  @override
  String get gotIt => 'გასაგებია';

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
  String get alarmVibrateOnly => 'მხოლოდ ვიბრაცია ამ ლოცვისთვის';

  @override
  String get prayerAlertQuestion => 'როგორ გაცნობოთ ლოცვის დროის შესახებ?';

  @override
  String get prayerAlertAdhan => 'აზანი';

  @override
  String get prayerAlertChangeLater =>
      'ამის შეცვლა შეგიძლიათ თითოეული ლოცვისთვის მთავარ ეკრანზე.';

  @override
  String get inviteFriends => 'მეგობრების მოწვევა';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'მიიღეთ $points ქულა ყოველ დღე, როცა იწვევთ';
  }

  @override
  String get inviteSheetTitle => 'მოიწვიეთ მეგობრები, დააგროვეთ ქულები';

  @override
  String get inviteRewardYou => 'თქვენ — დღეში ერთხელ';

  @override
  String get inviteRewardFriend => 'თქვენი მეგობარი — დაყენებისას';

  @override
  String get inviteDoneToday => 'დღეს მიღებულია, დაბრუნდით ხვალ';

  @override
  String get inviteSheetBody =>
      'გაუზიარეთ Quran Pro, რომ მეგობრებმა არცერთი ნამაზი არ გამოტოვონ. ქულებით იხსნება თემები და თასბიჰის მძივები.';

  @override
  String get inviteShareButton => 'მოწვევის ბმულის გაზიარება';

  @override
  String inviteShareMessage(int points, String link) {
    return 'ასსალამუ ალეიქუმ! ნამაზის დროისთვის ვიყენებ Quran Pro-ს აზანით, ყიბლითა და ყურანით. დააყენე ჩემი ბმულით და მიიღე $points უფასო ქულა: $link';
  }

  @override
  String get inviteWelcomeTitle => 'მისასალმებელი საჩუქარი მეგობრისგან';

  @override
  String get pointsTaskInvite => 'მეგობრის მოწვევა';

  @override
  String get appNewsSetting => 'აპის სიახლეები';

  @override
  String get appNewsSettingSubtitle =>
      'აპის განახლებები და ხანდახან შეხსენებები';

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
