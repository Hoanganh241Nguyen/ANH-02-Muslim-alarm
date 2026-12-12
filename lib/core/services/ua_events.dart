import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'analytics_service.dart';

/// Key events for user acquisition (docs/tracking_plan_ua_monet.md 3.2):
/// early signals of a user who stays and earns, marked as key events in
/// Firebase and imported into Google Ads as conversions.
///
/// Once per install (never again after a reinstall's restore):
///   first_notif_granted   notifications allowed for the first time
///   first_prayer_marked   first prayer marked as prayed
///   first_quran_read      first surah read for 30 s or more
///   d1_return             app opened on the calendar day after install
///   d3_active             opened on 3 different days within the first 7
///   d7_return             opened between day 7 and day 13 after install
///   adrev_tier_1/2/3      cumulative ad revenue passed a threshold
///                         (`RemoteConfigService.adRevenueTiers`)
///   streak_3/7/30         all five prayers marked 3 / 7 / 30 days in a row
///
/// Every time: `prayer_marked`, `quran_session_end`,
/// `notif_permission_result`.
///
/// Installs that already existed when this tracking shipped are "legacy":
/// they never send the once-per-install events, so the conversions count
/// only users who started with it (the ones an ad campaign brings).
class UaEvents {
  UaEvents._();

  static final UaEvents instance = UaEvents._();

  static const _boxName = 'ua_events';
  static const _installDayKey = 'install_day';
  static const _legacyKey = 'legacy';
  static const _activeDaysKey = 'active_days';
  static const _adRevenueKey = 'ad_revenue';

  Box? _box;

  Future<Box> _open() async => _box ??= await Hive.openBox(_boxName);

  /// Called once per launch, before the splash counts this open: a brand
  /// new install has `app_open_count` 0 in the onboarding box.
  Future<void> appOpened() async {
    try {
      final box = await _open();
      final today = _dayNumber(DateTime.now());
      if (box.get(_installDayKey) == null) {
        final onboarding = await Hive.openBox('onboarding_box');
        final opens = onboarding.get('app_open_count', defaultValue: 0) as int;
        await box.put(_installDayKey, today);
        await box.put(_legacyKey, opens > 0);
      }
      if (_legacy(box)) return;
      final dayIndex = today - (box.get(_installDayKey) as int);
      if (dayIndex < 0 || dayIndex > 13) return;
      final days = {
        ...((box.get(_activeDaysKey) as List?)?.cast<int>() ?? const <int>[]),
        dayIndex,
      };
      await box.put(_activeDaysKey, days.toList());
      if (dayIndex == 1) await _once(box, 'd1_return');
      if (days.where((d) => d <= 6).length >= 3) {
        await _once(box, 'd3_active');
      }
      if (dayIndex >= 7) await _once(box, 'd7_return');
    } catch (e) {
      debugPrint('[UaEvents] appOpened: $e');
    }
  }

  /// The answer to the system notification prompt ([source]: where it was
  /// asked). Also keeps the `notif_granted` user property current.
  Future<void> notificationPermission({
    required bool granted,
    required String source,
  }) async {
    await _track('notif_permission_result', {
      'granted': granted,
      'source': source,
    });
    await setNotificationsGranted(granted);
    if (granted) await _onceIfNew('first_notif_granted');
  }

  /// Whether Android lets the athan ring on time (exact alarms). Without
  /// it alarms are inexact and may ring minutes late; compare retention
  /// and uninstalls by this property.
  Future<void> setExactAlarmGranted(bool granted) =>
      _userProperty('exact_alarm', granted ? 'true' : 'false');

  Future<void> setNotificationsGranted(bool granted) =>
      _userProperty('notif_granted', granted ? 'true' : 'false');

  /// A prayer was marked as prayed; [streak] is the run of complete days
  /// after this mark.
  Future<void> prayerMarked({
    required String prayer,
    required String source,
    required int streak,
    required int dayOffset,
  }) async {
    await _track('prayer_marked', {
      'prayer': prayer,
      'source': source,
      'streak': streak,
      'day_offset': dayOffset,
    });
    await _onceIfNew('first_prayer_marked', {'prayer': prayer});
    for (final n in const [3, 7, 30]) {
      if (streak >= n) await _onceIfNew('streak_$n');
    }
  }

  /// A surah page closed after [seconds] on screen.
  Future<void> quranSessionEnd({
    required int surah,
    required int seconds,
  }) async {
    if (seconds < 5) return; // Opened by mistake.
    await _track('quran_session_end', {'surah': surah, 'seconds': seconds});
    if (seconds >= 30) await _onceIfNew('first_quran_read', {'surah': surah});
  }

  /// Adds one paid ad event to the user's total and fires each
  /// adrev_tier_N whose threshold the total has just passed.
  Future<void> addAdRevenue(double value, List<double> tiers) async {
    if (value <= 0) return;
    try {
      final box = await _open();
      final total = ((box.get(_adRevenueKey) as num?)?.toDouble() ?? 0) + value;
      await box.put(_adRevenueKey, total);
      if (_legacy(box)) return;
      for (var i = 0; i < tiers.length && i < 3; i++) {
        if (total >= tiers[i]) {
          await _once(box, 'adrev_tier_${i + 1}', {
            'value': tiers[i],
            'total': double.parse(total.toStringAsFixed(4)),
          });
        }
      }
    } catch (e) {
      debugPrint('[UaEvents] addAdRevenue: $e');
    }
  }

  // ---------------------------------------------------------------- helpers

  bool _legacy(Box box) => box.get(_legacyKey) == true;

  Future<void> _onceIfNew(
    String event, [
    Map<String, Object?> params = const {},
  ]) async {
    try {
      final box = await _open();
      // Before appOpened ran (should not happen): treat as legacy.
      if (box.get(_installDayKey) == null || _legacy(box)) return;
      await _once(box, event, params);
    } catch (e) {
      debugPrint('[UaEvents] $event: $e');
    }
  }

  Future<void> _once(
    Box box,
    String event, [
    Map<String, Object?> params = const {},
  ]) async {
    final key = 'sent_$event';
    if (box.get(key) == true) return;
    await box.put(key, true);
    final installDay = box.get(_installDayKey) as int?;
    await _track(event, {
      ...params,
      if (installDay != null)
        'days_since_install': _dayNumber(DateTime.now()) - installDay,
    });
  }

  Future<void> _track(String name, Map<String, Object?> params) async {
    try {
      await AnalyticsService().trackEvent(name, params: params);
    } catch (_) {}
  }

  Future<void> _userProperty(String name, String value) async {
    try {
      await FirebaseAnalytics.instance.setUserProperty(
        name: name,
        value: value,
      );
    } catch (_) {}
  }

  /// Local calendar day as a number (days since the epoch, at noon so a
  /// daylight saving change cannot shift it).
  static int _dayNumber(DateTime t) =>
      DateTime.utc(t.year, t.month, t.day, 12).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
}
