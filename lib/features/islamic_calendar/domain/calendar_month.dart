import 'package:hijri/hijri_calendar.dart';

import 'islamic_events.dart';

/// A month of the Hijri calendar, or of the Gregorian one ([gregorian]).
class CalendarMonth {
  const CalendarMonth(this.year, this.month, {required this.gregorian});

  /// The month [date] falls in.
  factory CalendarMonth.of(DateTime date, {required bool gregorian}) {
    if (gregorian) return CalendarMonth(date.year, date.month, gregorian: true);
    final hijri = HijriCalendar.fromDate(date);
    return CalendarMonth(hijri.hYear, hijri.hMonth, gregorian: false);
  }

  final int year;
  final int month;
  final bool gregorian;

  int get dayCount => gregorian
      ? DateTime(year, month + 1, 0).day
      : HijriCalendar().getDaysInMonth(year, month);

  /// Gregorian date of the month's [day].
  DateTime dateOf(int day) => gregorian
      ? DateTime(year, month, day)
      : hijriToGregorian(year, month, day);

  /// The month [delta] (1 or -1) away. This month itself at the ends of the
  /// Umm al-Qura tables, which only cover 1356–1500 AH (1937–2077).
  CalendarMonth shifted(int delta) {
    final index = year * 12 + month - 1 + delta;
    final newYear = index ~/ 12;
    final (first, last) = gregorian ? (1938, 2076) : (1357, 1499);
    if (newYear < first || newYear > last) return this;
    return CalendarMonth(newYear, index % 12 + 1, gregorian: gregorian);
  }

  bool contains(DateTime date) {
    final other = CalendarMonth.of(date, gregorian: gregorian);
    return other.year == year && other.month == month;
  }
}
