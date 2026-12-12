// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maltese (`mt`).
class AppLocalizationsMt extends AppLocalizations {
  AppLocalizationsMt([String locale = 'mt']) : super(locale);

  @override
  String get week => 'Ġimgħa';

  @override
  String get month => 'Xahar';

  @override
  String get lifetime => 'Tul il-Ħajja';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Ieqaf ftit mix-xogħol tiegħek u sib ħin għal Alla.';

  @override
  String get prayerAlarmDefaultName => 'Talb';

  @override
  String productUnavailable(Object id) {
    return 'Il-prodott $id mhux disponibbli għax-xiri.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Ix-xiri ta\' $productId irnexxa!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Ix-xiri ta\' $productId ġie rkuprat!';
  }

  @override
  String daysCount(Object count) {
    return '$count Ijiem';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'LI JMISS: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Distanza sa Mekka: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Fakkarni wara $minutes minuti';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Wasal il-ħin għat-talb ta\' $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Ċiklu: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language magħżul';
  }

  @override
  String juzNumber(Object juz) {
    return 'Ġuż $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Paġna $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Ħizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Vers $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count versi';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah Nru: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current minn $total Ayahs';
  }

  @override
  String get selectSurah => 'Agħżel Surah';

  @override
  String get meccan => 'MEKKIN';

  @override
  String get medinan => 'MEDININ';

