import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/home/domain/entities/prayer_time.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../injection_container.dart';
import '../prayer_alarm/prayer_alarm_screen.dart';
import '../services/notification_service.dart';
import '../services/remote_config_service.dart';
import '../services/ua_events.dart';
import 'ad_gaps.dart';
import 'ads_service.dart';

/// Natural breaks that may show the in-app interstitial, besides leaving a
/// tool or feature page ([AdPolicy.onToolExit]).
enum InterBreak {
  /// Leaving a surah after reading it for a while.
  surahExit,

  /// Leaving an azkar category after finishing all of it.
  azkarDone,

  /// Leaving Tasbih after reaching a dhikr goal.
  tasbihGoal,

  /// Leaving the gallery after saving or sharing a card.
  gallerySave,

  /// Leaving Khatm after marking today's portion read.
  khatmDone,

  /// Leaving Fasting after logging a fast (Sunnah, make-up or Ramadan).
  fastingLogged,

  /// Leaving Zakat after entering assets in this visit.
  zakatDone,

  /// Leaving the gallery after viewing every Nth card
  /// ([RemoteConfigService.interGalleryBrowseEveryN]).
  galleryBrowse,

  /// Leaving Quran after a download (surah audio, the whole Quran or a
  /// translation) finished.
  downloadDone,
}

/// The full screen formats the frequency rules count. Rewarded ads are
/// asked for by the user, so they only have their own daily cap.
///
/// [interSplash] is the native full screen page after the splash (paused);
/// [interAfterSplash] the interstitial after the splash.
enum FullscreenAd {
  appOpen,
  interSplash,
  interInApp,
  interPrayerDone,
  interAfterSplash,
}

/// Decides whether a full screen ad may show now, following the anti-churn
/// rules of docs/ads_plan.md (R1–R11), caps and gaps tuned from Remote Config.
///
/// Debug builds skip these rules so every placement can be checked, unless
/// built with `--dart-define=ADS_POLICY=true`. The kill switch
/// (`ads_global_on_off`) applies in every build.
class AdPolicy {
  AdPolicy._();

  static final AdPolicy instance = AdPolicy._();

  static const bool _bypass = kDebugMode && !bool.fromEnvironment('ADS_POLICY');

  /// Debug builds skip the other rules (caps, first launch, quiet window...)
  /// but keep the gaps between full screen ads, so what the owner sees while
  /// testing matches the Remote Config gaps. `--dart-define=ADS_NO_GAPS=true`
  /// turns the gaps off too.
  static const bool _gapsInDebug = !bool.fromEnvironment('ADS_NO_GAPS');

  static const _alarmChannel = MethodChannel('com.h01.muslim_alarm/alarm');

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

  @visibleForTesting
  set box(Box box) => _box = box;

  @visibleForTesting
  int get rewardedToday => _count('rewarded');

  bool _fromNotification = false;

  /// This process is the first launch since install (set in [init]).
  bool _firstLaunch = false;
  bool _comebackSession = false;
  bool _permissionsOk = false;
  final Map<InterBreak, int> _breaks = {};

  RemoteConfigService get _rc => sl<RemoteConfigService>();

