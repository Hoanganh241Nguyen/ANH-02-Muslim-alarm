import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import '../ads/ad_unit_ids.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig _remoteConfig;

  RemoteConfigService(this._remoteConfig);

  static Future<RemoteConfigService> getInstance() async {
    final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
    return RemoteConfigService(remoteConfig);
  }

  Future<void> initialize() async {
    try {
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          // Was 12 h: a release build kept the switches it fetched first
          // (often all off) for half a day after they were turned on.
          minimumFetchInterval: kDebugMode
              ? Duration.zero
              : const Duration(hours: 1),
        ),
      );

      await _remoteConfig.setDefaults(defaults);

      // Start from the values fetched last time: the app, and its first ad
      // requests, do not wait for the network. Fresh values activate when
      // they land, normally while the splash is still up.
      await _remoteConfig.activate();
      if (_hasSavedValues) {
        unawaited(
          fetchAndActivate().catchError(
            (Object e) => debugPrint('Remote Config fetch failed: $e'),
          ),
        );
      } else {
        // First launch: nothing saved, and the defaults must not stand in
        // for switches the console turned off. Wait, but only briefly, so a
        // slow network cannot hold the app on a blank screen (fetchTimeout
        // is a minute). A late fetch still activates on its own.
        await fetchAndActivate().timeout(
          const Duration(seconds: 3),
          onTimeout: () => debugPrint('Remote Config fetch still running'),
        );
      }
      _listenForUpdates();
    } catch (e) {
      debugPrint('RemoteConfig initialization failed: $e');
    }
  }

  /// Whether values from an earlier fetch are active.
  bool get _hasSavedValues => _remoteConfig.getAll().values.any(
    (v) => v.source == ValueSource.valueRemote,
  );

  StreamSubscription<RemoteConfigUpdate>? _updates;

  /// Real-time updates: a change published in the console reaches running
  /// apps within seconds, without waiting for the fetch interval.
  void _listenForUpdates() {
    _updates ??= _remoteConfig.onConfigUpdated.listen((update) async {
      await _remoteConfig.activate();
      debugPrint('[RC] realtime update: ${update.updatedKeys.join(',')}');
      _logRewardedFlags();
    }, onError: (Object e) => debugPrint('[RC] realtime error: $e'));
  }

  Future<void> fetchAndActivate() async {
    bool activated = await _remoteConfig.fetchAndActivate();
    debugPrint('Remote Config activated: $activated');
    _logRewardedFlags();
  }

  /// Logs where the rewarded switches come from (remote/default/static) and
  /// when the last fetch happened, to explain a missing "watch an ad".
  void _logRewardedFlags() {
    String v(String key) {
      final value = _remoteConfig.getValue(key);
      return '$key=${value.asString()}(${value.source.name})';
    }

    debugPrint(
      '[RC] ${v('ads_global_on_off')} ${v('ads_rewarded')} '
      '${v('ads_banner_on_off')} ${v('ads_native_on_off')} '
      'lastFetch=${_remoteConfig.lastFetchTime} '
      'status=${_remoteConfig.lastFetchStatus.name}',
    );
    // Every ad switch that is off right now, and where its value came from.
    final off = _remoteConfig
        .getAll()
        .entries
        .where(
          (e) =>
              (e.key.startsWith('ads_') || e.key.endsWith('_on_off')) &&
              e.value.asString() == 'false',
        )
        .map((e) => '${e.key}(${e.value.source.name})')
        .toList();
    debugPrint('[RC] off: ${off.isEmpty ? 'none' : off.join(' ')}');
    // Every key the console sets: these override the defaults below.
    final remote = _remoteConfig
        .getAll()
        .entries
        .where((e) => e.value.source == ValueSource.valueRemote)
        .map((e) => '${e.key}=${e.value.asString()}')
        .toList();
    debugPrint('[RC] remote: ${remote.isEmpty ? 'none' : remote.join(' ')}');
  }

  /// Debug builds show every ad (with Google's test ids, see
  /// AdsService.testMode) whatever the Remote Config switches say, so each
  /// placement can be checked without touching the console.
  bool get _forceAdsOn => kDebugMode;

  bool _adSwitch(String key) =>
      adsGlobalOn && (_forceAdsOn || _remoteConfig.getBool(key));

  /// Every key the app reads, with the value it uses when Remote Config has
  /// none (also what the debug Remote Config screen checks against). Kept
  /// short on purpose (2026-12-12, 111 keys before): one switch per ad
  /// format, the caps and gaps, and the few non-ad switches. Everything else
  /// is a fixed value in this file (docs/ads_plan.md section 4).
  static const Map<String, Object> defaults = {
    // Switches, one per ad format.
    'ads_global_on_off': true,
    'ads_banner_on_off': true,
    'ads_native_on_off': true,
    // Banners as wide as the screen; off = the fixed 320x50 (A/B test).
    'banner_adaptive_on_off': true,
    // Every in-app interstitial: back to Home from a tool, natural breaks,
    // after a prayer is marked.
    'ads_inter_inapp': true,
    // Interstitial right after the splash.
    'inter_splash_on_off': true,
    // Full screen native after it on every even app open from the 4th on
    // (AdPolicy.nativeFollowsSplash). Its own switch: Google's rules are
    // against a full screen ad right after another, so it can be turned off
    // without an app release.
    'native_after_splash_on_off': true,
    'ads_open_app': true,
    // Rewarded is opt-in (the user taps "watch an ad"), so it is on unless
    // Remote Config turns it off.
    'ads_rewarded': true,
    // Full screen ad after the splash, from the 2nd launch on (A/B test):
    // 'native' = native full screen page, 'app_open' = an app open ad,
    // 'app_open_then_native' = app open, or the native page when none came
    // in time.
    'splash_ad_format': 'native',

    // Gaps between full screen ads, in seconds (AdGaps, 0 = off): between
    // two interstitials, between an interstitial and an app open ad (either
    // way round), and between two app open ads.
    'gap_inter_inter': 45,
    'gap_inter_open': 45,
    'app_open_cooldown_seconds': 180,

    // Caps. None on interstitials: only the gaps above limit them.
    'fullscreen_max_per_day': 10,
    'app_open_max_per_day': 4,
    'rewarded_max_per_day': 10,
    // Rewarded ads a day that earn points. 0 = built in: 3 for the daily
    // task, 5 for the gift wheel.
    'points_ads_per_day': 0,

    // Blocking rules, off by default since 2026-12-10 (owner's decision).
    // A value published on the console still turns them on.
    'fullscreen_require_permissions': false,
    'fullscreen_skip_from_notification': false,
    // The reminder with Continue / Premium on leaving a screen.
    'exit_message_on_off': true,
    // The dialog about one feature on each app open (docs/discover_dialog.md).
    'discover_dialog_on_off': true,
    'fullscreen_quiet_minutes_around_prayer': 0,
    'comeback_grace_days': 0,

    // Paywall (Shop) opened over Home, except right after onboarding: every
    // N app opens (1 = every launch), at most once a day.
    'paywall_home_on_off': true,
    'paywall_home_every_n_opens': 3,
    // Offline mode: with no internet some tools wait for a connection
    // (worship features never do). Off = everything works offline.
    'offline_gate_on_off': true,
    // Newest version on Google Play, e.g. "1.1.7". Older installs see the
    // update dialog on Home once per session; empty turns it off.
    'latest_version': '',
  };

  /// Fetches now (debug builds have no minimum interval) and activates.
  Future<bool> refresh() async {
    final activated = await _remoteConfig.fetchAndActivate();
    _logRewardedFlags();
    return activated;
  }

  /// Every value the app can see: its defaults plus keys only on the console.
  Map<String, RemoteConfigValue> get allValues => _remoteConfig.getAll();

  DateTime get lastFetchTime => _remoteConfig.lastFetchTime;
  RemoteConfigFetchStatus get lastFetchStatus => _remoteConfig.lastFetchStatus;

  int _int(String key) => _remoteConfig.getInt(key);

  bool _bool(String key) => _remoteConfig.getBool(key);

  // --------------------------------------------------- Remote Config values

  /// Kill switch: false turns every ad off (R12). Applies in debug too.
  bool get adsGlobalOn => _bool('ads_global_on_off');
  bool get exitMessageOn => _bool('exit_message_on_off');
  bool get discoverDialogOn => _bool('discover_dialog_on_off');
  bool get adsInterInApp => _adSwitch('ads_inter_inapp');
  bool get interSplashOn => _adSwitch('inter_splash_on_off');
  bool get nativeAfterSplashOn => _adSwitch('native_after_splash_on_off');
  bool get adsOpenApp => _adSwitch('ads_open_app');
  bool get adsRewarded => _adSwitch('ads_rewarded');
  String get splashAdFormat => _remoteConfig.getString('splash_ad_format');

  bool get bannerAdaptiveOn => _bool('banner_adaptive_on_off');

  bool isNativeAdEnabled(ScreenAds type) => _adSwitch('ads_native_on_off');

  bool isBannerAdEnabled(ScreenAds type) => _adSwitch('ads_banner_on_off');

  int get gapInterInterSeconds => _int('gap_inter_inter');
  int get gapInterOpenSeconds => _int('gap_inter_open');
  int get appOpenCooldownSeconds => _int('app_open_cooldown_seconds');

  int get fullscreenMaxPerDay => _int('fullscreen_max_per_day');
  int get appOpenMaxPerDay => _int('app_open_max_per_day');
  int get rewardedMaxPerDay => _int('rewarded_max_per_day');
  int get pointsAdsPerDay => _int('points_ads_per_day');

  bool get fullscreenRequirePermissions =>
      _bool('fullscreen_require_permissions');
  bool get fullscreenSkipFromNotification =>
      _bool('fullscreen_skip_from_notification');
  int get fullscreenQuietMinutesAroundPrayer =>
      _int('fullscreen_quiet_minutes_around_prayer');
  int get comebackGraceDays => _int('comeback_grace_days');

  bool get paywallHomeOn => _bool('paywall_home_on_off');
  int get paywallHomeEveryNOpens => _int('paywall_home_every_n_opens');
  bool get offlineGateOn => _bool('offline_gate_on_off');

  /// Newest version on Google Play (`latest_version`); empty = no prompt.
  String get latestVersion => _remoteConfig.getString('latest_version').trim();

  // ----------------------------------------------------------- fixed values
  //
  // Not on Remote Config: changing one needs an app release.

  // Splash and app open.
  static const splashMaxDuration = Duration(milliseconds: 4000);
  static const splashAppOpenWait = Duration(milliseconds: 3000);
  static const interSplashWait = Duration(milliseconds: 3000);

  /// Only used where the app cannot tell why it was left (app_ads.dart).
  static const appOpenMinBackground = Duration(seconds: 30);

  /// First app open whose splash may show an app open ad.
  static const splashAppOpenMinOpenCount = 2;

  // Native full screen after the splash: on the first app open, then on the
  // even ones from this count on (AdPolicy.nativeFollowsSplash). It gives up
  // if not loaded in time, so it never pops up late over Home.
  static const nativeAfterSplashMinOpenCount = 3;
  static const nativeFullscreenLoadTimeout = Duration(milliseconds: 4000);
  static const nativeFullscreenCloseDelay = Duration(milliseconds: 2000);

  // In-app interstitials.
  /// The "Loading ad" screen before one, so it never appears by surprise.
  static const interNotice = Duration(milliseconds: 1000);

  /// After one on the way back to Home, Home keeps to its banner this long.
  static const homeNativeAfterInter = Duration(seconds: 60);
  static const interPrayerDoneEveryN = 3;
  static const interSurahMinReadSeconds = 120;
  static const interSurahExitEveryN = 2;
  static const interGalleryBrowseEveryN = 8;

  // Natives inside lists.
  /// 99 Names: one after the 6th name, then one every N names.
  static const names99NativeEveryN = 15;
  static const nativeQuranDetailMax = 6;
  static const moreToolsNativeFirst = 3;
  static const moreToolsNativeEvery = 6;

  // Rewarded.
  static const rewardedSkinTrial = Duration(hours: 24);
  static const rewardedReciter = Duration(hours: 24);

  /// Reciters free for everyone.
  static const reciterFreeIds = {'alafasy'};
  static const pointsAdTaskPerDay = 3;

  // Shop and downloads.
  static const paywallHomeMaxPerDay = 1;
  static const iapOfferAfterFullscreenAds = 5;
  static const iapOfferCooldownDays = 3;

  /// Surahs a free user can keep downloaded at once (Premium: unlimited).
  static const audioFreeSurahDownloads = 3;

  /// Standalone Qibla compasses (Skins page). Off until their artwork ships;
  /// debug builds always show them.
  static const compassSkinsOn = false;

  /// Tools that wait for a connection in offline mode: everything but Quran,
  /// downloaded audio and prayer times / adhan.
  static const offlineGatedFeatures = {
    'gallery',
    'khatm',
    'zakat',
    'qada',
    'ramadan',
    'fasting',
    'skins',
    'qibla',
    'names',
    'calendar',
    'tasbih',
    'message',
    'azkar',
    'guide',
  };

  // Tracking.
  /// Cumulative ad revenue per user (AdMob account currency) at which
  /// adrev_tier_1 / _2 / _3 fire once.
  static const adRevenueTiers = [0.01, 0.05, 0.2];

  /// Also log the standard ad_impression event. Only when AdMob is NOT
  /// linked to Firebase (linking logs it already; both would double).
  static const logAdImpressionManual = false;
}