  @override
  String levelNumber(Object level) {
    return 'LIVELL $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 Ġuż';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 paġni';

  @override
  String get text100dhikr => '100 Dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 paġna';

  @override
  String get text28cclearsky => '28°C - Sema Ċar';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 paġni';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Dwar';

  @override
  String get aboutQuranPro => 'Dwar Quran Pro';

  @override
  String get activity => 'Attività';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Ir-reklam qed jitniżżel. Jekk jogħġbok erġa\' pprova dalwaqt.';

  @override
  String get addCustomDhikr => 'Żid dhikr personalizzat';

  @override
  String get addCustomDhikr2 => 'Żid Dhikr Personalizzat';

  @override
  String get addDhikr => 'Żid Dhikr';

  @override
  String get adjustPosition => 'AĠĠUSTA L-POŻIZZJONI';

  @override
  String get afternoon => 'WARA NOFSINHAR';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Ħaram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ALLINJAT MAL-QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'It-tifħir kollu huwa ta\' Alla';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Il-funzjonijiet premium kollha bi prezz skontat';

  @override
  String get allInOneQuranApp => 'App tal-Koran kollox f\'wieħed';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Alla huwa biżżejjed għalija; ma hemmx divinità ħliefu';

  @override
  String get allahIsTheGreatest => 'Alla huwa l-Akbar';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Ippermetti l-aċċess għall-post jew agħfas erġa\' pprova biex tuża l-iskeda alternattiva.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Ippermetti n-notifiki biex tirċievi l-ħinijiet tat-talb u t-tfakkiriet ta\' kuljum.';

  @override
  String get allowTheAppToRunInTheBackground => 'Ħalli l-app taħdem fl-isfond';

  @override
  String get app => 'App';

  @override
  String get arabic => 'Għarbi';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Medja';

  @override
  String get ayah => 'Vers';

  @override
  String get batteryOptimization => 'Ottimizzazzjoni tal-Batterija';

  @override
  String get beautifulWidgets => 'Widgets Sbieħ';

  @override
  String get bestValue => 'L-AQWA VALUR';

  @override
  String get blackOnyx => 'Oniċe Iswed';

  @override
  String get bookmarks => 'Sinjali';

  @override
  String get brightIvoryInterface => 'Interfaċċa avorju mdawla';

  @override
  String get calculatingDistance => 'Qed tiġi kkalkulata d-distanza...';

  @override
  String get calibrateYourDirection => 'Ikkalibra d-direzzjoni tiegħek';

  @override
  String get cancel => 'Ikkanċella';

  @override
  String get change => 'Ibdel';

  @override
  String get changeTasbihMode => 'Tibdel il-modalità tat-Tasbih?';

  @override
  String get chooseDhikr => 'Agħżel Dhikr';

  @override
  String get chooseDisplayLanguage => 'Agħżel il-lingwa tal-wiri';

  @override
  String get chooseTheme => 'Agħżel it-Tema';

  @override
  String get chooseYourPreferredLanguage =>
      'Agħżel il-lingwa preferuta tiegħek';

  @override
  String get clickOrSwipeToCount => 'Agħfas jew iżżerżaq biex tgħodd';

  @override
  String get close => 'Agħlaq';

  @override
  String get closeCustomGoal => 'Agħlaq l-għan personalizzat';

  @override
  String get completeAtLeast33Dhikr => 'Lesti mill-inqas 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Għaqqad qalbek mal-Koran Imqaddes.';

  @override
  String get continueReading => 'Kompli Aqra';

  @override
  String get countsPerRound => 'Għadd f\'kull ċiklu';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Ibni l-kollezzjoni tiegħek b\'ġojjelli spiritwali maħdumin bl-akbar sengħa.';

  @override
  String get current => 'PREŻENTI';

  @override
  String get current2 => 'Preżenti';

  @override
  String get currentLocationToMecca => 'Mill-Post Attwali sa Mekka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Il-progress attwali jerġa\' jibda mill-ġdid għall-modalità l-ġdida.';

  @override
  String get currentStreak => 'Sensiela Attwali';

  @override
  String get custom => 'Personalizzat';

  @override
  String get customDhikr => 'Dhikr personalizzat';

  @override
  String get customGoal => 'Għan Personalizzat';

  @override
  String get customPrayerSounds => 'Ħsejjes tat-Talb Personalizzati';

  @override
  String get dailyGoal => 'Għan ta\' Kuljum';

  @override
  String get dailyQuests => 'Sfidi ta\' Kuljum';

  @override
  String get dailyQuranReminder => 'Tfakkira tal-Koran ta\' kuljum';

  @override
  String get dailyReminders => 'Tfakkiriet ta\' Kuljum';

  @override
  String get dailyTasbih => 'Tasbih ta\' Kuljum';

  @override
  String get dark => 'Skur';

  @override
  String get dawn => 'SBIĦ IL-JUM';

  @override
  String get debug => 'Debug';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Attività tad-dhikr';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'DIREZZJONI';

  @override
  String get disableBatteryOptimization =>
      'Iddiżattiva l-Ottimizzazzjoni tal-Batterija';

  @override
  String get disableOptimization => 'IDDIŻATTIVA L-OTTIMIZZAZZJONI';

  @override
  String get distance => 'DISTANZA';

  @override
  String get e => 'L';

  @override
  String get eGHasbunallah => 'eż. HasbunAllah';

  @override
  String get east => 'Lvant';

  @override
  String get enableAutoStart => 'Attiva l-Bidu Awtomatiku';

  @override
  String get enableNotifications => 'Attiva n-Notifiki';

  @override
  String get notificationsEnabled => 'In-notifiki huma attivati';

  @override
  String get enableReminders => 'Attiva t-Tfakkiriet';

  @override
  String get english => 'Ingliż';

  @override
  String get enterYourName => 'Daħħal ismek';

  @override
  String get equipped => 'QED JINTUŻA';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Dak kollu li għandek bżonn għal esperjenza aħjar tal-Koran.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Kummenti';

  @override
  String get first => 'L-Ewwel';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Għall-aktar riżultati preċiżi, żomm it-telefon ċatt u \'l bogħod minn oġġetti manjetiċi.';

  @override
  String get free => 'B\'xejn';

  @override
  String get fullBundle => 'Pakkett Sħiħ';

  @override
  String get getAnAdFreeExperienceForever =>
      'Ikseb esperjenza mingħajr reklami għal dejjem';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Ħalli nfakkruk taqra u żomm ir-ritmu.';

  @override
  String get getStarted => 'Ibda';

  @override
  String get gloryAndPraiseBeToAllah => 'Glorja u tifħir lil Alla';

  @override
  String get gloryBeToAllah => 'Glorja lil Alla';

  @override
  String get gloryBeToAllahTheMagnificent => 'Glorja lil Alla, il-Kbir';

  @override
  String get goToHome => 'Mur fil-paġna ewlenija';

  @override
  String get goldenEngraved => 'Deheb Inċiż';

  @override
  String get greenJade => 'Ġada Ħadra';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, il-Vjetnam';

  @override
  String get haptic => 'Vibrazzjoni';

  @override
  String get hasanatHub => 'Ċentru tal-Ħasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Ewlenija';

  @override
  String get howYourDataIsHandled => 'Kif tiġi ttrattata d-data tiegħek';

  @override
  String get iSeekForgivenessFromAllah => 'Nitlob maħfra mingħand Alla';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Nfittex kenn f\'Alla mix-Xitan misħut';

  @override
  String get immediateAlerts => 'Twissijiet immedjati';

  @override
  String get inTheNameOfAllah => 'F\'isem Alla';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Tabilħaqq aħna ta\' Alla u għandu nerġgħu lura';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Isha';

  @override
  String get jumadaAlAwwal => 'Jumada Al-Awwal';

  @override
  String get jumadaAlThani => 'Jumada Al-Thani';

  @override
  String get juz => 'ĠUŻ';

  @override
  String get juz2 => 'Ġuż';

  @override
  String get keepAdhanAlarmsReliable => 'Żomm l-allarmi tal-adhan affidabbli';

  @override
  String get keepItUpYouReDoingGreat => 'Kompli hekk! Sejjer tajjeb ħafna.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Żomm is-sejħiet għat-talb affidabbli anke meta l-app tkun magħluqa.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Lingwa';

  @override
  String get lapisLazuli => 'Lapislazzuli';

  @override
  String get last7Days => 'L-Aħħar 7 Ijiem';

  @override
  String get later => 'AKTAR TARD';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Ejja nibdew il-vjaġġ sabiħ tiegħek mal-Koran.';

  @override
  String get letSPersonalizeYourExperience =>
      'Ejja npersonalizzaw\nl-esperjenza tiegħek';

  @override
  String get light => 'Ċar';

  @override
  String get lightMode => 'Modalità Ċara';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Isma\' jew aqra kwalunkwe vers illum';

  @override
  String get locating => 'Qed jinstab il-post...';

  @override
  String get location => 'Post';

  @override
  String get locationPermissionsAreDenied =>
      'Il-permessi tal-post huma miċħuda';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Il-permessi tal-post huma miċħuda b\'mod permanenti.';

  @override
  String get locationServicesAreDisabled =>
      'Is-servizzi tal-post huma diżattivati.';

  @override
  String get longestStreak => 'L-Itwal Sensiela';

  @override
  String get maghrib => 'Magħrib';

  @override
  String get maybeLater => 'Forsi aktar tard';

  @override
  String get meccaSaudiArabia => 'Mekka, l-Arabja Sawdija';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Mulej tiegħi, aħfer u ħenn';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Mulej tiegħi, jien fil-bżonn ta\' kull ġid li tibgħatli';

  @override
  String get myLordIncreaseMeInKnowledge => 'Mulej tiegħi, żidli l-għerf';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Mulej tiegħi, agħmilha faċli u mhux diffiċli';

  @override
  String get n => 'T';

  @override
  String get nameOptional => 'Isem (Fakultattiv)';

  @override
  String get next => 'Li Jmiss';

  @override
  String get nextDhikr => 'Id-dhikr li jmiss';

  @override
  String get nextPrayer => 'IT-TALBA LI JMISS';

  @override
  String get night => 'LEJL';

  @override
  String get nightEmeraldInterface => 'Interfaċċa smerald tal-lejl';

  @override
  String get noBookmarksYet => 'Għad m\'hemmx sinjali';

  @override
  String get noon => 'NOFSINHAR';

  @override
  String get north => 'Tramuntana';

  @override
  String get northeast => 'Grigal';

  @override
  String get northwest => 'Majjistral';

  @override
  String get notificationsAlarm => 'Notifiki u Allarmi';

  @override
  String get notificationsForPrayerTimes => 'Notifiki għall-ħinijiet tat-talb';

  @override
  String get oAllahSendBlessingsUponMuhammad => 'O Alla, bierek lil Muhammad';

  @override
  String get oEverLivingOSustainer => 'O Dejjem Ħaj, O Sostenitur';

  @override
  String get openAutoStart => 'IFTAĦ IL-BIDU AWTOMATIKU';

  @override
  String get optimizeAdhanPerformance => 'Ottimizza l-Prestazzjoni tal-Adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Mulej tagħna, agħtina l-ġid f\'din id-dinja';

  @override
  String get page => 'PAĠNA';

  @override
  String get pearl => 'Perla';

  @override
  String get personalizeYourAdhanNotifications =>
      'Personalizza n-notifiki tal-adhan tiegħek';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Tifħir lil Alla, Sid id-dinjiet kollha';

  @override
  String get prayerAlarms => 'Allarmi tat-Talb';

  @override
  String get prayerSchedule => 'Skeda tat-Talb';

  @override
  String get prayerTimeNotifications => 'Notifiki tal-ħinijiet tat-talb';

  @override
  String get prayerTimesAreLoading => 'Il-ħinijiet tat-talb qed jitniżżlu';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Ħinijiet tat-Talb, Qibla, qari tal-Koran u Tasbih f\'kumpann wieħed ta\' kuljum.';

  @override
  String get prayerQuranQibla => 'TALB • KORAN • QIBLA';

  @override
  String get premiumThemes => 'Temi Premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Qed inħejju l-vjaġġ spiritwali tiegħek...';

  @override
  String get previousDhikr => 'Id-dhikr ta\' qabel';

  @override
  String get privacyChoices => 'Għażliet tal-privatezza';

  @override
  String get privacyPolicy => 'Politika ta\' Privatezza';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Sib il-Qibla';

  @override
  String get qiblaMap => 'Mappa tal-Qibla';

  @override
  String get quran => 'Koran';

  @override
  String get quranPlayback => 'Smigħ tal-Koran';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro jiġbor il-Ħinijiet tat-Talb, il-Qibla, il-qari tal-Koran u t-Tasbih f\'kumpann wieħed sempliċi ta\' kuljum.';

  @override
  String get quranProPreferences => 'Preferenzi ta\' Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro jaħżen il-preferenzi tal-bidu u tal-progress lokalment fuq dan l-apparat. L-analitika tista\' tintuża biex jitjiebu l-istabbiltà u l-kwalità.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro jaħżen il-progress tat-Tasbih tiegħek lokalment fuq dan l-apparat. L-analitika tista\' tintuża biex jitjiebu l-istabbiltà tal-app u l-kwalità tal-prodott.';

  @override
  String get quranRecitation => 'Reċitazzjoni tal-Koran';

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
  String get rateApp => 'Ivvaluta l-app';

  @override
  String get rateQuranPro => 'Ivvaluta Quran Pro';

  @override
  String get readListen => 'Aqra u Isma\'';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Aqra l-Koran b\'reċitazzjonijiet sbieħ.';

  @override
  String get recent => 'Reċenti';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Rakkomandat għal Xiaomi, Oppo, Vivo u Huawei';

  @override
  String get redCarnelian => 'Kornalina Ħamra';

  @override
  String get remindMeAt => 'Fakkarni Fil-Ħin';

  @override
  String get removeAds => 'Neħħi r-Reklami';

  @override
  String get requestingLocationPermission =>
      'Qed jintalab il-permess għall-post...';

  @override
  String get reset => 'Irrisettja';

  @override
  String get retry => 'Erġa\' Pprova';

  @override
  String get returnToCompass => 'Erġa\' Lura għall-Boxxla';

  @override
  String get s => 'N';

  @override
  String get save => 'Aħżen';

  @override
  String get saveGoal => 'Aħżen l-Għan';

  @override
  String get searchSurahNumberArabic => 'Fittex sura, numru, Għarbi...';

  @override
  String get searchSurah => 'Fittex Sura...';

  @override
  String get selectLanguage => 'Agħżel il-Lingwa';

  @override
  String get selectTheThemeYouLike => 'Agħżel it-tema li togħġbok';

  @override
  String get selectYourBead => 'Agħżel il-Ħabba Tiegħek';

  @override
  String get shop => 'Ħanut';

  @override
  String get shopCustomization => 'Ħanut u Personalizzazzjoni';

  @override
  String get sound => 'Ħoss';

  @override
  String get south => 'Nofsinhar';

  @override
  String get southeast => 'Xlokk';

  @override
  String get southwest => 'Lbiċ';

  @override
  String get specialOccasionsAndMore => 'Okkażjonijiet speċjali u aktar';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Il-valutazzjoni fl-istore tiġi konnessa meta l-lista tal-produzzjoni tkun lesta.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'INŻUL IX-XEMX';

  @override
  String get supportQuranProOnTheStore => 'Appoġġja Quran Pro fl-istore';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Issettjar tat-Tasbih';

  @override
  String get tellUsWhatToImprove => 'Għidilna x\'nistgħu ntejbu';

  @override
  String get termsOfUse => 'Termini tal-Użu';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Grazzi talli tuża Quran Pro. Il-valutazzjoni fl-istore tiġi konnessa meta l-lista fl-istore tal-produzzjoni tkun lesta.';

  @override
  String get thereIsNoDeityExceptAllah => 'M\'hemmx divinità ħlief Alla';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'M\'hemmx setgħa u lanqas qawwa ħlief permezz ta\' Alla';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Dan jgħinna nippersonalizzaw it-tfakkiriet u nsegwu l-progress tiegħek.';

  @override
  String get tigerSEye => 'Għajn tat-Tigra';

  @override
  String get today => 'Illum';

  @override
  String get total => 'Total';

  @override
  String get totalHasanat => 'ĦASANAT TOTALI';

  @override
  String get trackProgress => 'Segwi l-Progress';

  @override
  String get trackYourReadingAndAchievements =>
      'Segwi l-qari u l-kisbiet tiegħek.';

  @override
  String get tryAgain => 'Erġa\' Pprova';

  @override
  String get undo => 'Annulla';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Iftaħ it-temi u l-personalizzazzjonijiet kollha tal-app';

  @override
  String get usageGuidelines => 'Linji gwida għall-użu';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Uża Quran Pro b\'rispett għall-qima personali, it-tagħlim u r-rutini Islamiċi ta\' kuljum.';

  @override
  String get viewAll => 'Ara Kollox';

  @override
  String get w => 'P';

  @override
  String get welcome => 'Merħba';

  @override
  String get west => 'Punent';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Kollox Lest!';

  @override
  String get yourProgress => 'Il-Progress Tiegħek';

  @override
  String get continueLabel => 'Kompli';

  @override
  String get amethyst => 'Ametista';

  @override
  String get indonesian => 'Indoneżjan';

  @override
  String get turkish => 'Tork';

  @override
  String get vietnamese => 'Vjetnamiż';

  @override
  String get turquoise => 'Turkważ';

  @override
  String get wood => 'Injam';

  @override
  String get left => 'fadal';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Ibqa ispirat fuq l-iskrin ewlieni tiegħek.';

  @override
  String get settings => 'Settings';

  @override
  String get rounds => 'Rawnds';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Tfakkiriet tat-talb u allarm fuq l-iskrin sħiħ';

  @override
  String get holyMessage => 'Tfakkira ta\' kuljum';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'L-issettjar kollu tal-app f\'post wieħed';

  @override
  String get aboutQuranProDescription =>
      'Ħinijiet tat-talb, Qibla, qari tal-Quran u Tasbih f\'sieħeb wieħed ta\' kuljum.';

  @override
  String get feedbackDescription =>
      'Ibgħat feedback lil support@quranpro.app. Is-suġġerimenti tiegħek jgħinu biex jitjiebu t-Talb, il-Quran, il-Qibla u t-Tasbih.';

  @override
  String get stopAudio => 'Waqqaf l-awdjo';

  @override
  String get previousAyah => 'Ayah preċedenti';

  @override
  String get nextAyah => 'Ayah li jmiss';

  @override
  String get reminderRing => 'Ħoss mixgħul';

  @override
  String get reminderVibrate => 'Vibrazzjoni biss';

  @override
  String get reminderSilent => 'Mitfi';

  @override
  String get darkMode => 'Modalità skura';

  @override
  String get unlimited => 'Bla limitu';

  @override
  String get skip => 'Aqbeż';

  @override
  String get productUnavailableFriendly =>
      'Dan l-oġġett mhuwiex disponibbli bħalissa. Jekk jogħġbok erġa\' pprova aktar tard.';

  @override
  String get restorePurchases => 'Irrestawra x-xiri';

  @override
  String get calibratingCompass =>
      'Qed jikkalibra… mexxi t-telefon tiegħek f\'forma ta\' 8';

  @override
  String get estimatedLocation => 'Pożizzjoni approssimata';

  @override
  String get exploreMore => 'Esplora';

  @override
  String get dailyToolkit => 'Għodod Iżlamiċi ta\' kuljum';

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
  String get namesOfAllah => 'L-99 Isem t\'Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Fittex ismijiet jew tifsiriet';

  @override
  String get noNamesFound => 'Ma nstabu ebda ismijiet';

  @override
  String get islamicCalendar => 'Kalendarju Iżlamiku';

  @override
  String get hijriCalendarSubtitle => 'Dati Hijri u avvenimenti Iżlamiċi';

  @override
  String get upcomingIslamicEvents => 'Avvenimenti li ġejjin';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fi $count ijiem',
      one: 'Għada',
      zero: 'Illum',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Is-Sena l-Ġdida Iżlamika';

  @override
  String get eventAshura => 'Jum l-Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra u Mi\'raj';

  @override
  String get eventMidShaban => 'Nofs Sha\'ban';

  @override
  String get eventRamadanStart => 'Bidu tar-Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Jum Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Id-dati Hijri huma kkalkulati (Umm al-Qura) u jistgħu jvarjaw b\'ġurnata mill-osservazzjoni lokali tal-qamar tiegħek.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'L-aqwa fostkom huma dawk li għandhom l-aħjar manjieri u karattru. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah ma jħarisx lejn id-dehra u l-ġid tagħkom, imma jħares lejn qlubkom u għemilkom. (Muslim)';

  @override
  String get holyMessageText3 =>
      'L-aktar għemejjel maħbuba għand Allah huma dawk l-aktar kostanti, anki jekk żgħar. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Il-qalb tajba hija sinjal ta\' fidi, u min m\'għandux qalb tajba m\'għandux fidi. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Kellem kelma tajba jew żomm sieket. (Bukhari)';

  @override
  String get aboutTagline =>
      'Is-sieħeb ta\' kuljum tiegħek għat-talb, il-Quran u t-tifkira ta\' Allah.';

  @override
  String get aboutFeaturesTitle => 'X\'hemm ġewwa';

  @override
  String get aboutFeaturePrayerTitle => 'Ħinijiet tat-talb u Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Ħinijiet eżatti għall-pożizzjoni tiegħek, b\'allarmi Adhan fuq l-iskrin sħiħ.';

  @override
  String get aboutFeatureQiblaTitle => 'Direzzjoni tal-Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Kumpass li jindika lejn il-Kaaba kull fejn tkun.';

  @override
  String get aboutFeatureQuranTitle => 'Aqra l-Quran';

  @override
  String get aboutFeatureQuranBody =>
      'It-114-il surah kollha, b\'bookmarks biex tkompli minn fejn waqaft.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih diġitali';

  @override
  String get aboutFeatureTasbihBody => 'Għodd id-dhikr tiegħek b\'tap wieħed.';

  @override
  String get aboutFeatureNamesTitle => '99 Isem u kalendarju Iżlamiku';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, dati Hijri u festi Iżlamiċi.';

  @override
  String get aboutFeatureReminderTitle => 'Tfakkiriet ta\' kuljum u serje';

  @override
  String get aboutFeatureReminderBody =>
      'Ħadit kuljum u serje li jgħinuk tibqa\' kostanti.';

  @override
  String get prayerTracker => 'Traċċar tat-Talb';

  @override
  String get prayerTrackerSubtitle => 'Immarka t-talb ladarba jsir';

  @override
  String prayedToday(int count) {
    return '$count/5 talb illum';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Immarka $prayer bħala mitlub';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer għadha ma bdietx';
  }

  @override
  String get tapTimelineToMark => 'Agħfas ħin ta\' talb biex timmarkah';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer immarkata bħala mitluba (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serje ta\' $count ijiem',
      one: 'Serje ta\' ġurnata',
      zero: 'Għad m\'hemm l-ebda serje',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Tlestija';

  @override
  String get totalPrayersLogged => 'Talb irreġistrat';

  @override
  String get todayPrayers => 'Illum';

  @override
  String get fullDayStreakHint =>
      'Is-serje tgħodd il-jiem bil-ħames talb kollu mmarkat.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Iffoka għalkollox fuq l-qima tiegħek, mingħajr reklami fil-mod.';

  @override
  String get paywallChoosePlan => 'Agħżel il-pjan tiegħek';

  @override
  String paywallContinue(String price) {
    return 'Kompli · $price';
  }

  @override
  String get paywallOneTimeNote => 'Ħlas darba biss. Mhux abbonament.';

  @override
  String get paywallBenefitNoAds => 'Ebda reklami fuq xi skrin';

  @override
  String get paywallBenefitFocus =>
      'Aqra l-Quran u itlob mingħajr interruzzjonijiet';

  @override
  String get paywallBenefitLifetime => 'Ħallas darba, żommha għal dejjem';

  @override
  String get paywallBenefitSupport =>
      'Appoġġja l-aġġornamenti futuri ta\' Quran Pro';

  @override
  String get paywallLifetime => 'Għal ħajja kollha';

  @override
  String get periodModeTitle => 'Modalità tal-mestrwazzjoni';

  @override
  String get periodModeOff =>
      'Waqqaf it-traċċar fil-jiem li ma titlobx. Is-serje tiegħek tinżamm.';

  @override
  String periodModeOn(String date) {
    return 'Mixgħul minn $date. Dawn il-jiem ma jwaqqfux is-serje tiegħek.';
  }

  @override
  String get periodExcusedDay => 'Skużat';

  @override
  String get periodLongPressHint =>
      'Agħfas fit-tul fuq data biex timmarkaha bħala jum skużat.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Illum il-Ġimgħa: ħejji għal Jumu\'ah u aqra Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Tfakkira tal-Ġimgħa';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah u Surah Al-Kahf, il-Ġimgħa 10:00';

  @override
  String get azkarMorning => 'Azkar ta\' filgħodu';

  @override
  String get azkarEvening => 'Azkar ta\' filgħaxija';

  @override
  String get azkarMorningReminderBody =>
      'Ibda jiemek bit-tifkira ta\' filgħodu.';

  @override
  String get azkarEveningReminderBody =>
      'Wasal il-ħin tat-tifkira ta\' filgħaxija.';

  @override
  String get azkarReminderSetting => 'Tfakkiriet tal-Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Filgħodu 7:00 u filgħaxija 17:00';

  @override
  String get islamicRemindersChannel => 'Tfakkiriet Iżlamiċi';

  @override
  String get addHomeWidget => 'Żid widget fuq l-iskrin ewlieni';

  @override
  String get addHomeWidgetSubtitle =>
      'It-talb li jmiss u l-countdown b\'daqqa t\'għajn';

  @override
  String get addHomeWidgetUnsupported =>
      'Il-launcher tiegħek ma jistax iżid widgets mill-app. Agħfas fit-tul fuq l-iskrin ewlieni, iftaħ Widgets u agħżel Quran Pro.';

  @override
  String get countdownNotification => 'Countdown fin-notifiki';

  @override
  String get countdownNotificationSubtitle =>
      'Żomm it-talb li jmiss u l-ħin li fadal fil-bar tan-notifiki';

  @override
  String get azkarTitle => 'Duas u Azkar';

  @override
  String get azkarSubtitle => 'Tifkira ta\' kuljum minn Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Irrepeti $count×';
  }

  @override
  String get azkarTapToCount => 'Agħfas il-kard biex tgħodd';

  @override
  String get azkarDone => 'Lest';

  @override
  String get azkarAllDone => 'Kollox lest. Allah jilqagħha minnek.';

  @override
  String get azkarReset => 'Ibda mill-ġdid';

  @override
  String azkarSource(String source) {
    return 'Sors: $source';
  }

  @override
  String get azkarCatMorning => 'Filgħodu';

  @override
  String get azkarCatEvening => 'Filgħaxija';

  @override
  String get azkarCatAfterPrayer => 'Wara t-talb';

  @override
  String get azkarCatSleep => 'Qabel torqod';

  @override
  String get azkarCatWaking => 'Meta tqum';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Moskea';

  @override
  String get azkarCatHome => 'Ħruġ u dħul mid-dar';

  @override
  String get azkarCatFood => 'L-ikel';

  @override
  String get azkarCatTravel => 'Vjaġġ';

  @override
  String get azkarCatDistress => 'Ansjetà u inkwiet';

  @override
  String get azkarCatForgiveness => 'Talba għall-maħfra';

  @override
  String get azkarCatPraise => 'Tifħir ta\' Allah';

  @override
  String get widgetPromptTitle => 'Ħinijiet tat-talb fuq l-iskrin ewlieni';

  @override
  String get widgetPromptBody =>
      'Ara t-talb li jmiss u countdown dirett mingħajr ma tiftaħ l-app.';

  @override
  String get widgetPromptAdd => 'Żid il-widget';

  @override
  String get widgetPromptLater => 'Jista\' jkun aktar tard';

  @override
  String get khatmTitle => 'Ippjanar tal-Khatm';

  @override
  String get khatmSubtitle => 'Itlesti l-Quran kollu skont l-iskeda';

  @override
  String get khatmChoosePlan => 'Itlesti l-Quran fi';

  @override
  String khatmDays(int days) {
    return '$days ijiem';
  }

  @override
  String get khatmStart => 'Ibda l-pjan';

  @override
  String get khatmToday => 'Il-qari ta\' llum';

  @override
  String khatmPages(int from, int to) {
    return 'Paġni $from – $to';
  }

  @override
  String get khatmMarkDone => 'Qrajt il-parti ta\' llum';

  @override
  String get khatmTodayDone => 'Il-parti ta\' llum hija lesta';

  @override
  String khatmProgress(int page) {
    return '$page / 604 paġni';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days ijiem fadal';
  }

  @override
  String get khatmCurrentPage => 'Paġni mqrijin';

  @override
  String get khatmFinished => 'Lestejt il-Quran! Allah jilqagħha.';

  @override
  String get khatmStartAgain => 'Ibda Khatm ġdid';

  @override
  String khatmCompleted(int count) {
    return 'Khatm lesti: $count';
  }

  @override
  String get khatmChangePlan => 'Biddel il-pjan';

  @override
  String get qadaTitle => 'Talb Qada';

  @override
  String get qadaSubtitle => 'Segwi t-talb maqbuż biex jiġi kkumpensat';

  @override
  String qadaOwedTotal(int count) {
    return '$count talb li jrid jiġi kkumpensat';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count ikkumpensati';
  }

  @override
  String get qadaMakeUp => 'Wieħed ikkumpensat';

  @override
  String get qadaEstimate => 'Żid jiem maqbużin';

  @override
  String get qadaEstimateHint => 'Iżid wieħed minn kull talb għal kull jum';

  @override
  String get qadaDaysField => 'Jiem';

  @override
  String get qadaAdd => 'Żid';

  @override
  String khatmPerDay(int pages) {
    return 'Madwar $pages paġni kuljum';
  }

  @override
  String get zakatTitle => 'Kalkulatur tal-Zakat';

  @override
  String get zakatSubtitle => '2.5% tat-tfaddil \'il fuq mill-nisab';

  @override
  String get zakatAssets => 'Dak li għandek';

  @override
  String get zakatCash => 'Flus kontanti u bilanċi tal-bank';

  @override
  String get zakatGoldGrams => 'Deheb (grammi)';

  @override
  String get zakatSilverGrams => 'Fidda (grammi)';

  @override
  String get zakatInvestments => 'Investimenti u oġġetti kummerċjali';

  @override
  String get zakatReceivables => 'Flus li jinsabu dovuti lilek';

  @override
  String get zakatDebts => 'Dejn li jmiss issa';

  @override
  String get zakatPrices => 'Prezzijiet ta\' llum (kull gramma)';

  @override
  String get zakatGoldPrice => 'Prezz tad-deheb';

  @override
  String get zakatSilverPrice => 'Prezz tal-fidda';

  @override
  String get zakatNisabBasis => 'Nisab ibbażat fuq';

  @override
  String get zakatGoldNisab => 'Deheb (85 g)';

  @override
  String get zakatSilverNisab => 'Fidda (595 g)';

  @override
  String get zakatNetWealth => 'Ġid soġġett għaz-Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat dovut';

  @override
  String get zakatBelowNisab => 'Taħt in-nisab: ebda zakat mhu dovut.';

  @override
  String get zakatNeedPrice =>
      'Daħħal il-prezz tad-deheb jew tal-fidda biex jiġi kkalkulat in-nisab.';

  @override
  String get zakatDisclaimer =>
      'Iz-Zakat huwa dovut fuq il-ġid miżmum għal sena lunari sħiħa. Għal każijiet speċjali, staqsi lil studjuż.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar u s-sawm tiegħek';

  @override
  String ramadanDaysUntil(int days) {
    return '$days ijiem sar-Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Jum $day tar-Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Is-Suhoor jintemm';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Sal-Iftar';

  @override
  String get ramadanUntilSuhoor => 'Sa tmiem is-Suhoor';

  @override
  String get ramadanFastLog => 'Is-sawm tiegħi';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total jiem sawm';
  }

  @override
  String get ramadanFastHint => 'Agħfas jum biex timmarkah bħala sawm.';

  @override
  String get ramadanSuhoorReminder => 'Tfakkira tas-Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minuta qabel il-Fajr, matul ir-Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Wasal il-ħin tas-Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Il-Fajr fil-$time. Kul u ixrob qabel.';
  }

