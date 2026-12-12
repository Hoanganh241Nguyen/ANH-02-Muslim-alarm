// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get week => 'Semaine';

  @override
  String get month => 'Mois';

  @override
  String get lifetime => 'À vie';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Faites une pause dans votre travail et prenez le temps pour Allah.';

  @override
  String get prayerAlarmDefaultName => 'Prière';

  @override
  String productUnavailable(Object id) {
    return 'Le produit $id n\'est pas disponible à l\'achat.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Achat de $productId réussi !';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Achat de $productId restauré !';
  }

  @override
  String daysCount(Object count) {
    return '$count jours';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'À VENIR : $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Distance jusqu\'à La Mecque : $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Me le rappeler dans $minutes minutes';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'C\'est l\'heure de la prière de $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Tour : $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language sélectionné';
  }

  @override
  String juzNumber(Object juz) {
    return 'Jouz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Page $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName : verset $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count versets';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah n° : $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current sur $total Ayahs';
  }

  @override
  String get selectSurah => 'Choisir une sourate';

  @override
  String get meccan => 'MECQUOISE';

  @override
  String get medinan => 'MÉDINOISE';

  @override
  String levelNumber(Object level) {
    return 'NIVEAU $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sourate Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 jouz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 pages';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 pages';

  @override
  String get text28cclearsky => '28°C - Ciel dégagé';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 pages';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'À propos';

  @override
  String get aboutQuranPro => 'À propos de Quran Pro';

  @override
  String get activity => 'Activité';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'La publicité se charge. Veuillez réessayer dans un instant.';

  @override
  String get addCustomDhikr => 'Ajouter un dhikr personnalisé';

  @override
  String get addCustomDhikr2 => 'Ajouter un dhikr personnalisé';

  @override
  String get addDhikr => 'Ajouter un dhikr';

  @override
  String get adjustPosition => 'AJUSTER LA POSITION';

  @override
  String get afternoon => 'APRÈS-MIDI';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ALIGNÉ SUR LA QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Toute louange revient à Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Toutes les fonctionnalités premium à prix réduit';

  @override
  String get allInOneQuranApp => 'L\'application Coran tout-en-un';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah me suffit ; il n\'y a de divinité que Lui';

  @override
  String get allahIsTheGreatest => 'Allah est le plus Grand';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Autorisez la localisation ou touchez Réessayer pour utiliser les horaires de secours.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Autorisez les notifications pour recevoir les horaires de prière et les rappels quotidiens.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Autoriser l\'application à fonctionner en arrière-plan';

  @override
  String get app => 'Application';

  @override
  String get arabic => 'Arabe';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Moy.';

  @override
  String get ayah => 'Verset';

  @override
  String get batteryOptimization => 'Optimisation de la batterie';

  @override
  String get beautifulWidgets => 'Widgets élégants';

  @override
  String get bestValue => 'MEILLEURE OFFRE';

  @override
  String get blackOnyx => 'Onyx noir';

  @override
  String get bookmarks => 'Marque-pages';

  @override
  String get brightIvoryInterface => 'Interface ivoire lumineuse';

  @override
  String get calculatingDistance => 'Calcul de la distance...';

  @override
  String get calibrateYourDirection => 'Calibrez votre direction';

  @override
  String get cancel => 'Annuler';

  @override
  String get change => 'Modifier';

  @override
  String get changeTasbihMode => 'Changer de mode Tasbih ?';

  @override
  String get chooseDhikr => 'Choisir un dhikr';

  @override
  String get chooseDisplayLanguage => 'Choisir la langue d\'affichage';

  @override
  String get chooseTheme => 'Choisir un thème';

  @override
  String get chooseYourPreferredLanguage => 'Choisissez votre langue préférée';

  @override
  String get clickOrSwipeToCount => 'Touchez ou glissez pour compter';

  @override
  String get close => 'Fermer';

  @override
  String get closeCustomGoal => 'Fermer l\'objectif personnalisé';

  @override
  String get completeAtLeast33Dhikr => 'Effectuez au moins 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Reliez votre cœur au Saint Coran.';

  @override
  String get continueReading => 'Reprendre la lecture';

  @override
  String get countsPerRound => 'Répétitions par tour';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Composez votre collection de perles spirituelles finement travaillées.';

  @override
  String get current => 'ACTUEL';

  @override
  String get current2 => 'Actuel';

  @override
  String get currentLocationToMecca => 'Position actuelle vers La Mecque';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'La progression actuelle sera réinitialisée pour le nouveau mode.';

  @override
  String get currentStreak => 'Série actuelle';

  @override
  String get custom => 'Personnalisé';

  @override
  String get customDhikr => 'Dhikr personnalisé';

  @override
  String get customGoal => 'Objectif personnalisé';

  @override
  String get customPrayerSounds => 'Sons de prière personnalisés';

  @override
  String get dailyGoal => 'Objectif quotidien';

  @override
  String get dailyQuests => 'Défis quotidiens';

  @override
  String get dailyQuranReminder => 'Rappel quotidien du Coran';

  @override
  String get dailyReminders => 'Rappels quotidiens';

  @override
  String get dailyTasbih => 'Tasbih quotidien';

  @override
  String get dark => 'Sombre';

  @override
  String get dawn => 'AUBE';

  @override
  String get debug => 'Débogage';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Activité de dhikr';

  @override
  String get dhuAlHijjah => 'Dhou Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhou Al-Qadah';

  @override
  String get dhuhr => 'Dhouhr';

  @override
  String get direction => 'DIRECTION';

  @override
  String get disableBatteryOptimization =>
      'Désactiver l\'optimisation de la batterie';

  @override
  String get disableOptimization => 'DÉSACTIVER L\'OPTIMISATION';

  @override
  String get distance => 'DISTANCE';

  @override
  String get e => 'E';

  @override
  String get eGHasbunallah => 'ex. HasbunAllah';

  @override
  String get east => 'Est';

  @override
  String get enableAutoStart => 'Activer le démarrage automatique';

  @override
  String get enableNotifications => 'Activer les notifications';

  @override
  String get notificationsEnabled => 'Notifications activées';

  @override
  String get enableReminders => 'Activer les rappels';

  @override
  String get english => 'Anglais';

  @override
  String get enterYourName => 'Saisissez votre nom';

  @override
  String get equipped => 'ÉQUIPÉ';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Tout ce qu\'il vous faut pour une meilleure expérience du Coran.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Commentaires';

  @override
  String get first => 'Premier';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Pour un résultat optimal, gardez votre téléphone à plat et loin des objets magnétiques.';

  @override
  String get free => 'Gratuit';

  @override
  String get fullBundle => 'Pack complet';

  @override
  String get getAnAdFreeExperienceForever =>
      'Profitez d\'une expérience sans publicité à vie';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Recevez des rappels de lecture et restez régulier.';

  @override
  String get getStarted => 'Commencer';

  @override
  String get gloryAndPraiseBeToAllah => 'Gloire et louange à Allah';

  @override
  String get gloryBeToAllah => 'Gloire à Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Gloire à Allah, le Magnifique';

  @override
  String get goToHome => 'Aller à l\'accueil';

  @override
  String get goldenEngraved => 'Gravé doré';

  @override
  String get greenJade => 'Jade vert';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoï, Viêt Nam';

  @override
  String get haptic => 'Vibration';

  @override
  String get hasanatHub => 'Espace Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Accueil';

  @override
  String get howYourDataIsHandled => 'Comment vos données sont traitées';

  @override
  String get iSeekForgivenessFromAllah => 'Je demande pardon à Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Je cherche refuge auprès d\'Allah contre Satan le maudit';

  @override
  String get immediateAlerts => 'Alertes immédiates';

  @override
  String get inTheNameOfAllah => 'Au nom d\'Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Certes, nous appartenons à Allah et c\'est à Lui que nous retournons';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Icha';

  @override
  String get jumadaAlAwwal => 'Joumada Al-Awwal';

  @override
  String get jumadaAlThani => 'Joumada Al-Thani';

  @override
  String get juz => 'JOUZ';

  @override
  String get juz2 => 'Jouz';

  @override
  String get keepAdhanAlarmsReliable => 'Gardez des alarmes adhan fiables';

  @override
  String get keepItUpYouReDoingGreat =>
      'Continuez ainsi ! Vous vous en sortez très bien.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Gardez des appels à la prière fiables même lorsque l\'application est fermée.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Langue';

  @override
  String get lapisLazuli => 'Lapis-lazuli';

  @override
  String get last7Days => '7 derniers jours';

  @override
  String get later => 'PLUS TARD';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Commençons votre beau voyage avec le Coran.';

  @override
  String get letSPersonalizeYourExperience =>
      'Personnalisons\nvotre expérience';

  @override
  String get light => 'Clair';

  @override
  String get lightMode => 'Mode clair';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Écoutez ou lisez un verset aujourd\'hui';

  @override
  String get locating => 'Localisation...';

  @override
  String get location => 'Localisation';

  @override
  String get locationPermissionsAreDenied =>
      'L\'accès à la localisation est refusé';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'L\'accès à la localisation est définitivement refusé.';

  @override
  String get locationServicesAreDisabled =>
      'Les services de localisation sont désactivés.';

  @override
  String get longestStreak => 'Meilleure série';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Plus tard';

  @override
  String get meccaSaudiArabia => 'La Mecque, Arabie saoudite';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Mon Seigneur, pardonne et fais miséricorde';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Mon Seigneur, j\'ai besoin de tout bien que Tu fais descendre vers moi';

  @override
  String get myLordIncreaseMeInKnowledge => 'Mon Seigneur, augmente ma science';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Mon Seigneur, facilite et ne rends pas difficile';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Nom (facultatif)';

  @override
  String get next => 'Suivant';

  @override
  String get nextDhikr => 'Dhikr suivant';

  @override
  String get nextPrayer => 'PROCHAINE PRIÈRE';

  @override
  String get night => 'NUIT';

  @override
  String get nightEmeraldInterface => 'Interface émeraude nocturne';

  @override
  String get noBookmarksYet => 'Aucun marque-page pour l\'instant';

  @override
  String get noon => 'MIDI';

  @override
  String get north => 'Nord';

  @override
  String get northeast => 'Nord-est';

  @override
  String get northwest => 'Nord-ouest';

  @override
  String get notificationsAlarm => 'Notifications et alarme';

  @override
  String get notificationsForPrayerTimes =>
      'Notifications des horaires de prière';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'Ô Allah, prie sur Muhammad';

  @override
  String get oEverLivingOSustainer => 'Ô Vivant, ô Subsistant par Soi';

  @override
  String get openAutoStart => 'OUVRIR LE DÉMARRAGE AUTO';

  @override
  String get optimizeAdhanPerformance =>
      'Optimiser les performances de l\'adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Notre Seigneur, accorde-nous un bien ici-bas';

  @override
  String get page => 'PAGE';

  @override
  String get pearl => 'Perle';

  @override
  String get personalizeYourAdhanNotifications =>
      'Personnalisez vos notifications d\'adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Louange à Allah, Seigneur des mondes';

  @override
  String get prayerAlarms => 'Alarmes de prière';

  @override
  String get prayerSchedule => 'Horaires de prière';

  @override
  String get prayerTimeNotifications => 'Notifications des heures de prière';

  @override
  String get prayerTimesAreLoading => 'Chargement des horaires de prière';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Horaires de prière, Qibla, lecture du Coran et Tasbih dans un seul compagnon quotidien.';

  @override
  String get prayerQuranQibla => 'PRIÈRE • CORAN • QIBLA';

  @override
  String get premiumThemes => 'Thèmes premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Préparation de votre voyage spirituel...';

  @override
  String get previousDhikr => 'Dhikr précédent';

  @override
  String get privacyChoices => 'Choix de confidentialité';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Boussole Qibla';

  @override
  String get qiblaMap => 'Carte de la Qibla';

  @override
  String get quran => 'Coran';

  @override
  String get quranPlayback => 'Lecture audio du Coran';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro réunit les horaires de prière, la Qibla, la lecture du Coran et le Tasbih dans un compagnon quotidien tout simple.';

  @override
  String get quranProPreferences => 'Préférences de Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro enregistre les préférences d\'accueil et de progression localement sur cet appareil. Des données analytiques peuvent être utilisées pour améliorer la stabilité et la qualité.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro enregistre votre progression de Tasbih localement sur cet appareil. Des données analytiques peuvent être utilisées pour améliorer la stabilité de l\'application et la qualité du produit.';

  @override
  String get quranRecitation => 'Récitation du Coran';

  @override
  String get rabbanaAtinaFidDunyaHasanah => 'Rabbana atina fid-dunya hasanah';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      'Rabbi inni lima anzalta ilayya min khayrin faqir';

  @override
  String get rabbiYassirWaLaTuassir => 'Rabbi yassir wa la tuassir';

  @override
  String get rabbiZidniIlma => 'Rabbi zidni ilma';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin =>
      'Rabbighfir warham wa anta khayrur rahimin';

  @override
  String get rabiAlAwwal => 'Rabi Al-Awwal';

  @override
  String get rabiAlThani => 'Rabi Al-Thani';

  @override
  String get rateApp => 'Noter l\'application';

  @override
  String get rateQuranPro => 'Noter Quran Pro';

  @override
  String get readListen => 'Lire et écouter';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Lisez le Coran avec de belles récitations.';

  @override
  String get recent => 'Récent';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Recommandé pour Xiaomi, Oppo, Vivo et Huawei';

  @override
  String get redCarnelian => 'Cornaline rouge';

  @override
  String get remindMeAt => 'Me rappeler à';

  @override
  String get removeAds => 'Supprimer les publicités';

  @override
  String get requestingLocationPermission =>
      'Demande d\'accès à la localisation...';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get retry => 'Réessayer';

  @override
  String get returnToCompass => 'Retour à la boussole';

  @override
  String get s => 'S';

  @override
  String get save => 'Enregistrer';

  @override
  String get saveGoal => 'Enregistrer l\'objectif';

  @override
  String get searchSurahNumberArabic =>
      'Rechercher une sourate, un numéro, en arabe...';

  @override
  String get searchSurah => 'Rechercher une sourate...';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get selectTheThemeYouLike => 'Sélectionnez le thème qui vous plaît';

  @override
  String get selectYourBead => 'Choisissez votre perle';

  @override
  String get shop => 'Boutique';

  @override
  String get shopCustomization => 'Boutique et personnalisation';

  @override
  String get sound => 'Son';

  @override
  String get south => 'Sud';

  @override
  String get southeast => 'Sud-est';

  @override
  String get southwest => 'Sud-ouest';

  @override
  String get specialOccasionsAndMore => 'Occasions spéciales et plus encore';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'La notation sur le store sera activée dès que la fiche de production sera prête.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'COUCHER DU SOLEIL';

  @override
  String get supportQuranProOnTheStore => 'Soutenez Quran Pro sur le store';

  @override
  String get surah => 'Sourate';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Réglages du Tasbih';

  @override
  String get tellUsWhatToImprove => 'Dites-nous ce qu\'il faut améliorer';

  @override
  String get termsOfUse => 'Conditions d\'utilisation';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Merci d\'utiliser Quran Pro. La notation sur le store sera activée dès que la fiche de production sera prête.';

  @override
  String get thereIsNoDeityExceptAllah => 'Il n\'y a de divinité qu\'Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Il n\'y a de force ni de puissance qu\'en Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Cela nous aide à personnaliser vos rappels et à suivre votre progression.';

  @override
  String get tigerSEye => 'Œil-de-tigre';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get total => 'Total';

  @override
  String get totalHasanat => 'TOTAL HASANAT';

  @override
  String get trackProgress => 'Suivre la progression';

  @override
  String get trackYourReadingAndAchievements =>
      'Suivez votre lecture et vos accomplissements.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get undo => 'Annuler';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Débloquez tous les thèmes et personnalisations';

  @override
  String get usageGuidelines => 'Règles d\'utilisation';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Utilisez Quran Pro avec respect pour votre adoration personnelle, votre apprentissage et vos routines islamiques quotidiennes.';

  @override
  String get viewAll => 'Tout voir';

  @override
  String get w => 'O';

  @override
  String get welcome => 'Bienvenue';

  @override
  String get west => 'Ouest';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Tout est prêt !';

  @override
  String get yourProgress => 'Votre progression';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get amethyst => 'Améthyste';

  @override
  String get indonesian => 'Indonésien';

  @override
  String get turkish => 'Turc';

  @override
  String get vietnamese => 'Vietnamien';

  @override
  String get turquoise => 'Turquoise';

  @override
  String get wood => 'Bois';

  @override
  String get left => 'restant';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Restez inspiré sur votre écran d\'accueil.';

  @override
  String get settings => 'Paramètres';

  @override
  String get rounds => 'Tours';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Rappels de prière et alarme plein écran';

  @override
  String get holyMessage => 'Rappel quotidien';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Tous les réglages de l\'app au même endroit';

  @override
  String get aboutQuranProDescription =>
      'Horaires de prière, Qibla, lecture du Quran et Tasbih dans un seul compagnon quotidien.';

  @override
  String get feedbackDescription =>
      'Envoyez vos commentaires à support@quranpro.app. Vos suggestions aident à améliorer Prière, Quran, Qibla et Tasbih.';

  @override
  String get stopAudio => 'Arrêter l\'audio';

  @override
  String get previousAyah => 'Ayah précédente';

  @override
  String get nextAyah => 'Ayah suivante';

  @override
  String get reminderRing => 'Son activé';

  @override
  String get reminderVibrate => 'Vibreur seul';

  @override
  String get reminderSilent => 'Désactivé';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get unlimited => 'Illimité';

  @override
  String get skip => 'Passer';

  @override
  String get productUnavailableFriendly =>
      'Cet article n\'est pas disponible pour le moment. Veuillez réessayer plus tard.';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get calibratingCompass =>
      'Calibrage… faites un 8 avec votre téléphone';

  @override
  String get estimatedLocation => 'Position estimée';

  @override
  String get exploreMore => 'Explorer';

  @override
  String get dailyToolkit => 'Outils islamiques du quotidien';

  @override
  String get toolkitMore => 'Plus';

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
  String get namesOfAllah => 'Les 99 noms d\'Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Rechercher un nom ou un sens';

  @override
  String get noNamesFound => 'Aucun nom trouvé';

  @override
  String get islamicCalendar => 'Calendrier islamique';

  @override
  String get hijriCalendarSubtitle => 'Dates Hijri et événements islamiques';

  @override
  String get upcomingIslamicEvents => 'Événements à venir';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dans $count jours',
      one: 'Demain',
      zero: 'Aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Nouvel An islamique';

  @override
  String get eventAshura => 'Jour d\'Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra et Mi\'raj';

  @override
  String get eventMidShaban => 'Mi-Sha\'ban';

  @override
  String get eventRamadanStart => 'Début du Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Aïd al-Fitr';

  @override
  String get eventArafah => 'Jour d\'Arafah';

  @override
  String get eventEidAlAdha => 'Aïd al-Adha';

  @override
  String get hijriDateNote =>
      'Les dates Hijri sont calculées (Umm al-Qura) et peuvent différer d\'un jour de l\'observation locale de la lune.';

  @override
  String get calendarHijri => 'Hégirien';

  @override
  String get calendarGregorian => 'Grégorien';

  @override
  String get holyMessageText1 =>
      'Les meilleurs d\'entre vous sont ceux qui ont le meilleur comportement et le meilleur caractère. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ne regarde ni vos apparences ni vos biens, mais Il regarde vos cœurs et vos actes. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Les actes les plus aimés d\'Allah sont les plus réguliers, même s\'ils sont petits. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'La douceur est un signe de foi, et celui qui n\'est pas doux n\'a pas de foi. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Dites une bonne parole ou taisez-vous. (Bukhari)';

  @override
  String get aboutTagline =>
      'Votre compagnon quotidien pour la prière, le Quran et le rappel d\'Allah.';

  @override
  String get aboutFeaturesTitle => 'Au programme';

  @override
  String get aboutFeaturePrayerTitle => 'Horaires de prière et Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Horaires précis selon votre position, avec alarmes Adhan plein écran.';

  @override
  String get aboutFeatureQiblaTitle => 'Direction de la Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Une boussole qui pointe vers la Kaaba où que vous soyez.';

  @override
  String get aboutFeatureQuranTitle => 'Lire le Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Les 114 sourates, avec des marque-pages pour reprendre là où vous vous êtes arrêté.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih numérique';

  @override
  String get aboutFeatureTasbihBody =>
      'Comptez votre dhikr d\'une simple pression.';

  @override
  String get aboutFeatureNamesTitle => '99 Noms et calendrier islamique';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, dates Hijri et fêtes islamiques.';

  @override
  String get aboutFeatureReminderTitle => 'Rappels quotidiens et séries';

  @override
  String get aboutFeatureReminderBody =>
      'Un hadith chaque jour et des séries pour rester régulier.';

  @override
  String get prayerTracker => 'Suivi des prières';

  @override
  String get prayerTrackerSubtitle => 'Cochez les prières accomplies';

  @override
  String prayedToday(int count) {
    return '$count/5 prières faites aujourd\'hui';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Marquer $prayer comme priée';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer n\'a pas encore commencé';
  }

  @override
  String get tapTimelineToMark => 'Touchez une heure de prière pour la cocher';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer marquée comme priée (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
      zero: 'Pas encore de série',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Taux de réalisation';

  @override
  String get totalPrayersLogged => 'Prières enregistrées';

  @override
  String get todayPrayers => 'Aujourd\'hui';

  @override
  String get fullDayStreakHint =>
      'Une série compte les jours où les cinq prières sont cochées.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Concentrez-vous pleinement sur votre adoration, sans publicité.';

  @override
  String get paywallChoosePlan => 'Choisissez votre formule';

  @override
  String paywallContinue(String price) {
    return 'Continuer · $price';
  }

  @override
  String get paywallOneTimeNote => 'Paiement unique. Pas un abonnement.';

  @override
  String get paywallBenefitNoAds => 'Aucune publicité sur aucun écran';

  @override
  String get paywallBenefitFocus => 'Lisez le Quran et priez sans interruption';

  @override
  String get paywallBenefitLifetime => 'Payez une fois, gardez pour toujours';

  @override
  String get paywallBenefitSupport =>
      'Soutenez les futures mises à jour de Quran Pro';

  @override
  String get paywallLifetime => 'À vie';

  @override
  String get periodModeTitle => 'Mode menstruel';

  @override
  String get periodModeOff =>
      'Suspendez le suivi les jours où vous ne priez pas. Votre série est conservée.';

  @override
  String periodModeOn(String date) {
    return 'Activé depuis le $date. Ces jours n\'interrompent pas votre série.';
  }

  @override
  String get periodExcusedDay => 'Dispensé';

  @override
  String get periodLongPressHint =>
      'Appuyez longuement sur une date pour la marquer comme jour de dispense.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'C\'est vendredi : préparez-vous pour Jumu\'ah et lisez la sourate Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Rappel du vendredi';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah et sourate Al-Kahf, vendredi 10:00';

  @override
  String get azkarMorning => 'Azkar du matin';

  @override
  String get azkarEvening => 'Azkar du soir';

  @override
  String get azkarMorningReminderBody =>
      'Commencez votre journée par le rappel du matin.';

  @override
  String get azkarEveningReminderBody => 'C\'est l\'heure du rappel du soir.';

  @override
  String get azkarReminderSetting => 'Rappels d\'Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Matin 7:00 et soir 17:00';

  @override
  String get islamicRemindersChannel => 'Rappels islamiques';

  @override
  String get addHomeWidget => 'Ajouter un widget à l\'écran d\'accueil';

  @override
  String get addHomeWidgetSubtitle =>
      'Prochaine prière et compte à rebours en un coup d\'œil';

  @override
  String get addHomeWidgetUnsupported =>
      'Votre lanceur ne permet pas d\'ajouter des widgets depuis l\'app. Appuyez longuement sur l\'écran d\'accueil, ouvrez Widgets et choisissez Quran Pro.';

  @override
  String get countdownNotification => 'Compte à rebours dans les notifications';

  @override
  String get countdownNotificationSubtitle =>
      'Gardez la prochaine prière et le temps restant dans la barre de notifications';

  @override
  String get azkarTitle => 'Duas et Azkar';

  @override
  String get azkarSubtitle => 'Rappel quotidien tiré de Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Répéter $count×';
  }

  @override
  String get azkarTapToCount => 'Touchez la carte pour compter';

  @override
  String get azkarDone => 'Terminé';

  @override
  String get azkarAllDone => 'Tout est terminé. Qu\'Allah l\'accepte de vous.';

  @override
  String get azkarReset => 'Recommencer';

  @override
  String azkarSource(String source) {
    return 'Source : $source';
  }

  @override
  String get azkarCatMorning => 'Matin';

  @override
  String get azkarCatEvening => 'Soir';

  @override
  String get azkarCatAfterPrayer => 'Après la prière';

  @override
  String get azkarCatSleep => 'Avant de dormir';

  @override
  String get azkarCatWaking => 'Au réveil';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Mosquée';

  @override
  String get azkarCatHome => 'Sortir et entrer de la maison';

  @override
  String get azkarCatFood => 'Repas';

  @override
  String get azkarCatTravel => 'Voyage';

  @override
  String get azkarCatDistress => 'Angoisse et détresse';

  @override
  String get azkarCatForgiveness => 'Demander pardon';

  @override
  String get azkarCatPraise => 'Glorifier Allah';

  @override
  String get widgetPromptTitle =>
      'Les horaires de prière sur votre écran d\'accueil';

  @override
  String get widgetPromptBody =>
      'Voyez la prochaine prière et un compte à rebours en direct sans ouvrir l\'app.';

  @override
  String get widgetPromptAdd => 'Ajouter le widget';

  @override
  String get widgetPromptLater => 'Plus tard';

  @override
  String get khatmTitle => 'Planificateur de Khatm';

  @override
  String get khatmSubtitle => 'Terminez tout le Quran dans les temps';

  @override
  String get khatmChoosePlan => 'Terminer le Quran en';

  @override
  String khatmDays(int days) {
    return '$days jours';
  }

  @override
  String get khatmStart => 'Démarrer le plan';

  @override
  String get khatmToday => 'Lecture du jour';

  @override
  String khatmPages(int from, int to) {
    return 'Pages $from – $to';
  }

  @override
  String get khatmMarkDone => 'J\'ai lu la portion du jour';

  @override
  String get khatmTodayDone => 'La portion du jour est faite';

  @override
  String khatmProgress(int page) {
    return '$page / 604 pages';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days jours restants';
  }

  @override
  String get khatmCurrentPage => 'Pages lues';

  @override
  String get khatmFinished =>
      'Vous avez terminé le Quran ! Qu\'Allah l\'accepte.';

  @override
  String get khatmStartAgain => 'Commencer un nouveau Khatm';

  @override
  String khatmCompleted(int count) {
    return 'Khatms terminés : $count';
  }

  @override
  String get khatmChangePlan => 'Changer de plan';

  @override
  String get qadaTitle => 'Prières Qada';

  @override
  String get qadaSubtitle => 'Suivez les prières manquées à rattraper';

  @override
  String qadaOwedTotal(int count) {
    return '$count prières à rattraper';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count rattrapées';
  }

  @override
  String get qadaMakeUp => 'Une rattrapée';

  @override
  String get qadaEstimate => 'Ajouter des jours manqués';

  @override
  String get qadaEstimateHint => 'Ajoute une de chaque prière par jour';

  @override
  String get qadaDaysField => 'Jours';

  @override
  String get qadaAdd => 'Ajouter';

  @override
  String khatmPerDay(int pages) {
    return 'Environ $pages pages par jour';
  }

  @override
  String get zakatTitle => 'Calculateur de Zakat';

  @override
  String get zakatSubtitle => '2,5 % de l\'épargne au-dessus du nisab';

  @override
  String get zakatAssets => 'Ce que vous possédez';

  @override
  String get zakatCash => 'Espèces et soldes bancaires';

  @override
  String get zakatGoldGrams => 'Or (grammes)';

  @override
  String get zakatSilverGrams => 'Argent (grammes)';

  @override
  String get zakatInvestments => 'Investissements et marchandises';

  @override
  String get zakatReceivables => 'Argent qu\'on vous doit';

  @override
  String get zakatDebts => 'Dettes exigibles';

  @override
  String get zakatPrices => 'Prix du jour (par gramme)';

  @override
  String get zakatGoldPrice => 'Prix de l\'or';

  @override
  String get zakatSilverPrice => 'Prix de l\'argent';

  @override
  String get zakatNisabBasis => 'Nisab basé sur';

  @override
  String get zakatGoldNisab => 'Or (85 g)';

  @override
  String get zakatSilverNisab => 'Argent (595 g)';

  @override
  String get zakatNetWealth => 'Richesse soumise à la Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat due';

  @override
  String get zakatBelowNisab =>
      'En dessous du nisab : aucune Zakat n\'est due.';

  @override
  String get zakatNeedPrice =>
      'Saisissez le prix de l\'or ou de l\'argent pour calculer le nisab.';

  @override
  String get zakatDisclaimer =>
      'La Zakat est due sur la richesse détenue pendant une année lunaire complète. Pour les cas particuliers, demandez à un savant.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar et vos jeûnes';

  @override
  String ramadanDaysUntil(int days) {
    return '$days jours avant le Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Jour $day du Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Fin du Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Jusqu\'à l\'Iftar';

  @override
  String get ramadanUntilSuhoor => 'Jusqu\'à la fin du Suhoor';

  @override
  String get ramadanFastLog => 'Mes jeûnes';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total jours jeûnés';
  }

  @override
  String get ramadanFastHint => 'Touchez un jour pour le marquer comme jeûné.';

  @override
  String get ramadanSuhoorReminder => 'Rappel du Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minutes avant Fajr, pendant le Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'C\'est l\'heure du Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr est à $time. Mangez et buvez avant.';
  }

  @override
  String get ramadanNeedLocation =>
      'Les horaires de prière sont nécessaires pour le Suhoor et l\'Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua de l\'Iftar';

  @override
  String get azkarCatIftar => 'Rupture du jeûne';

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
  String get verseOfTheDay => 'Ayah du jour';

  @override
  String get shortcutsNow => 'Maintenant';

  @override
  String get shortcutKhatmToday => 'Lecture du Quran du jour';

  @override
  String get shortcutStartKhatm => 'Planifier un Khatm';

  @override
  String get hifzTitle => 'Mémoriser';

  @override
  String get hifzSubtitle => 'Répétez les ayahs jusqu\'à les retenir';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Répéter chaque ayah';

  @override
  String get hifzRounds => 'Répéter toute la plage';

  @override
  String get hifzEndless => 'Jusqu\'à ce que j\'arrête';

  @override
  String get hifzHideText => 'Masquer le texte arabe';

  @override
  String get hifzHideTextHint => 'Touchez une ayah pour vous vérifier';

  @override
  String get hifzStart => 'Commencer la mémorisation';

  @override
  String get hifzStop => 'Arrêter';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · tour $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Guide du Wudu et de la Salah';

  @override
  String get guideSubtitle => 'Étape par étape';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Suit la pratique sunnite courante. Certains détails diffèrent selon les écoles ; suivez ce qui vous a été enseigné.';

  @override
  String guideStep(int n) {
    return 'Étape $n';
  }

  @override
  String get wudu1T => 'Intention et Bismillah';

  @override
  String get wudu1B =>
      'Formulez dans votre cœur l\'intention d\'accomplir le wudu, puis dites Bismillah.';

  @override
  String get wudu2T => 'Se laver les mains';

  @override
  String get wudu2B =>
      'Lavez les deux mains jusqu\'aux poignets trois fois, y compris entre les doigts.';

  @override
  String get wudu3T => 'Se rincer la bouche';

  @override
  String get wudu3B =>
      'Prenez de l\'eau dans la bouche, faites-la tourner et recrachez-la, trois fois.';

  @override
  String get wudu4T => 'Se rincer le nez';

  @override
  String get wudu4B =>
      'Aspirez de l\'eau dans le nez avec la main droite et expulsez-la avec la gauche, trois fois.';

  @override
  String get wudu5T => 'Se laver le visage';

  @override
  String get wudu5B =>
      'Lavez tout le visage, de la racine des cheveux au menton et d\'une oreille à l\'autre, trois fois.';

  @override
  String get wudu6T => 'Se laver les bras';

  @override
  String get wudu6B =>
      'Lavez le bras droit du bout des doigts jusqu\'au coude inclus trois fois, puis le gauche.';

  @override
  String get wudu7T => 'Passer la main sur la tête';

  @override
  String get wudu7B =>
      'Avec les mains mouillées, passez-les sur la tête de l\'avant vers l\'arrière puis de nouveau vers l\'avant, une fois.';

  @override
  String get wudu8T => 'Essuyer les oreilles';

  @override
  String get wudu8B =>
      'Essuyez l\'intérieur des oreilles avec les index et l\'arrière avec les pouces, une fois.';

  @override
  String get wudu9T => 'Se laver les pieds';

  @override
  String get wudu9B =>
      'Lavez le pied droit jusqu\'à la cheville incluse trois fois, y compris entre les orteils, puis le gauche.';

  @override
  String get wudu10T => 'Dua après le wudu';

  @override
  String get wudu10B =>
      'Prononcez le témoignage de foi et demandez à Allah de vous purifier.';

  @override
  String get salah1T => 'Faire face à la Qibla';

  @override
  String get salah1B =>
      'Tenez-vous debout face à la Qibla en état de wudu et formulez dans votre cœur l\'intention de la prière.';

  @override
  String get salah2T => 'Takbir d\'ouverture';

  @override
  String get salah2B => 'Levez les mains et dites Allahu Akbar pour commencer.';

  @override
  String get salah3T => 'Station debout et récitation';

  @override
  String get salah3B =>
      'Placez la main droite sur la gauche. Récitez la sourate Al-Fatiha, puis une autre sourate ou quelques ayahs.';

  @override
  String get salah4T => 'Inclinaison (rukoo)';

  @override
  String get salah4B =>
      'Dites Allahu Akbar et inclinez-vous, le dos droit et les mains sur les genoux.';

  @override
  String get salah5T => 'Se redresser du rukoo';

  @override
  String get salah5B =>
      'Redressez-vous en disant la première formule, puis la seconde une fois debout.';

  @override
  String get salah6T => 'Prosternation (sujood)';

  @override
  String get salah6B =>
      'Dites Allahu Akbar et prosternez-vous sur le front et le nez, les deux paumes, les deux genoux et les orteils.';

  @override
  String get salah7T => 'Assise entre les prosternations';

  @override
  String get salah7B =>
      'Dites Allahu Akbar, asseyez-vous brièvement, puis faites un second sujood de la même façon. Cela complète une rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Après chaque deuxième rak\'ah, asseyez-vous et récitez le tashahhud.';

  @override
  String get salah9T => 'Prière sur le Prophète';

  @override
  String get salah9B =>
      'Dans la dernière assise, après le tashahhud, priez sur le Prophète ﷺ.';

  @override
  String get salah10T => 'Salam final';

  @override
  String get salah10B =>
      'Tournez le visage vers la droite puis vers la gauche en disant à chaque fois As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Rak\'ahs obligatoires : Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer accomplie';
  }

  @override
  String get prayerDoneAccept => 'Qu\'Allah accepte votre prière';

  @override
  String prayerDoneToday(int count) {
    return 'Aujourd\'hui : $count/5 prières';
  }

  @override
  String get prayerDoneAllFive => 'Les cinq prières du jour sont accomplies !';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Continuer';

  @override
  String get prayerDoneDouble => 'x2 · Regarder une pub';

  @override
  String get prayerDoneDoubled => 'Doublé !';

  @override
  String get alarmStop => 'ARRÊTER';

  @override
  String get alarmSwipeHint => 'Balayez vers le haut ou le bas pour arrêter';

  @override
  String get alarmOpenApp => 'Ouvrir l\'appli';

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
  String get splashAdsNotice => 'Cette action peut contenir des publicités';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Après $fajr et après $asr';
  }

  @override
  String get azkarDoneToday => 'Fait aujourd\'hui';

  @override
  String get skinsTitle => 'Thèmes';

  @override
  String get skinsSettingsSubtitle => 'Thèmes de l\'appli et perles de tasbih';

  @override
  String get skinsTabApp => 'Thème de l\'appli';

  @override
  String get skinsTabBeads => 'Perles de tasbih';

  @override
  String get skinEmerald => 'Émeraude';

  @override
  String get skinEmeraldDesc => 'Émeraude profond et or doux';

  @override
  String get skinDesert => 'Crépuscule du désert';

  @override
  String get skinDesertDesc => 'Sable chaud, lumière ambrée, dunes';

  @override
  String get skinMedina => 'Nuit de Médine';

  @override
  String get skinMedinaDesc => 'Indigo de minuit, croissant et étoiles';

  @override
  String get skinAndalus => 'Rubis d\'Andalousie';

  @override
  String get skinAndalusDesc =>
      'Bordeaux et or rose sous des arcs en fer à cheval';

  @override
  String get skinIsfahan => 'Faïences d\'Ispahan';

  @override
  String get skinIsfahanDesc =>
      'Faïences turquoise aux étoiles à huit branches';

  @override
  String get skinAmethyst => 'Améthyste';

  @override
  String get skinAmethystDesc => 'Nuit violette aux cercles entrelacés';

  @override
  String get skinOnyxGold => 'Onyx et or';

  @override
  String get skinOnyxGoldDesc => 'Noir de jais, treillis et cadre en or pur';

  @override
  String get skinRamadan => 'Nuit du Ramadan';

  @override
  String get skinRamadanDesc =>
      'Bleu royal, lanternes dorées, dômes et croissant';

  @override
  String get beadWood => 'Bois d\'agar';

  @override
  String get beadJade => 'Jade vert';

  @override
  String get beadOnyx => 'Onyx noir';

  @override
  String get beadLapis => 'Lapis-lazuli';

  @override
  String get beadCarnelian => 'Cornaline rouge';

  @override
  String get beadPearl => 'Perle';

  @override
  String get beadAmethyst => 'Améthyste';

  @override
  String get beadTurquoise => 'Turquoise';

  @override
  String get beadTigersEye => 'Œil de tigre';

  @override
  String get beadGolden => 'Filigrane doré';

  @override
  String get skinInUse => 'Utilisé';

  @override
  String get skinApply => 'Appliquer';

  @override
  String get skinFree => 'Gratuit';

  @override
  String get skinLocked => 'Verrouillé';

  @override
  String skinUnlockHasanat(String count) {
    return 'Atteignez $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Atteignez $count dhikr';
  }

  @override
  String get skinWatchAd => 'Regardez une pub : essayez-le 3 jours';

  @override
  String get skinPremiumOnly => 'Premium uniquement';

  @override
  String get skinGetPremium => 'Débloquez pour toujours avec Premium';

  @override
  String get skinAdNotReady =>
      'La publicité n\'est pas encore prête. Réessayez dans un instant.';

  @override
  String skinUnlockedToast(String name) {
    return '$name débloqué !';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Vos Hasanat : $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Votre dhikr : $count';
  }

  @override
  String get skinChooseBeads => 'Choisir les perles';

  @override
  String skinTrialLeft(String time) {
    return 'Essai · $time restant';
  }

  @override
  String skinTrialToast(String name) {
    return '$name débloqué pour 3 jours';
  }

  @override
  String get skinRamadanFreeHint => 'Gratuit chaque Ramadan';

  @override
  String get skinsTabFrames => 'Cadres';

  @override
  String get frameHint => 'Cadre autour du titre de la sourate. Tous gratuits.';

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
  String get frameNone => 'Aucun cadre';

  @override
  String get frameCartouche => 'Cartouche';

  @override
  String get frameClassic => 'Or classique';

  @override
  String get frameMihrab => 'Arc de mihrab';

  @override
  String get frameOttoman => 'Ottoman';

  @override
  String get frameStar => 'Extrémités en étoile';

  @override
  String get frameVine => 'Rinceau de vigne';

  @override
  String get frameBeads => 'Bordure de perles';

  @override
  String get frameRoyal => 'Couronne royale';

  @override
  String get notificationPermissionNeeded =>
      'Autorisez les notifications dans les Réglages pour recevoir ce rappel.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nouveaux thèmes et perles : essayez-les tous gratuitement pendant 7 jours. Encore $time';
  }

  @override
  String get newBadge => 'NOUVEAU';

  @override
  String get iapSuccessTitle => 'Achat effectué';

  @override
  String iapSuccessBody(String product) {
    return '$product est maintenant à vous. Merci de soutenir l\'application !';
  }

  @override
  String get iapRestoredTitle => 'Achat restauré';

  @override
  String iapRestoredBody(String product) {
    return '$product est de nouveau actif sur cet appareil.';
  }

  @override
  String get iapFailedTitle => 'L\'achat n\'a pas abouti';

  @override
  String get iapFailedBody =>
      'Vous n\'avez pas été débité. Vérifiez votre connexion et votre moyen de paiement, puis réessayez.';

  @override
  String get iapUnlockSkins => 'Tous les thèmes et perles de tasbih débloqués';

  @override
  String get iapChooseTheme => 'Choisir un thème';

  @override
  String get hifzGuide =>
      'Touchez ici pour mémoriser : répétez les versets et masquez le texte pour vous tester';

  @override
  String get gotIt => 'Compris';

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
  String get alarmVibrateOnly => 'Vibreur seul pour cette prière';

  @override
  String get prayerAlertQuestion =>
      'Comment être averti des heures de prière ?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Vous pouvez le modifier pour chaque prière sur l\'accueil.';

  @override
  String get inviteFriends => 'Inviter des amis';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Gagnez $points points chaque jour où vous invitez';
  }

  @override
  String get inviteSheetTitle => 'Invitez vos amis, gagnez des points';

  @override
  String get inviteRewardYou => 'Vous, une fois par jour';

  @override
  String get inviteRewardFriend => 'Votre ami, à l\'installation';

  @override
  String get inviteDoneToday => 'Reçu aujourd\'hui, revenez demain';

  @override
  String get inviteSheetBody =>
      'Partagez Quran Pro pour que vos amis ne manquent aucune prière. Les points débloquent des thèmes et des perles de Tasbih.';

  @override
  String get inviteShareButton => 'Partager le lien d\'invitation';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum ! J\'utilise Quran Pro pour les horaires de prière avec l\'adhan, la Qibla et le Coran. Installe-le avec mon lien et reçois $points points gratuits : $link';
  }

  @override
  String get inviteWelcomeTitle => 'Un cadeau de bienvenue de votre ami';

  @override
  String get pointsTaskInvite => 'Inviter un ami';

  @override
  String get appNewsSetting => 'Actualités de l\'appli';

  @override
  String get appNewsSettingSubtitle => 'Mises à jour et rappels occasionnels';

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
