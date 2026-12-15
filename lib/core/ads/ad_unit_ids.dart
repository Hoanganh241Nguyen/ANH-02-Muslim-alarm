import 'dart:io';

import 'ads_service.dart';

/// Identifies which registered platform native-ad template to render.
/// The [id] values must match the factory ids registered natively in
/// `MainActivity.configureFlutterEngine`.
enum NativeAdFactoryId {
  high('native_temple_high'),
  small('native_temple_small'),
  // One row, about 76dp: inline among compact cards (prayer tracker).
  row('native_row'),
  // Dark, transparent variant for the onboarding language screen.
  language('native_language'),
  fullscreen('native_fullscreen');

  const NativeAdFactoryId(this.id);

  final String id;
}

enum ScreenAds {
  home,
  pray,
  language1,
  language2,
  namesAllah,
  quranDetailList,
  tasbihCollap,
  qiblaCollap,
  splash,
  quranList,
  calendar,
  nativeFullscreen,

  /// Full screen native after the splash of the very first launch, in place
  /// of the interstitial the later launches get.
  firstOpen,

  /// Prayer tracker: inline under the period mode card (native_follow).
  follow,

  /// Onboarding: under the features list (step 2).
  onboardingFeatures,

  /// Onboarding: under the notification permission step (step 3).
  onboardingPermission,

  /// Onboarding: under the personal setup form (step 4).
  onboardingSetup,

  /// Onboarding step 4 again, reloaded after the 1st / 2nd / 3rd field the
  /// user fills in (native_onboarding_3_click_1..3).
  onboardingSetupClick1,
  onboardingSetupClick2,
  onboardingSetupClick3,

  /// Qada (missed prayers) page, Home ad layout (PrayerScreenAds).
  qada,

  /// Wudu and salah guide, Home ad layout (PrayerScreenAds).
  prayerGuide,

  /// One prayer's alert settings (Home's bells), Home ad layout.
  prayerAlert,

  /// The gift wheel, Home ad layout.
  giftWheel,

  /// Bottom banner of the Qibla / Quran / Tasbih tool pages.
  tool,

  /// Bottom banner of the occasional features (Azkar, Ramadan, Khatm,
  /// Zakat, Guide, Qada).
  feature,

  /// Inline among the Duas & Azkar categories.
  azkarList,

  /// Inline among the duas of a long category (Morning, Evening...).
  azkarReader,

  /// Offline downloads page: natives among the surahs, banner at the bottom.
  offlineDownloads,

  /// "More" tools page opened from the Home toolkit: natives among the
  /// tools, banner at the bottom.
  moreTools,

  /// Inline among the steps of the Wudu and Salah guide.
  prayerGuideList,

  /// Banner at the bottom of the athan (prayer alarm) screen.
  prayerAlarm,

  /// Banner at the bottom of the daily Islamic message screen.
  holyMessage,

  /// Banner at the bottom of the surah reading page (the screen users stay
  /// on longest after Home).
  surahDetail,

  /// The list screens' Home-style native with the collapse button
  /// (PrayerScreenAds), on top of the natives among their items.
  quranListCollap,
  surahDetailCollap,
  namesAllahCollap,
  azkarListCollap,
  azkarReaderCollap,
  offlineDownloadsCollap,
  moreToolsCollap,
}

/// Where a rewarded ad is offered; each has its own AdMob unit.
enum RewardedPlacement {
  /// x2 hasanat after marking a prayer (`rewarded_prayer_x2`).
  prayerX2,

  /// 24 h skin / bead trial (`rewarded_skin`).
  skin,

  /// 24 h use of a locked reciter (`rewarded_reciter`).
  reciter,

  /// Saving the whole app-language translation for offline reading.
  translation,

  /// Downloading or sharing a premium (diamond) gallery card.
  gallery,

  /// A spin of the gift wheel (`rewarded_wheel`).
  wheel,
}

/// Production units (AdMob app "Quran Pro: Al Quran Majeed", publisher
/// pub-7446948853711764). A screen with no unit of its own returns '' and
/// shows no ad of that kind. Debug builds use Google's test units instead
/// (see AdsService.testMode).
class AdUnitIds {
  static String get nativeFullscreen {
    return _native(
      release: 'ca-app-pub-7446948853711764/9729344762',
    ); // native_fullscreen_splash
  }

  static String get interstitialNormal => _interstitial(
    release: 'ca-app-pub-7446948853711764/6927902120',
  ); // inter_inapp