  @override
  String get ramadanNeedLocation =>
      'Il-ħinijiet tat-talb huma meħtieġa għas-Suhoor u l-Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua fl-Iftar';

  @override
  String get azkarCatIftar => 'Il-ftuħ tas-sawm';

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
  String get verseOfTheDay => 'Ayah tal-ġurnata';

  @override
  String get shortcutsNow => 'Għalissa';

  @override
  String get shortcutKhatmToday => 'Il-qari tal-Quran ta\' llum';

  @override
  String get shortcutStartKhatm => 'Ippjana Khatm';

  @override
  String get hifzTitle => 'Memorizzazzjoni';

  @override
  String get hifzSubtitle => 'Irrepeti l-ayahs sakemm jibqgħu miegħek';

  @override
  String hifzRange(int from, int to) {
    return 'Ayahs $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Irrepeti kull ayah';

  @override
  String get hifzRounds => 'Irrepeti l-medda kollha';

  @override
  String get hifzEndless => 'Sakemm nieqaf';

  @override
  String get hifzHideText => 'Aħbi t-test Għarbi';

  @override
  String get hifzHideTextHint => 'Agħfas ayah biex tiċċekkja lilek innifsek';

  @override
  String get hifzStart => 'Ibda memorizza';

  @override
  String get hifzStop => 'Waqqaf';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · rawnd $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Gwida tal-Wudu u s-Salah';

  @override
  String get guideSubtitle => 'Pass pass';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Isegwi l-prattika Sunnija komuni. Xi dettalji jvarjaw bejn l-iskejjel; segwi dak li tgħallimt.';

  @override
  String guideStep(int n) {
    return 'Pass $n';
  }

  @override
  String get wudu1T => 'Intenzjoni u Bismillah';

  @override
  String get wudu1B =>
      'Agħmel l-intenzjoni f\'qalbek li twettaq il-wudu, imbagħad għid Bismillah.';

  @override
  String get wudu2T => 'Aħsel l-idejn';

  @override
  String get wudu2B =>
      'Aħsel iż-żewġ idejn sal-polz tliet darbiet, anki bejn is-swaba\'.';

  @override
  String get wudu3T => 'Laħlaħ il-ħalq';

  @override
  String get wudu3B => 'Ħu l-ilma fil-ħalq, dawwru u ibżaq, tliet darbiet.';

  @override
  String get wudu4T => 'Laħlaħ l-imnieħer';

  @override
  String get wudu4B =>
      'Ġibed l-ilma fl-imnieħer bl-id il-leminija u onfoħ bix-xellugija, tliet darbiet.';

  @override
  String get wudu5T => 'Aħsel il-wiċċ';

  @override
  String get wudu5B =>
      'Aħsel il-wiċċ kollu, mill-linja tax-xagħar sal-geddum u minn widna għall-oħra, tliet darbiet.';

  @override
  String get wudu6T => 'Aħsel id-dirgħajn';

  @override
  String get wudu6B =>
      'Aħsel id-driegħ il-leminija minn ras is-swaba\' sal-minkeb inkluż tliet darbiet, imbagħad ix-xellugija.';

  @override
  String get wudu7T => 'Imsaħ ir-ras';

  @override
  String get wudu7B =>
      'B\'idejn imxarrba, imsaħ ir-ras minn quddiem għal wara u lura, darba.';

  @override
  String get wudu8T => 'Imsaħ il-widnejn';

  @override
  String get wudu8B =>
      'Imsaħ ġewwa l-widnejn bl-indiċi u fuq wara bil-pollici, darba.';

  @override
  String get wudu9T => 'Aħsel is-saqajn';

  @override
  String get wudu9B =>
      'Aħsel is-sieq il-leminija sal-għaksa inkluża tliet darbiet, anki bejn is-swaba\' tas-sieq, imbagħad ix-xellugija.';

  @override
  String get wudu10T => 'Dua wara l-wudu';

  @override
  String get wudu10B => 'Xehed u itlob lil Allah biex jippurifikak.';

  @override
  String get salah1T => 'Wiċċek lejn il-Qibla';

  @override
  String get salah1B =>
      'Qum bil-wiċċ lejn il-Qibla bil-wudu u agħmel l-intenzjoni għat-talb f\'qalbek.';

  @override
  String get salah2T => 'Takbir tal-ftuħ';

  @override
  String get salah2B => 'Għolli jdejk u għid Allahu Akbar biex tibda.';

  @override
  String get salah3T => 'Wieqfa u reċitazzjoni';

  @override
  String get salah3B =>
      'Poġġi l-id il-leminija fuq ix-xellugija. Irreċita Surah Al-Fatiha, imbagħad surah oħra jew xi ayahs.';

  @override
  String get salah4T => 'Inkina (rukoo)';

  @override
  String get salah4B =>
      'Għid Allahu Akbar u inklina bid-dahar dritt u l-idejn fuq l-irkopptejn.';

  @override
  String get salah5T => 'Titla\' mir-rukoo';

  @override
  String get salah5B =>
      'Qum wieqaf waqt li tgħid l-ewwel frażi, imbagħad it-tieni darba li tkun wieqaf.';

  @override
  String get salah6T => 'Prostrazzjoni (sujood)';

  @override
  String get salah6B =>
      'Għid Allahu Akbar u ipprostra fuq il-ġbin u l-imnieħer, iż-żewġ pali, iż-żewġ irkopptejn u s-swaba\' tas-saqajn.';

  @override
  String get salah7T => 'Bilqiegħda bejn il-prostrazzjonijiet';

  @override
  String get salah7B =>
      'Għid Allahu Akbar, oqgħod bilqiegħda fil-qosor, imbagħad agħmel sujood tieni bl-istess mod. Dan jikkompleta rak\'ah waħda.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Wara kull rak\'ah tieni, oqgħod bilqiegħda u irreċita t-tashahhud.';

  @override
  String get salah9T => 'Barkiet fuq il-Profeta';

  @override
  String get salah9B =>
      'Fil-qagħda finali, wara t-tashahhud, ibgħat barkiet fuq il-Profeta ﷺ.';

  @override
  String get salah10T => 'Salam tal-għeluq';

  @override
  String get salah10B =>
      'Dawwar wiċċek lejn il-lemin u mbagħad lejn ix-xellug, tgħid As-salamu alaykum wa rahmatullah kull darba.';

  @override
  String get salahRakahs =>
      'Rak\'ahs obbligatorji: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer magħmula';
  }

