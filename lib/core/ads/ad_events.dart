import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../services/analytics_service.dart';

/// Ad funnel events per placement (docs/tracking_plan_ua_monet.md 3.3), so
/// show rate, no fill and the effect of each Remote Config cap can be read
/// from data:
///
///   ad_opportunity  a moment that may show a full screen ad, and what
///                   happened (`result`: shown, not_loaded, a cap...)
///   ad_load_fail    a load with no fill or an error (`error_code`)
///   ad_show_fail    a loaded ad that could not show
///   ad_tap          a click on an ad (Firebase's own ad_click has no
///                   placement)
///   rewarded_close  a rewarded ad closed, with or without the reward
///
/// Revenue itself stays in `ad_revenue` (AdRevenueLogger). Analytics never
/// blocks or breaks an ad: every call swallows its errors.
class AdEvents {
  AdEvents._();

  static void opportunity({
    required String format,
    required String placement,
    required String result,
  }) => _log('ad_opportunity', {
    'ad_format': format,
    'placement': placement,
    'result': result,
  });

  static void loadFailed({
    required String format,
    required String placement,
    required LoadAdError error,
    DateTime? startedAt,
  }) => _log('ad_load_fail', {
    'ad_format': format,
    'placement': placement,
    'error_code': error.code,
    if (startedAt != null)
      'latency_ms': DateTime.now().difference(startedAt).inMilliseconds,
  });

  static void showFailed({
    required String format,
    required String placement,
    required AdError error,
  }) => _log('ad_show_fail', {
    'ad_format': format,
    'placement': placement,
    'error_code': error.code,
  });

  static void tapped({required String format, required String placement}) =>
      _log('ad_tap', {'ad_format': format, 'placement': placement});

  static void rewardedClosed({
    required String placement,
    required bool rewarded,
  }) => _log('rewarded_close', {'placement': placement, 'rewarded': rewarded});

  /// Short, stable code for an [AdPolicy.blockReason] text (the texts are
  /// for logs and may change; reports group by these codes).
  static String reasonCode(String reason) {
    if (reason == 'ads removed') return 'premium';
    if (reason == 'adhan screen open') return 'adhan_screen';
    if (reason.startsWith('ads_global_on_off')) return 'rc_off';
    if (reason == 'not initialized') return 'not_ready';
    if (reason.startsWith('open count')) return 'min_opens';
    if (reason.startsWith('first ')) return 'free_hours';
    if (reason.contains('permission')) return 'no_permission';
    if (reason.contains('from a notification')) return 'from_notification';
    if (reason == 'comeback session') return 'comeback';
    if (reason.startsWith('within')) return 'quiet_prayer';
    if (reason == 'fullscreen daily cap') return 'daily_cap';
    if (reason == 'fullscreen cooldown') return 'cooldown';
    if (reason.endsWith(' gap')) return 'gap';
    if (reason.endsWith('cap or cooldown')) return 'placement_cap';
    return 'other';
  }

  static void _log(String name, Map<String, Object?> params) {
    try {
      AnalyticsService().trackEvent(name, params: params);
    } catch (_) {}
  }
}