  Future<void> init() async {
    final box = _box ??= await Hive.openBox(OnboardingGate.boxName);
    final now = DateTime.now();
    // Runs before the splash counts this launch: 0 means the very first
    // launch since install, which has fewer full screen ads (R1).
    _firstLaunch = (box.get('app_open_count', defaultValue: 0) as int) == 0;
    _markOpen(now, coldStart: true);
    // Awaited: the launch preload (splash interstitial, app open) asks
    // mayShowThisSession right after, and would see no permission yet.
    await refreshPermissions();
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

  /// Set when the next return to the app goes straight on to Google Play (a
  /// "new version" push): no app open ad in between.
  bool skipNextAppOpen = false;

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
      unawaited(UaEvents.instance.setNotificationsGranted(notifications));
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
    // Hard rule (R5), not a Remote Config switch: never over the adhan.
    if (PrayerAlarmScreen.openCount > 0) return 'adhan screen open';
    if (!_rc.adsGlobalOn) return 'ads_global_on_off off';
    if (_bypass) {
      if (!_gapsInDebug || kind == FullscreenAd.interAfterSplash) return null;
      final now = DateTime.now();
      final gap = gapBlock(kind, now);
      if (gap != null) return gap;
      // App open after app open: the release rules keep it in the switch
      // below, which debug skips.
      if (kind == FullscreenAd.appOpen &&
          _within(_lastAppOpenKey, _rc.appOpenCooldownSeconds, now)) {
        return 'app open cooldown';
      }
      return null;
    }
    final box = _box;
    if (box == null) return 'not initialized';
    final rc = _rc;
    final now = DateTime.now();
    final openCount = box.get('app_open_count', defaultValue: 0) as int;

    // Interstitials: the gaps are the only limit (owner's decision,
    // 2026-12-13): no first launch, permission, notification, comeback,
    // quiet window or cap rule. The one after the splash has no gap either.
    if (kind == FullscreenAd.interAfterSplash) return null;
    if (_gapOnly(kind)) return gapBlock(kind, now);

    // R1: the first launch has no app open ad.
    if (_firstLaunch) return 'open count: first launch';
    if (rc.fullscreenRequirePermissions && !_permissionsOk) {
      return 'notification / exact alarm permission missing';
    }
    if (rc.fullscreenSkipFromNotification && _fromNotification) {
      return 'session opened from a notification';
    }
    if (_comebackSession) return 'comeback session';
    // The quiet window keeps ads away from prayer time (R4).
    if (_inQuietWindow(now, rc.fullscreenQuietMinutesAroundPrayer)) {
      return 'within ${rc.fullscreenQuietMinutesAroundPrayer} min of a prayer';
    }
    if (_count('fullscreen') >= rc.fullscreenMaxPerDay) {
      return 'fullscreen daily cap';
    }
    final gap = gapBlock(kind, now);
    if (gap != null) return gap;

    final ok = switch (kind) {
      FullscreenAd.appOpen =>
        _count('app_open') < rc.appOpenMaxPerDay &&
            !_within(_lastAppOpenKey, rc.appOpenCooldownSeconds, now),
      FullscreenAd.interSplash =>
        openCount >= RemoteConfigService.nativeFullscreenMinOpenCount &&
            _count('inter_splash') <
                RemoteConfigService.nativeFullscreenMaxPerDay,
      // Answered above.
      FullscreenAd.interInApp ||
      FullscreenAd.interPrayerDone ||
      FullscreenAd.interAfterSplash => true,
    };
    return ok ? null : '${kind.name} cap or cooldown';
  }

  /// The in-app interstitials, limited by [gapBlock] alone.
  static bool _gapOnly(FullscreenAd kind) =>
      kind == FullscreenAd.interInApp || kind == FullscreenAd.interPrayerDone;

  /// The minimum gaps between interstitials and app open ads ([AdGaps]),
  /// or null when none blocks [kind]. Two Remote Config values (owner's
  /// decision, 2026-12-12): `gap_inter_inter` between two interstitials,
  /// `gap_inter_open` between an interstitial and an app open ad, either way
  /// round. Two app open ads: `app_open_cooldown_seconds`, in [blockReason].
  String? gapBlock(FullscreenAd kind, DateTime now) {
    final rc = _rc;
    return AdGaps.block(
      isInter: switch (kind) {
        FullscreenAd.interInApp ||
        FullscreenAd.interPrayerDone ||
        FullscreenAd.interAfterSplash => true,
        FullscreenAd.appOpen || FullscreenAd.interSplash => false,
      },
      isAppOpen: kind == FullscreenAd.appOpen,
      now: now,
      lastInter: _time(_lastInterKey),
      lastAppOpen: _time(_lastAppOpenKey),
      interInterSeconds: rc.gapInterInterSeconds,
      interOpenSeconds: rc.gapInterOpenSeconds,
    );
  }

  /// Counts a prayer marked as prayed today; true when this one is the
  /// [RemoteConfigService.interPrayerDoneEveryN]-th of the day and an
  /// interstitial may show.
  /// The count is kept per day, so reopening the app does not reset it.
  bool onPrayerDone() {
    _increment('prayer_marks');
    final n = RemoteConfigService.interPrayerDoneEveryN;
    if (n > 1 && _count('prayer_marks') % n != 0) {
      lastSkip = everyNSkip;
      return false;
    }
    return _decide(FullscreenAd.interPrayerDone);
  }

  /// A page closed back to Home: true when an interstitial may show. Every
  /// return counts; only the Remote Config gaps limit it
  /// (`gap_inter_inter`, `gap_inter_open`, ...).
  bool onToolExit() {
    return _decide(FullscreenAd.interInApp);
  }

  /// Counts a natural break; true when this one may show the in-app
  /// interstitial: every Nth of its kind in the session (surah exits:
  /// [RemoteConfigService.interSurahExitEveryN]), within the gaps.
  bool onNaturalBreak(InterBreak kind) {
    final count = (_breaks[kind] ?? 0) + 1;
    _breaks[kind] = count;
    final n = switch (kind) {
      InterBreak.surahExit => RemoteConfigService.interSurahExitEveryN,
      _ => 1,
    };
    if (n > 1 && count % n != 0) {
      lastSkip = everyNSkip;
      return false;
    }
    return _decide(FullscreenAd.interInApp);
  }

