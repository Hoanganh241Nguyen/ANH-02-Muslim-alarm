import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/prayer_alarm/adhan_sound.dart';
import 'package:h01_muslim_alarm/core/widgets/app_icon.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/alert_time.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/home/presentation/providers/prayer_time_provider.dart';
import 'package:h01_muslim_alarm/features/home/presentation/widgets/home_prayer_timeline.dart';
import 'package:h01_muslim_alarm/features/prayer_alert/prayer_alert_page.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

/// Keeps the settings in memory (the real ones need Hive).
class _Alerts extends PrayerTimeProvider {
  _Alerts() : super(scheduleAlarms: false);

  final statuses = <AlertTime, SoundStatus>{};
  final sounds = <AlertTime, AdhanSound>{};
  final still = <AlertTime>{};
  DateTime? sunrise;

  @override
  DateTime? timeOf(AlertTime time) =>
      time.prayer == null ? sunrise : super.timeOf(time);

  @override
  List<PrayerTime> get prayerTimes => [
    for (final t in PrayerType.values)
      PrayerTime(
        type: t,
        time: DateTime(2026, 12, 12, 5 + t.index * 3),
        soundStatus: alertStatusOf(AlertTime.of(t)),
      ),
  ];

  @override
  SoundStatus alertStatusOf(AlertTime time) =>
      statuses[time] ?? SoundStatus.ring;
  @override
  AdhanSound soundOf(AlertTime time) => sounds[time] ?? AdhanSound.standard;
  @override
  AdhanSound adhanOf(AlertTime time) =>
      soundOf(time).isAdhan ? soundOf(time) : AdhanSound.prophetsMosque;
  @override
  bool vibratesFor(AlertTime time) => !still.contains(time);

  @override
  Future<void> setAlert(
    AlertTime time, {
    SoundStatus? status,
    AdhanSound? sound,
    bool? vibrate,
  }) async {
    if (sound != null) {
      sounds[time] = sound;
      statuses[time] = SoundStatus.ring;
    }
    if (status != null) statuses[time] = status;
    if (vibrate != null) vibrate ? still.remove(time) : still.add(time);
    notifyListeners();
  }
}