  @override
  String get prayerDoneAccept => 'Jalla Allah jaċċetta t-talb tiegħek';

  @override
  String prayerDoneToday(int count) {
    return 'Illum: $count/5 talb';
  }

  @override
  String get prayerDoneAllFive => 'Il-ħames talb kollha magħmula llum!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Kompli';

  @override
  String get prayerDoneDouble => 'x2 · Ara riklam';

  @override
  String get prayerDoneDoubled => 'Imdoppjat!';

  @override
  String get alarmStop => 'WAQQAF';

  @override
  String get alarmSwipeHint => 'Ċaqlaq \'il fuq jew \'l isfel biex twaqqaf';

  @override
  String get alarmOpenApp => 'Iftaħ l-app';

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
  String get splashAdsNotice => 'Din l-azzjoni tista\' tkun fiha riklami';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Wara $fajr u wara $asr';
  }

  @override
  String get azkarDoneToday => 'Tlesta llum';

  @override
  String get skinsTitle => 'Skins';

  @override
  String get skinsSettingsSubtitle => 'Skins tal-app u ħabbiet tat-tasbih';

  @override
  String get skinsTabApp => 'Skin tal-app';

  @override
  String get skinsTabBeads => 'Ħabbiet tat-tasbih';

  @override
  String get skinEmerald => 'Smerald';

  @override
  String get skinEmeraldDesc => 'Smerald fil-fond b\'deheb artab';

  @override
  String get skinDesert => 'Deżert fil-Għabex';

  @override
  String get skinDesertDesc => 'Ramel sħun, dawl ambra, dune';

  @override
  String get skinMedina => 'Lejl ta\' Medina';

  @override
  String get skinMedinaDesc => 'Indigo ta\' nofs il-lejl, nofsilqamar u stilel';

  @override
  String get skinAndalus => 'Rubin tal-Andalus';

  @override
  String get skinAndalusDesc =>
      'Bordeaux u deheb roża taħt arkati bħal qorq taż-żiemel';

  @override
  String get skinIsfahan => 'Madum ta\' Isfahan';

  @override
  String get skinIsfahanDesc => 'Madum turkważ b\'stilel tat-tmien ponot';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'Lejl vjola b\'ċrieki mwaħħlin';

  @override
  String get skinOnyxGold => 'Onyx u Deheb';

  @override
  String get skinOnyxGoldDesc => 'Iswed qares, xibka u qafas tad-deheb pur';

  @override
  String get skinRamadan => 'Lejl ta\' Ramadan';

  @override
  String get skinRamadanDesc =>
      'Blu rjali, lanterni tad-deheb, koppli u nofsilqamar';

  @override
  String get beadWood => 'Għuda';

  @override
  String get beadJade => 'Jade Aħdar';

  @override
  String get beadOnyx => 'Onyx Iswed';

  @override
  String get beadLapis => 'Lapis Lazuli';

  @override
  String get beadCarnelian => 'Karnelja Ħamra';

  @override
  String get beadPearl => 'Perla';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Turkważ';

  @override
  String get beadTigersEye => 'Għajn tan-Nemer';

  @override
  String get beadGolden => 'Filigrana tad-Deheb';

  @override
  String get skinInUse => 'Qed jintuża';

  @override
  String get skinApply => 'Applika';

  @override
  String get skinFree => 'B\'xejn';

  @override
  String get skinLocked => 'Msakkar';

  @override
  String skinUnlockHasanat(String count) {
    return 'Waqqa\' $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Waqqa\' $count dhikr';
  }

  @override
  String get skinWatchAd => 'Ara reklam: ipprovah għal 3 ijiem';

  @override
  String get skinPremiumOnly => 'Premium biss';

  @override
  String get skinGetPremium => 'Iftaħ għal dejjem bil-Premium';

  @override
  String get skinAdNotReady =>
      'Ir-reklam għadu mhux lest. Jekk jogħġbok erġa\' pprova mbagħad.';

  @override
  String skinUnlockedToast(String name) {
    return '$name infetaħ!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Il-Hasanat tiegħek: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Id-dhikr tiegħek: $count';
  }

  @override
  String get skinChooseBeads => 'Agħżel il-ħabbiet';

  @override
  String skinTrialLeft(String time) {
    return 'Prova · fadal $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name infetaħ għal 3 ijiem';
  }

  @override
  String get skinRamadanFreeHint => 'B\'xejn kull Ramadan';

  @override
  String get skinsTabFrames => 'Qafas';

  @override
  String get frameHint => 'Qafas madwar it-titlu tas-sura. Kollha b\'xejn.';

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
  String get frameNone => 'Bla qafas';

  @override
  String get frameCartouche => 'Kartuċċ';

  @override
  String get frameClassic => 'Deheb klassiku';

  @override
  String get frameMihrab => 'Arkata tal-mihrab';

  @override
  String get frameOttoman => 'Ottoman';

  @override
  String get frameStar => 'Truf tal-istilel';

  @override
  String get frameVine => 'Rolla tad-dwieli';

  @override
  String get frameBeads => 'Bordura tal-perli';

  @override
  String get frameRoyal => 'Kuruna rjali';

  @override
  String get notificationPermissionNeeded =>
      'Ħalli n-notifiki fis-Settings biex tirċievi dan it-tfakkira.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Temi u żibeġ ġodda: ipprova kollox b\'xejn għal 7 ijiem. Fadal $time';
  }

  @override
  String get newBadge => 'ĠDID';

  @override
  String get iapSuccessTitle => 'Xiri komplut';

  @override
  String iapSuccessBody(String product) {
    return '$product issa tiegħek. Grazzi talli tappoġġja l-app!';
  }

  @override
  String get iapRestoredTitle => 'Xiri restawrat';

  @override
  String iapRestoredBody(String product) {
    return '$product huwa attiv mill-ġdid fuq dan l-apparat.';
  }

  @override
  String get iapFailedTitle => 'Ix-xiri ma rnexxiex';

  @override
  String get iapFailedBody =>
      'Ma tħallasx xejn. Iċċekkja l-konnessjoni u l-metodu tal-ħlas tiegħek, imbagħad erġa\' pprova.';

  @override
  String get iapUnlockSkins => 'It-temi kollha u l-ħaġriet tat-tasbih miftuħa';

  @override
  String get iapChooseTheme => 'Agħżel tema';

  @override
  String get hifzGuide =>
      'Agħfas hawn biex titgħallem bl-amment: irrepeti l-versi u aħbi t-test biex tittestja lilek innifsek';

  @override
  String get gotIt => 'Fhimt';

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
  String get alarmVibrateOnly => 'Vibrazzjoni biss għal din it-talba';

  @override
  String get prayerAlertQuestion =>
      'Kif għandhom javżawk il-ħinijiet tat-talb?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Tista\' tibdel dan għal kull talba fil-paġna ewlenija.';

  @override
  String get inviteFriends => 'Stieden il-ħbieb';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Ikseb $points punt kull jum li tistieden';
  }

  @override
  String get inviteSheetTitle => 'Stieden il-ħbieb, aqla\' l-punti';

  @override
  String get inviteRewardYou => 'Int, darba kuljum';

  @override
  String get inviteRewardFriend => 'Ħabibek, meta jinstallaha';

  @override
  String get inviteDoneToday => 'Irċevut illum, erġa\' ġej għada';

  @override
  String get inviteSheetBody =>
      'Aqsam Quran Pro biex ħbiebek qatt ma jitilfu talba. Il-punti jiftħu temi u żibeġ tat-Tasbih.';

  @override
  String get inviteShareButton => 'Aqsam il-link tal-istedina';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Nuża Quran Pro għall-ħinijiet tat-talb bl-adhan, il-Qibla u l-Koran. Installaha bil-link tiegħi u ikseb $points punt b\'xejn: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Rigal ta\' merħba minn ħabibek';

  @override
  String get pointsTaskInvite => 'Stieden ħabib';

  @override
  String get appNewsSetting => 'Aħbarijiet tal-app';

  @override
  String get appNewsSettingSubtitle =>
      'Aġġornamenti tal-app u tfakkiriet kultant';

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
