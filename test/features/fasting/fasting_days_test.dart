import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/fasting/data/fasting_store.dart';
import 'package:h01_muslim_alarm/features/fasting/domain/fasting_days.dart';
import 'package:h01_muslim_alarm/features/islamic_calendar/domain/islamic_events.dart';
import 'package:hive/hive.dart';

void main() {
  group('fastDayFor', () {
    test('forbidden days beat everything', () {
      expect(fastDayFor(hijriToGregorian(1448, 10, 1)), FastDay.eid);
      expect(fastDayFor(hijriToGregorian(1448, 12, 10)), FastDay.eid);
      for (final d in [11, 12, 13]) {
        // 13 Dhu al-Hijjah is also a white day: still forbidden.
        expect(fastDayFor(hijriToGregorian(1448, 12, d)), FastDay.tashreeq);
      }
    });

    test('yearly fasts', () {
      expect(fastDayFor(hijriToGregorian(1448, 9, 14)), FastDay.ramadan);
      expect(fastDayFor(hijriToGregorian(1448, 12, 9)), FastDay.arafah);
      expect(fastDayFor(hijriToGregorian(1449, 1, 10)), FastDay.ashura);
      expect(fastDayFor(hijriToGregorian(1449, 1, 9)), FastDay.tasua);
    });

    test('white days, then weekdays', () {
      expect(fastDayFor(hijriToGregorian(1448, 7, 14)), FastDay.whiteDays);
      // Find a plain Monday and Thursday in Rajab (not 13-15).
      for (var d = 1; d <= 12; d++) {
        final date = hijriToGregorian(1448, 7, d);
        if (date.weekday == DateTime.monday) {
          expect(fastDayFor(date), FastDay.monday);
        } else if (date.weekday == DateTime.thursday) {
          expect(fastDayFor(date), FastDay.thursday);
        } else {
          expect(fastDayFor(date), FastDay.ordinary);
        }
      }
    });
  });

  test('upcomingFasts lists each kind once, by the start of its run', () {
    final start = hijriToGregorian(1448, 7, 1);
    final list = upcomingFasts(start);
    final kinds = list.map((u) => u.kind).toList();
    expect(kinds.toSet().length, kinds.length);
    final white = list.firstWhere((u) => u.kind == FastDay.whiteDays);
    expect(white.date, hijriToGregorian(1448, 7, 13));
    final ramadan = list.firstWhere((u) => u.kind == FastDay.ramadan);
    expect(ramadan.date, hijriToGregorian(1448, 9, 1));
    for (var i = 1; i < list.length; i++) {
      expect(list[i].date.isBefore(list[i - 1].date), isFalse);
    }
  });

  group('FastingStore', () {
    late Directory dir;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('fasting');
      Hive.init(dir.path);
      FastingStore.instance.useBox(await Hive.openBox('fasting_test'));
    });
    tearDown(() async {
      await Hive.deleteFromDisk();
      await dir.delete(recursive: true);
    });

    test('a make-up fast moves a day from owed to made up and back', () async {
      final store = FastingStore.instance;
      final day = hijriToGregorian(1448, 7, 3);
      await store.setQadaOwed(3);
      await store.setEntry(day, FastEntry.qada);
      expect(store.entryOn(day), FastEntry.qada);
      expect(store.qadaOwed, 2);
      expect(store.qadaDone, 1);
      await store.setEntry(day, FastEntry.fast);
      expect(store.qadaOwed, 3);
      expect(store.qadaDone, 0);
      await store.setEntry(day, null);
      expect(store.fastedOn(day), isFalse);
    });
  });
}