/// Numbers (N8...) are the test cases in docs/prayer_alert.md.
void main() {
  late _Alerts alerts;
  late Directory dir;

  // Home's timeline reads the prayers already marked.
  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('prayer_alert_page');
    Hive.init(dir.path);
  });
  tearDownAll(() => dir.deleteSync(recursive: true));

  Future<void> pump(
    WidgetTester tester,
    Widget home, {
    double text = 1,
    Locale? locale,
  }) async {
    alerts = _Alerts();
    addTearDown(alerts.dispose);
    tester.view.physicalSize = const Size(360, 1500);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ChangeNotifierProvider<PrayerTimeProvider>.value(
        value: alerts,
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(text)),
            child: child!,
          ),
          home: home,
        ),
      ),
    );
    await tester.pump();
  }

  Finder toggle(String name) => find.byKey(ValueKey('toggle_$name'));
  Finder mode(String name) => find.byKey(ValueKey('mode_$name'));
  Finder sound(AdhanSound s) => find.byKey(ValueKey('sound_${s.name}'));

  testWidgets('N8: the switches and sounds change this prayer only', (
    tester,
  ) async {
    await pump(tester, const PrayerAlertPage(time: AlertTime.dhuhr));
    await tester.tap(toggle('vibrate'));
    await tester.pump();
    expect(alerts.still, {AlertTime.dhuhr});

    await tester.tap(mode('ding'));
    await tester.pump();
    expect(alerts.sounds, {AlertTime.dhuhr: AdhanSound.ding});

    // Back to the adhan used before, then silent.
    await tester.tap(mode('adhan'));
    await tester.pump();
    expect(alerts.sounds, {AlertTime.dhuhr: AdhanSound.prophetsMosque});
    await tester.tap(mode('ding'));
    await tester.pump();
    await tester.tap(mode('mute'));
    await tester.pump();
    expect(alerts.statuses, {AlertTime.dhuhr: SoundStatus.vibrate});

    await tester.tap(toggle('notify'));
    await tester.pump();
    expect(alerts.statuses, {AlertTime.dhuhr: SoundStatus.silent});

    // Off: the rest does not react.
    await tester.tap(mode('chime'), warnIfMissed: false);
    await tester.tap(sound(AdhanSound.aaqibAzeez), warnIfMissed: false);
    await tester.pump();
    expect(alerts.sounds, {AlertTime.dhuhr: AdhanSound.ding});
  });

  testWidgets('N20: only the adhan offers its screen; the chime keeps the '
      'picture, the ding and silence show none', (tester) async {
    await pump(tester, const PrayerAlertPage(time: AlertTime.dhuhr));
    final mini = find.byKey(const ValueKey('mini_notification'));
    final pictures = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey &&
          '${(w.key as ValueKey).value}'.startsWith('picture_'),
    );
    VoidCallback? preview() => tester
        .widget<GestureDetector>(find.byKey(const ValueKey('preview')))
        .onTap;

    expect(mini, findsNothing);
    expect(preview(), isNotNull);
    expect(pictures, findsWidgets);

    for (final (name, shown) in [
      ('ding', false),
      ('chime', true),
      ('mute', false),
    ]) {
      await tester.tap(mode(name));
      await tester.pump();
      expect(mini, findsOneWidget, reason: name);
      expect(preview(), isNull, reason: name);
      expect(pictures, shown ? findsWidgets : findsNothing, reason: name);
    }
  });

  testWidgets('N18: choosing an adhan plays it, a second tap stops it', (
    tester,
  ) async {
    // The player answers nothing: the preview stays at "loading".
    const audio = MethodChannel('com.ryanheise.just_audio.methods');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(audio, (_) => Completer().future);
    addTearDown(() => messenger.setMockMethodCallHandler(audio, null));

    await pump(tester, const PrayerAlertPage(time: AlertTime.dhuhr));
    // What the fake settings go back to after a plain sound.
    const adhan = AdhanSound.prophetsMosque;
    Finder playing(AdhanSound s) => find.descendant(
      of: sound(s),
      matching: find.byWidgetPredicate(
        (w) => w is AppIcon && w.icon == Icons.stop_rounded,
      ),
    );

    await tester.tap(mode('ding'));
    await tester.pump();
    expect(playing(adhan), findsNothing);
    await tester.tap(mode('adhan'));
    await tester.pump();
    expect(playing(adhan), findsOneWidget);
    await tester.tap(mode('adhan'));
    await tester.pump();
    expect(playing(adhan), findsNothing);

    // The same from the list.
    await tester.tap(sound(AdhanSound.aaqibAzeez));
    await tester.pump();
    expect(alerts.sounds[AlertTime.dhuhr], AdhanSound.aaqibAzeez);
    expect(playing(AdhanSound.aaqibAzeez), findsOneWidget);
    await tester.tap(sound(AdhanSound.aaqibAzeez));
    await tester.pump();
    expect(playing(AdhanSound.aaqibAzeez), findsNothing);
  });

  testWidgets('N9: the tabs switch to every time, sunrise included', (
    tester,
  ) async {
    await pump(tester, const PrayerAlertPage(time: AlertTime.dhuhr));
    for (final time in AlertTime.values) {
      final tab = find.byKey(ValueKey('time_${time.name}'));
      await tester.ensureVisible(tab);
      await tester.tap(tab);
      await tester.pumpAndSettle();
    }
    await tester.tap(sound(AdhanSound.aaqibAzeez));
    await tester.pump();
    expect(alerts.sounds, {AlertTime.isha: AdhanSound.aaqibAzeez});
  });

  testWidgets('N16: the Fajr adhans are offered for Fajr alone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 3000);
    Future<void> shows(AlertTime time, Matcher fajr) async {
      await pump(tester, PrayerAlertPage(key: ValueKey(time), time: time));
      tester.view.physicalSize = const Size(360, 3000);
      await tester.pump();
      expect(sound(AdhanSound.london), findsOneWidget);
      for (final s in AdhanSound.values.where((s) => s.fajrOnly)) {
        expect(sound(s), fajr, reason: '${time.name} ${s.name}');
      }
    }

    await shows(AlertTime.fajr, findsOneWidget);
    await shows(AlertTime.isha, findsNothing);
  });

  testWidgets('N10: a bell on Home opens the settings of its prayer', (
    tester,
  ) async {
    final opened = <AlertTime>[];
    await pump(
      tester,
      Scaffold(
        body: Builder(
          builder: (context) => HomePrayerTimeline(
            provider: context.watch<PrayerTimeProvider>(),
            onBell: (_, time) => opened.add(time),
          ),
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel(RegExp('^Asr: ')));
    await tester.pump();
    expect(opened, [AlertTime.asr]);
    expect(alerts.statuses, isEmpty, reason: 'a tap alone changes nothing');
  });

  testWidgets('N19: sunrise stands between Fajr and Dhuhr on Home, opens its '
      'own settings and cannot be marked prayed', (tester) async {
    final opened = <AlertTime>[];
    await pump(
      tester,
      Scaffold(
        body: Builder(
          builder: (context) => HomePrayerTimeline(
            provider: context.watch<PrayerTimeProvider>(),
            onBell: (_, time) => opened.add(time),
          ),
        ),
      ),
      locale: const Locale('en'),
    );
    alerts
      ..sunrise = DateTime(2026, 12, 12, 6, 25)
      ..notifyListeners();
    await tester.pump();
    double x(String name) => tester.getCenter(find.text(name)).dx;
    expect(x('Fajr'), lessThan(x('Sunrise')));
    expect(x('Sunrise'), lessThan(x('Dhuhr')));

    await tester.tap(find.bySemanticsLabel(RegExp('^Sunrise: ')));
    await tester.tap(find.byIcon(Icons.wb_sunny_rounded));
    await tester.pump();
    expect(opened, [AlertTime.sunrise, AlertTime.sunrise]);
    expect(find.bySemanticsLabel(RegExp('prayed')), findsNWidgets(5));
  });

  testWidgets('N17: Home shows how each prayer alerts, as it changes', (
    tester,
  ) async {
    await pump(
      tester,
      Scaffold(
        body: Consumer<PrayerTimeProvider>(
          builder: (context, p, _) => HomePrayerTimeline(provider: p),
        ),
      ),
      locale: const Locale('en'),
    );
    final l10n = AppLocalizations.of(
      tester.element(find.byType(HomePrayerTimeline)),
    );
    final badge = find.byKey(const ValueKey('vibrates_fajr'));
    Future<void> shows(String label, {bool vibrates = false}) async {
      await tester.pump();
      expect(find.bySemanticsLabel('${l10n.fajr}: $label'), findsOneWidget);
      expect(badge, vibrates ? findsOneWidget : findsNothing);
    }

    const fajr = AlertTime.fajr;
    final withVibration = ', ${l10n.prayerAlertVibrate}';
    await shows('${l10n.prayerAlertAdhan}$withVibration', vibrates: true);
    await alerts.setAlert(fajr, vibrate: false);
    await shows(l10n.prayerAlertAdhan);
    await alerts.setAlert(fajr, sound: AdhanSound.ding);
    await shows(l10n.prayerAlertDing);
    await alerts.setAlert(fajr, sound: AdhanSound.chime, vibrate: true);
    await shows('${l10n.prayerAlertChime}$withVibration', vibrates: true);
    await alerts.setAlert(fajr, status: SoundStatus.vibrate);
    await shows(l10n.reminderVibrate);
    await alerts.setAlert(fajr, vibrate: false);
    await shows(l10n.prayerAlertMute);
    await alerts.setAlert(fajr, status: SoundStatus.silent);
    await shows(l10n.reminderSilent);
    // The other prayers keep theirs.
    expect(
      find.bySemanticsLabel(
        '${l10n.dhuhr}: ${l10n.prayerAlertAdhan}$withVibration',
      ),
      findsOneWidget,
    );
  });

  testWidgets('N11: large text on a narrow phone does not overflow', (
    tester,
  ) async {
    await pump(
      tester,
      const PrayerAlertPage(time: AlertTime.maghrib),
      text: 1.6,
    );
    expect(tester.takeException(), isNull);
  });

  for (final text in [1.0, 1.6]) {
    testWidgets('N14: the card keeps its size, text scale $text', (
      tester,
    ) async {
      await pump(
        tester,
        const PrayerAlertPage(time: AlertTime.fajr),
        text: text,
        locale: const Locale('vi'),
      );
      final card = find.byKey(const ValueKey('preview'));
      final size = tester.getSize(card);
      for (final time in AlertTime.values) {
        final tab = find.byKey(ValueKey('time_${time.name}'));
        await tester.ensureVisible(tab);
        await tester.tap(tab);
        await tester.pumpAndSettle();
        expect(tester.getSize(card), size, reason: time.name);
        await tester.tap(toggle('notify'));
        await tester.pumpAndSettle();
        expect(tester.getSize(card), size, reason: '${time.name} switched');
      }
    });
  }
}
