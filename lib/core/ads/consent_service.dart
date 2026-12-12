import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../services/analytics_service.dart';

/// GDPR consent with Google's UMP SDK (the message is set up in AdMob,
/// Privacy & messaging), passed on to Firebase as consent mode v2.
///
/// Outside the EEA, the UK and Switzerland the SDK answers "not required"
/// and nothing is shown. Inside, the form shows once over the splash, and
/// Settings offers a "Privacy choices" row to change the answer later.
///
/// Debug builds can act as if in the EEA (emulators are test devices):
///   flutter run --dart-define=CONSENT_DEBUG_EEA=true
class ConsentService {
  ConsentService._();

  static final ConsentService instance = ConsentService._();

  static const _channel = MethodChannel('com.noorquran.app/splash');
  static const _debugEea = bool.fromEnvironment('CONSENT_DEBUG_EEA');

  /// Whether Settings must offer the privacy options form.
  final ValueNotifier<bool> privacyOptionsRequired = ValueNotifier(false);

  Future<void>? _gathering;

  /// Ads may be requested now: consent was obtained in an earlier session,
  /// or is not required. False on the very first launch until [gather].
  Future<bool> canRequestAds() async {
    try {
      return await ConsentInformation.instance.canRequestAds();
    } catch (_) {
      return true;
    }
  }

  /// Updates the consent status and shows the form when the user must
  /// answer. Completes once the form is closed, or when the status could
  /// not be fetched within [timeout] (offline, slow network): the form is
  /// never cut short, only the network wait.
  Future<void> gather({Duration timeout = const Duration(seconds: 5)}) {
    return _gathering ??= _gather(
      timeout,
    ).whenComplete(() => _gathering = null);
  }

  Future<void> _gather(Duration timeout) async {
    try {
      final updated = Completer<bool>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(
          consentDebugSettings: kDebugMode && _debugEea
              ? ConsentDebugSettings(
                  debugGeography: DebugGeography.debugGeographyEea,
                )
              : null,
        ),
        () {
          if (!updated.isCompleted) updated.complete(true);
        },
        (error) {
          debugPrint('[Consent] update failed: ${error.message}');
          if (!updated.isCompleted) updated.complete(false);
        },
      );
      final ok = await updated.future.timeout(
        timeout,
        onTimeout: () {
          debugPrint('[Consent] no status in ${timeout.inSeconds}s');
          return false;
        },
      );
      if (ok) {
        final closed = Completer<void>();
        await ConsentForm.loadAndShowConsentFormIfRequired((formError) {
          if (formError != null) debugPrint('[Consent] ${formError.message}');
          if (!closed.isCompleted) closed.complete();
        });
        await closed.future;
      }
    } catch (e) {
      debugPrint('[Consent] gather failed: $e');
    }
    await _apply();
  }

  /// Shows the privacy options form (Settings row).
  Future<void> showPrivacyOptions() async {
    final done = Completer<void>();
    await ConsentForm.showPrivacyOptionsForm((formError) {
      if (formError != null) debugPrint('[Consent] ${formError.message}');
      if (!done.isCompleted) done.complete();
    });
    await done.future;
    AnalyticsService().trackButtonTap('settings', 'privacy_choices');
    await _apply();
  }

  /// Reads the current answer and passes it to Firebase; logs
  /// `consent_result` and the `consent_status` user property when the
  /// answer changed.
  Future<void> _apply() async {
    try {
      final info = ConsentInformation.instance;
      final status = await info.getConsentStatus();
      privacyOptionsRequired.value =
          await info.getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;

      var storage = true;
      var userData = true;
      var personalization = true;
      final tcf = await _tcf();
      if (tcf.gdprApplies == 1) {
        bool purpose(int n) =>
            tcf.purposes.length >= n && tcf.purposes[n - 1] == '1';
        storage = purpose(1);
        userData = purpose(1) && purpose(7);
        personalization = purpose(3) && purpose(4);
      }
      await FirebaseAnalytics.instance.setConsent(
        adStorageConsentGranted: storage,
        analyticsStorageConsentGranted: storage,
        adUserDataConsentGranted: userData,
        adPersonalizationSignalsConsentGranted: personalization,
      );

      final code = status == ConsentStatus.notRequired
          ? 'not_required'
          : status == ConsentStatus.obtained
          ? (personalization ? 'granted' : 'limited')
          : status.name;
      final box = await Hive.openBox('ua_events');
      if (box.get('consent_logged') == code) return;
      await box.put('consent_logged', code);
      await FirebaseAnalytics.instance.setUserProperty(
        name: 'consent_status',
        value: code,
      );
      await AnalyticsService().trackEvent(
        'consent_result',
        params: {
          'status': code,
          'gdpr_applies': tcf.gdprApplies == 1,
          'ad_storage': storage,
          'ads_personalized': personalization,
        },
      );
    } catch (e) {
      debugPrint('[Consent] apply failed: $e');
    }
  }

  Future<({int gdprApplies, String purposes})> _tcf() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return (gdprApplies: -1, purposes: '');
    }
    try {
      final map = await _channel.invokeMapMethod<String, Object?>('tcfConsent');
      return (
        gdprApplies: (map?['gdprApplies'] as int?) ?? -1,
        purposes: (map?['purposes'] as String?) ?? '',
      );
    } catch (_) {
      return (gdprApplies: -1, purposes: '');
    }
  }
}
