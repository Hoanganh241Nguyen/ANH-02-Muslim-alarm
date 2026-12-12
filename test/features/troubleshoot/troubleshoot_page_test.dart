import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
// ignore: depend_on_referenced_packages
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/alarm_health.dart';
import 'package:h01_muslim_alarm/core/widgets/app_settings_button.dart';
import 'package:h01_muslim_alarm/core/widgets/issue_badge.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/alert_time.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/home/presentation/providers/prayer_time_provider.dart';
import 'package:h01_muslim_alarm/features/onboarding/presentation/pages/onboarding_gate.dart';
import 'package:h01_muslim_alarm/features/troubleshoot/troubleshoot_page.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

class _Prayers extends PrayerTimeProvider {
  _Prayers({this.off = const {}}) : super(scheduleAlarms: false);

  Set<PrayerType> off;

  @override
  List<PrayerTime> get prayerTimes => [
    for (final t in PrayerType.values)
      PrayerTime(type: t, time: DateTime(2027, 12, 12, 5 + t.index * 3)),
  ];

  @override
  SoundStatus alertStatusOf(AlertTime time) =>
      off.contains(time.prayer) ? SoundStatus.silent : SoundStatus.ring;

  @override
  Future<void> setAllSoundStatuses(SoundStatus status) async {
    off = {};
    notifyListeners();
  }
}

void main() {
  late Set<AlarmCheck> broken;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    // Taps are tracked: Firebase answers nothing here.
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/firebase_analytics'),
          (_) async => null,
        );
    Hive.init(Directory.systemTemp.createTempSync().path);
    await Hive.openBox(OnboardingGate.boxName);
  });

  setUp(() async {
    broken = {};
    AlarmHealth.debugProbe = (check) async => !broken.contains(check);
    await AlarmHealth.instance.refresh();
  });

  tearDown(() => AlarmHealth.debugProbe = null);

  Future<void> pump(
    WidgetTester tester,
    Widget page, {
    _Prayers? prayers,
  }) async {
    tester.view.physicalSize = const Size(1080, 5400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ChangeNotifierProvider<PrayerTimeProvider>.value(
        value: prayers ?? _Prayers(),
        child: MaterialApp(
          theme: ThemeData(brightness: Brightness.dark),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: page,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('T1 nothing wrong: no card to fix, every check listed', (
    tester,
  ) async {
    await pump(tester, const TroubleshootPage());
    expect(find.text('All good'), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
    expect(
      find.byIcon(Icons.check_circle_rounded),
      findsNWidgets(AlarmCheck.values.length),
    );
  });

  testWidgets('T2 a late-alarm phone shows its problems, and they go once '
      'the user is back from the settings', (tester) async {
    broken = {AlarmCheck.exactAlarm, AlarmCheck.battery};
    await pump(tester, const TroubleshootPage());
    expect(find.text('2 problems to fix'), findsOneWidget);
    expect(find.text('Exact alarms are off'), findsOneWidget);
    expect(find.text('Battery saving may stop the adhan'), findsOneWidget);

    broken = {AlarmCheck.battery};
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('1 problem to fix'), findsOneWidget);
    expect(find.text('Rings at the exact minute'), findsOneWidget);
  });

  testWidgets('T3 all prayers off is a problem, some off is a choice', (
    tester,
  ) async {
    final some = _Prayers(off: {PrayerType.fajr});
    expect(AlarmHealth.instance.issues(some), isEmpty);

    final none = _Prayers(off: PrayerType.values.toSet());
    await pump(tester, const TroubleshootPage(), prayers: none);
    expect(find.text('Adhan alerts are off'), findsOneWidget);
    await tester.tap(find.text('Turn on'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('All good'), findsOneWidget);
  });

  testWidgets('T4 the settings row carries the number, and opens the page', (
    tester,
  ) async {
    broken = {AlarmCheck.notifications, AlarmCheck.overlay, AlarmCheck.battery};
    await pump(tester, const AppSettingsSheet());
    final row = find.ancestor(
      of: find.text('Troubleshooting'),
      matching: find.byType(ListTile),
    );
    expect(find.descendant(of: row, matching: find.text('3')), findsOneWidget);
    await tester.tap(row);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('3 problems to fix'), findsOneWidget);
  });

  testWidgets('T5 no badge without problems', (tester) async {
    await pump(tester, const AppSettingsSheet());
    expect(
      find.descendant(of: find.byType(IssueBadge), matching: find.byType(Text)),
      findsNothing,
    );
  });
}
