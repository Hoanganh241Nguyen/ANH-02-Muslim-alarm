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
  String get left => 'left';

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
}
