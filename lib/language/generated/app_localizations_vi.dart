// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get week => 'Tuần';

  @override
  String get month => 'Tháng';

  @override
  String get lifetime => 'Trọn đời';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote =>
      'Hãy tạm dừng công việc và dành thời gian cho Allah.';

  @override
  String get prayerAlarmDefaultName => 'Cầu nguyện';

  @override
  String productUnavailable(Object id) {
    return 'Sản phẩm $id hiện không thể mua.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return 'Mua $productId thành công!';
  }

  @override
  String purchaseRestored(Object productId) {
    return 'Đã khôi phục giao dịch mua $productId!';
  }

  @override
  String daysCount(Object count) {
    return '$count ngày';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return 'SẮP TỚI: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return 'Khoảng cách tới Mecca: $distance Km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return 'Nhắc tôi sau $minutes phút';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return 'Đã đến giờ cầu nguyện $prayerName';
  }

  @override
  String roundValue(Object round) {
    return 'Vòng: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return 'Đã chọn $language';
  }

  @override
  String juzNumber(Object juz) {
    return 'Juz $juz';
  }

  @override
  String pageNumber(Object page) {
    return 'Trang $page';
  }

  @override
  String hizbNumber(Object hizb) {
    return 'Hizb $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: Câu $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '$count câu';
  }

  @override
  String ayahNo(Object ayah) {
    return 'Ayah số $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$current/$total ayah';
  }

  @override
  String get selectSurah => 'Chọn Surah';

  @override
  String get meccan => 'MAKKAH';

  @override
  String get medinan => 'MADINAH';

  @override
  String levelNumber(Object level) {
    return 'CẤP $level';
  }

  @override
  String get surahAlBaqarah2238 => '(Surah Al-Baqarah 2:238)';

  @override
  String get text1juz => '1 Juz';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10 trang';

  @override
  String get text100dhikr => '100 Dhikr';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20 trang';

  @override
  String get text28cclearsky => '28°C - Trời quang';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5 trang';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => 'Giới thiệu';

  @override
  String get aboutQuranPro => 'Giới thiệu Quran Pro';

  @override
  String get activity => 'Hoạt động';

  @override
  String get adIsLoadingPleaseTryAgainSoon =>
      'Quảng cáo đang tải. Vui lòng thử lại sau.';

  @override
  String get addCustomDhikr => 'Thêm dhikr tùy chỉnh';

  @override
  String get addCustomDhikr2 => 'Thêm Dhikr tùy chỉnh';

  @override
  String get addDhikr => 'Thêm Dhikr';

  @override
  String get adjustPosition => 'ĐIỀU CHỈNH VỊ TRÍ';

  @override
  String get afternoon => 'BUỔI CHIỀU';

  @override
  String get alMasjidAlHaram => 'Al-Masjid al-Haram';

  @override
  String get alhamdulillahiRabbilAlamin => 'Alhamdulillahi Rabbil Alamin';

  @override
  String get alignedToQibla => 'ĐÃ CĂN HƯỚNG QIBLA';

  @override
  String get allPraiseIsDueToAllah => 'Mọi lời ca ngợi đều thuộc về Allah';

  @override
  String get allPremiumFeaturesAtADiscountedPrice =>
      'Tất cả tính năng premium với giá ưu đãi';

  @override
  String get allInOneQuranApp => 'Ứng dụng Quran\ntất cả trong một';

  @override
  String get allahIsSufficientForMeThereIsNo =>
      'Allah là đủ cho tôi; không có thượng đế nào ngoài Ngài';

  @override
  String get allahIsTheGreatest => 'Allah là Đấng Vĩ đại nhất';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get allahummaSalliAlaMuhammad => 'Allahumma salli ala Muhammad';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      'Cho phép vị trí hoặc nhấn thử lại để dùng lịch dự phòng.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      'Cho phép thông báo để nhận giờ cầu nguyện và nhắc nhở hằng ngày.';

  @override
  String get allowTheAppToRunInTheBackground =>
      'Cho phép ứng dụng chạy trong nền';

  @override
  String get app => 'Ứng dụng';

  @override
  String get arabic => 'Tiếng Ả Rập';

  @override
  String get asr => 'Asr';

  @override
  String get auzuBillahiMinAshShaytanirRajim =>
      'Auzu billahi min ash-shaytanir rajim';

  @override
  String get avg => 'TB';

  @override
  String get ayah => 'Ayah';

  @override
  String get batteryOptimization => 'Tối ưu pin';

  @override
  String get beautifulWidgets => 'Widget đẹp';

  @override
  String get bestValue => 'GIÁ TỐT NHẤT';

  @override
  String get blackOnyx => 'Onyx đen';

  @override
  String get bookmarks => 'Đánh dấu';

  @override
  String get brightIvoryInterface => 'Giao diện sáng màu ngà';

  @override
  String get calculatingDistance => 'Đang tính khoảng cách...';

  @override
  String get calibrateYourDirection => 'Hiệu chỉnh hướng của bạn';

  @override
  String get cancel => 'Hủy';

  @override
  String get change => 'Đổi';

  @override
  String get changeTasbihMode => 'Đổi chế độ Tasbih?';

  @override
  String get chooseDhikr => 'Chọn Dhikr';

  @override
  String get chooseDisplayLanguage => 'Chọn ngôn ngữ hiển thị';

  @override
  String get chooseTheme => 'Chọn giao diện';

  @override
  String get chooseYourPreferredLanguage => 'Chọn ngôn ngữ bạn muốn';

  @override
  String get clickOrSwipeToCount => 'Nhấn hoặc vuốt để đếm';

  @override
  String get close => 'Đóng';

  @override
  String get closeCustomGoal => 'Đóng mục tiêu tùy chỉnh';

  @override
  String get completeAtLeast33Dhikr => 'Hoàn thành ít nhất 33 dhikr';

  @override
  String get connectYourHeartWithTheHolyQuran =>
      'Kết nối trái tim bạn với Kinh Quran.';

  @override
  String get continueReading => 'Đọc tiếp';

  @override
  String get countsPerRound => 'Số lần mỗi vòng';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      'Tạo bộ sưu tập hạt tâm linh được chế tác tinh tế.';

  @override
  String get current => 'HIỆN TẠI';

  @override
  String get current2 => 'Hiện tại';

  @override
  String get currentLocationToMecca => 'Vị trí hiện tại tới Mecca';

  @override
  String get currentProgressWillResetForTheNewMode =>
      'Tiến độ hiện tại sẽ được đặt lại cho chế độ mới.';

  @override
  String get currentStreak => 'Chuỗi hiện tại';

  @override
  String get custom => 'Tùy chỉnh';

  @override
  String get customDhikr => 'Dhikr tùy chỉnh';

  @override
  String get customGoal => 'Mục tiêu tùy chỉnh';

  @override
  String get customPrayerSounds => 'Âm thanh cầu nguyện tùy chỉnh';

  @override
  String get dailyGoal => 'Mục tiêu hằng ngày';

  @override
  String get dailyQuests => 'Nhiệm vụ hằng ngày';

  @override
  String get dailyQuranReminder => 'Nhắc đọc Quran hằng ngày';

  @override
  String get dailyReminders => 'Nhắc nhở hằng ngày';

  @override
  String get dailyTasbih => 'Tasbih hằng ngày';

  @override
  String get dark => 'Tối';

  @override
  String get dawn => 'BÌNH MINH';

  @override
  String get debug => 'Gỡ lỗi';

  @override
  String get dhikr => 'Dhikr';

  @override
  String get dhikrActivity => 'Hoạt động dhikr';

  @override
  String get dhuAlHijjah => 'Dhu Al-Hijjah';

  @override
  String get dhuAlQadah => 'Dhu Al-Qadah';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get direction => 'HƯỚNG';

  @override
  String get disableBatteryOptimization => 'Tắt tối ưu pin';

  @override
  String get disableOptimization => 'TẮT TỐI ƯU';

  @override
  String get distance => 'KHOẢNG CÁCH';

  @override
  String get e => 'Đ';

  @override
  String get eGHasbunallah => 'ví dụ: HasbunAllah';

  @override
  String get east => 'Đông';

  @override
  String get enableAutoStart => 'Bật tự khởi động';

  @override
  String get enableNotifications => 'Bật thông báo';

  @override
  String get notificationsEnabled => 'Đã bật thông báo';

  @override
  String get enableReminders => 'Bật nhắc nhở';

  @override
  String get english => 'Tiếng Anh';

  @override
  String get enterYourName => 'Nhập tên của bạn';

  @override
  String get equipped => 'ĐANG DÙNG';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      'Mọi thứ bạn cần cho trải nghiệm Quran tốt hơn.';

  @override
  String get fajr => 'Fajr';

  @override
  String get feedback => 'Phản hồi';

  @override
  String get first => 'Đầu tiên';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      'Để kết quả chính xác nhất, hãy giữ điện thoại nằm phẳng và tránh xa vật có từ tính.';

  @override
  String get free => 'Miễn phí';

  @override
  String get fullBundle => 'Gói đầy đủ';

  @override
  String get getAnAdFreeExperienceForever =>
      'Trải nghiệm không quảng cáo mãi mãi';

  @override
  String get getRemindedToReadAndStayConsistent =>
      'Nhận nhắc nhở để đọc và duy trì đều đặn.';

  @override
  String get getStarted => 'Bắt đầu';

  @override
  String get gloryAndPraiseBeToAllah => 'Vinh quang và ca ngợi thuộc về Allah';

  @override
  String get gloryBeToAllah => 'Vinh quang thuộc về Allah';

  @override
  String get gloryBeToAllahTheMagnificent =>
      'Vinh quang thuộc về Allah, Đấng Vĩ Đại';

  @override
  String get goToHome => 'Về trang chủ';

  @override
  String get goldenEngraved => 'Khắc vàng';

  @override
  String get greenJade => 'Ngọc bích xanh';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => 'Hà Nội, Việt Nam';

  @override
  String get haptic => 'Rung';

  @override
  String get hasanatHub => 'Trung tâm Hasanat';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => 'Hasbiyallahu la ilaha illa Huwa';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => 'Trang chủ';

  @override
  String get howYourDataIsHandled => 'Cách dữ liệu của bạn được xử lý';

  @override
  String get iSeekForgivenessFromAllah => 'Tôi cầu xin Allah tha thứ';

  @override
  String get iSeekRefugeInAllahFromTheAccursed =>
      'Tôi cầu Allah che chở khỏi Shaytan bị nguyền rủa';

  @override
  String get immediateAlerts => 'Cảnh báo tức thì';

  @override
  String get inTheNameOfAllah => 'Nhân danh Allah';

  @override
  String get indeedWeBelongToAllahAndToHim =>
      'Quả thật chúng ta thuộc về Allah và sẽ trở về với Ngài';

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
  String get keepAdhanAlarmsReliable => 'Giữ báo thức adhan ổn định';

  @override
  String get keepItUpYouReDoingGreat => 'Tiếp tục nhé! Bạn đang làm rất tốt.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      'Giữ lời gọi cầu nguyện ổn định ngay cả khi app đã đóng.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah =>
      'La hawla wa la quwwata illa billah';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get lapisLazuli => 'Ngọc lưu ly';

  @override
  String get last7Days => '7 ngày qua';

  @override
  String get later => 'ĐỂ SAU';

  @override
  String get letSBeginYourBeautifulJourneyWithThe =>
      'Hãy bắt đầu hành trình đẹp cùng Quran.';

  @override
  String get letSPersonalizeYourExperience =>
      'Hãy cá nhân hóa\ntrải nghiệm của bạn';

  @override
  String get light => 'Sáng';

  @override
  String get lightMode => 'Chế độ sáng';

  @override
  String get listenToOrReadAnyAyahToday =>
      'Nghe hoặc đọc bất kỳ Ayah nào hôm nay';

  @override
  String get locating => 'Đang định vị...';

  @override
  String get location => 'Vị trí';

  @override
  String get locationPermissionsAreDenied => 'Quyền vị trí bị từ chối';

  @override
  String get locationPermissionsArePermanentlyDenied =>
      'Quyền vị trí bị từ chối vĩnh viễn.';

  @override
  String get locationServicesAreDisabled => 'Dịch vụ vị trí đang tắt.';

  @override
  String get longestStreak => 'Chuỗi dài nhất';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get maybeLater => 'Có thể để sau';

  @override
  String get meccaSaudiArabia => 'Mecca, Ả Rập Xê Út';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy =>
      'Lạy Thượng Đế của con, xin tha thứ và xót thương';

  @override
  String get myLordIAmInNeedOfWhatever =>
      'Lạy Thượng Đế của con, con cần mọi điều tốt lành Ngài ban xuống';

  @override
  String get myLordIncreaseMeInKnowledge =>
      'Lạy Thượng Đế của con, xin ban thêm cho con kiến thức';

  @override
  String get myLordMakeItEasyAndDoNot =>
      'Lạy Thượng Đế của con, xin làm cho dễ dàng, đừng làm khó khăn';

  @override
  String get n => 'B';

  @override
  String get nameOptional => 'Tên (không bắt buộc)';

  @override
  String get next => 'Tiếp';

  @override
  String get nextDhikr => 'Dhikr tiếp theo';

  @override
  String get nextPrayer => 'LỜI CẦU NGUYỆN TIẾP THEO';

  @override
  String get night => 'ĐÊM';

  @override
  String get nightEmeraldInterface => 'Giao diện xanh ngọc ban đêm';

  @override
  String get noBookmarksYet => 'Chưa có đánh dấu';

  @override
  String get noon => 'GIỮA TRƯA';

  @override
  String get north => 'Bắc';

  @override
  String get northeast => 'Đông Bắc';

  @override
  String get northwest => 'Tây Bắc';

  @override
  String get notificationsAlarm => 'Thông báo & Báo thức';

  @override
  String get notificationsForPrayerTimes => 'Thông báo giờ cầu nguyện';

  @override
  String get oAllahSendBlessingsUponMuhammad =>
      'Lạy Allah, xin ban phúc lành cho Muhammad';

  @override
  String get oEverLivingOSustainer => 'Hỡi Đấng Hằng Sống, Hỡi Đấng Duy Trì';

  @override
  String get openAutoStart => 'MỞ TỰ KHỞI ĐỘNG';

  @override
  String get optimizeAdhanPerformance => 'Tối ưu hiệu suất Adhan';

  @override
  String get ourLordGrantUsGoodInThisWorld =>
      'Lạy Thượng Đế của chúng con, xin ban điều tốt lành ở đời này';

  @override
  String get page => 'TRANG';

  @override
  String get pearl => 'Ngọc trai';

  @override
  String get personalizeYourAdhanNotifications => 'Cá nhân hóa thông báo Adhan';

  @override
  String get praiseBeToAllahLordOfTheWorlds =>
      'Ca ngợi Allah, Thượng Đế của vũ trụ';

  @override
  String get prayerAlarms => 'Báo thức cầu nguyện';

  @override
  String get prayerSchedule => 'Lịch cầu nguyện';

  @override
  String get prayerTimeNotifications => 'Thông báo giờ cầu nguyện';

  @override
  String get prayerTimesAreLoading => 'Đang tải giờ cầu nguyện';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      'Giờ cầu nguyện, Qibla, đọc Quran và Tasbih trong một app hằng ngày.';

  @override
  String get prayerQuranQibla => 'CẦU NGUYỆN • QURAN • QIBLA';

  @override
  String get premiumThemes => 'Giao diện Premium';

  @override
  String get preparingYourSpiritualJourney =>
      'Đang chuẩn bị hành trình tâm linh...';

  @override
  String get previousDhikr => 'Dhikr trước';

  @override
  String get privacyChoices => 'Lựa chọn quyền riêng tư';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get qibla => 'Qibla';

  @override
  String get qiblaFinder => 'Tìm hướng Qibla';

  @override
  String get qiblaMap => 'Bản đồ Qibla';

  @override
  String get quran => 'Quran';

  @override
  String get quranPlayback => 'Phát Quran';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro mang giờ cầu nguyện, Qibla, đọc Quran và Tasbih vào một app đồng hành hằng ngày.';

  @override
  String get quranProPreferences => 'Tùy chọn Quran Pro';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro lưu tùy chọn khởi tạo và tiến độ ngay trên thiết bị này. Dữ liệu phân tích có thể được dùng để cải thiện độ ổn định và chất lượng.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro lưu tiến độ Tasbih của bạn ngay trên thiết bị này. Dữ liệu phân tích có thể được dùng để cải thiện độ ổn định và chất lượng sản phẩm.';

  @override
  String get quranRecitation => 'Tụng Quran';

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
  String get rateApp => 'Đánh giá app';

  @override
  String get rateQuranPro => 'Đánh giá Quran Pro';

  @override
  String get readListen => 'Đọc & Nghe';

  @override
  String get readTheQuranWithBeautifulRecitations =>
      'Đọc Quran với các giọng tụng tuyệt đẹp.';

  @override
  String get recent => 'Gần đây';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Khuyến nghị cho Xiaomi, Oppo, Vivo và Huawei';

  @override
  String get redCarnelian => 'Mã não đỏ';

  @override
  String get remindMeAt => 'Nhắc tôi lúc';

  @override
  String get removeAds => 'Gỡ quảng cáo';

  @override
  String get requestingLocationPermission => 'Đang yêu cầu quyền vị trí';

  @override
  String get reset => 'Đặt lại';

  @override
  String get retry => 'Thử lại';

  @override
  String get returnToCompass => 'Quay lại la bàn';

  @override
  String get s => 'N';

  @override
  String get save => 'Lưu';

  @override
  String get saveGoal => 'Lưu mục tiêu';

  @override
  String get searchSurahNumberArabic => 'Tìm surah, số, tiếng Ả Rập...';

  @override
  String get searchSurah => 'Tìm Surah...';

  @override
  String get selectLanguage => 'Chọn ngôn ngữ';

  @override
  String get selectTheThemeYouLike => 'Chọn giao diện bạn thích';

  @override
  String get selectYourBead => 'Chọn hạt của bạn';

  @override
  String get shop => 'Cửa hàng';

  @override
  String get shopCustomization => 'Cửa hàng & Tùy chỉnh';

  @override
  String get sound => 'Âm thanh';

  @override
  String get south => 'Nam';

  @override
  String get southeast => 'Đông Nam';

  @override
  String get southwest => 'Tây Nam';

  @override
  String get specialOccasionsAndMore => 'Dịp đặc biệt và hơn thế nữa';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      'Đánh giá cửa hàng sẽ được kết nối khi bản phát hành chính thức sẵn sàng.';

  @override
  String get subhanallahiWaBihamdihi => 'SubhanAllahi wa bihamdihi';

  @override
  String get subhanallahilAzim => 'SubhanAllahil Azim';

  @override
  String get sunset => 'HOÀNG HÔN';

  @override
  String get supportQuranProOnTheStore => 'Ủng hộ Quran Pro trên cửa hàng';

  @override
  String get surah => 'Surah';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get tasbihSettings => 'Cài đặt Tasbih';

  @override
  String get tellUsWhatToImprove => 'Cho chúng tôi biết cần cải thiện gì';

  @override
  String get termsOfUse => 'Điều khoản sử dụng';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Cảm ơn bạn đã dùng Quran Pro. Đánh giá cửa hàng sẽ được kết nối khi trang phát hành chính thức sẵn sàng.';

  @override
  String get thereIsNoDeityExceptAllah => 'Không có thượng đế nào ngoài Allah';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      'Không có quyền năng hay sức mạnh nào ngoài Allah';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      'Điều này giúp chúng tôi tùy chỉnh nhắc nhở và theo dõi tiến độ của bạn.';

  @override
  String get tigerSEye => 'Mắt hổ';

  @override
  String get today => 'Hôm nay';

  @override
  String get total => 'Tổng';

  @override
  String get totalHasanat => 'TỔNG HASANAT';

  @override
  String get trackProgress => 'Theo dõi tiến độ';

  @override
  String get trackYourReadingAndAchievements =>
      'Theo dõi việc đọc và thành tựu của bạn.';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get unlockAllAppThemesAndCustomizations =>
      'Mở khóa toàn bộ giao diện và tùy chỉnh app';

  @override
  String get usageGuidelines => 'Hướng dẫn sử dụng';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Hãy dùng Quran Pro một cách tôn kính cho việc thờ phượng, học tập và nếp sinh hoạt Hồi giáo hằng ngày.';

  @override
  String get viewAll => 'Xem tất cả';

  @override
  String get w => 'T';

  @override
  String get welcome => 'Chào mừng';

  @override
  String get west => 'Tây';

  @override
  String get yaHayyuYaQayyum => 'Ya Hayyu Ya Qayyum';

  @override
  String get youReAllSet => 'Bạn đã sẵn sàng!';

  @override
  String get yourProgress => 'Tiến độ của bạn';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get amethyst => 'Thạch anh tím';

  @override
  String get indonesian => 'Tiếng Indonesia';

  @override
  String get turkish => 'Tiếng Thổ Nhĩ Kỳ';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get turquoise => 'Ngọc lam';

  @override
  String get wood => 'Gỗ';

  @override
  String get left => 'còn lại';

  @override
  String get stayInspiredOnYourHomeScreen =>
      'Luôn có cảm hứng ngay trên màn hình chính.';

  @override
  String get settings => 'Cài đặt';

  @override
  String get rounds => 'Vòng';

  @override
  String get prayerRemindersFullScreenAlarm =>
      'Nhắc nhở lịch cầu nguyện và báo thức toàn màn hình';

  @override
  String get holyMessage => 'Lời nhắc hôm nay';

  @override
  String get holyMessageTeaserTitle =>
      'Bạn đã nhận được một thông điệp thiêng liêng hôm nay!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Nhấn nút bên dưới để mở thông điệp bí mật';

  @override
  String get holyMessageOpen => 'Mở ngay';

  @override
  String get allSettingsInOnePlace => 'Mọi cài đặt của ứng dụng ở một nơi';

  @override
  String get aboutQuranProDescription =>
      'Giờ cầu nguyện, Qibla, đọc Quran và Tasbih trong một ứng dụng.';

  @override
  String get feedbackDescription =>
      'Gửi góp ý tới support@quranpro.app. Ý kiến của bạn giúp cải thiện Giờ cầu nguyện, Quran, Qibla và Tasbih.';

  @override
  String get stopAudio => 'Dừng phát';

  @override
  String get previousAyah => 'Ayah trước';

  @override
  String get nextAyah => 'Ayah sau';

  @override
  String get reminderRing => 'Bật âm thanh';

  @override
  String get reminderVibrate => 'Chỉ rung';

  @override
  String get reminderSilent => 'Tắt';

  @override
  String get darkMode => 'Chế độ tối';

  @override
  String get unlimited => 'Không giới hạn';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get productUnavailableFriendly =>
      'Gói này hiện chưa mua được. Bạn vui lòng thử lại sau.';

  @override
  String get restorePurchases => 'Khôi phục giao dịch';

  @override
  String get calibratingCompass =>
      'Đang hiệu chỉnh… xoay điện thoại theo hình số 8';

  @override
  String get estimatedLocation => 'Vị trí ước tính';

  @override
  String get exploreMore => 'Khám phá';

  @override
  String get dailyToolkit => 'Công cụ Hồi giáo hằng ngày';

  @override
  String get toolkitMore => 'Xem thêm';

  @override
  String get toolDescQibla => 'Tìm hướng Qibla chính xác ở bất cứ đâu';

  @override
  String get toolDescNames => 'Học 99 tên đẹp của Allah và ý nghĩa';

  @override
  String get toolDescQuran => 'Đọc, nghe và suy ngẫm Kinh Qur\'an mỗi ngày';

  @override
  String get toolDescCalendar => 'Lịch Hijri và các sự kiện Hồi giáo';

  @override
  String get toolDescTasbih => 'Đếm dhikr hằng ngày thật dễ dàng';

  @override
  String get toolDescMessage =>
      'Mở thông điệp và lời nhắc thiêng liêng hôm nay';

  @override
  String get toolDescGallery => 'Thiệp Hồi giáo đẹp để lưu và chia sẻ';

  @override
  String get toolDescAzkar => 'Tưởng nhớ buổi sáng và buổi tối';

  @override
  String get toolDescKhatm => 'Lên kế hoạch và đọc trọn Kinh Qur\'an';

  @override
  String get toolDescZakat => 'Tính zakat phải nộp chỉ trong vài giây';

  @override
  String get toolDescGuide => 'Hướng dẫn wudu và cầu nguyện từng bước';

  @override
  String get toolDescQada => 'Theo dõi và bù các lần cầu nguyện đã lỡ';

  @override
  String get toolDescRamadan => 'Suhoor, iftar và những ngày Ramadan';

  @override
  String get toolDescFasting =>
      'Theo dõi các ngày nhịn ăn bắt buộc và tự nguyện';

  @override
  String get toolGroupPrayer => 'Cầu nguyện';

  @override
  String get toolGroupQuran => 'Kinh Qur\'an';

  @override
  String get toolGroupDaily => 'Hằng ngày';

  @override
  String get toolGroupUtilities => 'Tiện ích';

  @override
  String get namesOfAllah => '99 Danh xưng của Allah';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => 'Tìm danh xưng hoặc ý nghĩa';

  @override
  String get noNamesFound => 'Không tìm thấy danh xưng';

  @override
  String get islamicCalendar => 'Lịch Hồi giáo';

  @override
  String get hijriCalendarSubtitle => 'Ngày Hijri & ngày lễ';

  @override
  String get upcomingIslamicEvents => 'Sự kiện sắp tới';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ngày',
      one: 'Ngày mai',
      zero: 'Hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => 'Năm mới Hồi giáo';

  @override
  String get eventAshura => 'Ngày Ashura';

  @override
  String get eventMawlid => 'Mawlid an-Nabi';

  @override
  String get eventIsraMiraj => 'Isra và Mi\'raj';

  @override
  String get eventMidShaban => 'Giữa tháng Sha\'ban';

  @override
  String get eventRamadanStart => 'Bắt đầu Ramadan';

  @override
  String get eventLaylatAlQadr => 'Laylat al-Qadr';

  @override
  String get eventEidAlFitr => 'Eid al-Fitr';

  @override
  String get eventArafah => 'Ngày Arafah';

  @override
  String get eventEidAlAdha => 'Eid al-Adha';

  @override
  String get hijriDateNote =>
      'Ngày Hijri được tính theo lịch Umm al-Qura và có thể lệch một ngày so với việc ngắm trăng tại địa phương.';

  @override
  String get calendarHijri => 'Lịch Hijri';

  @override
  String get calendarGregorian => 'Lịch dương';

  @override
  String get holyMessageText1 =>
      'Người tốt nhất trong các bạn là người có đạo đức và tính cách tốt nhất. (Sahih Bukhari)';

  @override
  String get holyMessageText2 =>
      'Allah không nhìn vào hình dáng và của cải của các bạn, mà Ngài nhìn vào trái tim và việc làm của các bạn. (Muslim)';

  @override
  String get holyMessageText3 =>
      'Việc làm được Allah yêu thích nhất là việc làm bền bỉ nhất, dù chỉ là việc nhỏ. (Bukhari)';

  @override
  String get holyMessageText4 =>
      'Lòng tốt là dấu hiệu của đức tin, và ai không có lòng tốt thì không có đức tin. (Muslim)';

  @override
  String get holyMessageText5 =>
      'Hãy nói lời tốt đẹp hoặc giữ im lặng. (Bukhari)';

  @override
  String get aboutTagline =>
      'Người bạn đồng hành mỗi ngày cho việc cầu nguyện, đọc Quran và tưởng nhớ Allah.';

  @override
  String get aboutFeaturesTitle => 'Có gì trong ứng dụng';

  @override
  String get aboutFeaturePrayerTitle => 'Giờ cầu nguyện & Adhan';

  @override
  String get aboutFeaturePrayerBody =>
      'Giờ chính xác theo vị trí của bạn, kèm báo thức Adhan toàn màn hình.';

  @override
  String get aboutFeatureQiblaTitle => 'Hướng Qibla';

  @override
  String get aboutFeatureQiblaBody =>
      'La bàn chỉ hướng Kaaba dù bạn ở bất cứ đâu.';

  @override
  String get aboutFeatureQuranTitle => 'Đọc Quran';

  @override
  String get aboutFeatureQuranBody =>
      'Đủ 114 surah, có đánh dấu để đọc tiếp từ chỗ bạn dừng lại.';

  @override
  String get aboutFeatureTasbihTitle => 'Tasbih điện tử';

  @override
  String get aboutFeatureTasbihBody => 'Đếm dhikr chỉ với một chạm.';

  @override
  String get aboutFeatureNamesTitle => '99 Danh xưng & Lịch Hồi giáo';

  @override
  String get aboutFeatureNamesBody =>
      'Asma ul-Husna, ngày Hijri và các ngày lễ Hồi giáo.';

  @override
  String get aboutFeatureReminderTitle => 'Lời nhắc mỗi ngày & chuỗi ngày';

  @override
  String get aboutFeatureReminderBody =>
      'Mỗi ngày một hadith, cùng chuỗi ngày giúp bạn duy trì đều đặn.';

  @override
  String get prayerTracker => 'Theo dõi cầu nguyện';

  @override
  String get prayerTrackerSubtitle => 'Đánh dấu khi đã cầu nguyện';

  @override
  String prayedToday(int count) {
    return 'Hôm nay đã cầu nguyện $count/5';
  }

  @override
  String markAsPrayed(String prayer) {
    return 'Đánh dấu đã cầu nguyện $prayer';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return 'Chưa đến giờ $prayer';
  }

  @override
  String get tapTimelineToMark =>
      'Chạm vào giờ trên thẻ để đánh dấu đã cầu nguyện';

  @override
  String prayedHasanat(String prayer) {
    return 'Đã đánh dấu $prayer (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count ngày',
      zero: 'Chưa có chuỗi ngày',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => 'Hoàn thành';

  @override
  String get totalPrayersLogged => 'Lần đã ghi';

  @override
  String get todayPrayers => 'Hôm nay';

  @override
  String get fullDayStreakHint =>
      'Chuỗi ngày chỉ tính những ngày đã đánh dấu đủ cả năm lần cầu nguyện.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle =>
      'Tập trung trọn vẹn cho việc thờ phượng, không còn quảng cáo làm phiền.';

  @override
  String get paywallChoosePlan => 'Chọn gói của bạn';

  @override
  String paywallContinue(String price) {
    return 'Tiếp tục · $price';
  }

  @override
  String get paywallOneTimeNote =>
      'Thanh toán một lần, không phải gói thuê bao.';

  @override
  String get paywallBenefitNoAds => 'Không quảng cáo trên mọi màn hình';

  @override
  String get paywallBenefitFocus =>
      'Đọc Quran và cầu nguyện không bị gián đoạn';

  @override
  String get paywallBenefitLifetime => 'Trả một lần, dùng trọn đời';

  @override
  String get paywallBenefitSupport =>
      'Ủng hộ Quran Pro ra thêm bản cập nhật mới';

  @override
  String get paywallLifetime => 'Trọn đời';

  @override
  String get periodModeTitle => 'Chế độ kỳ kinh nguyệt';

  @override
  String get periodModeOff =>
      'Tạm dừng theo dõi những ngày không cầu nguyện. Chuỗi ngày được giữ nguyên.';

  @override
  String periodModeOn(String date) {
    return 'Đang bật từ $date. Những ngày này không làm đứt chuỗi.';
  }

  @override
  String get periodExcusedDay => 'Được miễn';

  @override
  String get periodLongPressHint =>
      'Nhấn giữ một ngày để đánh dấu là ngày được miễn.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      'Hôm nay là thứ Sáu: chuẩn bị cho Jumu\'ah và đọc Surah Al-Kahf.';

  @override
  String get fridayReminderSetting => 'Nhắc thứ Sáu';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah và Surah Al-Kahf, 10:00 thứ Sáu';

  @override
  String get azkarMorning => 'Azkar buổi sáng';

  @override
  String get azkarEvening => 'Azkar buổi tối';

  @override
  String get azkarMorningReminderBody =>
      'Bắt đầu ngày mới với lời tưởng nhớ buổi sáng.';

  @override
  String get azkarEveningReminderBody => 'Đến giờ đọc lời tưởng nhớ buổi tối.';

  @override
  String get azkarReminderSetting => 'Nhắc đọc azkar';

  @override
  String get azkarReminderSettingSubtitle => 'Sáng 7:00 và tối 17:00';

  @override
  String get islamicRemindersChannel => 'Lời nhắc Hồi giáo';

  @override
  String get addHomeWidget => 'Thêm widget màn hình chính';

  @override
  String get addHomeWidgetSubtitle =>
      'Xem buổi kế tiếp và đếm ngược ngay ngoài màn hình';

  @override
  String get addHomeWidgetUnsupported =>
      'Launcher của bạn không hỗ trợ thêm widget từ app. Hãy nhấn giữ màn hình chính, chọn Widget rồi chọn Quran Pro.';

  @override
  String get countdownNotification => 'Đếm ngược trên thanh thông báo';

  @override
  String get countdownNotificationSubtitle =>
      'Luôn hiện buổi kế tiếp và thời gian còn lại trên thanh thông báo';

  @override
  String get azkarTitle => 'Duas & Azkar';

  @override
  String get azkarSubtitle => 'Lời tưởng nhớ hằng ngày từ Hisn al-Muslim';

  @override
  String azkarCount(int count) {
    return '$count bài';
  }

  @override
  String azkarRepeat(int count) {
    return 'Đọc $count lần';
  }

  @override
  String get azkarTapToCount => 'Chạm vào thẻ để đếm';

  @override
  String get azkarDone => 'Xong';

  @override
  String get azkarAllDone => 'Đã đọc xong. Cầu Allah chấp nhận.';

  @override
  String get azkarReset => 'Đọc lại từ đầu';

  @override
  String azkarSource(String source) {
    return 'Nguồn: $source';
  }

  @override
  String get azkarCatMorning => 'Buổi sáng';

  @override
  String get azkarCatEvening => 'Buổi tối';

  @override
  String get azkarCatAfterPrayer => 'Sau khi cầu nguyện';

  @override
  String get azkarCatSleep => 'Trước khi ngủ';

  @override
  String get azkarCatWaking => 'Khi thức dậy';

  @override
  String get azkarCatAdhan => 'Khi nghe Adhan';

  @override
  String get azkarCatWudu => 'Wudu (tẩy uế)';

  @override
  String get azkarCatMosque => 'Nhà thờ Hồi giáo';

  @override
  String get azkarCatHome => 'Ra và vào nhà';

  @override
  String get azkarCatFood => 'Khi ăn';

  @override
  String get azkarCatTravel => 'Đi đường';

  @override
  String get azkarCatDistress => 'Khi lo âu, buồn phiền';

  @override
  String get azkarCatForgiveness => 'Cầu xin tha thứ';

  @override
  String get azkarCatPraise => 'Tán dương Allah';

  @override
  String get widgetPromptTitle => 'Giờ cầu nguyện ngay trên màn hình chính';

  @override
  String get widgetPromptBody =>
      'Xem buổi kế tiếp và đếm ngược mà không cần mở app.';

  @override
  String get widgetPromptAdd => 'Thêm widget';

  @override
  String get widgetPromptLater => 'Để sau';

  @override
  String get khatmTitle => 'Kế hoạch khatm';

  @override
  String get khatmSubtitle => 'Đọc trọn Quran đúng hạn';

  @override
  String get khatmChoosePlan => 'Đọc xong Quran trong';

  @override
  String khatmDays(int days) {
    return '$days ngày';
  }

  @override
  String get khatmStart => 'Bắt đầu';

  @override
  String get khatmToday => 'Phần đọc hôm nay';

  @override
  String khatmPages(int from, int to) {
    return 'Trang $from – $to';
  }

  @override
  String get khatmMarkDone => 'Đã đọc xong phần hôm nay';

  @override
  String get khatmTodayDone => 'Đã xong phần hôm nay';

  @override
  String khatmProgress(int page) {
    return '$page / 604 trang';
  }

  @override
  String khatmDaysLeft(int days) {
    return 'Còn $days ngày';
  }

  @override
  String get khatmCurrentPage => 'Số trang đã đọc';

  @override
  String get khatmFinished => 'Bạn đã đọc trọn Quran! Cầu Allah chấp nhận.';

  @override
  String get khatmStartAgain => 'Bắt đầu khatm mới';

  @override
  String khatmCompleted(int count) {
    return 'Số lần khatm: $count';
  }

  @override
  String get khatmChangePlan => 'Đổi kế hoạch';

  @override
  String get qadaTitle => 'Cầu nguyện bù (Qada)';

  @override
  String get qadaSubtitle => 'Theo dõi các buổi đã lỡ cần bù';

  @override
  String qadaOwedTotal(int count) {
    return 'Còn $count buổi cần bù';
  }

  @override
  String qadaMadeUp(int count) {
    return 'Đã bù $count buổi';
  }

  @override
  String get qadaMakeUp => 'Bù 1';

  @override
  String get qadaEstimate => 'Thêm số ngày đã lỡ';

  @override
  String get qadaEstimateHint => 'Mỗi ngày cộng thêm 1 lần cho mỗi buổi';

  @override
  String get qadaDaysField => 'Số ngày';

  @override
  String get qadaAdd => 'Thêm';

  @override
  String khatmPerDay(int pages) {
    return 'Khoảng $pages trang mỗi ngày';
  }

  @override
  String get zakatTitle => 'Máy tính Zakat';

  @override
  String get zakatSubtitle => '2,5% tài sản vượt mức nisab';

  @override
  String get zakatAssets => 'Tài sản đang có';

  @override
  String get zakatCash => 'Tiền mặt và tiền gửi';

  @override
  String get zakatGoldGrams => 'Vàng (gam)';

  @override
  String get zakatSilverGrams => 'Bạc (gam)';

  @override
  String get zakatInvestments => 'Đầu tư và hàng kinh doanh';

  @override
  String get zakatReceivables => 'Tiền người khác nợ bạn';

  @override
  String get zakatDebts => 'Nợ phải trả ngay';

  @override
  String get zakatPrices => 'Giá hôm nay (mỗi gam)';

  @override
  String get zakatGoldPrice => 'Giá vàng';

  @override
  String get zakatSilverPrice => 'Giá bạc';

  @override
  String get zakatNisabBasis => 'Tính nisab theo';

  @override
  String get zakatGoldNisab => 'Vàng (85 g)';

  @override
  String get zakatSilverNisab => 'Bạc (595 g)';

  @override
  String get zakatNetWealth => 'Tài sản tính zakat';

  @override
  String get zakatNisab => 'Mức nisab';

  @override
  String get zakatDue => 'Zakat phải trả';

  @override
  String get zakatBelowNisab => 'Chưa đạt nisab: chưa phải trả zakat.';

  @override
  String get zakatNeedPrice => 'Nhập giá vàng hoặc bạc để tính mức nisab.';

  @override
  String get zakatDisclaimer =>
      'Zakat áp dụng cho tài sản giữ đủ một năm âm lịch. Trường hợp đặc biệt, hãy hỏi học giả.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, iftar và các ngày nhịn ăn';

  @override
  String ramadanDaysUntil(int days) {
    return 'Còn $days ngày nữa đến Ramadan';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ngày $day của Ramadan';
  }

  @override
  String get ramadanSuhoorEnds => 'Kết thúc suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Còn đến iftar';

  @override
  String get ramadanUntilSuhoor => 'Còn đến hết suhoor';

  @override
  String get ramadanFastLog => 'Các ngày đã nhịn ăn';

  @override
  String ramadanFastCount(int count, int total) {
    return 'Đã nhịn $count / $total ngày';
  }

  @override
  String get ramadanFastHint => 'Chạm vào một ngày để đánh dấu đã nhịn ăn.';

  @override
  String get ramadanSuhoorReminder => 'Nhắc ăn suhoor';

  @override
  String get ramadanSuhoorReminderSubtitle =>
      'Trước Fajr 45 phút, trong tháng Ramadan';

  @override
  String get ramadanSuhoorNotificationTitle => 'Đến giờ ăn suhoor';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr lúc $time. Hãy ăn uống trước giờ này.';
  }

  @override
  String get ramadanNeedLocation =>
      'Cần có giờ cầu nguyện để tính suhoor và iftar.';

  @override
  String get ramadanDuaIftar => 'Dua khi xả chay';

  @override
  String get azkarCatIftar => 'Khi xả chay';

  @override
  String get azkarCatQForgiveness => 'Xin tha thứ';

  @override
  String get azkarCatQRepentance => 'Sám hối';

  @override
  String get azkarCatQMercy => 'Lòng thương xót';

  @override
  String get azkarCatQReverence => 'Đức tin vững vàng';

  @override
  String get azkarCatQFamily => 'Vợ chồng & con cái';

  @override
  String get azkarCatQParents => 'Cha mẹ';

  @override
  String get azkarCatQPatience => 'Kiên nhẫn & hoạn nạn';

  @override
  String get azkarCatQJustice => 'Công lý & che chở';

  @override
  String get azkarCatQRizq => 'Thiên lộc (rizq)';

  @override
  String get azkarCatQKnowledge => 'Kiến thức';

  @override
  String get azkarCatQDaily => 'Dua hằng ngày';

  @override
  String get azkarQuranDuas => 'Dua trong Quran';

  @override
  String get azkarQuranDuasNote =>
      'Lời cầu nguyện của các nhà tiên tri và người có đức tin, trích nguyên văn từ Quran.';

  @override
  String get verseOfTheDay => 'Ayah của ngày';

  @override
  String get shortcutsNow => 'Gợi ý lúc này';

  @override
  String get shortcutKhatmToday => 'Phần Quran hôm nay';

  @override
  String get shortcutStartKhatm => 'Lập kế hoạch khatm';

  @override
  String get hifzTitle => 'Học thuộc';

  @override
  String get hifzSubtitle => 'Lặp lại các ayah cho đến khi thuộc';

  @override
  String hifzRange(int from, int to) {
    return 'Ayah $from – $to';
  }

  @override
  String get hifzRepeatEach => 'Lặp mỗi ayah';

  @override
  String get hifzRounds => 'Lặp cả đoạn';

  @override
  String get hifzEndless => 'Đến khi dừng';

  @override
  String get hifzHideText => 'Ẩn chữ Ả Rập';

  @override
  String get hifzHideTextHint => 'Chạm vào ayah để tự kiểm tra';

  @override
  String get hifzStart => 'Bắt đầu học thuộc';

  @override
  String get hifzStop => 'Dừng';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return 'Ayah $ayah · lần $rep/$reps · vòng $round';
  }

  @override
  String hifzTimes(int count) {
    return '$count lần';
  }

  @override
  String get guideTitle => 'Hướng dẫn Wudu & Salah';

  @override
  String get guideSubtitle => 'Từng bước một';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => 'Salah';

  @override
  String get guideNote =>
      'Theo cách làm phổ biến của Sunni. Một số chi tiết khác nhau giữa các trường phái; hãy làm theo điều bạn đã được dạy.';

  @override
  String guideStep(int n) {
    return 'Bước $n';
  }

  @override
  String get wudu1T => 'Định tâm và đọc Bismillah';

  @override
  String get wudu1B =>
      'Định tâm trong lòng rằng mình làm wudu, rồi đọc Bismillah.';

  @override
  String get wudu2T => 'Rửa tay';

  @override
  String get wudu2B => 'Rửa hai tay đến cổ tay ba lần, kể cả kẽ ngón tay.';

  @override
  String get wudu3T => 'Súc miệng';

  @override
  String get wudu3B => 'Ngậm nước, súc quanh miệng rồi nhổ ra, ba lần.';

  @override
  String get wudu4T => 'Rửa mũi';

  @override
  String get wudu4B =>
      'Dùng tay phải hít nước vào mũi rồi dùng tay trái xì ra, ba lần.';

  @override
  String get wudu5T => 'Rửa mặt';

  @override
  String get wudu5B =>
      'Rửa toàn bộ mặt, từ chân tóc đến cằm và từ tai này sang tai kia, ba lần.';

  @override
  String get wudu6T => 'Rửa tay đến khuỷu';

  @override
  String get wudu6B =>
      'Rửa tay phải từ đầu ngón đến hết khuỷu tay ba lần, rồi đến tay trái.';

  @override
  String get wudu7T => 'Vuốt đầu';

  @override
  String get wudu7B =>
      'Dùng tay ướt vuốt đầu từ trước ra sau rồi trở lại, một lần.';

  @override
  String get wudu8T => 'Lau tai';

  @override
  String get wudu8B =>
      'Dùng ngón trỏ lau trong tai và ngón cái lau mặt sau tai, một lần.';

  @override
  String get wudu9T => 'Rửa chân';

  @override
  String get wudu9B =>
      'Rửa chân phải đến hết mắt cá ba lần, kể cả kẽ ngón chân, rồi đến chân trái.';

  @override
  String get wudu10T => 'Dua sau khi wudu';

  @override
  String get wudu10B =>
      'Đọc lời chứng nhận đức tin và cầu xin Allah thanh lọc mình.';

  @override
  String get salah1T => 'Hướng về Qibla';

  @override
  String get salah1B =>
      'Đứng hướng về Qibla khi đã có wudu và định tâm trong lòng cho lễ nguyện.';

  @override
  String get salah2T => 'Takbir mở đầu';

  @override
  String get salah2B => 'Giơ hai tay lên và đọc Allahu Akbar để bắt đầu.';

  @override
  String get salah3T => 'Đứng và đọc Quran';

  @override
  String get salah3B =>
      'Đặt tay phải lên tay trái. Đọc Surah Al-Fatiha, rồi một surah khác hoặc vài ayah.';

  @override
  String get salah4T => 'Cúi người (rukoo)';

  @override
  String get salah4B =>
      'Đọc Allahu Akbar, cúi người với lưng thẳng, hai tay đặt lên gối.';

  @override
  String get salah5T => 'Đứng dậy sau rukoo';

  @override
  String get salah5B =>
      'Vừa đứng dậy vừa đọc câu thứ nhất, đứng thẳng rồi đọc câu thứ hai.';

  @override
  String get salah6T => 'Phủ phục (sujood)';

  @override
  String get salah6B =>
      'Đọc Allahu Akbar và phủ phục với trán và mũi, hai lòng bàn tay, hai đầu gối và các ngón chân chạm đất.';

  @override
  String get salah7T => 'Ngồi giữa hai lần sujood';

  @override
  String get salah7B =>
      'Đọc Allahu Akbar, ngồi dậy một lúc, rồi sujood lần hai như trên. Như vậy là xong một rak\'ah.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => 'Sau mỗi rak\'ah thứ hai, ngồi xuống và đọc tashahhud.';

  @override
  String get salah9T => 'Cầu phúc cho Nabi';

  @override
  String get salah9B =>
      'Ở lần ngồi cuối, sau tashahhud, đọc lời cầu phúc cho Nabi ﷺ.';

  @override
  String get salah10T => 'Salam kết thúc';

  @override
  String get salah10B =>
      'Quay mặt sang phải rồi sang trái, mỗi lần đọc As-salamu alaykum wa rahmatullah.';

  @override
  String get salahRakahs =>
      'Số rak\'ah bắt buộc: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return 'Đã hoàn thành $prayer';
  }

  @override
  String get prayerDoneAccept => 'Cầu Allah chấp nhận lễ nguyện của bạn';

  @override
  String prayerDoneToday(int count) {
    return 'Hôm nay: $count/5 buổi';
  }

  @override
  String get prayerDoneAllFive => 'Đã đủ 5 buổi hôm nay!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count hasanat';
  }

  @override
  String get prayerDoneContinue => 'Tiếp tục';

  @override
  String get prayerDoneDouble => 'x2 · Xem quảng cáo';

  @override
  String get prayerDoneDoubled => 'Đã nhân đôi!';

  @override
  String get alarmStop => 'TẮT';

  @override
  String get alarmSwipeHint => 'Vuốt lên hoặc xuống để tắt';

  @override
  String get alarmOpenApp => 'Mở ứng dụng';

  @override
  String get alarmPrayNow => 'Cầu nguyện ngay bây giờ';

  @override
  String get alarmReadQuran => 'Kinh Quran';

  @override
  String get alarmQiblaDirection => 'Hướng Qibla';

  @override
  String get alarmMute => 'Tắt tiếng athan';

  @override
  String get alarmUnmute => 'Bật tiếng athan';

  @override
  String get splashAdsNotice => 'Hành động này có thể chứa quảng cáo';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return 'Sau $fajr và sau $asr';
  }

  @override
  String get azkarDoneToday => 'Đã đọc hôm nay';

  @override
  String get skinsTitle => 'Giao diện';

  @override
  String get skinsSettingsSubtitle => 'Skin app và chuỗi hạt Tasbih';

  @override
  String get skinsTabApp => 'Skin app';

  @override
  String get skinsTabBeads => 'Chuỗi hạt';

  @override
  String get skinEmerald => 'Ngọc Lục Bảo';

  @override
  String get skinEmeraldDesc => 'Xanh emerald đậm, vàng nhạt';

  @override
  String get skinDesert => 'Hoàng Hôn Sa Mạc';

  @override
  String get skinDesertDesc => 'Cát ấm, ánh hổ phách, đồi cát';

  @override
  String get skinMedina => 'Đêm Medina';

  @override
  String get skinMedinaDesc => 'Chàm nửa đêm, trăng lưỡi liềm và sao';

  @override
  String get skinAndalus => 'Hồng Ngọc Andalus';

  @override
  String get skinAndalusDesc => 'Đỏ rượu vang, vàng hồng, dãy vòm móng ngựa';

  @override
  String get skinIsfahan => 'Gạch Men Isfahan';

  @override
  String get skinIsfahanDesc => 'Ngọc lam như gạch men, sao 8 cánh';

  @override
  String get skinAmethyst => 'Thạch Anh Tím';

  @override
  String get skinAmethystDesc => 'Tím đêm, vòng tròn đan xen';

  @override
  String get skinOnyxGold => 'Hắc Kim';

  @override
  String get skinOnyxGoldDesc => 'Đen tuyền, lưới và viền vàng ròng';

  @override
  String get skinRamadan => 'Đêm Ramadan';

  @override
  String get skinRamadanDesc =>
      'Xanh hoàng gia, đèn lồng vàng, mái vòm và trăng';

  @override
  String get beadWood => 'Gỗ trầm';

  @override
  String get beadJade => 'Ngọc bích';

  @override
  String get beadOnyx => 'Mã não đen';

  @override
  String get beadLapis => 'Lưu ly';

  @override
  String get beadCarnelian => 'Hồng mã não';

  @override
  String get beadPearl => 'Ngọc trai';

  @override
  String get beadAmethyst => 'Thạch anh tím';

  @override
  String get beadTurquoise => 'Ngọc lam';

  @override
  String get beadTigersEye => 'Mắt hổ';

  @override
  String get beadGolden => 'Vàng chạm trổ';

  @override
  String get skinInUse => 'Đang dùng';

  @override
  String get skinApply => 'Áp dụng';

  @override
  String get skinFree => 'Miễn phí';

  @override
  String get skinLocked => 'Đang khoá';

  @override
  String skinUnlockHasanat(String count) {
    return 'Đạt $count Hasanat';
  }

  @override
  String beadUnlockDhikr(String count) {
    return 'Đạt $count lần dhikr';
  }

  @override
  String get skinWatchAd => 'Xem quảng cáo: dùng thử 3 ngày';

  @override
  String get skinPremiumOnly => 'Chỉ có ở Premium';

  @override
  String get skinGetPremium => 'Mở vĩnh viễn bằng Premium';

  @override
  String get skinAdNotReady =>
      'Quảng cáo chưa sẵn sàng, vui lòng thử lại sau giây lát.';

  @override
  String skinUnlockedToast(String name) {
    return 'Đã mở khoá $name!';
  }

  @override
  String skinYourHasanat(String count) {
    return 'Hasanat của bạn: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return 'Số dhikr của bạn: $count';
  }

  @override
  String get skinChooseBeads => 'Chọn chuỗi hạt';

  @override
  String skinTrialLeft(String time) {
    return 'Dùng thử · còn $time';
  }

  @override
  String skinTrialToast(String name) {
    return 'Đã mở $name trong 3 ngày';
  }

  @override
  String get skinRamadanFreeHint => 'Miễn phí mỗi tháng Ramadan';

  @override
  String get skinsTabFrames => 'Khung';

  @override
  String get frameHint => 'Khung quanh tên chương. Miễn phí tất cả.';

  @override
  String get skinsTabCompass => 'La bàn';

  @override
  String get compassFollowTheme => 'Theo theme';

  @override
  String get compassHint => 'La bàn cao cấp có hiệu ứng động';

  @override
  String get compassChange => 'Đổi la bàn';

  @override
  String get compassCrystalEmerald => 'Pha lê ngọc lục bảo';

  @override
  String get compassBrassFiligree => 'Đồng chạm lộng';

  @override
  String get compassMalachite => 'Malachite viền vàng';

  @override
  String get compassIvoryEbony => 'Ngà và gỗ mun';

  @override
  String get compassStainedGlass => 'Kính màu';

  @override
  String get compassAstrolabe => 'Astrolabe';

  @override
  String get frameNone => 'Không khung';

  @override
  String get frameCartouche => 'Khung lục giác';

  @override
  String get frameClassic => 'Vàng cổ điển';

  @override
  String get frameMihrab => 'Vòm Mihrab';

  @override
  String get frameOttoman => 'Kiểu Ottoman';

  @override
  String get frameStar => 'Đầu ngôi sao';

  @override
  String get frameVine => 'Dây leo';

  @override
  String get frameBeads => 'Viền ngọc trai';

  @override
  String get frameRoyal => 'Vương miện';

  @override
  String get notificationPermissionNeeded =>
      'Hãy cho phép thông báo trong Cài đặt để nhận nhắc nhở này.';

  @override
  String skinLaunchTrialBanner(String time) {
    return 'Ra mắt giao diện & chuỗi hạt mới: dùng thử miễn phí tất cả trong 7 ngày. Còn $time';
  }

  @override
  String get newBadge => 'MỚI';

  @override
  String get iapSuccessTitle => 'Mua thành công';

  @override
  String iapSuccessBody(String product) {
    return '$product giờ là của bạn. Cảm ơn bạn đã ủng hộ ứng dụng!';
  }

  @override
  String get iapRestoredTitle => 'Đã khôi phục giao dịch';

  @override
  String iapRestoredBody(String product) {
    return '$product đã hoạt động lại trên thiết bị này.';
  }

  @override
  String get iapFailedTitle => 'Giao dịch chưa thành công';

  @override
  String get iapFailedBody =>
      'Bạn chưa bị trừ tiền. Hãy kiểm tra kết nối và phương thức thanh toán rồi thử lại.';

  @override
  String get iapUnlockSkins => 'Mở khóa mọi giao diện và hạt tasbih';

  @override
  String get iapChooseTheme => 'Chọn giao diện';

  @override
  String get hifzGuide =>
      'Chạm vào đây để học thuộc: nghe lặp lại từng ayah và ẩn chữ để tự kiểm tra';

  @override
  String get gotIt => 'Đã hiểu';

  @override
  String skinWatchAdDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Xem quảng cáo: dùng thử $days ngày',
    );
    return '$_temp0';
  }

  @override
  String skinWatchAdHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Xem quảng cáo: dùng thử $hours giờ',
    );
    return '$_temp0';
  }

  @override
  String skinTrialToastDays(String name, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Đã mở $name trong $days ngày',
    );
    return '$_temp0';
  }

  @override
  String skinTrialToastHours(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Đã mở $name trong $hours giờ',
    );
    return '$_temp0';
  }

  @override
  String get skinUnlockButton => 'Mở khóa';

  @override
  String get offlineDownloads => 'Tải về dùng offline';

  @override
  String get offlineDownloadsSubtitle => 'Đọc và nghe Quran khi không có mạng';

  @override
  String get offlineTranslationTitle => 'Bản dịch Quran';

  @override
  String offlineTranslationSaved(int saved) {
    return 'Đã lưu $saved/114 surah';
  }

  @override
  String get offlineTranslationBuiltIn =>
      'Chữ Ả Rập và bản dịch tiếng Anh có sẵn trong app, luôn dùng được offline.';

  @override
  String get offlineDownloadAll => 'Tải tất cả';

  @override
  String get offlineAudioTitle => 'Audio đọc Quran';

  @override
  String offlineAudioUsed(String reciter, String size) {
    return '$reciter · $size trên máy';
  }

  @override
  String offlineAudioFreeLimit(int count) {
    return 'Miễn phí: lưu tối đa $count surah. Premium: không giới hạn, tải toàn bộ Quran một chạm.';
  }

  @override
  String get offlineAudioDownloadQuran => 'Tải toàn bộ Quran';

  @override
  String get offlineDownloadFailed =>
      'Đã dừng tải. Kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get offlineRemoveDownload => 'Xoá bản tải';

  @override
  String get offlineLimitTitle => 'Đã hết lượt tải miễn phí';

  @override
  String offlineLimitBody(int count) {
    return 'Bản miễn phí lưu được $count surah. Xoá bớt một surah, hoặc nâng cấp Premium để tải không giới hạn.';
  }

  @override
  String get offlineGoPremium => 'Nâng cấp Premium';

  @override
  String get offlineDownloadAudio => 'Tải audio';

  @override
  String get offlineAvailable => 'Đã có offline';

  @override
  String get premiumYearlyTitle => 'Premium · Theo năm';

  @override
  String get premiumYearlyDesc =>
      'Không quảng cáo, mọi giao diện, nghe Quran offline không giới hạn';

  @override
  String get premiumLifetimeTitle => 'Premium · Trọn đời';

  @override
  String get premiumLifetimeDesc => 'Toàn bộ Premium, trả một lần';

  @override
  String get paywallBenefitOfflineAudio =>
      'Nghe toàn bộ Quran khi không có mạng';

  @override
  String get paywallSubscriptionNote =>
      'Tự gia hạn mỗi năm. Huỷ bất cứ lúc nào trong Google Play.';

  @override
  String get premiumMonthlyTitle => 'Premium · Theo tháng';

  @override
  String get premiumMonthlyDesc => 'Toàn bộ Premium, trả theo tháng';

  @override
  String paywallFreeTrialDays(int days) {
    return 'Dùng thử miễn phí $days ngày';
  }

  @override
  String paywallStartTrial(int days) {
    return 'Bắt đầu dùng thử $days ngày';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return 'Miễn phí $days ngày, sau đó $price/năm. Huỷ bất cứ lúc nào trong Google Play.';
  }

  @override
  String paywallTrialNoteMonthly(int days, String price) {
    return 'Miễn phí $days ngày, sau đó $price/tháng. Huỷ bất cứ lúc nào trong Google Play.';
  }

  @override
  String get paywallMonthlyNote =>
      'Tự gia hạn mỗi tháng. Huỷ bất cứ lúc nào trong Google Play.';

  @override
  String get skinPrayerTime => 'Theo Giờ Cầu Nguyện';

  @override
  String get skinPrayerTimeDesc =>
      'Tự đổi màu theo từng giờ: Fajr, Dhuhr, Asr, Maghrib, Isha';

  @override
  String get skinRamadanPremiumNote => 'Premium · Miễn phí trong tháng Ramadan';

  @override
  String get skinRamadanFreeBadge => 'Miễn phí Ramadan';

  @override
  String get skinPrayerTimeBadge => 'Tự đổi';

  @override
  String pointsBalance(int points) {
    return '$points điểm';
  }

  @override
  String get pointsTasksTitle => 'Nhiệm vụ hôm nay';

  @override
  String get pointsTasksSubtitle =>
      'Tích điểm để mở vĩnh viễn giao diện và hạt tasbih';

  @override
  String get pointsTaskPrayers => 'Đánh dấu đủ 5 lần cầu nguyện';

  @override
  String get pointsTaskQuran => 'Đọc Quran 2 phút';

  @override
  String get pointsTaskTasbih => 'Tasbih 100 lần';

  @override
  String get pointsTaskAzkar => 'Đọc xong một bài Azkar';

  @override
  String pointsTaskWatchAd(int done, int total) {
    return 'Xem quảng cáo ngắn ($done/$total)';
  }

  @override
  String pointsRedeem(int points) {
    return 'Đổi $points điểm · mở vĩnh viễn';
  }

  @override
  String pointsNeedMore(int points) {
    return 'Cần thêm $points điểm';
  }

  @override
  String pointsUnlockedToast(String name) {
    return 'Đã mở vĩnh viễn $name';
  }

  @override
  String pointsEarnedToast(int points) {
    return '+$points điểm';
  }

  @override
  String get pointsTasksButton => 'Nhiệm vụ';

  @override
  String get reciterTitle => 'Giọng đọc';

  @override
  String get reciterSubtitle =>
      'Bấm ▶ để nghe thử mọi giọng. Alafasy miễn phí; giọng khác mở bằng một quảng cáo ngắn hoặc Premium.';

  @override
  String get reciterStyleMurattal => 'Murattal';

  @override
  String get reciterStyleMujawwad => 'Mujawwad';

  @override
  String get reciterStyleMuallim => 'Muallim (dạy học)';

  @override
  String get reciterWordHighlight => 'Tô sáng từng chữ';

  @override
  String reciterDownloaded(int count) {
    return 'Đã tải $count surah';
  }

  @override
  String get reciterPreview => 'Nghe thử';

  @override
  String get reciterChange => 'Đổi giọng';

  @override
  String reciterChanged(String name) {
    return 'Đã đổi giọng: $name';
  }

  @override
  String reciterLockedTitle(String name) {
    return 'Đọc bằng giọng $name';
  }

  @override
  String reciterLockedBody(int hours) {
    return 'Nghe thử miễn phí. Xem một quảng cáo ngắn để dùng giọng này trong $hours giờ, hoặc mở mọi giọng với Premium.';
  }

  @override
  String reciterWatchAd(int hours) {
    return 'Xem quảng cáo · $hours giờ';
  }

  @override
  String get reciterUnlockAll => 'Mở mọi giọng với Premium';

  @override
  String reciterHoursLeft(int hours) {
    return 'còn $hours giờ';
  }

  @override
  String reciterExpired(String name, String free) {
    return 'Đã hết thời gian dùng giọng $name. Đang đọc bằng: $free';
  }

  @override
  String get paywallBenefitReciters =>
      'Mọi giọng đọc Quran, không cần xem quảng cáo';

  @override
  String get galleryTitle => 'Thiệp Hồi giáo';

  @override
  String get galleryTabAll => 'Tất cả';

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
      'Không tải được thiệp. Kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get galleryEmpty => 'Chưa có thiệp nào.';

  @override
  String get galleryPremiumHint =>
      'Ảnh cao cấp · xem một quảng cáo ngắn để tải xuống hoặc chia sẻ';

  @override
  String get galleryAdSkipped => 'Xem hết quảng cáo để mở ảnh này';

  @override
  String get toolkitKhatm => 'Khatm';

  @override
  String get toolkitZakat => 'Zakat';

  @override
  String get toolkitGuide => 'Wudu & Salah';

  @override
  String get toolkitQada => 'Cầu nguyện bù';

  @override
  String get toolkitFasting => 'Nhịn ăn';

  @override
  String get fastingTitle => 'Theo dõi nhịn ăn';

  @override
  String get fastingSubtitle => 'Ngày Sunnah, ngày nhịn bù và nhật ký';

  @override
  String get fastingToday => 'Hôm nay';

  @override
  String get fastDayEid => 'Ngày Eid: không được nhịn ăn';

  @override
  String get fastDayTashreeq => 'Ngày Tashreeq: không được nhịn ăn';

  @override
  String get fastDayRamadan => 'Ramadan: nhịn ăn bắt buộc';

  @override
  String get fastDayArafah => 'Ngày Arafah';

  @override
  String get fastDayAshura => 'Ashura (10 Muharram)';

  @override
  String get fastDayTasua => 'Tasu\'a (9 Muharram)';

  @override
  String get fastDayDhulHijjah => 'Những ngày đầu Dhu al-Hijjah';

  @override
  String get fastDayWhiteDays => 'Ngày trắng (13–15)';

  @override
  String get fastDayMonday => 'Nhịn ăn thứ Hai';

  @override
  String get fastDayThursday => 'Nhịn ăn thứ Năm';

  @override
  String get fastDayShawwal => 'Sáu ngày Shawwal';

  @override
  String get fastDayOrdinary => 'Hôm nay không phải ngày nhịn đặc biệt';

  @override
  String get fastingSunnahTag => 'Sunnah';

  @override
  String get fastingMarkToday => 'Hôm nay tôi nhịn ăn';

  @override
  String get fastingMarkedToday => 'Đã nhịn hôm nay';

  @override
  String get fastingQadaTitle => 'Ngày Ramadan cần nhịn bù';

  @override
  String fastingQadaOwed(int count) {
    return 'Còn $count ngày';
  }

  @override
  String fastingQadaDone(int count) {
    return 'đã bù $count';
  }

  @override
  String get fastingLogAsSunnah => 'Nhịn Sunnah hoặc tự nguyện';

  @override
  String get fastingLogAsQada => 'Nhịn bù ngày Ramadan';

  @override
  String get fastingClear => 'Không nhịn';

  @override
  String fastingThisMonth(int count) {
    return 'Đã nhịn $count ngày trong tháng';
  }

  @override
  String get fastingUpcoming => 'Ngày nhịn Sunnah sắp tới';

  @override
  String fastingInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còn $days ngày',
      one: 'Ngày mai',
      zero: 'Hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get fastingLegendFasted => 'Đã nhịn';

  @override
  String get fastingLegendForbidden => 'Không được nhịn';

  @override
  String get fastingFutureDay => 'Chỉ đánh dấu được khi đến ngày đó.';

  @override
  String get fastingForbiddenDay => 'Không được nhịn ăn vào ngày này.';

  @override
  String get galleryDownload => 'Tải xuống';

  @override
  String get galleryShare => 'Chia sẻ';

  @override
  String galleryDownloading(int percent) {
    return 'Đang tải $percent%';
  }

  @override
  String get galleryPreparing => 'Đang chuẩn bị…';

  @override
  String get gallerySaved => 'Đã lưu vào thư viện ảnh';

  @override
  String get gallerySaveFailed => 'Không lưu được ảnh. Hãy thử lại.';

  @override
  String get galleryShareFailed => 'Không chia sẻ được ảnh. Hãy thử lại.';

  @override
  String get galleryPermissionTitle => 'Cho phép truy cập ảnh';

  @override
  String galleryPermissionBody(String app) {
    return 'Để lưu thiệp, hãy cho phép $app thêm ảnh trong Cài đặt.';
  }

  @override
  String get galleryOpenSettings => 'Mở Cài đặt';

  @override
  String galleryShareText(String app) {
    return 'Gửi từ $app';
  }

  @override
  String get galleryQuotes => 'Trích dẫn';

  @override
  String get shareImageTitle => 'Chia sẻ dạng ảnh';

  @override
  String get shareImageShare => 'Chia sẻ';

  @override
  String get shareImageTranslation => 'Bản dịch';

  @override
  String get shareImageTransliteration => 'Phiên âm';

  @override
  String get shareAsImage => 'Chia sẻ dạng ảnh';

  @override
  String get ayahSearchHint => 'Tìm câu kinh: từ khóa, chữ Ả Rập hoặc 2:255';

  @override
  String get ayahSearchTip =>
      'Tìm theo chữ Ả Rập (không cần dấu), phiên âm hoặc bản dịch';

  @override
  String ayahSearchCount(int count) {
    return '$count câu';
  }

  @override
  String get ayahSearchEmpty =>
      'Không có câu nào khớp. Thử ít từ hơn hoặc cách viết khác.';

  @override
  String get ayahSearchAll => 'Tất cả';

  @override
  String get ayahSearchOpen => 'Tìm trong các câu kinh';

  @override
  String ayahSearchFor(String query) {
    return 'Tìm \"$query\" trong các câu kinh';
  }

  @override
  String get locationPickerTitle => 'Vị trí';

  @override
  String get locationUseDevice => 'Dùng vị trí hiện tại của tôi';

  @override
  String get locationDeviceNow => 'Giờ cầu nguyện theo vị trí thiết bị';

  @override
  String locationManualNow(String place) {
    return 'Đang dùng: $place';
  }

  @override
  String get locationManual => 'Vị trí (chọn thủ công)';

  @override
  String get locationSearchHint => 'Tìm quốc gia hoặc thành phố';

  @override
  String get locationSearchCityHint => 'Tìm thành phố';

  @override
  String get locationCities => 'Thành phố';

  @override
  String get locationCountries => 'Quốc gia';

  @override
  String get locationNoMatch => 'Không tìm thấy';

  @override
  String prePrayerTitle(String prayer, int minutes) {
    return '$prayer sau $minutes phút nữa';
  }

  @override
  String get prePrayerBody =>
      'Chuẩn bị nhé: lấy nước wudu và sẵn sàng cho giờ cầu nguyện.';

  @override
  String get prePrayerSetting => 'Nhắc trước giờ cầu nguyện';

  @override
  String get prePrayerOff => 'Tắt: không nhắc trước giờ cầu nguyện';

  @override
  String prePrayerOn(int minutes) {
    return 'Nhắc trước mỗi giờ cầu nguyện $minutes phút';
  }

  @override
  String prePrayerMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get adhanBackgroundTitle => 'Hình nền màn hình Adhan';

  @override
  String get adhanBackgroundSubtitle =>
      'Chọn ảnh nền cho màn hình báo Adhan toàn màn hình';

  @override
  String get adhanPreview => 'Xem trước';

  @override
  String get adhanPreviewQuote =>
      'Hãy tạm dừng công việc và dành thời gian cho Allah.';

  @override
  String get audioSettingsTitle => 'Cài đặt phát';

  @override
  String get audioSeek => 'Tua';

  @override
  String get audioRestartAyah => 'Phát lại ayah này từ đầu';

  @override
  String get audioSpeed => 'Tốc độ';

  @override
  String get audioRepeat => 'Lặp lại';

  @override
  String get audioRepeatHifzNote =>
      'Khi đang học thuộc, số lần lặp theo cài đặt học thuộc.';

  @override
  String get audioLoopOff => 'Tắt';

  @override
  String get audioLoopAyah => 'Ayah này';

  @override
  String audioLoopSurahTimes(int count) {
    return 'Surah thêm $count lần';
  }

  @override
  String get audioLoopInfinite => 'Lặp mãi';

  @override
  String audioLoopsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Surah sẽ phát thêm $count lần',
      zero: 'Lượt cuối của surah',
    );
    return '$_temp0';
  }

  @override
  String get offlineTranslationAdSkipped =>
      'Xem hết quảng cáo để tải bản dịch về đọc offline.';

  @override
  String get alarmDisplayPromptTitle => 'Hiện màn Adhan khi đến giờ';

  @override
  String get alarmDisplayPromptBody =>
      'Để màn Adhan tự mở khi đến giờ cầu nguyện, kể cả lúc bạn đang dùng ứng dụng khác hay đang khoá máy, hãy cho phép 2 cài đặt tiếp theo: báo thức toàn màn hình và hiển thị trên ứng dụng khác.';

  @override
  String get alarmDisplayPromptAllow => 'Cho phép';

  @override
  String get alarmDisplayPromptLater => 'Để sau';

  @override
  String ramadanStartsOn(String date) {
    return 'bắt đầu khoảng $date';
  }

  @override
  String get ramadanTimesVoluntary => 'Giờ hôm nay, nếu bạn nhịn ăn Sunnah';

  @override
  String get ramadanSuhoorReminderLater =>
      'Trước Fajr 45 phút, khi Ramadan bắt đầu';

  @override
  String ramadanLogLocked(String date) {
    return 'Nhật ký nhịn ăn sẽ mở khi Ramadan bắt đầu (khoảng $date).';
  }

  @override
  String ramadanDayNotYet(int day) {
    return 'Chưa đến ngày $day của Ramadan.';
  }

  @override
  String ramadanLastYear(int year, int count, int total) {
    return 'Ramadan $year AH: bạn đã nhịn $count/$total ngày';
  }

  @override
  String paywallPerMonth(String price) {
    return '$price/tháng';
  }

  @override
  String paywallSavePercent(int percent) {
    return 'Tiết kiệm $percent%';
  }

  @override
  String pointsGainToast(int points, int total) {
    return '+$points điểm · Tổng $total';
  }

  @override
  String get pointsUnit => 'điểm';

  @override
  String get pointsCelebrateTitle => 'Nhận điểm thành công!';

  @override
  String pointsCelebrateTotal(int points) {
    return 'Tổng: $points điểm';
  }

  @override
  String get pointsCelebrateHint => 'Chạm để tiếp tục';

  @override
  String get appUpdateTitle => 'Đã có phiên bản mới';

  @override
  String get appUpdateBody =>
      'Cập nhật Quran Pro để dùng các tính năng mới nhất, chạy mượt và ổn định hơn.';

  @override
  String get appUpdateNow => 'Cập nhật ngay';

  @override
  String get appUpdateLater => 'Để sau';

  @override
  String get offlineTitle => 'Bạn đang offline';

  @override
  String get offlineBody =>
      'Tính năng này cần kết nối mạng. Bật Wi-Fi hoặc dữ liệu di động, tính năng sẽ tự mở.';

  @override
  String get offlineStillWorks => 'Vẫn dùng được khi offline';

  @override
  String get offlineDownloadedAudio => 'Audio đã tải';

  @override
  String get offlinePrayerTimes => 'Giờ cầu nguyện & adhan';

  @override
  String get offlineRetry => 'Thử lại';

  @override
  String get offlineStill => 'Vẫn chưa có mạng';

  @override
  String get offlineBanner =>
      'Đang offline · Chỉ dùng được Quran và giờ cầu nguyện. Bật mạng để dùng mọi tính năng';

  @override
  String get offlineDialogBody =>
      'Khi không có mạng chỉ dùng được Quran, audio đã tải và giờ cầu nguyện kèm adhan. Bật Wi-Fi hoặc dữ liệu di động để dùng Qibla, Tasbih, Azkar và mọi tính năng khác.';

  @override
  String get offlineContinue => 'Dùng offline';

  @override
  String get offlineTurnOn => 'Bật kết nối mạng';

  @override
  String get skinsTabAdhan => 'Adhan';

  @override
  String get adOpening => 'Đang tải quảng cáo…';

  @override
  String get skinRamadanFreeLine => '🌙 Miễn phí cả tháng Ramadan';

  @override
  String get skinRamadanFreeNow => '🌙 Đang miễn phí suốt tháng Ramadan';

  @override
  String get alarmVibrateOnly => 'Chỉ rung cho giờ này';

  @override
  String get prayerAlertQuestion => 'Báo giờ cầu nguyện bằng cách nào?';

  @override
  String get prayerAlertAdhan => 'Tiếng Adhan';

  @override
  String get prayerAlertChangeLater =>
      'Bạn có thể đổi cho từng giờ ở màn hình chính.';

  @override
  String get inviteFriends => 'Mời bạn bè';

  @override
  String inviteFriendsSubtitle(int points) {
    return 'Nhận $points Điểm mỗi ngày khi mời bạn';
  }

  @override
  String get inviteSheetTitle => 'Mời bạn bè, nhận Điểm';

  @override
  String get inviteRewardYou => 'Bạn, mỗi ngày một lần';

  @override
  String get inviteRewardFriend => 'Bạn bè, khi cài app';

  @override
  String get inviteDoneToday => 'Hôm nay đã nhận, mai quay lại nhé';

  @override
  String get inviteSheetBody =>
      'Chia sẻ Quran Pro để bạn bè không bỏ lỡ giờ cầu nguyện. Điểm dùng để mở giao diện và hạt tasbih.';

  @override
  String get inviteShareButton => 'Chia sẻ link mời';

  @override
  String inviteShareMessage(int points, String link) {
    return 'Assalamu alaikum! Mình dùng Quran Pro để xem giờ cầu nguyện có adhan, hướng Qibla và đọc Quran. Cài qua link của mình để nhận $points Điểm miễn phí: $link';
  }

  @override
  String get inviteWelcomeTitle => 'Quà chào mừng từ bạn của bạn';

  @override
  String get pointsTaskInvite => 'Mời một người bạn';

  @override
  String get appNewsSetting => 'Tin từ ứng dụng';

  @override
  String get appNewsSettingSubtitle =>
      'Bản cập nhật mới và đôi khi là lời nhắc';

  @override
  String get dailyGiftTitle => 'Quà mỗi ngày';

  @override
  String get dailyGiftHint => 'Lỡ một ngày? Bạn vẫn đi tiếp từ chỗ cũ.';

  @override
  String dailyGiftDay(int day) {
    return 'Ngày $day';
  }

  @override
  String dailyGiftClaim(int points) {
    return 'Nhận +$points';
  }

  @override
  String get giftWheelTitle => 'Vòng quay quà tặng';

  @override
  String giftWheelSubtitleSpins(int count) {
    return 'Bạn có $count lượt quay';
  }

  @override
  String get giftWheelSubtitleAd => 'Xem quảng cáo để quay thêm';

  @override
  String get giftWheelDone => 'Hết lượt hôm nay, hẹn bạn ngày mai!';

  @override
  String get giftWheelSpin => 'Quay';

  @override
  String giftWheelWatchAd(int points) {
    return 'Xem quảng cáo: +$points điểm, +1 lượt';
  }

  @override
  String giftWheelAdsLeft(int left, int total) {
    return 'Hôm nay còn $left/$total quảng cáo';
  }

  @override
  String giftWheelAdEarned(int points) {
    return 'Đã nhận +$points điểm và 1 lượt quay';
  }

  @override
  String giftWheelWon(int points) {
    return 'Bạn nhận được $points điểm';
  }

  @override
  String get giftWheelOdds => 'Tỉ lệ mỗi lượt quay';

  @override
  String giftWheelNote(int points) {
    return 'Lượt nào cũng có quà. Các ô trông bằng nhau, nhưng tỉ lệ đúng như bảng này. Nếu bạn đã mở hết giao diện hoặc hạt, quà đổi thành $points điểm.';
  }

  @override
  String get discoverMorning => 'Bắt đầu buổi sáng bằng việc tưởng nhớ Allah';

  @override
  String get discoverEvening =>
      'Khép lại một ngày trong bình an với azkar buổi tối';

  @override
  String get discoverSleep => 'Vài lời dua trước khi bạn chìm vào giấc ngủ';

  @override
  String get discoverLateNight =>
      'Đêm đang yên tĩnh, đọc vài câu Quran trước Fajr';

  @override
  String get discoverFriday =>
      'Hôm nay là thứ Sáu, dành chút thời gian cho Surah Al-Kahf';

  @override
  String discoverBeforePrayer(String prayer) {
    return 'Sắp đến giờ $prayer. Xác định hướng Qibla để sẵn sàng';
  }

  @override
  String discoverAfterPrayer(String prayer) {
    return 'Sau giờ $prayer, nán lại một chút cùng tasbih';
  }

  @override
  String get discoverRamadan =>
      'Suhoor, iftar và dua: mọi thứ cho ngày nhịn chay hôm nay';

  @override
  String get discoverFastMonday =>
      'Mai là thứ Hai, ngày nhiều người chọn nhịn chay sunnah';

  @override
  String get discoverFastThursday =>
      'Mai là thứ Năm, ngày nhiều người chọn nhịn chay sunnah';

  @override
  String get discoverQuran =>
      'Mỗi ngày một trang Quran, có bản dịch và giọng đọc';

  @override
  String get discoverNames => 'Tìm hiểu 99 danh xưng của Allah, từng tên một';

  @override
  String get discoverTasbih => 'Đếm dhikr ở bất cứ đâu với tasbih điện tử';

  @override
  String get discoverKhatm =>
      'Lên kế hoạch Khatm, đọc trọn Quran theo nhịp của bạn';

  @override
  String get discoverGallery =>
      'Những tấm thiệp Hồi giáo đẹp để gửi người thân yêu';

  @override
  String get discoverCalendar =>
      'Xem ngày Hijri và những ngày quan trọng sắp tới';

  @override
  String get prayerAlertNotify => 'Thông báo';

  @override
  String prayerAlertAppliesTo(String prayer) {
    return 'Áp dụng cho $prayer mỗi ngày.';
  }

  @override
  String get prayerAlertVibrate => 'Rung';

  @override
  String get prayerAlertVibrateNote => 'Điện thoại sẽ rung khi đến giờ này.';

  @override
  String get prayerAlertModeMute => 'Im lặng';

  @override
  String get prayerAlertModeDing => 'Ding';

  @override
  String get prayerAlertModeChime => 'Chuông';

  @override
  String get prayerAlertModeAdhan => 'Adhan';

  @override
  String get prayerAlertMute => 'Không có âm thanh';

  @override
  String get prayerAlertDing => 'Âm thanh mặc định';

  @override
  String get prayerAlertDingNote => 'Chỉ một tiếng \"ding\" ngắn.';

  @override
  String get prayerAlertMedina => 'Adhan – Thánh đường Nhà Tiên tri';

  @override
  String get prayerAlertChime => 'Chuông nhẹ';

  @override
  String get prayerAlertChimeNote => 'Giai điệu nhẹ, lặp lại đến khi bạn tắt.';

  @override
  String get prayerAlertShort => 'Adhan ngắn, lặp lại đến khi bạn tắt.';

  @override
  String prayerAlertFullFajr(String length) {
    return 'Adhan Fajr đầy đủ · $length';
  }

  @override
  String prayerAlertFull(String length) {
    return 'Adhan đầy đủ · $length';
  }

  @override
  String get discoverLater => 'Để sau';

  @override
  String get prayerAlertTitle => 'Thông báo cầu nguyện';

  @override
  String get sunriseShort => 'Bình minh';

  @override
  String get prayerAlertSunrise => 'Mặt trời mọc';

  @override
  String get prayerAlertSunriseTitle => 'Mặt trời đã mọc';

  @override
  String get prayerAlertSunriseBody => 'Giờ Fajr đã kết thúc.';

  @override
  String get prayerAlertOn => 'Bật';

  @override
  String get prayerAlertOff => 'Tắt';

  @override
  String get giftWheelWelcomeHeading => 'Quà chào mừng';

  @override
  String giftWheelWelcomeTitle(int count) {
    return 'Bạn có $count lượt quay may mắn';
  }

  @override
  String get giftWheelWelcomeBody =>
      'Lượt nào cũng có quà: điểm, giao diện, hạt tasbih. Dùng trong hôm nay nhé!';

  @override
  String get giftWheelDailyHeading => 'Quà hôm nay';

  @override
  String giftWheelDailyTitle(int count) {
    return 'Bạn được cộng $count lượt quay';
  }

  @override
  String get giftWheelDailyBody =>
      'Mỗi ngày mở app, bạn có 1 lượt quay miễn phí.';

  @override
  String get giftWheelOpen => 'Quay ngay';

  @override
  String get giftWheelLater => 'Để sau';

  @override
  String giftWheelSpinUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'lượt quay',
    );
    return '$_temp0';
  }

  @override
  String get giftWheelMoreSpins => 'Được quay thêm!';

  @override
  String giftWheelPrizePoints(int count) {
    return '$count điểm';
  }

  @override
  String giftWheelPrizeSpins(int count) {
    return 'Thêm $count lượt quay';
  }

  @override
  String giftWheelPrizeSkin(int count) {
    return 'Giao diện cao cấp, miễn phí $count ngày';
  }

  @override
  String giftWheelPrizeBead(int count) {
    return 'Hạt tasbih cao cấp, miễn phí $count ngày';
  }

  @override
  String giftWheelWonItem(String name, int count) {
    return '$name: miễn phí $count ngày';
  }

  @override
  String get giftWheelSkinWon => 'Giao diện mới cho ứng dụng của bạn';

  @override
  String get giftWheelBeadWon => 'Hạt mới cho chuỗi tasbih của bạn';

  @override
  String get giftWheelItemBody =>
      'Đã mở khóa. Bạn cũng có thể đổi sau trong mục Giao diện.';

  @override
  String get giftWheelUseNow => 'Dùng ngay';

  @override
  String get troubleshootTitle => 'Khắc phục sự cố';

  @override
  String get troubleshootSubtitle => 'Kiểm tra để adhan báo đúng giờ';

  @override
  String troubleshootIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sự cố cần khắc phục',
    );
    return '$_temp0';
  }

  @override
  String get troubleshootIssuesBody => 'Adhan có thể báo trễ hoặc không hiện.';

  @override
  String get troubleshootAllGood => 'Mọi thứ đều ổn';

  @override
  String get troubleshootAllGoodBody => 'Không thấy gì cản adhan trên máy này.';

  @override
  String get troubleshootTurnOn => 'Bật';

  @override
  String get troubleshootFix => 'Khắc phục ngay';

  @override
  String get troubleshootAdhanOk => 'Thông báo adhan đang bật';

  @override
  String get troubleshootAdhanIssue => 'Thông báo adhan đang tắt';

  @override
  String get troubleshootAdhanWhy =>
      'Cả 5 giờ cầu nguyện đều đang tắt nên sẽ không có gì báo.';

  @override
  String get troubleshootTimesOk => 'Đã có giờ cầu nguyện';

  @override
  String get troubleshootTimesIssue => 'Chưa có giờ cầu nguyện';

  @override
  String get troubleshootTimesWhy =>
      'App cần vị trí của bạn để tính giờ cầu nguyện.';

  @override
  String get troubleshootNotificationsOk => 'Đã cho phép thông báo';

  @override
  String get troubleshootNotificationsIssue => 'Thông báo đang bị chặn';

  @override
  String get troubleshootNotificationsWhy =>
      'Bạn sẽ không thấy thông báo adhan và lời nhắc.';

  @override
  String get troubleshootExactOk => 'Báo đúng từng phút';

  @override
  String get troubleshootExactIssue => 'Báo thức chính xác đang tắt';

  @override
  String get troubleshootExactWhy => 'Máy có thể báo adhan trễ tới 1 giờ.';

  @override
  String get troubleshootFullScreenOk =>
      'Hiện adhan toàn màn hình khi khoá máy';

  @override
  String get troubleshootFullScreenIssue => 'Adhan toàn màn hình đang tắt';

  @override
  String get troubleshootFullScreenWhy =>
      'Khi khoá máy, màn adhan sẽ không tự mở.';

  @override
  String get troubleshootOverlayOk => 'Hiện adhan trên ứng dụng khác';

  @override
  String get troubleshootOverlayIssue =>
      'Adhan chưa hiện được trên ứng dụng khác';

  @override
  String get troubleshootOverlayWhy =>
      'Khi bạn đang dùng ứng dụng khác, màn adhan sẽ không tự mở.';

  @override
  String get troubleshootBatteryOk => 'Tiết kiệm pin không chặn adhan';

  @override
  String get troubleshootBatteryIssue => 'Tiết kiệm pin có thể chặn adhan';

  @override
  String get troubleshootBatteryWhy =>
      'Cho phép app chạy nền để máy không tự đóng app.';
}
