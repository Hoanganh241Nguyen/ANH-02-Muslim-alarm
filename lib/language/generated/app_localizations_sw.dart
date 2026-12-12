// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get week => 'Wiki';

  @override
  String get month => 'Mwezi';

  @override
  String get lifetime => 'Maisha';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Pumzika kidogo kutoka kazini na utenge muda kwa ajili ya Allah.';

  @override
  String get prayerAlarmDefaultName => 'Swala';

  @override
  String productUnavailable(Object id) {
    return 'Bidhaa $id haipatikani kwa ununuzi.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Ununuzi wa $productId umefanikiwa!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Ununuzi wa $productId umerejeshwa!';
  }

  @override
  String daysCount(Object count) {
    return 'Siku $count';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'INAYOFUATA: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Umbali hadi Makka: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Nikumbushe baada ya dakika $minutes';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Ni wakati wa swala ya $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Mzunguko: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language imechaguliwa';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juzuu $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Ukurasa $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizbu $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Aya $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return 'Aya $count';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Aya Na.: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return 'Aya $current kati ya $total';
  }

  @override
  String get selectSurah => 'Chagua Sura';

  @override
  String get meccan => 'YA MAKKA';

  @override
  String get medinan => 'YA MADINA';

  @override
  String levelNumber(Object level) {
    return 'NGAZI $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Sura Al-Baqarah 2:238)';

  @override
  String get text1juz => 'Juzuu 1';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => 'kurasa 10';

  @override
  String get text100dhikr => 'Dhikri 100';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => 'kurasa 20';

  @override
  String get text28cclearsky => '28°C - Anga Safi';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => 'kurasa 5';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Kuhusu';

  @override
  String get aboutQuranPro => 'Kuhusu Quran Pro';

  @override
  String get activity => 'Shughuli';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Tangazo linapakia. Tafadhali jaribu tena hivi punde.';

  @override
  String get addCustomDhikr => 'Ongeza dhikri yako';

  @override
  String get addCustomDhikr2 => 'Ongeza Dhikri Yako';

  @override
  String get addDhikr => 'Ongeza Dhikri';

  @override
  String get adjustPosition => 'REKEBISHA NAFASI';

  @override
  String get afternoon => 'MCHANA';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'UMEELEKEA KIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Sifa zote njema ni za Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Vipengele vyote vya premium kwa bei ya punguzo';

  @override
  String get allInOneQuranApp => 'Programu kamili ya Qur\'ani';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah ananitosha; hakuna mungu ila Yeye';

  @override
  String get allahIsTheGreatest => 'Allah ni Mkuu kuliko wote';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Ruhusu idhini ya mahali au gusa jaribu tena ili kutumia ratiba mbadala.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Ruhusu arifa ili kupokea nyakati za swala na vikumbusho vya kila siku.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Ruhusu programu ifanye kazi chinichini';

  @override
  String get app => 'Programu';

  @override
  String get arabic => 'Kiarabu';

  @override
  String get asr => 'Alasiri';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Wastani';

  @override
  String get ayah => 'Aya';

  @override
  String get batteryOptimization => 'Uboreshaji wa Betri';

  @override
  String get beautifulWidgets => 'Wijeti Nzuri';

  @override
  String get bestValue => 'THAMANI BORA';

  @override
  String get blackOnyx => 'Oniksi Nyeusi';

  @override
  String get bookmarks => 'Alamisho';

  @override
  String get brightIvoryInterface => 'Muonekano angavu wa rangi ya pembe';

  @override
  String get calculatingDistance => 'Inakokotoa umbali...';

  @override
  String get calibrateYourDirection => 'Sawazisha mwelekeo wako';

  @override
  String get cancel => 'Ghairi';

  @override
  String get change => 'Badilisha';

  @override
  String get changeTasbihMode => 'Badilisha hali ya Tasbihi?';

  @override
  String get chooseDhikr => 'Chagua Dhikri';

  @override
  String get chooseDisplayLanguage => 'Chagua lugha ya kuonyesha';

  @override
  String get chooseTheme => 'Chagua Mandhari';

  @override
  String get chooseYourPreferredLanguage => 'Chagua lugha unayopendelea';

  @override
  String get clickOrSwipeToCount => 'Bofya au telezesha ili kuhesabu';

  @override
  String get close => 'Funga';

  @override
  String get closeCustomGoal => 'Funga lengo maalum';

  @override
  String get completeAtLeast33Dhikr => 'Kamilisha angalau dhikri 33';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Unganisha moyo wako na Qur\'ani Tukufu.';

  @override
  String get continueReading => 'Endelea Kusoma';

  @override
  String get countsPerRound => 'Hesabu kwa kila mzunguko';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Panga mkusanyiko wako kwa vito vya kiroho vilivyotengenezwa kwa ustadi.';

  @override
  String get current => 'SASA';

  @override
  String get current2 => 'Sasa';

  @override
  String get currentLocationToMecca => 'Mahali ulipo hadi Makka';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Maendeleo ya sasa yataanza upya kwa hali mpya.';

  @override
  String get currentStreak => 'Mfululizo wa Sasa';

  @override
  String get custom => 'Maalum';

  @override
  String get customDhikr => 'Dhikri maalum';

  @override
  String get customGoal => 'Lengo Maalum';

  @override
  String get customPrayerSounds => 'Sauti Maalum za Swala';

  @override
  String get dailyGoal => 'Lengo la Kila Siku';

  @override
  String get dailyQuests => 'Majukumu ya Kila Siku';

  @override
  String get dailyQuranReminder => 'Kikumbusho cha Qur\'ani cha kila siku';

  @override
  String get dailyReminders => 'Vikumbusho vya Kila Siku';

  @override
  String get dailyTasbih => 'Tasbihi ya Kila Siku';

  @override
  String get dark => 'Giza';

  @override
  String get dawn => 'ALFAJIRI';

  @override
  String get debug => 'Utatuzi';

  @override
  String get dhikr => 'Dhikri';

  @override
  String get dhikrActivity => 'Shughuli ya dhikri';

  @override
  String get dhuAlHijjah => 'Dhul-Hijjah';

  @override
  String get dhuAlQadah => 'Dhul-Qadah';

  @override
  String get dhuhr => 'Adhuhuri';

  @override
  String get direction => 'MWELEKEO';

  @override
  String get disableBatteryOptimization => 'Zima Uboreshaji wa Betri';

  @override
  String get disableOptimization => 'ZIMA UBORESHAJI';

  @override
  String get distance => 'UMBALI';

  @override
  String get e => 'E';

  @override
  String get eGHasbunallah => 'k.m. HasbunAllah';

  @override
  String get east => 'Mashariki';

  @override
  String get enableAutoStart => 'Washa Kuanza Kiotomatiki';

  @override
  String get enableNotifications => 'Washa Arifa';

  @override
  String get notificationsEnabled => 'Arifa zimewashwa';

  @override
  String get enableReminders => 'Washa Vikumbusho';

  @override
  String get english => 'Kiingereza';

  @override
  String get enterYourName => 'Weka jina lako';

  @override
  String get equipped => 'INATUMIKA';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Kila unachohitaji kwa matumizi bora ya Qur\'ani.';

  @override
  String get fajr => 'Alfajiri';

  @override
  String get feedback => 'Maoni';

  @override
  String get first => 'Kwanza';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Kwa matokeo sahihi zaidi, weka simu yako tambarare na mbali na vitu vyenye sumaku.';

  @override
  String get free => 'Bure';

  @override
  String get fullBundle => 'Kifurushi Kamili';

  @override
  String get getAnAdFreeExperienceForever =>
      'Pata matumizi bila matangazo milele';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Kumbushwa kusoma na kudumu kwa mfululizo.';

  @override
  String get getStarted => 'Anza';

  @override
  String get gloryAndPraiseBeToAllah =>
      'Ametakasika Allah na sifa zote ni Zake';

  @override
  String get gloryBeToAllah => 'Ametakasika Allah';

  @override
  String get gloryBeToAllahTheMagnificent => 'Ametakasika Allah, Mtukufu';

  @override
  String get goToHome => 'Nenda Mwanzo';

  @override
  String get goldenEngraved => 'Nakshi ya Dhahabu';

  @override
  String get greenJade => 'Jade ya Kijani';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Mtetemo';

  @override
  String get hasanatHub => 'Kituo cha Hasanati';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Mwanzo';

  @override
  String get howYourDataIsHandled => 'Jinsi data yako inavyoshughulikiwa';

  @override
  String get iSeekForgivenessFromAllah => 'Naomba msamaha kwa Allah';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Najikinga kwa Allah kutokana na shetani aliyelaaniwa';

  @override
  String get immediateAlerts => 'Arifa za papo hapo';

  @override
  String get inTheNameOfAllah => 'Kwa jina la Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Hakika sisi ni wa Allah na Kwake tutarejea';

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
  String get juz => 'JUZUU';

  @override
  String get juz2 => 'Juzuu';

  @override
  String get keepAdhanAlarmsReliable =>
      'Hakikisha kengele za adhana zinategemewa';

  @override
  String get keepItUpYouReDoingGreat => 'Endelea hivyo! Unafanya vizuri.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Hakikisha adhana zinasikika hata programu ikiwa imefungwa.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Lugha';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => 'Siku 7 Zilizopita';

  @override
  String get later => 'BAADAYE';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Tuanze safari yako nzuri pamoja na Qur\'ani.';

  @override
  String get letSPersonalizeYourExperience => 'Tubinafsishe\nmatumizi yako';

  @override
  String get light => 'Mwanga';

  @override
  String get lightMode => 'Hali ya Mwanga';

  @override
  String get listenToOrReadAnyAyahToday => 'Sikiliza au soma Aya yoyote leo';

  @override
  String get locating => 'Inatafuta mahali...';

  @override
  String get location => 'Mahali';

  @override
  String get locationPermissionsAreDenied => 'Idhini za mahali zimekataliwa';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Idhini za mahali zimekataliwa kabisa.';

  @override
  String get locationServicesAreDisabled => 'Huduma za mahali zimezimwa.';

  @override
  String get longestStreak => 'Mfululizo Mrefu Zaidi';

  @override
  String get maghrib => 'Magharibi';

  @override
  String get maybeLater => 'Labda baadaye';

  @override
  String get meccaSaudiArabia => 'Makka, Saudi Arabia';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Mola wangu, samehe na urehemu';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Mola wangu, mimi ni mhitaji wa kheri yoyote unayoniteremshia';

  @override
  String get myLordIncreaseMeInKnowledge => 'Mola wangu, nizidishie elimu';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Mola wangu, irahisishe wala usiifanye ngumu';

  @override
  String get n => 'N';

  @override
  String get nameOptional => 'Jina (Si lazima)';

  @override
  String get next => 'Ifuatayo';

  @override
  String get nextDhikr => 'Dhikri inayofuata';

  @override
  String get nextPrayer => 'SWALA INAYOFUATA';

  @override
  String get night => 'USIKU';

  @override
  String get nightEmeraldInterface => 'Muonekano wa zumaridi ya usiku';

  @override
  String get noBookmarksYet => 'Hakuna alamisho bado';

  @override
  String get noon => 'ADHUHURI';

  @override
  String get north => 'Kaskazini';

  @override
  String get northeast => 'Kaskazini Mashariki';

  @override
  String get northwest => 'Kaskazini Magharibi';

  @override
  String get notificationsAlarm => 'Arifa na Kengele';

  @override
  String get notificationsForPrayerTimes => 'Arifa za nyakati za swala';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Ee Allah, mteremshie rehema Muhammad';

  @override
  String get oEverLivingOSustainer =>
      'Ee Mwenye Kuishi Milele, Ee Msimamizi wa kila kitu';

  @override
  String get openAutoStart => 'FUNGUA KUANZA KIOTOMATIKI';

  @override
  String get optimizeAdhanPerformance => 'Boresha Utendaji wa Adhana';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Mola wetu, tupe wema katika dunia hii';

  @override
  String get page => 'UKURASA';

  @override
  String get pearl => 'Lulu';

  @override
  String get personalizeYourAdhanNotifications =>
      'Binafsisha arifa zako za Adhana';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Sifa njema ni za Allah, Mola wa walimwengu';

  @override
  String get prayerAlarms => 'Kengele za Swala';

  @override
  String get prayerSchedule => 'Ratiba ya Swala';

  @override
  String get prayerTimeNotifications => 'Arifa za nyakati za swala';

  @override
  String get prayerTimesAreLoading => 'Nyakati za swala zinapakia';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Nyakati za Swala, Kibla, kusoma Qur\'ani, na Tasbihi katika msaidizi mmoja wa kila siku.';

  @override
  String get prayerQuranQibla => 'SWALA • QUR\'ANI • KIBLA';

  @override
  String get premiumThemes => 'Mandhari za Premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Inaandaa safari yako ya kiroho...';

  @override
  String get previousDhikr => 'Dhikri iliyotangulia';

  @override
  String get privacyChoices => 'Chaguo za faragha';

  @override
  String get privacyPolicy => 'Sera ya Faragha';

  @override
  String get qibla => 'Kibla';

  @override
  String get qiblaFinder => 'Kitafuta Kibla';

  @override
  String get qiblaMap => 'Ramani ya Qibla';

  @override
  String get quran => 'Qur\'ani';

  @override
  String get quranPlayback => 'Usikilizaji wa Qur\'ani';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro inaleta Nyakati za Swala, Kibla, kusoma Qur\'ani, na Tasbihi katika msaidizi mmoja rahisi wa kila siku.';

  @override
  String get quranProPreferences => 'Mapendeleo ya Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro huhifadhi mapendeleo ya utangulizi na maendeleo katika kifaa hiki. Takwimu zinaweza kutumika kuboresha uthabiti na ubora.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro huhifadhi maendeleo yako ya Tasbihi katika kifaa hiki. Takwimu zinaweza kutumika kuboresha uthabiti wa programu na ubora wa bidhaa.';

  @override
  String get quranRecitation => 'Kisomo cha Qur\'ani';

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
  String get rateApp => 'Kadiria programu';

  @override
  String get rateQuranPro => 'Kadiria Quran Pro';

  @override
  String get readListen => 'Soma na Sikiliza';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Soma Qur\'ani kwa visomo vizuri.';

  @override
  String get recent => 'Za hivi karibuni';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Inapendekezwa kwa Xiaomi, Oppo, Vivo na Huawei';

  @override
  String get redCarnelian => 'Akiki Nyekundu';

  @override
  String get remindMeAt => 'Nikumbushe Saa';

  @override
  String get removeAds => 'Ondoa Matangazo';

  @override
  String get requestingLocationPermission => 'Inaomba idhini ya mahali...';

  @override
  String get reset => 'Anza upya';

  @override
  String get retry => 'Jaribu tena';

  @override
  String get returnToCompass => 'Rudi kwenye Dira';

  @override
  String get s => 'S';

  @override
  String get save => 'Hifadhi';

  @override
  String get saveGoal => 'Hifadhi Lengo';

  @override
  String get searchSurahNumberArabic => 'Tafuta sura, namba, Kiarabu...';

  @override
  String get searchSurah => 'Tafuta Sura...';

  @override
  String get selectLanguage => 'Chagua Lugha';

  @override
  String get selectTheThemeYouLike => 'Chagua mandhari unayopenda';

  @override
  String get selectYourBead => 'Chagua Ushanga Wako';

  @override
  String get shop => 'Duka';

  @override
  String get shopCustomization => 'Duka na Ubinafsishaji';

  @override
  String get sound => 'Sauti';

  @override
  String get south => 'Kusini';

  @override
  String get southeast => 'Kusini Mashariki';

  @override
  String get southwest => 'Kusini Magharibi';

  @override
  String get specialOccasionsAndMore => 'Matukio maalum na mengineyo';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Ukadiriaji wa duka utaunganishwa pindi orodha rasmi itakapokuwa tayari.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'MACHWEO';

  @override
  String get supportQuranProOnTheStore => 'Saidia Quran Pro dukani';

  @override
  String get surah => 'Sura';

  @override
  String get tasbih => 'Tasbihi';

  @override
  String get tasbihSettings => 'Mipangilio ya Tasbihi';

  @override
  String get tellUsWhatToImprove => 'Tuambie tuboreshe nini';

  @override
  String get termsOfUse => 'Masharti ya Matumizi';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Asante kwa kutumia Quran Pro. Ukadiriaji wa duka utaunganishwa pindi orodha rasmi ya duka itakapokuwa tayari.';

  @override
  String get thereIsNoDeityExceptAllah => 'Hakuna mungu ila Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Hakuna nguvu wala uwezo ila kwa Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Hii hutusaidia kubinafsisha vikumbusho na kufuatilia maendeleo yako.';

  @override
  String get tigerSEye => 'Jicho la Chui';

  @override
  String get today => 'Leo';

  @override
  String get total => 'Jumla';

  @override
  String get totalHasanat => 'JUMLA YA HASANATI';

  @override
  String get trackProgress => 'Fuatilia Maendeleo';

  @override
  String get trackYourReadingAndAchievements =>
      'Fuatilia usomaji na mafanikio yako.';

  @override
  String get tryAgain => 'Jaribu Tena';

  @override
  String get undo => 'Tendua';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Fungua mandhari zote na ubinafsishaji wa programu';

  @override
  String get usageGuidelines => 'Miongozo ya matumizi';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Tumia Quran Pro kwa heshima kwa ibada binafsi, kujifunza, na mazoea ya kila siku ya Kiislamu.';

  @override
  String get viewAll => 'Tazama Zote';

  @override
  String get w => 'W';

  @override
  String get welcome => 'Karibu';

  @override
  String get west => 'Magharibi';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Uko Tayari!';

  @override
  String get yourProgress => 'Maendeleo Yako';

  @override
  String get continueLabel => 'Endelea';

  @override
  String get amethyst => 'Amethisti';

  @override
  String get indonesian => 'Kiindonesia';

  @override
  String get turkish => 'Kituruki';

  @override
  String get vietnamese => 'Kivietnamu';

  @override
  String get turquoise => 'Feruzi';

  @override
  String get wood => 'Mbao';

  @override
  String get left => 'imebaki';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Endelea kutiwa moyo kwenye skrini yako ya mwanzo.';

  @override
  String get settings => 'Mipangilio';

  @override
  String get rounds => 'Mizunguko';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Vikumbusho vya swala na kengele ya skrini nzima';

  @override
  String get holyMessage => 'Ukumbusho wa Kila Siku';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace =>
      'Mipangilio yote ya programu mahali pamoja';

  @override
  String get aboutQuranProDescription =>
      'Nyakati za swala, Qibla, kusoma Quran na Tasbih katika msaidizi mmoja wa kila siku.';

  @override
  String get feedbackDescription =>
      'Tuma maoni kwa support@quranpro.app. Mapendekezo yako husaidia kuboresha Swala, Quran, Qibla na Tasbih.';

  @override
  String get stopAudio => 'Simamisha sauti';

  @override
  String get previousAyah => 'Aya iliyotangulia';

  @override
  String get nextAyah => 'Aya inayofuata';

  @override
  String get reminderRing => 'Sauti imewashwa';

  @override
  String get reminderVibrate => 'Mtetemo tu';

  @override
  String get reminderSilent => 'Imezimwa';

  @override
  String get darkMode => 'Hali ya giza';

  @override
  String get unlimited => 'Bila kikomo';

  @override
  String get skip => 'Ruka';

  @override
  String get productUnavailableFriendly =>
      'Bidhaa hii haipatikani kwa sasa. Tafadhali jaribu tena baadaye.';

  @override
  String get restorePurchases => 'Rejesha manunuzi';

  @override
  String get calibratingCompass =>
      'Inasawazisha… sogeza simu yako kwa umbo la 8';

  @override
  String get estimatedLocation => 'Mahali panapokadiriwa';

  @override
  String get exploreMore => 'Gundua';

  @override
  String get dailyToolkit => 'Zana za Kiislamu za kila siku';

  @override
  String get toolkitMore => 'Zaidi';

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
  String get namesOfAllah => 'Majina 99 ya Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Tafuta majina au maana';

  @override
  String get noNamesFound => 'Hakuna majina yaliyopatikana';

  @override
  String get islamicCalendar => 'Kalenda ya Kiislamu';

  @override
  String get hijriCalendarSubtitle => 'Tarehe za Hijri na matukio ya Kiislamu';

  @override
  String get upcomingIslamicEvents => 'Matukio yajayo';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Baada ya siku $count',
      one: 'Kesho',
      zero: 'Leo',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Mwaka Mpya wa Kiislamu';

  @override
  String get eventAshura => 'Siku ya Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra na Mi\'raj';

  @override
  String get eventMidShaban => 'Nusu ya Sha\'ban';

  @override
  String get eventRamadanStart => 'Mwanzo wa Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Siku ya Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Tarehe za Hijri zimekokotolewa (Umm al-Qura) na zinaweza kutofautiana kwa siku moja na uonaji wa mwezi wa eneo lako.';

  @override
  String get calendarHijri => 'Hijria';

  @override
  String get calendarGregorian => 'Gregori';

  @override
  String get holyMessageText1 =>
      'Walio bora miongoni mwenu ni wale wenye tabia na maadili mema zaidi. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah haangalii maumbo yenu wala mali zenu, bali anaangalia nyoyo zenu na vitendo vyenu. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Vitendo vipendwavyo zaidi na Allah ni vile vinavyodumu, hata vikiwa vidogo. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Upole ni alama ya imani, na asiye na upole hana imani. (Muslim)';

  @override
  String get holyMessageText5 => 'Sema neno jema au nyamaza. (Bukhari)';

  @override
  String get aboutTagline =>
      'Msaidizi wako wa kila siku wa swala, Quran na kumkumbuka Allah.';

  @override
  String get aboutFeaturesTitle => 'Kilichomo ndani';

  @override
  String get aboutFeaturePrayerTitle => 'Nyakati za swala na Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Nyakati sahihi kwa eneo lako, pamoja na kengele za Adhan za skrini nzima.';

  @override
  String get aboutFeatureQiblaTitle => 'Mwelekeo wa Qibla';

  @override
  String get aboutFeatureQiblaBody => 'Dira inayoelekeza Kaaba popote ulipo.';

  @override
  String get aboutFeatureQuranTitle => 'Soma Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Sura zote 114, zenye alama za kurasa ili uendelee ulipoishia.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih ya Kidijitali';

  @override
  String get aboutFeatureTasbihBody =>
      'Hesabu dhikr yako kwa kugusa mara moja.';

  @override
  String get aboutFeatureNamesTitle => 'Majina 99 na kalenda ya Kiislamu';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, tarehe za Hijri na sikukuu za Kiislamu.';

  @override
  String get aboutFeatureReminderTitle =>
      'Vikumbusho vya kila siku na mfululizo';

  @override
  String get aboutFeatureReminderBody =>
      'Hadith kila siku na mfululizo unaokusaidia kuendelea kwa uthabiti.';

  @override
  String get prayerTracker => 'Kifuatilia Swala';

  @override
  String get prayerTrackerSubtitle => 'Weka alama swala ukishaswali';

  @override
  String prayedToday(int count) {
    return 'Swala $count/5 leo';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Weka alama $prayer imeswaliwa';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer haijaingia bado';
  }

  @override
  String get tapTimelineToMark => 'Gusa wakati wa sala ili kuiwekea alama';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer imewekwa alama imeswaliwa (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mfululizo wa siku $count',
      one: 'Mfululizo wa siku 1',
      zero: 'Bado hakuna mfululizo',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Ukamilishaji';

  @override
  String get totalPrayersLogged => 'Swala zilizorekodiwa';

  @override
  String get todayPrayers => 'Leo';

  @override
  String get fullDayStreakHint =>
      'Mfululizo huhesabu siku ambazo swala zote tano zimewekwa alama.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Elekeza akili kikamilifu kwenye ibada yako, bila matangazo.';

  @override
  String get paywallChoosePlan => 'Chagua mpango wako';

  @override
  String paywallContinue(String price) {
    return 'Endelea · $price';
  }

  @override
  String get paywallOneTimeNote => 'Malipo ya mara moja. Si usajili.';

  @override
  String get paywallBenefitNoAds => 'Hakuna matangazo kwenye skrini yoyote';

  @override
  String get paywallBenefitFocus => 'Soma Quran na uswali bila usumbufu';

  @override
  String get paywallBenefitLifetime => 'Lipa mara moja, itumie milele';

  @override
  String get paywallBenefitSupport =>
      'Unga mkono masasisho yajayo ya Quran Pro';

  @override
  String get paywallLifetime => 'Maisha yote';

  @override
  String get periodModeTitle => 'Hali ya hedhi';

  @override
  String get periodModeOff =>
      'Simamisha ufuatiliaji siku ambazo huswali. Mfululizo wako unahifadhiwa.';

  @override
  String periodModeOn(String date) {
    return 'Imewashwa tangu $date. Siku hizi hazikatishi mfululizo wako.';
  }

  @override
  String get periodExcusedDay => 'Msamaha';

  @override
  String get periodLongPressHint =>
      'Bonyeza kwa muda tarehe ili kuiweka alama kuwa siku ya msamaha.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Ni Ijumaa: jiandae kwa Jumu\'ah na usome Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Kikumbusho cha Ijumaa';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah na Surah Al-Kahf, Ijumaa saa 10:00';

  @override
  String get azkarMorning => 'Azkar za asubuhi';

  @override
  String get azkarEvening => 'Azkar za jioni';

  @override
  String get azkarMorningReminderBody => 'Anza siku yako kwa dhikr ya asubuhi.';

  @override
  String get azkarEveningReminderBody => 'Ni wakati wa dhikr ya jioni.';

  @override
  String get azkarReminderSetting => 'Vikumbusho vya Azkar';

  @override
  String get azkarReminderSettingSubtitle =>
      'Asubuhi saa 7:00 na jioni saa 17:00';

  @override
  String get islamicRemindersChannel => 'Vikumbusho vya Kiislamu';

  @override
  String get addHomeWidget => 'Ongeza wijeti kwenye skrini ya mwanzo';

  @override
  String get addHomeWidgetSubtitle =>
      'Swala inayofuata na hesabu ya kurudi nyuma kwa muhtasari';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcher yako haiwezi kuongeza wijeti kutoka kwenye programu. Bonyeza kwa muda skrini ya mwanzo, fungua Wijeti na uchague Quran Pro.';

  @override
  String get countdownNotification => 'Hesabu ya kurudi nyuma kwenye arifa';

  @override
  String get countdownNotificationSubtitle =>
      'Weka swala inayofuata na muda uliosalia kwenye upau wa arifa';

  @override
  String get azkarTitle => 'Duas na Azkar';

  @override
  String get azkarSubtitle => 'Dhikr ya kila siku kutoka Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return 'Azkar $count';
  }

  @override
  String azkarRepeat(int count) {
    return 'Rudia $count×';
  }

  @override
  String get azkarTapToCount => 'Gusa kadi ili kuhesabu';

  @override
  String get azkarDone => 'Imekamilika';

  @override
  String get azkarAllDone => 'Yote yamekamilika. Allah akukubalie.';

  @override
  String get azkarReset => 'Anza upya';

  @override
  String azkarSource(String source) {
    return 'Chanzo: $source';
  }

  @override
  String get azkarCatMorning => 'Asubuhi';

  @override
  String get azkarCatEvening => 'Jioni';

  @override
  String get azkarCatAfterPrayer => 'Baada ya swala';

  @override
  String get azkarCatSleep => 'Kabla ya kulala';

  @override
  String get azkarCatWaking => 'Unapoamka';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Msikiti';

  @override
  String get azkarCatHome => 'Kutoka na kuingia nyumbani';

  @override
  String get azkarCatFood => 'Kula';

  @override
  String get azkarCatTravel => 'Safari';

  @override
  String get azkarCatDistress => 'Wasiwasi na dhiki';

  @override
  String get azkarCatForgiveness => 'Kuomba msamaha';

  @override
  String get azkarCatPraise => 'Kumtukuza Allah';

  @override
  String get widgetPromptTitle =>
      'Nyakati za swala kwenye skrini yako ya mwanzo';

  @override
  String get widgetPromptBody =>
      'Ona swala inayofuata na hesabu ya moja kwa moja bila kufungua programu.';

  @override
  String get widgetPromptAdd => 'Ongeza wijeti';

  @override
  String get widgetPromptLater => 'Labda baadaye';

  @override
  String get khatmTitle => 'Mpangaji wa Khatm';

  @override
  String get khatmSubtitle => 'Maliza Quran nzima kwa ratiba';

  @override
  String get khatmChoosePlan => 'Maliza Quran ndani ya';

  @override
  String khatmDays(int days) {
    return 'siku $days';
  }

  @override
  String get khatmStart => 'Anza mpango';

  @override
  String get khatmToday => 'Usomaji wa leo';

  @override
  String khatmPages(int from, int to) {
    return 'Kurasa $from – $to';
  }

  @override
  String get khatmMarkDone => 'Nimesoma sehemu ya leo';

  @override
  String get khatmTodayDone => 'Sehemu ya leo imekamilika';

  @override
  String khatmProgress(int page) {
    return 'Kurasa $page / 604';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Siku $days zimebaki';
  }

  @override
  String get khatmCurrentPage => 'Kurasa zilizosomwa';

  @override
  String get khatmFinished => 'Umemaliza Quran! Allah akukubalie.';

  @override
  String get khatmStartAgain => 'Anza khatm mpya';

  @override
  String khatmCompleted(int count) {
    return 'Khatm zilizokamilika: $count';
  }

  @override
  String get khatmChangePlan => 'Badilisha mpango';

  @override
  String get qadaTitle => 'Swala za Qada';

  @override
  String get qadaSubtitle => 'Fuatilia swala zilizopotea za kulipa';

  @override
  String qadaOwedTotal(int count) {
    return 'Swala $count za kulipa';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count zimelipwa';
  }

  @override
  String get qadaMakeUp => 'Nimelipa moja';

  @override
  String get qadaEstimate => 'Ongeza siku zilizopotea';

  @override
  String get qadaEstimateHint => 'Huongeza swala moja ya kila aina kwa siku';

  @override
  String get qadaDaysField => 'Siku';

  @override
  String get qadaAdd => 'Ongeza';

  @override
  String khatmPerDay(int pages) {
    return 'Takriban kurasa $pages kwa siku';
  }

  @override
  String get zakatTitle => 'Kikokotoo cha Zakat';

  @override
  String get zakatSubtitle => '2.5% ya akiba iliyozidi nisab';

  @override
  String get zakatAssets => 'Unachomiliki';

  @override
  String get zakatCash => 'Pesa taslimu na salio la benki';

  @override
  String get zakatGoldGrams => 'Dhahabu (gramu)';

  @override
  String get zakatSilverGrams => 'Fedha (gramu)';

  @override
  String get zakatInvestments => 'Uwekezaji na bidhaa za biashara';

  @override
  String get zakatReceivables => 'Pesa unazodaiwa';

  @override
  String get zakatDebts => 'Madeni yanayodaiwa sasa';

  @override
  String get zakatPrices => 'Bei za leo (kwa gramu)';

  @override
  String get zakatGoldPrice => 'Bei ya dhahabu';

  @override
  String get zakatSilverPrice => 'Bei ya fedha';

  @override
  String get zakatNisabBasis => 'Nisab kulingana na';

  @override
  String get zakatGoldNisab => 'Dhahabu (85 g)';

  @override
  String get zakatSilverNisab => 'Fedha (595 g)';

  @override
  String get zakatNetWealth => 'Mali inayotozwa zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Zakat inayodaiwa';

  @override
  String get zakatBelowNisab => 'Chini ya nisab: hakuna zakat inayodaiwa.';

  @override
  String get zakatNeedPrice =>
      'Weka bei ya dhahabu au fedha ili kukokotoa nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat inadaiwa kwa mali iliyokaa mwaka mzima wa mwandamo. Kwa hali maalum, muulize mwanazuoni.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar na funga zako';

  @override
  String ramadanDaysUntil(int days) {
    return 'Siku $days hadi Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Siku ya $day ya Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor inaisha';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Hadi Iftar';

  @override
  String get ramadanUntilSuhoor => 'Hadi Suhoor iishe';

  @override
  String get ramadanFastLog => 'Funga zangu';

  @override
  String ramadanFastCount(int count, int total) {
    return 'Siku $count / $total zilizofungwa';
  }

  @override
  String get ramadanFastHint => 'Gusa siku ili kuiweka alama imefungwa.';

  @override
  String get ramadanSuhoorReminder => 'Kikumbusho cha Suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Dakika 45 kabla ya Fajr, wakati wa Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Ni wakati wa Suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr ni saa $time. Kula na kunywa kabla ya hapo.';
  }

  @override
  String get ramadanNeedLocation =>
      'Nyakati za swala zinahitajika kwa Suhoor na Iftar.';

  @override
  String get ramadanDuaIftar => 'Dua wakati wa Iftar';

  @override
  String get azkarCatIftar => 'Kufungua funga';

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
  String get verseOfTheDay => 'Aya ya siku';

  @override
  String get shortcutsNow => 'Kwa sasa';

  @override
  String get shortcutKhatmToday => 'Usomaji wa Quran wa leo';

  @override
  String get shortcutStartKhatm => 'Panga khatm';

  @override
  String get hifzTitle => 'Kariri';

  @override
  String get hifzSubtitle => 'Rudia aya hadi zibaki kichwani mwako';

  @override
  String hifzRange(int from, int to) {
    return 'Aya $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Rudia kila aya';

  @override
  String get hifzRounds => 'Rudia sehemu nzima';

  @override
  String get hifzEndless => 'Hadi niache';

  @override
  String get hifzHideText => 'Ficha maandishi ya Kiarabu';

  @override
  String get hifzHideTextHint => 'Gusa aya ujipime';

  @override
  String get hifzStart => 'Anza kukariri';

  @override
  String get hifzStop => 'Simamisha';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Aya $ayah · $rep/$reps · mzunguko $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Mwongozo wa Wudu na Swala';

  @override
  String get guideSubtitle => 'Hatua kwa hatua';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Swala';

  @override
  String get guideNote =>
      'Unafuata desturi ya kawaida ya Kisunni. Baadhi ya maelezo hutofautiana kati ya madhehebu; fuata ulichofundishwa.';

  @override
  String guideStep(int n) {
    return 'Hatua ya $n';
  }

  @override
  String get wudu1T => 'Nia na Bismillah';

  @override
  String get wudu1B => 'Fanya nia moyoni ya kutawadha, kisha sema Bismillah.';

  @override
  String get wudu2T => 'Osha mikono';

  @override
  String get wudu2B =>
      'Osha mikono yote miwili hadi kwenye viganja mara tatu, pamoja na katikati ya vidole.';

  @override
  String get wudu3T => 'Sukutua kinywa';

  @override
  String get wudu3B =>
      'Weka maji kinywani, yazungushe kisha uyatemee nje, mara tatu.';

  @override
  String get wudu4T => 'Safisha pua';

  @override
  String get wudu4B =>
      'Vuta maji puani kwa mkono wa kulia na uyatoe kwa wa kushoto, mara tatu.';

  @override
  String get wudu5T => 'Osha uso';

  @override
  String get wudu5B =>
      'Osha uso wote, kuanzia mstari wa nywele hadi kidevuni na kutoka sikio hadi sikio, mara tatu.';

  @override
  String get wudu6T => 'Osha mikono hadi viwiko';

  @override
  String get wudu6B =>
      'Osha mkono wa kulia kuanzia vidole hadi kiwiko pamoja nacho mara tatu, kisha wa kushoto.';

  @override
  String get wudu7T => 'Panguza kichwa';

  @override
  String get wudu7B =>
      'Kwa mikono yenye maji, panguza kichwa kutoka mbele hadi nyuma na kurudi, mara moja.';

  @override
  String get wudu8T => 'Panguza masikio';

  @override
  String get wudu8B =>
      'Panguza ndani ya masikio kwa vidole vya shahada na nyuma kwa vidole gumba, mara moja.';

  @override
  String get wudu9T => 'Osha miguu';

  @override
  String get wudu9B =>
      'Osha mguu wa kulia hadi kwenye kifundo pamoja nacho mara tatu, pamoja na katikati ya vidole, kisha wa kushoto.';

  @override
  String get wudu10T => 'Dua baada ya wudu';

  @override
  String get wudu10B => 'Toa shahada na umwombe Allah akutakase.';

  @override
  String get salah1T => 'Elekea Qibla';

  @override
  String get salah1B =>
      'Simama ukielekea Qibla ukiwa na wudu na fanya nia ya swala moyoni.';

  @override
  String get salah2T => 'Takbir ya kuanzia';

  @override
  String get salah2B => 'Inua mikono na useme Allahu Akbar kuanza.';

  @override
  String get salah3T => 'Kusimama na kusoma';

  @override
  String get salah3B =>
      'Weka mkono wa kulia juu ya wa kushoto. Soma Surah Al-Fatiha, kisha sura nyingine au aya kadhaa.';

  @override
  String get salah4T => 'Kuinama (rukoo)';

  @override
  String get salah4B =>
      'Sema Allahu Akbar na uiname mgongo ukiwa umenyooka na mikono magotini.';

  @override
  String get salah5T => 'Kuinuka kutoka rukoo';

  @override
  String get salah5B =>
      'Inuka usimame huku ukisema msemo wa kwanza, kisha wa pili ukiwa umesimama wima.';

  @override
  String get salah6T => 'Kusujudu (sujood)';

  @override
  String get salah6B =>
      'Sema Allahu Akbar na usujudu kwa paji la uso na pua, viganja vyote viwili, magoti yote mawili na vidole vya miguu.';

  @override
  String get salah7T => 'Kuketi kati ya sijda';

  @override
  String get salah7B =>
      'Sema Allahu Akbar, keti kwa muda mfupi, kisha fanya sujood ya pili vivyo hivyo. Hiyo inakamilisha rak\'ah moja.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B =>
      'Baada ya kila rak\'ah ya pili, keti na usome tashahhud.';

  @override
  String get salah9T => 'Salamu kwa Mtume';

  @override
  String get salah9B =>
      'Katika kikao cha mwisho, baada ya tashahhud, mtakie Mtume ﷺ rehema na amani.';

  @override
  String get salah10T => 'Salam ya kumaliza';

  @override
  String get salah10B =>
      'Geuza uso wako kulia kisha kushoto, ukisema As-salamu alaykum wa rahmatullah kila mara.';

  @override
  String get salahRakahs =>
      'Rak\'ah za faradhi: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return 'Sala ya $prayer imekamilika';
  }

  @override
  String get prayerDoneAccept => 'Mwenyezi Mungu apokee swala yako';

  @override
  String prayerDoneToday(int count) {
    return 'Leo: swala $count/5';
  }

  @override
  String get prayerDoneAllFive => 'Swala zote tano za leo zimekamilika!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Endelea';

  @override
  String get prayerDoneDouble => 'x2 · Tazama tangazo';

  @override
  String get prayerDoneDoubled => 'Imeongezwa mara mbili!';

  @override
  String get alarmStop => 'SIMAMISHA';

  @override
  String get alarmSwipeHint => 'Telezesha juu au chini ili kusimamisha';

  @override
  String get alarmOpenApp => 'Fungua programu';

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
  String get splashAdsNotice => 'Kitendo hiki kinaweza kuwa na matangazo';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Baada ya $fajr na baada ya $asr';
  }

  @override
  String get azkarDoneToday => 'Imekamilika leo';

  @override
  String get skinsTitle => 'Mandhari';

  @override
  String get skinsSettingsSubtitle =>
      'Mandhari za programu na shanga za tasbihi';

  @override
  String get skinsTabApp => 'Mandhari ya programu';

  @override
  String get skinsTabBeads => 'Shanga za tasbihi';

  @override
  String get skinEmerald => 'Zumaridi';

  @override
  String get skinEmeraldDesc => 'Zumaridi ya kina na dhahabu laini';

  @override
  String get skinDesert => 'Jioni ya Jangwani';

  @override
  String get skinDesertDesc => 'Mchanga wa joto, mwanga wa kaharabu, matuta';

  @override
  String get skinMedina => 'Usiku wa Madina';

  @override
  String get skinMedinaDesc =>
      'Buluu ya usiku wa manane, mwezi mwandamo na nyota';

  @override
  String get skinAndalus => 'Yakuti ya Andalusi';

  @override
  String get skinAndalusDesc =>
      'Rangi ya divai na dhahabu ya waridi chini ya matao ya kiatu cha farasi';

  @override
  String get skinIsfahan => 'Vigae vya Isfahan';

  @override
  String get skinIsfahanDesc =>
      'Vigae vya samawati-kijani vyenye nyota za pembe nane';

  @override
  String get skinAmethyst => 'Amethisto';

  @override
  String get skinAmethystDesc => 'Usiku wa zambarau wenye miduara iliyoshikana';

  @override
  String get skinOnyxGold => 'Onyeksi na Dhahabu';

  @override
  String get skinOnyxGoldDesc =>
      'Nyeusi tititi, kimiani na fremu ya dhahabu safi';

  @override
  String get skinRamadan => 'Usiku wa Ramadhani';

  @override
  String get skinRamadanDesc =>
      'Buluu ya kifalme, taa za dhahabu, kuba na mwezi mwandamo';

  @override
  String get beadWood => 'Udi';

  @override
  String get beadJade => 'Yeshima ya kijani';

  @override
  String get beadOnyx => 'Onyeksi nyeusi';

  @override
  String get beadLapis => 'Lapis lazuli';

  @override
  String get beadCarnelian => 'Akiki nyekundu';

  @override
  String get beadPearl => 'Lulu';

  @override
  String get beadAmethyst => 'Amethisto';

  @override
  String get beadTurquoise => 'Feruzi';

  @override
  String get beadTigersEye => 'Jicho la simbamarara';

  @override
  String get beadGolden => 'Filigrini ya dhahabu';

  @override
  String get skinInUse => 'Inatumika';

  @override
  String get skinApply => 'Tumia';

  @override
  String get skinFree => 'Bure';

  @override
  String get skinLocked => 'Imefungwa';

  @override
  String skinUnlockHasanat(String count) {
    return 'Fikia Hasanat $count';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Fikia dhikri $count';
  }

  @override
  String get skinWatchAd => 'Tazama tangazo: ijaribu kwa siku 3';

  @override
  String get skinPremiumOnly => 'Premium pekee';

  @override
  String get skinGetPremium => 'Fungua milele kwa Premium';

  @override
  String get skinAdNotReady =>
      'Tangazo bado halijawa tayari. Tafadhali jaribu tena baada ya muda mfupi.';

  @override
  String skinUnlockedToast(String name) {
    return '$name imefunguliwa!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat zako: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Dhikri yako: $count';
  }

  @override
  String get skinChooseBeads => 'Chagua shanga';

  @override
  String skinTrialLeft(String time) {
    return 'Jaribio · imebaki $time';
  }

  @override
  String skinTrialToast(String name) {
    return '$name imefunguliwa kwa siku 3';
  }

  @override
  String get skinRamadanFreeHint => 'Bure kila Ramadhani';

  @override
  String get skinsTabFrames => 'Fremu';

  @override
  String get frameHint => 'Fremu kuzunguka jina la sura. Zote ni bure.';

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
  String get frameNone => 'Bila fremu';

  @override
  String get frameCartouche => 'Katuji';

  @override
  String get frameClassic => 'Dhahabu ya kawaida';

  @override
  String get frameMihrab => 'Tao la mihrabu';

  @override
  String get frameOttoman => 'Kiothmani';

  @override
  String get frameStar => 'Ncha za nyota';

  @override
  String get frameVine => 'Mzabibu';

  @override
  String get frameBeads => 'Mpaka wa lulu';

  @override
  String get frameRoyal => 'Taji la kifalme';

  @override
  String get notificationPermissionNeeded =>
      'Ruhusu arifa kwenye Mipangilio ili upate kikumbusho hiki.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Mandhari na shanga mpya: jaribu zote bure kwa siku 7. Zimebaki $time';
  }

  @override
  String get newBadge => 'MPYA';

  @override
  String get iapSuccessTitle => 'Ununuzi umekamilika';

  @override
  String iapSuccessBody(String product) {
    return '$product sasa ni yako. Asante kwa kuunga mkono programu!';
  }

  @override
  String get iapRestoredTitle => 'Ununuzi umerejeshwa';

  @override
  String iapRestoredBody(String product) {
    return '$product inatumika tena kwenye kifaa hiki.';
  }

  @override
  String get iapFailedTitle => 'Ununuzi haukukamilika';

  @override
  String get iapFailedBody =>
      'Hujatozwa chochote. Angalia muunganisho wako na njia ya malipo, kisha ujaribu tena.';

  @override
  String get iapUnlockSkins =>
      'Mandhari yote na shanga za tasbihi zimefunguliwa';

  @override
  String get iapChooseTheme => 'Chagua mandhari';

  @override
  String get hifzGuide =>
      'Gusa hapa ili kuhifadhi: rudia aya na ficha maandishi ili ujipime';

  @override
  String get gotIt => 'Nimeelewa';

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
  String get alarmVibrateOnly => 'Mtetemo tu kwa sala hii';

  @override
  String get prayerAlertQuestion => 'Nyakati za sala zikujulishe vipi?';

  @override
  String get prayerAlertAdhan => 'Adhana';

  @override
  String get prayerAlertChangeLater =>
      'Unaweza kubadilisha hili kwa kila sala kwenye ukurasa wa mwanzo.';

  @override
  String get inviteFriends => 'Alika marafiki';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Pata Pointi $points kila siku unapoalika';
  }

  @override
  String get inviteSheetTitle => 'Alika marafiki, pata Pointi';

  @override
  String get inviteRewardYou => 'Wewe, mara moja kwa siku';

  @override
  String get inviteRewardFriend => 'Rafiki yako, anaposakinisha';

  @override
  String get inviteDoneToday => 'Umepokea leo, rudi kesho';

  @override
  String get inviteSheetBody =>
      'Shiriki Quran Pro ili marafiki zako wasikose swala yoyote. Pointi hufungua mandhari na shanga za tasbihi.';

  @override
  String get inviteShareButton => 'Shiriki kiungo cha mwaliko';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Ninatumia Quran Pro kwa nyakati za swala pamoja na adhana, Kibla na Qur\'ani. Isakinishe kupitia kiungo changu upate Pointi $points bure: $link';
  }

  @override
  String get inviteWelcomeTitle =>
      'Zawadi ya ukaribisho kutoka kwa rafiki yako';

  @override
  String get pointsTaskInvite => 'Alika rafiki';

  @override
  String get appNewsSetting => 'Habari za programu';

  @override
  String get appNewsSettingSubtitle =>
      'Masasisho ya programu na vikumbusho vya mara kwa mara';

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
