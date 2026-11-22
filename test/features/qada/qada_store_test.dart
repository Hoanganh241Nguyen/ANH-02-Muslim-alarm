import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/qada/data/qada_store.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory dir;
  final store = QadaStore.instance;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('qada_test');
    Hive.init(dir.path);
    store.useBox(await Hive.openBox('qada_${dir.path.hashCode}'));
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('missed days add one of each prayer', () async {
    await store.addDays(10);
    expect(store.owed(PrayerType.fajr), 10);
    expect(store.totalOwed, 50);
  });

  test('making up lowers owed and counts it, never below zero', () async {
    await store.setOwed(PrayerType.asr, 1);
    await store.makeUp(PrayerType.asr);
    await store.makeUp(PrayerType.asr);
    expect(store.owed(PrayerType.asr), 0);
    expect(store.madeUp, 1);
    await store.setOwed(PrayerType.isha, -3);
    expect(store.owed(PrayerType.isha), 0);
  });
}