  /// After the splash, from the 2nd app open on (the owner's id, 2026-12-14).
  static String get interstitialSplash => _interstitial(
    release: 'ca-app-pub-7446948853711764/6251246714',
  ); // inter_splash

  static String get interstitialHigh => _interstitial(
    release: 'ca-app-pub-7446948853711764/6625715453',
  ); // inter_inapp_high

  /// After a prayer is marked as prayed (see AdPolicy, interPrayerDone).
  static String get interstitialPrayerDone => _interstitial(
    release: 'ca-app-pub-7446948853711764/4190077621',
  ); // inter_prayer_done

  static String rewarded(RewardedPlacement placement) {
    if (AdsService.instance.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/5224354917'
          : 'ca-app-pub-3940256099942544/1712485313';
    }
    return switch (placement) {
      RewardedPlacement.prayerX2 => 'ca-app-pub-7446948853711764/1958490940',
      RewardedPlacement.skin =>
        'ca-app-pub-7446948853711764/5312633787', // rewarded_skin
      // TODO(admob): own unit (rewarded_reciter); shares rewarded_skin.
      RewardedPlacement.reciter =>
        'ca-app-pub-7446948853711764/5312633787', // rewarded_skin
      // No unit of its own: shares rewarded_skin, with its own on/off key.
      RewardedPlacement.translation =>
        'ca-app-pub-7446948853711764/5312633787', // rewarded_skin
      // TODO(admob): own unit (rewarded_gallery); shares rewarded_skin.
      RewardedPlacement.gallery =>
        'ca-app-pub-7446948853711764/5312633787', // rewarded_skin
      // TODO(admob): own unit (rewarded_wheel); shares rewarded_skin.
      RewardedPlacement.wheel =>
        'ca-app-pub-7446948853711764/5312633787', // rewarded_skin
    };
  }

  static String _banner({required String release}) {
    if (AdsService.instance.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/6300978111'
          : 'ca-app-pub-3940256099942544/2934735716';
    }
    return release;
  }

  static String _native({required String release}) {
    if (AdsService.instance.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/2247696110'
          : 'ca-app-pub-3940256099942544/3986624511';
    }
    return release;
  }

  static String _interstitial({required String release}) {
    if (AdsService.instance.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/1033173712'
          : 'ca-app-pub-3940256099942544/4411468910';
    }
    return release;
  }

  static String get appOpen {
    if (AdsService.instance.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/9257395921'
          : 'ca-app-pub-3940256099942544/5575463023';
    }
    return 'ca-app-pub-7446948853711764/8541432354'; // app_open_resume
  }
}

extension ScreenAdsExtension on ScreenAds {
  String get interAdUnitId {
    switch (this) {
      case ScreenAds.home:
      case ScreenAds.pray:
      case ScreenAds.language1:
      case ScreenAds.language2:
      case ScreenAds.namesAllah:
      case ScreenAds.quranDetailList:
      case ScreenAds.tasbihCollap:
      case ScreenAds.qiblaCollap:
      case ScreenAds.splash:
      case ScreenAds.quranList:
      case ScreenAds.calendar:
      case ScreenAds.nativeFullscreen:
      case ScreenAds.firstOpen:
      case ScreenAds.follow:
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingPermission:
      case ScreenAds.onboardingSetup:
      case ScreenAds.onboardingSetupClick1:
      case ScreenAds.onboardingSetupClick2:
      case ScreenAds.onboardingSetupClick3:
      case ScreenAds.qada:
      case ScreenAds.prayerGuide:
      case ScreenAds.prayerAlert:
      case ScreenAds.giftWheel:
      case ScreenAds.tool:
      case ScreenAds.feature:
      case ScreenAds.azkarList:
      case ScreenAds.azkarReader:
      case ScreenAds.offlineDownloads:
      case ScreenAds.moreTools:
      case ScreenAds.prayerGuideList:
      case ScreenAds.prayerAlarm:
      case ScreenAds.holyMessage:
      case ScreenAds.surahDetail:
      case ScreenAds.quranListCollap:
      case ScreenAds.surahDetailCollap:
      case ScreenAds.namesAllahCollap:
      case ScreenAds.azkarListCollap:
      case ScreenAds.azkarReaderCollap:
      case ScreenAds.offlineDownloadsCollap:
      case ScreenAds.moreToolsCollap:
        return '';
    }
  }

