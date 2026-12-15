import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import '../constants/app_colors.dart';
import '../location/device_location_info.dart';
import 'analytics_service.dart';
import 'ua_events.dart';
import '../prayer_alarm/prayer_alarm_model.dart';
import '../prayer_alarm/prayer_alarm_schedule_policy.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static const MethodChannel _nativeAlarmChannel = MethodChannel(
    'com.h01.muslim_alarm/alarm',
  );
  static const String _m27DefaultNotificationSound = 'noti_default';
  static const String _m27DefaultPrayerSound = 'noti_adhan_al_afassi.mp3';
  bool _isInitialized = false;
  Function(String?)? _onNotificationTap;

  @pragma('vm:entry-point')
  static void notificationTapBackground(
    NotificationResponse notificationResponse,
  ) {
    // Xử lý logic nền nếu cần ở đây
  }

  /// Hiển thị thông báo ngay lập tức
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    await _notificationsPlugin.show(
      id,
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          'prayer_alarms_high_priority_v4',
          'Prayer Alarms',
          channelDescription: 'Immediate alerts',
          importance: Importance.max,
          priority: Priority.max,
          playSound: true,
          sound: const RawResourceAndroidNotificationSound(
            _m27DefaultNotificationSound,
          ),
          color: AppColors.emerald,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentSound: true,
          presentBanner: true,
          sound: 'noti_default.mp3',
        ),
      ),
      payload: payload,
    );
  }

  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  Future<String?> getLaunchPayload() async {
    final details = await _notificationsPlugin
        .getNotificationAppLaunchDetails();
    if (details != null && details.didNotificationLaunchApp) {
      return details.notificationResponse?.payload;
    }
    return null;
  }

  Future<void> init(Function(String?) onNotificationTap) async {
    _onNotificationTap = onNotificationTap;
    if (_isInitialized) return;

    tz.initializeTimeZones();
    await _configureLocalTimeZone();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        _onNotificationTap?.call(details.payload);
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    if (defaultTargetPlatform == TargetPlatform.android) {
      _nativeAlarmChannel.setMethodCallHandler((call) async {
        if (call.method == 'onNativeAlarm') {
          _onNotificationTap?.call(call.arguments as String?);
        } else if (call.method == 'onAlarmOpenTarget') {
          final args = call.arguments;
          if (args is Map) onAlarmOpenTarget?.call(args);
        }
      });
    }

    final androidPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      // Create notification channels
      await _createNotificationChannels(androidPlugin);
    }

    _isInitialized = true;
  }

  /// Initializes the plugin if needed without replacing the tap handler the
  /// app registered through [init].
  Future<void> ensureInitialized() async {
    if (_isInitialized) return;
    await init(_onNotificationTap ?? (_) {});
  }

  /// `tz.local` defaults to UTC; repeating reminders need the device zone so
  /// they fire at the local wall-clock time.
  Future<void> _configureLocalTimeZone() async {
    final zoneId = await DeviceLocationInfo.timeZoneId();
    if (zoneId != null) {
      try {
        tz.setLocalLocation(tz.getLocation(zoneId));
        return;
      } catch (_) {
        // Unknown id: fall back to matching the current offset.
      }
    }
    final offset = DateTime.now().timeZoneOffset.inMilliseconds;
    final nowUtc = DateTime.now().millisecondsSinceEpoch;
    for (final location in tz.timeZoneDatabase.locations.values) {
      if (location.timeZone(nowUtc).offset == offset) {
        tz.setLocalLocation(location);
        return;
      }
    }
  }

  /// Repeats every day at the wall-clock time of [firstFireAt] (or every
  /// week on its weekday with [weekly]). Tapping it just opens the app (no
  /// payload, so it never opens the prayer alarm).
  Future<void> scheduleDailyReminder({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime firstFireAt,
    required NotificationDetails details,
    bool weekly = false,
  }) async {
    await ensureInitialized();
    Future<void> schedule(AndroidScheduleMode mode) {
      return _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        firstFireAt,
        details,
        androidScheduleMode: mode,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: weekly
            ? DateTimeComponents.dayOfWeekAndTime
            : DateTimeComponents.time,
      );
    }

    try {
      await schedule(AndroidScheduleMode.exactAllowWhileIdle);
    } on PlatformException catch (e) {
      // Exact alarms not granted: a few minutes late is fine for a reminder.
      debugPrint('Exact daily reminder refused (${e.code}); using inexact');
      await schedule(AndroidScheduleMode.inexactAllowWhileIdle);
    }
    debugPrint('Scheduled daily reminder "$title" from $firstFireAt');
  }

  /// A one-off reminder at [at] (no repeat). Tapping it opens the app.
  Future<void> scheduleOnce({
    required int id,
    required String title,
    required String body,
    required DateTime at,
    required NotificationDetails details,
  }) async {
    await ensureInitialized();
    final when = tz.TZDateTime.from(at, tz.local);
    Future<void> schedule(AndroidScheduleMode mode) {
      return _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        when,
        details,
        androidScheduleMode: mode,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    }

    try {
      await schedule(AndroidScheduleMode.exactAllowWhileIdle);
    } on PlatformException catch (e) {
      debugPrint('Exact reminder refused (${e.code}); using inexact');
      await schedule(AndroidScheduleMode.inexactAllowWhileIdle);
    }
  }

  Future<void> _createNotificationChannels(
    AndroidFlutterLocalNotificationsPlugin androidPlugin,
  ) async {
    await androidPlugin.createNotificationChannel(
      const AndroidNotificationChannel(
        'm27_prayer_channel',
        'Prayer Alarms',
        description: 'Notifications for prayer times',
        importance: Importance.max,
        playSound: true,
        sound: RawResourceAndroidNotificationSound(
          _m27DefaultNotificationSound,
        ),
        enableVibration: true,
        enableLights: true,
      ),
    );
  }

  /// Whether the app may post notifications.
  Future<bool> areNotificationsEnabled() async {
    final androidPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      return await androidPlugin.areNotificationsEnabled() ?? false;
    }
    final iosPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosPlugin != null) {
      return (await iosPlugin.checkPermissions())?.isEnabled ?? false;
    }
    return false;
  }

  static Future<bool?>? _asking;

  /// Runs [ask] (a system permission dialog), or waits for the answer to the
  /// one already open: Android refuses a second one
  /// (permissionRequestInProgress), e.g. on a double tap. Null when there is
  /// no answer, as when the dialog belongs to another screen of the app.
  @visibleForTesting
  static Future<bool?> askOnce(Future<bool?> Function() ask) async {
    final open = _asking;
    if (open != null) return open;
    final answer = Completer<bool?>();
    _asking = answer.future;
    bool? granted;
    try {
      granted = await ask();
    } on PlatformException catch (e) {
      debugPrint('Notification permission not asked: ${e.code}');
    } finally {
      _asking = null;
      answer.complete(granted);
    }
    return granted;
  }

  /// Asks for the notification permission, then (with
  /// [includeAlarmSettings]) for exact alarms, one screen at a time: each
  /// system screen opens only after the user came back from the previous
  /// one. Showing the adhan over other apps / full screen is asked
  /// separately, with an explanation ([requestAlarmDisplayPermissions]).
  Future<void> requestPermissions({bool includeAlarmSettings = false}) async {
    AnalyticsService().trackEvent(
      'notification_permission_request',
      params: {'include_alarm_settings': includeAlarmSettings},
    );
    final androidPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      final granted =
          await askOnce(androidPlugin.requestNotificationsPermission) ??
          await areNotificationsEnabled();
      unawaited(
        UaEvents.instance.notificationPermission(
          granted: granted,
          source: includeAlarmSettings ? 'with_alarms' : 'notifications',
        ),
      );
      // Someone who just said no to notifications is not sent on to a
      // system settings page.
      if (includeAlarmSettings && granted && !await canScheduleExactAlarms()) {
        await openSettingsAndWait(
          () => _nativeAlarmChannel.invokeMethod<bool>(
            'requestExactAlarmPermission',
          ),
        );
      }
    }

    final iosPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosPlugin != null) {
      await iosPlugin.requestPermissions(alert: true, badge: true, sound: true);
    }
  }

  Future<bool> canScheduleExactAlarms() async {
    try {
      return await _nativeAlarmChannel.invokeMethod<bool>(
            'checkExactAlarmPermission',
          ) ??
          true;
    } catch (_) {
      return true;
    }
  }

  Future<bool> canUseFullScreenIntent() async {
    try {
      return await _nativeAlarmChannel.invokeMethod<bool>(
            'checkFullScreenIntentPermission',
          ) ??
          true;
    } catch (_) {
      return true;
    }
  }

  Future<bool> canDrawOverlays() async {
    try {
      return await _nativeAlarmChannel.invokeMethod<bool>(
            'checkOverlayPermission',
          ) ??
          true;
    } catch (_) {
      return true;
    }
  }

  /// Whether the adhan screen still cannot show full screen on a locked
  /// phone or over other apps.
  Future<bool> needsAlarmDisplayPermissions() async =>
      !await canUseFullScreenIntent() || !await canDrawOverlays();

  /// Full-screen alarm, then "display over other apps", one at a time.
  Future<void> requestAlarmDisplayPermissions() async {
    AnalyticsService().trackEvent('alarm_display_permission_request');
    if (!await canUseFullScreenIntent()) await openFullScreenSettings();
    if (!await canDrawOverlays()) await openOverlaySettings();
  }

  Future<void> openFullScreenSettings() => openSettingsAndWait(
    () =>
        _nativeAlarmChannel.invokeMethod<bool>('openFullScreenIntentSettings'),
  );

  Future<void> openOverlaySettings() => openSettingsAndWait(
    () => _nativeAlarmChannel.invokeMethod<bool>('openOverlaySettings'),
  );

  /// Runs [open] (which starts a system screen) and completes once the user
  /// is back in the app, so the next screen never stacks on this one. If no
  /// screen opened, it does not wait.
  static Future<void> openSettingsAndWait(
    Future<Object?> Function() open, {
    Duration timeout = const Duration(minutes: 3),
  }) async {
    final back = Completer<void>();
    var left = false;
    final listener = AppLifecycleListener(
      onHide: () => left = true,
      onPause: () => left = true,
      onResume: () {
        if (left && !back.isCompleted) back.complete();
      },
    );
    try {
      await open();
      for (var i = 0; i < 15 && !left; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      if (!left) return;
      await back.future.timeout(timeout, onTimeout: () {});
      // Let the app settle before anything else asks.
      await Future<void>.delayed(const Duration(milliseconds: 400));
    } catch (e) {
      debugPrint('Could not open settings: $e');
    } finally {
      listener.dispose();
    }
  }

  // One `prayer_alarms_scheduled` per scheduling run instead of one event
  // per alarm (several days x 5 prayers on every reschedule).
  int _batchCount = 0;
  int _batchVibrate = 0;
  int? _batchNextSeconds;
  Timer? _batchTimer;

  void _noteScheduled(DateTime at, {required bool vibrateOnly}) {
    _batchCount++;
    if (vibrateOnly) _batchVibrate++;
    final seconds = at.difference(DateTime.now()).inSeconds;
    final next = _batchNextSeconds;
    if (next == null || seconds < next) _batchNextSeconds = seconds;
    _batchTimer?.cancel();
    _batchTimer = Timer(const Duration(seconds: 3), () {
      AnalyticsService().trackEvent(
        'prayer_alarms_scheduled',
        params: {
          'count': _batchCount,
          'vibrate_count': _batchVibrate,
          'next_in_s': _batchNextSeconds,
        },
      );
      _batchCount = 0;
      _batchVibrate = 0;
      _batchNextSeconds = null;
    });
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    // The user set this prayer to vibrate: vibrate without the athan.
    bool vibrateOnly = false,
    // False: no vibration, with or without the athan.
    bool vibrate = true,
    // The sound chosen for this prayer (see AdhanSound); null for the default.
    String? soundAsset,
    // The native alarm's texts in the app's language (Android). Null keeps
    // native's fallback.
    String? prayerNameLocalized,
    String? alarmTitle,
    String? dismissLabel,
    String? snoozeLabel,
    String? vibrateLabel,
    String? quote,
  }) async {
    if (!_isInitialized) {
      await init((_) {});
    }

    if (!PrayerAlarmSchedulePolicy.isSchedulable(
      scheduledDate,
      DateTime.now(),
    )) {
      return;
    }

    final prayerName = payload ?? title;
    final sound = soundAsset ?? _m27DefaultPrayerSound;
    final alarmPayload = _alarmPayload(
      id: id,
      prayerName: prayerName,
      scheduledDate: scheduledDate,
      soundAsset: sound,
    );
    _noteScheduled(scheduledDate, vibrateOnly: vibrateOnly);

    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        await _nativeAlarmChannel.invokeMethod<bool>('scheduleNativeAlarm', {
          'id': id,
          'title': title,
          'body': body,
          'payload': prayerName,
          'prayerName': prayerName,
          'soundAsset': sound,
          'triggerAtMillis': scheduledDate.millisecondsSinceEpoch,
          'prayerNameLocalized':
              prayerNameLocalized ?? PrayerAlarmModel.localizedName(prayerName),
          'vibrateOnly': vibrateOnly,
          'vibrate': vibrate,
          'alarmTitle': ?alarmTitle,
          'dismissLabel': ?dismissLabel,
          'snoozeLabel': ?snoozeLabel,
          'vibrateLabel': ?vibrateLabel,
          'quote': ?quote,
        });
        debugPrint('Scheduled native prayer alarm "$title" at $scheduledDate');
      } on MissingPluginException {
        // No activity attached to this engine right now; alarms already set
        // natively stay, and the next app start schedules the rest.
        debugPrint('Native alarm channel not attached; "$title" skipped');
      } on PlatformException catch (e) {
        debugPrint('Failed to schedule native alarm "$title": $e');
      }
      return;
    }

    try {
      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.from(scheduledDate, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'm27_prayer_channel',
            'Prayer Alarms',
            channelDescription: 'Full-screen alerts for prayer times',
            importance: Importance.max,
            priority: Priority.max,
            fullScreenIntent: true,
            category: AndroidNotificationCategory.alarm,
            audioAttributesUsage: AudioAttributesUsage.alarm,
            playSound: true,
            sound: const RawResourceAndroidNotificationSound(
              _m27DefaultNotificationSound,
            ),
            visibility: NotificationVisibility.public,
            color: AppColors.emerald,
            ongoing: true,
            styleInformation: const BigTextStyleInformation(''),
            ticker: 'Prayer Time: $title',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentSound: !vibrateOnly,
            presentBanner: true,
            sound: vibrateOnly ? null : _m27DefaultPrayerSound,
            interruptionLevel: InterruptionLevel.critical,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: alarmPayload,
      );
      debugPrint('Scheduled prayer notification "$title" at $scheduledDate');
    } catch (e, stackTrace) {
      debugPrint('Failed to schedule prayer notification "$title": $e');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// Removes the alarm scheduled under [id] (the user turned that prayer off).
  /// Hands Android months of athan times ([AdhanPlan]), from which it keeps
  /// setting alarms while the app is not opened.
  Future<void> saveAdhanPlan(String Function(String soundAsset) build) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _nativeAlarmChannel.invokeMethod<bool>('saveAdhanPlan', {
        'plan': build(_m27DefaultPrayerSound),
      });
    } catch (e) {
      // No activity attached to this engine, or no times for this place: the
      // plan saved before stays.
      debugPrint('Could not save the athan plan: $e');
    }
  }

  Future<void> cancelPrayerAlarm(int id) async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        await _nativeAlarmChannel.invokeMethod<bool>('cancelNativeAlarm', {
          'id': id,
        });
      } else {
        await _notificationsPlugin.cancel(id);
      }
    } catch (e) {
      debugPrint('Failed to cancel prayer alarm $id: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }

  /// A button of the athan screen (alarm engine) opened the app on a tool
  /// while the app was running: {target, prayerName, scheduledTime}.
  static void Function(Map<dynamic, dynamic> target)? onAlarmOpenTarget;

  Future<String?> getNativeLaunchPayload() async {
    if (defaultTargetPlatform != TargetPlatform.android) return null;
    try {
      return await _nativeAlarmChannel.invokeMethod<String>(
        'getInitialAlarmPayload',
      );
    } on MissingPluginException {
      // Engine chưa gắn PrayerAlarmBridge (vd. mở từ activity/engine khác).
      return null;
    } on PlatformException {
      return null;
    }
  }

  String _alarmPayload({
    required int id,
    required String prayerName,
    required DateTime scheduledDate,
    required String soundAsset,
  }) {
    return jsonEncode({
      'id': id,
      'prayerName': prayerName,
      'prayerNameLocalized': PrayerAlarmModel.localizedName(prayerName),
      'prayerTime': scheduledDate.toIso8601String(),
      'soundAsset': soundAsset,
      'quote': 'Take a pause from your work and make time for Allah.',
      'snoozeMinutes': 10,
    });
  }
}