  /// Why the last [onPrayerDone] / [onToolExit] / [onNaturalBreak] said no:
  /// [everyNSkip] when it was not the Nth event (not an ad opportunity),
  /// else a block reason. Null when it said yes. Read for analytics only.
  String? lastSkip;

  static const everyNSkip = 'every_n';

  bool _decide(FullscreenAd kind) {
    lastSkip = blockReason(kind);
    return lastSkip == null;
  }

  // ------------------------------------------------- worth loading (show rate)
  //
  // A full screen ad that loads and is never shown lowers the AdMob show
  // rate (impressions / matched requests). These say whether an ad of a
  // kind can still show in this session, ignoring what changes by itself
  // (cooldowns, the quiet window around prayers): if not, it is not loaded.

  /// False when [kind] cannot show again this session: first launch,
  /// missing permissions, a notification or comeback
  /// session, or a daily / session cap already reached.
  bool mayShowThisSession(FullscreenAd kind) {
    if (!AdsService.instance.enabled || !_rc.adsGlobalOn) return false;
    if (_bypass) return true;
    final box = _box;
    if (box == null) return false;
    final rc = _rc;
    // Only the gaps hold an interstitial back, and those pass.
    if (kind == FullscreenAd.interAfterSplash || _gapOnly(kind)) return true;
    if (_firstLaunch) return false;
    if (rc.fullscreenRequirePermissions && !_permissionsOk) return false;
    if (rc.fullscreenSkipFromNotification && _fromNotification) return false;
    if (_comebackSession) return false;
    if (_count('fullscreen') >= rc.fullscreenMaxPerDay) return false;
    return switch (kind) {
      FullscreenAd.appOpen => _count('app_open') < rc.appOpenMaxPerDay,
      FullscreenAd.interSplash =>
        _count('inter_splash') < RemoteConfigService.nativeFullscreenMaxPerDay,
      FullscreenAd.interInApp ||
      FullscreenAd.interPrayerDone ||
      FullscreenAd.interAfterSplash => true,
    };
  }

  /// Whether the next closed tool page is one that may show an interstitial.
  bool nextToolExitTriggers() {
    // Every return to Home may show one (see [onToolExit]).
    return true;
  }

  /// Whether the next natural break of [kind] may show an interstitial.
  bool nextBreakTriggers(InterBreak kind) {
    if (_bypass) return true;
    final n = switch (kind) {
      InterBreak.surahExit => RemoteConfigService.interSurahExitEveryN,
      _ => 1,
    };
    return n <= 1 || ((_breaks[kind] ?? 0) + 1) % n == 0;
  }

  /// Whether the next prayer marked today may show the after-prayer one.
  bool nextPrayerDoneTriggers() {
    if (_bypass) return true;
    final n = RemoteConfigService.interPrayerDoneEveryN;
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
        _box?.put(_lastInterKey, now);
      case FullscreenAd.interPrayerDone:
        _increment('inter_prayer_done');
        _increment('inter_inapp');
        _box?.put(_lastInterKey, now);
      case FullscreenAd.interAfterSplash:
        // Its own daily cap, not the in-app ones; it starts the gaps.
        _increment('inter_after_splash');
        _box?.put(_lastInterKey, now);
    }
    _checkRemoveAdsOffer();
  }

  /// A rewarded ad was shown: it has its own cap, and starts the shared
  /// cooldown so no other full screen ad follows right after it (R8).
  void recordRewarded() {
    _increment('rewarded');
    recordRewardedClosed();
  }

  /// The rewarded ad closed: the cooldown starts again from here. Not
  /// counted a second time.
  void recordRewardedClosed() {
    _box?.put(_lastFullscreenKey, DateTime.now().millisecondsSinceEpoch);
  }

  void _checkRemoveAdsOffer() {
    if (!AdsService.instance.enabled) return;
    final after = RemoteConfigService.iapOfferAfterFullscreenAds;
    if (after <= 0 || _count('fullscreen') < after) return;
    final last = _time(_lastIapOfferKey);
    final now = DateTime.now();
    if (last != null &&
        now.difference(last).inDays <
            RemoteConfigService.iapOfferCooldownDays) {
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
    if (t == null) return false;
    // A time in the future means the clock was moved back: no cooldown.
    final since = now.difference(t);
    return !since.isNegative && since.inSeconds < seconds;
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
