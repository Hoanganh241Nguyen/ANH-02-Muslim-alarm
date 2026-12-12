// ignore_for_file: depend_on_referenced_packages
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geocoding_platform_interface/geocoding_platform_interface.dart';
import 'package:geolocator_platform_interface/geolocator_platform_interface.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/alert_time.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/home/presentation/providers/prayer_time_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// Location off: prayer times come from the time zone estimate, which is all
/// these tests need.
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory hiveDir;
  final providers = <PrayerTimeProvider>[];

  /// A fresh provider, as after the app was killed and opened again.
  Future<PrayerTimeProvider> launch() async {
    final provider = PrayerTimeProvider(scheduleAlarms: false);
    providers.add(provider);
    await provider.fetchPrayerTimes(askPermission: false);
    await pumpEventQueue();
    return provider;
  }

  SoundStatus statusOf(PrayerTimeProvider p, PrayerType type) =>
      p.prayerTimes.firstWhere((t) => t.type == type).soundStatus;

  setUp(() async {
    hiveDir = await Directory.systemTemp.createTemp('hive_sound_status_test');
    Hive.init(hiveDir.path);
    GeolocatorPlatform.instance = _NoLocation();
    GeocodingPlatform.instance = _NoGeocoding();
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.noorquran.app/location'),
      (call) async =>
          call.method == 'getTimeZoneId' ? 'Asia/Kuala_Lumpur' : null,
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

  test('every prayer rings until the user changes it', () async {
    final provider = await launch();
    expect(provider.prayerTimes, hasLength(5));
    for (final p in provider.prayerTimes) {
      expect(p.soundStatus, SoundStatus.ring);
    }
  });

  test('vibrate and off survive the app being killed and reopened', () async {
    final first = await launch();
    await first.setAlert(AlertTime.fajr, status: SoundStatus.vibrate);
    await first.setAlert(AlertTime.isha, status: SoundStatus.silent);
    expect(statusOf(first, PrayerType.fajr), SoundStatus.vibrate);
    expect(statusOf(first, PrayerType.isha), SoundStatus.silent);

    first.dispose();
    providers.remove(first);
    await Hive.close(); // the process is gone

    final reopened = await launch();
    expect(statusOf(reopened, PrayerType.fajr), SoundStatus.vibrate);
    expect(statusOf(reopened, PrayerType.dhuhr), SoundStatus.ring);
    expect(statusOf(reopened, PrayerType.asr), SoundStatus.ring);
    expect(statusOf(reopened, PrayerType.maghrib), SoundStatus.ring);
    expect(statusOf(reopened, PrayerType.isha), SoundStatus.silent);
  });

  test('the choice is kept when prayer times are recomputed', () async {
    final provider = await launch();
    await provider.setAlert(AlertTime.asr, status: SoundStatus.vibrate);
    await provider.fetchPrayerTimes(askPermission: false);
    expect(statusOf(provider, PrayerType.asr), SoundStatus.vibrate);
  });

  test('turning a prayer back on is saved too', () async {
    final first = await launch();
    for (final status in [SoundStatus.silent, SoundStatus.ring]) {
      await first.setAlert(AlertTime.dhuhr, status: status);
    }
    await Hive.close();
    final reopened = await launch();
    expect(statusOf(reopened, PrayerType.dhuhr), SoundStatus.ring);
  });
}
