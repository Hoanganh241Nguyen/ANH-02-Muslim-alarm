import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/home/presentation/widgets/home_daily_toolkit.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../language/generated/app_localizations.dart';
import '../ads/ad_policy.dart';
import '../ads/ads_service.dart';
import '../constants/app_colors.dart';
import '../prayer_alarm/alarm_launch_gate.dart';
import '../prayer_alarm/prayer_alarm_screen.dart';
import '../update/app_update_prompt.dart';
import 'analytics_service.dart';
import 'push_message.dart';

/// Messages sent from the Firebase console (new version, come back, special
/// days; docs/push_notifications.md). Prayer alarms and the daily reminders
/// are local notifications and never go through here.
///
/// In the background Android shows the message itself, on [channelId] (the
/// default channel in AndroidManifest.xml); while the app is open this shows
/// it. Android only: the iOS project has no Firebase setup.
class PushService {
  PushService._();

  static final PushService instance = PushService._();

  /// Its own channel, so a user can silence these and keep the adhan. Same
  /// id as in AndroidManifest.xml.
  static const channelId = 'app_news';

  /// Clear of the ids in IslamicRemindersService; the newest one replaces
  /// the one before.
  static const _notificationId = 8900;

  /// Hive keys in the onboarding box. Missing means on.
  static const enabledKey = 'push_news_enabled';
  static const _tokenDeletedKey = 'push_token_deleted';

  static bool isEnabledIn(Box box) =>
      box.get(enabledKey, defaultValue: true) == true;

  GlobalKey<NavigatorState>? _navigatorKey;
  bool _started = false;
  String? _lastOpenedId;
  Future<void> _registration = Future.value();

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Starts listening; a message that launched the app opens what it asks
  /// for once the splash is done. Never asks for the notification
  /// permission: onboarding and Settings do.
  Future<void> init(GlobalKey<NavigatorState> navigatorKey) async {
    _navigatorKey = navigatorKey;
    if (!_supported || _started) return;
    _started = true;
    try {
      final messaging = FirebaseMessaging.instance;
      FirebaseMessaging.onMessage.listen(_onForeground);
      FirebaseMessaging.onMessageOpenedApp.listen(
        (m) => open(_parse(m), warm: true),
      );
      final launch = await messaging.getInitialMessage();
      if (launch != null) open(_parse(launch), warm: false);

      final box = await Hive.openBox(OnboardingGate.boxName);
      box.listenable(keys: const ['language']).addListener(() {
        unawaited(_syncLanguage(box));
      });
      await _syncLanguage(box);
      await _syncRegistration(box);
      if (kDebugMode && isEnabledIn(box)) {
        // For "Send test message" in the Firebase console.
        debugPrint('[Push] token: ${await messaging.getToken()}');
      }
    } catch (e) {
      // No Play services, or offline at the first start: the app works
      // without pushes, and the next start tries again.
      debugPrint('[Push] unavailable: $e');
    }
  }

  static PushMessage _parse(RemoteMessage m) =>
      PushMessage.fromData(m.data, id: m.messageId);

