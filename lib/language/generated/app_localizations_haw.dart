// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hawaiian (`haw`).
class AppLocalizationsHaw extends AppLocalizations {
  AppLocalizationsHaw([String locale = 'haw']) : super(locale);

  @override
  String get week => 'Pule';

  @override
  String get month => 'Mahina';

  @override
  String get lifetime => 'Ola Holoʻokoʻa';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'E hoʻomaha iki mai kāu hana a e hoʻokaʻawale i ka manawa no Allah.';

  @override
  String get prayerAlarmDefaultName => 'Pule';

  @override
  String productUnavailable(Object id) {
    return 'ʻAʻole loaʻa ka huahana $id no ke kūʻai ʻana.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Ua kūleʻa ke kūʻai ʻana iā $productId!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Ua hoʻihoʻi ʻia ke kūʻai ʻana iā $productId!';
  }

  @override
  String daysCount(Object count) {
    return '$count Lā';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'E HIKI MAI ANA: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Mamao i Mecca: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'E hoʻomanaʻo mai iaʻu ma hope o $minutes minuke';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'ʻO ka manawa kēia no ka pule $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Puni: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Ua koho ʻia ʻo $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'ʻAoʻao $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Paukū $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ayah';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Helu Ayah: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current o $total Ayah';
  }

  @override
  String get selectSurah => 'Koho i ka Surah';

  @override
  String get meccan => 'MEKA';

  @override
  String get medinan => 'MEDINA';

