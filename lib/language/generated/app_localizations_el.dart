// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get week => 'Εβδομάδα';

  @override
  String get month => 'Μήνας';

  @override
  String get lifetime => 'Συνολικά';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Κάνε μια παύση από τη δουλειά σου και αφιέρωσε χρόνο στον Αλλάχ.';

  @override
  String get prayerAlarmDefaultName => 'Προσευχή';

  @override
  String productUnavailable(Object id) {
    return 'Το προϊόν $id δεν είναι διαθέσιμο για αγορά.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Η αγορά του $productId ολοκληρώθηκε!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Η αγορά του $productId αποκαταστάθηκε!';
  }

  @override
  String daysCount(Object count) {
    return '$count ημέρες';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'ΕΠΕΡΧΟΜΕΝΗ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Απόσταση από τη Μέκκα: $distance χλμ';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Υπενθύμιση σε $minutes λεπτά';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Ήρθε η ώρα για την προσευχή $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Γύρος: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Επιλέχθηκε: $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Τζουζ $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Σελίδα $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Χιζμπ $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Εδάφιο $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count άγια';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Αρ. Ayah: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current από $total Ayah';
  }

  @override
  String get selectSurah => 'Επιλογή Surah';

  @override
  String get meccan => 'ΜΕΚΚΑΝΗ';

  @override
  String get medinan => 'ΜΕΔΙΝΑΪΚΗ';

  @override
  String levelNumber(Object level) {
    return 'ΕΠΙΠΕΔΟ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Σούρα Αλ-Μπάκαρα 2:238)';

  @override
  String get text1juz => '1 τζουζ';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 σελίδες';

  @override
  String get text100dhikr => '100 ζικρ';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 σελίδες';

  @override
  String get text28cclearsky => '28°C - Καθαρός ουρανός';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 σελίδες';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Σχετικά';

  @override
  String get aboutQuranPro => 'Σχετικά με το Quran Pro';

  @override
  String get activity => 'Δραστηριότητα';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Η διαφήμιση φορτώνει. Δοκιμάστε ξανά σύντομα.';

  @override
  String get addCustomDhikr => 'Προσθήκη προσαρμοσμένου ζικρ';

  @override
  String get addCustomDhikr2 => 'Προσθήκη Προσαρμοσμένου Ζικρ';

  @override
  String get addDhikr => 'Προσθήκη Ζικρ';

  @override
  String get adjustPosition => 'ΡΥΘΜΙΣΗ ΘΕΣΗΣ';

  @override
  String get afternoon => 'ΑΠΟΓΕΥΜΑ';

  @override
  String get alMasjidAlHaram => 'Αλ-Μάστζιντ αλ-Χαράμ';

  @override
  String get alhamdulillahiRabbilAlamin => 'Αλχάμντου λιλλάχι Ράμπιλ Άλαμιν';

  @override
  String get alignedToQibla => 'ΕΥΘΥΓΡΑΜΜΙΣΜΕΝΟ ΜΕ ΤΗΝ ΚΙΜΠΛΑ';

  @override
  String get allPraiseIsDueToAllah => 'Κάθε έπαινος ανήκει στον Αλλάχ';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Όλες οι premium λειτουργίες σε μειωμένη τιμή';

  @override
  String get allInOneQuranApp => 'Ολοκληρωμένη εφαρμογή Κορανίου';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Ο Αλλάχ μου αρκεί· δεν υπάρχει θεότητα εκτός από Αυτόν';

  @override
  String get allahIsTheGreatest => 'Ο Αλλάχ είναι ο Μέγιστος';

  @override
  String get allahuAkbar => 'Αλλάχου Άκμπαρ';

  @override
  String get allahummaSalliAlaMuhammad => 'Αλλάχουμα σάλι αλά Μουχάμμαντ';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Δώστε άδεια τοποθεσίας ή πατήστε επανάληψη για να χρησιμοποιηθεί το εφεδρικό πρόγραμμα.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Επιτρέψτε τις ειδοποιήσεις για να λαμβάνετε ώρες προσευχής και ημερήσιες υπενθυμίσεις.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Επιτρέψτε στην εφαρμογή να λειτουργεί στο παρασκήνιο';

  @override
  String get app => 'Εφαρμογή';

  @override
  String get arabic => 'Αραβικά';

  @override
  String get asr => 'Ασρ';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Αούζου μπιλλάχι μιν ας-σαϊτάνιρ ρατζίμ';

  @override
  String get avg => 'Μ.Ο.';

  @override
  String get ayah => 'Άγια';

  @override
  String get batteryOptimization => 'Βελτιστοποίηση μπαταρίας';

  @override
  String get beautifulWidgets => 'Όμορφα widget';

  @override
  String get bestValue => 'ΚΑΛΥΤΕΡΗ ΑΞΙΑ';

  @override
  String get blackOnyx => 'Μαύρος Όνυχας';

  @override
  String get bookmarks => 'Σελιδοδείκτες';

  @override
  String get brightIvoryInterface => 'Φωτεινό περιβάλλον σε ιβουάρ';

  @override
  String get calculatingDistance => 'Υπολογισμός απόστασης...';

  @override
  String get calibrateYourDirection => 'Βαθμονομήστε την κατεύθυνσή σας';

  @override
  String get cancel => 'Άκυρο';

  @override
  String get change => 'Αλλαγή';

  @override
  String get changeTasbihMode => 'Αλλαγή λειτουργίας τασμπίχ;';

  @override
  String get chooseDhikr => 'Επιλογή Ζικρ';

  @override
  String get chooseDisplayLanguage => 'Επιλέξτε γλώσσα εμφάνισης';

  @override
  String get chooseTheme => 'Επιλογή Θέματος';

  @override
  String get chooseYourPreferredLanguage => 'Επιλέξτε τη γλώσσα που προτιμάτε';

  @override
  String get clickOrSwipeToCount => 'Πατήστε ή σύρετε για μέτρηση';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get closeCustomGoal => 'Κλείσιμο προσαρμοσμένου στόχου';

  @override
  String get completeAtLeast33Dhikr => 'Ολοκληρώστε τουλάχιστον 33 ζικρ';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Συνδέστε την καρδιά σας με το Ιερό Κοράνι.';

  @override
  String get continueReading => 'Συνέχεια ανάγνωσης';

  @override
  String get countsPerRound => 'Μετρήσεις ανά γύρο';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Δημιουργήστε τη συλλογή σας με αριστοτεχνικούς πνευματικούς λίθους.';

  @override
  String get current => 'ΤΡΕΧΟΝ';

  @override
  String get current2 => 'Τρέχον';

  @override
  String get currentLocationToMecca => 'Τρέχουσα τοποθεσία προς Μέκκα';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Η τρέχουσα πρόοδος θα μηδενιστεί για τη νέα λειτουργία.';

  @override
  String get currentStreak => 'Τρέχον σερί';

  @override
  String get custom => 'Προσαρμοσμένο';

  @override
  String get customDhikr => 'Προσαρμοσμένο ζικρ';

  @override
  String get customGoal => 'Προσαρμοσμένος Στόχος';

  @override
  String get customPrayerSounds => 'Προσαρμοσμένοι Ήχοι Προσευχής';

  @override
  String get dailyGoal => 'Ημερήσιος Στόχος';

  @override
  String get dailyQuests => 'Ημερήσιες Αποστολές';

  @override
  String get dailyQuranReminder => 'Ημερήσια υπενθύμιση Κορανίου';

  @override
  String get dailyReminders => 'Ημερήσιες Υπενθυμίσεις';

  @override
  String get dailyTasbih => 'Ημερήσιο Τασμπίχ';

  @override
  String get dark => 'Σκούρο';

  @override
  String get dawn => 'ΑΥΓΗ';

  @override
  String get debug => 'Εντοπισμός σφαλμάτων';

  @override
  String get dhikr => 'Ζικρ';

  @override
  String get dhikrActivity => 'Δραστηριότητα ζικρ';

  @override
  String get dhuAlHijjah => 'Ντου αλ-Χίτζα';

  @override
  String get dhuAlQadah => 'Ντου αλ-Κάαντα';

  @override
  String get dhuhr => 'Ζουχρ';

  @override
  String get direction => 'ΚΑΤΕΥΘΥΝΣΗ';

  @override
  String get disableBatteryOptimization =>
      'Απενεργοποίηση βελτιστοποίησης μπαταρίας';

  @override
  String get disableOptimization => 'ΑΠΕΝΕΡΓΟΠΟΙΗΣΗ ΒΕΛΤΙΣΤΟΠΟΙΗΣΗΣ';

  @override
  String get distance => 'ΑΠΟΣΤΑΣΗ';

  @override
  String get e => 'Α';

  @override
  String get eGHasbunallah => 'π.χ. Χάσμπουναλλαχ';

  @override
  String get east => 'Ανατολή';

  @override
  String get enableAutoStart => 'Ενεργοποίηση αυτόματης εκκίνησης';

  @override
  String get enableNotifications => 'Ενεργοποίηση Ειδοποιήσεων';

  @override
  String get notificationsEnabled => 'Οι ειδοποιήσεις ενεργοποιήθηκαν';

  @override
  String get enableReminders => 'Ενεργοποίηση Υπενθυμίσεων';

  @override
  String get english => 'Αγγλικά';

  @override
  String get enterYourName => 'Εισαγάγετε το όνομά σας';

  @override
  String get equipped => 'ΕΝΕΡΓΟ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Ό,τι χρειάζεστε για μια καλύτερη εμπειρία με το Κοράνι.';

  @override
  String get fajr => 'Φατζρ';

  @override
  String get feedback => 'Σχόλια';

  @override
  String get first => 'Πρώτο';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Για τα πιο ακριβή αποτελέσματα, κρατήστε το τηλέφωνο οριζόντια και μακριά από μαγνητικά αντικείμενα.';

  @override
  String get free => 'Δωρεάν';

  @override
  String get fullBundle => 'Πλήρες Πακέτο';

  @override
  String get getAnAdFreeExperienceForever =>
      'Αποκτήστε εμπειρία χωρίς διαφημίσεις για πάντα';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Λάβετε υπενθυμίσεις για ανάγνωση και μείνετε συνεπείς.';

  @override
  String get getStarted => 'Ας ξεκινήσουμε';

  @override
  String get gloryAndPraiseBeToAllah => 'Δόξα και έπαινος στον Αλλάχ';

  @override
  String get gloryBeToAllah => 'Δόξα στον Αλλάχ';

  @override
  String get gloryBeToAllahTheMagnificent => 'Δόξα στον Αλλάχ, τον Μεγαλειώδη';

  @override
  String get goToHome => 'Μετάβαση στην Αρχική';

  @override
  String get goldenEngraved => 'Χρυσό Σκαλιστό';

  @override
  String get greenJade => 'Πράσινος Νεφρίτης';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Ανόι, Βιετνάμ';

  @override
  String get haptic => 'Δόνηση';

  @override
  String get hasanatHub => 'Κέντρο Χασανάτ';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Χάσμπιγιαλλάχου λα ιλάχα ίλα Χούα';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Αρχική';

  @override
  String get howYourDataIsHandled => 'Πώς διαχειριζόμαστε τα δεδομένα σας';

  @override
  String get iSeekForgivenessFromAllah => 'Ζητώ συγχώρεση από τον Αλλάχ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Ζητώ καταφύγιο στον Αλλάχ από τον καταραμένο Σατανά';

  @override
  String get immediateAlerts => 'Άμεσες ειδοποιήσεις';

  @override
  String get inTheNameOfAllah => 'Στο όνομα του Αλλάχ';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Πράγματι στον Αλλάχ ανήκουμε και σε Αυτόν επιστρέφουμε';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Ίννα λιλλάχι ουα ίννα ιλάιχι ρατζιούν';

  @override
  String get isha => 'Ίσα';

  @override
  String get jumadaAlAwwal => 'Τζουμάντα αλ-Άουαλ';

  @override
  String get jumadaAlThani => 'Τζουμάντα αλ-Θάνι';

  @override
  String get juz => 'ΤΖΟΥΖ';

  @override
  String get juz2 => 'Τζουζ';

  @override
  String get keepAdhanAlarmsReliable =>
      'Διατηρήστε αξιόπιστες τις ειδοποιήσεις αζάν';

  @override
  String get keepItUpYouReDoingGreat => 'Συνεχίστε έτσι! Τα πάτε υπέροχα.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Διατηρήστε αξιόπιστο το κάλεσμα σε προσευχή ακόμα και όταν η εφαρμογή είναι κλειστή.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'Λα χάουλα ουα λα κούουατα ίλα μπιλλάχ';

  @override
  String get laIlahaIllallah => 'Λα ιλάχα ίλαλλαχ';

  @override
  String get language => 'Γλώσσα';

  @override
  String get lapisLazuli => 'Λάπις Λάζουλι';

  @override
  String get last7Days => 'Τελευταίες 7 ημέρες';

  @override
  String get later => 'ΑΡΓΟΤΕΡΑ';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Ας ξεκινήσουμε το όμορφο ταξίδι σας με το Κοράνι.';

  @override
  String get letSPersonalizeYourExperience =>
      'Ας προσαρμόσουμε\nτην εμπειρία σας';

  @override
  String get light => 'Ανοιχτό';

  @override
  String get lightMode => 'Ανοιχτή Λειτουργία';

  @override
  String get listenToOrReadAnyAyahToday => 'Ακούστε ή διαβάστε ένα άγια σήμερα';

  @override
  String get locating => 'Εντοπισμός...';

  @override
  String get location => 'Τοποθεσία';

  @override
  String get locationPermissionsAreDenied =>
      'Οι άδειες τοποθεσίας απορρίφθηκαν';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Οι άδειες τοποθεσίας έχουν απορριφθεί οριστικά.';

  @override
  String get locationServicesAreDisabled =>
      'Οι υπηρεσίες τοποθεσίας είναι απενεργοποιημένες.';

  @override
  String get longestStreak => 'Μεγαλύτερο σερί';

  @override
  String get maghrib => 'Μαγκρίμπ';

  @override
  String get maybeLater => 'Ίσως αργότερα';

  @override
  String get meccaSaudiArabia => 'Μέκκα, Σαουδική Αραβία';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Κύριέ μου, συγχώρεσε και ελέησε';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Κύριέ μου, έχω ανάγκη από κάθε καλό που στέλνεις';

  @override
  String get myLordIncreaseMeInKnowledge => 'Κύριέ μου, αύξησέ μου τη γνώση';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Κύριέ μου, κάνε το εύκολο και μην το κάνεις δύσκολο';

  @override
  String get n => 'Β';

  @override
  String get nameOptional => 'Όνομα (Προαιρετικό)';

  @override
  String get next => 'Επόμενο';

  @override
  String get nextDhikr => 'Επόμενο ζικρ';

  @override
  String get nextPrayer => 'ΕΠΟΜΕΝΗ ΠΡΟΣΕΥΧΗ';

  @override
  String get night => 'ΝΥΧΤΑ';

  @override
  String get nightEmeraldInterface => 'Νυχτερινό περιβάλλον σε σμαραγδί';

  @override
  String get noBookmarksYet => 'Δεν υπάρχουν σελιδοδείκτες ακόμη';

  @override
  String get noon => 'ΜΕΣΗΜΕΡΙ';

  @override
  String get north => 'Βορράς';

  @override
  String get northeast => 'Βορειοανατολικά';

  @override
  String get northwest => 'Βορειοδυτικά';

  @override
  String get notificationsAlarm => 'Ειδοποιήσεις & Ξυπνητήρι';

  @override
  String get notificationsForPrayerTimes =>
      'Ειδοποιήσεις για τις ώρες προσευχής';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Ω Αλλάχ, στείλε ευλογίες στον Μουχάμμαντ';

  @override
  String get oEverLivingOSustainer => 'Ω Αιώνια Ζωντανέ, Ω Συντηρητή';

  @override
  String get openAutoStart => 'ΑΝΟΙΓΜΑ ΑΥΤΟΜΑΤΗΣ ΕΚΚΙΝΗΣΗΣ';

  @override
  String get optimizeAdhanPerformance => 'Βελτιστοποίηση απόδοσης αζάν';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Κύριέ μας, χάρισέ μας το καλό σε αυτόν τον κόσμο';

  @override
  String get page => 'ΣΕΛΙΔΑ';

  @override
  String get pearl => 'Μαργαριτάρι';

  @override
  String get personalizeYourAdhanNotifications =>
      'Προσαρμόστε τις ειδοποιήσεις αζάν';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Δόξα στον Αλλάχ, Κύριο των κόσμων';

  @override
  String get prayerAlarms => 'Ειδοποιήσεις Προσευχής';

  @override
  String get prayerSchedule => 'Πρόγραμμα Προσευχών';

  @override
  String get prayerTimeNotifications => 'Ειδοποιήσεις ωρών προσευχής';

  @override
  String get prayerTimesAreLoading => 'Οι ώρες προσευχής φορτώνουν';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Ώρες προσευχής, κίμπλα, ανάγνωση Κορανίου και τασμπίχ σε έναν καθημερινό σύντροφο.';

  @override
  String get prayerQuranQibla => 'ΠΡΟΣΕΥΧΗ • ΚΟΡΑΝΙ • ΚΙΜΠΛΑ';

  @override
  String get premiumThemes => 'Premium Θέματα';

  @override
  String get preparingYourSpiritualJourney =>
      'Προετοιμασία του πνευματικού σας ταξιδιού...';

  @override
  String get previousDhikr => 'Προηγούμενο ζικρ';

  @override
  String get privacyChoices => 'Επιλογές απορρήτου';

  @override
  String get privacyPolicy => 'Πολιτική Απορρήτου';

  @override
  String get qibla => 'Κίμπλα';

  @override
  String get qiblaFinder => 'Εύρεση Κίμπλα';

  @override
  String get qiblaMap => 'Χάρτης Qibla';

  @override
  String get quran => 'Κοράνι';

  @override
  String get quranPlayback => 'Αναπαραγωγή Κορανίου';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Το Quran Pro ενώνει τις ώρες προσευχής, την κίμπλα, την ανάγνωση Κορανίου και το τασμπίχ σε έναν απλό καθημερινό σύντροφο.';

  @override
  String get quranProPreferences => 'Προτιμήσεις Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Το Quran Pro αποθηκεύει τις προτιμήσεις εισαγωγής και προόδου τοπικά σε αυτή τη συσκευή. Ενδέχεται να χρησιμοποιηθούν αναλυτικά στοιχεία για τη βελτίωση της σταθερότητας και της ποιότητας.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Το Quran Pro αποθηκεύει την πρόοδο του τασμπίχ σας τοπικά σε αυτή τη συσκευή. Ενδέχεται να χρησιμοποιηθούν αναλυτικά στοιχεία για τη βελτίωση της σταθερότητας και της ποιότητας της εφαρμογής.';

  @override
  String get quranRecitation => 'Απαγγελία Κορανίου';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Ράμπανα άτινα φιντ-ντούνια χάσανα';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Ράμπι ίννι λιμά άνζαλτα ιλάγια μιν χάιριν φακίρ';

  @override
  String get rabbiYassirWaLaTuassir => 'Ράμπι γιάσιρ ουα λα τουάσιρ';

  @override
  String get rabbiZidniIlma => 'Ράμπι ζίντνι ίλμα';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Ράμπιγφιρ ουάρχαμ ουα άντα χάιρουρ ραχιμίν';

  @override
  String get rabiAlAwwal => 'Ραμπί αλ-Άουαλ';

  @override
  String get rabiAlThani => 'Ραμπί αλ-Θάνι';

  @override
  String get rateApp => 'Αξιολόγηση εφαρμογής';

  @override
  String get rateQuranPro => 'Αξιολογήστε το Quran Pro';

  @override
  String get readListen => 'Ανάγνωση & Ακρόαση';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Διαβάστε το Κοράνι με όμορφες απαγγελίες.';

  @override
  String get recent => 'Πρόσφατα';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Συνιστάται για Xiaomi, Oppo, Vivo και Huawei';

  @override
  String get redCarnelian => 'Κόκκινος Καρνεόλιος';

  @override
  String get remindMeAt => 'Υπενθύμιση στις';

  @override
  String get removeAds => 'Κατάργηση Διαφημίσεων';

  @override
  String get requestingLocationPermission => 'Αίτημα άδειας τοποθεσίας...';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get returnToCompass => 'Επιστροφή στην πυξίδα';

  @override
  String get s => 'Ν';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get saveGoal => 'Αποθήκευση Στόχου';

  @override
  String get searchSurahNumberArabic => 'Αναζήτηση σούρα, αριθμός, αραβικά...';

  @override
  String get searchSurah => 'Αναζήτηση σούρα...';

  @override
  String get selectLanguage => 'Επιλογή Γλώσσας';

  @override
  String get selectTheThemeYouLike => 'Επιλέξτε το θέμα που σας αρέσει';

  @override
  String get selectYourBead => 'Επιλέξτε τη Χάντρα σας';

  @override
  String get shop => 'Κατάστημα';

  @override
  String get shopCustomization => 'Κατάστημα & Προσαρμογή';

  @override
  String get sound => 'Ήχος';

  @override
  String get south => 'Νότος';

  @override
  String get southeast => 'Νοτιοανατολικά';

  @override
  String get southwest => 'Νοτιοδυτικά';

  @override
  String get specialOccasionsAndMore => 'Ειδικές περιστάσεις και άλλα';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Η αξιολόγηση στο κατάστημα θα ενεργοποιηθεί όταν είναι έτοιμη η καταχώριση παραγωγής.';

  @override
  String get subhanallahiWaBihamdihi => 'Σουμπχάναλλαχι ουα μπιχάμντιχι';

  @override
  String get subhanallahilAzim => 'Σουμπχάναλλαχιλ Αζίμ';

  @override
  String get sunset => 'ΔΥΣΗ';

  @override
  String get supportQuranProOnTheStore => 'Στηρίξτε το Quran Pro στο κατάστημα';

  @override
  String get surah => 'Σούρα';

  @override
  String get tasbih => 'Τασμπίχ';

  @override
  String get tasbihSettings => 'Ρυθμίσεις Τασμπίχ';

  @override
  String get tellUsWhatToImprove => 'Πείτε μας τι να βελτιώσουμε';

  @override
  String get termsOfUse => 'Όροι Χρήσης';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Ευχαριστούμε που χρησιμοποιείτε το Quran Pro. Η αξιολόγηση στο κατάστημα θα ενεργοποιηθεί όταν είναι έτοιμη η καταχώριση παραγωγής.';

  @override
  String get thereIsNoDeityExceptAllah =>
      'Δεν υπάρχει θεότητα εκτός από τον Αλλάχ';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Δεν υπάρχει δύναμη ούτε ισχύς παρά μόνο μέσω του Αλλάχ';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Αυτό μας βοηθά να προσαρμόσουμε τις υπενθυμίσεις και να παρακολουθούμε την πρόοδό σας.';

  @override
  String get tigerSEye => 'Μάτι της Τίγρης';

  @override
  String get today => 'Σήμερα';

  @override
  String get total => 'Σύνολο';

  @override
  String get totalHasanat => 'ΣΥΝΟΛΙΚΑ ΧΑΣΑΝΑΤ';

  @override
  String get trackProgress => 'Παρακολούθηση Προόδου';

  @override
  String get trackYourReadingAndAchievements =>
      'Παρακολουθήστε την ανάγνωση και τα επιτεύγματά σας.';

  @override
  String get tryAgain => 'Δοκιμάστε ξανά';

  @override
  String get undo => 'Αναίρεση';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Ξεκλειδώστε όλα τα θέματα και τις προσαρμογές';

  @override
  String get usageGuidelines => 'Οδηγίες χρήσης';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Χρησιμοποιήστε το Quran Pro με σεβασμό για προσωπική λατρεία, μάθηση και καθημερινές ισλαμικές συνήθειες.';

  @override
  String get viewAll => 'Προβολή Όλων';

  @override
  String get w => 'Δ';

  @override
  String get welcome => 'Καλώς ήρθατε';

  @override
  String get west => 'Δύση';

  @override
  String get yaHayyuYaQayyum => 'Για Χάγιου Για Καγιούμ';

  @override
  String get youReAllSet => 'Είστε έτοιμοι!';

  @override
  String get yourProgress => 'Η Πρόοδός σας';

  @override
  String get continueLabel => 'Συνέχεια';

  @override
  String get amethyst => 'Αμέθυστος';

  @override
  String get indonesian => 'Ινδονησιακά';

  @override
  String get turkish => 'Τουρκικά';

  @override
  String get vietnamese => 'Βιετναμέζικα';

  @override
  String get turquoise => 'Τιρκουάζ';

  @override
  String get wood => 'Ξύλο';

  @override
  String get left => 'απομένουν';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Μείνετε εμπνευσμένοι στην αρχική σας οθόνη.';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get rounds => 'Γύροι';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Υπενθυμίσεις προσευχής και ξυπνητήρι πλήρους οθόνης';

  @override
  String get holyMessage => 'Καθημερινή υπενθύμιση';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Όλες οι ρυθμίσεις της εφαρμογής σε ένα σημείο';

  @override
  String get aboutQuranProDescription =>
      'Ώρες προσευχής, Qibla, ανάγνωση του Quran και Tasbih σε έναν καθημερινό σύντροφο.';

  @override
  String get feedbackDescription =>
      'Στείλτε σχόλια στο support@quranpro.app. Οι προτάσεις σας βοηθούν στη βελτίωση της Προσευχής, του Quran, της Qibla και του Tasbih.';

  @override
  String get stopAudio => 'Διακοπή ήχου';

  @override
  String get previousAyah => 'Προηγούμενο Ayah';

  @override
  String get nextAyah => 'Επόμενο Ayah';

  @override
  String get reminderRing => 'Ήχος ενεργός';

  @override
  String get reminderVibrate => 'Μόνο δόνηση';

  @override
  String get reminderSilent => 'Ανενεργό';

  @override
  String get darkMode => 'Σκούρο θέμα';

  @override
  String get unlimited => 'Απεριόριστο';

  @override
  String get skip => 'Παράλειψη';

  @override
  String get productUnavailableFriendly =>
      'Αυτό το προϊόν δεν είναι διαθέσιμο αυτή τη στιγμή. Δοκιμάστε ξανά αργότερα.';

  @override
  String get restorePurchases => 'Επαναφορά αγορών';

  @override
  String get calibratingCompass =>
      'Βαθμονόμηση… κινήστε το τηλέφωνο σε σχήμα 8';

  @override
  String get estimatedLocation => 'Εκτιμώμενη τοποθεσία';

  @override
  String get exploreMore => 'Εξερεύνηση';

  @override
  String get dailyToolkit => 'Καθημερινά ισλαμικά εργαλεία';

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
  String get namesOfAllah => 'Τα 99 Ονόματα του Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Αναζήτηση ονομάτων ή σημασιών';

  @override
  String get noNamesFound => 'Δεν βρέθηκαν ονόματα';

  @override
  String get islamicCalendar => 'Ισλαμικό ημερολόγιο';

  @override
  String get hijriCalendarSubtitle => 'Ημερομηνίες Hijri και ισλαμικά γεγονότα';

  @override
  String get upcomingIslamicEvents => 'Επερχόμενα γεγονότα';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σε $count ημέρες',
      one: 'Αύριο',
      zero: 'Σήμερα',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Ισλαμική Πρωτοχρονιά';

  @override
  String get eventAshura => 'Ημέρα της Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra και Mi\'raj';

  @override
  String get eventMidShaban => 'Μέσα του Sha\'ban';

  @override
  String get eventRamadanStart => 'Έναρξη του Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Ημέρα της Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Οι ημερομηνίες Hijri υπολογίζονται (Umm al-Qura) και ενδέχεται να διαφέρουν κατά μία ημέρα από την τοπική παρατήρηση της σελήνης.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Οι καλύτεροι από εσάς είναι αυτοί που έχουν τους καλύτερους τρόπους και χαρακτήρα. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Ο Allah δεν κοιτάζει τις μορφές και τα υπάρχοντά σας, αλλά κοιτάζει τις καρδιές και τις πράξεις σας. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Οι πιο αγαπητές πράξεις στον Allah είναι οι πιο συνεπείς, ακόμη και αν είναι μικρές. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Η ευγένεια είναι σημάδι πίστης, και όποιος δεν είναι ευγενικός δεν έχει πίστη. (Muslim)';

  @override
  String get holyMessageText5 => 'Πες έναν καλό λόγο ή σώπασε. (Bukhari)';

  @override
  String get aboutTagline =>
      'Ο καθημερινός σας σύντροφος για την προσευχή, το Quran και τη μνήμη του Allah.';

  @override
  String get aboutFeaturesTitle => 'Τι περιλαμβάνει';

  @override
  String get aboutFeaturePrayerTitle => 'Ώρες προσευχής και Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Ακριβείς ώρες για την τοποθεσία σας, με ξυπνητήρια Adhan πλήρους οθόνης.';

  @override
  String get aboutFeatureQiblaTitle => 'Κατεύθυνση Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Μια πυξίδα που δείχνει προς την Kaaba όπου κι αν βρίσκεστε.';

  @override
  String get aboutFeatureQuranTitle => 'Διαβάστε το Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Και οι 114 surah, με σελιδοδείκτες για να συνεχίσετε από εκεί που μείνατε.';

  @override
  String get aboutFeatureTasbihTitle => 'Ψηφιακό Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Μετρήστε το dhikr σας με ένα πάτημα.';

  @override
  String get aboutFeatureNamesTitle => '99 Ονόματα και ισλαμικό ημερολόγιο';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, ημερομηνίες Hijri και ισλαμικές γιορτές.';

  @override
  String get aboutFeatureReminderTitle => 'Καθημερινές υπενθυμίσεις και σερί';

  @override
  String get aboutFeatureReminderBody =>
      'Ένα hadith κάθε μέρα και σερί που σας βοηθούν να παραμένετε συνεπείς.';

  @override
  String get prayerTracker => 'Παρακολούθηση προσευχών';

  @override
  String get prayerTrackerSubtitle =>
      'Σημειώστε τις προσευχές αφού προσευχηθείτε';

  @override
  String prayedToday(int count) {
    return '$count/5 προσευχές σήμερα';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Σήμανση $prayer ως ολοκληρωμένη';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'Η $prayer δεν έχει ξεκινήσει ακόμη';
  }

  @override
  String get tapTimelineToMark =>
      'Πατήστε μια ώρα προσευχής για να τη σημειώσετε';

  @override
  String prayedHasanat(String prayer) {
    return 'Η $prayer σημειώθηκε ως ολοκληρωμένη (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σερί $count ημερών',
      one: 'Σερί 1 ημέρας',
      zero: 'Κανένα σερί ακόμη',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Ολοκλήρωση';

  @override
  String get totalPrayersLogged => 'Καταγεγραμμένες προσευχές';

  @override
  String get todayPrayers => 'Σήμερα';

  @override
  String get fullDayStreakHint =>
      'Το σερί μετρά τις ημέρες με και τις πέντε προσευχές σημειωμένες.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Εστιάστε πλήρως στη λατρεία σας, χωρίς διαφημίσεις στη μέση.';

  @override
  String get paywallChoosePlan => 'Επιλέξτε το πλάνο σας';

  @override
  String paywallContinue(String price) {
    return 'Συνέχεια · $price';
  }

  @override
  String get paywallOneTimeNote => 'Εφάπαξ πληρωμή. Όχι συνδρομή.';

  @override
  String get paywallBenefitNoAds => 'Χωρίς διαφημίσεις σε καμία οθόνη';

  @override
  String get paywallBenefitFocus =>
      'Διαβάστε το Quran και προσευχηθείτε χωρίς διακοπές';

  @override
  String get paywallBenefitLifetime =>
      'Πληρώστε μία φορά, κρατήστε το για πάντα';

  @override
  String get paywallBenefitSupport =>
      'Υποστηρίξτε τις μελλοντικές ενημερώσεις του Quran Pro';

  @override
  String get paywallLifetime => 'Εφ\' όρου ζωής';

  @override
  String get periodModeTitle => 'Λειτουργία περιόδου';

  @override
  String get periodModeOff =>
      'Παύση παρακολούθησης τις ημέρες που δεν προσεύχεστε. Το σερί σας διατηρείται.';

  @override
  String periodModeOn(String date) {
    return 'Ενεργό από $date. Αυτές οι ημέρες δεν διακόπτουν το σερί σας.';
  }

  @override
  String get periodExcusedDay => 'Δικαιολογημένη';

  @override
  String get periodLongPressHint =>
      'Πατήστε παρατεταμένα μια ημερομηνία για να τη σημειώσετε ως δικαιολογημένη ημέρα.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Είναι Παρασκευή: ετοιμαστείτε για το Jumu\'ah και διαβάστε Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Υπενθύμιση Παρασκευής';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah και Surah Al-Kahf, Παρασκευή 10:00';

  @override
  String get azkarMorning => 'Πρωινά Azkar';

  @override
  String get azkarEvening => 'Βραδινά Azkar';

  @override
  String get azkarMorningReminderBody =>
      'Ξεκινήστε τη μέρα σας με την πρωινή ανάμνηση.';

  @override
  String get azkarEveningReminderBody => 'Ώρα για τη βραδινή ανάμνηση.';

  @override
  String get azkarReminderSetting => 'Υπενθυμίσεις Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Πρωί 7:00 και βράδυ 17:00';

  @override
  String get islamicRemindersChannel => 'Ισλαμικές υπενθυμίσεις';

  @override
  String get addHomeWidget => 'Προσθήκη widget στην αρχική οθόνη';

  @override
  String get addHomeWidgetSubtitle =>
      'Επόμενη προσευχή και αντίστροφη μέτρηση με μια ματιά';

  @override
  String get addHomeWidgetUnsupported =>
      'Το launcher σας δεν μπορεί να προσθέσει widget από την εφαρμογή. Πατήστε παρατεταμένα την αρχική οθόνη, ανοίξτε τα Widget και επιλέξτε Quran Pro.';

  @override
  String get countdownNotification => 'Αντίστροφη μέτρηση στις ειδοποιήσεις';

  @override
  String get countdownNotificationSubtitle =>
      'Διατήρηση της επόμενης προσευχής και του χρόνου που απομένει στη γραμμή ειδοποιήσεων';

  @override
  String get azkarTitle => 'Duas και Azkar';

  @override
  String get azkarSubtitle => 'Καθημερινή ανάμνηση από το Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count Azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Επανάληψη $count×';
  }

  @override
  String get azkarTapToCount => 'Πατήστε την κάρτα για να μετρήσετε';

  @override
  String get azkarDone => 'Ολοκληρώθηκε';

  @override
  String get azkarAllDone =>
      'Όλα ολοκληρώθηκαν. Είθε ο Allah να το δεχτεί από εσάς.';

  @override
  String get azkarReset => 'Από την αρχή';

  @override
  String azkarSource(String source) {
    return 'Πηγή: $source';
  }

  @override
  String get azkarCatMorning => 'Πρωί';

  @override
  String get azkarCatEvening => 'Βράδυ';

  @override
  String get azkarCatAfterPrayer => 'Μετά την προσευχή';

  @override
  String get azkarCatSleep => 'Πριν τον ύπνο';

  @override
  String get azkarCatWaking => 'Με το ξύπνημα';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Τζαμί';

  @override
  String get azkarCatHome => 'Έξοδος και είσοδος στο σπίτι';

  @override
  String get azkarCatFood => 'Φαγητό';

  @override
  String get azkarCatTravel => 'Ταξίδι';

  @override
  String get azkarCatDistress => 'Άγχος και θλίψη';

  @override
  String get azkarCatForgiveness => 'Αναζήτηση συγχώρεσης';

  @override
  String get azkarCatPraise => 'Δοξολογία του Allah';

  @override
  String get widgetPromptTitle => 'Ώρες προσευχής στην αρχική σας οθόνη';

  @override
  String get widgetPromptBody =>
      'Δείτε την επόμενη προσευχή και ζωντανή αντίστροφη μέτρηση χωρίς να ανοίξετε την εφαρμογή.';

  @override
  String get widgetPromptAdd => 'Προσθήκη widget';

  @override
  String get widgetPromptLater => 'Ίσως αργότερα';

  @override
  String get khatmTitle => 'Προγραμματιστής Khatm';

  @override
  String get khatmSubtitle => 'Ολοκληρώστε ολόκληρο το Quran στην ώρα σας';

  @override
  String get khatmChoosePlan => 'Ολοκλήρωση του Quran σε';

  @override
  String khatmDays(int days) {
    return '$days ημέρες';
  }

  @override
  String get khatmStart => 'Έναρξη πλάνου';

  @override
  String get khatmToday => 'Σημερινή ανάγνωση';

  @override
  String khatmPages(int from, int to) {
    return 'Σελίδες $from – $to';
  }

  @override
  String get khatmMarkDone => 'Διάβασα τη σημερινή ενότητα';

  @override
  String get khatmTodayDone => 'Η σημερινή ενότητα ολοκληρώθηκε';

  @override
  String khatmProgress(int page) {
    return '$page / 604 σελίδες';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Απομένουν $days ημέρες';
  }

  @override
  String get khatmCurrentPage => 'Σελίδες που διαβάστηκαν';

  @override
  String get khatmFinished =>
      'Ολοκληρώσατε το Quran! Είθε ο Allah να το δεχτεί.';

  @override
  String get khatmStartAgain => 'Έναρξη νέου Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Ολοκληρωμένα Khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Αλλαγή πλάνου';

  @override
  String get qadaTitle => 'Προσευχές Qada';

  @override
  String get qadaSubtitle =>
      'Παρακολουθήστε τις χαμένες προσευχές για αναπλήρωση';

  @override
  String qadaOwedTotal(int count) {
    return '$count προσευχές προς αναπλήρωση';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count αναπληρώθηκαν';
  }

  @override
  String get qadaMakeUp => 'Αναπλήρωσα μία';

  @override
  String get qadaEstimate => 'Προσθήκη χαμένων ημερών';

  @override
  String get qadaEstimateHint => 'Προσθέτει μία από κάθε προσευχή ανά ημέρα';

  @override
  String get qadaDaysField => 'Ημέρες';

  @override
  String get qadaAdd => 'Προσθήκη';

  @override
  String khatmPerDay(int pages) {
    return 'Περίπου $pages σελίδες την ημέρα';
  }

  @override
  String get zakatTitle => 'Υπολογιστής Zakat';

  @override
  String get zakatSubtitle => '2,5% των αποταμιεύσεων πάνω από το nisab';

  @override
  String get zakatAssets => 'Τι κατέχετε';

  @override
  String get zakatCash => 'Μετρητά και τραπεζικά υπόλοιπα';

  @override
  String get zakatGoldGrams => 'Χρυσός (γραμμάρια)';

  @override
  String get zakatSilverGrams => 'Ασήμι (γραμμάρια)';

  @override
  String get zakatInvestments => 'Επενδύσεις και εμπορεύματα';

  @override
  String get zakatReceivables => 'Χρήματα που σας οφείλονται';

  @override
  String get zakatDebts => 'Χρέη που λήγουν τώρα';

  @override
  String get zakatPrices => 'Σημερινές τιμές (ανά γραμμάριο)';

  @override
  String get zakatGoldPrice => 'Τιμή χρυσού';

  @override
  String get zakatSilverPrice => 'Τιμή ασημιού';

  @override
  String get zakatNisabBasis => 'Το nisab βασίζεται σε';

  @override
  String get zakatGoldNisab => 'Χρυσός (85 g)';

  @override
  String get zakatSilverNisab => 'Ασήμι (595 g)';

  @override
  String get zakatNetWealth => 'Πλούτος υποκείμενος σε Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Οφειλόμενο Zakat';

  @override
  String get zakatBelowNisab => 'Κάτω από το nisab: δεν οφείλεται Zakat.';

  @override
  String get zakatNeedPrice =>
      'Εισαγάγετε την τιμή χρυσού ή ασημιού για τον υπολογισμό του nisab.';

  @override
  String get zakatDisclaimer =>
      'Το Zakat οφείλεται για πλούτο που κατέχεται έναν πλήρες σεληνιακό έτος. Για ειδικές περιπτώσεις, ρωτήστε έναν λόγιο.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar και οι νηστείες σας';

  @override
  String ramadanDaysUntil(int days) {
    return '$days ημέρες μέχρι το Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ημέρα $day του Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Λήξη Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Μέχρι το Iftar';

  @override
  String get ramadanUntilSuhoor => 'Μέχρι τη λήξη του Suhoor';

  @override
  String get ramadanFastLog => 'Οι νηστείες μου';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total ημέρες νηστείας';
  }

  @override
  String get ramadanFastHint =>
      'Πατήστε μια ημέρα για να τη σημειώσετε ως νηστευμένη.';

  @override
  String get ramadanSuhoorReminder => 'Υπενθύμιση Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 λεπτά πριν το Fajr, κατά τη διάρκεια του Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Ώρα για Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Το Fajr είναι στις $time. Φάτε και πιείτε πριν από τότε.';
  }

  @override
  String get ramadanNeedLocation =>
      'Οι ώρες προσευχής χρειάζονται για το Suhoor και το Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua στο Iftar';

  @override
  String get azkarCatIftar => 'Λήξη της νηστείας';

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
  String get verseOfTheDay => 'Ayah της ημέρας';

  @override
  String get shortcutsNow => 'Τώρα';

  @override
  String get shortcutKhatmToday => 'Σημερινή ανάγνωση Quran';

  @override
  String get shortcutStartKhatm => 'Προγραμματισμός Khatm';

  @override
  String get hifzTitle => 'Απομνημόνευση';

  @override
  String get hifzSubtitle =>
      'Επαναλάβετε τα Ayah μέχρι να μείνουν στη μνήμη σας';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Επανάληψη κάθε Ayah';

  @override
  String get hifzRounds => 'Επανάληψη όλου του εύρους';

  @override
  String get hifzEndless => 'Μέχρι να σταματήσω';

  @override
  String get hifzHideText => 'Απόκρυψη του αραβικού κειμένου';

  @override
  String get hifzHideTextHint =>
      'Πατήστε ένα Ayah για να ελέγξετε τον εαυτό σας';

  @override
  String get hifzStart => 'Έναρξη απομνημόνευσης';

  @override
  String get hifzStop => 'Διακοπή';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · γύρος $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Οδηγός Wudu και Salah';

  @override
  String get guideSubtitle => 'Βήμα προς βήμα';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Ακολουθεί τη συνήθη σουνιτική πρακτική. Ορισμένες λεπτομέρειες διαφέρουν μεταξύ των σχολών· ακολουθήστε όσα διδαχθήκατε.';

  @override
  String guideStep(int n) {
    return 'Βήμα $n';
  }

  @override
  String get wudu1T => 'Πρόθεση και Bismillah';

  @override
  String get wudu1B =>
      'Κάντε στην καρδιά σας την πρόθεση να εκτελέσετε wudu και μετά πείτε Bismillah.';

  @override
  String get wudu2T => 'Πλύσιμο των χεριών';

  @override
  String get wudu2B =>
      'Πλύντε και τα δύο χέρια μέχρι τους καρπούς τρεις φορές, και ανάμεσα στα δάχτυλα.';

  @override
  String get wudu3T => 'Ξέπλυμα του στόματος';

  @override
  String get wudu3B =>
      'Πάρτε νερό στο στόμα, γυρίστε το και φτύστε το, τρεις φορές.';

  @override
  String get wudu4T => 'Ξέπλυμα της μύτης';

  @override
  String get wudu4B =>
      'Τραβήξτε νερό στη μύτη με το δεξί χέρι και φυσήξτε το με το αριστερό, τρεις φορές.';

  @override
  String get wudu5T => 'Πλύσιμο του προσώπου';

  @override
  String get wudu5B =>
      'Πλύντε ολόκληρο το πρόσωπο, από τη γραμμή των μαλλιών ως το πηγούνι και από αυτί σε αυτί, τρεις φορές.';

  @override
  String get wudu6T => 'Πλύσιμο των χεριών ως τους αγκώνες';

  @override
  String get wudu6B =>
      'Πλύντε το δεξί χέρι από τα δάχτυλα μέχρι και τον αγκώνα τρεις φορές, μετά το αριστερό.';

  @override
  String get wudu7T => 'Σκούπισμα του κεφαλιού';

  @override
  String get wudu7B =>
      'Με βρεγμένα χέρια, σκουπίστε το κεφάλι από μπροστά προς τα πίσω και πάλι πίσω, μία φορά.';

  @override
  String get wudu8T => 'Σκούπισμα των αυτιών';

  @override
  String get wudu8B =>
      'Σκουπίστε το εσωτερικό των αυτιών με τους δείκτες και το πίσω μέρος με τους αντίχειρες, μία φορά.';

  @override
  String get wudu9T => 'Πλύσιμο των ποδιών';

  @override
  String get wudu9B =>
      'Πλύντε το δεξί πόδι μέχρι και τον αστράγαλο τρεις φορές, και ανάμεσα στα δάχτυλα, μετά το αριστερό.';

  @override
  String get wudu10T => 'Dua μετά το wudu';

  @override
  String get wudu10B =>
      'Δώστε μαρτυρία και ζητήστε από τον Allah να σας καθαρίσει.';

  @override
  String get salah1T => 'Στραφείτε προς την Qibla';

  @override
  String get salah1B =>
      'Σταθείτε με το πρόσωπο προς την Qibla έχοντας wudu και κάντε στην καρδιά σας την πρόθεση για την προσευχή.';

  @override
  String get salah2T => 'Takbir έναρξης';

  @override
  String get salah2B =>
      'Σηκώστε τα χέρια και πείτε Allahu Akbar για να ξεκινήσετε.';

  @override
  String get salah3T => 'Όρθια στάση και απαγγελία';

  @override
  String get salah3B =>
      'Τοποθετήστε το δεξί χέρι πάνω από το αριστερό. Απαγγείλετε τη Surah Al-Fatiha και μετά μια άλλη surah ή μερικά Ayah.';

  @override
  String get salah4T => 'Υπόκλιση (rukoo)';

  @override
  String get salah4B =>
      'Πείτε Allahu Akbar και υποκλιθείτε με την πλάτη ίσια και τα χέρια στα γόνατα.';

  @override
  String get salah5T => 'Ανάταση από το rukoo';

  @override
  String get salah5B =>
      'Σηκωθείτε λέγοντας την πρώτη φράση και τη δεύτερη όταν σταθείτε όρθιοι.';

  @override
  String get salah6T => 'Γονυκλισία (sujood)';

  @override
  String get salah6B =>
      'Πείτε Allahu Akbar και γονατίστε με το μέτωπο και τη μύτη, τις δύο παλάμες, τα δύο γόνατα και τα δάχτυλα των ποδιών στο έδαφος.';

  @override
  String get salah7T => 'Κάθισμα ανάμεσα στις γονυκλισίες';

  @override
  String get salah7B =>
      'Πείτε Allahu Akbar, καθίστε για λίγο και κάντε δεύτερο sujood με τον ίδιο τρόπο. Αυτό ολοκληρώνει μία rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Μετά από κάθε δεύτερη rak\'ah, καθίστε και απαγγείλετε το tashahhud.';

  @override
  String get salah9T => 'Ευλογίες στον Προφήτη';

  @override
  String get salah9B =>
      'Στο τελευταίο κάθισμα, μετά το tashahhud, στείλτε ευλογίες στον Προφήτη ﷺ.';

  @override
  String get salah10T => 'Salam λήξης';

  @override
  String get salah10B =>
      'Γυρίστε το πρόσωπο δεξιά και μετά αριστερά, λέγοντας κάθε φορά As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Υποχρεωτικές rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer ολοκληρώθηκε';
  }

  @override
  String get prayerDoneAccept => 'Είθε ο Αλλάχ να δεχτεί την προσευχή σου';

  @override
  String prayerDoneToday(int count) {
    return 'Σήμερα: $count/5 προσευχές';
  }

  @override
  String get prayerDoneAllFive =>
      'Και οι πέντε προσευχές ολοκληρώθηκαν σήμερα!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count χασανάτ';
  }

  @override
  String get prayerDoneContinue => 'Συνέχεια';

  @override
  String get prayerDoneDouble => 'x2 · Δες μια διαφήμιση';

  @override
  String get prayerDoneDoubled => 'Διπλασιάστηκε!';

  @override
  String get alarmStop => 'ΔΙΑΚΟΠΗ';

  @override
  String get alarmSwipeHint => 'Σύρετε πάνω ή κάτω για διακοπή';

  @override
  String get alarmOpenApp => 'Άνοιγμα εφαρμογής';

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
  String get splashAdsNotice =>
      'Αυτή η ενέργεια ενδέχεται να περιέχει διαφημίσεις';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Μετά το $fajr και μετά το $asr';
  }

  @override
  String get azkarDoneToday => 'Ολοκληρώθηκε σήμερα';

  @override
  String get skinsTitle => 'Θέματα';

  @override
  String get skinsSettingsSubtitle => 'Θέματα εφαρμογής και χάντρες τασμπίχ';

  @override
  String get skinsTabApp => 'Θέμα εφαρμογής';

  @override
  String get skinsTabBeads => 'Χάντρες τασμπίχ';

  @override
  String get skinEmerald => 'Σμαράγδι';

  @override
  String get skinEmeraldDesc => 'Βαθύ σμαράγδι με απαλό χρυσό';

  @override
  String get skinDesert => 'Λυκόφως ερήμου';

  @override
  String get skinDesertDesc => 'Ζεστή άμμος, κεχριμπαρένιο φως, θίνες';

  @override
  String get skinMedina => 'Νύχτα της Μεδίνας';

  @override
  String get skinMedinaDesc => 'Μεσονύχτιο ίντιγκο, ημισέληνος και αστέρια';

  @override
  String get skinAndalus => 'Ρουμπίνι Ανδαλουσίας';

  @override
  String get skinAndalusDesc =>
      'Μπορντό και ροζ χρυσό κάτω από πέταλοειδείς αψίδες';

  @override
  String get skinIsfahan => 'Πλακάκια Ισφαχάν';

  @override
  String get skinIsfahanDesc => 'Τυρκουάζ πλακάκια με οκτάκτινα αστέρια';

  @override
  String get skinAmethyst => 'Αμέθυστος';

  @override
  String get skinAmethystDesc => 'Βιολετί νύχτα με διαπλεκόμενους κύκλους';

  @override
  String get skinOnyxGold => 'Όνυχας και χρυσός';

  @override
  String get skinOnyxGoldDesc => 'Κατάμαυρο, καθαρό χρυσό πλέγμα και πλαίσιο';

  @override
  String get skinRamadan => 'Νύχτα του Ραμαζανιού';

  @override
  String get skinRamadanDesc =>
      'Βασιλικό μπλε, χρυσά φανάρια, τρούλοι και ημισέληνος';

  @override
  String get beadWood => 'Αγαλόχο';

  @override
  String get beadJade => 'Πράσινος νεφρίτης';

  @override
  String get beadOnyx => 'Μαύρος όνυχας';

  @override
  String get beadLapis => 'Λαπίς λάζουλι';

  @override
  String get beadCarnelian => 'Κόκκινο σάρδιο';

  @override
  String get beadPearl => 'Μαργαριτάρι';

  @override
  String get beadAmethyst => 'Αμέθυστος';

  @override
  String get beadTurquoise => 'Τυρκουάζ';

  @override
  String get beadTigersEye => 'Μάτι της τίγρης';

  @override
  String get beadGolden => 'Χρυσό φιλιγκράν';

  @override
  String get skinInUse => 'Σε χρήση';

  @override
  String get skinApply => 'Εφαρμογή';

  @override
  String get skinFree => 'Δωρεάν';

  @override
  String get skinLocked => 'Κλειδωμένο';

  @override
  String skinUnlockHasanat(String count) {
    return 'Φτάστε τα $count Χασανάτ';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Φτάστε τα $count ντικρ';
  }

  @override
  String get skinWatchAd => 'Δείτε μια διαφήμιση: δοκιμάστε το για 3 ημέρες';

  @override
  String get skinPremiumOnly => 'Μόνο για Premium';

  @override
  String get skinGetPremium => 'Ξεκλειδώστε για πάντα με το Premium';

  @override
  String get skinAdNotReady =>
      'Η διαφήμιση δεν είναι έτοιμη ακόμα. Δοκιμάστε ξανά σε λίγο.';

  @override
  String skinUnlockedToast(String name) {
    return 'Το $name ξεκλειδώθηκε!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Τα Χασανάτ σας: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Το ντικρ σας: $count';
  }

  @override
  String get skinChooseBeads => 'Επιλέξτε χάντρες';

  @override
  String skinTrialLeft(String time) {
    return 'Δοκιμή · απομένουν $time';
  }

  @override
  String skinTrialToast(String name) {
    return 'Το $name ξεκλειδώθηκε για 3 ημέρες';
  }

  @override
  String get skinRamadanFreeHint => 'Δωρεάν κάθε Ραμαζάνι';

  @override
  String get skinsTabFrames => 'Πλαίσια';

  @override
  String get frameHint => 'Πλαίσιο γύρω από τον τίτλο της σούρας. Όλα δωρεάν.';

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
  String get frameNone => 'Χωρίς πλαίσιο';

  @override
  String get frameCartouche => 'Καρτούς';

  @override
  String get frameClassic => 'Κλασικό χρυσό';

  @override
  String get frameMihrab => 'Αψίδα μιχράμπ';

  @override
  String get frameOttoman => 'Οθωμανικό';

  @override
  String get frameStar => 'Άκρα αστεριού';

  @override
  String get frameVine => 'Έλικες κλήματος';

  @override
  String get frameBeads => 'Περίγραμμα μαργαριταριών';

  @override
  String get frameRoyal => 'Βασιλικό στέμμα';

  @override
  String get notificationPermissionNeeded =>
      'Επιτρέψτε τις ειδοποιήσεις στις Ρυθμίσεις για να λαμβάνετε αυτήν την υπενθύμιση.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Νέα θέματα και χάντρες: δοκιμάστε τα όλα δωρεάν για 7 ημέρες. Απομένουν $time';
  }

  @override
  String get newBadge => 'ΝΕΟ';

  @override
  String get iapSuccessTitle => 'Η αγορά ολοκληρώθηκε';

  @override
  String iapSuccessBody(String product) {
    return 'Το $product είναι πλέον δικό σας. Ευχαριστούμε που υποστηρίζετε την εφαρμογή!';
  }

  @override
  String get iapRestoredTitle => 'Η αγορά επαναφέρθηκε';

  @override
  String iapRestoredBody(String product) {
    return 'Το $product είναι ξανά ενεργό σε αυτή τη συσκευή.';
  }

  @override
  String get iapFailedTitle => 'Η αγορά δεν ολοκληρώθηκε';

  @override
  String get iapFailedBody =>
      'Δεν έχετε χρεωθεί. Ελέγξτε τη σύνδεση και τον τρόπο πληρωμής και δοκιμάστε ξανά.';

  @override
  String get iapUnlockSkins =>
      'Όλα τα θέματα και οι χάντρες τασμπίχ ξεκλειδώθηκαν';

  @override
  String get iapChooseTheme => 'Επιλέξτε θέμα';

  @override
  String get hifzGuide =>
      'Πατήστε εδώ για απομνημόνευση: επαναλάβετε τα εδάφια και κρύψτε το κείμενο για να ελεγχθείτε';

  @override
  String get gotIt => 'Κατάλαβα';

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
  String get alarmVibrateOnly => 'Μόνο δόνηση για αυτή την προσευχή';

  @override
  String get prayerAlertQuestion => 'Πώς να σας ειδοποιούν οι ώρες προσευχής;';

  @override
  String get prayerAlertAdhan => 'Αζάν';

  @override
  String get prayerAlertChangeLater =>
      'Μπορείτε να το αλλάξετε για κάθε προσευχή στην αρχική οθόνη.';

  @override
  String get inviteFriends => 'Προσκάλεσε φίλους';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Κέρδισε $points πόντους κάθε μέρα που προσκαλείς';
  }

  @override
  String get inviteSheetTitle => 'Προσκάλεσε φίλους, κέρδισε πόντους';

  @override
  String get inviteRewardYou => 'Εσύ, μία φορά την ημέρα';

  @override
  String get inviteRewardFriend => 'Ο φίλος σου, όταν το εγκαταστήσει';

  @override
  String get inviteDoneToday => 'Το πήρες σήμερα, έλα ξανά αύριο';

  @override
  String get inviteSheetBody =>
      'Μοιράσου το Quran Pro για να μη χάνουν οι φίλοι σου καμία προσευχή. Οι πόντοι ξεκλειδώνουν θέματα και χάντρες τασμπίχ.';

  @override
  String get inviteShareButton => 'Κοινοποίηση συνδέσμου πρόσκλησης';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Ασσαλάμου αλέικουμ! Χρησιμοποιώ το Quran Pro για τις ώρες προσευχής με αζάν, κίμπλα και Κοράνι. Εγκατάστησέ το με τον σύνδεσμό μου και πάρε $points δωρεάν πόντους: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Ένα δώρο καλωσορίσματος από τον φίλο σου';

  @override
  String get pointsTaskInvite => 'Προσκάλεσε έναν φίλο';

  @override
  String get appNewsSetting => 'Νέα εφαρμογής';

  @override
  String get appNewsSettingSubtitle =>
      'Ενημερώσεις και περιστασιακές υπενθυμίσεις';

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
