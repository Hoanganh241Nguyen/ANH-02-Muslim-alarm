// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Icelandic (`is`).
class AppLocalizationsIs extends AppLocalizations {
  AppLocalizationsIs([String locale = 'is']) : super(locale);

  @override
  String get week => 'Vika';

  @override
  String get month => 'Mánuður';

  @override
  String get lifetime => 'Frá upphafi';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Taktu þér hlé frá vinnunni og gefðu þér tíma fyrir Allah.';

  @override
  String get prayerAlarmDefaultName => 'Bæn';

  @override
  String productUnavailable(Object id) {
    return 'Varan $id er ekki fáanleg til kaups.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Kaup á $productId tókust!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Kaup á $productId endurheimt!';
  }

  @override
  String daysCount(Object count) {
    return '$count dagar';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'NÆST: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Fjarlægð til Mekka: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Minna mig á eftir $minutes mínútur';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Nú er tími fyrir $prayerName-bænina';
  }

  @override
  String roundValue(Object round) {
    return 'Umferð: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language valið';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Blaðsíða $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: vers $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count vers';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah nr.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current af $total Ayah';
  }

  @override
  String get selectSurah => 'Veldu Surah';

  @override
  String get meccan => 'FRÁ MEKKA';

  @override
  String get medinan => 'FRÁ MEDÍNA';