  @override
  String levelNumber(Object level) {
    return 'PAE $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 Juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 ʻaoʻao';

  @override
  String get text100dhikr => '100 Dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 ʻaoʻao';

  @override
  String get text28cclearsky => '28°C - Lani Mālie';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 ʻaoʻao';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'E pili ana';

  @override
  String get aboutQuranPro => 'E pili ana iā Quran Pro';

  @override
  String get activity => 'Hana';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Ke hoʻouka ʻia nei ka hoʻolaha. E ʻoluʻolu, e hoʻāʻo hou koke.';

  @override
  String get addCustomDhikr => 'Hoʻohui dhikr ponoʻī';

  @override
  String get addCustomDhikr2 => 'Hoʻohui Dhikr Ponoʻī';

  @override
  String get addDhikr => 'Hoʻohui Dhikr';

  @override
  String get adjustPosition => 'HOʻOPONOPONO KAHUA';

  @override
  String get afternoon => 'ʻAUINALĀ';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'KŪPONO I KA QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'No Allah ka hoʻomaikaʻi a pau';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Nā hiʻohiʻona Premium a pau ma ke kumu kūʻai emi';

  @override
  String get allInOneQuranApp => 'Polokalamu Korana hui pū';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Ua lawa ʻo Allah noʻu; ʻaʻohe akua ʻē aʻe, ʻo Ia wale nō';

  @override
  String get allahIsTheGreatest => 'ʻO Allah ka mea nui loa';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'E ʻae i ka ʻae wahi a i ʻole e kaomi i ka hoʻāʻo hou e hoʻohana ai i ka papa manawa pani.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'E ʻae i nā hoʻolaha e loaʻa ai nā manawa pule a me nā hoʻomanaʻo o kēlā me kēia lā.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'E ʻae i ka polokalamu e holo ma hope';

  @override
  String get app => 'Polokalamu';

  @override
  String get arabic => 'ʻAlapia';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Awelika';

  @override
  String get ayah => 'Ayah';

  @override
  String get batteryOptimization => 'Hoʻomaikaʻi Pila Uila';

  @override
  String get beautifulWidgets => 'Nā Pahu Hōʻike Nani';

  @override
  String get bestValue => 'WAIWAI ʻOI LOA';

  @override
  String get blackOnyx => 'ʻOnika ʻEleʻele';

  @override
  String get bookmarks => 'Nā Māka Heluhelu';

  @override
  String get brightIvoryInterface => 'Hiʻohiʻona ʻivori mālamalama';

  @override
  String get calculatingDistance => 'Ke helu nei i ka mamao...';

  @override
  String get calibrateYourDirection => 'E hoʻoponopono i kou kuhikuhi';

  @override
  String get cancel => 'Hoʻopau';

  @override
  String get change => 'Hoʻololi';

  @override
  String get changeTasbihMode => 'E hoʻololi i ke ʻano Tasbih?';

  @override
  String get chooseDhikr => 'E koho Dhikr';

  @override
  String get chooseDisplayLanguage => 'E koho i ka ʻōlelo hōʻike';

  @override
  String get chooseTheme => 'E koho i ke Kumuhana';

  @override
  String get chooseYourPreferredLanguage => 'E koho i kāu ʻōlelo makemake';

  @override
  String get clickOrSwipeToCount => 'E kaomi a kāhili paha e helu ai';

  @override
  String get close => 'Pani';

  @override
  String get closeCustomGoal => 'E pani i ka pahuhopu ponoʻī';

  @override
  String get completeAtLeast33Dhikr => 'E hoʻopau i 33 dhikr a ʻoi aʻe';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'E hoʻopili i kou puʻuwai me ka Korana Hemolele.';

  @override
  String get continueReading => 'Hoʻomau i ka Heluhelu';

  @override
  String get countsPerRound => 'Nā helu i kēlā me kēia puni';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'E hoʻonohonoho i kāu hōʻiliʻili me nā pōhaku makamae ʻuhane i hana ʻia e ka poʻe akamai.';

  @override
  String get current => 'KĒIA MANAWA';

  @override
  String get current2 => 'Kēia manawa';

  @override
  String get currentLocationToMecca => 'Kahi o kēia manawa i Mecca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'E hoʻihoʻi ʻia ka holomua o kēia manawa no ke ʻano hou.';

  @override
  String get currentStreak => 'Kaʻina o Kēia Manawa';

  @override
  String get custom => 'Ponoʻī';

  @override
  String get customDhikr => 'Dhikr ponoʻī';

  @override
  String get customGoal => 'Pahuhopu Ponoʻī';

  @override
  String get customPrayerSounds => 'Nā Leo Pule Ponoʻī';

  @override
  String get dailyGoal => 'Pahuhopu o ka Lā';

  @override
  String get dailyQuests => 'Nā Hana o ka Lā';

  @override
  String get dailyQuranReminder => 'Hoʻomanaʻo Korana o ka lā';

  @override
  String get dailyReminders => 'Nā Hoʻomanaʻo o ka Lā';

  @override
  String get dailyTasbih => 'Tasbih o ka Lā';

  @override
  String get dark => 'Pōʻeleʻele';

  @override
  String get dawn => 'WANAʻAO';

  @override
  String get debug => 'Hoʻoponopono Hewa';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Hana dhikr';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'KUHIKUHI';

  @override
  String get disableBatteryOptimization => 'Hoʻopau i ka Hoʻomaikaʻi Pila Uila';

  @override
  String get disableOptimization => 'HOʻOPAU I KA HOʻOMAIKAʻI';

  @override
  String get distance => 'MAMAO';

  @override
  String get e => 'Hi';

  @override
  String get eGHasbunallah => 'e laʻa, HasbunAllah';

  @override
  String get east => 'Hikina';

  @override
  String get enableAutoStart => 'E hoʻohana i ka Hoʻomaka Akomai';

  @override
  String get enableNotifications => 'E hoʻohana i nā Hoʻolaha';

  @override
  String get notificationsEnabled => 'Ua hoʻā ʻia nā hoʻolaha';

  @override
  String get enableReminders => 'E hoʻohana i nā Hoʻomanaʻo';

  @override
  String get english => 'Pelekānia';

  @override
  String get enterYourName => 'E kākau i kou inoa';

  @override
  String get equipped => 'UA KOMO';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Nā mea a pau e pono ai no ka ʻike Korana ʻoi aku ka maikaʻi.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Manaʻo Hoʻihoʻi';

  @override
  String get first => 'Mua';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'No nā hopena pololei loa, e waiho pālahalaha i kāu kelepona a mamao aku i nā mea māneki.';

  @override
  String get free => 'Manuahi';

  @override
  String get fullBundle => 'Pūʻulu Piha';

  @override
  String get getAnAdFreeExperienceForever =>
      'E loaʻa ka ʻike me ka hoʻolaha ʻole no ka manawa pau ʻole';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'E hoʻomanaʻo ʻia e heluhelu a e hoʻomau pono.';

  @override
  String get getStarted => 'E Hoʻomaka';

  @override
  String get gloryAndPraiseBeToAllah => 'Ka nani a me ka hoʻomaikaʻi iā Allah';

  @override
  String get gloryBeToAllah => 'Ka nani iā Allah';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Ka nani iā Allah, ka Mea Hanohano';

  @override
  String get goToHome => 'E hele i ka Home';

  @override
  String get goldenEngraved => 'Kālai Gula';

  @override
  String get greenJade => 'Iāde ʻŌmaʻomaʻo';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Wiekanama';

  @override
  String get haptic => 'Haʻalulu';

  @override
  String get hasanatHub => 'Kikowaena Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Home';

  @override
  String get howYourDataIsHandled =>
      'Ke ʻano o ka mālama ʻia ʻana o kāu ʻikepili';

  @override
  String get iSeekForgivenessFromAllah =>
      'Ke noi nei au i ke kala mai iā Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Ke ʻimi nei au i ka puʻuhonua iā Allah mai iā Satana i hōʻino ʻia';

  @override
  String get immediateAlerts => 'Nā hoʻolaha koke';

  @override
  String get inTheNameOfAllah => 'Ma ka inoa o Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'No Allah nō kākou, a iā Ia kākou e hoʻi ai';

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
  String get keepAdhanAlarmsReliable =>
      'E mālama i ka hilinaʻi o nā hoʻāla adhan';

  @override
  String get keepItUpYouReDoingGreat => 'E hoʻomau! Ke hana maikaʻi nei ʻoe.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'E hilinaʻi mau ʻia nā kāhea pule ʻoiai ua pani ʻia ka polokalamu.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'ʻŌlelo';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => 'Nā Lā 7 i Hala';

  @override
  String get later => 'MA HOPE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'E hoʻomaka kāua i kou huakaʻi nani me ka Korana.';

  @override
  String get letSPersonalizeYourExperience => 'E hoʻokūikawā kāua\ni kou ʻike';

  @override
  String get light => 'Mālamalama';

  @override
  String get lightMode => 'ʻAno Mālamalama';

  @override
  String get listenToOrReadAnyAyahToday =>
      'E hoʻolohe a heluhelu paha i kekahi Ayah i kēia lā';

  @override
  String get locating => 'Ke ʻimi nei i kahi...';

  @override
  String get location => 'Wahi';

  @override
  String get locationPermissionsAreDenied => 'Ua hōʻole ʻia nā ʻae wahi';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Ua hōʻole mau ʻia nā ʻae wahi.';

  @override
  String get locationServicesAreDisabled => 'Ua hoʻopau ʻia nā lawelawe wahi.';

  @override
  String get longestStreak => 'Kaʻina Lōʻihi Loa';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Ma hope paha';

  @override
  String get meccaSaudiArabia => 'Mecca, ʻAlapia Kaudi';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'E kuʻu Haku, e kala mai a e aloha mai';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'E kuʻu Haku, ke nele nei au i nā pōmaikaʻi āu e hoʻoiho mai ai';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'E kuʻu Haku, e hoʻonui mai i koʻu ʻike';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'E kuʻu Haku, e hoʻomaʻalahi a mai hoʻopaʻakikī';

  @override
  String get n => 'ʻĀ';

  @override
  String get nameOptional => 'Inoa (Koho)';

  @override
  String get next => 'Aʻe';

  @override
  String get nextDhikr => 'Dhikr aʻe';

  @override
  String get nextPrayer => 'PULE AʻE';

  @override
  String get night => 'PŌ';

  @override
  String get nightEmeraldInterface => 'Hiʻohiʻona ʻemelala pō';

  @override
  String get noBookmarksYet => 'ʻAʻohe māka heluhelu';

  @override
  String get noon => 'AWAKEA';

  @override
  String get north => 'ʻĀkau';

  @override
  String get northeast => 'ʻĀkau Hikina';

  @override
  String get northwest => 'ʻĀkau Komohana';

  @override
  String get notificationsAlarm => 'Nā Hoʻolaha a me ka Hoʻāla';

  @override
  String get notificationsForPrayerTimes => 'Nā hoʻolaha no nā manawa pule';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'E Allah, e hoʻouna i nā pōmaikaʻi ma luna o Muhammad';

  @override
  String get oEverLivingOSustainer => 'E ka Mea Ola Mau, e ka Mea Mālama';

  @override
  String get openAutoStart => 'WEHE I KA HOʻOMAKA AKOMAI';

  @override
  String get optimizeAdhanPerformance => 'Hoʻomaikaʻi i ka Hana Adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'E ko mākou Haku, e hāʻawi mai i ka maikaʻi iā mākou ma kēia ao';

  @override
  String get page => 'ʻAOʻAO';

  @override
  String get pearl => 'Momi';

  @override
  String get personalizeYourAdhanNotifications =>
      'E hoʻokūikawā i kāu mau hoʻolaha Adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Ka hoʻomaikaʻi iā Allah, ka Haku o nā ao';

  @override
  String get prayerAlarms => 'Nā Hoʻāla Pule';

  @override
  String get prayerSchedule => 'Papa Manawa Pule';

  @override
  String get prayerTimeNotifications => 'Nā hoʻolaha manawa pule';

  @override
  String get prayerTimesAreLoading => 'Ke hoʻouka ʻia nei nā manawa pule';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Nā Manawa Pule, ka Qibla, ka heluhelu Korana, a me ka Tasbih i loko o kahi hoa hoʻokahi no kēlā me kēia lā.';

  @override
  String get prayerQuranQibla => 'PULE • KORANA • QIBLA';

  @override
  String get premiumThemes => 'Nā Kumuhana Premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Ke hoʻomākaukau nei i kou huakaʻi ʻuhane...';

  @override
  String get previousDhikr => 'Dhikr mua';

  @override
  String get privacyChoices => 'Nā koho pilikino';

  @override
  String get privacyPolicy => 'Kulekele Pilikino';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Mea ʻImi Qibla';

  @override
  String get qiblaMap => 'Palapala ʻĀina Qibla';

  @override
  String get quran => 'Korana';

  @override
  String get quranPlayback => 'Hoʻokani Korana';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Lawe mai ʻo Quran Pro i nā Manawa Pule, ka Qibla, ka heluhelu Korana, a me ka Tasbih i loko o kahi hoa maʻalahi no kēlā me kēia lā.';

  @override
  String get quranProPreferences => 'Nā koho punahele Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Mālama ʻo Quran Pro i nā koho hoʻomaka a me ka holomua ma kēia mea hana wale nō. Hiki ke hoʻohana ʻia ka ʻikepili no ka hoʻomaikaʻi ʻana i ke kūpaʻa a me ka maikaʻi.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Mālama ʻo Quran Pro i kou holomua Tasbih ma kēia mea hana wale nō. Hiki ke hoʻohana ʻia ka ʻikepili no ka hoʻomaikaʻi ʻana i ke kūpaʻa a me ka maikaʻi o ka polokalamu.';

  @override
  String get quranRecitation => 'Heluhelu Leo Korana';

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
  String get rateApp => 'E loiloi i ka polokalamu';

  @override
  String get rateQuranPro => 'E loiloi iā Quran Pro';

  @override
  String get readListen => 'Heluhelu & Hoʻolohe';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'E heluhelu i ka Korana me nā heluhelu leo nani.';

  @override
  String get recent => 'Hou';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Paipai ʻia no Xiaomi, Oppo, Vivo a me Huawei';

  @override
  String get redCarnelian => 'Kaneliana ʻUlaʻula';

  @override
  String get remindMeAt => 'E Hoʻomanaʻo Mai Ma';

  @override
  String get removeAds => 'Wehe i nā Hoʻolaha';

  @override
  String get requestingLocationPermission => 'Ke noi nei i ka ʻae wahi...';

  @override
  String get reset => 'Hoʻonohonoho Hou';

  @override
  String get retry => 'Hoʻāʻo Hou';

  @override
  String get returnToCompass => 'Hoʻi i ke Panānā';

  @override
  String get s => 'He';

  @override
  String get save => 'Mālama';

  @override
  String get saveGoal => 'Mālama Pahuhopu';

  @override
  String get searchSurahNumberArabic => 'E huli sura, helu, ʻAlapia...';

  @override
  String get searchSurah => 'E huli Sura...';

  @override
  String get selectLanguage => 'E Koho ʻŌlelo';

  @override
  String get selectTheThemeYouLike => 'E koho i ke kumuhana āu e makemake ai';

  @override
  String get selectYourBead => 'E Koho i Kāu Pōhaku Lei';

  @override
  String get shop => 'Hale Kūʻai';

  @override
  String get shopCustomization => 'Hale Kūʻai a me ka Hoʻokūikawā';

  @override
  String get sound => 'Leo';

  @override
  String get south => 'Hema';

  @override
  String get southeast => 'Hema Hikina';

  @override
  String get southwest => 'Hema Komohana';

  @override
  String get specialOccasionsAndMore => 'Nā hanana kūikawā a me nā mea hou aʻe';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'E hoʻopili ʻia ka loiloi hale kūʻai ke mākaukau ka papa inoa hoʻopuka.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'NAPOʻO O KA LĀ';

  @override
  String get supportQuranProOnTheStore =>
      'E kākoʻo iā Quran Pro ma ka hale kūʻai';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Nā Hoʻonohonoho Tasbih';

  @override
  String get tellUsWhatToImprove => 'E haʻi mai i ka mea e hoʻomaikaʻi ai';

  @override
  String get termsOfUse => 'Nā Kūlana Hoʻohana';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Mahalo no ka hoʻohana ʻana iā Quran Pro. E hoʻopili ʻia ka loiloi hale kūʻai ke mākaukau ka papa inoa hale kūʻai hoʻopuka.';

  @override
  String get thereIsNoDeityExceptAllah =>
      'ʻAʻohe akua ʻē aʻe, ʻo Allah wale nō';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'ʻAʻohe mana, ʻaʻohe ikaika, ma o Allah wale nō';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Kōkua kēia iā mākou e hoʻokūikawā i nā hoʻomanaʻo a e nānā i kou holomua.';

  @override
  String get tigerSEye => 'Maka Kika';

  @override
  String get today => 'I kēia lā';

  @override
  String get total => 'Huina';

  @override
  String get totalHasanat => 'HUINA HASANAT';

  @override
  String get trackProgress => 'Nānā i ka Holomua';

  @override
  String get trackYourReadingAndAchievements =>
      'E nānā i kāu heluhelu a me kāu mau hoʻokō.';

  @override
  String get tryAgain => 'E Hoʻāʻo Hou';

  @override
  String get undo => 'Hoʻihoʻi Hope';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'E wehe i nā kumuhana polokalamu a me nā hoʻokūikawā a pau';

  @override
  String get usageGuidelines => 'Nā alakaʻi hoʻohana';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'E hoʻohana mahalo iā Quran Pro no ka hoʻomana pilikino, ke aʻo ʻana, a me nā hana Islama o kēlā me kēia lā.';

  @override
  String get viewAll => 'Nānā i nā Mea a Pau';

  @override
  String get w => 'K';

  @override
  String get welcome => 'Aloha mai';

  @override
  String get west => 'Komohana';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Ua Mākaukau ʻOe!';

  @override
  String get yourProgress => 'Kou Holomua';

  @override
  String get continueLabel => 'Hoʻomau';

  @override
  String get amethyst => 'Pōhaku Poni';

  @override
  String get indonesian => 'ʻInidonesia';

  @override
  String get turkish => 'Tureke';

  @override
  String get vietnamese => 'Wiekanama';

  @override
  String get turquoise => 'Pōhaku Uliuli';

  @override
  String get wood => 'Lāʻau';

  @override
  String get left => 'koe';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'E hoʻomau i ka hoʻoulu ma kāu pale home.';

  @override
  String get settings => 'Nā hoʻonohonoho';

  @override
  String get rounds => 'Nā pōʻai';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Nā hoʻomanaʻo pule a me ke ʻalemela pale piha';

  @override
  String get holyMessage => 'Hoʻomanaʻo i kēlā me kēia lā';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Nā hoʻonohonoho app a pau ma kekahi wahi hoʻokahi';

  @override
  String get aboutQuranProDescription =>
      'Nā manawa pule, Qibla, heluhelu Quran a me Tasbih i hoa i kēlā me kēia lā.';

  @override
  String get feedbackDescription =>
      'E hoʻouna i kou manaʻo iā support@quranpro.app. Kōkua kāu mau manaʻo i ka hoʻomaikaʻi ʻana i ka Pule, Quran, Qibla a me Tasbih.';

  @override
  String get stopAudio => 'Hoʻōki i ke kani';

  @override
  String get previousAyah => 'Ayah ma mua';

  @override
  String get nextAyah => 'Ayah aʻe';

  @override
  String get reminderRing => 'Kani ke wehe ʻia';

  @override
  String get reminderVibrate => 'Haʻalulu wale nō';

  @override
  String get reminderSilent => 'Pio';

  @override
  String get darkMode => 'Ke ʻano ʻeleʻele';

  @override
  String get unlimited => 'Palena ʻole';

  @override
  String get skip => 'Lele';

  @override
  String get productUnavailableFriendly =>
      'ʻAʻole loaʻa kēia mea i kēia manawa. E ʻoluʻolu e hoʻāʻo hou ma hope.';

  @override
  String get restorePurchases => 'Hoʻihoʻi i nā kūʻai';

  @override
  String get calibratingCompass =>
      'Ke hoʻoponopono nei… e neʻe i kāu kelepona ma ke ʻano 8';

  @override
  String get estimatedLocation => 'Wahi i manaʻo ʻia';

  @override
  String get exploreMore => 'Ala ʻimi';

  @override
  String get dailyToolkit => 'Nā mea hana Islam o kēlā me kēia lā';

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
  String get namesOfAllah => '99 inoa o Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'E ʻimi i nā inoa a i ʻole nā manaʻo';

  @override
  String get noNamesFound => 'ʻAʻohe inoa i loaʻa';

  @override
  String get islamicCalendar => 'Kālena ʻIslam';

  @override
  String get hijriCalendarSubtitle => 'Nā lā Hijri a me nā hanana ʻIslam';

  @override
  String get upcomingIslamicEvents => 'Nā hanana e hiki mai ana';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I loko o $count lā',
      one: 'Āpōpō',
      zero: 'I kēia lā',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Makahiki Hou ʻIslam';

  @override
  String get eventAshura => 'Lā ʻAshura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra a me Mi\'raj';

  @override
  String get eventMidShaban => 'Waena o Sha\'ban';

  @override
  String get eventRamadanStart => 'Ka hoʻomaka ʻana o Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Lā ʻArafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Helu ʻia nā lā Hijri (Umm al-Qura) a hiki ke ʻokoʻa ma ka lā hoʻokahi mai kāu nānā mahina kūloko.';

  @override
  String get calendarHijri => 'Hijri';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get holyMessageText1 =>
      'ʻO ka poʻe maikaʻi loa ma waena o ʻoukou, ʻo ia ka poʻe i maikaʻi ko lākou ʻano a me ko lākou naʻau. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'ʻAʻole nānā mai ʻo Allah i ko ʻoukou ʻano a me ko ʻoukou waiwai, akā nānā mai ʻo ia i ko ʻoukou naʻau a me ko ʻoukou hana. (Muslim)';

  @override
  String get holyMessageText3 =>
      'ʻO nā hana punahele loa iā Allah, ʻo ia nā hana mau loa, inā he liʻiliʻi nō. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'ʻO ka lokomaikaʻi he hōʻailona o ka manaʻoʻiʻo, a ʻo ka mea lokomaikaʻi ʻole, ʻaʻohe āna manaʻoʻiʻo. (Muslim)';

  @override
  String get holyMessageText5 =>
      'E ʻōlelo i ka ʻōlelo maikaʻi a i ʻole e noho mālie. (Bukhari)';

  @override
  String get aboutTagline =>
      'Kou hoa i kēlā me kēia lā no ka pule, ke Quran a me ka hoʻomanaʻo ʻana iā Allah.';

  @override
  String get aboutFeaturesTitle => 'Ka mea i loko';

  @override
  String get aboutFeaturePrayerTitle => 'Nā manawa pule a me ka Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Nā manawa pololei no kou wahi, me nā ʻalemela Adhan pale piha.';

  @override
  String get aboutFeatureQiblaTitle => 'Ke kuhikuhi Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'He pahu kuhikuhi e kuhikuhi ana i ka Kaaba ma nā wahi a pau.';

  @override
  String get aboutFeatureQuranTitle => 'E heluhelu i ke Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Nā surah 114 a pau, me nā hōʻailona e hoʻomaka hou ai ma kahi āu i waiho ai.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih kikohoʻe';

  @override
  String get aboutFeatureTasbihBody =>
      'E helu i kāu dhikr me ke kaomi hoʻokahi.';

  @override
  String get aboutFeatureNamesTitle => '99 inoa a me ke kālena ʻIslam';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, nā lā Hijri a me nā lā hoʻomaha ʻIslam.';

  @override
  String get aboutFeatureReminderTitle =>
      'Nā hoʻomanaʻo i kēlā me kēia lā a me nā kaʻina';

  @override
  String get aboutFeatureReminderBody =>
      'He hadith i kēlā me kēia lā a me nā kaʻina e kōkua ai iā ʻoe e mau.';

  @override
  String get prayerTracker => 'Mea hahai pule';

  @override
  String get prayerTrackerSubtitle => 'E hōʻailona i nā pule i hana ʻia';

  @override
  String prayedToday(int count) {
    return '$count/5 pule i kēia lā';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'E hōʻailona iā $prayer he pule i hana ʻia';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'ʻAʻole i hoʻomaka ʻo $prayer';
  }

  @override
  String get tapTimelineToMark => 'Kaomi i ka manawa pule e kaha ai';

  @override
  String prayedHasanat(String prayer) {
    return 'Ua hōʻailona ʻia ʻo $prayer he pule i hana ʻia (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaʻina $count lā',
      one: 'Kaʻina 1 lā',
      zero: 'ʻAʻohe kaʻina',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Hoʻopau ʻia';

  @override
  String get totalPrayersLogged => 'Nā pule i kākau ʻia';

  @override
  String get todayPrayers => 'I kēia lā';

  @override
  String get fullDayStreakHint =>
      'Helu ke kaʻina i nā lā i hōʻailona ʻia ai nā pule ʻelima a pau.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'E nānā loa i kāu hoʻomana, me ka ʻole o nā hoʻolaha.';

  @override
  String get paywallChoosePlan => 'Koho i kāu hoʻolālā';

  @override
  String paywallContinue(String price) {
    return 'Hoʻomau · $price';
  }

  @override
  String get paywallOneTimeNote => 'Uku hoʻokahi. ʻAʻole he kau inoa.';

  @override
  String get paywallBenefitNoAds => 'ʻAʻohe hoʻolaha ma kekahi pale';

  @override
  String get paywallBenefitFocus =>
      'E heluhelu i ke Quran a pule me ka ʻole o ke keʻakeʻa';

  @override
  String get paywallBenefitLifetime => 'E uku hoʻokahi, e mālama mau loa';

  @override
  String get paywallBenefitSupport =>
      'E kākoʻo i nā hōʻano hou e hiki mai ana o Quran Pro';

  @override
  String get paywallLifetime => 'Ola holoʻokoʻa';

  @override
  String get periodModeTitle => 'Ke ʻano mahina';

  @override
  String get periodModeOff =>
      'E hoʻomaha i ka hahai ma nā lā āu i pule ʻole ai. Mālama ʻia kāu kaʻina.';

  @override
  String periodModeOn(String date) {
    return 'Wehe ʻia mai $date. ʻAʻole uhaʻi kēia mau lā i kāu kaʻina.';
  }

  @override
  String get periodExcusedDay => 'Hoʻokuʻu ʻia';

  @override
  String get periodLongPressHint =>
      'E kaomi lōʻihi i ka lā e hōʻailona ai he lā hoʻokuʻu.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'He Pōʻalima ʻeono kēia: e hoʻomākaukau no Jumu\'ah a heluhelu i Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Hoʻomanaʻo Pōʻalima ʻEono';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah a me Surah Al-Kahf, Pōʻalima ʻEono 10:00';

  @override
  String get azkarMorning => 'Azkar kakahiaka';

  @override
  String get azkarEvening => 'Azkar ahiahi';

  @override
  String get azkarMorningReminderBody =>
      'E hoʻomaka i kou lā me ka hoʻomanaʻo kakahiaka.';

  @override
  String get azkarEveningReminderBody => 'Ka manawa no ka hoʻomanaʻo ahiahi.';

  @override
  String get azkarReminderSetting => 'Nā hoʻomanaʻo Azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Kakahiaka 7:00 a me ahiahi 17:00';

  @override
  String get islamicRemindersChannel => 'Nā hoʻomanaʻo ʻIslam';

  @override
  String get addHomeWidget => 'Hoʻohui i widget i ka pale home';

  @override
  String get addHomeWidgetSubtitle =>
      'Ka pule aʻe a me ka helu hope ma ka nānā hoʻokahi';

  @override
  String get addHomeWidgetUnsupported =>
      'ʻAʻole hiki i kāu launcher ke hoʻohui i nā widget mai ka app. E kaomi lōʻihi i ka pale home, wehe i Widgets a koho iā Quran Pro.';

  @override
  String get countdownNotification => 'Helu hope ma nā hoʻolaha';

  @override
  String get countdownNotificationSubtitle =>
      'E mālama i ka pule aʻe a me ka manawa i koe ma ke kaha hoʻolaha';

  @override
  String get azkarTitle => 'Duas a me Azkar';

  @override
  String get azkarSubtitle => 'Hoʻomanaʻo i kēlā me kēia lā mai Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return 'Hana hou $count×';
  }

  @override
  String get azkarTapToCount => 'E kaomi i ke kāleka e helu';

  @override
  String get azkarDone => 'Pau';

  @override
  String get azkarAllDone => 'Pau nā mea a pau. Na Allah e ʻae mai iā ʻoe.';

  @override
  String get azkarReset => 'Hoʻomaka hou';

  @override
  String azkarSource(String source) {
    return 'Kumu: $source';
  }

  @override
  String get azkarCatMorning => 'Kakahiaka';

  @override
  String get azkarCatEvening => 'Ahiahi';

  @override
  String get azkarCatAfterPrayer => 'Ma hope o ka pule';

  @override
  String get azkarCatSleep => 'Ma mua o ka moe';

  @override
  String get azkarCatWaking => 'I ke ala ʻana';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Hale pule Muslim';

  @override
  String get azkarCatHome => 'Ka haʻalele a me ke komo i ka home';

  @override
  String get azkarCatFood => 'Ka ʻai ʻana';

  @override
  String get azkarCatTravel => 'Ka huakaʻi';

  @override
  String get azkarCatDistress => 'Ka hopohopo a me ka pōpilikia';

  @override
  String get azkarCatForgiveness => 'Ke noi i ke kala ʻia';

  @override
  String get azkarCatPraise => 'Ka hoʻonani iā Allah';

  @override
  String get widgetPromptTitle => 'Nā manawa pule ma kāu pale home';

  @override
  String get widgetPromptBody =>
      'E nānā i ka pule aʻe a me ka helu hope ola me ka wehe ʻole i ka app.';

  @override
  String get widgetPromptAdd => 'Hoʻohui i ka widget';

  @override
  String get widgetPromptLater => 'Ma hope paha';

  @override
  String get khatmTitle => 'Mea hoʻolālā Khatm';

  @override
  String get khatmSubtitle => 'E hoʻopau i ke Quran holoʻokoʻa ma ka manawa';

  @override
  String get khatmChoosePlan => 'E hoʻopau i ke Quran i loko o';

  @override
  String khatmDays(int days) {
    return '$days lā';
  }

  @override
  String get khatmStart => 'Hoʻomaka i ka hoʻolālā';

  @override
  String get khatmToday => 'Heluhelu o kēia lā';

  @override
  String khatmPages(int from, int to) {
    return 'Nā ʻaoʻao $from – $to';
  }

  @override
  String get khatmMarkDone => 'Ua heluhelu au i ka hapa o kēia lā';

  @override
  String get khatmTodayDone => 'Pau ka hapa o kēia lā';

  @override
  String khatmProgress(int page) {
    return '$page / 604 ʻaoʻao';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days lā i koe';
  }

  @override
  String get khatmCurrentPage => 'Nā ʻaoʻao i heluhelu ʻia';

  @override
  String get khatmFinished => 'Ua hoʻopau ʻoe i ke Quran! Na Allah e ʻae mai.';

  @override
  String get khatmStartAgain => 'Hoʻomaka i Khatm hou';

  @override
  String khatmCompleted(int count) {
    return 'Nā Khatm i hoʻopau ʻia: $count';
  }

  @override
  String get khatmChangePlan => 'Hoʻololi i ka hoʻolālā';

  @override
  String get qadaTitle => 'Nā pule Qada';

  @override
  String get qadaSubtitle => 'E hahai i nā pule i hala no ka hoʻokō hou';

  @override
  String qadaOwedTotal(int count) {
    return '$count pule e hoʻokō hou ʻia';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count i hoʻokō hou ʻia';
  }

  @override
  String get qadaMakeUp => 'Hoʻokahi i hoʻokō hou ʻia';

  @override
  String get qadaEstimate => 'Hoʻohui i nā lā i hala';

  @override
  String get qadaEstimateHint =>
      'Hoʻohui i hoʻokahi o kēlā me kēia pule i kēlā me kēia lā';

  @override
  String get qadaDaysField => 'Nā lā';

  @override
  String get qadaAdd => 'Hoʻohui';

  @override
  String khatmPerDay(int pages) {
    return 'Ma kahi o $pages ʻaoʻao i kēlā me kēia lā';
  }

  @override
  String get zakatTitle => 'Mea helu Zakat';

  @override
  String get zakatSubtitle => '2.5% o ka waiwai mālama ma luna o ka nisab';

  @override
  String get zakatAssets => 'Ka mea āu e loaʻa nei';

  @override
  String get zakatCash => 'Kālā a me nā koena panakō';

  @override
  String get zakatGoldGrams => 'Gula (gram)';

  @override
  String get zakatSilverGrams => 'Kālā ʻeleʻele (gram)';

  @override
  String get zakatInvestments => 'Nā hoʻopukapuka a me nā ukana kūʻai';

  @override
  String get zakatReceivables => 'Kālā i ʻaiʻē ʻia iā ʻoe';

  @override
  String get zakatDebts => 'Nā ʻaiʻē i pono ke uku i kēia manawa';

  @override
  String get zakatPrices => 'Nā kumukūʻai o kēia lā (no ka gram)';

  @override
  String get zakatGoldPrice => 'Kumukūʻai gula';

  @override
  String get zakatSilverPrice => 'Kumukūʻai kālā ʻeleʻele';

  @override
  String get zakatNisabBasis => 'Nisab ma muli o';

  @override
  String get zakatGoldNisab => 'Gula (85 g)';

  @override
  String get zakatSilverNisab => 'Kālā ʻeleʻele (595 g)';

  @override
  String get zakatNetWealth => 'Waiwai kau Zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat i pono';

  @override
  String get zakatBelowNisab => 'Ma lalo o ka nisab: ʻaʻohe Zakat i pono.';

  @override
  String get zakatNeedPrice =>
      'E hoʻokomo i ke kumukūʻai o ka gula a i ʻole ke kālā ʻeleʻele e helu i ka nisab.';

  @override
  String get zakatDisclaimer =>
      'Pono ka Zakat ma ka waiwai i mālama ʻia no ka makahiki mahina piha. No nā hihia kūikawā, e nīnau i kekahi kahuna aʻo.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar a me kāu hoʻokē ʻai';

  @override
  String ramadanDaysUntil(int days) {
    return '$days lā a hiki i Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Lā $day o Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Pau ka Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'A hiki i ka Iftar';

  @override
  String get ramadanUntilSuhoor => 'A hiki i ka pau ʻana o ka Suhoor';

  @override
  String get ramadanFastLog => 'Kaʻu hoʻokē ʻai';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total lā hoʻokē ʻai';
  }

  @override
  String get ramadanFastHint =>
      'E kaomi i ka lā e hōʻailona ai he lā hoʻokē ʻai.';

  @override
  String get ramadanSuhoorReminder => 'Hoʻomanaʻo Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      '45 minuke ma mua o Fajr, i loko o Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Ka manawa no Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Ma $time ʻo Fajr. E ʻai a inu ma mua o ia manawa.';
  }

