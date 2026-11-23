// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get week => 'Hafta';

  @override
  String get month => 'Ay';

  @override
  String get lifetime => 'Ömür boyu';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'İşine kısa bir ara ver ve Allah için zaman ayır.';

  @override
  String get prayerAlarmDefaultName => 'Namaz';

  @override
  String productUnavailable(Object id) {
    return '$id ürünü satın alma için mevcut değil.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId satın alımı başarılı!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId satın alımı geri yüklendi!';
  }

  @override
  String daysCount(Object count) {
    return '$count Gün';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'SIRADAKİ: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Mekke’ye uzaklık: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes dakika sonra hatırlat';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName namazı vakti geldi';
  }

  @override
  String roundValue(Object round) {
    return 'Tur: $round';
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
    return 'Sayfa $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizip $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Ayet $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count ayet';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayet No: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current / $total Ayah';
  }

  @override
  String get selectSurah => 'Sure seç';

  @override
  String get meccan => 'MEKKİ';

  @override
  String get medinan => 'MEDENİ';

  @override
  String levelNumber(Object level) {
    return 'SEVİYE $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Bakara Suresi 2:238)';

  @override
  String get text1juz => '1 Cüz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 sayfa';

  @override
  String get text100dhikr => '100 Zikir';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 sayfa';

  @override
  String get text28cclearsky => '28°C - Açık Hava';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 sayfa';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Hakkında';

  @override
  String get aboutQuranPro => 'Quran Pro Hakkında';

  @override
  String get activity => 'Etkinlik';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Reklam yükleniyor. Lütfen biraz sonra tekrar dene.';

  @override
  String get addCustomDhikr => 'Özel zikir ekle';

  @override
  String get addCustomDhikr2 => 'Özel Zikir Ekle';

  @override
  String get addDhikr => 'Zikir Ekle';

  @override
  String get adjustPosition => 'KONUMU AYARLA';

  @override
  String get afternoon => 'ÖĞLEDEN SONRA';

  @override
  String get alMasjidAlHaram => 'Mescid-i Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'KIBLEYE HİZALI';

  @override
  String get allPraiseIsDueToAllah => 'Hamd Allah’a mahsustur';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Tüm premium özellikler indirimli fiyatla';

  @override
  String get allInOneQuranApp => 'Hepsi bir arada Quran uygulaması';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah bana yeter; O’ndan başka ilah yoktur';

  @override
  String get allahIsTheGreatest => 'Allah en büyüktür';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Konum izni ver veya yedek takvimi kullanmak için tekrar dene.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Namaz vakitleri ve günlük hatırlatmalar için bildirimlere izin ver.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Uygulamanın arka planda çalışmasına izin ver';

  @override
  String get app => 'Uygulama';

  @override
  String get arabic => 'Arapça';

  @override
  String get asr => 'İkindi';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'Ort.';

  @override
  String get ayah => 'Ayet';

  @override
  String get batteryOptimization => 'Pil Optimizasyonu';

  @override
  String get beautifulWidgets => 'Güzel Widgetlar';

  @override
  String get bestValue => 'EN İYİ DEĞER';

  @override
  String get blackOnyx => 'Siyah Oniks';

  @override
  String get bookmarks => 'Yer İşaretleri';

  @override
  String get brightIvoryInterface => 'Aydınlık fildişi arayüz';

  @override
  String get calculatingDistance => 'Mesafe hesaplanıyor...';

  @override
  String get calibrateYourDirection => 'Yönünü kalibre et';

  @override
  String get cancel => 'İptal';

  @override
  String get change => 'Değiştir';

  @override
  String get changeTasbihMode => 'Tasbih modu değişsin mi?';

  @override
  String get chooseDhikr => 'Zikir Seç';

  @override
  String get chooseDisplayLanguage => 'Görüntüleme dilini seç';

  @override
  String get chooseTheme => 'Tema Seç';

  @override
  String get chooseYourPreferredLanguage => 'Tercih ettiğin dili seç';

  @override
  String get clickOrSwipeToCount => 'Saymak için dokun veya kaydır';

  @override
  String get close => 'Kapat';

  @override
  String get closeCustomGoal => 'Özel hedefi kapat';

  @override
  String get completeAtLeast33Dhikr => 'En az 33 zikir tamamla';

  @override
  String get connectYourHeartWithTheHolyQuran => 'Kalbini Kur’an ile bağla.';

  @override
  String get continueReading => 'Okumaya Devam Et';

  @override
  String get countsPerRound => 'Tur başına sayım';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Koleksiyonunu usta işi manevi taşlarla oluştur.';

  @override
  String get current => 'GEÇERLİ';

  @override
  String get current2 => 'Geçerli';

  @override
  String get currentLocationToMecca => 'Mevcut konumdan Mekke’ye';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Mevcut ilerleme yeni mod için sıfırlanacak.';

  @override
  String get currentStreak => 'Mevcut Seri';

  @override
  String get custom => 'Özel';

  @override
  String get customDhikr => 'Özel zikir';

  @override
  String get customGoal => 'Özel Hedef';

  @override
  String get customPrayerSounds => 'Özel Namaz Sesleri';

  @override
  String get dailyGoal => 'Günlük Hedef';

  @override
  String get dailyQuests => 'Günlük Görevler';

  @override
  String get dailyQuranReminder => 'Günlük Quran hatırlatıcısı';

  @override
  String get dailyReminders => 'Günlük Hatırlatmalar';

  @override
  String get dailyTasbih => 'Günlük Tasbih';

  @override
  String get dark => 'Koyu';

  @override
  String get dawn => 'ŞAFAK';

  @override
  String get debug => 'Hata Ayıklama';

  @override
  String get dhikr => 'Zikir';

  @override
  String get dhikrActivity => 'Zikir etkinliği';

  @override
  String get dhuAlHijjah => 'Zilhicce';

  @override
  String get dhuAlQadah => 'Zilkade';

  @override
  String get dhuhr => 'Öğle';

  @override
  String get direction => 'YÖN';

  @override
  String get disableBatteryOptimization => 'Pil Optimizasyonunu Kapat';

  @override
  String get disableOptimization => 'OPTİMİZASYONU KAPAT';

  @override
  String get distance => 'MESAFE';

  @override
  String get e => 'D';

  @override
  String get eGHasbunallah => 'örn. HasbunAllah';

  @override
  String get east => 'Doğu';

  @override
  String get enableAutoStart => 'Otomatik başlatmayı aç';

  @override
  String get enableNotifications => 'Bildirimleri Aç';

  @override
  String get enableReminders => 'Hatırlatmaları Aç';

  @override
  String get english => 'İngilizce';

  @override
  String get enterYourName => 'Adını gir';

  @override
  String get equipped => 'KULLANILIYOR';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Daha iyi bir Quran deneyimi için ihtiyacın olan her şey.';

  @override
  String get fajr => 'Sabah';

  @override
  String get feedback => 'Geri Bildirim';

  @override
  String get first => 'İlk';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'En doğru sonuç için telefonunu düz tut ve manyetik nesnelerden uzak tut.';

  @override
  String get free => 'Ücretsiz';

  @override
  String get fullBundle => 'Tam Paket';

  @override
  String get getAnAdFreeExperienceForever => 'Sonsuza kadar reklamsız deneyim';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Okumayı hatırla ve düzenli kal.';

  @override
  String get getStarted => 'Başla';

  @override
  String get gloryAndPraiseBeToAllah => 'Allah’ı hamd ile tesbih ederim';

  @override
  String get gloryBeToAllah => 'Allah’ı tesbih ederim';

  @override
  String get gloryBeToAllahTheMagnificent => 'Yüce Allah’ı tesbih ederim';

  @override
  String get goToHome => 'Ana Sayfaya Git';

  @override
  String get goldenEngraved => 'Altın İşlemeli';

  @override
  String get greenJade => 'Yeşil Yeşim';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hanoi, Vietnam';

  @override
  String get haptic => 'Titreşim';

  @override
  String get hasanatHub => 'Hasenat Merkezi';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get howYourDataIsHandled => 'Verilerin nasıl işlenir';

  @override
  String get iSeekForgivenessFromAllah => 'Allah’tan bağışlanma dilerim';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Kovulmuş şeytandan Allah’a sığınırım';

  @override
  String get immediateAlerts => 'Anında uyarılar';

  @override
  String get inTheNameOfAllah => 'Allah’ın adıyla';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Biz şüphesiz Allah’a aitiz ve O’na döneceğiz';

  @override
  String get innaLillahiWaInnaIlayhiRajiun =>
      'Inna lillahi wa inna ilayhi rajiun';

  @override
  String get isha => 'Yatsı';

  @override
  String get jumadaAlAwwal => 'Cemaziyelevvel';

  @override
  String get jumadaAlThani => 'Cemaziyelahir';

  @override
  String get juz => 'CÜZ';

  @override
  String get juz2 => 'Cüz';

  @override
  String get keepAdhanAlarmsReliable => 'Ezan alarmlarını güvenilir tut';

  @override
  String get keepItUpYouReDoingGreat => 'Böyle devam et! Harika gidiyorsun.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Uygulama kapalıyken bile ezan bildirimleri güvenilir kalsın.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Dil';

  @override
  String get lapisLazuli => 'Lapis Lazuli';

  @override
  String get last7Days => 'Son 7 Gün';

  @override
  String get later => 'SONRA';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Quran ile güzel yolculuğuna başlayalım.';

  @override
  String get letSPersonalizeYourExperience => 'Deneyimini\nkişiselleştirelim';

  @override
  String get light => 'Açık';

  @override
  String get lightMode => 'Açık Mod';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Bugün istediğin Ayeti dinle veya oku';

  @override
  String get locating => 'Konum alınıyor...';

  @override
  String get location => 'Konum';

  @override
  String get locationPermissionsAreDenied => 'Konum izinleri reddedildi';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Konum izinleri kalıcı olarak reddedildi.';

  @override
  String get locationServicesAreDisabled => 'Konum servisleri kapalı.';

  @override
  String get longestStreak => 'En uzun seri';

  @override
  String get maghrib => 'Akşam';

  @override
  String get maybeLater => 'Belki sonra';

  @override
  String get meccaSaudiArabia => 'Mekke, Suudi Arabistan';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => 'Rabbim, bağışla ve merhamet et';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Rabbim, bana indireceğin her hayra muhtacım';

  @override
  String get myLordIncreaseMeInKnowledge => 'Rabbim, ilmimi artır';

  @override
  String get myLordMakeItEasyAndDoNot => 'Rabbim, kolaylaştır ve zorlaştırma';

  @override
  String get n => 'K';

  @override
  String get nameOptional => 'Ad (İsteğe bağlı)';

  @override
  String get next => 'İleri';

  @override
  String get nextDhikr => 'Sonraki zikir';

  @override
  String get nextPrayer => 'SONRAKİ NAMAZ';

  @override
  String get night => 'GECE';

  @override
  String get nightEmeraldInterface => 'Gece zümrüt arayüz';

  @override
  String get noBookmarksYet => 'Henüz yer işareti yok';

  @override
  String get noon => 'ÖĞLE';

  @override
  String get north => 'Kuzey';

  @override
  String get northeast => 'Kuzeydoğu';

  @override
  String get northwest => 'Kuzeybatı';

  @override
  String get notificationsAlarm => 'Bildirimler & Alarm';

  @override
  String get notificationsForPrayerTimes => 'Namaz vakitleri için bildirimler';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Allah’ım, Muhammed’e salât eyle';

  @override
  String get oEverLivingOSustainer => 'Ey Hayy olan, ey Kayyûm olan';

  @override
  String get openAutoStart => 'OTOMATİK BAŞLATMAYI AÇ';

  @override
  String get optimizeAdhanPerformance => 'Ezan Performansını Optimize Et';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Rabbimiz, bize bu dünyada iyilik ver';

  @override
  String get page => 'SAYFA';

  @override
  String get pearl => 'İnci';

  @override
  String get personalizeYourAdhanNotifications =>
      'Ezan bildirimlerini kişiselleştir';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Hamd, âlemlerin Rabbi olan Allah’a mahsustur';

  @override
  String get prayerAlarms => 'Namaz Alarmları';

  @override
  String get prayerSchedule => 'Namaz Takvimi';

  @override
  String get prayerTimeNotifications => 'Namaz vakti bildirimleri';

  @override
  String get prayerTimesAreLoading => 'Namaz vakitleri yükleniyor';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Namaz Vakitleri, Kıble, Kur’an okuma ve Tesbih tek bir günlük yardımcıda.';

  @override
  String get prayerQuranQibla => 'NAMAZ • KUR’AN • KIBLE';

  @override
  String get premiumThemes => 'Premium Temalar';

  @override
  String get preparingYourSpiritualJourney =>
      'Manevi yolculuğun hazırlanıyor...';

  @override
  String get previousDhikr => 'Önceki zikir';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get qibla => 'Kıble';

  @override
  String get qiblaFinder => 'Kıble Bulucu';

  @override
  String get qiblaMap => 'Kıble Haritası';

  @override
  String get quran => 'Kur’an';

  @override
  String get quranPlayback => 'Kur’an Çalma';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro; Namaz Vakitleri, Kıble, Kur’an okuma ve Tesbih’i tek bir basit günlük yardımcıda birleştirir.';

  @override
  String get quranProPreferences => 'Quran Pro tercihleri';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro, tanıtım ve ilerleme tercihlerini bu cihazda yerel olarak saklar. Kararlılığı ve kaliteyi geliştirmek için analitik kullanılabilir.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro, Tesbih ilerlemeni bu cihazda yerel olarak saklar. Uygulama kararlılığını ve ürün kalitesini geliştirmek için analitik kullanılabilir.';

  @override
  String get quranRecitation => 'Quran Tilaveti';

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
  String get rabiAlAwwal => 'Rebiülevvel';

  @override
  String get rabiAlThani => 'Rebiülahir';

  @override
  String get rateApp => 'Uygulamayı değerlendir';

  @override
  String get rateQuranPro => 'Quran Pro’yu değerlendir';

  @override
  String get readListen => 'Oku & Dinle';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Kur’an’ı güzel tilavetlerle oku.';

  @override
  String get recent => 'Son';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo ve Huawei için önerilir';

  @override
  String get redCarnelian => 'Kırmızı Akik';

  @override
  String get remindMeAt => 'Bana Şu Saatte Hatırlat';

  @override
  String get removeAds => 'Reklamları Kaldır';

  @override
  String get requestingLocationPermission => 'Konum izni isteniyor...';

  @override
  String get reset => 'Sıfırla';

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get returnToCompass => 'Pusulaya Dön';

  @override
  String get s => 'G';

  @override
  String get save => 'Kaydet';

  @override
  String get saveGoal => 'Hedefi Kaydet';

  @override
  String get searchSurahNumberArabic => 'Sure, numara, Arapça ara...';

  @override
  String get searchSurah => 'Sure ara...';

  @override
  String get selectLanguage => 'Dil Seç';

  @override
  String get selectTheThemeYouLike => 'Beğendiğin temayı seç';

  @override
  String get selectYourBead => 'Maniğini Seç';

  @override
  String get shop => 'Mağaza';

  @override
  String get shopCustomization => 'Mağaza & Kişiselleştirme';

  @override
  String get sound => 'Ses';

  @override
  String get south => 'Güney';

  @override
  String get southeast => 'Güneydoğu';

  @override
  String get southwest => 'Güneybatı';

  @override
  String get specialOccasionsAndMore => 'Özel günler ve daha fazlası';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Mağaza değerlendirmesi, yayın listelemesi hazır olduğunda bağlanacak.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'GÜN BATIMI';

  @override
  String get supportQuranProOnTheStore => 'Quran Pro’yu mağazada destekle';

  @override
  String get surah => 'Sure';

  @override
  String get tasbih => 'Tesbih';

  @override
  String get tasbihSettings => 'Tesbih Ayarları';

  @override
  String get tellUsWhatToImprove => 'Neyi geliştirelim bize söyle';

  @override
  String get termsOfUse => 'Kullanım Şartları';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro’yu kullandığın için teşekkürler. Mağaza değerlendirmesi, yayın mağaza listelemesi hazır olduğunda bağlanacak.';

  @override
  String get thereIsNoDeityExceptAllah => 'Allah’tan başka ilah yoktur';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Güç ve kuvvet ancak Allah iledir';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Bu, hatırlatmaları kişiselleştirmemize ve ilerlemeni takip etmemize yardımcı olur.';

  @override
  String get tigerSEye => 'Kaplan Gözü';

  @override
  String get today => 'Bugün';

  @override
  String get total => 'Toplam';

  @override
  String get totalHasanat => 'TOPLAM HASENAT';

  @override
  String get trackProgress => 'İlerlemeyi Takip Et';

  @override
  String get trackYourReadingAndAchievements =>
      'Okumalarını ve başarılarını takip et.';

  @override
  String get tryAgain => 'Tekrar Dene';

  @override
  String get undo => 'Geri Al';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Tüm uygulama temalarının ve kişiselleştirmelerin kilidini aç';

  @override
  String get usageGuidelines => 'Kullanım kuralları';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro’yu kişisel ibadet, öğrenme ve günlük İslami rutinlerin için saygıyla kullan.';

  @override
  String get viewAll => 'Tümünü Gör';

  @override
  String get w => 'B';

  @override
  String get welcome => 'Hoş Geldin';

  @override
  String get west => 'Batı';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Hazırsın!';

  @override
  String get yourProgress => 'İlerlemen';

  @override
  String get continueLabel => 'Devam Et';

  @override
  String get amethyst => 'Ametist';

  @override
  String get indonesian => 'Endonezce';

  @override
  String get turkish => 'Türkçe';

  @override
  String get vietnamese => 'Vietnamca';

  @override
  String get turquoise => 'Turkuaz';

  @override
  String get wood => 'Ahşap';

  @override
  String get left => 'left';

  @override
  String get stayInspiredOnYourHomeScreen => 'Ana ekranında ilham al.';

  @override
  String get settings => 'Ayarlar';

  @override
  String get rounds => 'Tur';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Namaz hatırlatıcıları ve tam ekran alarm';

  @override
  String get holyMessage => 'Günlük Hatırlatma';

  @override
  String get allSettingsInOnePlace => 'Tüm uygulama ayarları tek yerde';

  @override
  String get aboutQuranProDescription =>
      'Namaz vakitleri, Kıble, Quran okuma ve Tesbih tek bir günlük yol arkadaşında.';

  @override
  String get feedbackDescription =>
      'support@quranpro.app adresine geri bildirim gönderin. Önerileriniz Namaz, Quran, Kıble ve Tesbih\'i geliştirmeye yardımcı olur.';

  @override
  String get stopAudio => 'Sesi durdur';

  @override
  String get previousAyah => 'Önceki ayah';

  @override
  String get nextAyah => 'Sonraki ayah';

  @override
  String get reminderRing => 'Ses açık';

  @override
  String get reminderVibrate => 'Yalnızca titreşim';

  @override
  String get reminderSilent => 'Kapalı';

  @override
  String get darkMode => 'Karanlık mod';

  @override
  String get unlimited => 'Sınırsız';

  @override
  String get skip => 'Atla';

  @override
  String get productUnavailableFriendly =>
      'Bu ürün şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get restorePurchases => 'Satın alımları geri yükle';

  @override
  String get calibratingCompass =>
      'Kalibre ediliyor… telefonunuzu 8 şeklinde hareket ettirin';

  @override
  String get estimatedLocation => 'Tahmini konum';

  @override
  String get exploreMore => 'Keşfet';

  @override
  String get namesOfAllah => 'Allah\'ın 99 İsmi';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'İsim veya anlam ara';

  @override
  String get noNamesFound => 'İsim bulunamadı';

  @override
  String get islamicCalendar => 'İslami Takvim';

  @override
  String get hijriCalendarSubtitle => 'Hijri tarihler ve İslami etkinlikler';

  @override
  String get upcomingIslamicEvents => 'Yaklaşan etkinlikler';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün sonra',
      one: 'Yarın',
      zero: 'Bugün',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Hicri Yılbaşı';

  @override
  String get eventAshura => 'Aşure Günü';

  @override
  String get eventMawlid => 'Mevlid Kandili';

  @override
  String get eventIsraMiraj => 'İsra ve Mi\'rac';

  @override
  String get eventMidShaban => 'Berat Kandili';

  @override
  String get eventRamadanStart => 'Ramadan Başlangıcı';

  @override
  String get eventLaylatAlQadr => 'Kadir Gecesi';

  @override
  String get eventEidAlFitr => 'Ramazan Bayramı';

  @override
  String get eventArafah => 'Arafat Günü';

  @override
  String get eventEidAlAdha => 'Kurban Bayramı';

  @override
  String get hijriDateNote =>
      'Hijri tarihler hesaplanmıştır (Ümmülkura) ve bulunduğunuz yerdeki hilal gözleminden bir gün farklı olabilir.';

  @override
  String get holyMessageText1 =>
      'Sizin en hayırlınız, ahlakı en güzel olanınızdır. (Sahih Buhari)';

  @override
  String get holyMessageText2 =>
      'Allah sizin suretlerinize ve mallarınıza bakmaz; kalplerinize ve amellerinize bakar. (Müslim)';

  @override
  String get holyMessageText3 =>
      'Allah\'a en sevimli gelen ameller, az da olsa devamlı olanlardır. (Buhari)';

  @override
  String get holyMessageText4 =>
      'Yumuşak huyluluk imanın bir alametidir; yumuşak huylu olmayanın imanı yoktur. (Müslim)';

  @override
  String get holyMessageText5 => 'Ya hayır söyle ya da sus. (Buhari)';

  @override
  String get aboutTagline =>
      'Namaz, Quran ve Allah\'ı anma yolunda günlük yol arkadaşınız.';

  @override
  String get aboutFeaturesTitle => 'İçinde neler var';

  @override
  String get aboutFeaturePrayerTitle => 'Namaz vakitleri ve Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Konumunuza göre doğru vakitler ve tam ekran Adhan alarmları.';

  @override
  String get aboutFeatureQiblaTitle => 'Kıble yönü';

  @override
  String get aboutFeatureQiblaBody =>
      'Nerede olursanız olun Kabe\'yi gösteren pusula.';

  @override
  String get aboutFeatureQuranTitle => 'Quran oku';

  @override
  String get aboutFeatureQuranBody =>
      '114 sûrenin tamamı ve kaldığınız yerden devam etmek için yer imleri.';

  @override
  String get aboutFeatureTasbihTitle => 'Dijital Tesbih';

  @override
  String get aboutFeatureTasbihBody => 'Zikrinizi tek dokunuşla sayın.';

  @override
  String get aboutFeatureNamesTitle => '99 İsim ve İslami takvim';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, Hijri tarihler ve İslami bayramlar.';

  @override
  String get aboutFeatureReminderTitle => 'Günlük hatırlatmalar ve seriler';

  @override
  String get aboutFeatureReminderBody =>
      'Her gün bir hadis ve düzenli kalmanıza yardımcı olan seriler.';

  @override
  String get prayerTracker => 'Namaz Takibi';

  @override
  String get prayerTrackerSubtitle => 'Kıldığınız namazları işaretleyin';

  @override
  String prayedToday(int count) {
    return 'Bugün $count/5 kılındı';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer kılındı olarak işaretle';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer vakti henüz girmedi';
  }

  @override
  String prayedHasanat(String prayer) {
    return '$prayer kılındı olarak işaretlendi (+10 hasenat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük seri',
      one: '1 günlük seri',
      zero: 'Henüz seri yok',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Tamamlama';

  @override
  String get totalPrayersLogged => 'Kaydedilen namaz';

  @override
  String get todayPrayers => 'Bugün';

  @override
  String get fullDayStreakHint =>
      'Seri, beş vaktin de işaretlendiği günleri sayar.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Reklamlara takılmadan ibadetinize tam odaklanın.';

  @override
  String get paywallChoosePlan => 'Planınızı seçin';

  @override
  String paywallContinue(String price) {
    return 'Devam · $price';
  }

  @override
  String get paywallOneTimeNote => 'Tek seferlik ödeme. Abonelik değildir.';

  @override
  String get paywallBenefitNoAds => 'Hiçbir ekranda reklam yok';

  @override
  String get paywallBenefitFocus => 'Kesintisiz Quran okuyun ve namaz kılın';

  @override
  String get paywallBenefitLifetime => 'Bir kez öde, sonsuza dek kullan';

  @override
  String get paywallBenefitSupport =>
      'Quran Pro\'nun gelecekteki güncellemelerine destek ol';

  @override
  String get paywallLifetime => 'Ömür boyu';

  @override
  String get periodModeTitle => 'Adet modu';

  @override
  String get periodModeOff =>
      'Namaz kılmadığınız günlerde takibi duraklatın. Seriniz korunur.';

  @override
  String periodModeOn(String date) {
    return '$date tarihinden beri açık. Bu günler serinizi bozmaz.';
  }

  @override
  String get periodExcusedDay => 'Mazeretli';

  @override
  String get periodLongPressHint =>
      'Mazeretli gün olarak işaretlemek için bir tarihe uzun basın.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Bugün cuma: Jumu\'ah\'a hazırlanın ve Surah Al-Kahf okuyun.';

  @override
  String get fridayReminderSetting => 'Cuma hatırlatıcısı';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah ve Surah Al-Kahf, cuma 10:00';

  @override
  String get azkarMorning => 'Sabah Azkar';

  @override
  String get azkarEvening => 'Akşam Azkar';

  @override
  String get azkarMorningReminderBody => 'Güne sabah zikriyle başlayın.';

  @override
  String get azkarEveningReminderBody => 'Akşam zikri vakti.';

  @override
  String get azkarReminderSetting => 'Azkar hatırlatıcıları';

  @override
  String get azkarReminderSettingSubtitle => 'Sabah 7:00 ve akşam 17:00';

  @override
  String get islamicRemindersChannel => 'İslami hatırlatmalar';

  @override
  String get addHomeWidget => 'Ana ekrana widget ekle';

  @override
  String get addHomeWidgetSubtitle => 'Sonraki namaz ve geri sayım tek bakışta';

  @override
  String get addHomeWidgetUnsupported =>
      'Başlatıcınız uygulamadan widget eklemeyi desteklemiyor. Ana ekrana uzun basın, Widget\'ları açın ve Quran Pro\'yu seçin.';

  @override
  String get countdownNotification => 'Bildirimlerde geri sayım';

  @override
  String get countdownNotificationSubtitle =>
      'Sonraki namazı ve kalan süreyi bildirim çubuğunda tutun';

  @override
  String get azkarTitle => 'Duas ve Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim\'den günlük zikirler';

  @override
  String azkarCount(int count) {
    return '$count azkar';
  }

  @override
  String azkarRepeat(int count) {
    return '$count× tekrarla';
  }

  @override
  String get azkarTapToCount => 'Saymak için karta dokunun';

  @override
  String get azkarDone => 'Tamam';

  @override
  String get azkarAllDone => 'Hepsi tamam. Allah kabul etsin.';

  @override
  String get azkarReset => 'Baştan başla';

  @override
  String azkarSource(String source) {
    return 'Kaynak: $source';
  }

  @override
  String get azkarCatMorning => 'Sabah';

  @override
  String get azkarCatEvening => 'Akşam';

  @override
  String get azkarCatAfterPrayer => 'Namazdan sonra';

  @override
  String get azkarCatSleep => 'Uykudan önce';

  @override
  String get azkarCatWaking => 'Uyanınca';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => 'Cami';

  @override
  String get azkarCatHome => 'Evden çıkarken ve girerken';

  @override
  String get azkarCatFood => 'Yemek';

  @override
  String get azkarCatTravel => 'Yolculuk';

  @override
  String get azkarCatDistress => 'Kaygı ve sıkıntı';

  @override
  String get azkarCatForgiveness => 'Af dileme';

  @override
  String get azkarCatPraise => 'Allah\'ı tesbih etme';

  @override
  String get widgetPromptTitle => 'Ana ekranınızda namaz vakitleri';

  @override
  String get widgetPromptBody =>
      'Uygulamayı açmadan sonraki namazı ve canlı geri sayımı görün.';

  @override
  String get widgetPromptAdd => 'Widget ekle';

  @override
  String get widgetPromptLater => 'Belki sonra';

  @override
  String get khatmTitle => 'Khatm planlayıcı';

  @override
  String get khatmSubtitle => 'Quran\'ın tamamını planlı şekilde bitirin';

  @override
  String get khatmChoosePlan => 'Quran\'ı şu sürede bitir';

  @override
  String khatmDays(int days) {
    return '$days gün';
  }

  @override
  String get khatmStart => 'Planı başlat';

  @override
  String get khatmToday => 'Bugünkü okuma';

  @override
  String khatmPages(int from, int to) {
    return '$from – $to. sayfalar';
  }

  @override
  String get khatmMarkDone => 'Bugünkü bölümü okudum';

  @override
  String get khatmTodayDone => 'Bugünkü bölüm tamamlandı';

  @override
  String khatmProgress(int page) {
    return '$page / 604 sayfa';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days gün kaldı';
  }

  @override
  String get khatmCurrentPage => 'Okunan sayfa';

  @override
  String get khatmFinished => 'Quran\'ı bitirdiniz! Allah kabul etsin.';

  @override
  String get khatmStartAgain => 'Yeni bir khatm başlat';

  @override
  String khatmCompleted(int count) {
    return 'Tamamlanan khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Planı değiştir';

  @override
  String get qadaTitle => 'Qada namazları';

  @override
  String get qadaSubtitle => 'Kaza edilecek kaçırılan namazları takip edin';

  @override
  String qadaOwedTotal(int count) {
    return 'Kaza edilecek $count namaz';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count kaza edildi';
  }

  @override
  String get qadaMakeUp => 'Biri kaza edildi';

  @override
  String get qadaEstimate => 'Kaçırılan günleri ekle';

  @override
  String get qadaEstimateHint => 'Her gün için her namazdan bir tane ekler';

  @override
  String get qadaDaysField => 'Gün';

  @override
  String get qadaAdd => 'Ekle';

  @override
  String khatmPerDay(int pages) {
    return 'Günde yaklaşık $pages sayfa';
  }

  @override
  String get zakatTitle => 'Zakat hesaplayıcı';

  @override
  String get zakatSubtitle => 'Nisab üzerindeki birikimin %2,5\'i';

  @override
  String get zakatAssets => 'Sahip olduklarınız';

  @override
  String get zakatCash => 'Nakit ve banka bakiyeleri';

  @override
  String get zakatGoldGrams => 'Altın (gram)';

  @override
  String get zakatSilverGrams => 'Gümüş (gram)';

  @override
  String get zakatInvestments => 'Yatırımlar ve ticari mallar';

  @override
  String get zakatReceivables => 'Alacaklarınız';

  @override
  String get zakatDebts => 'Vadesi gelmiş borçlar';

  @override
  String get zakatPrices => 'Bugünkü fiyatlar (gram başına)';

  @override
  String get zakatGoldPrice => 'Altın fiyatı';

  @override
  String get zakatSilverPrice => 'Gümüş fiyatı';

  @override
  String get zakatNisabBasis => 'Nisab esası';

  @override
  String get zakatGoldNisab => 'Altın (85 g)';

  @override
  String get zakatSilverNisab => 'Gümüş (595 g)';

  @override
  String get zakatNetWealth => 'Zakata tabi servet';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => 'Ödenecek Zakat';

  @override
  String get zakatBelowNisab => 'Nisab altında: zakat gerekmez.';

  @override
  String get zakatNeedPrice =>
      'Nisabı hesaplamak için altın veya gümüş fiyatını girin.';

  @override
  String get zakatDisclaimer =>
      'Zakat, tam bir kameri yıl boyunca elde tutulan servet için gerekir. Özel durumlarda bir âlime danışın.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar ve oruçlarınız';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan\'a $days gün';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan\'ın $day. günü';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor sona erer';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar\'a kalan';

  @override
  String get ramadanUntilSuhoor => 'Suhoor bitimine kalan';

  @override
  String get ramadanFastLog => 'Oruçlarım';

  @override
  String ramadanFastCount(int count, int total) {
    return '$count / $total gün oruç tutuldu';
  }

  @override
  String get ramadanFastHint =>
      'Oruç tutulduğunu işaretlemek için bir güne dokunun.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor hatırlatıcısı';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Ramadan boyunca Fajr\'dan 45 dakika önce';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor vakti';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr saat $time. O vakte kadar yiyip için.';
  }

  @override
  String get ramadanNeedLocation =>
      'Suhoor ve Iftar için namaz vakitleri gerekir.';

  @override
  String get ramadanDuaIftar => 'Iftar duası';

  @override
  String get azkarCatIftar => 'Orucu açma';

  @override
  String get verseOfTheDay => 'Günün ayahı';

  @override
  String get shortcutsNow => 'Şimdilik';

  @override
  String get shortcutKhatmToday => 'Bugünkü Quran okuması';

  @override
  String get shortcutStartKhatm => 'Khatm planla';

  @override
  String get hifzTitle => 'Ezberle';

  @override
  String get hifzSubtitle => 'Ayetleri aklınızda kalana kadar tekrarlayın';

  @override
  String hifzRange(int from, int to) {
    return 'Ayetler $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Her ayeti tekrarla';

  @override
  String get hifzRounds => 'Tüm aralığı tekrarla';

  @override
  String get hifzEndless => 'Ben durdurana kadar';

  @override
  String get hifzHideText => 'Arapça metni gizle';

  @override
  String get hifzHideTextHint => 'Kendinizi denemek için bir ayete dokunun';

  @override
  String get hifzStart => 'Ezberlemeye başla';

  @override
  String get hifzStop => 'Durdur';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayet $ayah · $rep/$reps · tur $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu ve Namaz rehberi';

  @override
  String get guideSubtitle => 'Adım adım';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Namaz';

  @override
  String get guideNote =>
      'Yaygın Sünni uygulamayı izler. Bazı ayrıntılar mezhepler arasında farklılık gösterir; öğrendiğiniz şekilde uygulayın.';

  @override
  String guideStep(int n) {
    return 'Adım $n';
  }

  @override
  String get wudu1T => 'Niyet ve Bismillah';

  @override
  String get wudu1B =>
      'Kalbinizle wudu almaya niyet edin, sonra Bismillah deyin.';

  @override
  String get wudu2T => 'Elleri yıkayın';

  @override
  String get wudu2B =>
      'Her iki eli bileklere kadar, parmak aralarını da yıkayarak üç kez yıkayın.';

  @override
  String get wudu3T => 'Ağzı çalkalayın';

  @override
  String get wudu3B => 'Ağza su alın, çalkalayıp dışarı atın; üç kez yapın.';

  @override
  String get wudu4T => 'Burna su verin';

  @override
  String get wudu4B =>
      'Sağ elle buruna su çekin, sol elle sümkürün; üç kez yapın.';

  @override
  String get wudu5T => 'Yüzü yıkayın';

  @override
  String get wudu5B =>
      'Alnın saç başlangıcından çeneye, kulaktan kulağa tüm yüzü üç kez yıkayın.';

  @override
  String get wudu6T => 'Kolları yıkayın';

  @override
  String get wudu6B =>
      'Sağ kolu parmak uçlarından dirsek dahil üç kez yıkayın, sonra sol kolu.';

  @override
  String get wudu7T => 'Başı mesh edin';

  @override
  String get wudu7B =>
      'Islak ellerle başı önden arkaya ve tekrar öne doğru bir kez mesh edin.';

  @override
  String get wudu8T => 'Kulakları mesh edin';

  @override
  String get wudu8B =>
      'Kulakların içini şahadet parmaklarıyla, arkasını başparmaklarla bir kez mesh edin.';

  @override
  String get wudu9T => 'Ayakları yıkayın';

  @override
  String get wudu9B =>
      'Sağ ayağı topuk kemiği dahil, parmak aralarını da yıkayarak üç kez yıkayın, sonra sol ayağı.';

  @override
  String get wudu10T => 'Wudu sonrası Dua';

  @override
  String get wudu10B =>
      'Şehadet getirin ve Allah\'tan sizi temizlemesini dileyin.';

  @override
  String get salah1T => 'Kıbleye dönün';

  @override
  String get salah1B =>
      'Wudulu olarak Kıble\'ye dönüp ayakta durun ve kalbinizle namaza niyet edin.';

  @override
  String get salah2T => 'İftitah tekbiri';

  @override
  String get salah2B => 'Ellerinizi kaldırıp başlamak için Allahu Ekber deyin.';

  @override
  String get salah3T => 'Kıyam ve kıraat';

  @override
  String get salah3B =>
      'Sağ elinizi sol elinizin üzerine koyun. Fatiha Suresi\'ni, ardından başka bir sure veya birkaç ayet okuyun.';

  @override
  String get salah4T => 'Rükû';

  @override
  String get salah4B =>
      'Allahu Ekber deyip sırtınız düz, elleriniz dizlerinizde olacak şekilde rükûya gidin.';

  @override
  String get salah5T => 'Rükûdan doğrulma';

  @override
  String get salah5B =>
      'Birinci ifadeyi söyleyerek doğrulun, tam ayakta ikinciyi söyleyin.';

  @override
  String get salah6T => 'Secde';

  @override
  String get salah6B =>
      'Allahu Ekber deyip alın ve burun, iki avuç, iki diz ve ayak parmakları yere gelecek şekilde secde edin.';

  @override
  String get salah7T => 'İki secde arası oturuş';

  @override
  String get salah7B =>
      'Allahu Ekber deyip kısaca oturun, sonra aynı şekilde ikinci secdeyi yapın. Bu bir rekâtı tamamlar.';

  @override
  String get salah8T => 'Teşehhüd';

  @override
  String get salah8B => 'Her ikinci rekâttan sonra oturup teşehhüdü okuyun.';

  @override
  String get salah9T => 'Peygamber\'e salavat';

  @override
  String get salah9B =>
      'Son oturuşta teşehhüdden sonra Peygamber ﷺ\'e salavat getirin.';

  @override
  String get salah10T => 'Selam ile bitirme';

  @override
  String get salah10B =>
      'Yüzünüzü önce sağa, sonra sola çevirip her seferinde Esselamu aleyküm ve rahmetullah deyin.';

  @override
  String get salahRakahs =>
      'Farz rekâtlar: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer kılındı';
  }

  @override
  String get prayerDoneAccept => 'Allah namazınızı kabul etsin';

  @override
  String prayerDoneToday(int count) {
    return 'Bugün: $count/5 namaz';
  }

  @override
  String get prayerDoneAllFive => 'Bugünün beş vakit namazı tamamlandı!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count sevap';
  }

  @override
  String get prayerDoneContinue => 'Devam';

  @override
  String get prayerDoneDouble => 'x2 · Reklam izle';

  @override
  String get prayerDoneDoubled => 'İkiye katlandı!';
}
