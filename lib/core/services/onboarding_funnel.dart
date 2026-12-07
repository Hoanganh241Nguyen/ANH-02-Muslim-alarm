import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'analytics_service.dart';

/// Install → main funnel, sent to Firebase so you can see how many new users
/// reach the main screen and at which step the others leave.
///
/// Each step is its own event, logged at most once per install, so a
/// Firebase funnel exploration counts users, not app opens:
///
///   first_open (automatic)
///   → funnel_splash_view        splash on screen
///   → funnel_splash_done        splash (and its ad wait) finished
///   → funnel_onboarding_start   onboarding opened
///   → funnel_ob_language_view   step 1 shown
///   → funnel_ob_language_done   language confirmed (param: language)
///   → funnel_ob_intro_view      step 2 shown
///   → funnel_ob_notif_view      step 3 shown
///   → funnel_ob_notif_result    allowed or skipped (params: granted, action)
///   → funnel_ob_setup_view      step 4 shown
///   → funnel_onboarding_done    finished (param: action = start | skip)
///   → funnel_main_reach         main screen shown for the first time
///
/// Every event carries `elapsed_s`, the seconds since the first splash.
/// The user property `onboarding_step` holds the last step reached
/// (splash, language, intro, notification, setup, main), so users who left
/// before main, and Android's automatic `app_remove`, can be split by step.
///
/// Users who finished onboarding before this tracking existed are left
/// out: the funnel only follows installs that started at the splash with
/// onboarding still ahead.
class OnboardingFunnel {
  OnboardingFunnel._();

  static const _boxName = 'onboarding_funnel';
  static const _startedAtKey = 'started_at';
  static const _trackedKey = 'tracked';

  static const steps = ['language', 'intro', 'notification', 'setup'];
  static const _stepEvents = [
    'funnel_ob_language_view',
    'funnel_ob_intro_view',
    'funnel_ob_notif_view',
    'funnel_ob_setup_view',
  ];

  static Future<Box> _box() => Hive.openBox(_boxName);

  /// Splash is on screen. Starts the funnel for a new install only.
  static Future<void> splashVisible({required bool onboardingDone}) async {
    final box = await _box();
    if (box.get(_trackedKey) == null) {
      // Decided once: track this install only if onboarding is still ahead.
      await box.put(_trackedKey, !onboardingDone);
      if (!onboardingDone) {
        await box.put(_startedAtKey, DateTime.now().millisecondsSinceEpoch);
      }
    }
    await _once('funnel_splash_view', step: 'splash');
  }

  static Future<void> splashDone() => _once('funnel_splash_done');

  static Future<void> onboardingStart() => _once('funnel_onboarding_start');

  /// Onboarding page [index] (0-3) is shown.
  static Future<void> stepView(int index) {
    if (index < 0 || index >= steps.length) return Future.value();
    return _once(_stepEvents[index], step: steps[index]);
  }

  static Future<void> languageDone(String language) =>
      _once('funnel_ob_language_done', params: {'language': language});

  /// The notification step was answered: [action] is `allow` (the system
  /// prompt was shown) or `later` (moved on without allowing).
  static Future<void> notificationResult({
    required bool granted,
    required String action,
  }) => _once(
    'funnel_ob_notif_result',
    params: {'granted': granted, 'action': action},
  );

  static Future<void> onboardingDone({required bool skipped}) => _once(
    'funnel_onboarding_done',
    params: {'action': skipped ? 'skip' : 'start'},
  );

  static Future<void> mainReached() => _once('funnel_main_reach', step: 'main');

  static Future<void> _once(
    String event, {
    String? step,
    Map<String, Object?> params = const {},
  }) async {
    try {
      final box = await _box();
      if (box.get(_trackedKey) != true) return;
      final key = 'sent_$event';
      if (box.get(key) == true) return;
      await box.put(key, true);

      final startedAt = box.get(_startedAtKey) as int?;
      final elapsed = startedAt == null
          ? null
          : (DateTime.now().millisecondsSinceEpoch - startedAt) ~/ 1000;
      await AnalyticsService().trackEvent(
        event,
        params: {...params, 'elapsed_s': elapsed},
      );
      if (step != null) {
        await FirebaseAnalytics.instance.setUserProperty(
          name: 'onboarding_step',
          value: step,
        );
      }
    } catch (e) {
      debugPrint('[funnel] $event not sent: $e');
    }
  }
}