  @override
  String get ramadanNeedLocation => 'Pono nā manawa pule no Suhoor a me Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua i ka Iftar';

  @override
  String get azkarCatIftar => 'Ka haki ʻana i ka hoʻokē ʻai';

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
  String get verseOfTheDay => 'Ayah o kēia lā';

  @override
  String get shortcutsNow => 'I kēia manawa';

  @override
  String get shortcutKhatmToday => 'Heluhelu Quran o kēia lā';

  @override
  String get shortcutStartKhatm => 'Hoʻolālā i Khatm';

  @override
  String get hifzTitle => 'Hoʻopaʻa i ka manaʻo';

  @override
  String get hifzSubtitle => 'E hana hou i nā ayah a paʻa i loko o ka noʻonoʻo';

  @override
  String hifzRange(int from, int to) {
    return 'Nā Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Hana hou i kēlā me kēia ayah';

  @override
  String get hifzRounds => 'Hana hou i ka laulā holoʻokoʻa';

  @override
  String get hifzEndless => 'A hoʻōki au';

  @override
  String get hifzHideText => 'Hūnā i ka kikokikona ʻAlapia';

  @override
  String get hifzHideTextHint => 'E kaomi i ka ayah e hoʻāʻo iā ʻoe iho';

  @override
  String get hifzStart => 'Hoʻomaka e hoʻopaʻa';

  @override
  String get hifzStop => 'Hoʻōki';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · $rep/$reps · pōʻai $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Alakaʻi Wudu a me Salah';

  @override
  String get guideSubtitle => 'Kaʻahele ma kaʻahele';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Hahai i ka hana Sunni maʻamau. ʻOkoʻa kekahi mau kikoʻī ma waena o nā kula; e hahai i ka mea i aʻo ʻia iā ʻoe.';

  @override
  String guideStep(int n) {
    return 'Kaʻina $n';
  }

  @override
  String get wudu1T => 'Manaʻo a me Bismillah';

  @override
  String get wudu1B =>
      'E manaʻo i loko o kou naʻau e hana i ka wudu, a laila e ʻōlelo i Bismillah.';

  @override
  String get wudu2T => 'E holoi i nā lima';

  @override
  String get wudu2B =>
      'E holoi i nā lima ʻelua a hiki i ka ʻauwae lima ʻekolu manawa, a ma waena o nā manamana lima pū kekahi.';

  @override
  String get wudu3T => 'E holoi i ka waha';

  @override
  String get wudu3B =>
      'E lawe i ka wai i loko o ka waha, e wili a kuha aku, ʻekolu manawa.';

  @override
  String get wudu4T => 'E holoi i ka ihu';

  @override
  String get wudu4B =>
      'E hanu i ka wai i loko o ka ihu me ka lima ʻākau a puhi aku me ka lima hema, ʻekolu manawa.';

  @override
  String get wudu5T => 'E holoi i ka maka';

  @override
  String get wudu5B =>
      'E holoi i ka maka holoʻokoʻa, mai ka laina lauoho a hiki i ka ʻauwae a mai ka pepeiao a i ka pepeiao, ʻekolu manawa.';

  @override
  String get wudu6T => 'E holoi i nā ʻūlili lima';

  @override
  String get wudu6B =>
      'E holoi i ka lima ʻākau mai nā manamana lima a hiki i ka ʻatioʻu me ia pū ʻekolu manawa, a laila ka hema.';

  @override
  String get wudu7T => 'E hamo i ke poʻo';

  @override
  String get wudu7B =>
      'Me nā lima pulu, e hamo i ke poʻo mai mua a hope a hoʻi hou, hoʻokahi manawa.';

  @override
  String get wudu8T => 'E hamo i nā pepeiao';

  @override
  String get wudu8B =>
      'E hamo i loko o nā pepeiao me nā manamana kuhikuhi a me ke kua me nā manamana ʻomaʻomaʻo nui, hoʻokahi manawa.';

  @override
  String get wudu9T => 'E holoi i nā wāwae';

  @override
  String get wudu9B =>
      'E holoi i ka wāwae ʻākau a hiki i ke kuʻekuʻe me ia pū ʻekolu manawa, a ma waena o nā manamana wāwae pū, a laila ka hema.';

  @override
  String get wudu10T => 'Dua ma hope o ka wudu';

  @override
  String get wudu10B => 'E hōʻike a noi iā Allah e hoʻomaʻemaʻe iā ʻoe.';

  @override
  String get salah1T => 'E kū i ka Qibla';

  @override
  String get salah1B =>
      'E kū e nānā i ka Qibla me ka wudu a manaʻo i loko o kou naʻau no ka pule.';

  @override
  String get salah2T => 'Takbir hoʻomaka';

  @override
  String get salah2B =>
      'E hoʻokiʻekiʻe i kou mau lima a ʻōlelo i Allahu Akbar e hoʻomaka ai.';

  @override
  String get salah3T => 'Kū a heluhelu';

  @override
  String get salah3B =>
      'E kau i ka lima ʻākau ma luna o ka hema. E heluhelu iā Surah Al-Fatiha, a laila he surah ʻē aʻe a i ʻole kekahi mau ayah.';

  @override
  String get salah4T => 'Kūlou (rukoo)';

  @override
  String get salah4B =>
      'E ʻōlelo i Allahu Akbar a kūlou me ke kua pololei a me nā lima ma nā kuli.';

  @override
  String get salah5T => 'Ka hoʻi ʻana i luna mai ka rukoo';

  @override
  String get salah5B =>
      'E kū i luna me ka ʻōlelo ʻana i ka ʻōlelo mua, a laila ka lua i ka wā e kū pololei ai.';

  @override
  String get salah6T => 'Kūlou haʻahaʻa (sujood)';

  @override
  String get salah6B =>
      'E ʻōlelo i Allahu Akbar a kūlou haʻahaʻa ma ka lae a me ka ihu, nā alanui lima ʻelua, nā kuli ʻelua a me nā manamana wāwae.';

  @override
  String get salah7T => 'Noho ma waena o nā sujood';

  @override
  String get salah7B =>
      'E ʻōlelo i Allahu Akbar, e noho pōkole, a laila e hana i ka sujood lua ma ke ʻano like. Pau ka rak\'ah hoʻokahi.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Ma hope o kēlā me kēia rak\'ah lua, e noho a heluhelu i ka tashahhud.';

  @override
  String get salah9T => 'Nā pōmaikaʻi no ke Kāula';

  @override
  String get salah9B =>
      'Ma ka noho hope loa, ma hope o ka tashahhud, e hoʻouna i nā pōmaikaʻi i ke Kāula ﷺ.';

  @override
  String get salah10T => 'Salam hoʻopau';

  @override
  String get salah10B =>
      'E huli i kou maka i ka ʻākau a laila i ka hema, me ka ʻōlelo ʻana i As-salamu alaykum wa rahmatullah i kēlā me kēia manawa.';

  @override
  String get salahRakahs =>
      'Nā rak\'ah koi ʻia: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return 'Hoʻokō ʻia ka $prayer';
  }

