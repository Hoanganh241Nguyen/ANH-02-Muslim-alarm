import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/discover/discover_dialog.dart';
import 'package:h01_muslim_alarm/features/discover/discover_service.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';
import 'package:hive/hive.dart';

/// Numbers (D1...) are the test cases in docs/discover_dialog.md.
void main() {
  // Saturday 12 December 2026, outside Ramadan.
  DateTime at(int hour, [int minute = 0, int day = 12]) =>
      DateTime(2026, 12, day, hour, minute);
  List<PrayerTime> times([int day = 12]) => [
    PrayerTime(type: PrayerType.fajr, time: at(5, 10, day)),
    PrayerTime(type: PrayerType.dhuhr, time: at(11, 50, day)),
    PrayerTime(type: PrayerType.asr, time: at(14, 55, day)),
    PrayerTime(type: PrayerType.maghrib, time: at(17, 20, day)),
    PrayerTime(type: PrayerType.isha, time: at(18, 35, day)),
  ];

  /// The timed topics offered at [now].
  Set<DiscoverTopic> timed(DateTime now, {bool known = true}) => {
    for (final p in DiscoverService.fitting(now, known ? times(now.day) : []))
      if (p.topic.timed) p.topic,
  };

  group('fits the moment', () {
    test('D1: morning, midday, evening, night, before Fajr', () {
      expect(timed(at(8)), {DiscoverTopic.morning});
      expect(timed(at(13)), <DiscoverTopic>{});
      expect(timed(at(16)), {DiscoverTopic.evening});
      expect(timed(at(22)), {DiscoverTopic.sleep});
      expect(timed(at(0, 30)), {DiscoverTopic.sleep});
      expect(timed(at(3)), {DiscoverTopic.lateNight});
    });

    test('D2: never morning words at night or the other way round', () {
      for (var m = 0; m < 24 * 60; m += 5) {
        final now = at(m ~/ 60, m % 60);
        final topics = timed(now);
        final day = [
          DiscoverTopic.morning,
          DiscoverTopic.evening,
          DiscoverTopic.sleep,
          DiscoverTopic.lateNight,
        ].where(topics.contains);
        expect(day.length, lessThanOrEqualTo(1), reason: '$now');
        if (now.hour >= 12) {
          expect(topics, isNot(contains(DiscoverTopic.morning)));
        }
      }
    });

    test('D3: names the prayer that is close, or just came in', () {
      DiscoverPick? find(DateTime now, DiscoverTopic topic) =>
          DiscoverService.fitting(
            now,
            times(),
          ).where((p) => p.topic == topic).firstOrNull;
      expect(
        find(at(11, 30), DiscoverTopic.beforePrayer)!.prayer,
        PrayerType.dhuhr,
      );
      expect(
        find(at(12, 10), DiscoverTopic.afterPrayer)!.prayer,
        PrayerType.dhuhr,
      );
      expect(find(at(10), DiscoverTopic.beforePrayer), isNull);
      expect(find(at(13), DiscoverTopic.afterPrayer), isNull);
    });

    test('D4: Friday until Maghrib; fasting on the eve, not in Ramadan', () {
      expect(timed(at(9, 0, 11)), contains(DiscoverTopic.friday));
      expect(timed(at(20, 0, 11)), isNot(contains(DiscoverTopic.friday)));
      expect(timed(at(9)), isNot(contains(DiscoverTopic.friday)));
      expect(timed(at(16, 0, 13)), contains(DiscoverTopic.fastMonday));
      expect(timed(at(16, 0, 16)), contains(DiscoverTopic.fastThursday));
      final ramadanSunday = DateTime(2026, 3, 1, 16);
      final picks = DiscoverService.fitting(ramadanSunday, const []);
      expect(picks.first.topic, DiscoverTopic.ramadan);
      expect(
        picks.map((p) => p.topic),
        isNot(contains(DiscoverTopic.fastMonday)),
      );
    });

    test('D5: no prayer times yet: clock hours, no word of a prayer', () {
      expect(timed(at(8), known: false), {DiscoverTopic.morning});
      expect(timed(at(17), known: false), {DiscoverTopic.evening});
      expect(timed(at(11, 55), known: false), {DiscoverTopic.morning});
    });
  });

  group('order', () {
    late Directory dir;
    setUpAll(() async {
      dir = await Directory.systemTemp.createTemp('discover');
      Hive.init(dir.path);
    });
    setUp(() async => (await Hive.openBox('discover')).clear());
    tearDownAll(() async {
      await Hive.close();
      await dir.delete(recursive: true);
    });

    test('D6: the moment first, then a new topic on every open', () async {
      final service = DiscoverService.instance;
      final seen = <DiscoverTopic>[];
      for (var i = 0; i < 7; i++) {
        seen.add((await service.next(at(8, i), times())).topic);
      }
      expect(seen.first, DiscoverTopic.morning);
      expect(seen.toSet().length, 7);
      var last = seen.last;
      for (var i = 7; i < 30; i++) {
        final topic = (await service.next(at(8, i), times())).topic;
        expect(topic, isNot(last)); // never twice in a row
        last = topic;
      }
      // The evening brings its own, and so does the next morning.
      expect(
        (await service.next(at(16), times())).topic,
        DiscoverTopic.evening,
      );
      expect(
        (await service.next(at(8, 0, 14), times(14))).topic,
        DiscoverTopic.morning,
      );
    });

    test('D7: the daily message takes one open a day', () async {
      final service = DiscoverService.instance;
      expect(await service.takeMessageTurn(at(8)), isTrue);
      expect(await service.takeMessageTurn(at(9)), isFalse);
      expect(await service.takeMessageTurn(at(8, 0, 13)), isTrue);
    });
  });

  for (final lang in ['vi', 'en', 'ar']) {
    testWidgets('D8: every topic fits a small phone, large text ($lang)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final topic in DiscoverTopic.values) {
        bool? open;
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async => open = await DiscoverDialog.show(
                  context,
                  DiscoverPick(topic, prayer: PrayerType.maghrib),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: topic.name);
        await tester.tap(
          find
              .descendant(
                of: find.byType(DiscoverDialog),
                matching: find.byType(TextButton),
              )
              .first,
        );
        await tester.pumpAndSettle();
        expect(open, isTrue);
      }
    });
  }
}
