import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/home/domain/entities/prayer_time.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../injection_container.dart';
import '../services/notification_service.dart';
import '../services/remote_config_service.dart';
import 'ads_service.dart';

/// Natural breaks that may show the in-app interstitial, besides leaving a
/// tool or feature page ([AdPolicy.onToolExit]).
enum InterBreak {
  /// Leaving a surah after reading it for a while.
  surahExit,

  /// Leaving an azkar category after finishing all of it.
  azkarDone,
}

/// The full screen formats the frequency rules count. Rewarded ads are
/// asked for by the user, so they only have their own daily cap.
enum FullscreenAd { appOpen, interSplash, interInApp, interPrayerDone }

/// Decides whether a full screen ad may show now, following the anti-churn
/// rules of docs/ads_plan.md (R1–R11), all tuned from Remote Config.
///
/// Debug builds skip these rules so every placement can be checked, unless
/// built with `--dart-define=ADS_POLICY=true`. The kill switch
/// (`ads_global_on_off`) applies in every build.
class AdPolicy {
  AdPolicy._();

  static final AdPolicy instance = AdPolicy._();

  static const bool _bypass = kDebugMode && !bool.fromEnvironment('ADS_POLICY');

  static const _alarmChannel = MethodChannel('com.h01.muslim_alarm/alarm');

  static const _installKey = 'ads_install_at';
  static const _lastOpenKey = 'ads_last_open_at';
  static const _dayKey = 'ads_day';
  static const _countsKey = 'ads_day_counts';
  static const _lastFullscreenKey = 'ads_last_fullscreen_at';
  static const _lastAppOpenKey = 'ads_last_app_open_at';
  static const _lastInterKey = 'ads_last_inter_at';
  static const _lastIapOfferKey = 'ads_last_iap_offer_at';

  /// Today's prayer times, for the quiet window around each prayer (R4).
  List<PrayerTime> Function()? prayerTimes;

  /// Raised when the user has seen enough full screen ads today to be
  /// offered `remove_ads` (R11); Home shows the offer and clears it.
  final ValueNotifier<bool> removeAdsOffer = ValueNotifier(false);

  Box? _box;
  bool _fromNotification = false;
  bool _comebackSession = false;
  bool _permissionsOk = false;
  int _sessionInterCount = 0;
  int _toolExits = 0;
  final Map<InterBreak, int> _breaks = {};

  RemoteConfigService get _rc => sl<RemoteConfigService>();

  Future<void> init() async {
    final box = _box ??= await Hive.openBox(OnboardingGate.boxName);
    final now = DateTime.now();
    if (box.get(_installKey) == null) {
      // Users updating from a version without this key installed long ago:
      // do not give them a fresh ad-free first day.
      final openCount = box.get('app_open_count', defaultValue: 0) as int;
      await box.put(
        _installKey,
        openCount > 1 ? 0 : now.millisecondsSinceEpoch,
      );
    }
    _markOpen(now, coldStart: true);
    unawaited(refreshPermissions());
  }

  /// The app came back to the foreground.
  void onResume() {
    _markOpen(DateTime.now(), coldStart: false);
    unawaited(refreshPermissions());
  }

  void _markOpen(DateTime now, {required bool coldStart}) {
    final box = _box;
    if (box == null) return;
    final last = _time(_lastOpenKey);
    final grace = _rc.comebackGraceDays;
    if (coldStart) _comebackSession = false;
    if (last != null && grace > 0 && now.difference(last).inDays >= grace) {
      _comebackSession = true;
    }
    box.put(_lastOpenKey, now.millisecondsSinceEpoch);
  }

  /// This session started from a prayer notification or alarm (R3).
  void markOpenedFromNotification() => _fromNotification = true;

  /// The user is back in the app on their own: a later notification tap
  /// marks the session again.
  void clearNotificationSession() => _fromNotification = false;

  /// Notifications and exact alarms are what make the app work; without
  /// them only banners and natives show (R2, R10).
  Future<void> refreshPermissions() async {
    try {
      final notifications = await NotificationService()
          .areNotificationsEnabled();
      var exact = true;
      if (defaultTargetPlatform == TargetPlatform.android) {
        exact =
            await _alarmChannel.invokeMethod<bool>(
              'checkExactAlarmPermission',
            ) ??
            true;
      }
      _permissionsOk = notifications && exact;
    } catch (e) {
      debugPrint('[AdPolicy] permission check failed: $e');
    }
  }

  // ------------------------------------------------------------------ rules

  bool canShow(FullscreenAd kind) => blockReason(kind) == null;

