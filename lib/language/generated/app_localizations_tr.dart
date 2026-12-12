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
  String get notificationsEnabled => 'Bildirimler açık';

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
  String get privacyChoices => 'Gizlilik tercihleri';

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
  String get left => 'kaldı';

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
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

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
  String get dailyToolkit => 'Günlük İslami Araçlar';

  @override
  String get toolkitMore => 'Daha fazla';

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
  String get calendarHijri => 'Hicri';

  @override
  String get calendarGregorian => 'Miladi';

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
  String get tapTimelineToMark => 'İşaretlemek için bir namaz vaktine dokunun';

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

  @override
  String get alarmStop => 'DURDUR';

  @override
  String get alarmSwipeHint => 'Durdurmak için yukarı veya aşağı kaydırın';

  @override
  String get alarmOpenApp => 'Uygulamayı aç';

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
  String get splashAdsNotice => 'Bu işlem reklam içerebilir';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr ve $asr sonrası';
  }

  @override
  String get azkarDoneToday => 'Bugün tamamlandı';

  @override
  String get skinsTitle => 'Temalar';

  @override
  String get skinsSettingsSubtitle => 'Uygulama temaları ve tesbih taneleri';

  @override
  String get skinsTabApp => 'Uygulama teması';

  @override
  String get skinsTabBeads => 'Tesbih taneleri';

  @override
  String get skinEmerald => 'Zümrüt';

  @override
  String get skinEmeraldDesc => 'Yumuşak altınlı koyu zümrüt';

  @override
  String get skinDesert => 'Çöl Alacası';

  @override
  String get skinDesertDesc => 'Sıcak kum, kehribar ışık, kum tepeleri';

  @override
  String get skinMedina => 'Medine Gecesi';

  @override
  String get skinMedinaDesc => 'Gece yarısı laciverti, hilal ve yıldızlar';

  @override
  String get skinAndalus => 'Endülüs Yakutu';

  @override
  String get skinAndalusDesc => 'At nalı kemerler altında bordo ve pembe altın';

  @override
  String get skinIsfahan => 'İsfahan Çinileri';

  @override
  String get skinIsfahanDesc => 'Sekiz köşeli yıldızlı turkuaz çini işi';

  @override
  String get skinAmethyst => 'Ametist';

  @override
  String get skinAmethystDesc => 'İç içe geçmiş dairelerle mor gece';

  @override
  String get skinOnyxGold => 'Oniks ve Altın';

  @override
  String get skinOnyxGoldDesc => 'Simsiyah, saf altın kafes ve çerçeve';

  @override
  String get skinRamadan => 'Ramazan Gecesi';

  @override
  String get skinRamadanDesc =>
      'Kraliyet mavisi, altın fenerler, kubbeler ve hilal';

  @override
  String get beadWood => 'Ödağacı';

  @override
  String get beadJade => 'Yeşil Yeşim';

  @override
  String get beadOnyx => 'Siyah Oniks';

  @override
  String get beadLapis => 'Lapis Lazuli';

  @override
  String get beadCarnelian => 'Kırmızı Akik';

  @override
  String get beadPearl => 'İnci';

  @override
  String get beadAmethyst => 'Ametist';

  @override
  String get beadTurquoise => 'Turkuaz';

  @override
  String get beadTigersEye => 'Kaplan Gözü';

  @override
  String get beadGolden => 'Altın Telkari';

  @override
  String get skinInUse => 'Kullanımda';

  @override
  String get skinApply => 'Uygula';

  @override
  String get skinFree => 'Ücretsiz';

  @override
  String get skinLocked => 'Kilitli';

  @override
  String skinUnlockHasanat(String count) {
    return '$count Sevap\'a ulaş';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count zikre ulaş';
  }

  @override
  String get skinWatchAd => 'Reklam izle: 3 gün dene';

  @override
  String get skinPremiumOnly => 'Yalnızca Premium';

  @override
  String get skinGetPremium => 'Premium ile sonsuza dek aç';

  @override
  String get skinAdNotReady =>
      'Reklam henüz hazır değil. Lütfen biraz sonra tekrar dene.';

  @override
  String skinUnlockedToast(String name) {
    return '$name açıldı!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Sevabın: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Zikrin: $count';
  }

  @override
  String get skinChooseBeads => 'Tane seç';

  @override
  String skinTrialLeft(String time) {
    return 'Deneme · $time kaldı';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3 günlüğüne açıldı';
  }

  @override
  String get skinRamadanFreeHint => 'Her Ramazan ücretsiz';

  @override
  String get skinsTabFrames => 'Çerçeveler';

  @override
  String get frameHint =>
      'Sure başlığının etrafındaki çerçeve. Hepsi ücretsiz.';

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
  String get frameNone => 'Çerçeve yok';

  @override
  String get frameCartouche => 'Kartuş';

  @override
  String get frameClassic => 'Klasik altın';

  @override
  String get frameMihrab => 'Mihrap kemeri';

  @override
  String get frameOttoman => 'Osmanlı';

  @override
  String get frameStar => 'Yıldız uçlu';

  @override
  String get frameVine => 'Asma dalı';

  @override
  String get frameBeads => 'İnci kenar';

  @override
  String get frameRoyal => 'Kraliyet tacı';

  @override
  String get notificationPermissionNeeded =>
      'Bu hatırlatmayı almak için Ayarlar\'dan bildirimlere izin ver.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Yeni temalar ve tespih taneleri: hepsini 7 gün ücretsiz deneyin. $time kaldı';
  }

  @override
  String get newBadge => 'YENİ';

  @override
  String get iapSuccessTitle => 'Satın alma tamamlandı';

  @override
  String iapSuccessBody(String product) {
    return '$product artık sizin. Uygulamayı desteklediğiniz için teşekkürler!';
  }

  @override
  String get iapRestoredTitle => 'Satın alma geri yüklendi';

  @override
  String iapRestoredBody(String product) {
    return '$product bu cihazda yeniden etkin.';
  }

  @override
  String get iapFailedTitle => 'Satın alma gerçekleşmedi';

  @override
  String get iapFailedBody =>
      'Hesabınızdan ücret alınmadı. Bağlantınızı ve ödeme yönteminizi kontrol edip tekrar deneyin.';

  @override
  String get iapUnlockSkins => 'Tüm temalar ve tesbih taneleri açıldı';

  @override
  String get iapChooseTheme => 'Tema seçin';

  @override
  String get hifzGuide =>
      'Ezberlemek için buraya dokun: ayetleri tekrarla ve kendini sınamak için metni gizle';

  @override
  String get gotIt => 'Anladım';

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
  String get alarmVibrateOnly => 'Bu namaz için yalnızca titreşim';

  @override
  String get prayerAlertQuestion => 'Namaz vakitleri size nasıl haber versin?';

  @override
  String get prayerAlertAdhan => 'Ezan';

  @override
  String get prayerAlertChangeLater =>
      'Bunu ana ekranda her namaz için değiştirebilirsiniz.';

  @override
  String get inviteFriends => 'Arkadaşlarını davet et';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Davet ettiğin her gün $points Puan kazan';
  }

  @override
  String get inviteSheetTitle => 'Arkadaşlarını davet et, Puan kazan';

  @override
  String get inviteRewardYou => 'Sen, günde bir kez';

  @override
  String get inviteRewardFriend => 'Arkadaşın, yüklediğinde';

  @override
  String get inviteDoneToday => 'Bugün alındı, yarın tekrar gel';

  @override
  String get inviteSheetBody =>
      'Arkadaşların hiçbir namazı kaçırmasın diye Quran Pro\'yu paylaş. Puanlar temaların ve tesbih tanelerinin kilidini açar.';

  @override
  String get inviteShareButton => 'Davet bağlantısını paylaş';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Esselamu aleyküm! Ezan, Kıble ve Kur\'an ile namaz vakitleri için Quran Pro kullanıyorum. Bağlantımla yükle, $points ücretsiz Puan kazan: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Arkadaşından hoş geldin hediyesi';

  @override
  String get pointsTaskInvite => 'Bir arkadaşını davet et';

  @override
  String get appNewsSetting => 'Uygulama haberleri';

  @override
  String get appNewsSettingSubtitle =>
      'Uygulama güncellemeleri ve ara sıra hatırlatmalar';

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
