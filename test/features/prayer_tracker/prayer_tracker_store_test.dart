import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/prayer_tracker/data/prayer_tracker_store.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory dir;
  final store = PrayerTrackerStore.instance;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('prayer_tracker_test');
    Hive.init(dir.path);
    store.useBox(await Hive.openBox<int>('tracker_${dir.path.hashCode}'));
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  Future<void> prayAll(DateTime day) async {
    for (final prayer in PrayerType.values) {
      await store.toggle(day, prayer);
    }
  }

  test('toggles a prayer on and off', () async {
    final day = DateTime(2026, 11, 22);
    expect(await store.toggle(day, PrayerType.asr), isTrue);
    expect(store.isPrayed(day, PrayerType.asr), isTrue);
    expect(store.isPrayed(day, PrayerType.fajr), isFalse);
    expect(store.prayedCount(day), 1);

    expect(await store.toggle(day, PrayerType.asr), isFalse);
    expect(store.prayedCount(day), 0);
  });

  test('streak counts full days and tolerates an unfinished today', () async {
    final today = DateTime(2026, 11, 22);
    await prayAll(DateTime(2026, 11, 19));
    await prayAll(DateTime(2026, 11, 20));
    await prayAll(DateTime(2026, 11, 21));
    await store.toggle(today, PrayerType.fajr); // today in progress

    expect(store.currentStreak(today), 3);

    for (final prayer in PrayerType.values.skip(1)) {
      await store.toggle(today, prayer);
    }
    expect(store.isComplete(today), isTrue);
    expect(store.currentStreak(today), 4);
  });

  test('streak breaks on a missed day', () async {
    final today = DateTime(2026, 11, 22);
    await prayAll(DateTime(2026, 11, 19));
    await prayAll(DateTime(2026, 11, 21));
    expect(store.currentStreak(today), 1);
  });

  test('completion rate and total over the last week', () async {
    final today = DateTime(2026, 11, 22);
    await prayAll(today);
    await store.toggle(DateTime(2026, 11, 20), PrayerType.isha);
    expect(store.totalPrayed, 6);
    expect(store.completionRate(today), closeTo(6 / 35, 1e-9));
  });

  group('period mode', () {
    test('excused days neither count nor break the streak', () async {
      final today = DateTime(2026, 11, 22);
      await prayAll(DateTime(2026, 11, 15));
      await prayAll(DateTime(2026, 11, 16));
      for (var d = 17; d <= 20; d++) {
        await store.setExcused(DateTime(2026, 11, d), true);
      }
      await prayAll(DateTime(2026, 11, 21));
      expect(store.currentStreak(today), 3);
    });

    test('an ongoing period covers every day up to today', () async {
      final today = DateTime(2026, 11, 22);
      await prayAll(DateTime(2026, 11, 18));
      await store.startPeriod(DateTime(2026, 11, 19));
      expect(store.isPeriodActive, isTrue);
      expect(store.isExcused(DateTime(2026, 11, 21), today: today), isTrue);
      expect(store.isExcused(DateTime(2026, 11, 23), today: today), isFalse);
      expect(store.currentStreak(today), 1);

      await store.endPeriod(today: DateTime(2026, 11, 21));
      expect(store.isPeriodActive, isFalse);
      expect(store.isExcused(DateTime(2026, 11, 19)), isTrue);
      expect(store.isExcused(DateTime(2026, 11, 21)), isTrue);
      expect(store.isExcused(DateTime(2026, 11, 22)), isFalse);
      // Today not finished yet: the run before the period still stands.
      expect(store.currentStreak(today), 1);
    });

    test('excused days leave the completion rate and total alone', () async {
      final today = DateTime(2026, 11, 22);
      await prayAll(today);
      for (var d = 16; d <= 21; d++) {
        await store.setExcused(DateTime(2026, 11, d), true);
      }
      expect(store.completionRate(today), 1);
      await store.startPeriod(today);
      expect(store.totalPrayed, 5);
      expect(store.completionRate(today), 0);
    });

    test('a prayer marked on an excused day keeps the mark', () async {
      final day = DateTime(2026, 11, 20);
      await store.setExcused(day, true);
      await store.toggle(day, PrayerType.fajr);
      expect(store.isExcused(day), isTrue);
      expect(store.isPrayed(day, PrayerType.fajr), isTrue);
      await store.setExcused(day, false);
      expect(store.isPrayed(day, PrayerType.fajr), isTrue);
    });
  });
}