  @override
  String get prayerDoneAccept => 'Na Allah e ʻae mai i kāu pule';

  @override
  String prayerDoneToday(int count) {
    return 'I kēia lā: $count/5 pule';
  }

  @override
  String get prayerDoneAllFive => 'Ua pau nā pule ʻelima i kēia lā!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Hoʻomau';

  @override
  String get prayerDoneDouble => 'x2 · Nānā i kahi hoʻolaha';

  @override
  String get prayerDoneDoubled => 'Ua hoʻonui ʻia!';

  @override
  String get alarmStop => 'HOʻOPAU';

  @override
  String get alarmSwipeHint => 'Kaha i luna a i lalo e hoʻōki';

  @override
  String get alarmOpenApp => 'Wehe i ka polokalamu';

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
  String get splashAdsNotice => 'Aia paha nā hoʻolaha ma kēia hana';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Ma hope o $fajr a ma hope o $asr';
  }

  @override
  String get azkarDoneToday => 'Pau i kēia lā';

  @override
  String get skinsTitle => 'Nā Ākea';

  @override
  String get skinsSettingsSubtitle => 'Nā ākea polokalamu a me nā lei tasbih';

  @override
  String get skinsTabApp => 'Ākea polokalamu';

  @override
  String get skinsTabBeads => 'Nā lei tasbih';

  @override
  String get skinEmerald => 'Emerala';

  @override
  String get skinEmeraldDesc => 'Emerala hohonu me ke kula mālie';

  @override
  String get skinDesert => 'Pō Kakahiaka o ka Wao Kele';

  @override
  String get skinDesertDesc => 'One wela, ālohilohi ʻamapala, nā puʻu one';

  @override
  String get skinMedina => 'Pō o Medina';

  @override
  String get skinMedinaDesc => 'Indigo pō waena, mahina hoʻokahi a me nā hōkū';

  @override
  String get skinAndalus => 'Rubi o Andalus';

  @override
  String get skinAndalusDesc =>
      'Burgundy a me ke kula ʻulaʻula ma lalo o nā ʻaʻa wāwae lio';

  @override
  String get skinIsfahan => 'Nā Kile o Isfahan';

  @override
  String get skinIsfahanDesc => 'Kile turquoise me nā hōkū ʻewalu kihi';

  @override
  String get skinAmethyst => 'Amethyst';

  @override
  String get skinAmethystDesc => 'Pō poni me nā pōʻai hoʻopili';

  @override
  String get skinOnyxGold => 'Onyx a me ke Kula';

  @override
  String get skinOnyxGoldDesc => 'ʻEleʻele loa, pā kula maʻemaʻe a me ka puka';

  @override
  String get skinRamadan => 'Pō Ramadan';

  @override
  String get skinRamadanDesc =>
      'Polū aliʻi, nā kukui kula, nā dome a me ka mahina';

  @override
  String get beadWood => 'Agarwood';

  @override
  String get beadJade => 'Jade ʻōmaʻomaʻo';

  @override
  String get beadOnyx => 'Onyx ʻeleʻele';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Carnelian ʻulaʻula';

  @override
  String get beadPearl => 'Momi';

  @override
  String get beadAmethyst => 'Amethyst';

  @override
  String get beadTurquoise => 'Turquoise';

  @override
  String get beadTigersEye => 'Maka o ka Tiger';

  @override
  String get beadGolden => 'Filigree kula';

  @override
  String get skinInUse => 'Ke hoʻohana ʻia nei';

  @override
  String get skinApply => 'Hoʻohana';

  @override
  String get skinFree => 'Manuahi';

  @override
  String get skinLocked => 'Paʻa';

  @override
  String skinUnlockHasanat(String count) {
    return 'Hōʻea i $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Hōʻea i $count dhikr';
  }

  @override
  String get skinWatchAd => 'Nānā i kahi hoʻolaha: hoʻāʻo no 3 lā';

  @override
  String get skinPremiumOnly => 'Premium wale nō';

  @override
  String get skinGetPremium => 'Wehe mau loa me Premium';

  @override
  String get skinAdNotReady =>
      'ʻAʻole i mākaukau ka hoʻolaha. E hoʻāʻo hou ma hope iki.';

  @override
  String skinUnlockedToast(String name) {
    return 'Ua wehe ʻia ʻo $name!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Kāu Hasanat: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Kāu dhikr: $count';
  }

  @override
  String get skinChooseBeads => 'Koho i nā lei';

  @override
  String skinTrialLeft(String time) {
    return 'Hoʻāʻo · koe $time';
  }

  @override
  String skinTrialToast(String name) {
    return 'Ua wehe ʻia ʻo $name no 3 lā';
  }

  @override
  String get skinRamadanFreeHint => 'Manuahi i kēlā me kēia Ramadan';

  @override
  String get skinsTabFrames => 'Nā Puka';

  @override
  String get frameHint =>
      'Puka a puni ke poʻo inoa o ka surah. Manuahi nā mea a pau.';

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
  String get frameNone => 'Ka puka ʻole';

  @override
  String get frameCartouche => 'Cartouche';

  @override
  String get frameClassic => 'Kula kuʻuna';

  @override
  String get frameMihrab => 'ʻAʻa mihrab';

  @override
  String get frameOttoman => 'Ottoman';

  @override
  String get frameStar => 'Nā wēlau hōkū';

  @override
  String get frameVine => 'Ke ʻaʻa waina';

  @override
  String get frameBeads => 'Palena momi';

  @override
  String get frameRoyal => 'Lei aliʻi';

  @override
  String get notificationPermissionNeeded =>
      'E ʻae i nā hoʻomaopopo ma nā Hoʻonohonoho i loaʻa kēia hoʻomanaʻo.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Nā kumuhana a me nā pōhaku hou: e hoʻāʻo manuahi i nā mea a pau no 7 lā. Koe $time';
  }

  @override
  String get newBadge => 'HOU';

  @override
  String get iapSuccessTitle => 'Ua pau ke kūʻai ʻana';

  @override
  String iapSuccessBody(String product) {
    return '$product kou i kēia manawa. Mahalo no kou kākoʻo ʻana i ka polokalamu!';
  }

  @override
  String get iapRestoredTitle => 'Ua hoʻihoʻi ʻia ke kūʻai';

  @override
  String iapRestoredBody(String product) {
    return '$product ke hana hou nei ma kēia ʻenehana.';
  }

  @override
  String get iapFailedTitle => 'ʻAʻole i pau ke kūʻai ʻana';

  @override
  String get iapFailedBody =>
      'ʻAʻole i ʻauhau ʻia ʻoe. E nānā i kāu pilina a me ke ala uku, a laila e hoʻāʻo hou.';

  @override
  String get iapUnlockSkins =>
      'Ua wehe ʻia nā kumuhana a pau a me nā lei tasbih';

  @override
  String get iapChooseTheme => 'E koho i kumuhana';

  @override
  String get hifzGuide =>
      'Kaomi ma ʻaneʻi e hoʻopaʻanaʻau: hana hou i nā pauku a hūnā i ka huaʻōlelo e hoʻāʻo iā ʻoe iho';

  @override
  String get gotIt => 'Ua maopopo';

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
  String get alarmVibrateOnly => 'Haʻalulu wale nō no kēia pule';

  @override
  String get prayerAlertQuestion =>
      'Pehea e hoʻomaopopo ai nā manawa pule iā ʻoe?';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Hiki iā ʻoe ke hoʻololi i kēia no kēlā me kēia pule ma ka ʻaoʻao home.';

  @override
  String get inviteFriends => 'Kono i nā hoaaloha';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Loaʻa $points Helu i kēlā me kēia lā āu e kono ai';
  }

  @override
  String get inviteSheetTitle => 'Kono i nā hoaaloha, loaʻa nā Helu';

  @override
  String get inviteRewardYou => 'ʻO ʻoe, hoʻokahi manawa i ka lā';

  @override
  String get inviteRewardFriend => 'Kou hoaaloha, ke hoʻouka lākou';

  @override
  String get inviteDoneToday => 'Ua loaʻa i kēia lā, e hoʻi mai i ka lā ʻapōpō';

  @override
  String get inviteSheetBody =>
      'E kaʻana like iā Quran Pro i ʻole e hala kekahi pule o kou mau hoaaloha. Wehe nā Helu i nā kumuhana a me nā pōhaku Tasbih.';

  @override
  String get inviteShareButton => 'Kaʻana like i ka loulou kono';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Hoʻohana au iā Quran Pro no nā manawa pule me ka adhan, ka Qibla a me ka Korana. E hoʻouka me kaʻu loulou a loaʻa iā ʻoe nā Helu manuahi $points: $link';
  }

  @override
  String get inviteWelcomeTitle => 'He makana hoʻokipa mai kou hoaaloha';

  @override
  String get pointsTaskInvite => 'Kono i kahi hoaaloha';

  @override
  String get appNewsSetting => 'Nū hou polokalamu';

  @override
  String get appNewsSettingSubtitle =>
      'Nā hōʻano hou a me nā hoʻomanaʻo i kekahi manawa';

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
