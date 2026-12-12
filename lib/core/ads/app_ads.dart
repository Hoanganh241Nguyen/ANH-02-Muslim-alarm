import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../injection_container.dart';
import '../services/remote_config_service.dart';
import 'ad_policy.dart';
import 'ads_service.dart';

class AppAds extends StatefulWidget {
  const AppAds({super.key, required this.child});

  final Widget child;

  @override
  State<AppAds> createState() => _AppAdsState();
}

class _AppAdsState extends State<AppAds> with WidgetsBindingObserver {
  // Quick trips out of the app (permission dialogs, the location accuracy
  // prompt, system alarm settings) are part of using the app, not a return
  // to it, so they should not trigger an app open ad. On Android
  // MainActivity reports those exactly; elsewhere a return counts only
  // after [_minBackgroundDuration] away.
  static const _minBackgroundDuration =
      RemoteConfigService.appOpenMinBackground;

  // A tap on a prayer notification resumes the app before the plugin
  // reports the tap. On Android MainActivity knows at once (the intent comes
  // before onResume); elsewhere wait this long so the session is marked
  // first (R3).
  static const _notificationTapDelay = Duration(milliseconds: 800);

  static const _activityChannel = MethodChannel('com.noorquran.app/splash');

  DateTime? _pausedAt;

  // The app went to the background because a full screen ad (shown by the
  // app itself) covered it; closing that ad is not a return.
  bool _pausedUnderAd = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _pausedAt = DateTime.now();
      _pausedUnderAd = AdsService.instance.fullScreenShowing.value;
      // Leaving the app ends a session opened from a notification.
      AdPolicy.instance.clearNotificationSession();
      // Have an app open ad ready for when the user comes back.
      AdsService.instance.prepareAppOpen();
    }

    // Only a return after a pause counts (the launch itself never set
    // _pausedAt). There used to be a "skip the first resume" flag, but the
    // launch may not report a resume at all, so it swallowed the first real
    // return and no app open ad showed then.
    if (state == AppLifecycleState.resumed) {
      AdPolicy.instance.onResume();
      final pausedAt = _pausedAt;
      _pausedAt = null;
      if (pausedAt == null) return;
      if (_pausedUnderAd || AdsService.instance.fullScreenShowing.value) {
        _pausedUnderAd = false;
        debugPrint('[Ads] App open skipped: back from a full screen ad');
        return;
      }
      _onReturn(DateTime.now().difference(pausedAt));
    }
  }

  /// The app is back after [away] in the background: shows the app open ad
  /// unless the return came from a notification or alarm tap, or from a
  /// screen the app opened itself (settings, share sheet, billing, an ad).
  Future<void> _onReturn(Duration away) async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        // MainActivity knows both at once: the intent comes before
        // onResume, and it saw any activity the app started.
        final fromNotification =
            await _activityChannel.invokeMethod<bool>(
              'resumedFromNotification',
            ) ??
            false;
        final fromOwnScreen =
            await _activityChannel.invokeMethod<bool>(
              'returnedFromOwnActivity',
            ) ??
            false;
        if (AdPolicy.instance.skipNextAppOpen) {
          AdPolicy.instance.skipNextAppOpen = false;
          debugPrint('[Ads] App open skipped: on the way to the store');
          return;
        }
        if (fromNotification) {
          AdPolicy.instance.markOpenedFromNotification();
          // R3 is a Remote Config switch (off by default since 2026-12-10).
          if (sl<RemoteConfigService>().fullscreenSkipFromNotification) {
            debugPrint('[Ads] App open skipped: resumed from a notification');
            return;
          }
        }
        if (fromOwnScreen) {
          debugPrint(
            '[Ads] App open skipped: back from a screen the app opened',
          );
          return;
        }
        // The user left and came back on their own: no minimum time away.
        await AdsService.instance.showAppOpenIfAvailable();
        return;
      } on MissingPluginException {
        // Fall through to the time based check.
      } on PlatformException {
        // Fall through to the time based check.
      }
    }
    // Without that knowledge, quick trips out of the app (permission
    // dialogs, system settings) are told apart by time away.
    if (away < _minBackgroundDuration) {
      debugPrint(
        '[Ads] App open skipped: away ${away.inSeconds}s '
        '< ${_minBackgroundDuration.inSeconds}s',
      );
      return;
    }
    await Future<void>.delayed(_notificationTapDelay);
    await AdsService.instance.showAppOpenIfAvailable();
  }

  @override
  Widget build(BuildContext context) => widget.child;

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
