import 'dart:convert';

import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/location/prayer_calculation.dart';
import 'package:h01_muslim_alarm/core/prayer_alarm/adhan_plan.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';

void main() {
  final jakarta = Coordinates(-6.2, 106.8);

  Map<PrayerType, List<int>> plan(Coordinates at, DateTime from) =>
      AdhanPlan.times(
        coordinates: at,
        params: prayerParametersFor(at, null),
        from: from,
      );

  test('covers every day ahead, in order, with the times the app shows', () {
    final from = DateTime(2026, 12, 12, 17);
    final times = plan(jakarta, from);
    for (final type in PrayerType.values) {
      final list = times[type]!;
      expect(list, hasLength(AdhanPlan.days));
      for (var i = 0; i < list.length; i++) {
        final at = DateTime.fromMillisecondsSinceEpoch(list[i]);
        if (i > 0) expect(list[i], greaterThan(list[i - 1]));
        final shown = PrayerTimes(
          jakarta,
          DateComponents.from(DateTime(2026, 12, 12 + i)),
          prayerParametersFor(jakarta, null),
        );
        if (type == PrayerType.fajr) expect(at, shown.fajr);
        if (type == PrayerType.isha) expect(at, shown.isha);
      }
    }
  });

  test('a far northern place gives a plan instead of an error', () {
    final times = plan(Coordinates(69.65, 18.95), DateTime(2026, 4));
    final lengths = times.values.map((l) => l.length).toSet();
    expect(lengths, hasLength(1), reason: 'whole days only');
  });

  test('encodes what AdhanPlan.kt reads', () {
    final json =
        jsonDecode(
              AdhanPlan.encode(
                soundAsset: 'a.mp3',
                quote: 'q',
                body: 'b',
                dismissLabel: 'Stop',
                snoozeLabel: 'Snooze',
                vibrateLabel: 'Vibrate',
                prayers: const [
                  AdhanPlanPrayer(
                    index: 2,
                    name: 'Asr',
                    localizedName: 'Ashar',
                    alarmTitle: 'Waktu Ashar',
                    vibrateOnly: true,
                    times: [1, 2],
                  ),
                ],
              ),
            )
            as Map<String, dynamic>;
    expect(json['soundAsset'], 'a.mp3');
    expect(json['prayers'], [
      {
        'index': 2,
        'prayerName': 'Asr',
        'prayerNameLocalized': 'Ashar',
        'alarmTitle': 'Waktu Ashar',
        'vibrateOnly': true,
        'vibrate': true,
        'times': [1, 2],
      },
    ]);
  });
}
