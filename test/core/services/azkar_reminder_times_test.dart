import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/location/prayer_calculation.dart';
import 'package:h01_muslim_alarm/core/services/islamic_reminders_service.dart';

void main() {
  final hanoi = Coordinates(21.0285, 105.8542);
  final params = prayerParametersFor(hanoi, 'VN');

  DateTime prayerOn(DateTime day, IslamicReminder reminder) {
    final times = PrayerTimes(hanoi, DateComponents.from(day), params);
    return reminder == IslamicReminder.azkarMorning ? times.fajr : times.asr;
  }

  test('morning reminders come 20 minutes after each Fajr for a week', () {
    final now = DateTime(2026, 11, 29, 1); // before Fajr
    final times = IslamicRemindersService.azkarTimesFor(
      IslamicReminder.azkarMorning,
      hanoi,
      'VN',
      now,
    );
    expect(times.length, IslamicRemindersService.azkarDaysAhead);
    for (var i = 0; i < times.length; i++) {
      final day = DateTime(2026, 11, 29 + i);
      expect(
        times[i],
        prayerOn(day, IslamicReminder.azkarMorning).add(
          IslamicRemindersService.azkarDelayAfterPrayer,
        ),
      );
    }
  });

  test("evening reminder skips today's once it is past", () {
    final today = DateTime(2026, 11, 29);
    final afterAsr = prayerOn(
      today,
      IslamicReminder.azkarEvening,
    ).add(const Duration(hours: 1));
    final times = IslamicRemindersService.azkarTimesFor(
      IslamicReminder.azkarEvening,
      hanoi,
      'VN',
      afterAsr,
    );
    expect(times.length, IslamicRemindersService.azkarDaysAhead - 1);
    expect(times.first.day, 30);
  });

  test('skipToday leaves today out even when still ahead', () {
    final now = DateTime(2026, 11, 29, 1);
    final times = IslamicRemindersService.azkarTimesFor(
      IslamicReminder.azkarMorning,
      hanoi,
      'VN',
      now,
      skipToday: true,
    );
    expect(times.first.day, 30);
  });

  test('a week of azkar reminder ids is unique and clear of other ids', () {
    final ids = {
      for (final r in [
        IslamicReminder.azkarMorning,
        IslamicReminder.azkarEvening,
      ])
        for (var weekday = 1; weekday <= 7; weekday++)
          IslamicRemindersService.azkarIdFor(r, weekday),
    };
    expect(ids.length, 14);
    final fixed = IslamicReminder.values.map((r) => r.id).toSet();
    expect(ids.intersection(fixed), isEmpty);
    expect(ids.every((id) => id > 8100 && id < 9900), isTrue);
  });
}
