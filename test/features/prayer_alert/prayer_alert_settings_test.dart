// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geocoding_platform_interface/geocoding_platform_interface.dart';
import 'package:geolocator_platform_interface/geolocator_platform_interface.dart';
import 'package:h01_muslim_alarm/core/prayer_alarm/adhan_background.dart';
import 'package:h01_muslim_alarm/core/prayer_alarm/adhan_sound.dart';
import 'package:h01_muslim_alarm/core/services/notification_service.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/alert_time.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/home/presentation/providers/prayer_time_provider.dart';
import 'package:h01_muslim_alarm/features/onboarding/presentation/pages/onboarding_gate.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _NoLocation extends GeolocatorPlatform with MockPlatformInterfaceMixin {
  @override
  Future<bool> isLocationServiceEnabled() async => false;

  @override
  Future<LocationPermission> checkPermission() async =>
      LocationPermission.denied;
}

class _NoGeocoding extends GeocodingPlatform with MockPlatformInterfaceMixin {
  @override
  Future<void> setLocaleIdentifier(String localeIdentifier) async {}

  @override
  Future<List<Placemark>> placemarkFromCoordinates(
    double latitude,
    double longitude,
  ) async => [];
}

/// Numbers (N1...) are the test cases in docs/prayer_alert.md.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory hiveDir;
  final providers = <PrayerTimeProvider>[];
  final native = <MethodCall>[];

  Future<PrayerTimeProvider> launch({bool alarms = false}) async {
    final provider = PrayerTimeProvider(scheduleAlarms: alarms);
    providers.add(provider);
    await provider.fetchPrayerTimes(askPermission: false);
    await pumpEventQueue(times: 400);
    return provider;
  }

  setUp(() async {
    hiveDir = await Directory.systemTemp.createTemp('prayer_alert_test');
    Hive.init(hiveDir.path);
    GeolocatorPlatform.instance = _NoLocation();
    GeocodingPlatform.instance = _NoGeocoding();
    native.clear();
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.noorquran.app/location'),
      (call) async =>
          call.method == 'getTimeZoneId' ? 'Asia/Kuala_Lumpur' : null,
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.h01.muslim_alarm/alarm'),
      (call) async {
        native.add(call);
        return true;
      },
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('dexterous.com/flutter/local_notifications'),
      (call) async => call.method == 'initialize' ? true : null,
    );
  });

  tearDown(() async {
    for (final p in providers) {
      p.dispose();
    }
    providers.clear();
    await Hive.close();
    await hiveDir.delete(recursive: true);
  });

  test(
    'N1: left alone, a prayer plays the standard adhan and vibrates',
    () async {
      final p = await launch();
      for (final type in PrayerType.values.map(AlertTime.of)) {
        expect(p.soundOf(type), AdhanSound.standard);
        expect(p.vibratesFor(type), isTrue);
      }
    },
  );

  test('N2: a choice belongs to one prayer and survives a restart', () async {
    final first = await launch();
    await first.setAlert(AlertTime.fajr, sound: AdhanSound.prophetsMosque);
    await first.setAlert(AlertTime.isha, vibrate: false);
    await Hive.close();

    final again = await launch();
    expect(again.soundOf(AlertTime.fajr), AdhanSound.prophetsMosque);
    expect(again.soundOf(AlertTime.dhuhr), AdhanSound.standard);
    expect(again.vibratesFor(AlertTime.isha), isFalse);
    expect(again.vibratesFor(AlertTime.fajr), isTrue);
  });

  test('N3: picking a sound turns a muted prayer back on', () async {
    final p = await launch();
    await p.setAlert(AlertTime.asr, status: SoundStatus.vibrate);
    await p.setAlert(AlertTime.asr, sound: AdhanSound.ding);
    expect(p.soundStatusOf(PrayerType.asr), SoundStatus.ring);
    // Muting keeps the sound for later.
    await p.setAlert(AlertTime.asr, status: SoundStatus.vibrate);
    expect(p.soundOf(AlertTime.asr), AdhanSound.ding);
  });

  test('N13: the adhan used before a plain sound is remembered', () async {
    final first = await launch();
    expect(first.adhanOf(AlertTime.fajr), AdhanSound.standard);
    await first.setAlert(AlertTime.fajr, sound: AdhanSound.aaqibAzeez);
    await first.setAlert(AlertTime.fajr, sound: AdhanSound.ding);
    await first.setAlert(AlertTime.fajr, sound: AdhanSound.chime);
    await Hive.close();

    final again = await launch();
    expect(again.soundOf(AlertTime.fajr), AdhanSound.chime);
    expect(again.adhanOf(AlertTime.fajr), AdhanSound.aaqibAzeez);
  });

  test('N4: the native alarms and the long plan carry each choice', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final p = await launch(alarms: true);
      await NotificationService().ensureInitialized();
      await p.setAlert(AlertTime.maghrib, sound: AdhanSound.aaqibAzeez);
      native.clear();
      await p.setAlert(AlertTime.fajr, vibrate: false);
      await pumpEventQueue(times: 400);

      final alarms = [
        for (final c in native)
          if (c.method == 'scheduleNativeAlarm') c.arguments as Map,
      ];
      expect(alarms, isNotEmpty);
      for (final a in alarms) {
        expect(a['vibrate'], a['prayerName'] != 'Fajr');
        expect(
          a['soundAsset'],
          a['prayerName'] == 'Maghrib'
              ? 'adhan_aaqib_azeez.mp3'
              : 'noti_adhan_al_afassi.mp3',
        );
      }
      final plan =
          jsonDecode(
                (native.lastWhere((c) => c.method == 'saveAdhanPlan').arguments
                        as Map)['plan']
                    as String,
              )
              as Map;
      for (final prayer in plan['prayers'] as List) {
        expect(prayer['vibrate'], prayer['prayerName'] != 'Fajr');
        expect(
          prayer['soundAsset'],
          prayer['prayerName'] == 'Maghrib'
              ? 'adhan_aaqib_azeez.mp3'
              : 'noti_adhan_al_afassi.mp3',
        );
      }
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  test('N21: native gets each prayer\'s picture, again after a change, and '
      'a mark-as-prayed label', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      await Hive.openBox(OnboardingGate.boxName);
      await launch(alarms: true);
      await NotificationService().ensureInitialized();
      native.clear();
      await AdhanBackground.select(
        'assets/images/adhan/kaaba_night.webp',
        prayer: 'asr',
      );
      await pumpEventQueue(times: 400);
      final plan =
          jsonDecode(
                (native.lastWhere((c) => c.method == 'saveAdhanPlan').arguments
                        as Map)['plan']
                    as String,
              )
              as Map;
      for (final prayer in plan['prayers'] as List) {
        final asr = prayer['prayerName'] == 'Asr';
        expect(
          prayer['picture'],
          asr
              ? 'assets/images/adhan/kaaba_night.webp'
              : AdhanBackground.defaultAsset,
        );
        expect(prayer['prayedLabel'], contains(prayer['prayerNameLocalized']));
      }
    } finally {
      AdhanBackground.onChanged = null;
      debugDefaultTargetPlatformOverride = null;
    }
  });

  // Dart and Android each decide what opens the adhan screen.
  test('N22: every recorded adhan opens the screen, plain sounds do not', () {
    final kotlin = File(
      'android/app/src/main/kotlin/com/noorquran/app/PrayerReminder.kt',
    ).readAsStringSync();
    for (final sound in AdhanSound.values) {
      final name = sound.asset.split('.').first;
      expect(
        kotlin.contains('"$name" ->'),
        !sound.opensAdhanScreen,
        reason: name,
      );
    }
  });

  test('N12: sunrise is off until chosen, then set like a prayer', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final p = await launch(alarms: true);
      await NotificationService().ensureInitialized();
      List<Map> alarms() => [
        for (final c in native)
          if (c.method == 'scheduleNativeAlarm' &&
              (c.arguments as Map)['prayerName'] == 'Sunrise')
            c.arguments as Map,
      ];
      Map plan() =>
          jsonDecode(
                (native.lastWhere((c) => c.method == 'saveAdhanPlan').arguments
                        as Map)['plan']
                    as String,
              )
              as Map;
      bool planned() =>
          (plan()['prayers'] as List).any((e) => e['prayerName'] == 'Sunrise');
      expect(alarms(), isEmpty);
      expect(planned(), isFalse);
      expect(p.alertStatusOf(AlertTime.sunrise), SoundStatus.silent);

      native.clear();
      await p.setAlert(AlertTime.sunrise, status: SoundStatus.ring);
      await pumpEventQueue(times: 400);
      expect(alarms().length, greaterThanOrEqualTo(6));
      for (final a in alarms()) {
        expect((a['id'] as int) % 10, 5);
        expect(a['soundAsset'], AdhanSound.ding.asset);
      }
      expect(planned(), isTrue);
      // The prayers stay five.
      expect(p.prayerTimes, hasLength(5));

      native.clear();
      await p.setAlert(AlertTime.sunrise, status: SoundStatus.silent);
      await pumpEventQueue(times: 400);
      expect(alarms(), isEmpty);
      expect(planned(), isFalse);
      expect(
        native.where(
          (c) =>
              c.method == 'cancelNativeAlarm' &&
              ((c.arguments as Map)['id'] as int) % 10 == 5,
        ),
        hasLength(7),
      );

      await p.setAlert(AlertTime.sunrise, status: SoundStatus.vibrate);
      await Hive.close();
      final again = await launch();
      expect(again.alertStatusOf(AlertTime.sunrise), SoundStatus.vibrate);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  test('N5: every sound and picture is in the app', () {
    for (final s in AdhanSound.values) {
      expect(File(s.path).existsSync(), isTrue, reason: s.path);
      // A whole adhan plays once; the name tells the native alarm so.
      if (s.isAdhan && s != AdhanSound.alAfassi) {
        expect(s.playsOnce, isTrue, reason: s.name);
      }
    }
    for (final a in AdhanBackground.options) {
      expect(File(a).existsSync(), isTrue, reason: a);
      expect(
        AdhanBackground.free.contains(a) ||
            AdhanBackground.locked.containsKey(a),
        isTrue,
        reason: '$a is neither free nor priced',
      );
    }
    // New file names must not share a trial with an old picture.
    final keys = AdhanBackground.options.map(AdhanBackground.trialKey);
    expect(keys.toSet(), hasLength(AdhanBackground.options.length));
  });

  test('N6: a picture for one prayer; Themes picks for all', () async {
    const kaaba = 'assets/images/adhan/kaaba_night.webp';
    const medina = 'assets/images/adhan/medina_dome.webp';
    await AdhanBackground.select(kaaba, prayer: 'fajr');
    expect(AdhanBackground.current('Fajr'), kaaba);
    expect(AdhanBackground.current('Isha'), AdhanBackground.defaultAsset);
    expect(AdhanBackground.current(), AdhanBackground.defaultAsset);

    await AdhanBackground.select(medina);
    expect(AdhanBackground.current('Fajr'), medina);
    expect(AdhanBackground.current('Isha'), medina);
  });

  test('N15: a theme picture saved before becomes its photograph', () async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(
      AdhanBackground.keyFor('fajr'),
      'assets/images/skins/bg_medina.webp',
    );
    await box.put(AdhanBackground.keyFor('isha'), 'theme');
    expect(
      AdhanBackground.current('Fajr'),
      'assets/images/adhan/dome_of_the_rock.webp',
    );
    expect(AdhanBackground.current('Isha'), AdhanBackground.defaultAsset);

    // What was bought stays bought, a running trial keeps running.
    const onyx = 'assets/images/skins/bg_onyx_gold.webp';
    expect(
      AdhanBackground.renamed(onyx),
      'assets/images/adhan/bukhara_kalan.webp',
    );
    expect(
      AdhanBackground.renamedTrial(AdhanBackground.trialKey(onyx)),
      AdhanBackground.trialKey('assets/images/adhan/bukhara_kalan.webp'),
    );
    expect(AdhanBackground.renamedTrial('bead_2'), 'bead_2');
  });

  test('N7: a locked picture whose trial ended falls back', () async {
    const locked = 'assets/images/adhan/brunei_night.webp';
    var open = true;
    AdhanBackground.unlockCheck = (_) => open;
    addTearDown(() => AdhanBackground.unlockCheck = null);
    await AdhanBackground.select(locked, prayer: 'isha');
    expect(AdhanBackground.current('Isha'), locked);
    open = false;
    expect(AdhanBackground.current('Isha'), AdhanBackground.defaultAsset);
  });
}