  @override
  String levelNumber(Object level) {
    return 'STIG $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Súra Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 blaðsíður';

  @override
  String get text100dhikr => '100 dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 blaðsíður';

  @override
  String get text28cclearsky => '28°C - Heiðskírt';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 blaðsíður';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Um';

  @override
  String get aboutQuranPro => 'Um Quran Pro';

  @override
  String get activity => 'Virkni';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Auglýsing er að hlaðast. Reyndu aftur eftir smástund.';

  @override
  String get addCustomDhikr => 'Bæta við eigin dhikr';

  @override
  String get addCustomDhikr2 => 'Bæta við eigin dhikr';

  @override
  String get addDhikr => 'Bæta við dhikr';

  @override
  String get adjustPosition => 'STILLA STÖÐU';

  @override
  String get afternoon => 'EFTIRMIÐDAGUR';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'STILLT AÐ QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Allt lof tilheyrir Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Allir premium-eiginleikar á afsláttarverði';

  @override
  String get allInOneQuranApp => 'Alhliða Kóranforrit';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah nægir mér; enginn guð er nema Hann';

  @override
  String get allahIsTheGreatest => 'Allah er mestur';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Veittu staðsetningarheimild eða ýttu á Reyna aftur til að nota varaáætlunina.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Leyfðu tilkynningar til að fá bænatíma og daglegar áminningar.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Leyfa forritinu að keyra í bakgrunni';

  @override
  String get app => 'Forrit';

  @override
  String get arabic => 'Arabíska';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Meðalt.';

  @override
  String get ayah => 'Vers';

  @override
  String get batteryOptimization => 'Rafhlöðubestun';

  @override
  String get beautifulWidgets => 'Fallegar græjur';

  @override
  String get bestValue => 'BESTU KAUPIN';

  @override
  String get blackOnyx => 'Svartur ónix';

  @override
  String get bookmarks => 'Bókamerki';

  @override
  String get brightIvoryInterface => 'Bjart fílabeinsviðmót';

  @override
  String get calculatingDistance => 'Reikna fjarlægð...';

  @override
  String get calibrateYourDirection => 'Kvarðaðu stefnuna';

  @override
  String get cancel => 'Hætta við';

  @override
  String get change => 'Breyta';

  @override
  String get changeTasbihMode => 'Breyta tasbih-stillingu?';

  @override
  String get chooseDhikr => 'Veldu dhikr';

  @override
  String get chooseDisplayLanguage => 'Veldu tungumál viðmótsins';

  @override
  String get chooseTheme => 'Veldu þema';

  @override
  String get chooseYourPreferredLanguage => 'Veldu það tungumál sem þú kýst';

  @override
  String get clickOrSwipeToCount => 'Smelltu eða strjúktu til að telja';

  @override
  String get close => 'Loka';

  @override
  String get closeCustomGoal => 'Loka eigin markmiði';

  @override
  String get completeAtLeast33Dhikr => 'Ljúktu við að minnsta kosti 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Tengdu hjarta þitt við hinn heilaga Kóran.';

  @override
  String get continueReading => 'Halda áfram lestri';

  @override
  String get countsPerRound => 'Talningar í hverri umferð';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Byggðu upp safnið þitt með meistaralega gerðum andlegum gimsteinum.';

  @override
  String get current => 'NÚVERANDI';

  @override
  String get current2 => 'Núverandi';

  @override
  String get currentLocationToMecca => 'Frá núverandi staðsetningu til Mekka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Núverandi framvinda núllstillist fyrir nýju stillinguna.';

  @override
  String get currentStreak => 'Núverandi runa';

  @override
  String get custom => 'Sérsniðið';

  @override
  String get customDhikr => 'Eigið dhikr';

  @override
  String get customGoal => 'Eigið markmið';

  @override
  String get customPrayerSounds => 'Eigin bænahljóð';

  @override
  String get dailyGoal => 'Dagsmarkmið';

  @override
  String get dailyQuests => 'Dagleg verkefni';

  @override
  String get dailyQuranReminder => 'Dagleg Kóranáminning';

  @override
  String get dailyReminders => 'Daglegar áminningar';

  @override
  String get dailyTasbih => 'Daglegt tasbih';

  @override
  String get dark => 'Dökkt';

  @override
  String get dawn => 'DÖGUN';

  @override
  String get debug => 'Villuleit';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Dhikr-virkni';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'STEFNA';

  @override
  String get disableBatteryOptimization => 'Slökkva á rafhlöðubestun';

  @override
  String get disableOptimization => 'SLÖKKVA Á BESTUN';

  @override
  String get distance => 'FJARLÆGÐ';

  @override
  String get e => 'A';

  @override
  String get eGHasbunallah => 't.d. HasbunAllah';

  @override
  String get east => 'Austur';

  @override
  String get enableAutoStart => 'Virkja sjálfvirka ræsingu';

  @override
  String get enableNotifications => 'Virkja tilkynningar';

  @override
  String get notificationsEnabled => 'Kveikt á tilkynningum';

  @override
  String get enableReminders => 'Virkja áminningar';

  @override
  String get english => 'Enska';

  @override
  String get enterYourName => 'Sláðu inn nafn þitt';

  @override
  String get equipped => 'Í NOTKUN';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Allt sem þú þarft fyrir betri upplifun af Kóraninum.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Ábendingar';

  @override
  String get first => 'Fyrsta';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Til að fá sem nákvæmasta niðurstöðu skaltu halda símanum láréttum og fjarri segulmögnuðum hlutum.';

  @override
  String get free => 'Ókeypis';

  @override
  String get fullBundle => 'Heildarpakki';

  @override
  String get getAnAdFreeExperienceForever =>
      'Njóttu auglýsingalausrar upplifunar að eilífu';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Fáðu áminningar um að lesa og haltu þér við efnið.';

  @override
  String get getStarted => 'Byrja';

  @override
  String get gloryAndPraiseBeToAllah => 'Dýrð og lof sé Allah';

  @override
  String get gloryBeToAllah => 'Dýrð sé Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Dýrð sé Allah, hinum tignarlega';

  @override
  String get goToHome => 'Fara á forsíðu';

  @override
  String get goldenEngraved => 'Gullgreypt';

  @override
  String get greenJade => 'Grænn jaði';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoí, Víetnam';

  @override
  String get haptic => 'Titringur';

  @override
  String get hasanatHub => 'Hasanat-miðstöð';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Heim';

  @override
  String get howYourDataIsHandled => 'Hvernig gögnin þín eru meðhöndluð';

  @override
  String get iSeekForgivenessFromAllah => 'Ég bið Allah fyrirgefningar';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Ég leita skjóls hjá Allah gegn hinum bölvaða Satan';

  @override
  String get immediateAlerts => 'Tafarlausar tilkynningar';

  @override
  String get inTheNameOfAllah => 'Í nafni Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Sannlega tilheyrum við Allah og til Hans snúum við aftur';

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
  String get juz => 'JUZ';

  @override
  String get juz2 => 'Juz';

  @override
  String get keepAdhanAlarmsReliable => 'Tryggðu áreiðanlega adhan-vekjara';

  @override
  String get keepItUpYouReDoingGreat => 'Haltu áfram! Þér gengur frábærlega.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Tryggðu áreiðanleg bænaköll jafnvel þegar forritið er lokað.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Tungumál';

  @override
  String get lapisLazuli => 'Lapis lazuli';

  @override
  String get last7Days => 'Síðustu 7 dagar';

  @override
  String get later => 'SÍÐAR';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Hefjum fallega ferð þína með Kóraninum.';

  @override
  String get letSPersonalizeYourExperience => 'Sérsníðum\nupplifun þína';

  @override
  String get light => 'Ljóst';

  @override
  String get lightMode => 'Ljós hamur';

  @override
  String get listenToOrReadAnyAyahToday => 'Hlustaðu á eða lestu vers í dag';

  @override
  String get locating => 'Finn staðsetningu...';

  @override
  String get location => 'Staðsetning';

  @override
  String get locationPermissionsAreDenied => 'Staðsetningarheimildum er hafnað';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Staðsetningarheimildum er varanlega hafnað.';

  @override
  String get locationServicesAreDisabled =>
      'Slökkt er á staðsetningarþjónustu.';

  @override
  String get longestStreak => 'Lengsta runa';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Kannski síðar';

  @override
  String get meccaSaudiArabia => 'Mekka, Sádi-Arabía';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Drottinn minn, fyrirgef og miskunna';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Drottinn minn, ég þarfnast alls þess góða sem Þú sendir niður';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Drottinn minn, auktu mig að þekkingu';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Drottinn minn, gerðu það auðvelt og gerðu það ekki erfitt';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Nafn (valfrjálst)';

  @override
  String get next => 'Áfram';

  @override
  String get nextDhikr => 'Næsta dhikr';

  @override
  String get nextPrayer => 'NÆSTA BÆN';

  @override
  String get night => 'NÓTT';

  @override
  String get nightEmeraldInterface => 'Smaragðgrænt næturviðmót';

  @override
  String get noBookmarksYet => 'Engin bókamerki enn';

  @override
  String get noon => 'HÁDEGI';

  @override
  String get north => 'Norður';

  @override
  String get northeast => 'Norðaustur';

  @override
  String get northwest => 'Norðvestur';

  @override
  String get notificationsAlarm => 'Tilkynningar og vekjari';

  @override
  String get notificationsForPrayerTimes => 'Tilkynningar fyrir bænatíma';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Ó Allah, send blessun yfir Múhameð';

  @override
  String get oEverLivingOSustainer => 'Ó Þú eilíflega lifandi, ó Þú viðhaldari';

  @override
  String get openAutoStart => 'OPNA SJÁLFVIRKA RÆSINGU';

  @override
  String get optimizeAdhanPerformance => 'Bæta afköst adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Drottinn vor, veit oss gott í þessum heimi';

  @override
  String get page => 'BLAÐSÍÐA';

  @override
  String get pearl => 'Perla';

  @override
  String get personalizeYourAdhanNotifications =>
      'Sérsníddu adhan-tilkynningarnar þínar';

  @override
  String get praiseBeToAllahLordOfTheWorlds => 'Lof sé Allah, Drottni heimanna';

  @override
  String get prayerAlarms => 'Bænavekjarar';

  @override
  String get prayerSchedule => 'Bænaáætlun';

  @override
  String get prayerTimeNotifications => 'Bænatímatilkynningar';

  @override
  String get prayerTimesAreLoading => 'Bænatímar hlaðast';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Bænatímar, qibla, Kóranlestur og tasbih í einum daglegum förunaut.';

  @override
  String get prayerQuranQibla => 'BÆN • KÓRANINN • QIBLA';

  @override
  String get premiumThemes => 'Premium-þemu';

  @override
  String get preparingYourSpiritualJourney => 'Undirbý andlegu ferðina þína...';

  @override
  String get previousDhikr => 'Fyrra dhikr';

  @override
  String get privacyChoices => 'Persónuverndarval';

  @override
  String get privacyPolicy => 'Persónuverndarstefna';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Qibla-leitari';

  @override
  String get qiblaMap => 'Qibla-kort';

  @override
  String get quran => 'Kóraninn';

  @override
  String get quranPlayback => 'Kóranspilun';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro sameinar bænatíma, qibla, Kóranlestur og tasbih í einn einfaldan daglegan förunaut.';

  @override
  String get quranProPreferences => 'Stillingar Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro geymir stillingar um kynningu og framvindu staðbundið í þessu tæki. Greiningargögn kunna að vera notuð til að bæta stöðugleika og gæði.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro geymir tasbih-framvindu þína staðbundið í þessu tæki. Greiningargögn kunna að vera notuð til að bæta stöðugleika og gæði forritsins.';

  @override
  String get quranRecitation => 'Kóranupplestur';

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
  String get rateApp => 'Gefa forritinu einkunn';

  @override
  String get rateQuranPro => 'Gefa Quran Pro einkunn';

  @override
  String get readListen => 'Lesa og hlusta';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Lestu Kóraninn með fallegum upplestri.';

  @override
  String get recent => 'Nýlegt';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Mælt með fyrir Xiaomi, Oppo, Vivo og Huawei';

  @override
  String get redCarnelian => 'Rauður karneól';

  @override
  String get remindMeAt => 'Minna mig á kl.';

  @override
  String get removeAds => 'Fjarlægja auglýsingar';

  @override
  String get requestingLocationPermission => 'Bið um staðsetningarheimild...';

  @override
  String get reset => 'Núllstilla';

  @override
  String get retry => 'Reyna aftur';

  @override
  String get returnToCompass => 'Aftur á áttavitann';

  @override
  String get s => 'S';

  @override
  String get save => 'Vista';

  @override
  String get saveGoal => 'Vista markmið';

  @override
  String get searchSurahNumberArabic => 'Leita að súru, númeri, arabísku...';

  @override
  String get searchSurah => 'Leita að súru...';

  @override
  String get selectLanguage => 'Veldu tungumál';

  @override
  String get selectTheThemeYouLike => 'Veldu þemað sem þér líkar';

  @override
  String get selectYourBead => 'Veldu perluna þína';

  @override
  String get shop => 'Verslun';

  @override
  String get shopCustomization => 'Verslun og sérstillingar';

  @override
  String get sound => 'Hljóð';

  @override
  String get south => 'Suður';

  @override
  String get southeast => 'Suðaustur';

  @override
  String get southwest => 'Suðvestur';

  @override
  String get specialOccasionsAndMore => 'Sérstök tilefni og fleira';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Einkunnagjöf í versluninni verður virk þegar útgáfuskráningin er tilbúin.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'SÓLSETUR';

  @override
  String get supportQuranProOnTheStore => 'Styddu Quran Pro í versluninni';

  @override
  String get surah => 'Súra';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Tasbih-stillingar';

  @override
  String get tellUsWhatToImprove => 'Segðu okkur hvað mætti bæta';

  @override
  String get termsOfUse => 'Notkunarskilmálar';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Takk fyrir að nota Quran Pro. Einkunnagjöf í versluninni verður virk þegar útgáfuskráningin er tilbúin.';

  @override
  String get thereIsNoDeityExceptAllah => 'Enginn guð er nema Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Enginn máttur né styrkur er nema fyrir tilstilli Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Þetta hjálpar okkur að sérsníða áminningar og fylgjast með framvindu þinni.';

  @override
  String get tigerSEye => 'Tígrisauga';

  @override
  String get today => 'Í dag';

  @override
  String get total => 'Alls';

  @override
  String get totalHasanat => 'HASANAT ALLS';

  @override
  String get trackProgress => 'Fylgstu með framvindu';

  @override
  String get trackYourReadingAndAchievements =>
      'Fylgstu með lestri þínum og afrekum.';

  @override
  String get tryAgain => 'Reyndu aftur';

  @override
  String get undo => 'Afturkalla';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Opnaðu öll þemu og sérstillingar forritsins';

  @override
  String get usageGuidelines => 'Leiðbeiningar um notkun';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Notaðu Quran Pro af virðingu við persónulega tilbeiðslu, nám og daglegar íslamskar venjur.';

  @override
  String get viewAll => 'Sjá allt';

  @override
  String get w => 'V';

  @override
  String get welcome => 'Velkomin';

  @override
  String get west => 'Vestur';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Allt tilbúið!';

  @override
  String get yourProgress => 'Framvinda þín';

  @override
  String get continueLabel => 'Halda áfram';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Indónesíska';

  @override
  String get turkish => 'Tyrkneska';

  @override
  String get vietnamese => 'Víetnamska';

  @override
  String get turquoise => 'Túrkis';

  @override
  String get wood => 'Viður';

  @override
  String get left => 'eftir';

  @override
  String get stayInspiredOnYourHomeScreen => 'Haltu innblæstri á heimaskjánum.';

  @override
  String get settings => 'Stillingar';

  @override
  String get rounds => 'Umferðir';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Bænaáminningar og viðvörun á öllum skjánum';

  @override
  String get holyMessage => 'Daglegar áminningar';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Allar stillingar appsins á einum stað';

  @override
  String get aboutQuranProDescription =>
      'Bænatímar, Qibla, Quran-lestur og Tasbih í einum daglegum förunaut.';

  @override
  String get feedbackDescription =>
      'Sendu endurgjöf á support@quranpro.app. Tillögur þínar hjálpa til við að bæta bænina, Quran, Qibla og Tasbih.';

  @override
  String get stopAudio => 'Stöðva hljóð';

  @override
  String get previousAyah => 'Fyrri ayah';

  @override
  String get nextAyah => 'Næsta ayah';

  @override
  String get reminderRing => 'Hljóð á';

  @override
  String get reminderVibrate => 'Aðeins titringur';

  @override
  String get reminderSilent => 'Slökkt';

  @override
  String get darkMode => 'Dökkur hamur';

  @override
  String get unlimited => 'Ótakmarkað';

  @override
  String get skip => 'Sleppa';

  @override
  String get productUnavailableFriendly =>
      'Þessi vara er ekki í boði núna. Reyndu aftur síðar.';

  @override
  String get restorePurchases => 'Endurheimta kaup';

  @override
  String get calibratingCompass => 'Kvarða… hreyfðu símann í áttuformi';

  @override
  String get estimatedLocation => 'Áætluð staðsetning';

  @override
  String get exploreMore => 'Skoða';

  @override
  String get dailyToolkit => 'Dagleg íslömsk verkfæri';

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
  String get namesOfAllah => '99 nöfn Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Leita að nöfnum eða merkingu';

  @override
  String get noNamesFound => 'Engin nöfn fundust';

  @override
  String get islamicCalendar => 'Íslamskt tímatal';

  @override
  String get hijriCalendarSubtitle =>
      'Hijri-dagsetningar og íslamskir viðburðir';

  @override
  String get upcomingIslamicEvents => 'Væntanlegir viðburðir';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eftir $count daga',
      one: 'Á morgun',
      zero: 'Í dag',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Íslamskt nýár';

  @override
  String get eventAshura => 'Ashura-dagurinn';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra og Mi\'raj';

  @override
  String get eventMidShaban => 'Miðjan Sha\'ban';

  @override
  String get eventRamadanStart => 'Upphaf Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Arafah-dagurinn';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Hijri-dagsetningar eru reiknaðar (Umm al-Qura) og geta skeikað um einn dag frá tunglsýn á þínum stað.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'Þeir bestu meðal ykkar eru þeir sem hafa bestu framkomuna og skapgerðina. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah horfir ekki á útlit ykkar og eigur, heldur horfir hann á hjörtu ykkar og verk. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Þau verk sem Allah elskar mest eru þau sem eru stöðugust, jafnvel þótt þau séu lítil. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Góðvild er merki um trú, og sá sem er ekki góðviljaður hefur enga trú. (Muslim)';

  @override
  String get holyMessageText5 => 'Mæltu gott orð eða þegðu. (Bukhari)';

  @override
  String get aboutTagline =>
      'Daglegur förunautur þinn fyrir bæn, Quran og minningu Allah.';

  @override
  String get aboutFeaturesTitle => 'Hvað er innifalið';

  @override
  String get aboutFeaturePrayerTitle => 'Bænatímar og Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Nákvæmir tímar fyrir þína staðsetningu, með Adhan-viðvörunum á öllum skjánum.';

  @override
  String get aboutFeatureQiblaTitle => 'Stefna Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'Áttaviti sem vísar á Kaaba hvar sem þú ert.';

  @override
  String get aboutFeatureQuranTitle => 'Lestu Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Allar 114 surur, með bókamerkjum til að halda áfram þar sem frá var horfið.';

  @override
  String get aboutFeatureTasbihTitle => 'Stafrænn Tasbih';

  @override
  String get aboutFeatureTasbihBody => 'Teldu dhikr með einni snertingu.';

  @override
  String get aboutFeatureNamesTitle => '99 nöfn og íslamskt tímatal';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri-dagsetningar og íslamskir hátíðisdagar.';

  @override
  String get aboutFeatureReminderTitle => 'Daglegar áminningar og runur';

  @override
  String get aboutFeatureReminderBody =>
      'Hadith á hverjum degi og runur sem hjálpa þér að halda áfram.';

  @override
  String get prayerTracker => 'Bænaskráning';

  @override
  String get prayerTrackerSubtitle =>
      'Merktu bænir þegar þær hafa verið beðnar';

  @override
  String prayedToday(int count) {
    return '$count/5 bænir í dag';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Merkja $prayer sem beðna';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer er ekki hafin enn';
  }

  @override
  String get tapTimelineToMark => 'Ýttu á bænatíma til að merkja hann';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer merkt sem beðin (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count daga runa',
      one: '1 dags runa',
      zero: 'Engin runa enn',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Árangur';

  @override
  String get totalPrayersLogged => 'Skráðar bænir';

  @override
  String get todayPrayers => 'Í dag';

  @override
  String get fullDayStreakHint =>
      'Runa telur daga þar sem allar fimm bænirnar eru merktar.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Einbeittu þér að tilbeiðslu þinni, án auglýsinga.';

  @override
  String get paywallChoosePlan => 'Veldu áskriftarleið';

  @override
  String paywallContinue(String price) {
    return 'Halda áfram · $price';
  }

  @override
  String get paywallOneTimeNote => 'Eingreiðsla. Ekki áskrift.';

  @override
  String get paywallBenefitNoAds => 'Engar auglýsingar á neinum skjá';

  @override
  String get paywallBenefitFocus => 'Lestu Quran og biddu án truflana';

  @override
  String get paywallBenefitLifetime => 'Borgaðu einu sinni, átt það alltaf';

  @override
  String get paywallBenefitSupport =>
      'Styddu við framtíðaruppfærslur Quran Pro';

  @override
  String get paywallLifetime => 'Ævilangt';

  @override
  String get periodModeTitle => 'Blæðingarhamur';

  @override
  String get periodModeOff =>
      'Settu skráningu á bið þá daga sem þú biðst ekki fyrir. Runan þín helst.';

  @override
  String periodModeOn(String date) {
    return 'Virkt frá $date. Þessir dagar rjúfa ekki rununa þína.';
  }

  @override
  String get periodExcusedDay => 'Undanþegið';

  @override
  String get periodLongPressHint =>
      'Haltu inni dagsetningu til að merkja hana sem undanþágudag.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Það er föstudagur: búðu þig undir Jumu\'ah og lestu Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Föstudagsáminning';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah og Surah Al-Kahf, föstudaga kl. 10:00';

  @override
  String get azkarMorning => 'Morgun-Azkar';

  @override
  String get azkarEvening => 'Kvöld-Azkar';

  @override
  String get azkarMorningReminderBody =>
      'Byrjaðu daginn með morgunminningunni.';

  @override
  String get azkarEveningReminderBody => 'Kominn tími á kvöldminninguna.';

  @override
  String get azkarReminderSetting => 'Azkar-áminningar';

  @override
  String get azkarReminderSettingSubtitle =>
      'Morgun kl. 7:00 og kvöld kl. 17:00';

  @override
  String get islamicRemindersChannel => 'Íslamskar áminningar';

  @override
  String get addHomeWidget => 'Bæta græju á heimaskjá';

  @override
  String get addHomeWidgetSubtitle =>
      'Næsta bæn og niðurtalning í einu augnabragði';

  @override
  String get addHomeWidgetUnsupported =>
      'Ræsirinn þinn getur ekki bætt við græjum úr appinu. Haltu inni heimaskjánum, opnaðu Græjur og veldu Quran Pro.';

  @override
  String get countdownNotification => 'Niðurtalning í tilkynningum';

  @override
  String get countdownNotificationSubtitle =>
      'Sýna næstu bæn og tímann sem eftir er í tilkynningastikunni';

  @override
  String get azkarTitle => 'Dua og Azkar';

  @override
  String get azkarSubtitle => 'Daglegar minningar úr Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Endurtaka $count×';
  }

  @override
  String get azkarTapToCount => 'Snertu kortið til að telja';

  @override
  String get azkarDone => 'Lokið';

  @override
  String get azkarAllDone => 'Allt búið. Megi Allah taka við því frá þér.';

  @override
  String get azkarReset => 'Byrja upp á nýtt';

  @override
  String azkarSource(String source) {
    return 'Heimild: $source';
  }

  @override
  String get azkarCatMorning => 'Morgunn';

  @override
  String get azkarCatEvening => 'Kvöld';

  @override
  String get azkarCatAfterPrayer => 'Eftir bæn';

  @override
  String get azkarCatSleep => 'Fyrir svefn';

  @override
  String get azkarCatWaking => 'Við að vakna';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Moska';

  @override
  String get azkarCatHome => 'Að fara að heiman og koma heim';

  @override
  String get azkarCatFood => 'Matur';

  @override
  String get azkarCatTravel => 'Ferðalög';

  @override
  String get azkarCatDistress => 'Kvíði og angist';

  @override
  String get azkarCatForgiveness => 'Að biðja um fyrirgefningu';

  @override
  String get azkarCatPraise => 'Að lofa Allah';

  @override
  String get widgetPromptTitle => 'Bænatímar á heimaskjánum';

  @override
  String get widgetPromptBody =>
      'Sjáðu næstu bæn og lifandi niðurtalningu án þess að opna appið.';

  @override
  String get widgetPromptAdd => 'Bæta við græju';

  @override
  String get widgetPromptLater => 'Kannski síðar';

  @override
  String get khatmTitle => 'Khatm-skipuleggjari';

  @override
  String get khatmSubtitle => 'Ljúktu við allan Quran samkvæmt áætlun';

  @override
  String get khatmChoosePlan => 'Ljúka Quran á';

  @override
  String khatmDays(int days) {
    return '$days dögum';
  }

  @override
  String get khatmStart => 'Hefja áætlun';

  @override
  String get khatmToday => 'Lestur dagsins';

  @override
  String khatmPages(int from, int to) {
    return 'Blaðsíður $from – $to';
  }

  @override
  String get khatmMarkDone => 'Ég las skammt dagsins';

  @override
  String get khatmTodayDone => 'Skammti dagsins er lokið';

  @override
  String khatmProgress(int page) {
    return '$page / 604 blaðsíður';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days dagar eftir';
  }

  @override
  String get khatmCurrentPage => 'Lesnar blaðsíður';

  @override
  String get khatmFinished => 'Þú kláraðir Quran! Megi Allah taka við því.';

  @override
  String get khatmStartAgain => 'Hefja nýjan khatm';

  @override
  String khatmCompleted(int count) {
    return 'Lokið khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Breyta áætlun';

  @override
  String get qadaTitle => 'Qada-bænir';

  @override
  String get qadaSubtitle => 'Haltu utan um vanræktar bænir til að bæta upp';

  @override
  String qadaOwedTotal(int count) {
    return '$count bænir til að bæta upp';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count bættar upp';
  }

  @override
  String get qadaMakeUp => 'Bætti eina upp';

  @override
  String get qadaEstimate => 'Bæta við vanræktum dögum';

  @override
  String get qadaEstimateHint => 'Bætir við einni af hverri bæn á dag';

  @override
  String get qadaDaysField => 'Dagar';

  @override
  String get qadaAdd => 'Bæta við';

  @override
  String khatmPerDay(int pages) {
    return 'Um $pages blaðsíður á dag';
  }

  @override
  String get zakatTitle => 'Zakat-reiknivél';

  @override
  String get zakatSubtitle => '2,5% af sparnaði umfram nisab';

  @override
  String get zakatAssets => 'Það sem þú átt';

  @override
  String get zakatCash => 'Reiðufé og bankainnstæður';

  @override
  String get zakatGoldGrams => 'Gull (grömm)';

  @override
  String get zakatSilverGrams => 'Silfur (grömm)';

  @override
  String get zakatInvestments => 'Fjárfestingar og söluvörur';

  @override
  String get zakatReceivables => 'Fé sem þér er skuldað';

  @override
  String get zakatDebts => 'Skuldir sem eru á gjalddaga';

  @override
  String get zakatPrices => 'Verð í dag (á gramm)';

  @override
  String get zakatGoldPrice => 'Gullverð';

  @override
  String get zakatSilverPrice => 'Silfurverð';

  @override
  String get zakatNisabBasis => 'Nisab miðast við';

  @override
  String get zakatGoldNisab => 'Gull (85 g)';

  @override
  String get zakatSilverNisab => 'Silfur (595 g)';

  @override
  String get zakatNetWealth => 'Zakat-skyldar eignir';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat til greiðslu';

  @override
  String get zakatBelowNisab => 'Undir nisab: ekkert zakat er skylt.';

  @override
  String get zakatNeedPrice =>
      'Sláðu inn verð á gulli eða silfri til að reikna nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat er greitt af eignum sem haldið er í heilt tunglár. Í sérstökum tilvikum skaltu spyrja lærdómsmann.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar og föstur þínar';

  @override
  String ramadanDaysUntil(int days) {
    return '$days dagar til Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Dagur $day af Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor lýkur';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Þar til Iftar';

  @override
  String get ramadanUntilSuhoor => 'Þar til Suhoor lýkur';

  @override
  String get ramadanFastLog => 'Föstur mínar';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total dagar fastaðir';
  }

  @override
  String get ramadanFastHint => 'Snertu dag til að merkja hann sem fastaðan.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor-áminning';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 mínútum fyrir Fajr, á meðan Ramadan stendur';

  @override
  String get ramadanSuhoorNotificationTitle => 'Tími fyrir Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr er kl. $time. Borðaðu og drekktu fyrir þann tíma.';
  }

  @override
  String get ramadanNeedLocation =>
      'Bænatímar eru nauðsynlegir fyrir Suhoor og Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua við Iftar';

  @override
  String get azkarCatIftar => 'Að rjúfa föstuna';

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
  String get verseOfTheDay => 'Ayah dagsins';

  @override
  String get shortcutsNow => 'Í bili';

  @override
  String get shortcutKhatmToday => 'Quran-lestur dagsins';

  @override
  String get shortcutStartKhatm => 'Skipuleggja khatm';

  @override
  String get hifzTitle => 'Utanbókarnám';

  @override
  String get hifzSubtitle => 'Endurtaktu ayah þar til þau sitja föst';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Endurtaka hvert ayah';

  @override
  String get hifzRounds => 'Endurtaka allt bilið';

  @override
  String get hifzEndless => 'Þar til ég stöðva';

  @override
  String get hifzHideText => 'Fela arabíska textann';

  @override
  String get hifzHideTextHint => 'Snertu ayah til að prófa þig';

  @override
  String get hifzStart => 'Hefja utanbókarnám';

  @override
  String get hifzStop => 'Stöðva';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · umferð $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Leiðarvísir um Wudu og Salah';

  @override
  String get guideSubtitle => 'Skref fyrir skref';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Byggir á almennri sunní-venju. Smáatriði eru mismunandi milli skóla; fylgdu því sem þér var kennt.';

  @override
  String guideStep(int n) {
    return 'Skref $n';
  }

  @override
  String get wudu1T => 'Ásetningur og Bismillah';

  @override
  String get wudu1B =>
      'Settu þér ásetning í hjartanu um að framkvæma wudu og segðu síðan Bismillah.';

  @override
  String get wudu2T => 'Þvo hendurnar';

  @override
  String get wudu2B =>
      'Þvoðu báðar hendur upp að úlnliðum þrisvar sinnum, einnig á milli fingra.';

  @override
  String get wudu3T => 'Skola munninn';

  @override
  String get wudu3B =>
      'Taktu vatn í munninn, hrærðu það og spýttu því út, þrisvar sinnum.';

  @override
  String get wudu4T => 'Skola nefið';

  @override
  String get wudu4B =>
      'Sogaðu vatn inn í nefið með hægri hendi og snýttu því út með vinstri, þrisvar sinnum.';

  @override
  String get wudu5T => 'Þvo andlitið';

  @override
  String get wudu5B =>
      'Þvoðu allt andlitið, frá hárlínu að höku og frá eyra til eyra, þrisvar sinnum.';

  @override
  String get wudu6T => 'Þvo handleggina';

  @override
  String get wudu6B =>
      'Þvoðu hægri handlegg frá fingurgómum upp að olnboga, olnboga meðtöldum, þrisvar sinnum, síðan þann vinstri.';

  @override
  String get wudu7T => 'Strjúka höfuðið';

  @override
  String get wudu7B =>
      'Með blautum höndum, strjúktu höfuðið framan frá og aftur og til baka, einu sinni.';

  @override
  String get wudu8T => 'Strjúka eyrun';

  @override
  String get wudu8B =>
      'Strjúktu innan á eyrunum með vísifingrum og aftan á þeim með þumalfingrum, einu sinni.';

  @override
  String get wudu9T => 'Þvo fæturna';

  @override
  String get wudu9B =>
      'Þvoðu hægri fót upp að ökkla, ökkla meðtöldum, þrisvar sinnum, einnig á milli tánna, síðan þann vinstri.';

  @override
  String get wudu10T => 'Dua eftir wudu';

  @override
  String get wudu10B => 'Berðu vitni og biddu Allah að hreinsa þig.';

  @override
  String get salah1T => 'Snúa í átt að Qibla';

  @override
  String get salah1B =>
      'Stattu í átt að Qibla með wudu og settu þér ásetning í hjartanu fyrir bæninni.';

  @override
  String get salah2T => 'Upphafs-takbir';

  @override
  String get salah2B =>
      'Lyftu höndunum og segðu Allahu Akbar til að hefja bænina.';

  @override
  String get salah3T => 'Standa og fara með';

  @override
  String get salah3B =>
      'Leggðu hægri hönd yfir þá vinstri. Farðu með Surah Al-Fatiha, síðan aðra súru eða nokkur ayah.';

  @override
  String get salah4T => 'Hneigja sig (rukoo)';

  @override
  String get salah4B =>
      'Segðu Allahu Akbar og hneigðu þig með beint bak og hendur á hnjám.';

  @override
  String get salah5T => 'Rísa upp úr rukoo';

  @override
  String get salah5B =>
      'Rístu upp og segðu fyrri setninguna, síðan þá seinni þegar þú stendur uppréttur.';

  @override
  String get salah6T => 'Krjúpa (sujood)';

  @override
  String get salah6B =>
      'Segðu Allahu Akbar og krjúptu með enni og nef, báðar lófa, bæði hné og tær á jörðu.';

  @override
  String get salah7T => 'Sitja milli sujood';

  @override
  String get salah7B =>
      'Segðu Allahu Akbar, sestu stutta stund, gerðu síðan annað sujood á sama hátt. Þar með er einni rak\'ah lokið.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Eftir hverja aðra rak\'ah skaltu setjast og fara með tashahhud.';

  @override
  String get salah9T => 'Blessun yfir spámanninn';

  @override
  String get salah9B =>
      'Í síðustu setunni, eftir tashahhud, biddu um blessun yfir spámanninn ﷺ.';

  @override
  String get salah10T => 'Lokasalam';

  @override
  String get salah10B =>
      'Snúðu andlitinu til hægri og síðan til vinstri og segðu í hvort sinn As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Skyldu-rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer lokið';
  }