  /// The Settings switch. Console campaigns reach every registered install,
  /// so off means this one gives up its registration.
  Future<void> setEnabled(bool enabled) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(enabledKey, enabled);
    await _syncRegistration(box);
  }

  /// One at a time: quick taps on the switch must end in its last position.
  Future<void> _syncRegistration(Box box) => _registration = _registration
      .then((_) async {
        if (!_supported) return;
        final messaging = FirebaseMessaging.instance;
        if (isEnabledIn(box)) {
          // Off only after this switch was: registered by default.
          if (messaging.isAutoInitEnabled) return;
          await box.put(_tokenDeletedKey, false);
          await messaging.setAutoInitEnabled(true);
          await messaging.getToken();
        } else if (box.get(_tokenDeletedKey) != true) {
          await messaging.setAutoInitEnabled(false);
          await messaging.deleteToken();
          await box.put(_tokenDeletedKey, true);
        }
      })
      .catchError((Object e) {
        // Offline: done at the next start.
        debugPrint('[Push] registration not changed: $e');
      });

  /// The language picked in the app (it may differ from the phone's), to
  /// target campaigns by, and the channel's name in that language.
  Future<void> _syncLanguage(Box box) async {
    try {
      final l10n = _l10n(box);
      await FirebaseAnalytics.instance.setUserProperty(
        name: 'app_language',
        value: l10n.localeName,
      );
      await FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(
            AndroidNotificationChannel(
              channelId,
              l10n.appNewsSetting,
              description: l10n.appNewsSettingSubtitle,
            ),
          );
    } catch (e) {
      debugPrint('[Push] language not set: $e');
    }
  }

  static AppLocalizations _l10n(Box box) {
    final locale = Locale(
      box.get('language', defaultValue: 'en') as String? ?? 'en',
    );
    return lookupAppLocalizations(
      AppLocalizations.delegate.isSupported(locale)
          ? locale
          : const Locale('en'),
    );
  }

  /// A message while the app is open: Android leaves showing it to the app.
  Future<void> _onForeground(RemoteMessage message) async {
    try {
      final content = message.notification;
      final box = await Hive.openBox(OnboardingGate.boxName);
      if (content == null || !isEnabledIn(box)) return;
      // Never over the adhan; and no "new version" to one who has it.
      if (PrayerAlarmScreen.openCount > 0) return;
      final push = _parse(message);
      if (push.isUpdate && AppUpdatePrompt.isUpToDate) return;
      final l10n = _l10n(box);
      await FlutterLocalNotificationsPlugin().show(
        _notificationId,
        content.title,
        content.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            l10n.appNewsSetting,
            channelDescription: l10n.appNewsSettingSubtitle,
            icon: '@drawable/ic_stat_prayer',
            color: AppColors.emerald,
            styleInformation: BigTextStyleInformation(content.body ?? ''),
          ),
        ),
        payload: push.toPayload(),
      );
      unawaited(_track('push_foreground', push));
    } catch (e) {
      debugPrint('[Push] not shown: $e');
    }
  }

  /// A tap on a notification the app showed: true when [payload] is a push
  /// (and is now handled), false for a prayer alarm.
  bool handleTap(String payload) {
    final push = PushMessage.fromPayload(payload);
    if (push == null) return false;
    open(push, warm: true);
    return true;
  }

  /// Opens what [push] asks for, once the splash is done. [warm]: the app
  /// was already running.
  ///
  /// Unlike a prayer notification this is a normal session for ads (no
  /// [AdPolicy.markOpenedFromNotification]): the user came to use the app.
  void open(PushMessage push, {required bool warm}) {
    // A cold start can report the same tap twice.
    if (push.id != null && push.id == _lastOpenedId) return;
    _lastOpenedId = push.id;
    unawaited(_track('push_open', push));

    if (push.isUpdate) {
      // Already updated since it was sent: nothing left to do.
      if (AppUpdatePrompt.isUpToDate) return;
      // Google Play opens by itself: no update dialog behind it, and no app
      // open ad in its way.
      AppUpdatePrompt.skipThisSession();
      if (warm) AdPolicy.instance.skipNextAppOpen = true;
      AlarmLaunchGate.instance.runAfterSplash(
        () => unawaited(_afterAd(AppUpdatePrompt.openStore)),
      );
    } else if (push.isTool) {
      AlarmLaunchGate.instance.runAfterSplash(
        () => unawaited(_openTool(push.open!)),
      );
    }
  }

  /// Runs [action] once no full screen ad covers the app (the interstitial
  /// after the splash).
  static Future<void> _afterAd(Future<void> Function() action) async {
    final showing = AdsService.instance.fullScreenShowing;
    if (showing.value) {
      final closed = Completer<void>();
      void onChange() {
        if (!showing.value && !closed.isCompleted) closed.complete();
      }

      showing.addListener(onChange);
      await closed.future;
      showing.removeListener(onChange);
    }
    await action();
  }

  Future<void> _openTool(String tool) async {
    // Until onboarding is done there is no Home to open a tool from.
    final box = await Hive.openBox(OnboardingGate.boxName);
    if (box.get(OnboardingGate.completedKey) != true) return;
    if (PrayerAlarmScreen.openCount > 0) return;
    final context = _navigatorKey?.currentContext;
    if (context == null || !context.mounted) return;
    HomeDailyToolkit.openTool(context, tool);
  }

  static Future<void> _track(String event, PushMessage push) =>
      AnalyticsService().trackEvent(
        event,
        params: {
          'target': push.open ?? 'app',
          if (push.campaign != null) 'campaign': push.campaign,
        },
      );
}
