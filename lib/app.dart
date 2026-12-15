import 'dart:async';
import 'core/ads/ads_service.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/ads/ad_policy.dart';
import 'core/prayer_alarm/prayer_alarm_model.dart';
import 'core/prayer_alarm/prayer_alarm_screen.dart';
import 'core/services/daily_goal_reminder_service.dart';
import 'core/services/islamic_reminders_service.dart';
import 'core/services/in_app_prayer_scheduler.dart';
import 'core/services/notification_service.dart';
import 'core/services/push_service.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/points_gain_toast.dart';
import 'features/home/presentation/pages/prayer_alarm_page.dart';
import 'core/prayer_alarm/alarm_launch_gate.dart';
import 'core/prayer_alarm/alarm_open_target.dart';
import 'core/prayer_alarm/prayer_alarm_method_channel.dart';
import 'core/navigation/app_route_observer.dart';
import 'features/onboarding/presentation/pages/onboarding_gate.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'language/app_localizations_delegates.dart';
import 'language/generated/app_localizations.dart';

ThemeMode _themeModeFromBox(Box? box) {
  // TEMP: the Dark mode toggle is hidden in Settings, so the app is forced to
  // dark mode. Restore the line below together with the toggle to bring back
  // light mode.
  // return box?.get('theme') == 'light' ? ThemeMode.light : ThemeMode.dark;
  return ThemeMode.dark;
}

/// Status bar icons that stand out on the theme: white on dark. Screens with
/// an AppBar or their own AnnotatedRegion still choose theirs.
Widget _statusBarIcons(BuildContext context, Widget? child) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  return AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
      statusBarBrightness: dark ? Brightness.dark : Brightness.light, // iOS
    ),
    child: child ?? const SizedBox.shrink(),
  );
}

