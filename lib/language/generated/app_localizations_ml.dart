// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get week => 'ആഴ്ച';

  @override
  String get month => 'മാസം';

  @override
  String get lifetime => 'ആജീവനാന്തം';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'ജോലിയിൽ നിന്ന് അൽപം വിരമിച്ച് അല്ലാഹുവിനായി സമയം കണ്ടെത്തുക.';

  @override
  String get prayerAlarmDefaultName => 'നമസ്കാരം';

  @override
  String productUnavailable(Object id) {
    return '$id എന്ന ഉൽപ്പന്നം വാങ്ങാൻ ലഭ്യമല്ല.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId വാങ്ങൽ വിജയകരം!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId വാങ്ങൽ പുനഃസ്ഥാപിച്ചു!';
  }

  @override
  String daysCount(Object count) {
    return '$count ദിവസം';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'അടുത്തത്: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'മക്കയിലേക്കുള്ള ദൂരം: $distance കി.മീ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes മിനിറ്റിന് ശേഷം ഓർമ്മിപ്പിക്കുക';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName നമസ്കാരത്തിന്റെ സമയമായി';
  }

  @override
  String roundValue(Object round) {
    return 'റൗണ്ട്: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language തിരഞ്ഞെടുത്തു';
  }

  @override
  String juzNumber(Object juz) {
    return 'ജുസ്അ് $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'പേജ് $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'ഹിസ്ബ് $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ആയത്ത് $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ആയത്തുകൾ';
  }

  @override
  String ayahNo(Object ayah) {
    return 'ആയത്ത് നമ്പർ: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total ആയത്തുകളിൽ $current';
  }

  @override
  String get selectSurah => 'സൂറ തിരഞ്ഞെടുക്കുക';

  @override
  String get meccan => 'മക്കി';

  @override
  String get medinan => 'മദനി';

  @override
  String levelNumber(Object level) {
    return 'ലെവൽ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(സൂറ അൽ-ബഖറ 2:238)';

  @override
  String get text1juz => '1 ജുസ്അ്';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 പേജുകൾ';

  @override
  String get text100dhikr => '100 ദിക്ർ';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 പേജുകൾ';

  @override
  String get text28cclearsky => '28°C - തെളിഞ്ഞ ആകാശം';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 പേജുകൾ';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'കുറിച്ച്';

  @override
  String get aboutQuranPro => 'ഖുർആൻ പ്രോയെക്കുറിച്ച്';

  @override
  String get activity => 'പ്രവർത്തനം';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'പരസ്യം ലോഡ് ചെയ്യുന്നു. അൽപം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get addCustomDhikr => 'സ്വന്തം ദിക്ർ ചേർക്കുക';

  @override
  String get addCustomDhikr2 => 'സ്വന്തം ദിക്ർ ചേർക്കുക';

  @override
  String get addDhikr => 'ദിക്ർ ചേർക്കുക';

  @override
  String get adjustPosition => 'സ്ഥാനം ക്രമീകരിക്കുക';

  @override
  String get afternoon => 'ഉച്ചകഴിഞ്ഞ്';

  @override
  String get alMasjidAlHaram => 'അൽ-മസ്ജിദുൽ ഹറാം';

  @override
  String get alhamdulillahiRabbilAlamin => 'അൽഹംദുലില്ലാഹി റബ്ബിൽ ആലമീൻ';

  @override
  String get alignedToQibla => 'ഖിബ്‌ലയിലേക്ക് നേരെയായി';

  @override
  String get allPraiseIsDueToAllah => 'എല്ലാ സ്തുതിയും അല്ലാഹുവിന്';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'എല്ലാ പ്രീമിയം സൗകര്യങ്ങളും കിഴിവ് വിലയിൽ';

  @override
  String get allInOneQuranApp => 'എല്ലാം ഒന്നിൽ ഖുർആൻ ആപ്പ്';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'എനിക്ക് അല്ലാഹു മതി; അവനല്ലാതെ ആരാധ്യനില്ല';

  @override
  String get allahIsTheGreatest => 'അല്ലാഹു ഏറ്റവും വലിയവൻ';

  @override
  String get allahuAkbar => 'അല്ലാഹു അക്ബർ';

  @override
  String get allahummaSalliAlaMuhammad => 'അല്ലാഹുമ്മ സ്വല്ലി അലാ മുഹമ്മദ്';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'ലൊക്കേഷൻ അനുമതി നൽകുക, അല്ലെങ്കിൽ കരുതൽ സമയക്രമം ഉപയോഗിക്കാൻ വീണ്ടും ശ്രമിക്കുക അമർത്തുക.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'നമസ്കാര സമയങ്ങളും ദൈനംദിന ഓർമ്മപ്പെടുത്തലുകളും ലഭിക്കാൻ അറിയിപ്പുകൾ അനുവദിക്കുക.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'ആപ്പ് പശ്ചാത്തലത്തിൽ പ്രവർത്തിക്കാൻ അനുവദിക്കുക';

  @override
  String get app => 'ആപ്പ്';

  @override
  String get arabic => 'അറബിക്';

  @override
  String get asr => 'അസ്ർ';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'അഊദു ബില്ലാഹി മിനശ്ശൈത്വാനിർ റജീം';

  @override
  String get avg => 'ശരാശരി';

  @override
  String get ayah => 'ആയത്ത്';

  @override
  String get batteryOptimization => 'ബാറ്ററി ഒപ്റ്റിമൈസേഷൻ';

  @override
  String get beautifulWidgets => 'മനോഹരമായ വിജറ്റുകൾ';

  @override
  String get bestValue => 'ഏറ്റവും മികച്ച മൂല്യം';

  @override
  String get blackOnyx => 'കറുത്ത ഓണിക്സ്';

  @override
  String get bookmarks => 'ബുക്ക്മാർക്കുകൾ';

  @override
  String get brightIvoryInterface => 'തിളക്കമുള്ള ഐവറി ഇന്റർഫേസ്';

  @override
  String get calculatingDistance => 'ദൂരം കണക്കാക്കുന്നു...';

  @override
  String get calibrateYourDirection => 'നിങ്ങളുടെ ദിശ ക്രമീകരിക്കുക';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get change => 'മാറ്റുക';

  @override
  String get changeTasbihMode => 'തസ്ബീഹ് മോഡ് മാറ്റണോ?';

  @override
  String get chooseDhikr => 'ദിക്ർ തിരഞ്ഞെടുക്കുക';

  @override
  String get chooseDisplayLanguage => 'ഡിസ്പ്ലേ ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get chooseTheme => 'തീം തിരഞ്ഞെടുക്കുക';

  @override
  String get chooseYourPreferredLanguage => 'ഇഷ്ടമുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get clickOrSwipeToCount =>
      'എണ്ണാൻ ടാപ്പ് ചെയ്യുക അല്ലെങ്കിൽ സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get closeCustomGoal => 'സ്വന്തം ലക്ഷ്യം അടയ്ക്കുക';

  @override
  String get completeAtLeast33Dhikr => 'കുറഞ്ഞത് 33 ദിക്ർ പൂർത്തിയാക്കുക';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'നിങ്ങളുടെ ഹൃദയത്തെ വിശുദ്ധ ഖുർആനുമായി ചേർക്കുക.';

  @override
  String get continueReading => 'വായന തുടരുക';

  @override
  String get countsPerRound => 'ഒരു റൗണ്ടിലെ എണ്ണം';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'വിദഗ്ധമായി രൂപകൽപ്പന ചെയ്ത ആത്മീയ രത്നങ്ങളാൽ നിങ്ങളുടെ ശേഖരം ഒരുക്കുക.';

  @override
  String get current => 'നിലവിലെ';

  @override
  String get current2 => 'നിലവിലെ';

  @override
  String get currentLocationToMecca => 'നിലവിലെ സ്ഥലത്തുനിന്ന് മക്കയിലേക്ക്';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'പുതിയ മോഡിനായി നിലവിലെ പുരോഗതി പുനഃസജ്ജമാക്കും.';

  @override
  String get currentStreak => 'നിലവിലെ സ്ട്രീക്ക്';

  @override
  String get custom => 'ഇഷ്ടാനുസൃതം';

  @override
  String get customDhikr => 'സ്വന്തം ദിക്ർ';

  @override
  String get customGoal => 'സ്വന്തം ലക്ഷ്യം';

  @override
  String get customPrayerSounds => 'ഇഷ്ടാനുസൃത ബാങ്ക് ശബ്ദങ്ങൾ';

  @override
  String get dailyGoal => 'ദൈനംദിന ലക്ഷ്യം';

  @override
  String get dailyQuests => 'ദൈനംദിന ദൗത്യങ്ങൾ';

  @override
  String get dailyQuranReminder => 'ദൈനംദിന ഖുർആൻ ഓർമ്മപ്പെടുത്തൽ';

  @override
  String get dailyReminders => 'ദൈനംദിന ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get dailyTasbih => 'ദൈനംദിന തസ്ബീഹ്';

  @override
  String get dark => 'ഡാർക്ക്';

  @override
  String get dawn => 'പ്രഭാതം';

  @override
  String get debug => 'ഡീബഗ്';

  @override
  String get dhikr => 'ദിക്ർ';

  @override
  String get dhikrActivity => 'ദിക്ർ പ്രവർത്തനം';

  @override
  String get dhuAlHijjah => 'ദുൽഹിജ്ജ';

  @override
  String get dhuAlQadah => 'ദുൽഖഅദ്';

  @override
  String get dhuhr => 'ളുഹ്ർ';

  @override
  String get direction => 'ദിശ';

  @override
  String get disableBatteryOptimization => 'ബാറ്ററി ഒപ്റ്റിമൈസേഷൻ ഓഫാക്കുക';

  @override
  String get disableOptimization => 'ഒപ്റ്റിമൈസേഷൻ ഓഫാക്കുക';

  @override
  String get distance => 'ദൂരം';

  @override
  String get e => 'കി';

  @override
  String get eGHasbunallah => 'ഉദാ. ഹസ്ബുനല്ലാഹ്';

  @override
  String get east => 'കിഴക്ക്';

  @override
  String get enableAutoStart => 'ഓട്ടോ-സ്റ്റാർട്ട് ഓണാക്കുക';

  @override
  String get enableNotifications => 'അറിയിപ്പുകൾ ഓണാക്കുക';

  @override
  String get notificationsEnabled => 'അറിയിപ്പുകൾ ഓണാണ്';

  @override
  String get enableReminders => 'ഓർമ്മപ്പെടുത്തലുകൾ ഓണാക്കുക';

  @override
  String get english => 'ഇംഗ്ലീഷ്';

  @override
  String get enterYourName => 'നിങ്ങളുടെ പേര് നൽകുക';

  @override
  String get equipped => 'ഉപയോഗത്തിലാണ്';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'മികച്ച ഖുർആൻ അനുഭവത്തിന് വേണ്ടതെല്ലാം.';

  @override
  String get fajr => 'ഫജ്ർ';

  @override
  String get feedback => 'അഭിപ്രായം';

  @override
  String get first => 'ആദ്യം';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'ഏറ്റവും കൃത്യമായ ഫലത്തിന്, ഫോൺ നിരപ്പായി പിടിക്കുക, കാന്തിക വസ്തുക്കളിൽ നിന്ന് അകലം പാലിക്കുക.';

  @override
  String get free => 'സൗജന്യം';

  @override
  String get fullBundle => 'പൂർണ്ണ ബണ്ടിൽ';

  @override
  String get getAnAdFreeExperienceForever =>
      'എന്നെന്നേക്കും പരസ്യരഹിത അനുഭവം നേടുക';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'വായിക്കാൻ ഓർമ്മപ്പെടുത്തൽ നേടി സ്ഥിരത നിലനിർത്തുക.';

  @override
  String get getStarted => 'തുടങ്ങാം';

  @override
  String get gloryAndPraiseBeToAllah => 'അല്ലാഹുവിന് പരിശുദ്ധിയും സ്തുതിയും';

  @override
  String get gloryBeToAllah => 'അല്ലാഹു എത്ര പരിശുദ്ധൻ';

  @override
  String get gloryBeToAllahTheMagnificent => 'മഹാനായ അല്ലാഹു എത്ര പരിശുദ്ധൻ';

  @override
  String get goToHome => 'ഹോമിലേക്ക് പോകുക';

  @override
  String get goldenEngraved => 'സ്വർണ്ണ കൊത്തുപണി';

  @override
  String get greenJade => 'പച്ച ജേഡ്';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'ഹനോയ്, വിയറ്റ്നാം';

  @override
  String get haptic => 'വൈബ്രേഷൻ';

  @override
  String get hasanatHub => 'ഹസനാത്ത് കേന്ദ്രം';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'ഹസ്ബിയല്ലാഹു ലാ ഇലാഹ ഇല്ലാ ഹുവ';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'ഹോം';

  @override
  String get howYourDataIsHandled =>
      'നിങ്ങളുടെ വിവരങ്ങൾ എങ്ങനെ കൈകാര്യം ചെയ്യുന്നു';

  @override
  String get iSeekForgivenessFromAllah => 'ഞാൻ അല്ലാഹുവിനോട് പാപമോചനം തേടുന്നു';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'ശപിക്കപ്പെട്ട പിശാചിൽ നിന്ന് ഞാൻ അല്ലാഹുവിൽ അഭയം തേടുന്നു';

  @override
  String get immediateAlerts => 'ഉടനടി അറിയിപ്പുകൾ';

  @override
  String get inTheNameOfAllah => 'അല്ലാഹുവിന്റെ നാമത്തിൽ';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'തീർച്ചയായും നാം അല്ലാഹുവിന്റേതാണ്, അവനിലേക്ക് തന്നെ മടങ്ങുന്നു';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'ഇന്നാ ലില്ലാഹി വ ഇന്നാ ഇലൈഹി റാജിഊൻ';

  @override
  String get isha => 'ഇശാ';

  @override
  String get jumadaAlAwwal => 'ജമാദുൽ അവ്വൽ';

  @override
  String get jumadaAlThani => 'ജമാദുൽ ആഖിർ';

  @override
  String get juz => 'ജുസ്അ്';

  @override
  String get juz2 => 'ജുസ്അ്';

  @override
  String get keepAdhanAlarmsReliable =>
      'ബാങ്ക് അലാറങ്ങൾ വിശ്വസനീയമായി നിലനിർത്തുക';

  @override
  String get keepItUpYouReDoingGreat =>
      'ഇങ്ങനെ തുടരൂ! നിങ്ങൾ ഗംഭീരമായി ചെയ്യുന്നു.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'ആപ്പ് അടച്ചാലും ബാങ്ക് വിളി വിശ്വസനീയമായി ലഭിക്കട്ടെ.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => 'ലാ ഹൗല വലാ ഖുവ്വത ഇല്ലാ ബില്ലാഹ്';

  @override
  String get laIlahaIllallah => 'ലാ ഇലാഹ ഇല്ലല്ലാഹ്';

  @override
  String get language => 'ഭാഷ';

  @override
  String get lapisLazuli => 'ലാപിസ് ലാസുലി';

  @override
  String get last7Days => 'കഴിഞ്ഞ 7 ദിവസം';

  @override
  String get later => 'പിന്നീട്';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'ഖുർആനുമായുള്ള നിങ്ങളുടെ മനോഹര യാത്ര തുടങ്ങാം.';

  @override
  String get letSPersonalizeYourExperience =>
      'നിങ്ങളുടെ അനുഭവം\nഇഷ്ടാനുസൃതമാക്കാം';

  @override
  String get light => 'ലൈറ്റ്';

  @override
  String get lightMode => 'ലൈറ്റ് മോഡ്';

  @override
  String get listenToOrReadAnyAyahToday =>
      'ഇന്ന് ഏതെങ്കിലും ആയത്ത് കേൾക്കുകയോ വായിക്കുകയോ ചെയ്യുക';

  @override
  String get locating => 'സ്ഥാനം കണ്ടെത്തുന്നു...';

  @override
  String get location => 'ലൊക്കേഷൻ';

  @override
  String get locationPermissionsAreDenied => 'ലൊക്കേഷൻ അനുമതി നിഷേധിച്ചു';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'ലൊക്കേഷൻ അനുമതി ശാശ്വതമായി നിഷേധിച്ചിരിക്കുന്നു.';

  @override
  String get locationServicesAreDisabled => 'ലൊക്കേഷൻ സേവനങ്ങൾ ഓഫാണ്.';

  @override
  String get longestStreak => 'ഏറ്റവും നീണ്ട സ്ട്രീക്ക്';

  @override
  String get maghrib => 'മഗ്‌രിബ്';

  @override
  String get maybeLater => 'പിന്നീടാകാം';

  @override
  String get meccaSaudiArabia => 'മക്ക, സൗദി അറേബ്യ';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'എന്റെ റബ്ബേ, പൊറുക്കുകയും കരുണ ചെയ്യുകയും ചെയ്യേണമേ';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'എന്റെ റബ്ബേ, നീ ഇറക്കുന്ന ഏതൊരു നന്മയ്ക്കും ഞാൻ ആവശ്യക്കാരനാണ്';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'എന്റെ റബ്ബേ, എനിക്ക് അറിവ് വർദ്ധിപ്പിച്ചു തരേണമേ';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'എന്റെ റബ്ബേ, എളുപ്പമാക്കേണമേ, പ്രയാസമാക്കരുതേ';

  @override
  String get n => 'വ';

  @override
  String get nameOptional => 'പേര് (നിർബന്ധമല്ല)';

  @override
  String get next => 'അടുത്തത്';

  @override
  String get nextDhikr => 'അടുത്ത ദിക്ർ';

  @override
  String get nextPrayer => 'അടുത്ത നമസ്കാരം';

  @override
  String get night => 'രാത്രി';

  @override
  String get nightEmeraldInterface => 'രാത്രി മരതക ഇന്റർഫേസ്';

  @override
  String get noBookmarksYet => 'ബുക്ക്മാർക്കുകൾ ഒന്നുമില്ല';

  @override
  String get noon => 'ഉച്ച';

  @override
  String get north => 'വടക്ക്';

  @override
  String get northeast => 'വടക്കുകിഴക്ക്';

  @override
  String get northwest => 'വടക്കുപടിഞ്ഞാറ്';

  @override
  String get notificationsAlarm => 'അറിയിപ്പുകളും അലാറവും';

  @override
  String get notificationsForPrayerTimes =>
      'നമസ്കാര സമയങ്ങൾക്കുള്ള അറിയിപ്പുകൾ';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'അല്ലാഹുവേ, മുഹമ്മദ് നബിക്ക് സ്വലാത്ത് ചൊരിയേണമേ';

  @override
  String get oEverLivingOSustainer =>
      'എന്നെന്നും ജീവിക്കുന്നവനേ, സർവ്വത്തെയും നിലനിർത്തുന്നവനേ';

  @override
  String get openAutoStart => 'ഓട്ടോ-സ്റ്റാർട്ട് തുറക്കുക';

  @override
  String get optimizeAdhanPerformance => 'ബാങ്ക് പ്രവർത്തനം മെച്ചപ്പെടുത്തുക';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'ഞങ്ങളുടെ റബ്ബേ, ഈ ലോകത്ത് ഞങ്ങൾക്ക് നന്മ നൽകേണമേ';

  @override
  String get page => 'പേജ്';

  @override
  String get pearl => 'മുത്ത്';

  @override
  String get personalizeYourAdhanNotifications =>
      'നിങ്ങളുടെ ബാങ്ക് അറിയിപ്പുകൾ ഇഷ്ടാനുസൃതമാക്കുക';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'സർവ്വലോക രക്ഷിതാവായ അല്ലാഹുവിന് സ്തുതി';

  @override
  String get prayerAlarms => 'നമസ്കാര അലാറങ്ങൾ';

  @override
  String get prayerSchedule => 'നമസ്കാര സമയക്രമം';

  @override
  String get prayerTimeNotifications => 'നമസ്കാര സമയ അറിയിപ്പുകൾ';

  @override
  String get prayerTimesAreLoading => 'നമസ്കാര സമയങ്ങൾ ലോഡ് ചെയ്യുന്നു';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'നമസ്കാര സമയങ്ങൾ, ഖിബ്‌ല, ഖുർആൻ വായന, തസ്ബീഹ് — എല്ലാം ഒരൊറ്റ ദൈനംദിന കൂട്ടാളിയിൽ.';

  @override
  String get prayerQuranQibla => 'നമസ്കാരം • ഖുർആൻ • ഖിബ്‌ല';

  @override
  String get premiumThemes => 'പ്രീമിയം തീമുകൾ';

  @override
  String get preparingYourSpiritualJourney =>
      'നിങ്ങളുടെ ആത്മീയ യാത്ര ഒരുക്കുന്നു...';

  @override
  String get previousDhikr => 'മുൻ ദിക്ർ';

  @override
  String get privacyChoices => 'സ്വകാര്യതാ ഓപ്ഷനുകൾ';

  @override
  String get privacyPolicy => 'സ്വകാര്യതാ നയം';

  @override
  String get qibla => 'ഖിബ്‌ല';

  @override
  String get qiblaFinder => 'ഖിബ്‌ല കണ്ടെത്തൽ';

  @override
  String get qiblaMap => 'ഖിബ്‌ല മാപ്പ്';

  @override
  String get quran => 'ഖുർആൻ';

  @override
  String get quranPlayback => 'ഖുർആൻ പ്ലേബാക്ക്';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'നമസ്കാര സമയങ്ങൾ, ഖിബ്‌ല, ഖുർആൻ വായന, തസ്ബീഹ് എന്നിവ ലളിതമായ ഒരു ദൈനംദിന കൂട്ടാളിയിലേക്ക് ഖുർആൻ പ്രോ കൊണ്ടുവരുന്നു.';

  @override
  String get quranProPreferences => 'ഖുർആൻ പ്രോ മുൻഗണനകൾ';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'ഖുർആൻ പ്രോ ഓൺബോർഡിംഗ്, പുരോഗതി മുൻഗണനകൾ ഈ ഉപകരണത്തിൽ തന്നെ സൂക്ഷിക്കുന്നു. സ്ഥിരതയും ഗുണനിലവാരവും മെച്ചപ്പെടുത്താൻ അനലിറ്റിക്സ് ഉപയോഗിച്ചേക്കാം.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'ഖുർആൻ പ്രോ നിങ്ങളുടെ തസ്ബീഹ് പുരോഗതി ഈ ഉപകരണത്തിൽ തന്നെ സൂക്ഷിക്കുന്നു. ആപ്പിന്റെ സ്ഥിരതയും ഉൽപ്പന്ന ഗുണനിലവാരവും മെച്ചപ്പെടുത്താൻ അനലിറ്റിക്സ് ഉപയോഗിച്ചേക്കാം.';

  @override
  String get quranRecitation => 'ഖുർആൻ പാരായണം';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'റബ്ബനാ ആതിനാ ഫിദ്ദുൻയാ ഹസനഃ';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'റബ്ബി ഇന്നീ ലിമാ അൻസൽത ഇലയ്യ മിൻ ഖൈരിൻ ഫഖീർ';

  @override
  String get rabbiYassirWaLaTuassir => 'റബ്ബി യസ്സിർ വലാ തുഅസ്സിർ';

  @override
  String get rabbiZidniIlma => 'റബ്ബി സിദ്നീ ഇൽമാ';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'റബ്ബിഗ്ഫിർ വർഹം വ അൻത ഖൈറുർ റാഹിമീൻ';

  @override
  String get rabiAlAwwal => 'റബീഉൽ അവ്വൽ';

  @override
  String get rabiAlThani => 'റബീഉൽ ആഖിർ';

  @override
  String get rateApp => 'ആപ്പ് റേറ്റ് ചെയ്യുക';

  @override
  String get rateQuranPro => 'ഖുർആൻ പ്രോ റേറ്റ് ചെയ്യുക';

  @override
  String get readListen => 'വായിക്കൂ, കേൾക്കൂ';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'മനോഹരമായ പാരായണങ്ങളോടെ ഖുർആൻ വായിക്കുക.';

  @override
  String get recent => 'അടുത്തിടെ';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo, Huawei ഫോണുകൾക്ക് ശുപാർശ ചെയ്യുന്നു';

  @override
  String get redCarnelian => 'ചുവന്ന കാർണീലിയൻ';

  @override
  String get remindMeAt => 'ഓർമ്മിപ്പിക്കേണ്ട സമയം';

  @override
  String get removeAds => 'പരസ്യങ്ങൾ നീക്കുക';

  @override
  String get requestingLocationPermission =>
      'ലൊക്കേഷൻ അനുമതി ആവശ്യപ്പെടുന്നു...';

  @override
  String get reset => 'പുനഃസജ്ജമാക്കുക';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get returnToCompass => 'കോമ്പസിലേക്ക് മടങ്ങുക';

  @override
  String get s => 'തെ';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String get saveGoal => 'ലക്ഷ്യം സേവ് ചെയ്യുക';

  @override
  String get searchSurahNumberArabic => 'സൂറ, നമ്പർ, അറബി തിരയുക...';

  @override
  String get searchSurah => 'സൂറ തിരയുക...';

  @override
  String get selectLanguage => 'ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get selectTheThemeYouLike => 'ഇഷ്ടമുള്ള തീം തിരഞ്ഞെടുക്കുക';

  @override
  String get selectYourBead => 'നിങ്ങളുടെ മണി തിരഞ്ഞെടുക്കുക';

  @override
  String get shop => 'ഷോപ്പ്';

  @override
  String get shopCustomization => 'ഷോപ്പും ഇഷ്ടാനുസൃതമാക്കലും';

  @override
  String get sound => 'ശബ്ദം';

  @override
  String get south => 'തെക്ക്';

  @override
  String get southeast => 'തെക്കുകിഴക്ക്';

  @override
  String get southwest => 'തെക്കുപടിഞ്ഞാറ്';

  @override
  String get specialOccasionsAndMore => 'പ്രത്യേക അവസരങ്ങളും മറ്റും';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'പ്രൊഡക്ഷൻ ലിസ്റ്റിംഗ് തയ്യാറാകുമ്പോൾ സ്റ്റോർ റേറ്റിംഗ് ബന്ധിപ്പിക്കും.';

  @override
  String get subhanallahiWaBihamdihi => 'സുബ്ഹാനല്ലാഹി വ ബിഹംദിഹി';

  @override
  String get subhanallahilAzim => 'സുബ്ഹാനല്ലാഹിൽ അളീം';

  @override
  String get sunset => 'സൂര്യാസ്തമയം';

  @override
  String get supportQuranProOnTheStore =>
      'സ്റ്റോറിൽ ഖുർആൻ പ്രോയെ പിന്തുണയ്ക്കുക';

  @override
  String get surah => 'സൂറ';

  @override
  String get tasbih => 'തസ്ബീഹ്';

  @override
  String get tasbihSettings => 'തസ്ബീഹ് ക്രമീകരണങ്ങൾ';

  @override
  String get tellUsWhatToImprove => 'എന്ത് മെച്ചപ്പെടുത്തണമെന്ന് പറയൂ';

  @override
  String get termsOfUse => 'ഉപയോഗ നിബന്ധനകൾ';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'ഖുർആൻ പ്രോ ഉപയോഗിച്ചതിന് നന്ദി. പ്രൊഡക്ഷൻ സ്റ്റോർ ലിസ്റ്റിംഗ് തയ്യാറാകുമ്പോൾ സ്റ്റോർ റേറ്റിംഗ് ബന്ധിപ്പിക്കും.';

  @override
  String get thereIsNoDeityExceptAllah => 'അല്ലാഹുവല്ലാതെ ആരാധ്യനില്ല';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'അല്ലാഹുവിനെക്കൊണ്ടല്ലാതെ ഒരു ശക്തിയും കഴിവുമില്ല';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'ഓർമ്മപ്പെടുത്തലുകൾ ക്രമീകരിക്കാനും നിങ്ങളുടെ പുരോഗതി രേഖപ്പെടുത്താനും ഇത് സഹായിക്കുന്നു.';

  @override
  String get tigerSEye => 'കടുവക്കണ്ണ്';

  @override
  String get today => 'ഇന്ന്';

  @override
  String get total => 'ആകെ';

  @override
  String get totalHasanat => 'ആകെ ഹസനാത്ത്';

  @override
  String get trackProgress => 'പുരോഗതി രേഖപ്പെടുത്തുക';

  @override
  String get trackYourReadingAndAchievements =>
      'നിങ്ങളുടെ വായനയും നേട്ടങ്ങളും രേഖപ്പെടുത്തുക.';

  @override
  String get tryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get undo => 'പഴയപടിയാക്കുക';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'എല്ലാ ആപ്പ് തീമുകളും ഇഷ്ടാനുസൃതമാക്കലുകളും അൺലോക്ക് ചെയ്യുക';

  @override
  String get usageGuidelines => 'ഉപയോഗ മാർഗ്ഗനിർദ്ദേശങ്ങൾ';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'വ്യക്തിപരമായ ആരാധന, പഠനം, ദൈനംദിന ഇസ്ലാമിക ചിട്ടകൾ എന്നിവയ്ക്കായി ഖുർആൻ പ്രോ ആദരവോടെ ഉപയോഗിക്കുക.';

  @override
  String get viewAll => 'എല്ലാം കാണുക';

  @override
  String get w => 'പ';

  @override
  String get welcome => 'സ്വാഗതം';

  @override
  String get west => 'പടിഞ്ഞാറ്';

  @override
  String get yaHayyuYaQayyum => 'യാ ഹയ്യു യാ ഖയ്യൂം';

  @override
  String get youReAllSet => 'എല്ലാം തയ്യാറായി!';

  @override
  String get yourProgress => 'നിങ്ങളുടെ പുരോഗതി';

  @override
  String get continueLabel => 'തുടരുക';

  @override
  String get amethyst => 'അമേത്തിസ്റ്റ്';

  @override
  String get indonesian => 'ഇന്തോനേഷ്യൻ';

  @override
  String get turkish => 'ടർക്കിഷ്';

  @override
  String get vietnamese => 'വിയറ്റ്നാമീസ്';

  @override
  String get turquoise => 'ടർക്കോയ്സ്';

  @override
  String get wood => 'മരം';

  @override
  String get left => 'ബാക്കി';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'നിങ്ങളുടെ ഹോം സ്ക്രീനിൽ പ്രചോദിതരായിരിക്കൂ.';

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get rounds => 'റൗണ്ടുകൾ';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'നമസ്കാര ഓർമ്മപ്പെടുത്തലുകളും ഫുൾ-സ്ക്രീൻ അലാറവും';

  @override
  String get holyMessage => 'ദൈനംദിന ഓർമ്മപ്പെടുത്തൽ';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'എല്ലാ ആപ്പ് ക്രമീകരണങ്ങളും ഒരിടത്ത്';

  @override
  String get aboutQuranProDescription =>
      'നമസ്കാര സമയം, ഖിബ്‌ല, Quran വായന, Tasbih എന്നിവ ഒരു ദൈനംദിന കൂട്ടുകാരനിൽ.';

  @override
  String get feedbackDescription =>
      'support@quranpro.app ലേക്ക് അഭിപ്രായം അയയ്ക്കുക. നിങ്ങളുടെ നിർദ്ദേശങ്ങൾ നമസ്കാരം, Quran, ഖിബ്‌ല, Tasbih എന്നിവ മെച്ചപ്പെടുത്താൻ സഹായിക്കുന്നു.';

  @override
  String get stopAudio => 'ഓഡിയോ നിർത്തുക';

  @override
  String get previousAyah => 'മുൻ ആയത്ത്';

  @override
  String get nextAyah => 'അടുത്ത ആയത്ത്';

  @override
  String get reminderRing => 'ശബ്ദം ഓൺ';

  @override
  String get reminderVibrate => 'വൈബ്രേഷൻ മാത്രം';

  @override
  String get reminderSilent => 'ഓഫ്';

  @override
  String get darkMode => 'ഡാർക്ക് മോഡ്';

  @override
  String get unlimited => 'പരിധിയില്ല';

  @override
  String get skip => 'ഒഴിവാക്കുക';

  @override
  String get productUnavailableFriendly =>
      'ഈ ഇനം ഇപ്പോൾ ലഭ്യമല്ല. പിന്നീട് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get restorePurchases => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കുക';

  @override
  String get calibratingCompass =>
      'കാലിബ്രേറ്റ് ചെയ്യുന്നു… ഫോൺ 8 ആകൃതിയിൽ ചലിപ്പിക്കുക';

  @override
  String get estimatedLocation => 'ഏകദേശ സ്ഥലം';

  @override
  String get exploreMore => 'പര്യവേക്ഷണം';

  @override
  String get dailyToolkit => 'ദൈനംദിന ഇസ്ലാമിക ഉപകരണങ്ങൾ';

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
  String get namesOfAllah => 'അല്ലാഹുവിന്റെ 99 നാമങ്ങൾ';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'പേരുകളോ അർത്ഥങ്ങളോ തിരയുക';

  @override
  String get noNamesFound => 'പേരുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get islamicCalendar => 'ഇസ്ലാമിക് കലണ്ടർ';

  @override
  String get hijriCalendarSubtitle => 'Hijri തീയതികളും ഇസ്ലാമിക സംഭവങ്ങളും';

  @override
  String get upcomingIslamicEvents => 'വരാനിരിക്കുന്ന സംഭവങ്ങൾ';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസത്തിനുള്ളിൽ',
      one: 'നാളെ',
      zero: 'ഇന്ന്',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'ഇസ്ലാമിക പുതുവർഷം';

  @override
  String get eventAshura => 'ആശൂറാ ദിനം';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra, Mi\'raj';

  @override
  String get eventMidShaban => 'Sha\'ban മധ്യം';

  @override
  String get eventRamadanStart => 'Ramadan ആരംഭം';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'അറഫാ ദിനം';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri തീയതികൾ കണക്കാക്കിയവയാണ് (Umm al-Qura); നിങ്ങളുടെ പ്രാദേശിക മാസപ്പിറവി ദർശനത്തിൽ നിന്ന് ഒരു ദിവസം വ്യത്യാസപ്പെടാം.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'നിങ്ങളിൽ ഏറ്റവും നല്ലവർ ഏറ്റവും നല്ല സ്വഭാവവും പെരുമാറ്റവും ഉള്ളവരാണ്. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'അല്ലാഹു നിങ്ങളുടെ രൂപങ്ങളെയും സമ്പത്തിനെയും നോക്കുന്നില്ല; മറിച്ച് നിങ്ങളുടെ ഹൃദയങ്ങളെയും പ്രവൃത്തികളെയുമാണ് നോക്കുന്നത്. (Muslim)';

  @override
  String get holyMessageText3 =>
      'അല്ലാഹുവിന് ഏറ്റവും പ്രിയപ്പെട്ട കർമ്മങ്ങൾ, ചെറുതാണെങ്കിലും ഏറ്റവും തുടർച്ചയുള്ളവയാണ്. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'ദയ വിശ്വാസത്തിന്റെ അടയാളമാണ്; ദയയില്ലാത്തവന് വിശ്വാസമില്ല. (Muslim)';

  @override
  String get holyMessageText5 =>
      'നല്ലത് പറയുക, അല്ലെങ്കിൽ മൗനം പാലിക്കുക. (Bukhari)';

  @override
  String get aboutTagline =>
      'നമസ്കാരം, Quran, അല്ലാഹുവിനെ സ്മരിക്കൽ എന്നിവയ്ക്കുള്ള നിങ്ങളുടെ ദൈനംദിന കൂട്ടുകാരൻ.';

  @override
  String get aboutFeaturesTitle => 'ഉള്ളിൽ എന്തൊക്കെ';

  @override
  String get aboutFeaturePrayerTitle => 'നമസ്കാര സമയവും Adhan ഉം';

  @override
  String get aboutFeaturePrayerBody =>
      'നിങ്ങളുടെ സ്ഥലത്തിനനുസരിച്ച് കൃത്യമായ സമയം, ഫുൾ-സ്ക്രീൻ Adhan അലാറങ്ങളോടെ.';

  @override
  String get aboutFeatureQiblaTitle => 'ഖിബ്‌ല ദിശ';

  @override
  String get aboutFeatureQiblaBody =>
      'നിങ്ങൾ എവിടെയായാലും കഅ്ബയിലേക്ക് ചൂണ്ടുന്ന കോമ്പസ്.';

  @override
  String get aboutFeatureQuranTitle => 'Quran വായിക്കുക';

  @override
  String get aboutFeatureQuranBody =>
      '114 സൂറകളും, നിർത്തിയിടത്ത് നിന്ന് തുടരാൻ ബുക്ക്മാർക്കുകളും.';

  @override
  String get aboutFeatureTasbihTitle => 'ഡിജിറ്റൽ Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'ഒറ്റ ടാപ്പിൽ നിങ്ങളുടെ dhikr എണ്ണുക.';

  @override
  String get aboutFeatureNamesTitle => '99 നാമങ്ങളും ഇസ്ലാമിക് കലണ്ടറും';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri തീയതികൾ, ഇസ്ലാമിക അവധിദിനങ്ങൾ.';

  @override
  String get aboutFeatureReminderTitle =>
      'ദൈനംദിന ഓർമ്മപ്പെടുത്തലുകളും സ്ട്രീക്കുകളും';

  @override
  String get aboutFeatureReminderBody =>
      'എല്ലാ ദിവസവും ഒരു ഹദീസും, സ്ഥിരത പാലിക്കാൻ സഹായിക്കുന്ന സ്ട്രീക്കുകളും.';

  @override
  String get prayerTracker => 'നമസ്കാര ട്രാക്കർ';

  @override
  String get prayerTrackerSubtitle => 'നമസ്കരിച്ചാൽ അടയാളപ്പെടുത്തുക';

  @override
  String prayedToday(int count) {
    return 'ഇന്ന് $count/5 നമസ്കരിച്ചു';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer നമസ്കരിച്ചതായി അടയാളപ്പെടുത്തുക';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer ഇതുവരെ ആരംഭിച്ചിട്ടില്ല';
  }

  @override
  String get tapTimelineToMark =>
      'അടയാളപ്പെടുത്താൻ നമസ്കാര സമയത്തിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer നമസ്കരിച്ചതായി അടയാളപ്പെടുത്തി (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസത്തെ സ്ട്രീക്ക്',
      one: '1 ദിവസത്തെ സ്ട്രീക്ക്',
      zero: 'ഇതുവരെ സ്ട്രീക്ക് ഇല്ല',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'പൂർത്തീകരണം';

  @override
  String get totalPrayersLogged => 'രേഖപ്പെടുത്തിയ നമസ്കാരങ്ങൾ';

  @override
  String get todayPrayers => 'ഇന്ന്';

  @override
  String get fullDayStreakHint =>
      'അഞ്ച് നമസ്കാരവും അടയാളപ്പെടുത്തിയ ദിവസങ്ങളാണ് സ്ട്രീക്കിൽ കണക്കാക്കുന്നത്.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'പരസ്യങ്ങളുടെ തടസ്സമില്ലാതെ നിങ്ങളുടെ ആരാധനയിൽ പൂർണ്ണമായി ശ്രദ്ധിക്കൂ.';

  @override
  String get paywallChoosePlan => 'നിങ്ങളുടെ പ്ലാൻ തിരഞ്ഞെടുക്കുക';

  @override
  String paywallContinue(String price) {
    return 'തുടരുക · $price';
  }

  @override
  String get paywallOneTimeNote => 'ഒറ്റത്തവണ പേയ്‌മെന്റ്. സബ്സ്ക്രിപ്ഷൻ അല്ല.';

  @override
  String get paywallBenefitNoAds => 'ഒരു സ്ക്രീനിലും പരസ്യങ്ങളില്ല';

  @override
  String get paywallBenefitFocus =>
      'തടസ്സമില്ലാതെ Quran വായിക്കുകയും നമസ്കരിക്കുകയും ചെയ്യുക';

  @override
  String get paywallBenefitLifetime =>
      'ഒരിക്കൽ അടയ്ക്കുക, എന്നേക്കും സ്വന്തമാക്കുക';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro യുടെ ഭാവി അപ്‌ഡേറ്റുകളെ പിന്തുണയ്ക്കുക';

  @override
  String get paywallLifetime => 'ആജീവനാന്തം';

  @override
  String get periodModeTitle => 'ആർത്തവ മോഡ്';

  @override
  String get periodModeOff =>
      'നമസ്കരിക്കാത്ത ദിവസങ്ങളിൽ ട്രാക്കിംഗ് താൽക്കാലികമായി നിർത്തുക. നിങ്ങളുടെ സ്ട്രീക്ക് നിലനിൽക്കും.';

  @override
  String periodModeOn(String date) {
    return '$date മുതൽ ഓൺ. ഈ ദിവസങ്ങൾ നിങ്ങളുടെ സ്ട്രീക്ക് മുറിക്കില്ല.';
  }

  @override
  String get periodExcusedDay => 'ഇളവ്';

  @override
  String get periodLongPressHint =>
      'ഒരു തീയതി ഇളവുള്ള ദിവസമായി അടയാളപ്പെടുത്താൻ ദീർഘനേരം അമർത്തുക.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'ഇന്ന് വെള്ളിയാഴ്ചയാണ്: Jumu\'ah-ക്ക് ഒരുങ്ങുക, Surah Al-Kahf വായിക്കുക.';

  @override
  String get fridayReminderSetting => 'വെള്ളിയാഴ്ച ഓർമ്മപ്പെടുത്തൽ';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah, Surah Al-Kahf, വെള്ളി 10:00';

  @override
  String get azkarMorning => 'പ്രഭാത Azkar';

  @override
  String get azkarEvening => 'സായാഹ്ന Azkar';

  @override
  String get azkarMorningReminderBody =>
      'പ്രഭാത സ്മരണയോടെ നിങ്ങളുടെ ദിവസം തുടങ്ങൂ.';

  @override
  String get azkarEveningReminderBody => 'സായാഹ്ന സ്മരണയുടെ സമയമായി.';

  @override
  String get azkarReminderSetting => 'Azkar ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get azkarReminderSettingSubtitle => 'രാവിലെ 7:00, വൈകുന്നേരം 17:00';

  @override
  String get islamicRemindersChannel => 'ഇസ്ലാമിക ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get addHomeWidget => 'ഹോം സ്ക്രീൻ വിജറ്റ് ചേർക്കുക';

  @override
  String get addHomeWidgetSubtitle =>
      'അടുത്ത നമസ്കാരവും കൗണ്ട്ഡൗണും ഒറ്റ നോട്ടത്തിൽ';

  @override
  String get addHomeWidgetUnsupported =>
      'നിങ്ങളുടെ ലോഞ്ചറിന് ആപ്പിൽ നിന്ന് വിജറ്റുകൾ ചേർക്കാനാവില്ല. ഹോം സ്ക്രീനിൽ ദീർഘനേരം അമർത്തി, വിജറ്റുകൾ തുറന്ന് Quran Pro തിരഞ്ഞെടുക്കുക.';

  @override
  String get countdownNotification => 'അറിയിപ്പുകളിൽ കൗണ്ട്ഡൗൺ';

  @override
  String get countdownNotificationSubtitle =>
      'അടുത്ത നമസ്കാരവും ബാക്കി സമയവും അറിയിപ്പ് ബാറിൽ നിലനിർത്തുക';

  @override
  String get azkarTitle => 'Duas & Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim-ൽ നിന്നുള്ള ദൈനംദിന സ്മരണ';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× ആവർത്തിക്കുക';
  }

  @override
  String get azkarTapToCount => 'എണ്ണാൻ കാർഡിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String get azkarDone => 'പൂർത്തിയായി';

  @override
  String get azkarAllDone =>
      'എല്ലാം പൂർത്തിയായി. അല്ലാഹു നിങ്ങളിൽ നിന്ന് ഇത് സ്വീകരിക്കട്ടെ.';

  @override
  String get azkarReset => 'വീണ്ടും തുടങ്ങുക';

  @override
  String azkarSource(String source) {
    return 'ഉറവിടം: $source';
  }

  @override
  String get azkarCatMorning => 'പ്രഭാതം';

  @override
  String get azkarCatEvening => 'സായാഹ്നം';

  @override
  String get azkarCatAfterPrayer => 'നമസ്കാരത്തിന് ശേഷം';

  @override
  String get azkarCatSleep => 'ഉറങ്ങുന്നതിന് മുമ്പ്';

  @override
  String get azkarCatWaking => 'ഉണരുമ്പോൾ';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'പള്ളി';

  @override
  String get azkarCatHome => 'വീട്ടിൽ നിന്ന് ഇറങ്ങുമ്പോഴും പ്രവേശിക്കുമ്പോഴും';

  @override
  String get azkarCatFood => 'ഭക്ഷണം';

  @override
  String get azkarCatTravel => 'യാത്ര';

  @override
  String get azkarCatDistress => 'ഉത്കണ്ഠയും വിഷമവും';

  @override
  String get azkarCatForgiveness => 'പാപമോചനം തേടൽ';

  @override
  String get azkarCatPraise => 'അല്ലാഹുവിനെ സ്തുതിക്കൽ';

  @override
  String get widgetPromptTitle => 'നിങ്ങളുടെ ഹോം സ്ക്രീനിൽ നമസ്കാര സമയം';

  @override
  String get widgetPromptBody =>
      'ആപ്പ് തുറക്കാതെ അടുത്ത നമസ്കാരവും തത്സമയ കൗണ്ട്ഡൗണും കാണുക.';

  @override
  String get widgetPromptAdd => 'വിജറ്റ് ചേർക്കുക';

  @override
  String get widgetPromptLater => 'പിന്നീടാകാം';

  @override
  String get khatmTitle => 'Khatm പ്ലാനർ';

  @override
  String get khatmSubtitle =>
      'ഷെഡ്യൂൾ അനുസരിച്ച് മുഴുവൻ Quran-ഉം പൂർത്തിയാക്കുക';

  @override
  String get khatmChoosePlan => 'Quran പൂർത്തിയാക്കുക';

  @override
  String khatmDays(int days) {
    return '$days ദിവസം';
  }

  @override
  String get khatmStart => 'പ്ലാൻ തുടങ്ങുക';

  @override
  String get khatmToday => 'ഇന്നത്തെ വായന';

  @override
  String khatmPages(int from, int to) {
    return 'പേജുകൾ $from – $to';
  }

  @override
  String get khatmMarkDone => 'ഇന്നത്തെ ഭാഗം ഞാൻ വായിച്ചു';

  @override
  String get khatmTodayDone => 'ഇന്നത്തെ ഭാഗം പൂർത്തിയായി';

  @override
  String khatmProgress(int page) {
    return '$page / 604 പേജുകൾ';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days ദിവസം ബാക്കി';
  }

  @override
  String get khatmCurrentPage => 'വായിച്ച പേജുകൾ';

  @override
  String get khatmFinished =>
      'നിങ്ങൾ Quran പൂർത്തിയാക്കി! അല്ലാഹു സ്വീകരിക്കട്ടെ.';

  @override
  String get khatmStartAgain => 'പുതിയ Khatm തുടങ്ങുക';

  @override
  String khatmCompleted(int count) {
    return 'പൂർത്തിയാക്കിയ Khatm: $count';
  }

  @override
  String get khatmChangePlan => 'പ്ലാൻ മാറ്റുക';

  @override
  String get qadaTitle => 'Qada നമസ്കാരങ്ങൾ';

  @override
  String get qadaSubtitle =>
      'നഷ്ടപ്പെട്ട നമസ്കാരങ്ങൾ നിർവഹിക്കാൻ ട്രാക്ക് ചെയ്യുക';

  @override
  String qadaOwedTotal(int count) {
    return '$count നമസ്കാരങ്ങൾ നിർവഹിക്കാനുണ്ട്';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count നിർവഹിച്ചു';
  }

  @override
  String get qadaMakeUp => 'ഒന്ന് നിർവഹിച്ചു';

  @override
  String get qadaEstimate => 'നഷ്ടപ്പെട്ട ദിവസങ്ങൾ ചേർക്കുക';

  @override
  String get qadaEstimateHint => 'ഒരു ദിവസത്തിന് ഓരോ നമസ്കാരം വീതം ചേർക്കുന്നു';

  @override
  String get qadaDaysField => 'ദിവസങ്ങൾ';

  @override
  String get qadaAdd => 'ചേർക്കുക';

  @override
  String khatmPerDay(int pages) {
    return 'പ്രതിദിനം ഏകദേശം $pages പേജുകൾ';
  }

  @override
  String get zakatTitle => 'Zakat കാൽക്കുലേറ്റർ';

  @override
  String get zakatSubtitle => 'nisab-ന് മുകളിലുള്ള സമ്പാദ്യത്തിന്റെ 2.5%';

  @override
  String get zakatAssets => 'നിങ്ങളുടെ ഉടമസ്ഥതയിലുള്ളത്';

  @override
  String get zakatCash => 'പണവും ബാങ്ക് ബാലൻസും';

  @override
  String get zakatGoldGrams => 'സ്വർണ്ണം (ഗ്രാം)';

  @override
  String get zakatSilverGrams => 'വെള്ളി (ഗ്രാം)';

  @override
  String get zakatInvestments => 'നിക്ഷേപങ്ങളും വ്യാപാര വസ്തുക്കളും';

  @override
  String get zakatReceivables => 'നിങ്ങൾക്ക് കിട്ടാനുള്ള പണം';

  @override
  String get zakatDebts => 'ഇപ്പോൾ അടയ്ക്കേണ്ട കടങ്ങൾ';

  @override
  String get zakatPrices => 'ഇന്നത്തെ വില (ഗ്രാമിന്)';

  @override
  String get zakatGoldPrice => 'സ്വർണ്ണ വില';

  @override
  String get zakatSilverPrice => 'വെള്ളി വില';

  @override
  String get zakatNisabBasis => 'nisab അടിസ്ഥാനം';

  @override
  String get zakatGoldNisab => 'സ്വർണ്ണം (85 g)';

  @override
  String get zakatSilverNisab => 'വെള്ളി (595 g)';

  @override
  String get zakatNetWealth => 'Zakat ബാധകമായ സമ്പത്ത്';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'നൽകേണ്ട Zakat';

  @override
  String get zakatBelowNisab => 'nisab-ന് താഴെ: Zakat നൽകേണ്ടതില്ല.';

  @override
  String get zakatNeedPrice =>
      'nisab കണക്കാക്കാൻ സ്വർണ്ണത്തിന്റെയോ വെള്ളിയുടെയോ വില നൽകുക.';

  @override
  String get zakatDisclaimer =>
      'ഒരു പൂർണ്ണ ചാന്ദ്ര വർഷം കൈവശം വച്ച സമ്പത്തിനാണ് Zakat ബാധകം. പ്രത്യേക സാഹചര്യങ്ങളിൽ ഒരു പണ്ഡിതനോട് ചോദിക്കുക.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar, നിങ്ങളുടെ നോമ്പുകൾ';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan-ന് $days ദിവസം';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan $day-ാം ദിവസം';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor അവസാനിക്കുന്നു';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar വരെ';

  @override
  String get ramadanUntilSuhoor => 'Suhoor അവസാനിക്കുന്നത് വരെ';

  @override
  String get ramadanFastLog => 'എന്റെ നോമ്പുകൾ';

  @override
  String ramadanFastCount(int count, int total) {
    return '$total ദിവസത്തിൽ $count നോമ്പ്';
  }

  @override
  String get ramadanFastHint =>
      'ഒരു ദിവസം നോമ്പായി അടയാളപ്പെടുത്താൻ ടാപ്പ് ചെയ്യുക.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor ഓർമ്മപ്പെടുത്തൽ';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramadan സമയത്ത് Fajr-ന് 45 മിനിറ്റ് മുമ്പ്';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor-ന്റെ സമയം';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr $time-ന്. അതിന് മുമ്പ് കഴിക്കുകയും കുടിക്കുകയും ചെയ്യുക.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor-നും Iftar-നും നമസ്കാര സമയം ആവശ്യമാണ്.';

  @override
  String get ramadanDuaIftar => 'Iftar സമയത്തെ Dua';

  @override
  String get azkarCatIftar => 'നോമ്പ് തുറക്കൽ';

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
  String get verseOfTheDay => 'ഇന്നത്തെ ആയത്ത്';

  @override
  String get shortcutsNow => 'ഇപ്പോൾ';

  @override
  String get shortcutKhatmToday => 'ഇന്നത്തെ Quran വായന';

  @override
  String get shortcutStartKhatm => 'Khatm ആസൂത്രണം ചെയ്യുക';

  @override
  String get hifzTitle => 'മനഃപാഠമാക്കൽ';

  @override
  String get hifzSubtitle => 'ആയത്തുകൾ മനസ്സിൽ പതിയുന്നത് വരെ ആവർത്തിക്കുക';

  @override
  String hifzRange(int from, int to) {
    return 'ആയത്തുകൾ $from – $to';
  }

  @override
  String get hifzRepeatEach => 'ഓരോ ആയത്തും ആവർത്തിക്കുക';

  @override
  String get hifzRounds => 'മുഴുവൻ ഭാഗവും ആവർത്തിക്കുക';

  @override
  String get hifzEndless => 'ഞാൻ നിർത്തുന്നത് വരെ';

  @override
  String get hifzHideText => 'അറബി വാചകം മറയ്ക്കുക';

  @override
  String get hifzHideTextHint =>
      'സ്വയം പരിശോധിക്കാൻ ഒരു ആയത്തിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String get hifzStart => 'മനഃപാഠമാക്കൽ തുടങ്ങുക';

  @override
  String get hifzStop => 'നിർത്തുക';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'ആയത്ത് $ayah · $rep/$reps · റൗണ്ട് $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu & Salah ഗൈഡ്';

  @override
  String get guideSubtitle => 'ഘട്ടം ഘട്ടമായി';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'സാധാരണ സുന്നി രീതി പിന്തുടരുന്നു. ചില വിശദാംശങ്ങൾ മദ്ഹബുകൾക്കിടയിൽ വ്യത്യാസപ്പെടും; നിങ്ങൾ പഠിച്ചത് പിന്തുടരുക.';

  @override
  String guideStep(int n) {
    return 'ഘട്ടം $n';
  }

  @override
  String get wudu1T => 'നിയ്യത്തും Bismillah ഉം';

  @override
  String get wudu1B =>
      'wudu ചെയ്യാൻ ഹൃദയത്തിൽ നിയ്യത്ത് വയ്ക്കുക, പിന്നെ Bismillah ചൊല്ലുക.';

  @override
  String get wudu2T => 'കൈകൾ കഴുകുക';

  @override
  String get wudu2B =>
      'രണ്ട് കൈകളും മുഴങ്കൈ വരെ മൂന്ന് തവണ കഴുകുക, വിരലുകൾക്കിടയിലും.';

  @override
  String get wudu3T => 'വായ കഴുകുക';

  @override
  String get wudu3B => 'വായിൽ വെള്ളം എടുത്ത് കുലുക്കി തുപ്പുക, മൂന്ന് തവണ.';

  @override
  String get wudu4T => 'മൂക്ക് കഴുകുക';

  @override
  String get wudu4B =>
      'വലതു കൈ കൊണ്ട് മൂക്കിൽ വെള്ളം വലിച്ചെടുത്ത് ഇടതു കൈ കൊണ്ട് ചീറ്റിക്കളയുക, മൂന്ന് തവണ.';

  @override
  String get wudu5T => 'മുഖം കഴുകുക';

  @override
  String get wudu5B =>
      'മുടിയുടെ അതിര് മുതൽ താടി വരെയും ചെവി മുതൽ ചെവി വരെയും മുഖം മുഴുവൻ മൂന്ന് തവണ കഴുകുക.';

  @override
  String get wudu6T => 'കൈകൾ കഴുകുക';

  @override
  String get wudu6B =>
      'വലതു കൈ വിരൽത്തുമ്പ് മുതൽ മുട്ട് ഉൾപ്പെടെ മൂന്ന് തവണ കഴുകുക, പിന്നെ ഇടതു കൈ.';

  @override
  String get wudu7T => 'തല തടവുക';

  @override
  String get wudu7B =>
      'നനഞ്ഞ കൈകൾ കൊണ്ട് തല മുന്നിൽ നിന്ന് പിന്നിലേക്കും തിരിച്ചും ഒരു തവണ തടവുക.';

  @override
  String get wudu8T => 'ചെവികൾ തടവുക';

  @override
  String get wudu8B =>
      'ചെവിയുടെ ഉൾഭാഗം ചൂണ്ടുവിരൽ കൊണ്ടും പുറംഭാഗം തള്ളവിരൽ കൊണ്ടും ഒരു തവണ തടവുക.';

  @override
  String get wudu9T => 'കാലുകൾ കഴുകുക';

  @override
  String get wudu9B =>
      'വലതു കാൽ കണങ്കാൽ ഉൾപ്പെടെ മൂന്ന് തവണ കഴുകുക, കാൽവിരലുകൾക്കിടയിലും, പിന്നെ ഇടതു കാൽ.';

  @override
  String get wudu10T => 'wudu ന് ശേഷമുള്ള Dua';

  @override
  String get wudu10B =>
      'സാക്ഷ്യം വഹിക്കുകയും അല്ലാഹു നിങ്ങളെ ശുദ്ധീകരിക്കാൻ പ്രാർത്ഥിക്കുകയും ചെയ്യുക.';

  @override
  String get salah1T => 'ഖിബ്‌ലയിലേക്ക് തിരിയുക';

  @override
  String get salah1B =>
      'wudu ഓടെ ഖിബ്‌ലയ്ക്ക് അഭിമുഖമായി നിൽക്കുക, നമസ്കാരത്തിനുള്ള നിയ്യത്ത് ഹൃദയത്തിൽ വയ്ക്കുക.';

  @override
  String get salah2T => 'തുടക്ക takbir';

  @override
  String get salah2B => 'കൈകൾ ഉയർത്തി ആരംഭിക്കാൻ Allahu Akbar എന്ന് പറയുക.';

  @override
  String get salah3T => 'നിൽപ്പും പാരായണവും';

  @override
  String get salah3B =>
      'വലതു കൈ ഇടതിന് മുകളിൽ വയ്ക്കുക. Surah Al-Fatiha ഓതുക, പിന്നെ മറ്റൊരു സൂറയോ കുറച്ച് ആയത്തുകളോ.';

  @override
  String get salah4T => 'കുനിയൽ (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar എന്ന് പറഞ്ഞ് മുതുക് നേരെയാക്കി കൈകൾ മുട്ടുകളിൽ വച്ച് കുനിയുക.';

  @override
  String get salah5T => 'rukoo വിൽ നിന്ന് ഉയരൽ';

  @override
  String get salah5B =>
      'ആദ്യ വാക്യം പറഞ്ഞുകൊണ്ട് നിവരുക, നിവർന്നാൽ രണ്ടാമത്തേത് പറയുക.';

  @override
  String get salah6T => 'സുജൂദ് (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar എന്ന് പറഞ്ഞ് നെറ്റിയും മൂക്കും, രണ്ട് കൈപ്പത്തികളും, രണ്ട് കാൽമുട്ടുകളും, കാൽവിരലുകളും നിലത്ത് വച്ച് സുജൂദ് ചെയ്യുക.';

  @override
  String get salah7T => 'രണ്ട് സുജൂദുകൾക്കിടയിലെ ഇരിപ്പ്';

  @override
  String get salah7B =>
      'Allahu Akbar എന്ന് പറഞ്ഞ് അൽപനേരം ഇരിക്കുക, പിന്നെ അതേ രീതിയിൽ രണ്ടാം sujood ചെയ്യുക. ഇതോടെ ഒരു rak\'ah പൂർത്തിയാകും.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'ഓരോ രണ്ടാം rak\'ah ന് ശേഷവും ഇരുന്ന് tashahhud ഓതുക.';

  @override
  String get salah9T => 'പ്രവാചകന്റെ മേൽ സ്വലാത്ത്';

  @override
  String get salah9B =>
      'അവസാന ഇരിപ്പിൽ, tashahhud ന് ശേഷം, പ്രവാചകന്റെ ﷺ മേൽ സ്വലാത്ത് ചൊല്ലുക.';

  @override
  String get salah10T => 'സമാപന salam';

  @override
  String get salah10B =>
      'മുഖം വലത്തോട്ടും പിന്നെ ഇടത്തോട്ടും തിരിച്ച് ഓരോ തവണയും As-salamu alaykum wa rahmatullah എന്ന് പറയുക.';

  @override
  String get salahRakahs =>
      'നിർബന്ധ rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer പൂർത്തിയായി';
  }

  @override
  String get prayerDoneAccept => 'അല്ലാഹു നിങ്ങളുടെ നമസ്കാരം സ്വീകരിക്കട്ടെ';

  @override
  String prayerDoneToday(int count) {
    return 'ഇന്ന്: $count/5 നമസ്കാരങ്ങൾ';
  }

  @override
  String get prayerDoneAllFive => 'ഇന്നത്തെ അഞ്ച് നമസ്കാരങ്ങളും പൂർത്തിയായി!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count ഹസനാത്ത്';
  }

  @override
  String get prayerDoneContinue => 'തുടരുക';

  @override
  String get prayerDoneDouble => 'x2 · പരസ്യം കാണുക';

  @override
  String get prayerDoneDoubled => 'ഇരട്ടിയായി!';

  @override
  String get alarmStop => 'നിർത്തുക';

  @override
  String get alarmSwipeHint => 'നിർത്താൻ മുകളിലേക്കോ താഴേക്കോ സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get alarmOpenApp => 'ആപ്പ് തുറക്കുക';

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
  String get splashAdsNotice => 'ഈ പ്രവർത്തനത്തിൽ പരസ്യങ്ങൾ അടങ്ങിയിരിക്കാം';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajrന് ശേഷവും $asrന് ശേഷവും';
  }

  @override
  String get azkarDoneToday => 'ഇന്ന് പൂർത്തിയായി';

  @override
  String get skinsTitle => 'സ്കിന്നുകൾ';

  @override
  String get skinsSettingsSubtitle => 'ആപ്പ് സ്കിന്നുകളും തസ്ബീഹ് മണികളും';

  @override
  String get skinsTabApp => 'ആപ്പ് സ്കിൻ';

  @override
  String get skinsTabBeads => 'തസ്ബീഹ് മണികൾ';

  @override
  String get skinEmerald => 'മരതകം';

  @override
  String get skinEmeraldDesc => 'ആഴമുള്ള മരതകവും മൃദുവായ സ്വർണവും';

  @override
  String get skinDesert => 'മരുഭൂമിയിലെ സന്ധ്യ';

  @override
  String get skinDesertDesc => 'ഇളം മണൽ, ആമ്പർ വെളിച്ചം, മണൽക്കുന്നുകൾ';

  @override
  String get skinMedina => 'മദീനയിലെ രാത്രി';

  @override
  String get skinMedinaDesc =>
      'അർധരാത്രിയിലെ ഇൻഡിഗോ, ചന്ദ്രക്കലയും നക്ഷത്രങ്ങളും';

  @override
  String get skinAndalus => 'അൻഡലൂസ് മാണിക്യം';

  @override
  String get skinAndalusDesc =>
      'കുതിരലാടം കമാനങ്ങൾക്ക് കീഴിൽ ബർഗണ്ടിയും റോസ് ഗോൾഡും';

  @override
  String get skinIsfahan => 'ഇസ്ഫഹാൻ ടൈലുകൾ';

  @override
  String get skinIsfahanDesc => 'എട്ടുകോണ് നക്ഷത്രങ്ങളുള്ള ടർക്കോയ്സ് ടൈൽപ്പണി';

  @override
  String get skinAmethyst => 'അമെതിസ്റ്റ്';

  @override
  String get skinAmethystDesc => 'പരസ്പരം കോർത്ത വൃത്തങ്ങളുള്ള വയലറ്റ് രാത്രി';

  @override
  String get skinOnyxGold => 'ഓനിക്സും സ്വർണവും';

  @override
  String get skinOnyxGoldDesc =>
      'കരിങ്കറുപ്പ്, തനിത്തങ്കത്തിന്റെ ജാലകവും ഫ്രെയിമും';

  @override
  String get skinRamadan => 'റമദാൻ രാത്രി';

  @override
  String get skinRamadanDesc =>
      'രാജകീയ നീല, സ്വർണ വിളക്കുകൾ, താഴികക്കുടങ്ങളും ചന്ദ്രക്കലയും';

  @override
  String get beadWood => 'ഊദ് മരം';

  @override
  String get beadJade => 'പച്ച ജേഡ്';

  @override
  String get beadOnyx => 'കറുത്ത ഓനിക്സ്';

  @override
  String get beadLapis => 'ലാപിസ് ലസൂലി';

  @override
  String get beadCarnelian => 'ചുവന്ന കാർണേലിയൻ';

  @override
  String get beadPearl => 'മുത്ത്';

  @override
  String get beadAmethyst => 'അമെതിസ്റ്റ്';

  @override
  String get beadTurquoise => 'ടർക്കോയ്സ്';

  @override
  String get beadTigersEye => 'ടൈഗേഴ്സ് ഐ';

  @override
  String get beadGolden => 'സ്വർണ ഫിലിഗ്രി';

  @override
  String get skinInUse => 'ഉപയോഗത്തിലുണ്ട്';

  @override
  String get skinApply => 'പ്രയോഗിക്കുക';

  @override
  String get skinFree => 'സൗജന്യം';

  @override
  String get skinLocked => 'ലോക്ക് ചെയ്തു';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Hasanat നേടുക';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count ദിക്ർ നേടുക';
  }

  @override
  String get skinWatchAd => 'പരസ്യം കാണുക: 3 ദിവസം പരീക്ഷിക്കുക';

  @override
  String get skinPremiumOnly => 'Premium മാത്രം';

  @override
  String get skinGetPremium =>
      'Premium ഉപയോഗിച്ച് എന്നെന്നേക്കുമായി അൺലോക്ക് ചെയ്യുക';

  @override
  String get skinAdNotReady =>
      'പരസ്യം ഇതുവരെ തയ്യാറായിട്ടില്ല. ദയവായി അൽപ്പസമയം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String skinUnlockedToast(String name) {
    return '$name അൺലോക്ക് ചെയ്തു!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'നിങ്ങളുടെ Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'നിങ്ങളുടെ ദിക്ർ: $count';
  }

  @override
  String get skinChooseBeads => 'മണികൾ തിരഞ്ഞെടുക്കുക';

  @override
  String skinTrialLeft(String time) {
    return 'ട്രയൽ · $time ബാക്കി';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 ദിവസത്തേക്ക് അൺലോക്ക് ചെയ്തു';
  }

  @override
  String get skinRamadanFreeHint => 'എല്ലാ റമദാനിലും സൗജന്യം';

  @override
  String get skinsTabFrames => 'ഫ്രെയിമുകൾ';

  @override
  String get frameHint =>
      'സൂറത്തിന്റെ തലക്കെട്ടിന് ചുറ്റുമുള്ള ഫ്രെയിം. എല്ലാം സൗജന്യം.';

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
  String get frameNone => 'ഫ്രെയിം വേണ്ട';

  @override
  String get frameCartouche => 'കാർട്ടൂഷ്';

  @override
  String get frameClassic => 'ക്ലാസിക് സ്വർണം';

  @override
  String get frameMihrab => 'മിഹ്റാബ് കമാനം';

  @override
  String get frameOttoman => 'ഓട്ടോമൻ';

  @override
  String get frameStar => 'നക്ഷത്ര അറ്റങ്ങൾ';

  @override
  String get frameVine => 'വള്ളിച്ചുരുൾ';

  @override
  String get frameBeads => 'മുത്ത് അതിർ';

  @override
  String get frameRoyal => 'രാജകിരീടം';

  @override
  String get notificationPermissionNeeded =>
      'ഈ ഓർമ്മപ്പെടുത്തൽ ലഭിക്കാൻ ക്രമീകരണങ്ങളിൽ അറിയിപ്പുകൾ അനുവദിക്കുക.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'പുതിയ തീമുകളും മുത്തുകളും: 7 ദിവസം എല്ലാം സൗജന്യമായി പരീക്ഷിക്കൂ. $time ബാക്കി';
  }

  @override
  String get newBadge => 'പുതിയത്';

  @override
  String get iapSuccessTitle => 'വാങ്ങൽ പൂർത്തിയായി';

  @override
  String iapSuccessBody(String product) {
    return '$product ഇപ്പോൾ നിങ്ങളുടേതാണ്. ആപ്പിനെ പിന്തുണച്ചതിന് നന്ദി!';
  }

  @override
  String get iapRestoredTitle => 'വാങ്ങൽ പുനഃസ്ഥാപിച്ചു';

  @override
  String iapRestoredBody(String product) {
    return '$product ഈ ഉപകരണത്തിൽ വീണ്ടും സജീവമാണ്.';
  }

  @override
  String get iapFailedTitle => 'വാങ്ങൽ നടന്നില്ല';

  @override
  String get iapFailedBody =>
      'നിങ്ങളിൽ നിന്ന് പണം ഈടാക്കിയിട്ടില്ല. കണക്ഷനും പേയ്‌മെന്റ് രീതിയും പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get iapUnlockSkins =>
      'എല്ലാ തീമുകളും തസ്ബീഹ് മുത്തുകളും അൺലോക്ക് ചെയ്തു';

  @override
  String get iapChooseTheme => 'ഒരു തീം തിരഞ്ഞെടുക്കുക';

  @override
  String get hifzGuide =>
      'മനഃപാഠമാക്കാൻ ഇവിടെ ടാപ്പ് ചെയ്യുക: ആയത്തുകൾ ആവർത്തിക്കുക, സ്വയം പരിശോധിക്കാൻ എഴുത്ത് മറയ്ക്കുക';

  @override
  String get gotIt => 'മനസ്സിലായി';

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
  String get alarmVibrateOnly => 'ഈ നമസ്കാരത്തിന് വൈബ്രേറ്റ് മാത്രം';

  @override
  String get prayerAlertQuestion => 'നമസ്കാര സമയം എങ്ങനെ അറിയിക്കണം?';

  @override
  String get prayerAlertAdhan => 'ബാങ്ക്';

  @override
  String get prayerAlertChangeLater => 'ഹോമിൽ ഓരോ നമസ്കാരത്തിനും ഇത് മാറ്റാം.';

  @override
  String get inviteFriends => 'സുഹൃത്തുക്കളെ ക്ഷണിക്കൂ';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'ക്ഷണിക്കുന്ന ഓരോ ദിവസവും $points പോയിന്റ് നേടൂ';
  }

  @override
  String get inviteSheetTitle => 'സുഹൃത്തുക്കളെ ക്ഷണിക്കൂ, പോയിന്റ് നേടൂ';

  @override
  String get inviteRewardYou => 'നിങ്ങൾ, ദിവസം ഒരിക്കൽ';

  @override
  String get inviteRewardFriend => 'നിങ്ങളുടെ സുഹൃത്ത്, ഇൻസ്റ്റാൾ ചെയ്യുമ്പോൾ';

  @override
  String get inviteDoneToday => 'ഇന്ന് ലഭിച്ചു, നാളെ വീണ്ടും വരൂ';

  @override
  String get inviteSheetBody =>
      'നിങ്ങളുടെ സുഹൃത്തുക്കൾക്ക് ഒരു നമസ്കാരവും നഷ്ടമാകാതിരിക്കാൻ Quran Pro പങ്കിടൂ. പോയിന്റുകൾ തീമുകളും തസ്ബീഹ് മണികളും അൺലോക്ക് ചെയ്യുന്നു.';

  @override
  String get inviteShareButton => 'ക്ഷണ ലിങ്ക് പങ്കിടൂ';

  @override
  String inviteShareMessage(int points, String link) {
    return 'അസ്സലാമു അലൈക്കും! ബാങ്ക്, ഖിബ്‌ല, ഖുർആൻ എന്നിവയോടൊപ്പം നമസ്കാര സമയങ്ങൾക്കായി ഞാൻ Quran Pro ഉപയോഗിക്കുന്നു. എന്റെ ലിങ്ക് വഴി ഇൻസ്റ്റാൾ ചെയ്ത് $points സൗജന്യ പോയിന്റ് നേടൂ: $link';
  }

  @override
  String get inviteWelcomeTitle =>
      'നിങ്ങളുടെ സുഹൃത്തിൽ നിന്നുള്ള സ്വാഗത സമ്മാനം';

  @override
  String get pointsTaskInvite => 'ഒരു സുഹൃത്തിനെ ക്ഷണിക്കൂ';

  @override
  String get appNewsSetting => 'ആപ്പ് വാർത്തകൾ';

  @override
  String get appNewsSettingSubtitle =>
      'ആപ്പ് അപ്‌ഡേറ്റുകളും ഇടയ്ക്കിടെ ഓർമ്മപ്പെടുത്തലുകളും';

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