  @override
  String get prayerDoneAccept => 'Megi Allah þiggja bæn þína';

  @override
  String prayerDoneToday(int count) {
    return 'Í dag: $count/5 bænir';
  }

  @override
  String get prayerDoneAllFive => 'Allar fimm bænirnar búnar í dag!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Áfram';

  @override
  String get prayerDoneDouble => 'x2 · Horfa á auglýsingu';

  @override
  String get prayerDoneDoubled => 'Tvöfaldað!';

  @override
  String get alarmStop => 'STÖÐVA';

  @override
  String get alarmSwipeHint => 'Strjúktu upp eða niður til að stöðva';

  @override
  String get alarmOpenApp => 'Opna appið';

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
  String get splashAdsNotice => 'Þessi aðgerð gæti innihaldið auglýsingar';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Eftir $fajr og eftir $asr';
  }

  @override
  String get azkarDoneToday => 'Lokið í dag';

  @override
  String get skinsTitle => 'Þemu';

  @override
  String get skinsSettingsSubtitle => 'Þemu forritsins og tasbih-perlur';

  @override
  String get skinsTabApp => 'Þema forrits';

  @override
  String get skinsTabBeads => 'Tasbih-perlur';

  @override
  String get skinEmerald => 'Smaragður';

  @override
  String get skinEmeraldDesc => 'Djúpur smaragður með mildu gulli';

  @override
  String get skinDesert => 'Eyðimerkurkvöld';

  @override
  String get skinDesertDesc => 'Hlýr sandur, rafgult ljós, sandöldur';

  @override
  String get skinMedina => 'Medínunótt';

  @override
  String get skinMedinaDesc => 'Miðnæturindígó, hálfmáni og stjörnur';

  @override
  String get skinAndalus => 'Andalúsíurúbín';

  @override
  String get skinAndalusDesc => 'Vínrautt og rósagull undir skeifubogum';

  @override
  String get skinIsfahan => 'Isfahan-flísar';

  @override
  String get skinIsfahanDesc => 'Túrkísbláar flísar með áttstrendum stjörnum';

  @override
  String get skinAmethyst => 'Ametyst';

  @override
  String get skinAmethystDesc => 'Fjólublá nótt með samofnum hringjum';

  @override
  String get skinOnyxGold => 'Onyx og gull';

  @override
  String get skinOnyxGoldDesc => 'Kolsvart, hreint gullgrindverk og rammi';

  @override
  String get skinRamadan => 'Ramadan-nótt';

  @override
  String get skinRamadanDesc =>
      'Konungsblátt, gullin ljósker, hvelfingar og hálfmáni';

  @override
  String get beadWood => 'Agarviður';

  @override
  String get beadJade => 'Grænn jaði';

  @override
  String get beadOnyx => 'Svartur onyx';

  @override
  String get beadLapis => 'Lasúrsteinn';

  @override
  String get beadCarnelian => 'Rauður karneól';

  @override
  String get beadPearl => 'Perla';

  @override
  String get beadAmethyst => 'Ametyst';

  @override
  String get beadTurquoise => 'Túrkis';

  @override
  String get beadTigersEye => 'Tígrisauga';

  @override
  String get beadGolden => 'Gullinn vírflétta';

  @override
  String get skinInUse => 'Í notkun';

  @override
  String get skinApply => 'Nota';

  @override
  String get skinFree => 'Ókeypis';

  @override
  String get skinLocked => 'Læst';

  @override
  String skinUnlockHasanat(String count) {
    return 'Náðu $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Náðu $count dhikr';
  }

  @override
  String get skinWatchAd => 'Horfðu á auglýsingu: prófaðu í 3 daga';

  @override
  String get skinPremiumOnly => 'Aðeins Premium';

  @override
  String get skinGetPremium => 'Opnaðu að eilífu með Premium';

  @override
  String get skinAdNotReady =>
      'Auglýsingin er ekki tilbúin. Reyndu aftur eftir augnablik.';

  @override
  String skinUnlockedToast(String name) {
    return '$name opnað!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat þitt: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Dhikr þitt: $count';
  }

  @override
  String get skinChooseBeads => 'Veldu perlur';

  @override
  String skinTrialLeft(String time) {
    return 'Prufa · $time eftir';
  }

  @override
  String skinTrialToast(String name) {
    return '$name opnað í 3 daga';
  }

  @override
  String get skinRamadanFreeHint => 'Ókeypis á hverju Ramadan';

  @override
  String get skinsTabFrames => 'Rammar';

  @override
  String get frameHint => 'Rammi um heiti súrunnar. Allt ókeypis.';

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
  String get frameNone => 'Enginn rammi';

  @override
  String get frameCartouche => 'Kartús';

  @override
  String get frameClassic => 'Klassískt gull';

  @override
  String get frameMihrab => 'Mihrab-bogi';

  @override
  String get frameOttoman => 'Ottómanskur';

  @override
  String get frameStar => 'Stjörnuendar';

  @override
  String get frameVine => 'Vínviðarskrúð';

  @override
  String get frameBeads => 'Perlujaðar';

  @override
  String get frameRoyal => 'Konungleg króna';

  @override
  String get notificationPermissionNeeded =>
      'Leyfðu tilkynningar í Stillingum til að fá þessa áminningu.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Ný þemu og perlur: prófaðu allt ókeypis í 7 daga. $time eftir';
  }

  @override
  String get newBadge => 'NÝTT';

  @override
  String get iapSuccessTitle => 'Kaupum lokið';

  @override
  String iapSuccessBody(String product) {
    return '$product er nú þitt. Takk fyrir að styðja appið!';
  }

  @override
  String get iapRestoredTitle => 'Kaup endurheimt';

  @override
  String iapRestoredBody(String product) {
    return '$product er aftur virkt í þessu tæki.';
  }

  @override
  String get iapFailedTitle => 'Kaupin tókust ekki';

  @override
  String get iapFailedBody =>
      'Þú hefur ekki verið rukkaður. Athugaðu tenginguna og greiðslumátann og reyndu aftur.';

  @override
  String get iapUnlockSkins => 'Öll þemu og tasbih-perlur opnuð';

  @override
  String get iapChooseTheme => 'Veldu þema';

  @override
  String get hifzGuide =>
      'Ýttu hér til að læra utanbókar: endurtaktu vers og feldu textann til að prófa þig';

  @override
  String get gotIt => 'Skilið';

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
  String get alarmVibrateOnly => 'Aðeins titringur fyrir þessa bæn';

  @override
  String get prayerAlertQuestion => 'Hvernig eiga bænatímar að láta þig vita?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Þú getur breytt þessu fyrir hverja bæn á heimaskjánum.';

  @override
  String get inviteFriends => 'Bjóða vinum';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Fáðu $points stig hvern dag sem þú býður';
  }

  @override
  String get inviteSheetTitle => 'Bjóddu vinum, safnaðu stigum';

  @override
  String get inviteRewardYou => 'Þú, einu sinni á dag';

  @override
  String get inviteRewardFriend => 'Vinur þinn, þegar hann setur upp';

  @override
  String get inviteDoneToday => 'Móttekið í dag, komdu aftur á morgun';

  @override
  String get inviteSheetBody =>
      'Deildu Quran Pro svo vinir þínir missi aldrei af bæn. Stig opna þemu og tasbih-perlur.';

  @override
  String get inviteShareButton => 'Deila boðstengli';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Ég nota Quran Pro fyrir bænatíma með adhan, qibla og Kóraninum. Settu það upp með tenglinum mínum og fáðu $points ókeypis stig: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Velkomugjöf frá vini þínum';

  @override
  String get pointsTaskInvite => 'Bjóða vini';

  @override
  String get appNewsSetting => 'Fréttir af forritinu';

  @override
  String get appNewsSettingSubtitle => 'Uppfærslur og áminningar af og til';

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