  String get bannerAdUnitId {
    switch (this) {
      case ScreenAds.splash:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/7038768099',
        ); // banner_splash
      case ScreenAds.calendar:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/8381650250',
        ); // banner_calendar
      // The offline downloads page is a Quran tool: it shares the tool
      // banner, with its own on/off key.
      case ScreenAds.tool:
      case ScreenAds.offlineDownloads:
      case ScreenAds.moreTools:
      case ScreenAds.holyMessage:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/4602187345',
        ); // banner_tool
      case ScreenAds.surahDetail:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/3625083377',
        ); // banner_surah
      // Its own, so it can be turned off in AdMob alone: the athan screen
      // also shows over the lock screen.
      case ScreenAds.prayerAlarm:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/8211049856',
        ); // banner_alarm
      case ScreenAds.feature:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/3291094776',
        ); // banner_feature
      case ScreenAds.home:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/5305729071',
        ); // banner_home
      // Prayer screens (PrayerScreenAds): no units of their own yet, so
      // they share the tool banner; each keeps its own on/off key.
      case ScreenAds.pray:
      case ScreenAds.tasbihCollap:
      case ScreenAds.qiblaCollap:
      case ScreenAds.qada:
      case ScreenAds.prayerGuide:
      case ScreenAds.prayerAlert:
      case ScreenAds.giftWheel:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/4602187345',
        ); // banner_tool
      // No unit of their own in this AdMob app yet: no ad.
      case ScreenAds.language1:
      case ScreenAds.language2:
      case ScreenAds.namesAllah:
      case ScreenAds.quranDetailList:
      case ScreenAds.quranList:
      case ScreenAds.nativeFullscreen:
      case ScreenAds.firstOpen:
      case ScreenAds.follow:
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingPermission:
      case ScreenAds.onboardingSetup:
      case ScreenAds.onboardingSetupClick1:
      case ScreenAds.onboardingSetupClick2:
      case ScreenAds.onboardingSetupClick3:
      case ScreenAds.azkarList:
      case ScreenAds.azkarReader:
      case ScreenAds.prayerGuideList:
      case ScreenAds.quranListCollap:
      case ScreenAds.surahDetailCollap:
      case ScreenAds.namesAllahCollap:
      case ScreenAds.azkarListCollap:
      case ScreenAds.azkarReaderCollap:
      case ScreenAds.offlineDownloadsCollap:
      case ScreenAds.moreToolsCollap:
        return '';
    }
  }

  String get nativeAdUnitId {
    switch (this) {
      case ScreenAds.language1:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/8349860666',
        ); // native_language_1
      case ScreenAds.language2:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/6089307644',
        ); // native_language_2
      case ScreenAds.follow:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/7765491015',
        ); // native_follow
      case ScreenAds.onboardingFeatures:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/4237309545',
        ); // native_onboarding_1
      case ScreenAds.onboardingPermission:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/8559697938',
        ); // native_onboarding_2
      case ScreenAds.onboardingSetup:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/1994289585',
        ); // native_onboarding_3
      case ScreenAds.onboardingSetupClick1:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/5607065687',
        ); // native_onboarding_3_click_1
      case ScreenAds.onboardingSetupClick2:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/7606930106',
        ); // native_onboarding_3_click_2
      case ScreenAds.onboardingSetupClick3:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/9016535490',
        ); // native_onboarding_3_click_3
      case ScreenAds.namesAllah:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/5723697320',
        ); // native_99_names
      case ScreenAds.quranDetailList:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/1846810300',
        ); // native_quran_detail
      case ScreenAds.quranList:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/3463144308',
        ); // native_quran_list
      // Azkar shares the Quran list / detail units on purpose (no units of
      // its own); each keeps its own on/off key.
      case ScreenAds.azkarList:
      case ScreenAds.offlineDownloads:
      case ScreenAds.moreTools:
      case ScreenAds.prayerGuideList:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/3463144308',
        ); // native_quran_list
      case ScreenAds.azkarReader:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/1846810300',
        ); // native_quran_detail
      case ScreenAds.nativeFullscreen:
        return AdUnitIds.nativeFullscreen;
      case ScreenAds.firstOpen:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/7402389312',
        ); // full screen native, first launch (the owner's id, 2026-12-13)
      case ScreenAds.home:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/2358780342',
        ); // native_home
      // Prayer and list screens (PrayerScreenAds): no units of their own
      // yet, so they share the Home native.
      case ScreenAds.pray:
      case ScreenAds.tasbihCollap:
      case ScreenAds.qiblaCollap:
      case ScreenAds.qada:
      case ScreenAds.prayerGuide:
      case ScreenAds.prayerAlert:
      case ScreenAds.giftWheel:
      case ScreenAds.quranListCollap:
      case ScreenAds.surahDetailCollap:
      case ScreenAds.namesAllahCollap:
      case ScreenAds.azkarListCollap:
      case ScreenAds.azkarReaderCollap:
      case ScreenAds.offlineDownloadsCollap:
      case ScreenAds.moreToolsCollap:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/2358780342',
        ); // native_home
      // No unit of their own in this AdMob app yet: no ad.
      case ScreenAds.splash:
      case ScreenAds.calendar:
      case ScreenAds.tool:
      case ScreenAds.feature:
      case ScreenAds.prayerAlarm:
      case ScreenAds.holyMessage:
      case ScreenAds.surahDetail:
        return '';
    }
  }

  /// Large anchored adaptive banners are much taller (123dp on a Pixel 4a)
  /// and leave a tall white strip under the nav bar, so every banner slot
  /// uses the plain anchored adaptive size (see adaptiveBannerSize).
  bool get usesLargeBanner => false;

  /// Shown as the Home-style overlay (Home, PrayerScreenAds) with the
  /// collapse button in its header row (see HomeNativeOverlayLayout).
  /// Placements whose natives look the same (factory, options) and so can
  /// show one another's preloaded ad: a spare loaded for one is never
  /// wasted when the user opens another, and the screen opened shows an ad
  /// at once. Null: the placement only takes its own (onboarding, language,
  /// full screen, follow...). The ad keeps the unit it was requested with;
  /// Firebase `ad_revenue` still names the placement it showed in.
  String? get nativePool => switch (this) {
    // Home layout with the collapse button (Home, prayer screens).
    ScreenAds.home ||
    ScreenAds.pray ||
    ScreenAds.tasbihCollap ||
    ScreenAds.qiblaCollap ||
    ScreenAds.qada => 'collapse',
    _ when nativeInsetsPage => 'collapse',
    // Small inline template in lists.
    ScreenAds.quranList ||
    ScreenAds.quranDetailList ||
    ScreenAds.azkarList ||
    ScreenAds.azkarReader ||
    ScreenAds.offlineDownloads ||
    ScreenAds.moreTools ||
    ScreenAds.prayerGuideList => 'small_list',
    _ => null,
  };

  bool get hasCollapseButton => switch (this) {
    ScreenAds.home ||
    ScreenAds.pray ||
    ScreenAds.tasbihCollap ||
    ScreenAds.qiblaCollap ||
    ScreenAds.qada => true,
    _ => nativeInsetsPage,
  };

  /// PrayerScreenAds on a list screen that also has natives among its items:
  /// the page ends above the pinned native, so none scrolls under it.
  bool get nativeInsetsPage => switch (this) {
    ScreenAds.prayerGuide ||
    ScreenAds.prayerAlert ||
    ScreenAds.giftWheel ||
    ScreenAds.quranListCollap ||
    ScreenAds.surahDetailCollap ||
    ScreenAds.namesAllahCollap ||
    ScreenAds.azkarListCollap ||
    ScreenAds.azkarReaderCollap ||
    ScreenAds.offlineDownloadsCollap ||
    ScreenAds.moreToolsCollap => true,
    _ => false,
  };

  /// PrayerScreenAds: the native loads once per visit (on opening the
  /// screen) and is never reloaded there; only the banner reloads on
  /// returning to the screen.
  bool get nativeOncePerVisit => this == ScreenAds.qiblaCollap;

  NativeAdFactoryId get nativeFactory {
    switch (this) {
      case ScreenAds.nativeFullscreen:
      case ScreenAds.firstOpen:
        return NativeAdFactoryId.fullscreen;
      case ScreenAds.quranDetailList:
      case ScreenAds.quranList:
      case ScreenAds.azkarList:
      case ScreenAds.azkarReader:
      case ScreenAds.offlineDownloads:
      case ScreenAds.moreTools:
      case ScreenAds.prayerGuideList:
        return NativeAdFactoryId.small;
      case ScreenAds.follow:
        return NativeAdFactoryId.row;
      case ScreenAds.language1:
      case ScreenAds.language2:
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingPermission:
      case ScreenAds.onboardingSetup:
      case ScreenAds.onboardingSetupClick1:
      case ScreenAds.onboardingSetupClick2:
      case ScreenAds.onboardingSetupClick3:
        return NativeAdFactoryId.language;
      default:
        return NativeAdFactoryId.high;
    }
  }
}
