import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/islamic_calendar/domain/calendar_month.dart';

void main() {
  test('finds the month of a date in both calendars', () {
    final date = DateTime(2026, 2, 20); // 3 Ramadan 1447
    final hijri = CalendarMonth.of(date, gregorian: false);
    expect((hijri.year, hijri.month), (1447, 9));
    expect(hijri.dateOf(1), DateTime(2026, 2, 18));
    expect(hijri.contains(date), isTrue);

    final gregorian = CalendarMonth.of(date, gregorian: true);
    expect((gregorian.year, gregorian.month), (2026, 2));
    expect(gregorian.dayCount, 28);
    expect(gregorian.dateOf(28), DateTime(2026, 2, 28));
  });

  test('moves across a year end both ways', () {
    for (final gregorian in [true, false]) {
      final year = gregorian ? 2026 : 1447;
      final next = CalendarMonth(year, 12, gregorian: gregorian).shifted(1);
      expect((next.year, next.month), (year + 1, 1));
      final back = next.shifted(-1);
      expect((back.year, back.month), (year, 12));
    }
  });

  test('every month reachable converts, and the ends stop', () {
    for (final gregorian in [true, false]) {
      for (final step in [1, -1]) {
        var month = CalendarMonth.of(DateTime(2026), gregorian: gregorian);
        while (true) {
          for (final day in [1, 15, month.dayCount]) {
            final date = month.dateOf(day);
            expect(month.contains(date), isTrue);
            // The switch must open the other calendar there too.
            CalendarMonth.of(date, gregorian: !gregorian);
          }
          final next = month.shifted(step);
          if (identical(next, month)) break;
          month = next;
        }
      }
    }
  });
}