class PrayerAlarmApp extends StatelessWidget {
  const PrayerAlarmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Box>(
      future: Hive.openBox(OnboardingGate.boxName),
      builder: (context, snapshot) {
        final box = snapshot.data;
        return MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: _localeFromBox(box),
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeModeFromBox(box),
          builder: _statusBarIcons,
          // Only the alarm route itself. Flutter would otherwise also build
          // "/" under it: a second alarm screen (id 9900) that starts its own
          // athan and is still ringing after the real one is closed.
          onGenerateInitialRoutes: (name) => [
            _alarmRoute(RouteSettings(name: name)),
          ],
          onGenerateRoute: _alarmRoute,
        );
      },
    );
  }

  Route<void> _alarmRoute(RouteSettings settings) {
    if (!(settings.name ?? '').startsWith('/prayer-alarm')) {
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => const Scaffold(backgroundColor: Colors.black),
      );
    }
    return MaterialPageRoute(
      settings: settings,
      builder: (context) =>
          PrayerAlarmScreen(alarm: _alarmFromRoute(context, settings)),
    );
  }

  PrayerAlarmModel _alarmFromRoute(
    BuildContext context,
    RouteSettings settings,
  ) {
    final uri = Uri.parse(settings.name ?? '');
    final query = uri.queryParameters;
    final prayerName = query['prayerName'] ?? 'Prayer';
    return PrayerAlarmModel(
      id: int.tryParse(query['id'] ?? '') ?? 9900,
      prayerName: prayerName,
      prayerNameLocalized:
          query['prayerNameLocalized'] ??
          AppLocalizations.of(context).prayerTimeArrived(prayerName),
      scheduledTime: DateTime.fromMillisecondsSinceEpoch(
        int.tryParse(query['scheduledTime'] ?? '') ??
            DateTime.now().millisecondsSinceEpoch,
      ),
      quote:
          query['quote'] ??
          AppLocalizations.of(context).prayerAlarmDefaultQuote,
      soundAsset: query['soundAsset'] ?? 'noti_adhan_al_afassi.mp3',
      snoozeMinutes: int.tryParse(query['snoozeMinutes'] ?? '') ?? 10,
      // Hides "Vibrate only" on an athan that is already vibrate only.
      vibrateOnly: query['vibrateOnly'] == 'true',
      vibrate: query['vibrate'] != 'false',
    );
  }

  Locale? _localeFromBox(Box? box) {
    final language =
        box?.get('language', defaultValue: 'en') as String? ?? 'en';
    return AppLocalizations.supportedLocales.any(
          (locale) => locale.languageCode == language,
        )
        ? Locale(language)
        : const Locale('en');
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late final Future<Box> _onboardingBoxFuture;

  @override
  void initState() {
    super.initState();
    _onboardingBoxFuture = Hive.openBox(OnboardingGate.boxName);
    InAppPrayerScheduler.instance.registerNavigator(_navigatorKey);
    AdsService.instance.navigatorKey = _navigatorKey;
    // Buttons of the athan screen: inside the app, and from the alarm engine
    // while the app runs (cold starts take it in _handleNotificationLaunch).
    PrayerAlarmScreen.onOpenTarget = (target, alarm) =>
        AlarmOpenTarget.open(_navigatorKey, target, alarm.prayerName);
    NotificationService.onAlarmOpenTarget = (args) {
      final target = args['target'];
      if (target is String) {
        AlarmOpenTarget.open(
          _navigatorKey,
          target,
          args['prayerName'] as String?,
          at: _timeOf(args),
        );
      }
    };
    _handleNotificationLaunch();
  }

  Future<void> _handleNotificationLaunch() async {
    await NotificationService().init((payload) {
      if (payload != null) {
        _navigateToAlarm(payload);
      }
    });
    unawaited(PushService.instance.init(_navigatorKey));
    // Re-arm the daily reading reminder (picks up language/time changes).
    unawaited(DailyGoalReminderService.instance.syncFromStorage());
    unawaited(IslamicRemindersService.instance.syncFromStorage());

    NotificationAppLaunchDetails? notificationAppLaunchDetails;
    try {
      notificationAppLaunchDetails = await FlutterLocalNotificationsPlugin()
          .getNotificationAppLaunchDetails();
    } on MissingPluginException {
      notificationAppLaunchDetails = null;
    }

    if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
      final String? payload =
          notificationAppLaunchDetails?.notificationResponse?.payload;
      if (payload != null) {
        _checkAndNavigate(payload);
      }
    }

    final nativeAlarmPayload = await NotificationService()
        .getNativeLaunchPayload();
    if (nativeAlarmPayload != null) {
      _checkAndNavigate(nativeAlarmPayload);
    }

    final openTarget = await PrayerAlarmMethodChannel().takeOpenTarget();
    final target = openTarget?['target'];
    if (target is String) {
      AlarmOpenTarget.open(
        _navigatorKey,
        target,
        openTarget?['prayerName'] as String?,
        at: _timeOf(openTarget),
      );
    }
  }

  /// The prayer's time in what native sent with an open target.
  static DateTime? _timeOf(Map<dynamic, dynamic>? target) {
    final at = target?['scheduledTime'];
    return at is int && at > 0 ? DateTime.fromMillisecondsSinceEpoch(at) : null;
  }

  void _checkAndNavigate(String payload) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_navigatorKey.currentState != null) {
        _navigateToAlarm(payload);
      } else {
        Future.delayed(
          const Duration(milliseconds: 100),
          () => _checkAndNavigate(payload),
        );
      }
    });
  }

  String? _lastAlarmPayload;
  DateTime? _lastAlarmAt;

  void _navigateToAlarm(String payload) {
    // A push shown while the app was open, not an alarm.
    if (PushService.instance.handleTap(payload)) return;
    // Opened from a prayer notification or alarm: no app open or
    // interstitial ad in this session (docs/ads_plan.md R3).
    AdPolicy.instance.markOpenedFromNotification();
    // A cold start delivers the same alarm through more than one path (the
    // native launch intent and the plugin's launch details): open it once.
    final now = DateTime.now();
    if (payload == _lastAlarmPayload &&
        _lastAlarmAt != null &&
        now.difference(_lastAlarmAt!) < const Duration(seconds: 5)) {
      return;
    }
    _lastAlarmPayload = payload;
    _lastAlarmAt = now;
    AlarmLaunchGate.instance.runAfterSplash(() => _pushAlarm(payload));
  }

  void _pushAlarm(String payload) {
    final navigatorContext = _navigatorKey.currentContext;
    if (navigatorContext == null) {
      Future.delayed(
        const Duration(milliseconds: 100),
        () => _pushAlarm(payload),
      );
      return;
    }
    final alarm = _alarmFromPayload(navigatorContext, payload);
    _navigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: const RouteSettings(
          name: InAppPrayerScheduler.alarmRouteName,
        ),
        builder: (context) => PrayerAlarmPage(
          id: alarm.id,
          prayerName: alarm.prayerName,
          scheduledTime: alarm.scheduledTime,
          quote: alarm.quote,
          soundAsset: alarm.soundAsset,
        ),
      ),
    );
  }

  PrayerAlarmModel _alarmFromPayload(BuildContext context, String payload) {
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map<String, dynamic>) {
        final prayerName =
            decoded['prayerName'] as String? ??
            decoded['payload'] as String? ??
            'Prayer';
        final prayerTimeValue = decoded['prayerTime'];
        final prayerTime = prayerTimeValue is num
            ? DateTime.fromMillisecondsSinceEpoch(prayerTimeValue.toInt())
            : DateTime.tryParse(prayerTimeValue as String? ?? '');
        return PrayerAlarmModel(
          id: (decoded['id'] as num?)?.toInt() ?? 9900,
          prayerName: prayerName,
          prayerNameLocalized:
              decoded['prayerNameLocalized'] as String? ??
              AppLocalizations.of(context).prayerAlarmDefaultName,
          scheduledTime: prayerTime ?? DateTime.now(),
          quote:
              decoded['quote'] as String? ??
              AppLocalizations.of(context).prayerAlarmDefaultQuote,
          soundAsset:
              decoded['soundAsset'] as String? ?? 'noti_adhan_al_afassi.mp3',
          snoozeMinutes: (decoded['snoozeMinutes'] as num?)?.toInt() ?? 10,
        );
      }
    } catch (_) {}

    return PrayerAlarmModel(
      id: 9900,
      prayerName: payload,
      prayerNameLocalized: AppLocalizations.of(context).prayerAlarmDefaultName,
      scheduledTime: DateTime.now(),
      quote: AppLocalizations.of(context).prayerAlarmDefaultQuote,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Box>(
      future: _onboardingBoxFuture,
      builder: (context, snapshot) {
        final box = snapshot.data;
        if (box == null) {
          return _buildMaterialApp(
            themeMode: _themeModeFromBox(box),
            locale: const Locale('en'),
          );
        }

        return ValueListenableBuilder<Box>(
          valueListenable: box.listenable(keys: const ['theme', 'language']),
          builder: (context, box, child) {
            return _buildMaterialApp(
              themeMode: _themeModeFromBox(box),
              locale: _localeFromBox(box),
            );
          },
        );
      },
    );
  }

  Locale? _localeFromBox(Box box) {
    final language = box.get('language', defaultValue: 'en') as String;
    return AppLocalizations.supportedLocales.any(
          (locale) => locale.languageCode == language,
        )
        ? Locale(language)
        : const Locale('en');
  }

  Widget _buildMaterialApp({
    required ThemeMode themeMode,
    required Locale? locale,
  }) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      navigatorObservers: [appRouteObserver],
      builder: (context, child) => _statusBarIcons(
        context,
        PointsGainToastHost(child: child ?? const SizedBox.shrink()),
      ),
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      onGenerateRoute: (settings) {
        final uri = Uri.parse(settings.name ?? '');
        if (uri.path == '/prayer-alarm') {
          final query = uri.queryParameters;
          final prayerName = query['prayerName'] ?? 'Prayer';
          final alarm = PrayerAlarmModel(
            id: int.tryParse(query['id'] ?? '') ?? 9900,
            prayerName: prayerName,
            prayerNameLocalized:
                query['prayerNameLocalized'] ??
                AppLocalizations.of(context).prayerAlarmDefaultName,
            scheduledTime: DateTime.fromMillisecondsSinceEpoch(
              int.tryParse(query['scheduledTime'] ?? '') ??
                  DateTime.now().millisecondsSinceEpoch,
            ),
            quote:
                query['quote'] ??
                AppLocalizations.of(context).prayerAlarmDefaultQuote,
            soundAsset: query['soundAsset'] ?? 'noti_adhan_al_afassi.mp3',
            snoozeMinutes: int.tryParse(query['snoozeMinutes'] ?? '') ?? 10,
          );
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => PrayerAlarmScreen(alarm: alarm),
          );
        }
        return null;
      },
      home: const SplashPage(),
    );
  }
}
