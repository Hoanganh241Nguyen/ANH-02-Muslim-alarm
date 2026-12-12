// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get week => 'Həftə';

  @override
  String get month => 'Ay';

  @override
  String get lifetime => 'Bütün vaxt';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'İşinizə bir az ara verin və Allah üçün vaxt ayırın.';

  @override
  String get prayerAlarmDefaultName => 'Namaz';

  @override
  String productUnavailable(Object id) {
    return '$id məhsulu satın alınmaq üçün əlçatan deyil.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId alışı uğurla tamamlandı!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId alışı bərpa edildi!';
  }

  @override
  String daysCount(Object count) {
    return '$count gün';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'NÖVBƏTİ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Məkkəyə məsafə: $distance km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes dəqiqə sonra xatırlat';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName namazının vaxtıdır';
  }

  @override
  String roundValue(Object round) {
    return 'Dövrə: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language seçildi';
  }

  @override
  String juzNumber(Object juz) {
    return 'Cüz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Səhifə $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: ayə $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ayə';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayə nömrəsi: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total ayədən $current';
  }

  @override
  String get selectSurah => 'Surə seçin';

  @override
  String get meccan => 'MƏKKƏ';

  @override
  String get medinan => 'MƏDİNƏ';

  @override
  String levelNumber(Object level) {
    return 'SƏVİYYƏ $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Bəqərə surəsi 2:238)';

  @override
  String get text1juz => '1 cüz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 səhifə';

  @override
  String get text100dhikr => '100 zikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 səhifə';

  @override
  String get text28cclearsky => '28°C - Aydın hava';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 səhifə';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Haqqında';

  @override
  String get aboutQuranPro => 'Quran Pro haqqında';

  @override
  String get activity => 'Fəaliyyət';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reklam yüklənir. Bir azdan yenidən cəhd edin.';

  @override
  String get addCustomDhikr => 'Fərdi zikr əlavə et';

  @override
  String get addCustomDhikr2 => 'Fərdi Zikr Əlavə Et';

  @override
  String get addDhikr => 'Zikr əlavə et';

  @override
  String get adjustPosition => 'MÖVQEYİ TƏNZİMLƏ';

  @override
  String get afternoon => 'GÜNORTADAN SONRA';

  @override
  String get alMasjidAlHaram => 'Məscidül-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'QİBLƏYƏ YÖNƏLİB';

  @override
  String get allPraiseIsDueToAllah => 'Bütün həmdlər Allaha məxsusdur';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Bütün premium funksiyalar endirimli qiymətə';

  @override
  String get allInOneQuranApp => 'Hamısı bir arada Quran tətbiqi';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah mənə kifayətdir; Ondan başqa ilah yoxdur';

  @override
  String get allahIsTheGreatest => 'Allah ən böyükdür';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Məkan icazəsi verin və ya ehtiyat cədvəldən istifadə etmək üçün «Yenidən cəhd et»ə toxunun.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Namaz vaxtlarını və gündəlik xatırlatmaları almaq üçün bildirişlərə icazə verin.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Tətbiqin arxa fonda işləməsinə icazə verin';

  @override
  String get app => 'Tətbiq';

  @override
  String get arabic => 'Ərəb dili';

  @override
  String get asr => 'Əsr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Orta';

  @override
  String get ayah => 'Ayə';

  @override
  String get batteryOptimization => 'Batareya optimallaşdırması';

  @override
  String get beautifulWidgets => 'Gözəl vidjetlər';

  @override
  String get bestValue => 'ƏN SƏRFƏLİ';

  @override
  String get blackOnyx => 'Qara oniks';

  @override
  String get bookmarks => 'Əlfəcinlər';

  @override
  String get brightIvoryInterface => 'Parlaq fil sümüyü interfeysi';

  @override
  String get calculatingDistance => 'Məsafə hesablanır...';

  @override
  String get calibrateYourDirection => 'İstiqaməti kalibrləyin';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get change => 'Dəyiş';

  @override
  String get changeTasbihMode => 'Təsbeh rejimi dəyişdirilsin?';

  @override
  String get chooseDhikr => 'Zikr seçin';

  @override
  String get chooseDisplayLanguage => 'Görünüş dilini seçin';

  @override
  String get chooseTheme => 'Mövzu seçin';

  @override
  String get chooseYourPreferredLanguage => 'Üstünlük verdiyiniz dili seçin';

  @override
  String get clickOrSwipeToCount => 'Saymaq üçün toxunun və ya sürüşdürün';

  @override
  String get close => 'Bağla';

  @override
  String get closeCustomGoal => 'Fərdi hədəfi bağla';

  @override
  String get completeAtLeast33Dhikr => 'Ən azı 33 zikr tamamlayın';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Qəlbinizi Müqəddəs Quranla birləşdirin.';

  @override
  String get continueReading => 'Oxumağa davam et';

  @override
  String get countsPerRound => 'Dövrədəki say';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Kolleksiyanızı usta işi mənəvi daşlarla zənginləşdirin.';

  @override
  String get current => 'CARİ';

  @override
  String get current2 => 'Cari';

  @override
  String get currentLocationToMecca => 'Cari məkandan Məkkəyə';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Yeni rejim üçün cari irəliləyiş sıfırlanacaq.';

  @override
  String get currentStreak => 'Cari seriya';

  @override
  String get custom => 'Fərdi';

  @override
  String get customDhikr => 'Fərdi zikr';

  @override
  String get customGoal => 'Fərdi hədəf';

  @override
  String get customPrayerSounds => 'Fərdi namaz səsləri';

  @override
  String get dailyGoal => 'Gündəlik hədəf';

  @override
  String get dailyQuests => 'Gündəlik tapşırıqlar';

  @override
  String get dailyQuranReminder => 'Gündəlik Quran xatırlatması';

  @override
  String get dailyReminders => 'Gündəlik xatırlatmalar';

  @override
  String get dailyTasbih => 'Gündəlik təsbeh';

  @override
  String get dark => 'Tünd';

  @override
  String get dawn => 'DAN YERİ';

  @override
  String get debug => 'Sazlama';

  @override
  String get dhikr => 'Zikr';

  @override
  String get dhikrActivity => 'Zikr fəaliyyəti';

  @override
  String get dhuAlHijjah => 'Zülhiccə';

  @override
  String get dhuAlQadah => 'Zülqədə';

  @override
  String get dhuhr => 'Zöhr';

  @override
  String get direction => 'İSTİQAMƏT';

  @override
  String get disableBatteryOptimization =>
      'Batareya optimallaşdırmasını söndür';

  @override
  String get disableOptimization => 'OPTİMALLAŞDIRMANI SÖNDÜR';

  @override
  String get distance => 'MƏSAFƏ';

  @override
  String get e => 'Şq';

  @override
  String get eGHasbunallah => 'məs. HasbunAllah';

  @override
  String get east => 'Şərq';

  @override
  String get enableAutoStart => 'Avtomatik başlatmanı aktivləşdir';

  @override
  String get enableNotifications => 'Bildirişləri aktivləşdir';

  @override
  String get notificationsEnabled => 'Bildirişlər aktivdir';

  @override
  String get enableReminders => 'Xatırlatmaları aktivləşdir';

  @override
  String get english => 'İngilis dili';

  @override
  String get enterYourName => 'Adınızı daxil edin';

  @override
  String get equipped => 'SEÇİLİB';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Daha yaxşı Quran təcrübəsi üçün lazım olan hər şey.';

  @override
  String get fajr => 'Sübh';

  @override
  String get feedback => 'Rəy';

  @override
  String get first => 'İlk';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Ən dəqiq nəticə üçün telefonu düz tutun və maqnit əşyalardan uzaq saxlayın.';

  @override
  String get free => 'Pulsuz';

  @override
  String get fullBundle => 'Tam paket';

  @override
  String get getAnAdFreeExperienceForever =>
      'Həmişəlik reklamsız təcrübə əldə edin';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Xatırlatma alın və ardıcıl oxuyun.';

  @override
  String get getStarted => 'Başlayaq';

  @override
  String get gloryAndPraiseBeToAllah => 'Allah pakdır, həmd Ona məxsusdur';

  @override
  String get gloryBeToAllah => 'Allah pak və müqəddəsdir';

  @override
  String get gloryBeToAllahTheMagnificent => 'Uca Allah pak və müqəddəsdir';

  @override
  String get goToHome => 'Ana səhifəyə keç';

  @override
  String get goldenEngraved => 'Qızıl naxışlı';

  @override
  String get greenJade => 'Yaşıl nefrit';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoy, Vyetnam';

  @override
  String get haptic => 'Titrəyiş';

  @override
  String get hasanatHub => 'Həsənat mərkəzi';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Ana səhifə';

  @override
  String get howYourDataIsHandled => 'Məlumatlarınız necə işlənir';

  @override
  String get iSeekForgivenessFromAllah => 'Allahdan bağışlanma diləyirəm';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Qovulmuş şeytandan Allaha sığınıram';

  @override
  String get immediateAlerts => 'Dərhal bildirişlər';

  @override
  String get inTheNameOfAllah => 'Allahın adı ilə';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Həqiqətən, biz Allaha məxsusuq və Ona qayıdacağıq';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'İşa';

  @override
  String get jumadaAlAwwal => 'Cəmadiüləvvəl';

  @override
  String get jumadaAlThani => 'Cəmadiülaxır';

  @override
  String get juz => 'CÜZ';

  @override
  String get juz2 => 'Cüz';

  @override
  String get keepAdhanAlarmsReliable => 'Azan siqnalları etibarlı qalsın';

  @override
  String get keepItUpYouReDoingGreat => 'Davam edin! Əla gedirsiniz.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Tətbiq bağlı olsa belə, azan bildirişləri etibarlı qalsın.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Dil';

  @override
  String get lapisLazuli => 'Lazurit';

  @override
  String get last7Days => 'Son 7 gün';

  @override
  String get later => 'SONRA';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Quranla gözəl səyahətinizə başlayaq.';

  @override
  String get letSPersonalizeYourExperience => 'Təcrübənizi\nfərdiləşdirək';

  @override
  String get light => 'İşıqlı';

  @override
  String get lightMode => 'İşıqlı rejim';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Bu gün istənilən ayəni dinləyin və ya oxuyun';

  @override
  String get locating => 'Məkan təyin edilir...';

  @override
  String get location => 'Məkan';

  @override
  String get locationPermissionsAreDenied => 'Məkan icazələri rədd edilib';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Məkan icazələri həmişəlik rədd edilib.';

  @override
  String get locationServicesAreDisabled => 'Məkan xidmətləri söndürülüb.';

  @override
  String get longestStreak => 'Ən uzun seriya';

  @override
  String get maghrib => 'Məğrib';

  @override
  String get maybeLater => 'Bəlkə sonra';

  @override
  String get meccaSaudiArabia => 'Məkkə, Səudiyyə Ərəbistanı';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Rəbbim, bağışla və rəhm et';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Rəbbim, mənə nazil edəcəyin hər xeyrə möhtacam';

  @override
  String get myLordIncreaseMeInKnowledge => 'Rəbbim, elmimi artır';

  @override
  String get myLordMakeItEasyAndDoNot => 'Rəbbim, asanlaşdır və çətinləşdirmə';

  @override
  String get n => 'Ş';

  @override
  String get nameOptional => 'Ad (istəyə bağlı)';

  @override
  String get next => 'Növbəti';

  @override
  String get nextDhikr => 'Növbəti zikr';

  @override
  String get nextPrayer => 'NÖVBƏTİ NAMAZ';

  @override
  String get night => 'GECƏ';

  @override
  String get nightEmeraldInterface => 'Gecə zümrüd interfeysi';

  @override
  String get noBookmarksYet => 'Hələ əlfəcin yoxdur';

  @override
  String get noon => 'GÜNORTA';

  @override
  String get north => 'Şimal';

  @override
  String get northeast => 'Şimal-şərq';

  @override
  String get northwest => 'Şimal-qərb';

  @override
  String get notificationsAlarm => 'Bildirişlər və siqnal';

  @override
  String get notificationsForPrayerTimes => 'Namaz vaxtları üçün bildirişlər';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Allahım, Muhəmmədə salavat göndər';

  @override
  String get oEverLivingOSustainer => 'Ey Həyy olan, ey Qəyyum olan';

  @override
  String get openAutoStart => 'AVTOMATİK BAŞLATMANI AÇ';

  @override
  String get optimizeAdhanPerformance => 'Azan işini optimallaşdır';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Rəbbimiz, bizə bu dünyada yaxşılıq ver';

  @override
  String get page => 'SƏHİFƏ';

  @override
  String get pearl => 'Mirvari';

  @override
  String get personalizeYourAdhanNotifications =>
      'Azan bildirişlərini fərdiləşdirin';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Həmd aləmlərin Rəbbi Allaha məxsusdur';

  @override
  String get prayerAlarms => 'Namaz siqnalları';

  @override
  String get prayerSchedule => 'Namaz cədvəli';

  @override
  String get prayerTimeNotifications => 'Namaz vaxtı bildirişləri';

  @override
  String get prayerTimesAreLoading => 'Namaz vaxtları yüklənir';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Namaz vaxtları, qiblə, Quran oxuma və təsbeh bir gündəlik yoldaşda.';

  @override
  String get prayerQuranQibla => 'NAMAZ • QURAN • QİBLƏ';

  @override
  String get premiumThemes => 'Premium mövzular';

  @override
  String get preparingYourSpiritualJourney =>
      'Mənəvi səyahətiniz hazırlanır...';

  @override
  String get previousDhikr => 'Əvvəlki zikr';

  @override
  String get privacyChoices => 'Məxfilik seçimləri';

  @override
  String get privacyPolicy => 'Məxfilik siyasəti';

  @override
  String get qibla => 'Qiblə';

  @override
  String get qiblaFinder => 'Qiblə tapıcı';

  @override
  String get qiblaMap => 'Qiblə xəritəsi';

  @override
  String get quran => 'Quran';

  @override
  String get quranPlayback => 'Quran səsləndirilməsi';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro namaz vaxtları, qiblə, Quran oxuma və təsbehi bir sadə gündəlik yoldaşda birləşdirir.';

  @override
  String get quranProPreferences => 'Quran Pro tənzimləmələri';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro tanışlıq və irəliləyiş tənzimləmələrini bu cihazda yerli olaraq saxlayır. Sabitliyi və keyfiyyəti yaxşılaşdırmaq üçün analitikadan istifadə edilə bilər.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro təsbeh irəliləyişinizi bu cihazda yerli olaraq saxlayır. Tətbiqin sabitliyini və məhsul keyfiyyətini yaxşılaşdırmaq üçün analitikadan istifadə edilə bilər.';

  @override
  String get quranRecitation => 'Quran tilavəti';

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
  String get rabiAlAwwal => 'Rəbiüləvvəl';

  @override
  String get rabiAlThani => 'Rəbiülaxır';

  @override
  String get rateApp => 'Tətbiqi qiymətləndir';

  @override
  String get rateQuranPro => 'Quran Pro-nu qiymətləndir';

  @override
  String get readListen => 'Oxu və dinlə';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Quranı gözəl tilavətlərlə oxuyun.';

  @override
  String get recent => 'Sonuncular';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo və Huawei üçün tövsiyə olunur';

  @override
  String get redCarnelian => 'Qırmızı əqiq';

  @override
  String get remindMeAt => 'Xatırlatma vaxtı';

  @override
  String get removeAds => 'Reklamları sil';

  @override
  String get requestingLocationPermission => 'Məkan icazəsi istənilir...';

  @override
  String get reset => 'Sıfırla';

  @override
  String get retry => 'Yenidən cəhd et';

  @override
  String get returnToCompass => 'Kompasa qayıt';

  @override
  String get s => 'C';

  @override
  String get save => 'Yadda saxla';

  @override
  String get saveGoal => 'Hədəfi saxla';

  @override
  String get searchSurahNumberArabic => 'Surə, nömrə, ərəbcə axtar...';

  @override
  String get searchSurah => 'Surə axtar...';

  @override
  String get selectLanguage => 'Dil seçin';

  @override
  String get selectTheThemeYouLike => 'Bəyəndiyiniz mövzunu seçin';

  @override
  String get selectYourBead => 'Muncuğunuzu seçin';

  @override
  String get shop => 'Mağaza';

  @override
  String get shopCustomization => 'Mağaza və fərdiləşdirmə';

  @override
  String get sound => 'Səs';

  @override
  String get south => 'Cənub';

  @override
  String get southeast => 'Cənub-şərq';

  @override
  String get southwest => 'Cənub-qərb';

  @override
  String get specialOccasionsAndMore => 'Xüsusi günlər və daha çoxu';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Mağaza qiymətləndirməsi məhsul səhifəsi hazır olduqda qoşulacaq.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'GÜN BATIMI';

  @override
  String get supportQuranProOnTheStore => 'Quran Pro-nu mağazada dəstəkləyin';

  @override
  String get surah => 'Surə';

  @override
  String get tasbih => 'Təsbeh';

  @override
  String get tasbihSettings => 'Təsbeh ayarları';

  @override
  String get tellUsWhatToImprove => 'Nəyi yaxşılaşdıraq, bizə bildirin';

  @override
  String get termsOfUse => 'İstifadə şərtləri';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro-dan istifadə etdiyiniz üçün təşəkkür edirik. Mağaza qiymətləndirməsi məhsul səhifəsi hazır olduqda qoşulacaq.';

  @override
  String get thereIsNoDeityExceptAllah => 'Allahdan başqa ilah yoxdur';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Güc və qüvvət yalnız Allahdandır';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Bu, xatırlatmaları fərdiləşdirməyə və irəliləyişinizi izləməyə kömək edir.';

  @override
  String get tigerSEye => 'Pələng gözü';

  @override
  String get today => 'Bu gün';

  @override
  String get total => 'Ümumi';

  @override
  String get totalHasanat => 'ÜMUMİ HƏSƏNAT';

  @override
  String get trackProgress => 'İrəliləyişi izlə';

  @override
  String get trackYourReadingAndAchievements =>
      'Oxumanızı və nailiyyətlərinizi izləyin.';

  @override
  String get tryAgain => 'Yenidən cəhd edin';

  @override
  String get undo => 'Geri qaytar';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Bütün tətbiq mövzularının və fərdiləşdirmələrin kilidini açın';

  @override
  String get usageGuidelines => 'İstifadə qaydaları';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro-dan şəxsi ibadət, öyrənmə və gündəlik İslami vərdişlər üçün hörmətlə istifadə edin.';

  @override
  String get viewAll => 'Hamısına bax';

  @override
  String get w => 'Qb';

  @override
  String get welcome => 'Xoş gəldiniz';

  @override
  String get west => 'Qərb';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Hər şey hazırdır!';

  @override
  String get yourProgress => 'İrəliləyişiniz';

  @override
  String get continueLabel => 'Davam et';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'İndoneziya dili';

  @override
  String get turkish => 'Türk dili';

  @override
  String get vietnamese => 'Vyetnam dili';

  @override
  String get turquoise => 'Firuzə';

  @override
  String get wood => 'Ağac';

  @override
  String get left => 'qaldı';

  @override
  String get stayInspiredOnYourHomeScreen => 'Ana ekranınızda ilhamlı qalın.';

  @override
  String get settings => 'Parametrlər';

  @override
  String get rounds => 'Dövrlər';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Namaz xatırlatmaları və tam ekran həyəcan siqnalı';

  @override
  String get holyMessage => 'Gündəlik xatırlatma';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => 'Bütün tətbiq parametrləri bir yerdə';

  @override
  String get aboutQuranProDescription =>
      'Namaz vaxtları, Qiblə, Quran oxu və Təsbeh bir gündəlik yoldaşda.';

  @override
  String get feedbackDescription =>
      'Rəyinizi support@quranpro.app ünvanına göndərin. Təklifləriniz Namaz, Quran, Qiblə və Təsbehi təkmilləşdirməyə kömək edir.';

  @override
  String get stopAudio => 'Səsi dayandır';

  @override
  String get previousAyah => 'Əvvəlki ayə';

  @override
  String get nextAyah => 'Növbəti ayə';

  @override
  String get reminderRing => 'Səs açıq';

  @override
  String get reminderVibrate => 'Yalnız vibrasiya';

  @override
  String get reminderSilent => 'Söndürülüb';

  @override
  String get darkMode => 'Qaranlıq rejim';

  @override
  String get unlimited => 'Limitsiz';

  @override
  String get skip => 'Keç';

  @override
  String get productUnavailableFriendly =>
      'Bu məhsul hazırda əlçatan deyil. Zəhmət olmasa, sonra yenidən cəhd edin.';

  @override
  String get restorePurchases => 'Alışları bərpa et';

  @override
  String get calibratingCompass =>
      'Kalibrləmə… telefonunuzu 8 rəqəmi şəklində hərəkət etdirin';

  @override
  String get estimatedLocation => 'Təxmini məkan';

  @override
  String get exploreMore => 'Kəşf et';

  @override
  String get dailyToolkit => 'Gündəlik İslami alətlər';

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
  String get namesOfAllah => 'Allahın 99 adı';

  @override
  String get asmaUlHusna => 'Əsmaül-Hüsna';

  @override
  String get searchNames => 'Adları və ya mənaları axtarın';

  @override
  String get noNamesFound => 'Ad tapılmadı';

  @override
  String get islamicCalendar => 'İslam təqvimi';

  @override
  String get hijriCalendarSubtitle => 'Hicri tarixlər və İslam bayramları';

  @override
  String get upcomingIslamicEvents => 'Yaxınlaşan hadisələr';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün sonra',
      one: 'Sabah',
      zero: 'Bu gün',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'İslam Yeni İli';

  @override
  String get eventAshura => 'Aşura günü';

  @override
  String get eventMawlid => 'Mövlud';

  @override
  String get eventIsraMiraj => 'İsra və Merac';

  @override
  String get eventMidShaban => 'Şaban ayının ortası';

  @override
  String get eventRamadanStart => 'Ramazanın başlanğıcı';

  @override
  String get eventLaylatAlQadr => 'Qədr gecəsi';

  @override
  String get eventEidAlFitr => 'Ramazan bayramı';

  @override
  String get eventArafah => 'Ərəfə günü';

  @override
  String get eventEidAlAdha => 'Qurban bayramı';

  @override
  String get hijriDateNote =>
      'Hicri tarixlər hesablanır (Ümmül-Qürra) və yerli ay görünməsindən bir gün fərqlənə bilər.';

  @override
  String get calendarHijri => 'Hicri';

  @override
  String get calendarGregorian => 'Miladi';

  @override
  String get holyMessageText1 =>
      'Aranızda ən xeyirliniz əxlaqca ən gözəl olanınızdır. (Səhih Buxari)';

  @override
  String get holyMessageText2 =>
      'Allah sizin surətlərinizə və mallarınıza baxmır, lakin qəlblərinizə və əməllərinizə baxır. (Müslim)';

  @override
  String get holyMessageText3 =>
      'Allaha ən sevimli əməllər, az olsa belə, ən davamlı olanlardır. (Buxari)';

  @override
  String get holyMessageText4 =>
      'Mehribanlıq imanın əlamətidir, mehriban olmayanın imanı yoxdur. (Müslim)';

  @override
  String get holyMessageText5 => 'Ya xeyirli söz danış, ya da sus. (Buxari)';

  @override
  String get aboutTagline =>
      'Namaz, Quran və Allahı zikr üçün gündəlik yoldaşınız.';

  @override
  String get aboutFeaturesTitle => 'İçində nələr var';

  @override
  String get aboutFeaturePrayerTitle => 'Namaz vaxtları və Azan';

  @override
  String get aboutFeaturePrayerBody =>
      'Məkanınız üçün dəqiq vaxtlar, tam ekran Azan siqnalları ilə.';

  @override
  String get aboutFeatureQiblaTitle => 'Qiblə istiqaməti';

  @override
  String get aboutFeatureQiblaBody =>
      'Harada olursunuz olun, Kəbəni göstərən kompas.';

  @override
  String get aboutFeatureQuranTitle => 'Quran oxu';

  @override
  String get aboutFeatureQuranBody =>
      'Bütün 114 surə, qaldığınız yerdən davam etmək üçün əlfəcinlərlə.';

  @override
  String get aboutFeatureTasbihTitle => 'Rəqəmsal Təsbeh';

  @override
  String get aboutFeatureTasbihBody => 'Zikrinizi bir toxunuşla sayın.';

  @override
  String get aboutFeatureNamesTitle => '99 Ad və İslam təqvimi';

  @override
  String get aboutFeatureNamesBody =>
      'Əsmaül-Hüsna, Hicri tarixlər və İslam bayramları.';

  @override
  String get aboutFeatureReminderTitle => 'Gündəlik xatırlatmalar və seriyalar';

  @override
  String get aboutFeatureReminderBody =>
      'Hər gün bir hədis və davamlı qalmağınıza kömək edən seriyalar.';

  @override
  String get prayerTracker => 'Namaz izləyicisi';

  @override
  String get prayerTrackerSubtitle => 'Qılınan namazları qeyd edin';

  @override
  String prayedToday(int count) {
    return 'Bu gün $count/5 qılındı';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer namazını qılınmış kimi qeyd et';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer vaxtı hələ başlamayıb';
  }

  @override
  String get tapTimelineToMark => 'Qeyd etmək üçün namaz vaxtına toxunun';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer qılınmış kimi qeyd edildi (+10 həsənat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük seriya',
      one: '1 günlük seriya',
      zero: 'Hələ seriya yoxdur',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Tamamlanma';

  @override
  String get totalPrayersLogged => 'Qeyd olunan namazlar';

  @override
  String get todayPrayers => 'Bu gün';

  @override
  String get fullDayStreakHint =>
      'Seriya beş namazın hamısı qeyd olunan günləri sayır.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => 'Reklamsız, ibadətinizə tam diqqət yetirin.';

  @override
  String get paywallChoosePlan => 'Planınızı seçin';

  @override
  String paywallContinue(String price) {
    return 'Davam et · $price';
  }

  @override
  String get paywallOneTimeNote => 'Birdəfəlik ödəniş. Abunəlik deyil.';

  @override
  String get paywallBenefitNoAds => 'Heç bir ekranda reklam yoxdur';

  @override
  String get paywallBenefitFocus => 'Quran oxuyun və namaz qılın, kəsintisiz';

  @override
  String get paywallBenefitLifetime => 'Bir dəfə ödəyin, həmişəlik saxlayın';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro-nun gələcək yenilənmələrinə dəstək olun';

  @override
  String get paywallLifetime => 'Ömürlük';

  @override
  String get periodModeTitle => 'Aybaşı rejimi';

  @override
  String get periodModeOff =>
      'Namaz qılmadığınız günlərdə izləməni dayandırın. Seriyanız qorunur.';

  @override
  String periodModeOn(String date) {
    return '$date tarixindən açıqdır. Bu günlər seriyanızı pozmur.';
  }

  @override
  String get periodExcusedDay => 'Üzrlü';

  @override
  String get periodLongPressHint =>
      'Tarixi üzrlü gün kimi qeyd etmək üçün uzun basın.';

  @override
  String get fridayReminderTitle => 'Cümə Mübarək';

  @override
  String get fridayReminderBody =>
      'Bu gün cümədir: Cümə namazına hazırlaşın və Kəhf surəsini oxuyun.';

  @override
  String get fridayReminderSetting => 'Cümə xatırlatması';

  @override
  String get fridayReminderSettingSubtitle =>
      'Cümə və Kəhf surəsi, cümə günü 10:00';

  @override
  String get azkarMorning => 'Səhər Əzkarı';

  @override
  String get azkarEvening => 'Axşam Əzkarı';

  @override
  String get azkarMorningReminderBody => 'Gününüzü səhər zikri ilə başlayın.';

  @override
  String get azkarEveningReminderBody => 'Axşam zikrinin vaxtıdır.';

  @override
  String get azkarReminderSetting => 'Əzkar xatırlatmaları';

  @override
  String get azkarReminderSettingSubtitle => 'Səhər 7:00 və axşam 17:00';

  @override
  String get islamicRemindersChannel => 'İslami xatırlatmalar';

  @override
  String get addHomeWidget => 'Ana ekrana vidcet əlavə et';

  @override
  String get addHomeWidgetSubtitle => 'Növbəti namaz və geri sayım bir baxışda';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcher-iniz tətbiqdən vidcet əlavə edə bilmir. Ana ekrana uzun basın, Vidcetləri açın və Quran Pro seçin.';

  @override
  String get countdownNotification => 'Bildirişlərdə geri sayım';

  @override
  String get countdownNotificationSubtitle =>
      'Növbəti namazı və qalan vaxtı bildiriş panelində saxlayın';

  @override
  String get azkarTitle => 'Dualar və Əzkar';

  @override
  String get azkarSubtitle => 'Hisnül-Müslimdən gündəlik zikr';

  @override
  String azkarCount(int count) {
    return '$count əzkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× təkrar et';
  }

  @override
  String get azkarTapToCount => 'Saymaq üçün karta toxunun';

  @override
  String get azkarDone => 'Hazırdır';

  @override
  String get azkarAllDone => 'Hamısı tamamlandı. Allah sizdən qəbul etsin.';

  @override
  String get azkarReset => 'Yenidən başla';

  @override
  String azkarSource(String source) {
    return 'Mənbə: $source';
  }

  @override
  String get azkarCatMorning => 'Səhər';

  @override
  String get azkarCatEvening => 'Axşam';

  @override
  String get azkarCatAfterPrayer => 'Namazdan sonra';

  @override
  String get azkarCatSleep => 'Yatmazdan əvvəl';

  @override
  String get azkarCatWaking => 'Yuxudan oyananda';

  @override
  String get azkarCatAdhan => 'Azan';

  @override
  String get azkarCatWudu => 'Dəstəmaz';

  @override
  String get azkarCatMosque => 'Məscid';

  @override
  String get azkarCatHome => 'Evdən çıxanda və girəndə';

  @override
  String get azkarCatFood => 'Yemək';

  @override
  String get azkarCatTravel => 'Səfər';

  @override
  String get azkarCatDistress => 'Təşviş və sıxıntı';

  @override
  String get azkarCatForgiveness => 'Bağışlanma diləmək';

  @override
  String get azkarCatPraise => 'Allahı təqdis etmək';

  @override
  String get widgetPromptTitle => 'Namaz vaxtları ana ekranınızda';

  @override
  String get widgetPromptBody =>
      'Tətbiqi açmadan növbəti namazı və canlı geri sayımı görün.';

  @override
  String get widgetPromptAdd => 'Vidcet əlavə et';

  @override
  String get widgetPromptLater => 'Sonra';

  @override
  String get khatmTitle => 'Xətm planlayıcısı';

  @override
  String get khatmSubtitle => 'Bütün Quranı cədvəl üzrə bitirin';

  @override
  String get khatmChoosePlan => 'Quranı bu müddətdə bitir';

  @override
  String khatmDays(int days) {
    return '$days gün';
  }

  @override
  String get khatmStart => 'Planı başlat';

  @override
  String get khatmToday => 'Bugünkü oxu';

  @override
  String khatmPages(int from, int to) {
    return 'Səhifələr $from – $to';
  }

  @override
  String get khatmMarkDone => 'Bugünkü hissəni oxudum';

  @override
  String get khatmTodayDone => 'Bugünkü hissə tamamlandı';

  @override
  String khatmProgress(int page) {
    return '$page / 604 səhifə';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days gün qaldı';
  }

  @override
  String get khatmCurrentPage => 'Oxunan səhifələr';

  @override
  String get khatmFinished => 'Quranı bitirdiniz! Allah qəbul etsin.';

  @override
  String get khatmStartAgain => 'Yeni xətm başla';

  @override
  String khatmCompleted(int count) {
    return 'Tamamlanan xətmlər: $count';
  }

  @override
  String get khatmChangePlan => 'Planı dəyiş';

  @override
  String get qadaTitle => 'Qəza namazları';

  @override
  String get qadaSubtitle => 'Qəza ediləcək qaçırılmış namazları izləyin';

  @override
  String qadaOwedTotal(int count) {
    return 'Qəza ediləcək $count namaz';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count qəza edildi';
  }

  @override
  String get qadaMakeUp => 'Birini qəza etdim';

  @override
  String get qadaEstimate => 'Qaçırılmış günləri əlavə et';

  @override
  String get qadaEstimateHint => 'Gündə hər namazdan birini əlavə edir';

  @override
  String get qadaDaysField => 'Gün';

  @override
  String get qadaAdd => 'Əlavə et';

  @override
  String khatmPerDay(int pages) {
    return 'Gündə təxminən $pages səhifə';
  }

  @override
  String get zakatTitle => 'Zəkat kalkulyatoru';

  @override
  String get zakatSubtitle => 'Nisabdan çox əmanətin 2.5%-i';

  @override
  String get zakatAssets => 'Sahib olduqlarınız';

  @override
  String get zakatCash => 'Nağd pul və bank balansı';

  @override
  String get zakatGoldGrams => 'Qızıl (qram)';

  @override
  String get zakatSilverGrams => 'Gümüş (qram)';

  @override
  String get zakatInvestments => 'İnvestisiyalar və ticarət malları';

  @override
  String get zakatReceivables => 'Sizə borclu olunan pul';

  @override
  String get zakatDebts => 'İndi ödənməli borclar';

  @override
  String get zakatPrices => 'Bugünkü qiymətlər (qram üçün)';

  @override
  String get zakatGoldPrice => 'Qızıl qiyməti';

  @override
  String get zakatSilverPrice => 'Gümüş qiyməti';

  @override
  String get zakatNisabBasis => 'Nisab əsası';

  @override
  String get zakatGoldNisab => 'Qızıl (85 q)';

  @override
  String get zakatSilverNisab => 'Gümüş (595 q)';

  @override
  String get zakatNetWealth => 'Zəkata cəlb olunan var-dövlət';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Ödənməli zəkat';

  @override
  String get zakatBelowNisab => 'Nisabdan aşağı: zəkat ödənilmir.';

  @override
  String get zakatNeedPrice =>
      'Nisabı hesablamaq üçün qızıl və ya gümüşün qiymətini daxil edin.';

  @override
  String get zakatDisclaimer =>
      'Zəkat tam bir qəməri il saxlanılan var-dövlətə vacibdir. Xüsusi hallar üçün alimdən soruşun.';

  @override
  String get ramadanTitle => 'Ramazan';

  @override
  String get ramadanSubtitle => 'Səhər yeməyi, iftar və oruclarınız';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramazana $days gün qalıb';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramazanın $day-ci günü';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor bitir';

  @override
  String get ramadanIftar => 'İftar';

  @override
  String get ramadanUntilIftar => 'İftaradək';

  @override
  String get ramadanUntilSuhoor => 'Suhoor bitənədək';

  @override
  String get ramadanFastLog => 'Oruclarım';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total gün oruc tutuldu';
  }

  @override
  String get ramadanFastHint =>
      'Günü oruc tutulmuş kimi qeyd etmək üçün toxunun.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor xatırlatması';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramazan ayında Fəcrdən 45 dəqiqə əvvəl';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor vaxtıdır';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fəcr saat $time-dədir. Ondan əvvəl yeyib için.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor və iftar üçün namaz vaxtları lazımdır.';

  @override
  String get ramadanDuaIftar => 'İftar duası';

  @override
  String get azkarCatIftar => 'Orucu açmaq';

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
  String get verseOfTheDay => 'Günün ayəsi';

  @override
  String get shortcutsNow => 'Hazırda';

  @override
  String get shortcutKhatmToday => 'Bugünkü Quran oxusu';

  @override
  String get shortcutStartKhatm => 'Xətm planla';

  @override
  String get hifzTitle => 'Əzbərlə';

  @override
  String get hifzSubtitle => 'Ayələr yadda qalana qədər təkrarla';

  @override
  String hifzRange(int from, int to) {
    return 'Ayələr $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Hər ayəni təkrarla';

  @override
  String get hifzRounds => 'Bütün aralığı təkrarla';

  @override
  String get hifzEndless => 'Dayandırana qədər';

  @override
  String get hifzHideText => 'Ərəb mətnini gizlət';

  @override
  String get hifzHideTextHint => 'Özünüzü yoxlamaq üçün ayəyə toxunun';

  @override
  String get hifzStart => 'Əzbərləməyə başla';

  @override
  String get hifzStop => 'Dayan';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayə $ayah · $rep/$reps · dövr $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Dəstəmaz və Namaz bələdçisi';

  @override
  String get guideSubtitle => 'Addım-addım';

  @override
  String get guideWudu => 'Dəstəmaz';

  @override
  String get guideSalah => 'Namaz';

  @override
  String get guideNote =>
      'Geniş yayılmış sünni təcrübəsinə əsaslanır. Bəzi təfərrüatlar məzhəblər arasında fərqlənir; öyrəndiyiniz kimi edin.';

  @override
  String guideStep(int n) {
    return 'Addım $n';
  }

  @override
  String get wudu1T => 'Niyyət və Bismillah';

  @override
  String get wudu1B =>
      'Ürəyinizdə dəstəmaz almağa niyyət edin, sonra Bismillah deyin.';

  @override
  String get wudu2T => 'Əlləri yuyun';

  @override
  String get wudu2B =>
      'Hər iki əli biləyə qədər üç dəfə yuyun, barmaqların arasını da.';

  @override
  String get wudu3T => 'Ağzı yaxalayın';

  @override
  String get wudu3B => 'Ağıza su alın, çalxalayın və tökün, üç dəfə.';

  @override
  String get wudu4T => 'Burnu yaxalayın';

  @override
  String get wudu4B => 'Sağ əllə buruna su çəkin və sol əllə sümürün, üç dəfə.';

  @override
  String get wudu5T => 'Üzü yuyun';

  @override
  String get wudu5B =>
      'Bütün üzü saç xəttindən çənəyə və qulaqdan qulağa qədər üç dəfə yuyun.';

  @override
  String get wudu6T => 'Qolları yuyun';

  @override
  String get wudu6B =>
      'Sağ qolu barmaq ucundan dirsəklə birlikdə üç dəfə yuyun, sonra solu.';

  @override
  String get wudu7T => 'Başı məsh edin';

  @override
  String get wudu7B =>
      'Isti əllərlə başı önündən arxaya və geri bir dəfə məsh edin.';

  @override
  String get wudu8T => 'Qulaqları məsh edin';

  @override
  String get wudu8B =>
      'Qulaqların içini şəhadət barmaqları, arxasını isə baş barmaqlarla bir dəfə məsh edin.';

  @override
  String get wudu9T => 'Ayaqları yuyun';

  @override
  String get wudu9B =>
      'Sağ ayağı topuqla birlikdə üç dəfə yuyun, barmaqların arasını da, sonra solu.';

  @override
  String get wudu10T => 'Dəstəmazdan sonra dua';

  @override
  String get wudu10B =>
      'Şəhadət gətirin və Allahdan sizi təmizləməsini diləyin.';

  @override
  String get salah1T => 'Qibləyə dönün';

  @override
  String get salah1B =>
      'Dəstəmazlı halda qibləyə doğru durun və ürəyinizdə namaza niyyət edin.';

  @override
  String get salah2T => 'Giriş takbiri';

  @override
  String get salah2B =>
      'Əllərinizi qaldırın və başlamaq üçün Allahu Akbar deyin.';

  @override
  String get salah3T => 'Qiyam və qiraət';

  @override
  String get salah3B =>
      'Sağ əli sol əlin üstünə qoyun. Fatihə surəsini, sonra başqa bir surə və ya bir neçə ayə oxuyun.';

  @override
  String get salah4T => 'Rükü (rukoo)';

  @override
  String get salah4B =>
      'Allahu Akbar deyin və kürəyi düz, əlləri dizlərdə olaraq rükuya gedin.';

  @override
  String get salah5T => 'Rükudan qalxmaq';

  @override
  String get salah5B =>
      'Birinci ifadəni deyərək qalxın, düz dayananda ikincini deyin.';

  @override
  String get salah6T => 'Səcdə (sujood)';

  @override
  String get salah6B =>
      'Allahu Akbar deyin və alın və burun, hər iki ovuc, hər iki diz və ayaq barmaqları üstündə səcdə edin.';

  @override
  String get salah7T => 'İki səcdə arasında oturmaq';

  @override
  String get salah7B =>
      'Allahu Akbar deyin, qısa oturun, sonra eyni qaydada ikinci sujood edin. Bununla bir rak\'ah tamamlanır.';

  @override
  String get salah8T => 'Təşəhhüd (tashahhud)';

  @override
  String get salah8B =>
      'Hər ikinci rak\'ahdan sonra oturun və tashahhud oxuyun.';

  @override
  String get salah9T => 'Peyğəmbərə salavat';

  @override
  String get salah9B =>
      'Son oturuşda tashahhuddan sonra Peyğəmbərə ﷺ salavat gətirin.';

  @override
  String get salah10T => 'Bitirmə salamı (salam)';

  @override
  String get salah10B =>
      'Üzünüzü əvvəl sağa, sonra sola çevirərək hər dəfə As-salamu alaykum wa rahmatullah deyin.';

  @override
  String get salahRakahs =>
      'Fərz rak\'ahlar: Fəcr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer qılındı';
  }

  @override
  String get prayerDoneAccept => 'Allah namazınızı qəbul etsin';

  @override
  String prayerDoneToday(int count) {
    return 'Bu gün: $count/5 namaz';
  }

  @override
  String get prayerDoneAllFive => 'Bu gün beş vaxt namazın hamısı qılındı!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count həsənat';
  }

  @override
  String get prayerDoneContinue => 'Davam et';

  @override
  String get prayerDoneDouble => 'x2 · Reklama bax';

  @override
  String get prayerDoneDoubled => 'İkiqat artdı!';

  @override
  String get alarmStop => 'DAYAN';

  @override
  String get alarmSwipeHint => 'Dayandırmaq üçün yuxarı və ya aşağı sürüşdürün';

  @override
  String get alarmOpenApp => 'Tətbiqi aç';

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
  String get splashAdsNotice => 'Bu əməliyyatda reklamlar ola bilər';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr və $asr namazından sonra';
  }

  @override
  String get azkarDoneToday => 'Bu gün tamamlandı';

  @override
  String get skinsTitle => 'Dizaynlar';

  @override
  String get skinsSettingsSubtitle => 'Tətbiq dizaynları və təsbeh muncuqları';

  @override
  String get skinsTabApp => 'Tətbiq dizaynı';

  @override
  String get skinsTabBeads => 'Təsbeh muncuqları';

  @override
  String get skinEmerald => 'Zümrüd';

  @override
  String get skinEmeraldDesc => 'Dərin zümrüd və yumşaq qızıl';

  @override
  String get skinDesert => 'Səhra alacaqaranlığı';

  @override
  String get skinDesertDesc => 'İsti qum, kəhrəba işığı, qum təpələri';

  @override
  String get skinMedina => 'Mədinə gecəsi';

  @override
  String get skinMedinaDesc => 'Gecə indiqosu, aypara və ulduzlar';

  @override
  String get skinAndalus => 'Əndəlüs yaqutu';

  @override
  String get skinAndalusDesc =>
      'Bordo və qızılgül qızılı at nalı tağları altında';

  @override
  String get skinIsfahan => 'İsfahan kaşıları';

  @override
  String get skinIsfahanDesc => 'Səkkizguşəli ulduzlarla firuzəyi kaşı';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'Bir-birinə keçən dairələrlə bənövşəyi gecə';

  @override
  String get skinOnyxGold => 'Oniks və qızıl';

  @override
  String get skinOnyxGoldDesc => 'Qapqara, saf qızıl naxış və çərçivə';

  @override
  String get skinRamadan => 'Ramazan gecəsi';

  @override
  String get skinRamadanDesc =>
      'Kral mavisi, qızıl fənərlər, günbəzlər və aypara';

  @override
  String get beadWood => 'Ud ağacı';

  @override
  String get beadJade => 'Yaşıl nefrit';

  @override
  String get beadOnyx => 'Qara oniks';

  @override
  String get beadLapis => 'Lazurit';

  @override
  String get beadCarnelian => 'Qırmızı əqiq';

  @override
  String get beadPearl => 'Mirvari';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Firuzə';

  @override
  String get beadTigersEye => 'Pələng gözü';

  @override
  String get beadGolden => 'Qızıl filiqran';

  @override
  String get skinInUse => 'İstifadədədir';

  @override
  String get skinApply => 'Tətbiq et';

  @override
  String get skinFree => 'Pulsuz';

  @override
  String get skinLocked => 'Kilidli';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Həsənata çatın';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count zikrə çatın';
  }

  @override
  String get skinWatchAd => 'Reklama baxın: 3 gün sınayın';

  @override
  String get skinPremiumOnly => 'Yalnız Premium';

  @override
  String get skinGetPremium => 'Premium ilə həmişəlik açın';

  @override
  String get skinAdNotReady =>
      'Reklam hələ hazır deyil. Bir azdan yenidən cəhd edin.';

  @override
  String skinUnlockedToast(String name) {
    return '$name açıldı!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Həsənatınız: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Zikriniz: $count';
  }

  @override
  String get skinChooseBeads => 'Muncuqları seçin';

  @override
  String skinTrialLeft(String time) {
    return 'Sınaq · $time qalıb';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 günlük açıldı';
  }

  @override
  String get skinRamadanFreeHint => 'Hər Ramazanda pulsuz';

  @override
  String get skinsTabFrames => 'Çərçivələr';

  @override
  String get frameHint => 'Surə başlığının ətrafında çərçivə. Hamısı pulsuz.';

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
  String get frameNone => 'Çərçivəsiz';

  @override
  String get frameCartouche => 'Kartuş';

  @override
  String get frameClassic => 'Klassik qızıl';

  @override
  String get frameMihrab => 'Mehrab tağı';

  @override
  String get frameOttoman => 'Osmanlı';

  @override
  String get frameStar => 'Ulduzlu uclar';

  @override
  String get frameVine => 'Sarmaşıq naxışı';

  @override
  String get frameBeads => 'Mirvari haşiyə';

  @override
  String get frameRoyal => 'Kral tacı';

  @override
  String get notificationPermissionNeeded =>
      'Bu xatırlatmanı almaq üçün Ayarlarda bildirişlərə icazə verin.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Yeni temalar və muncuqlar: hamısını 7 gün pulsuz sınayın. $time qaldı';
  }

  @override
  String get newBadge => 'YENİ';

  @override
  String get iapSuccessTitle => 'Satınalma tamamlandı';

  @override
  String iapSuccessBody(String product) {
    return '$product artıq sizindir. Tətbiqi dəstəklədiyiniz üçün təşəkkür edirik!';
  }

  @override
  String get iapRestoredTitle => 'Satınalma bərpa olundu';

  @override
  String iapRestoredBody(String product) {
    return '$product bu cihazda yenidən aktivdir.';
  }

  @override
  String get iapFailedTitle => 'Satınalma alınmadı';

  @override
  String get iapFailedBody =>
      'Hesabınızdan pul çıxılmayıb. Bağlantınızı və ödəniş üsulunu yoxlayıb yenidən cəhd edin.';

  @override
  String get iapUnlockSkins => 'Bütün temalar və təsbeh muncuqları açıldı';

  @override
  String get iapChooseTheme => 'Tema seçin';

  @override
  String get hifzGuide =>
      'Əzbərləmək üçün bura toxunun: ayələri təkrarlayın və özünüzü yoxlamaq üçün mətni gizlədin';

  @override
  String get gotIt => 'Aydındır';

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
  String get alarmVibrateOnly => 'Bu namaz üçün yalnız vibrasiya';

  @override
  String get prayerAlertQuestion => 'Namaz vaxtları sizə necə xəbər versin?';

  @override
  String get prayerAlertAdhan => 'Azan';

  @override
  String get prayerAlertChangeLater =>
      'Bunu ana ekranda hər namaz üçün dəyişə bilərsiniz.';

  @override
  String get inviteFriends => 'Dostları dəvət et';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Dəvət etdiyin hər gün $points xal qazan';
  }

  @override
  String get inviteSheetTitle => 'Dostları dəvət et, xal qazan';

  @override
  String get inviteRewardYou => 'Sən, gündə bir dəfə';

  @override
  String get inviteRewardFriend => 'Dostun, quraşdırdıqda';

  @override
  String get inviteDoneToday => 'Bu gün alındı, sabah yenə gəl';

  @override
  String get inviteSheetBody =>
      'Quran Pro-nu paylaş ki, dostların heç bir namazı qaçırmasın. Xallar mövzuları və təsbeh muncuqlarını açır.';

  @override
  String get inviteShareButton => 'Dəvət linkini paylaş';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Əssəlamu aleykum! Azan, qiblə və Quran ilə namaz vaxtları üçün Quran Pro istifadə edirəm. Linkimlə quraşdır və $points pulsuz xal qazan: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Dostundan xoş gəldin hədiyyəsi';

  @override
  String get pointsTaskInvite => 'Dost dəvət et';

  @override
  String get appNewsSetting => 'Tətbiq xəbərləri';

  @override
  String get appNewsSettingSubtitle =>
      'Tətbiq yeniləmələri və arabir xatırlatmalar';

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
