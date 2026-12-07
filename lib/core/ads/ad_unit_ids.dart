import 'dart:io';

import 'ads_service.dart';

/// Identifies which registered platform native-ad template to render.
/// The [id] values must match the factory ids registered natively in
/// `MainActivity.configureFlutterEngine`.
enum NativeAdFactoryId {
  high('native_temple_high'),
  small('native_temple_small'),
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

  /// Onboarding: under the features list (step 2).
  onboardingFeatures,

  /// Onboarding: under the personal setup form (step 4).
  onboardingSetup,

  /// Qada (missed prayers) page, Home ad layout (PrayerScreenAds).
  qada,

  /// Wudu and salah guide, Home ad layout (PrayerScreenAds).
  prayerGuide,

  /// Bottom banner of the Qibla / Quran / Tasbih tool pages.
  tool,

  /// Bottom banner of the occasional features (Azkar, Ramadan, Khatm,
  /// Zakat, Guide, Qada).
  feature,
}

/// Where a rewarded ad is offered; each has its own AdMob unit.
enum RewardedPlacement {
  /// x2 hasanat after marking a prayer (`rewarded_prayer_x2`).
  prayerX2,

  /// 24 h skin / bead trial (`rewarded_skin`).
  skin,
}

/// Production units (AdMob app "Quran Pro: Al Quran Majeed", publisher
/// pub-7446948853711764). A screen with no unit of its own returns '' and
/// shows no ad of that kind. Debug builds use Google's test units instead
/// (see AdsService.testMode).
class AdUnitIds {
  static String get nativeFullscreen {
    return _native(
      release: 'ca-app-pub-7446948853711764/9729344762',
    ); // native_fullscreen_splash (7402389312 was made as a banner by mistake)
  }

  static String get interstitialNormal => _interstitial(
    release: 'ca-app-pub-7446948853711764/6927902120',
  ); // inter_inapp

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
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingSetup:
      case ScreenAds.qada:
      case ScreenAds.prayerGuide:
      case ScreenAds.tool:
      case ScreenAds.feature:
        return '';
    }
  }

  String get nativeConfigKey {
    switch (this) {
      case ScreenAds.home:
        return 'native_home_on_off';
      case ScreenAds.pray:
        return 'native_pray_on_off';
      case ScreenAds.language1:
        return 'native_language_1_on_off';
      case ScreenAds.language2:
        return 'native_language_2_on_off';
      case ScreenAds.namesAllah:
        return 'native_99_names_on_off';
      case ScreenAds.quranDetailList:
        return 'native_quran_detail_list_on_off';
      case ScreenAds.tasbihCollap:
        return 'native_tasbih_on_off';
      case ScreenAds.qiblaCollap:
        return 'native_qibla_on_off';
      case ScreenAds.quranList:
        return 'native_quran_list_on_off';
      case ScreenAds.nativeFullscreen:
        return 'native_fullscreen_on_off';
      case ScreenAds.onboardingFeatures:
        return 'native_onboarding_features_on_off';
      case ScreenAds.onboardingSetup:
        return 'native_onboarding_setup_on_off';
      case ScreenAds.qada:
        return 'native_qada_on_off';
      case ScreenAds.prayerGuide:
        return 'native_prayer_guide_on_off';
      case ScreenAds.splash:
      case ScreenAds.calendar:
      case ScreenAds.tool:
      case ScreenAds.feature:
        return '';
    }
  }

  String get bannerConfigKey {
    switch (this) {
      case ScreenAds.home:
        return 'banner_home_on_off';
      case ScreenAds.pray:
        return 'banner_pray_on_off';
      case ScreenAds.tasbihCollap:
        return 'banner_tasbih_on_off';
      case ScreenAds.calendar:
        return 'banner_calendar_on_off';
      case ScreenAds.qiblaCollap:
        return 'banner_qibla_on_off';
      case ScreenAds.splash:
        return 'banner_splash_on_off';
      case ScreenAds.tool:
        return 'banner_tool_on_off';
      case ScreenAds.feature:
        return 'banner_feature_on_off';
      case ScreenAds.qada:
        return 'banner_qada_on_off';
      case ScreenAds.prayerGuide:
        return 'banner_prayer_guide_on_off';
      case ScreenAds.language1:
      case ScreenAds.language2:
      case ScreenAds.namesAllah:
      case ScreenAds.quranDetailList:
      case ScreenAds.quranList:
      case ScreenAds.nativeFullscreen:
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingSetup:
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
      case ScreenAds.tool:
        return AdUnitIds._banner(
          release: 'ca-app-pub-7446948853711764/4602187345',
        ); // banner_tool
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
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingSetup:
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
      // TODO(admob): own units (native_onboarding_features / _setup) once
      // they exist; until then they share the language units, each with
      // its own on/off key.
      case ScreenAds.onboardingFeatures:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/8349860666',
        ); // native_language_1
      case ScreenAds.onboardingSetup:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/6089307644',
        ); // native_language_2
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
      case ScreenAds.nativeFullscreen:
        return AdUnitIds.nativeFullscreen;
      case ScreenAds.home:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/2358780342',
        ); // native_home
      // Prayer screens (PrayerScreenAds): no units of their own yet, so
      // they share the Home native; each keeps its own on/off key.
      case ScreenAds.pray:
      case ScreenAds.tasbihCollap:
      case ScreenAds.qiblaCollap:
      case ScreenAds.qada:
      case ScreenAds.prayerGuide:
        return AdUnitIds._native(
          release: 'ca-app-pub-7446948853711764/2358780342',
        ); // native_home
      // No unit of their own in this AdMob app yet: no ad.
      case ScreenAds.splash:
      case ScreenAds.calendar:
      case ScreenAds.tool:
      case ScreenAds.feature:
        return '';
    }
  }

  /// Large anchored adaptive banners are much taller (123dp on a Pixel 4a)
  /// and leave a tall white strip under the nav bar, so every banner slot
  /// uses the standard 320x50 size.
  bool get usesLargeBanner => false;

  /// Shown as the Home-style overlay (Home, PrayerScreenAds) with the
  /// collapse button in its header row (see HomeNativeOverlayLayout).
  bool get hasCollapseButton => switch (this) {
    ScreenAds.home ||
    ScreenAds.pray ||
    ScreenAds.tasbihCollap ||
    ScreenAds.qiblaCollap ||
    ScreenAds.qada ||
    ScreenAds.prayerGuide => true,
    _ => false,
  };

  NativeAdFactoryId get nativeFactory {
    switch (this) {
      case ScreenAds.nativeFullscreen:
        return NativeAdFactoryId.fullscreen;
      case ScreenAds.quranDetailList:
      case ScreenAds.quranList:
        return NativeAdFactoryId.small;
      case ScreenAds.language1:
      case ScreenAds.language2:
      case ScreenAds.onboardingFeatures:
      case ScreenAds.onboardingSetup:
        return NativeAdFactoryId.language;
      default:
        return NativeAdFactoryId.high;
    }
  }
}
