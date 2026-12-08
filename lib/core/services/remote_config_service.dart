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

      // Start from the values fetched last time, then wait only briefly for
      // fresh ones so a slow network cannot hold the app on a blank screen
      // (fetchTimeout is a minute). A late fetch still activates on its own.
      await _remoteConfig.activate();
      await fetchAndActivate().timeout(
        const Duration(seconds: 3),
        onTimeout: () => debugPrint('Remote Config fetch still running'),
      );
      _listenForUpdates();
    } catch (e) {
      debugPrint('RemoteConfig initialization failed: $e');
    }
  }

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
      '${v('banner_home_on_off')} ${v('native_home_on_off')} '
      '${v('banner_splash_on_off')} ${v('native_language_1_on_off')} '
      '${v('rewarded_skin_on_off')} ${v('rewarded_skin_trial_hours')} '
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
  }

  /// Debug builds show every ad (with Google's test ids, see
  /// AdsService.testMode) whatever the Remote Config switches say, so each
  /// placement can be checked without touching the console.
  bool get _forceAdsOn => kDebugMode;

  bool _adSwitch(String key) =>
      key.isNotEmpty &&
      adsGlobalOn &&
      (_forceAdsOn || _remoteConfig.getBool(key));

  int get names99NativeEveryN => _int('native_99_names_every_n');
  int get audioFreeSurahDownloads => _int('audio_free_surah_downloads');
  int get pointsAdTaskPerDay => _int('points_ad_task_per_day');

  bool get logAdImpressionManual => _bool('log_ad_impression_manual');

  bool get adsInterInApp => _adSwitch('ads_inter_inapp');

  /// Interstitial after a prayer is marked as prayed.
  bool get interPrayerDoneOn => _adSwitch('inter_prayer_done_on_off');
  bool get adsOpenApp => _adSwitch('ads_open_app');
  bool get adsRewarded => _adSwitch('ads_rewarded');

  /// Every key the app reads, with the value it uses when Remote Config has
  /// none (also what the debug Remote Config screen checks against).
  static const Map<String, Object> defaults = {
    'ads_inter_inapp': false,
    'inter_prayer_done_on_off': false,
    'ads_open_app': false,
    // Rewarded is opt-in (the user taps "watch an ad" to try a skin or
    // bead), so it is on unless Remote Config turns it off.
    'ads_rewarded': true,
    'banner_home_on_off': false,
    'banner_pray_on_off': false,
    'banner_tasbih_on_off': false,
    'banner_calendar_on_off': false,
    'banner_qibla_on_off': false,
    'banner_splash_on_off': false,
    'native_home_on_off': false,
    'native_pray_on_off': false,
    'banner_qada_on_off': false,
    'native_qada_on_off': false,
    'banner_prayer_guide_on_off': false,
    'native_prayer_guide_on_off': false,
    // Also log the standard ad_impression event. Only when AdMob is NOT
    // linked to Firebase (linking logs it already; both would double).
    'log_ad_impression_manual': false,
    // 99 Names list: a native after the 6th name, then one every N names
    // (0 = only the first one).
    'native_99_names_every_n': 15,
    // Offline Quran audio: surahs a free user can keep downloaded at once
    // (Premium: unlimited, plus "download all").
    'audio_free_surah_downloads': 3,
    // Rewarded ads a day that earn points (skins page tasks; 0 = off).
    'points_ad_task_per_day': 3,
    'native_language_1_on_off': false,
    'native_language_2_on_off': false,
    'native_follow_on_off': true,
    'native_azkar_list_on_off': true,
    'native_azkar_reader_on_off': true,
    'native_offline_on_off': true,
    'banner_offline_on_off': true,
    'native_onboarding_features_on_off': true,
    'native_onboarding_permission_on_off': true,
    'native_onboarding_setup_on_off': true,
    'native_onboarding_3_click_on_off': true,
    'native_99_names_on_off': false,
    'native_quran_detail_list_on_off': false,
    'native_tasbih_on_off': false,
    'native_qibla_on_off': false,
    'native_quran_list_on_off': false,
    'native_fullscreen_on_off': false,
    // Frequency caps and anti-churn rules (docs/ads_plan.md 4.2). The
    // defaults are the safe side (fewer ads): the first launch often
    // runs before the first fetch completes.
    ..._policyDefaults,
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

  // ------------------------------------------------ frequency / churn rules
  static const Map<String, Object> _policyDefaults = {
    'ads_global_on_off': true,
    'fullscreen_min_open_count': 3,
    'fullscreen_free_hours_after_install': 24,
    'fullscreen_require_permissions': true,
    'fullscreen_skip_from_notification': true,
    'fullscreen_quiet_minutes_around_prayer': 10,
    'fullscreen_max_per_day': 8,
    'fullscreen_global_cooldown_seconds': 60,
    'comeback_grace_days': 3,
    'app_open_min_background_seconds': 30,
    'app_open_cooldown_seconds': 180,
    'app_open_max_per_day': 4,
    // Native full screen after the splash (on/off: native_fullscreen_on_off).
    // From the 2nd launch: never in the first-run (onboarding) session.
    'native_fullscreen_min_open_count': 2,
    'native_fullscreen_max_per_day': 2,
    // Gives up if the ad has not loaded by then, so it never pops up late
    // over Home once the user has started using it.
    'native_fullscreen_load_timeout_ms': 4000,
    'inter_inapp_every_n_actions': 3,
    'inter_inapp_cooldown_seconds': 90,
    'inter_inapp_max_per_session': 2,
    'inter_inapp_max_per_day': 6,
    'inter_inapp_use_high_floor': true,
    // Interstitial after marking a prayer: on every Nth prayer marked today,
    // at most this many a day (it also counts against the inter_inapp caps).
    'inter_prayer_done_every_n': 3,
    'inter_prayer_done_max_per_day': 1,
    // In-app interstitial at natural breaks (master: ads_inter_inapp; caps:
    // inter_inapp_*). Leaving a surah after reading at least
    // inter_surah_min_read_seconds, on every Nth such exit of the session.
    'inter_surah_exit_on_off': true,
    'inter_surah_min_read_seconds': 90,
    'inter_surah_exit_every_n': 2,
    // Leaving an azkar category after finishing all of it.
    'inter_azkar_done_on_off': true,
    'splash_max_duration_ms': 4000,
    'native_fullscreen_close_delay_ms': 2000,
    'rewarded_skin_on_off': true,
    'rewarded_prayer_x2_on_off': true,
    'rewarded_skin_trial_hours': 24,
    // Reciters: free ones for all, the others via a rewarded ad (for
    // rewarded_reciter_hours) or Premium. Off: every reciter is free.
    'rewarded_reciter_on_off': true,
    'rewarded_reciter_hours': 24,
    // Saving the whole translation for offline use asks for one rewarded ad
    // (once per language). Off, or no ad available: it downloads directly.
    'rewarded_translation_on_off': true,
    'reciter_free_ids': 'alafasy',
    'rewarded_max_per_day': 10,
    'iap_offer_after_fullscreen_ads': 5,
    'iap_offer_cooldown_days': 3,
    'banner_tool_on_off': true,
    'banner_feature_on_off': false,
    // Standalone Qibla compasses (Skins page, "Compass" tab). Off until
    // their artwork ships; debug builds always show them.
    'compass_skins_on_off': false,
    // Paywall (Shop) opened over Home on each launch, except the first one
    // right after onboarding.
    'paywall_home_on_off': true,
  };

  // setDefaults registers [_policyDefaults], so a key missing from the
  // console still reads as its default here.
  int _int(String key) => _remoteConfig.getInt(key);

  bool _bool(String key) => _remoteConfig.getBool(key);

  /// Kill switch: false turns every ad off (R12). Applies in debug too.
  bool get adsGlobalOn => _bool('ads_global_on_off');
  int get fullscreenMinOpenCount => _int('fullscreen_min_open_count');
  int get fullscreenFreeHoursAfterInstall =>
      _int('fullscreen_free_hours_after_install');
  bool get fullscreenRequirePermissions =>
      _bool('fullscreen_require_permissions');
  bool get fullscreenSkipFromNotification =>
      _bool('fullscreen_skip_from_notification');
  int get fullscreenQuietMinutesAroundPrayer =>
      _int('fullscreen_quiet_minutes_around_prayer');
  int get fullscreenMaxPerDay => _int('fullscreen_max_per_day');
  int get fullscreenGlobalCooldownSeconds =>
      _int('fullscreen_global_cooldown_seconds');
  int get comebackGraceDays => _int('comeback_grace_days');
  int get appOpenMinBackgroundSeconds =>
      _int('app_open_min_background_seconds');
  int get appOpenCooldownSeconds => _int('app_open_cooldown_seconds');
  int get appOpenMaxPerDay => _int('app_open_max_per_day');
  int get nativeFullscreenMinOpenCount =>
      _int('native_fullscreen_min_open_count');
  int get nativeFullscreenMaxPerDay => _int('native_fullscreen_max_per_day');
  int get nativeFullscreenLoadTimeoutMs =>
      _int('native_fullscreen_load_timeout_ms');
  int get interInAppEveryNActions => _int('inter_inapp_every_n_actions');
  int get interInAppCooldownSeconds => _int('inter_inapp_cooldown_seconds');
  int get interInAppMaxPerSession => _int('inter_inapp_max_per_session');
  int get interInAppMaxPerDay => _int('inter_inapp_max_per_day');
  bool get interInAppUseHighFloor => _bool('inter_inapp_use_high_floor');
  int get interPrayerDoneEveryN => _int('inter_prayer_done_every_n');
  bool get interSurahExitOn => _bool('inter_surah_exit_on_off');
  int get interSurahMinReadSeconds => _int('inter_surah_min_read_seconds');
  int get interSurahExitEveryN => _int('inter_surah_exit_every_n');
  bool get interAzkarDoneOn => _bool('inter_azkar_done_on_off');
  int get interPrayerDoneMaxPerDay => _int('inter_prayer_done_max_per_day');
  int get splashMaxDurationMs => _int('splash_max_duration_ms');
  int get nativeFullscreenCloseDelayMs =>
      _int('native_fullscreen_close_delay_ms');
  bool get rewardedSkinOn => _adSwitch('rewarded_skin_on_off');
  bool get rewardedPrayerX2On => _adSwitch('rewarded_prayer_x2_on_off');
  bool get rewardedReciterOn => _adSwitch('rewarded_reciter_on_off');
  int get rewardedReciterHours => _int('rewarded_reciter_hours');
  bool get rewardedTranslationOn => _adSwitch('rewarded_translation_on_off');

  /// Comma separated reciter ids free for everyone (`reciter_free_ids`).
  Set<String> get reciterFreeIds {
    final ids = _remoteConfig
        .getString('reciter_free_ids')
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet();
    return ids.isEmpty ? const {'alafasy'} : ids;
  }

  int get rewardedSkinTrialHours => _int('rewarded_skin_trial_hours');
  int get rewardedMaxPerDay => _int('rewarded_max_per_day');
  int get iapOfferAfterFullscreenAds => _int('iap_offer_after_fullscreen_ads');
  int get iapOfferCooldownDays => _int('iap_offer_cooldown_days');

  bool get paywallHomeOn => _bool('paywall_home_on_off');

  bool get compassSkinsOn => _bool('compass_skins_on_off');

  bool isNativeAdEnabled(ScreenAds type) => _adSwitch(type.nativeConfigKey);

  bool isBannerAdEnabled(ScreenAds type) => _adSwitch(type.bannerConfigKey);
}