  /// Why [kind] cannot show now (logged when an ad is skipped), or null
  /// when it may.
  String? blockReason(FullscreenAd kind) {
    if (!AdsService.instance.enabled) return 'ads removed';
    if (!_rc.adsGlobalOn) return 'ads_global_on_off off';
    if (_bypass) return null;
    final box = _box;
    if (box == null) return 'not initialized';
    final rc = _rc;
    final now = DateTime.now();
    final openCount = box.get('app_open_count', defaultValue: 0) as int;

    if (openCount < rc.fullscreenMinOpenCount) {
      return 'open count $openCount < ${rc.fullscreenMinOpenCount}';
    }
    final installAt = _time(_installKey);
    if (installAt != null &&
        now.difference(installAt).inMinutes <
            rc.fullscreenFreeHoursAfterInstall * 60) {
      return 'first ${rc.fullscreenFreeHoursAfterInstall}h after install';
    }
    if (rc.fullscreenRequirePermissions && !_permissionsOk) {
      return 'notification / exact alarm permission missing';
    }
    if (rc.fullscreenSkipFromNotification && _fromNotification) {
      return 'session opened from a notification';
    }
    if (_comebackSession) return 'comeback session';
    // The quiet window keeps ads away from prayer time (R4). After a prayer
    // is marked as prayed the user has finished it, so it does not apply.
    if (kind != FullscreenAd.interPrayerDone &&
        _inQuietWindow(now, rc.fullscreenQuietMinutesAroundPrayer)) {
      return 'within ${rc.fullscreenQuietMinutesAroundPrayer} min of a prayer';
    }
    if (_count('fullscreen') >= rc.fullscreenMaxPerDay) {
      return 'fullscreen daily cap';
    }
    if (_within(_lastFullscreenKey, rc.fullscreenGlobalCooldownSeconds, now)) {
      return 'fullscreen cooldown';
    }

    final ok = switch (kind) {
      FullscreenAd.appOpen =>
        _count('app_open') < rc.appOpenMaxPerDay &&
            !_within(_lastAppOpenKey, rc.appOpenCooldownSeconds, now),
      FullscreenAd.interSplash =>
        openCount >= rc.nativeFullscreenMinOpenCount &&
            _count('inter_splash') < rc.nativeFullscreenMaxPerDay,
      FullscreenAd.interInApp => _interInAppAllowed(now),
      // Its own daily cap, on top of the shared in-app interstitial caps,
      // so tool exits and prayers together stay within inter_inapp's.
      FullscreenAd.interPrayerDone =>
        _count('inter_prayer_done') < rc.interPrayerDoneMaxPerDay &&
            _interInAppAllowed(now),
    };
    return ok ? null : '${kind.name} cap or cooldown';
  }

  bool _interInAppAllowed(DateTime now) {
    final rc = _rc;
    return _sessionInterCount < rc.interInAppMaxPerSession &&
        _count('inter_inapp') < rc.interInAppMaxPerDay &&
        !_within(_lastInterKey, rc.interInAppCooldownSeconds, now);
  }

  /// Counts a prayer marked as prayed today; true when this one is the
  /// `inter_prayer_done_every_n`-th of the day and an interstitial may show.
  /// The count is kept per day, so reopening the app does not reset it.
  bool onPrayerDone() {
    _increment('prayer_marks');
    final n = _rc.interPrayerDoneEveryN;
    if (n > 1 && _count('prayer_marks') % n != 0) return false;
    return canShow(FullscreenAd.interPrayerDone);
  }

  /// Counts a closed tool or feature page; true when this exit is the one
  /// in every `inter_inapp_every_n_actions` that may show an interstitial.
  bool onToolExit() {
    _toolExits++;
    final n = _rc.interInAppEveryNActions;
    if (n > 1 && _toolExits % n != 0) return false;
    return canShow(FullscreenAd.interInApp);
  }

  /// Counts a natural break; true when this one may show the in-app
  /// interstitial: every Nth of its kind in the session (surah exits:
  /// `inter_surah_exit_every_n`), within the shared in-app caps.
  bool onNaturalBreak(InterBreak kind) {
    final count = (_breaks[kind] ?? 0) + 1;
    _breaks[kind] = count;
    final n = switch (kind) {
      InterBreak.surahExit => _rc.interSurahExitEveryN,
      InterBreak.azkarDone => 1,
    };
    if (n > 1 && count % n != 0) return false;
    return canShow(FullscreenAd.interInApp);
  }

  // ------------------------------------------------- worth loading (show rate)
  //
  // A full screen ad that loads and is never shown lowers the AdMob show
  // rate (impressions / matched requests). These say whether an ad of a
  // kind can still show in this session, ignoring what changes by itself
  // (cooldowns, the quiet window around prayers): if not, it is not loaded.

