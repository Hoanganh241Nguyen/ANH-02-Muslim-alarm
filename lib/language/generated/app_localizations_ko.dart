// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get week => '주';

  @override
  String get month => '월';

  @override
  String get lifetime => '전체';

  @override
  String get appTitle => 'Quran Pro: Al Quran Majeed';

  @override
  String get prayerAlarmDefaultQuote => '잠시 일을 멈추고 알라를 위한 시간을 가지세요.';

  @override
  String get prayerAlarmDefaultName => '예배';

  @override
  String productUnavailable(Object id) {
    return '$id 상품은 구매할 수 없습니다.';
  }

  @override
  String purchaseSuccessful(Object productId) {
    return '$productId 구매가 완료되었습니다!';
  }

  @override
  String purchaseRestored(Object productId) {
    return '$productId 구매가 복원되었습니다!';
  }

  @override
  String daysCount(Object count) {
    return '$count일';
  }

  @override
  String upcomingPrayer(Object prayerName) {
    return '다음: $prayerName';
  }

  @override
  String distanceToMecca(Object distance) {
    return '메카까지 거리: ${distance}km';
  }

  @override
  String snoozeMinutes(Object minutes) {
    return '$minutes분 후에 다시 알림';
  }

  @override
  String prayerTimeArrived(Object prayerName) {
    return '$prayerName 예배 시간입니다';
  }

  @override
  String roundValue(Object round) {
    return '라운드: $round';
  }

  @override
  String selectedLanguage(Object language) {
    return '$language 선택됨';
  }

  @override
  String juzNumber(Object juz) {
    return '주즈 $juz';
  }

  @override
  String pageNumber(Object page) {
    return '$page페이지';
  }

  @override
  String hizbNumber(Object hizb) {
    return '히즈브 $hizb';
  }

  @override
  String surahVerse(Object surahName, Object verse) {
    return '$surahName: 아야 $verse';
  }

  @override
  String surahAyahCount(Object count) {
    return '아야 $count개';
  }

  @override
  String ayahNo(Object ayah) {
    return '아야 번호: $ayah';
  }

  @override
  String readingProgressAyahCount(Object current, Object total) {
    return '$total개 아야 중 $current개';
  }

  @override
  String get selectSurah => '수라 선택';

  @override
  String get meccan => '메카 계시';

  @override
  String get medinan => '메디나 계시';

  @override
  String levelNumber(Object level) {
    return '레벨 $level';
  }

  @override
  String get surahAlBaqarah2238 => '(수라 알바카라 2:238)';

  @override
  String get text1juz => '주즈 1개';

  @override
  String get text199usd => '1.99 USD';

  @override
  String get text10pages => '10페이지';

  @override
  String get text100dhikr => '디크르 100회';

  @override
  String get text299usd => '2.99 USD';

  @override
  String get text20pages => '20페이지';

  @override
  String get text28cclearsky => '28°C - 맑음';

  @override
  String get text499usd => '4.99 USD';

  @override
  String get text5pages => '5페이지';

  @override
  String get text799usd => '7.99 USD';

  @override
  String get about => '정보';

  @override
  String get aboutQuranPro => 'Quran Pro 정보';

  @override
  String get activity => '활동';

  @override
  String get adIsLoadingPleaseTryAgainSoon => '광고를 불러오는 중입니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get addCustomDhikr => '커스텀 디크르 추가';

  @override
  String get addCustomDhikr2 => '커스텀 디크르 추가';

  @override
  String get addDhikr => '디크르 추가';

  @override
  String get adjustPosition => '위치 조정';

  @override
  String get afternoon => '오후';

  @override
  String get alMasjidAlHaram => '알마스지드 알하람';

  @override
  String get alhamdulillahiRabbilAlamin => '알함두릴라히 랍빌 알라민';

  @override
  String get alignedToQibla => '키블라 정렬됨';

  @override
  String get allPraiseIsDueToAllah => '모든 찬미는 알라께';

  @override
  String get allPremiumFeaturesAtADiscountedPrice => '모든 프리미엄 기능을 할인된 가격에';

  @override
  String get allInOneQuranApp => '올인원 꾸란 앱';

  @override
  String get allahIsSufficientForMeThereIsNo => '알라께서 나에게 충분하시니, 그분 외에 신은 없습니다';

  @override
  String get allahIsTheGreatest => '알라는 가장 위대하십니다';

  @override
  String get allahuAkbar => '알라후 아크바르';

  @override
  String get allahummaSalliAlaMuhammad => '알라훔마 살리 알라 무함마드';

  @override
  String get allowLocationPermissionOrTapRetryToUse =>
      '위치 권한을 허용하거나 다시 시도를 눌러 대체 일정을 사용하세요.';

  @override
  String get allowNotificationsToReceivePrayerTimesAndDaily =>
      '예배 시간과 일일 알림을 받으려면 알림을 허용하세요.';

  @override
  String get allowTheAppToRunInTheBackground => '앱의 백그라운드 실행 허용';

  @override
  String get app => '앱';

  @override
  String get arabic => '아랍어';

  @override
  String get asr => '아스르';

  @override
  String get auzuBillahiMinAshShaytanirRajim => '아우주 빌라히 미나쉬 샤이타닛 라짐';

  @override
  String get avg => '평균';

  @override
  String get ayah => '아야';

  @override
  String get batteryOptimization => '배터리 최적화';

  @override
  String get beautifulWidgets => '아름다운 위젯';

  @override
  String get bestValue => '최고 혜택';

  @override
  String get blackOnyx => '블랙 오닉스';

  @override
  String get bookmarks => '북마크';

  @override
  String get brightIvoryInterface => '밝은 아이보리 화면';

  @override
  String get calculatingDistance => '거리 계산 중...';

  @override
  String get calibrateYourDirection => '방향을 보정하세요';

  @override
  String get cancel => '취소';

  @override
  String get change => '변경';

  @override
  String get changeTasbihMode => '타스비흐 모드를 변경할까요?';

  @override
  String get chooseDhikr => '디크르 선택';

  @override
  String get chooseDisplayLanguage => '표시 언어 선택';

  @override
  String get chooseTheme => '테마 선택';

  @override
  String get chooseYourPreferredLanguage => '원하는 언어를 선택하세요';

  @override
  String get clickOrSwipeToCount => '탭하거나 밀어서 세기';

  @override
  String get close => '닫기';

  @override
  String get closeCustomGoal => '커스텀 목표 닫기';

  @override
  String get completeAtLeast33Dhikr => '디크르 33회 이상 완료';

  @override
  String get connectYourHeartWithTheHolyQuran => '성 꾸란과 마음을 이어보세요.';

  @override
  String get continueReading => '이어서 읽기';

  @override
  String get countsPerRound => '라운드당 횟수';

  @override
  String get curateYourCollectionWithMasterCraftedSpiritualGems =>
      '장인이 빚은 영적인 보석으로 컬렉션을 채워보세요.';

  @override
  String get current => '현재';

  @override
  String get current2 => '현재';

  @override
  String get currentLocationToMecca => '현재 위치에서 메카까지';

  @override
  String get currentProgressWillResetForTheNewMode =>
      '현재 진행 상황은 새 모드에서 초기화됩니다.';

  @override
  String get currentStreak => '현재 연속 기록';

  @override
  String get custom => '커스텀';

  @override
  String get customDhikr => '커스텀 디크르';

  @override
  String get customGoal => '커스텀 목표';

  @override
  String get customPrayerSounds => '커스텀 예배 알림음';

  @override
  String get dailyGoal => '일일 목표';

  @override
  String get dailyQuests => '일일 퀘스트';

  @override
  String get dailyQuranReminder => '일일 꾸란 알림';

  @override
  String get dailyReminders => '일일 알림';

  @override
  String get dailyTasbih => '일일 타스비흐';

  @override
  String get dark => '다크';

  @override
  String get dawn => '새벽';

  @override
  String get debug => '디버그';

  @override
  String get dhikr => '디크르';

  @override
  String get dhikrActivity => '디크르 활동';

  @override
  String get dhuAlHijjah => '둘 히자';

  @override
  String get dhuAlQadah => '둘 카다';

  @override
  String get dhuhr => '주흐르';

  @override
  String get direction => '방향';

  @override
  String get disableBatteryOptimization => '배터리 최적화 해제';

  @override
  String get disableOptimization => '최적화 해제';

  @override
  String get distance => '거리';

  @override
  String get e => '동';

  @override
  String get eGHasbunallah => '예: 하스분알라';

  @override
  String get east => '동쪽';

  @override
  String get enableAutoStart => '자동 실행 켜기';

  @override
  String get enableNotifications => '알림 켜기';

  @override
  String get notificationsEnabled => '알림이 켜져 있습니다';

  @override
  String get enableReminders => '리마인더 켜기';

  @override
  String get english => '영어';

  @override
  String get enterYourName => '이름을 입력하세요';

  @override
  String get equipped => '장착됨';

  @override
  String get everythingYouNeedForABetterQuranExperience =>
      '더 나은 꾸란 경험에 필요한 모든 것.';

  @override
  String get fajr => '파즈르';

  @override
  String get feedback => '피드백';

  @override
  String get first => '처음';

  @override
  String get forTheMostAccurateResultsKeepYourPhone =>
      '가장 정확한 결과를 위해 휴대폰을 수평으로 두고 자석이 있는 물건에서 멀리 하세요.';

  @override
  String get free => '무료';

  @override
  String get fullBundle => '전체 번들';

  @override
  String get getAnAdFreeExperienceForever => '광고 없는 환경을 평생 이용하세요';

  @override
  String get getRemindedToReadAndStayConsistent => '알림을 받고 꾸준히 읽어보세요.';

  @override
  String get getStarted => '시작하기';

  @override
  String get gloryAndPraiseBeToAllah => '알라께 영광과 찬미를';

  @override
  String get gloryBeToAllah => '알라께 영광을';

  @override
  String get gloryBeToAllahTheMagnificent => '위대하신 알라께 영광을';

  @override
  String get goToHome => '홈으로';

  @override
  String get goldenEngraved => '골드 각인';

  @override
  String get greenJade => '그린 제이드';

  @override
  String get hMm => 'H:mm';

  @override
  String get hanoiVietnam => '하노이, 베트남';

  @override
  String get haptic => '진동';

  @override
  String get hasanatHub => '하사나트 센터';

  @override
  String get hasbiyallahuLaIlahaIllaHuwa => '하스비얄라후 라 일라하 일라 후와';

  @override
  String get hhMm => 'HH:mm';

  @override
  String get hhMmA => 'hh:mm a';

  @override
  String get home => '홈';

  @override
  String get howYourDataIsHandled => '데이터 처리 방식';

  @override
  String get iSeekForgivenessFromAllah => '알라께 용서를 구합니다';

  @override
  String get iSeekRefugeInAllahFromTheAccursed => '저주받은 샤이탄으로부터 알라께 보호를 구합니다';

  @override
  String get immediateAlerts => '즉시 알림';

  @override
  String get inTheNameOfAllah => '알라의 이름으로';

  @override
  String get indeedWeBelongToAllahAndToHim => '실로 우리는 알라께 속하며 그분께로 돌아갑니다';

  @override
  String get innaLillahiWaInnaIlayhiRajiun => '인나 릴라히 와 인나 일라이히 라지운';

  @override
  String get isha => '이샤';

  @override
  String get jumadaAlAwwal => '주마다 알아우왈';

  @override
  String get jumadaAlThani => '주마다 알사니';

  @override
  String get juz => '주즈';

  @override
  String get juz2 => '주즈';

  @override
  String get keepAdhanAlarmsReliable => '아잔 알람을 안정적으로 유지';

  @override
  String get keepItUpYouReDoingGreat => '계속하세요! 아주 잘하고 있어요.';

  @override
  String get keepPrayerCallsReliableEvenWhenTheApp =>
      '앱이 종료되어도 아잔을 안정적으로 알려드립니다.';

  @override
  String get laHawlaWaLaQuwwataIllaBillah => '라 하울라 왈라 쿠와타 일라 빌라';

  @override
  String get laIlahaIllallah => '라 일라하 일랄라';

  @override
  String get language => '언어';

  @override
  String get lapisLazuli => '라피스 라줄리';

  @override
  String get last7Days => '최근 7일';

  @override
  String get later => '나중에';

  @override
  String get letSBeginYourBeautifulJourneyWithThe => '꾸란과 함께 아름다운 여정을 시작해요.';

  @override
  String get letSPersonalizeYourExperience => '나에게 맞게\n설정해 볼까요';

  @override
  String get light => '라이트';

  @override
  String get lightMode => '라이트 모드';

  @override
  String get listenToOrReadAnyAyahToday => '오늘 아야를 듣거나 읽기';

  @override
  String get locating => '위치 확인 중...';

  @override
  String get location => '위치';

  @override
  String get locationPermissionsAreDenied => '위치 권한이 거부되었습니다';

  @override
  String get locationPermissionsArePermanentlyDenied => '위치 권한이 영구적으로 거부되었습니다.';

  @override
  String get locationServicesAreDisabled => '위치 서비스가 꺼져 있습니다.';

  @override
  String get longestStreak => '최장 연속 기록';

  @override
  String get maghrib => '마그리브';

  @override
  String get maybeLater => '다음에 하기';

  @override
  String get meccaSaudiArabia => '메카, 사우디아라비아';

  @override
  String get misharyRashidAlafasy => 'Mishary Rashid Alafasy';

  @override
  String get mmmDdYyyy => 'MMM dd, yyyy';

  @override
  String get myLordForgiveAndHaveMercy => '주여, 용서하시고 자비를 베푸소서';

  @override
  String get myLordIAmInNeedOfWhatever => '주여, 당신이 내리시는 은혜가 저에게 필요합니다';

  @override
  String get myLordIncreaseMeInKnowledge => '주여, 저에게 지식을 더하여 주소서';

  @override
  String get myLordMakeItEasyAndDoNot => '주여, 쉽게 하시고 어렵게 하지 마소서';

  @override
  String get n => '북';

  @override
  String get nameOptional => '이름 (선택)';

  @override
  String get next => '다음';

  @override
  String get nextDhikr => '다음 디크르';

  @override
  String get nextPrayer => '다음 예배';

  @override
  String get night => '밤';

  @override
  String get nightEmeraldInterface => '밤의 에메랄드 화면';

  @override
  String get noBookmarksYet => '아직 북마크가 없습니다';

  @override
  String get noon => '정오';

  @override
  String get north => '북쪽';

  @override
  String get northeast => '북동쪽';

  @override
  String get northwest => '북서쪽';

  @override
  String get notificationsAlarm => '알림 및 알람';

  @override
  String get notificationsForPrayerTimes => '예배 시간 알림';

  @override
  String get oAllahSendBlessingsUponMuhammad => '알라여, 무함마드에게 축복을 내리소서';

  @override
  String get oEverLivingOSustainer => '영원히 살아 계신 분이여, 만물을 지탱하시는 분이여';

  @override
  String get openAutoStart => '자동 실행 열기';

  @override
  String get optimizeAdhanPerformance => '아잔 성능 최적화';

  @override
  String get ourLordGrantUsGoodInThisWorld => '주여, 현세에서 저희에게 선을 주소서';

  @override
  String get page => '페이지';

  @override
  String get pearl => '진주';

  @override
  String get personalizeYourAdhanNotifications => '아잔 알림을 맞춤 설정';

  @override
  String get praiseBeToAllahLordOfTheWorlds => '만유의 주 알라께 찬미를';

  @override
  String get prayerAlarms => '예배 알람';

  @override
  String get prayerSchedule => '예배 일정';

  @override
  String get prayerTimeNotifications => '예배 시간 알림';

  @override
  String get prayerTimesAreLoading => '예배 시간을 불러오는 중입니다';

  @override
  String get prayerTimesQiblaQuranReadingAndTasbihIn =>
      '예배 시간, 키블라, 꾸란 읽기, 타스비흐를 하나의 일상 동반자로.';

  @override
  String get prayerQuranQibla => '예배 • 꾸란 • 키블라';

  @override
  String get premiumThemes => '프리미엄 테마';

  @override
  String get preparingYourSpiritualJourney => '영적인 여정을 준비하는 중...';

  @override
  String get previousDhikr => '이전 디크르';

  @override
  String get privacyChoices => '개인정보 보호 선택';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get qibla => '끼블라';

  @override
  String get qiblaFinder => '키블라 찾기';

  @override
  String get qiblaMap => '키블라 지도';

  @override
  String get quran => '꾸란';

  @override
  String get quranPlayback => '꾸란 재생';

  @override
  String get quranPro => 'Quran Pro';

  @override
  String get quranPro2 => 'QURAN PRO';

  @override
  String get quranProBringsPrayerTimesQiblaQuranReading =>
      'Quran Pro는 예배 시간, 키블라, 꾸란 읽기, 타스비흐를 하나의 간단한 일상 동반자로 담았습니다.';

  @override
  String get quranProPreferences => 'Quran Pro 설정';

  @override
  String get quranProStoresOnboardingAndProgressPreferencesLocally =>
      'Quran Pro는 초기 설정과 진행 상황을 이 기기에 저장합니다. 안정성과 품질 개선을 위해 분석 데이터가 사용될 수 있습니다.';

  @override
  String get quranProStoresYourTasbihProgressLocallyOn =>
      'Quran Pro는 타스비흐 진행 상황을 이 기기에 저장합니다. 앱 안정성과 제품 품질 개선을 위해 분석 데이터가 사용될 수 있습니다.';

  @override
  String get quranRecitation => '꾸란 낭송';

  @override
  String get rabbanaAtinaFidDunyaHasanah => '랍바나 아티나 핏둔야 하사나';

  @override
  String get rabbiInniLimaAnzaltaIlayyaMinKhayrinFaqir =>
      '랍비 인니 리마 안잘타 일라이야 민 카이린 파키르';

  @override
  String get rabbiYassirWaLaTuassir => '랍비 야씨르 왈라 투앗시르';

  @override
  String get rabbiZidniIlma => '랍비 지드니 일마';

  @override
  String get rabbighfirWarhamWaAntaKhayrurRahimin => '랍비그피르 와르함 와 안타 카이룻 라히민';

  @override
  String get rabiAlAwwal => '라비 알아우왈';

  @override
  String get rabiAlThani => '라비 알사니';

  @override
  String get rateApp => '앱 평가하기';

  @override
  String get rateQuranPro => 'Quran Pro 평가하기';

  @override
  String get readListen => '읽기 & 듣기';

  @override
  String get readTheQuranWithBeautifulRecitations => '아름다운 낭송과 함께 꾸란을 읽어보세요.';

  @override
  String get recent => '최근';

  @override
  String get recommendedForXiaomiOppoVivoAndHuawei =>
      'Xiaomi, Oppo, Vivo, Huawei 사용자에게 권장';

  @override
  String get redCarnelian => '레드 카닐리언';

  @override
  String get remindMeAt => '알림 시간';

  @override
  String get removeAds => '광고 제거';

  @override
  String get requestingLocationPermission => '위치 권한 요청 중...';

  @override
  String get reset => '초기화';

  @override
  String get retry => '다시 시도';

  @override
  String get returnToCompass => '나침반으로 돌아가기';

  @override
  String get s => '남';

  @override
  String get save => '저장';

  @override
  String get saveGoal => '목표 저장';

  @override
  String get searchSurahNumberArabic => '수라, 번호, 아랍어 검색...';

  @override
  String get searchSurah => '수라 검색...';

  @override
  String get selectLanguage => '언어 선택';

  @override
  String get selectTheThemeYouLike => '원하는 테마를 선택하세요';

  @override
  String get selectYourBead => '구슬 선택';

  @override
  String get shop => '상점';

  @override
  String get shopCustomization => '상점 및 꾸미기';

  @override
  String get sound => '소리';

  @override
  String get south => '남쪽';

  @override
  String get southeast => '남동쪽';

  @override
  String get southwest => '남서쪽';

  @override
  String get specialOccasionsAndMore => '특별한 날 등';

  @override
  String get storeRatingWillBeConnectedWhenTheProduction =>
      '스토어 평가는 정식 출시 준비가 완료되면 연결됩니다.';

  @override
  String get subhanallahiWaBihamdihi => '수브하날라히 와 비함디히';

  @override
  String get subhanallahilAzim => '수브하날라힐 아짐';

  @override
  String get sunset => '일몰';

  @override
  String get supportQuranProOnTheStore => '스토어에서 Quran Pro 응원하기';

  @override
  String get surah => '수라';

  @override
  String get tasbih => '타스비흐';

  @override
  String get tasbihSettings => '타스비흐 설정';

  @override
  String get tellUsWhatToImprove => '개선할 점을 알려주세요';

  @override
  String get termsOfUse => '이용약관';

  @override
  String get thanksForUsingQuranProStoreRatingWill =>
      'Quran Pro를 이용해 주셔서 감사합니다. 스토어 평가는 정식 스토어 출시 준비가 완료되면 연결됩니다.';

  @override
  String get thereIsNoDeityExceptAllah => '알라 외에 신은 없습니다';

  @override
  String get thereIsNoPowerNorStrengthExceptThrough =>
      '알라를 통하지 않고는 어떤 힘도 능력도 없습니다';

  @override
  String get thisHelpsUsCustomizeRemindersAndTrackYour =>
      '알림을 맞춤 설정하고 진행 상황을 기록하는 데 도움이 됩니다.';

  @override
  String get tigerSEye => '타이거 아이';

  @override
  String get today => '오늘';

  @override
  String get total => '합계';

  @override
  String get totalHasanat => '총 하사나트';

  @override
  String get trackProgress => '진행 상황 기록';

  @override
  String get trackYourReadingAndAchievements => '읽기와 성취를 기록하세요.';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get undo => '실행 취소';

  @override
  String get unlockAllAppThemesAndCustomizations => '모든 앱 테마와 꾸미기 잠금 해제';

  @override
  String get usageGuidelines => '이용 안내';

  @override
  String get useQuranProRespectfullyForPersonalWorshipLearning =>
      'Quran Pro는 개인의 예배, 학습, 일상의 이슬람 실천을 위해 경건하게 이용해 주세요.';

  @override
  String get viewAll => '전체 보기';

  @override
  String get w => '서';

  @override
  String get welcome => '환영합니다';

  @override
  String get west => '서쪽';

  @override
  String get yaHayyuYaQayyum => '야 하이유 야 카이윰';

  @override
  String get youReAllSet => '모두 준비되었습니다!';

  @override
  String get yourProgress => '나의 진행 상황';

  @override
  String get continueLabel => '계속';

  @override
  String get amethyst => '자수정';

  @override
  String get indonesian => '인도네시아어';

  @override
  String get turkish => '튀르키예어';

  @override
  String get vietnamese => '베트남어';

  @override
  String get turquoise => '터키석';

  @override
  String get wood => '나무';

  @override
  String get left => '남음';

  @override
  String get stayInspiredOnYourHomeScreen => '홈 화면에서 영감을 얻으세요.';

  @override
  String get settings => '설정';

  @override
  String get rounds => '회차';

  @override
  String get prayerRemindersFullScreenAlarm => '예배 알림 및 전체 화면 알람';

  @override
  String get holyMessage => '오늘의 알림';

  @override
  String get holyMessageTeaserTitle => 'You received a sacred message today!';

  @override
  String get holyMessageTeaserSubtitle =>
      'Tap below to open today\'s secret message';

  @override
  String get holyMessageOpen => 'Open now';

  @override
  String get allSettingsInOnePlace => '모든 앱 설정을 한곳에서';

  @override
  String get aboutQuranProDescription =>
      '예배 시간, 키블라, Quran 읽기, tasbih를 하나로 담은 매일의 동반자.';

  @override
  String get feedbackDescription =>
      'support@quranpro.app으로 의견을 보내 주세요. 여러분의 제안이 예배, Quran, 키블라, tasbih 기능을 개선하는 데 도움이 됩니다.';

  @override
  String get stopAudio => '오디오 중지';

  @override
  String get previousAyah => '이전 아야';

  @override
  String get nextAyah => '다음 아야';

  @override
  String get reminderRing => '소리 켜짐';

  @override
  String get reminderVibrate => '진동만';

  @override
  String get reminderSilent => '꺼짐';

  @override
  String get darkMode => '다크 모드';

  @override
  String get unlimited => '무제한';

  @override
  String get skip => '건너뛰기';

  @override
  String get productUnavailableFriendly =>
      '지금은 이 항목을 사용할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get calibratingCompass => '보정 중… 휴대폰을 8자 모양으로 움직이세요';

  @override
  String get estimatedLocation => '추정 위치';

  @override
  String get exploreMore => '더 보기';

  @override
  String get dailyToolkit => '매일의 이슬람 도구';

  @override
  String get toolkitMore => '더보기';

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
  String get namesOfAllah => '알라의 99가지 이름';

  @override
  String get asmaUlHusna => 'Asma ul-Husna';

  @override
  String get searchNames => '이름 또는 의미 검색';

  @override
  String get noNamesFound => '이름을 찾을 수 없습니다';

  @override
  String get islamicCalendar => '이슬람 달력';

  @override
  String get hijriCalendarSubtitle => 'Hijri 날짜와 이슬람 행사';

  @override
  String get upcomingIslamicEvents => '다가오는 행사';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 후',
      one: '내일',
      zero: '오늘',
    );
    return '$_temp0';
  }

  @override
  String get eventIslamicNewYear => '이슬람 새해';

  @override
  String get eventAshura => '아슈라의 날';

  @override
  String get eventMawlid => '마울리드 안나비';

  @override
  String get eventIsraMiraj => '이스라와 미으라즈';

  @override
  String get eventMidShaban => '샤반 중순';

  @override
  String get eventRamadanStart => 'Ramadan 시작';

  @override
  String get eventLaylatAlQadr => '라일라툴 까드르';

  @override
  String get eventEidAlFitr => '이드 알피트르';

  @override
  String get eventArafah => '아라파의 날';

  @override
  String get eventEidAlAdha => '이드 알아드하';

  @override
  String get hijriDateNote =>
      'Hijri 날짜는 움 알쿠라 달력으로 계산되며, 현지의 달 관측과 하루 차이가 날 수 있습니다.';

  @override
  String get calendarHijri => '이슬람력';

  @override
  String get calendarGregorian => '양력';

  @override
  String get holyMessageText1 =>
      '너희 중 가장 훌륭한 사람은 가장 좋은 예절과 인격을 지닌 사람이다. (사히흐 부카리)';

  @override
  String get holyMessageText2 =>
      'Allah께서는 너희의 겉모습과 재산을 보지 않으시고, 너희의 마음과 행위를 보신다. (무슬림)';

  @override
  String get holyMessageText3 => 'Allah께서 가장 사랑하시는 행위는 작더라도 가장 꾸준한 것이다. (부카리)';

  @override
  String get holyMessageText4 => '친절은 믿음의 표시이며, 친절하지 않은 자는 믿음이 없다. (무슬림)';

  @override
  String get holyMessageText5 => '좋은 말을 하거나 침묵을 지켜라. (부카리)';

  @override
  String get aboutTagline => '예배, Quran, 그리고 Allah를 기억하는 매일의 동반자.';

  @override
  String get aboutFeaturesTitle => '주요 기능';

  @override
  String get aboutFeaturePrayerTitle => '예배 시간 및 Adhan';

  @override
  String get aboutFeaturePrayerBody => '현재 위치에 맞는 정확한 시간과 전체 화면 Adhan 알람.';

  @override
  String get aboutFeatureQiblaTitle => '키블라 방향';

  @override
  String get aboutFeatureQiblaBody => '어디에 있든 카으바를 가리키는 나침반.';

  @override
  String get aboutFeatureQuranTitle => 'Quran 읽기';

  @override
  String get aboutFeatureQuranBody => '114개 수라 전체와 읽던 곳에서 이어 읽는 북마크.';

  @override
  String get aboutFeatureTasbihTitle => '디지털 Tasbih';

  @override
  String get aboutFeatureTasbihBody => '한 번의 탭으로 dhikr를 세어 보세요.';

  @override
  String get aboutFeatureNamesTitle => '99가지 이름 및 이슬람 달력';

  @override
  String get aboutFeatureNamesBody => 'Asma ul-Husna, Hijri 날짜, 이슬람 명절.';

  @override
  String get aboutFeatureReminderTitle => '매일 알림과 연속 기록';

  @override
  String get aboutFeatureReminderBody => '매일 하디스 한 구절과 꾸준함을 돕는 연속 기록.';

  @override
  String get prayerTracker => '예배 기록';

  @override
  String get prayerTrackerSubtitle => '예배를 마치면 표시하세요';

  @override
  String prayedToday(int count) {
    return '오늘 $count/5 예배 완료';
  }

  @override
  String markAsPrayed(String prayer) {
    return '$prayer 예배 완료로 표시';
  }

  @override
  String prayerNotYetTime(String prayer) {
    return '$prayer 시간이 아직 시작되지 않았습니다';
  }

  @override
  String get tapTimelineToMark => '기도 시간을 눌러 표시하세요';

  @override
  String prayedHasanat(String prayer) {
    return '$prayer 예배 완료로 표시됨 (+10 hasanat)';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연속',
      one: '1일 연속',
      zero: '아직 연속 기록 없음',
    );
    return '$_temp0';
  }

  @override
  String get completionRate => '완료율';

  @override
  String get totalPrayersLogged => '기록된 예배';

  @override
  String get todayPrayers => '오늘';

  @override
  String get fullDayStreakHint => '다섯 번의 예배를 모두 표시한 날이 연속 기록에 포함됩니다.';

  @override
  String get paywallTitle => 'Quran Pro Premium';

  @override
  String get paywallSubtitle => '광고 없이 예배에 온전히 집중하세요.';

  @override
  String get paywallChoosePlan => '플랜 선택';

  @override
  String paywallContinue(String price) {
    return '계속 · $price';
  }

  @override
  String get paywallOneTimeNote => '1회 결제입니다. 구독이 아닙니다.';

  @override
  String get paywallBenefitNoAds => '모든 화면에서 광고 없음';

  @override
  String get paywallBenefitFocus => '방해 없이 Quran을 읽고 예배하세요';

  @override
  String get paywallBenefitLifetime => '한 번 결제로 평생 사용';

  @override
  String get paywallBenefitSupport => 'Quran Pro의 향후 업데이트 지원';

  @override
  String get paywallLifetime => '평생';

  @override
  String get periodModeTitle => '생리 기간 모드';

  @override
  String get periodModeOff => '예배하지 않는 날에는 기록을 일시 중지합니다. 연속 기록은 유지됩니다.';

  @override
  String periodModeOn(String date) {
    return '$date부터 켜짐. 이 기간은 연속 기록을 끊지 않습니다.';
  }

  @override
  String get periodExcusedDay => '면제';

  @override
  String get periodLongPressHint => '날짜를 길게 눌러 면제일로 표시하세요.';

  @override
  String get fridayReminderTitle => 'Jumu\'ah Mubarak';

  @override
  String get fridayReminderBody =>
      '금요일입니다. Jumu\'ah를 준비하고 Surah Al-Kahf를 읽으세요.';

  @override
  String get fridayReminderSetting => '금요일 알림';

  @override
  String get fridayReminderSettingSubtitle =>
      'Jumu\'ah 및 Surah Al-Kahf, 금요일 10:00';

  @override
  String get azkarMorning => '아침 Azkar';

  @override
  String get azkarEvening => '저녁 Azkar';

  @override
  String get azkarMorningReminderBody => '아침 기억(dhikr)으로 하루를 시작하세요.';

  @override
  String get azkarEveningReminderBody => '저녁 기억(dhikr)의 시간입니다.';

  @override
  String get azkarReminderSetting => 'Azkar 알림';

  @override
  String get azkarReminderSettingSubtitle => '아침 7:00, 저녁 17:00';

  @override
  String get islamicRemindersChannel => '이슬람 알림';

  @override
  String get addHomeWidget => '홈 화면에 위젯 추가';

  @override
  String get addHomeWidgetSubtitle => '다음 예배와 남은 시간을 한눈에';

  @override
  String get addHomeWidgetUnsupported =>
      '현재 런처에서는 앱에서 위젯을 추가할 수 없습니다. 홈 화면을 길게 눌러 위젯을 열고 Quran Pro를 선택하세요.';

  @override
  String get countdownNotification => '알림 카운트다운';

  @override
  String get countdownNotificationSubtitle => '다음 예배와 남은 시간을 알림 바에 표시합니다';

  @override
  String get azkarTitle => 'Dua 및 Azkar';

  @override
  String get azkarSubtitle => 'Hisn al-Muslim의 매일 기억';

  @override
  String azkarCount(int count) {
    return 'Azkar $count개';
  }

  @override
  String azkarRepeat(int count) {
    return '$count회 반복';
  }

  @override
  String get azkarTapToCount => '카드를 탭하여 세기';

  @override
  String get azkarDone => '완료';

  @override
  String get azkarAllDone => '모두 마쳤습니다. Allah께서 받아 주시기를 바랍니다.';

  @override
  String get azkarReset => '다시 시작';

  @override
  String azkarSource(String source) {
    return '출처: $source';
  }

  @override
  String get azkarCatMorning => '아침';

  @override
  String get azkarCatEvening => '저녁';

  @override
  String get azkarCatAfterPrayer => '예배 후';

  @override
  String get azkarCatSleep => '잠자기 전';

  @override
  String get azkarCatWaking => '기상 시';

  @override
  String get azkarCatAdhan => 'Adhan';

  @override
  String get azkarCatWudu => 'Wudu';

  @override
  String get azkarCatMosque => '모스크';

  @override
  String get azkarCatHome => '집을 나설 때와 들어올 때';

  @override
  String get azkarCatFood => '식사';

  @override
  String get azkarCatTravel => '여행';

  @override
  String get azkarCatDistress => '불안과 고통';

  @override
  String get azkarCatForgiveness => '용서를 구함';

  @override
  String get azkarCatPraise => 'Allah를 찬미함';

  @override
  String get widgetPromptTitle => '홈 화면에서 예배 시간 확인';

  @override
  String get widgetPromptBody => '앱을 열지 않고도 다음 예배와 실시간 카운트다운을 확인하세요.';

  @override
  String get widgetPromptAdd => '위젯 추가';

  @override
  String get widgetPromptLater => '나중에';

  @override
  String get khatmTitle => 'Khatm 플래너';

  @override
  String get khatmSubtitle => '일정에 맞춰 Quran 전체 완독';

  @override
  String get khatmChoosePlan => 'Quran 완독 기간';

  @override
  String khatmDays(int days) {
    return '$days일';
  }

  @override
  String get khatmStart => '플랜 시작';

  @override
  String get khatmToday => '오늘의 읽기';

  @override
  String khatmPages(int from, int to) {
    return '$from – $to쪽';
  }

  @override
  String get khatmMarkDone => '오늘 분량을 읽었습니다';

  @override
  String get khatmTodayDone => '오늘 분량 완료';

  @override
  String khatmProgress(int page) {
    return '$page / 604쪽';
  }

  @override
  String khatmDaysLeft(int days) {
    return '$days일 남음';
  }

  @override
  String get khatmCurrentPage => '읽은 쪽수';

  @override
  String get khatmFinished => 'Quran을 완독했습니다! Allah께서 받아 주시기를 바랍니다.';

  @override
  String get khatmStartAgain => '새 khatm 시작';

  @override
  String khatmCompleted(int count) {
    return '완료한 khatm: $count';
  }

  @override
  String get khatmChangePlan => '플랜 변경';

  @override
  String get qadaTitle => 'Qada 예배';

  @override
  String get qadaSubtitle => '보충할 놓친 예배를 기록하세요';

  @override
  String qadaOwedTotal(int count) {
    return '보충할 예배 $count회';
  }

  @override
  String qadaMadeUp(int count) {
    return '$count회 보충함';
  }

  @override
  String get qadaMakeUp => '하나 보충함';

  @override
  String get qadaEstimate => '놓친 날 추가';

  @override
  String get qadaEstimateHint => '하루에 각 예배를 하나씩 추가합니다';

  @override
  String get qadaDaysField => '일수';

  @override
  String get qadaAdd => '추가';

  @override
  String khatmPerDay(int pages) {
    return '하루 약 $pages쪽';
  }

  @override
  String get zakatTitle => 'Zakat 계산기';

  @override
  String get zakatSubtitle => 'nisab을 넘는 저축의 2.5%';

  @override
  String get zakatAssets => '보유 자산';

  @override
  String get zakatCash => '현금 및 은행 잔액';

  @override
  String get zakatGoldGrams => '금 (그램)';

  @override
  String get zakatSilverGrams => '은 (그램)';

  @override
  String get zakatInvestments => '투자 및 상품 재고';

  @override
  String get zakatReceivables => '받을 돈';

  @override
  String get zakatDebts => '당장 갚아야 할 빚';

  @override
  String get zakatPrices => '오늘의 시세 (그램당)';

  @override
  String get zakatGoldPrice => '금 시세';

  @override
  String get zakatSilverPrice => '은 시세';

  @override
  String get zakatNisabBasis => 'nisab 기준';

  @override
  String get zakatGoldNisab => '금 (85 g)';

  @override
  String get zakatSilverNisab => '은 (595 g)';

  @override
  String get zakatNetWealth => 'Zakat 대상 재산';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatDue => '납부할 Zakat';

  @override
  String get zakatBelowNisab => 'nisab 미만: Zakat 납부 의무가 없습니다.';

  @override
  String get zakatNeedPrice => 'nisab을 계산하려면 금 또는 은 시세를 입력하세요.';

  @override
  String get zakatDisclaimer =>
      'Zakat는 태음년 만 1년 동안 보유한 재산에 부과됩니다. 특별한 경우에는 학자에게 문의하세요.';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanSubtitle => 'Suhoor, Iftar 및 단식 기록';

  @override
  String ramadanDaysUntil(int days) {
    return 'Ramadan까지 $days일';
  }

  @override
  String ramadanDayOf(int day) {
    return 'Ramadan $day일째';
  }

  @override
  String get ramadanSuhoorEnds => 'Suhoor 종료';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilIftar => 'Iftar까지';

  @override
  String get ramadanUntilSuhoor => 'Suhoor 종료까지';

  @override
  String get ramadanFastLog => '나의 단식';

  @override
  String ramadanFastCount(int count, int total) {
    return '$total일 중 $count일 단식';
  }

  @override
  String get ramadanFastHint => '날짜를 탭하여 단식함으로 표시하세요.';

  @override
  String get ramadanSuhoorReminder => 'Suhoor 알림';

  @override
  String get ramadanSuhoorReminderSubtitle => 'Ramadan 기간 중 Fajr 45분 전';

  @override
  String get ramadanSuhoorNotificationTitle => 'Suhoor 시간입니다';

  @override
  String ramadanSuhoorNotificationBody(String time) {
    return 'Fajr는 $time입니다. 그 전에 먹고 마시세요.';
  }

  @override
  String get ramadanNeedLocation => 'Suhoor와 Iftar에는 예배 시간 정보가 필요합니다.';

  @override
  String get ramadanDuaIftar => 'Iftar Dua';

  @override
  String get azkarCatIftar => '단식 해제';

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
  String get verseOfTheDay => '오늘의 Ayah';

  @override
  String get shortcutsNow => '지금';

  @override
  String get shortcutKhatmToday => '오늘의 Quran 읽기';

  @override
  String get shortcutStartKhatm => 'Khatm 계획하기';

  @override
  String get hifzTitle => '암송';

  @override
  String get hifzSubtitle => '아야를 마음에 새겨질 때까지 반복하세요';

  @override
  String hifzRange(int from, int to) {
    return '아야 $from – $to';
  }

  @override
  String get hifzRepeatEach => '각 아야 반복';

  @override
  String get hifzRounds => '전체 범위 반복';

  @override
  String get hifzEndless => '멈출 때까지';

  @override
  String get hifzHideText => '아랍어 본문 숨기기';

  @override
  String get hifzHideTextHint => '아야를 탭하여 스스로 확인하세요';

  @override
  String get hifzStart => '암송 시작';

  @override
  String get hifzStop => '중지';

  @override
  String hifzStatus(int ayah, int rep, int reps, int round) {
    return '아야 $ayah · $rep/$reps · $round회차';
  }

  @override
  String hifzTimes(int count) {
    return '$count×';
  }

  @override
  String get guideTitle => 'Wudu 및 예배 가이드';

  @override
  String get guideSubtitle => '단계별 안내';

  @override
  String get guideWudu => 'Wudu';

  @override
  String get guideSalah => '예배';

  @override
  String get guideNote => '일반적인 수니파 관행을 따릅니다. 학파마다 세부 사항이 다를 수 있으니 배운 대로 따르세요.';

  @override
  String guideStep(int n) {
    return '$n단계';
  }

  @override
  String get wudu1T => '니야(의도)와 Bismillah';

  @override
  String get wudu1B => '마음속으로 wudu를 하겠다고 의도한 뒤 Bismillah를 말합니다.';

  @override
  String get wudu2T => '손 씻기';

  @override
  String get wudu2B => '양손을 손가락 사이까지 손목까지 세 번 씻습니다.';

  @override
  String get wudu3T => '입 헹구기';

  @override
  String get wudu3B => '입에 물을 머금고 굴린 뒤 뱉기를 세 번 합니다.';

  @override
  String get wudu4T => '코 헹구기';

  @override
  String get wudu4B => '오른손으로 물을 코로 들이마시고 왼손으로 풀어내기를 세 번 합니다.';

  @override
  String get wudu5T => '얼굴 씻기';

  @override
  String get wudu5B => '이마의 머리선부터 턱까지, 한쪽 귀에서 다른 쪽 귀까지 얼굴 전체를 세 번 씻습니다.';

  @override
  String get wudu6T => '팔 씻기';

  @override
  String get wudu6B => '오른팔을 손끝부터 팔꿈치까지 포함하여 세 번 씻고, 이어서 왼팔도 씻습니다.';

  @override
  String get wudu7T => '머리 닦기';

  @override
  String get wudu7B => '젖은 손으로 머리를 앞에서 뒤로, 다시 앞으로 한 번 쓸어 닦습니다.';

  @override
  String get wudu8T => '귀 닦기';

  @override
  String get wudu8B => '검지로 귀 안쪽을, 엄지로 귀 뒤쪽을 한 번 닦습니다.';

  @override
  String get wudu9T => '발 씻기';

  @override
  String get wudu9B => '오른발을 발가락 사이까지, 발목을 포함하여 세 번 씻고, 이어서 왼발도 씻습니다.';

  @override
  String get wudu10T => 'Wudu 후 Dua';

  @override
  String get wudu10B => '증언의 말을 하고 Allah께서 정화해 주시기를 간구합니다.';

  @override
  String get salah1T => '키블라를 향하기';

  @override
  String get salah1B => 'wudu를 한 상태로 키블라를 향해 서서 마음속으로 예배를 의도합니다.';

  @override
  String get salah2T => '시작 takbir';

  @override
  String get salah2B => '두 손을 들어 올리고 Allahu Akbar를 말하며 시작합니다.';

  @override
  String get salah3T => '서서 낭송하기';

  @override
  String get salah3B =>
      '오른손을 왼손 위에 놓습니다. Surah Al-Fatiha를 낭송한 뒤 다른 수라나 몇 개의 아야를 낭송합니다.';

  @override
  String get salah4T => '숙이기 (rukoo)';

  @override
  String get salah4B => 'Allahu Akbar를 말하고 등을 곧게 펴고 손을 무릎에 얹은 채 숙입니다.';

  @override
  String get salah5T => 'rukoo에서 일어나기';

  @override
  String get salah5B => '첫 번째 문구를 말하며 일어서고, 똑바로 서면 두 번째 문구를 말합니다.';

  @override
  String get salah6T => '엎드려 절하기 (sujood)';

  @override
  String get salah6B => 'Allahu Akbar를 말하고 이마와 코, 두 손바닥, 두 무릎, 발가락으로 엎드립니다.';

  @override
  String get salah7T => '두 번의 sujood 사이에 앉기';

  @override
  String get salah7B =>
      'Allahu Akbar를 말하고 잠시 앉은 뒤 같은 방식으로 두 번째 sujood를 합니다. 이로써 한 rak\'ah가 끝납니다.';

  @override
  String get salah8T => 'Tashahhud';

  @override
  String get salah8B => '매 두 번째 rak\'ah마다 앉아서 tashahhud를 낭송합니다.';

  @override
  String get salah9T => '예언자께 축복 기원';

  @override
  String get salah9B => '마지막 앉은 자세에서 tashahhud 후 예언자 ﷺ께 축복을 기원합니다.';

  @override
  String get salah10T => '마무리 salam';

  @override
  String get salah10B =>
      '얼굴을 오른쪽으로, 이어서 왼쪽으로 돌리며 매번 As-salamu alaykum wa rahmatullah를 말합니다.';

  @override
  String get salahRakahs =>
      '의무 rak\'ah: Fajr 2 · Dhuhr 4 · Asr 4 · Maghrib 3 · Isha 4';

  @override
  String prayerDoneTitle(String prayer) {
    return '$prayer 완료';
  }

  @override
  String get prayerDoneAccept => '알라께서 당신의 기도를 받아주시기를';

  @override
  String prayerDoneToday(int count) {
    return '오늘: $count/5 예배';
  }

  @override
  String get prayerDoneAllFive => '오늘의 다섯 번의 예배를 모두 마쳤습니다!';

  @override
  String prayerDoneHasanat(int count) {
    return '+$count 하사나트';
  }

  @override
  String get prayerDoneContinue => '계속';

  @override
  String get prayerDoneDouble => 'x2 · 광고 보기';

  @override
  String get prayerDoneDoubled => '2배 적용!';

  @override
  String get alarmStop => '중지';

  @override
  String get alarmSwipeHint => '위나 아래로 밀어서 중지';

  @override
  String get alarmOpenApp => '앱 열기';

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
  String get splashAdsNotice => '이 작업에는 광고가 포함될 수 있습니다';

  @override
  String azkarReminderAfterPrayers(String fajr, String asr) {
    return '$fajr 후와 $asr 후';
  }

  @override
  String get azkarDoneToday => '오늘 완료';

  @override
  String get skinsTitle => '스킨';

  @override
  String get skinsSettingsSubtitle => '앱 스킨과 타스비 구슬';

  @override
  String get skinsTabApp => '앱 스킨';

  @override
  String get skinsTabBeads => '타스비 구슬';

  @override
  String get skinEmerald => '에메랄드';

  @override
  String get skinEmeraldDesc => '깊은 에메랄드와 은은한 금빛';

  @override
  String get skinDesert => '사막의 황혼';

  @override
  String get skinDesertDesc => '따뜻한 모래, 호박빛, 사구';

  @override
  String get skinMedina => '메디나의 밤';

  @override
  String get skinMedinaDesc => '한밤의 남색, 초승달과 별';

  @override
  String get skinAndalus => '안달루스 루비';

  @override
  String get skinAndalusDesc => '말굽 아치 아래의 버건디와 로즈골드';

  @override
  String get skinIsfahan => '이스파한 타일';

  @override
  String get skinIsfahanDesc => '팔각 별이 있는 터키석빛 타일';

  @override
  String get skinAmethyst => '자수정';

  @override
  String get skinAmethystDesc => '맞물린 원이 있는 보랏빛 밤';

  @override
  String get skinOnyxGold => '오닉스와 골드';

  @override
  String get skinOnyxGoldDesc => '칠흑색, 순금 격자와 프레임';

  @override
  String get skinRamadan => '라마단의 밤';

  @override
  String get skinRamadanDesc => '로열 블루, 황금 등불, 돔과 초승달';

  @override
  String get beadWood => '침향목';

  @override
  String get beadJade => '녹색 옥';

  @override
  String get beadOnyx => '블랙 오닉스';

  @override
  String get beadLapis => '청금석';

  @override
  String get beadCarnelian => '붉은 홍옥수';

  @override
  String get beadPearl => '진주';

  @override
  String get beadAmethyst => '자수정';

  @override
  String get beadTurquoise => '터키석';

  @override
  String get beadTigersEye => '호안석';

  @override
  String get beadGolden => '황금 필리그리';

  @override
  String get skinInUse => '사용 중';

  @override
  String get skinApply => '적용';

  @override
  String get skinFree => '무료';

  @override
  String get skinLocked => '잠김';

  @override
  String skinUnlockHasanat(String count) {
    return '하사나트 $count 달성';
  }

  @override
  String beadUnlockDhikr(String count) {
    return '$count회 지크르 달성';
  }

  @override
  String get skinWatchAd => '광고 보기: 3일 체험';

  @override
  String get skinPremiumOnly => 'Premium 전용';

  @override
  String get skinGetPremium => 'Premium으로 영구 해제';

  @override
  String get skinAdNotReady => '광고가 아직 준비되지 않았습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String skinUnlockedToast(String name) {
    return '$name 해제됨!';
  }

  @override
  String skinYourHasanat(String count) {
    return '내 하사나트: $count';
  }

  @override
  String beadYourDhikr(String count) {
    return '내 지크르: $count';
  }

  @override
  String get skinChooseBeads => '구슬 선택';

  @override
  String skinTrialLeft(String time) {
    return '체험 · $time 남음';
  }

  @override
  String skinTrialToast(String name) {
    return '$name 3일 동안 해제됨';
  }

  @override
  String get skinRamadanFreeHint => '매년 라마단에 무료';

  @override
  String get skinsTabFrames => '프레임';

  @override
  String get frameHint => '수라 제목을 둘러싸는 프레임. 모두 무료입니다.';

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
  String get frameNone => '프레임 없음';

  @override
  String get frameCartouche => '카르투슈';

  @override
  String get frameClassic => '클래식 골드';

  @override
  String get frameMihrab => '미흐랍 아치';

  @override
  String get frameOttoman => '오스만';

  @override
  String get frameStar => '별 장식 끝';

  @override
  String get frameVine => '덩굴 문양';

  @override
  String get frameBeads => '진주 테두리';

  @override
  String get frameRoyal => '로열 크라운';

  @override
  String get notificationPermissionNeeded => '이 알림을 받으려면 설정에서 알림을 허용하세요.';

  @override
  String skinLaunchTrialBanner(String time) {
    return '새 테마와 염주알: 7일 동안 모두 무료로 체험하세요. $time 남음';
  }

  @override
  String get newBadge => 'NEW';

  @override
  String get iapSuccessTitle => '구매 완료';

  @override
  String iapSuccessBody(String product) {
    return '$product을(를) 이제 사용하실 수 있습니다. 앱을 응원해 주셔서 감사합니다!';
  }

  @override
  String get iapRestoredTitle => '구매 복원됨';

  @override
  String iapRestoredBody(String product) {
    return '$product이(가) 이 기기에서 다시 활성화되었습니다.';
  }

  @override
  String get iapFailedTitle => '구매하지 못했습니다';

  @override
  String get iapFailedBody => '결제되지 않았습니다. 연결 상태와 결제 수단을 확인한 후 다시 시도해 주세요.';

  @override
  String get iapUnlockSkins => '모든 테마와 묵주 구슬 잠금 해제';

  @override
  String get iapChooseTheme => '테마 선택';

  @override
  String get hifzGuide => '여기를 눌러 암기하세요: 아야를 반복하고 글자를 숨겨 스스로 확인해 보세요';

  @override
  String get gotIt => '알겠어요';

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
  String get alarmVibrateOnly => '이 기도는 진동만';

  @override
  String get prayerAlertQuestion => '기도 시간을 어떻게 알려 드릴까요?';

  @override
  String get prayerAlertAdhan => '아잔';

  @override
  String get prayerAlertChangeLater => '홈에서 기도별로 변경할 수 있어요.';

  @override
  String get inviteFriends => '친구 초대';

  @override
  String inviteFriendsSubtitle(int points) {
    return '초대하는 날마다 $points포인트 받기';
  }

  @override
  String get inviteSheetTitle => '친구를 초대하고 포인트 받기';

  @override
  String get inviteRewardYou => '나: 하루 한 번';

  @override
  String get inviteRewardFriend => '친구: 설치 시';

  @override
  String get inviteDoneToday => '오늘 받았어요. 내일 다시 오세요';

  @override
  String get inviteSheetBody =>
      '친구가 예배를 놓치지 않도록 Quran Pro를 공유하세요. 포인트로 테마와 타스비흐 구슬을 열 수 있어요.';

  @override
  String get inviteShareButton => '초대 링크 공유';

  @override
  String inviteShareMessage(int points, String link) {
    return '앗살라무 알라이쿰! 저는 아잔, 키블라, 꾸란과 함께 예배 시간을 확인하려고 Quran Pro를 써요. 제 링크로 설치하면 $points포인트를 무료로 받아요: $link';
  }

  @override
  String get inviteWelcomeTitle => '친구가 보낸 환영 선물';

  @override
  String get pointsTaskInvite => '친구 초대하기';

  @override
  String get appNewsSetting => '앱 소식';

  @override
  String get appNewsSettingSubtitle => '앱 업데이트 및 가끔 보내는 알림';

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
