import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../features/home/domain/entities/alert_time.dart';
import '../../features/home/domain/entities/prayer_time.dart';
import '../../features/home/presentation/providers/prayer_time_provider.dart';
import 'battery_service.dart';
import 'notification_service.dart';

/// What the adhan needs to ring on time and be seen, in the order the
/// troubleshooting page lists them.
enum AlarmCheck {
  adhanOn,
  prayerTimes,
  notifications,
  exactAlarm,
  fullScreen,
  overlay,
  battery;

  /// Read from the system; the others come from the app's own state.
  bool get isSystem => this != adhanOn && this != prayerTimes;

  /// iOS has no such setting.
  bool get androidOnly => isSystem && this != notifications;
}

/// Checks the phone's settings the adhan depends on.
class AlarmHealth extends ChangeNotifier {
  AlarmHealth._();

  static final AlarmHealth instance = AlarmHealth._();

  /// Replaces the system's answers in tests.
  @visibleForTesting
  static Future<bool> Function(AlarmCheck check)? debugProbe;

  final Map<AlarmCheck, bool> _ok = {};

  static List<AlarmCheck> get checks => [
    for (final check in AlarmCheck.values)
      if (!check.androidOnly || defaultTargetPlatform == TargetPlatform.android)
        check,
  ];

  Future<void> refresh() async {
    final found = <AlarmCheck, bool>{
      for (final check in checks)
        if (check.isSystem) check: await _probe(check),
    };
    if (mapEquals(found, _ok)) return;
    _ok
      ..clear()
      ..addAll(found);
    notifyListeners();
  }

  Future<bool> _probe(AlarmCheck check) async {
    final fake = debugProbe;
    if (fake != null) return fake(check);
    final notifications = NotificationService();
    try {
      return switch (check) {
        AlarmCheck.notifications =>
          await notifications.areNotificationsEnabled(),
        AlarmCheck.exactAlarm => await notifications.canScheduleExactAlarms(),
        AlarmCheck.fullScreen => await notifications.canUseFullScreenIntent(),
        AlarmCheck.overlay => await notifications.canDrawOverlays(),
        AlarmCheck.battery =>
          await BatteryService.isBatteryOptimizationIgnored(),
        _ => true,
      };
    } catch (e) {
      // Not known is not a problem to report.
      debugPrint('Could not check ${check.name}: $e');
      return true;
    }
  }

  /// What is wrong now. Nothing is reported before it has been checked.
  List<AlarmCheck> issues(PrayerTimeProvider prayers) => [
    for (final check in checks)
      if (!switch (check) {
        // Every prayer turned off: no adhan at all.
        AlarmCheck.adhanOn => PrayerType.values.any(
          (p) => prayers.alertStatusOf(AlertTime.of(p)) != SoundStatus.silent,
        ),
        AlarmCheck.prayerTimes =>
          prayers.prayerTimes.isNotEmpty ||
              prayers.isLoading ||
              prayers.locationIssue == LocationIssue.none,
        _ => _ok[check] ?? true,
      })
        check,
  ];
}

/// Rebuilds with the current problems; checks again each time the app comes
/// back (e.g. from the system settings).
class AlarmHealthBuilder extends StatefulWidget {
  const AlarmHealthBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, List<AlarmCheck> issues) builder;

  @override
  State<AlarmHealthBuilder> createState() => _AlarmHealthBuilderState();
}

class _AlarmHealthBuilderState extends State<AlarmHealthBuilder>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AlarmHealth.instance.refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) AlarmHealth.instance.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final prayers = context.watch<PrayerTimeProvider>();
    return ListenableBuilder(
      listenable: AlarmHealth.instance,
      builder: (context, _) =>
          widget.builder(context, AlarmHealth.instance.issues(prayers)),
    );
  }
}