  /// False when [kind] cannot show again this session: open count, first
  /// hours after install, missing permissions, a notification or comeback
  /// session, or a daily / session cap already reached.
  bool mayShowThisSession(FullscreenAd kind) {
    if (!AdsService.instance.enabled || !_rc.adsGlobalOn) return false;
    if (_bypass) return true;
    final box = _box;
    if (box == null) return false;
    final rc = _rc;
    final now = DateTime.now();
    final openCount = box.get('app_open_count', defaultValue: 0) as int;
    if (openCount < rc.fullscreenMinOpenCount) return false;
    final installAt = _time(_installKey);
    if (installAt != null &&
        now.difference(installAt).inMinutes <
            rc.fullscreenFreeHoursAfterInstall * 60) {
      return false;
    }
    if (rc.fullscreenRequirePermissions && !_permissionsOk) return false;
    if (rc.fullscreenSkipFromNotification && _fromNotification) return false;
    if (_comebackSession) return false;
    if (_count('fullscreen') >= rc.fullscreenMaxPerDay) return false;
    bool inAppLeft() =>
        _sessionInterCount < rc.interInAppMaxPerSession &&
        _count('inter_inapp') < rc.interInAppMaxPerDay;
    return switch (kind) {
      FullscreenAd.appOpen => _count('app_open') < rc.appOpenMaxPerDay,
      FullscreenAd.interSplash =>
        _count('inter_splash') < rc.nativeFullscreenMaxPerDay,
      FullscreenAd.interInApp => inAppLeft(),
      FullscreenAd.interPrayerDone =>
        _count('inter_prayer_done') < rc.interPrayerDoneMaxPerDay &&
            inAppLeft(),
    };
  }

  /// Whether the next closed tool page is one that may show an interstitial.
  bool nextToolExitTriggers() {
    if (_bypass) return true;
    final n = _rc.interInAppEveryNActions;
    return n <= 1 || (_toolExits + 1) % n == 0;
  }

  /// Whether the next natural break of [kind] may show an interstitial.
  bool nextBreakTriggers(InterBreak kind) {
    if (_bypass) return true;
    final n = switch (kind) {
      InterBreak.surahExit => _rc.interSurahExitEveryN,
      InterBreak.azkarDone => 1,
    };
    return n <= 1 || ((_breaks[kind] ?? 0) + 1) % n == 0;
  }

  /// Whether the next prayer marked today may show the after-prayer one.
  bool nextPrayerDoneTriggers() {
    if (_bypass) return true;
    final n = _rc.interPrayerDoneEveryN;
    return n <= 1 || (_count('prayer_marks') + 1) % n == 0;
  }

  bool canShowRewarded() {
    if (!AdsService.instance.enabled || !_rc.adsGlobalOn) return false;
    if (_bypass) return true;
    return _count('rewarded') < _rc.rewardedMaxPerDay;
  }

  /// A full screen ad was shown.
  void record(FullscreenAd kind) {
    final now = DateTime.now().millisecondsSinceEpoch;
    _increment('fullscreen');
    _box?.put(_lastFullscreenKey, now);
    switch (kind) {
      case FullscreenAd.appOpen:
        _increment('app_open');
        _box?.put(_lastAppOpenKey, now);
      case FullscreenAd.interSplash:
        _increment('inter_splash');
      case FullscreenAd.interInApp:
        _increment('inter_inapp');
        _sessionInterCount++;
        _box?.put(_lastInterKey, now);
      case FullscreenAd.interPrayerDone:
        _increment('inter_prayer_done');
        _increment('inter_inapp');
        _sessionInterCount++;
        _box?.put(_lastInterKey, now);
    }
    _checkRemoveAdsOffer();
  }

  /// A rewarded ad was shown: it has its own cap, and starts the shared
  /// cooldown so no other full screen ad follows right after it (R8).
  void recordRewarded() {
    _increment('rewarded');
    _box?.put(_lastFullscreenKey, DateTime.now().millisecondsSinceEpoch);
  }

  void _checkRemoveAdsOffer() {
    final after = _rc.iapOfferAfterFullscreenAds;
    if (after <= 0 || _count('fullscreen') < after) return;
    final last = _time(_lastIapOfferKey);
    final now = DateTime.now();
    if (last != null &&
        now.difference(last).inDays < _rc.iapOfferCooldownDays) {
      return;
    }
    _box?.put(_lastIapOfferKey, now.millisecondsSinceEpoch);
    removeAdsOffer.value = true;
  }

  // ---------------------------------------------------------------- helpers

  bool _inQuietWindow(DateTime now, int minutes) {
    if (minutes <= 0) return false;
    final times = prayerTimes?.call() ?? const <PrayerTime>[];
    return times.any((p) => now.difference(p.time).inMinutes.abs() <= minutes);
  }

  DateTime? _time(String key) {
    final v = _box?.get(key);
    return v is int ? DateTime.fromMillisecondsSinceEpoch(v) : null;
  }

  bool _within(String key, int seconds, DateTime now) {
    final t = _time(key);
    return t != null && now.difference(t).inSeconds < seconds;
  }

  String _today() {
    final d = DateTime.now();
    return '${d.year}-${d.month}-${d.day}';
  }

  Map<String, int> _counts() {
    final box = _box;
    if (box == null) return {};
    if (box.get(_dayKey) != _today()) {
      box.put(_dayKey, _today());
      box.put(_countsKey, <String, int>{});
      return {};
    }
    final raw = (box.get(_countsKey) as Map?) ?? const {};
    return raw.map((k, v) => MapEntry(k as String, v as int));
  }

  int _count(String name) => _counts()[name] ?? 0;

  void _increment(String name) {
    final counts = _counts();
    counts[name] = (counts[name] ?? 0) + 1;
    _box?.put(_countsKey, counts);
  }
}
