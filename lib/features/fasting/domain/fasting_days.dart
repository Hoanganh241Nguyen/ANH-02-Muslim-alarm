import 'package:hijri/hijri_calendar.dart';

import '../../islamic_calendar/domain/islamic_events.dart' show dateOnly;

/// What a day means for fasting, by the Hijri date (Umm al-Qura, so it can be
/// a day off from local moon sighting) and the weekday.
enum FastDay {
  /// Eid al-Fitr, Eid al-Adha: fasting is not allowed.
  eid,

  /// 11–13 Dhu al-Hijjah (days of Tashreeq): fasting is not allowed.
  tashreeq,

  /// Every day of Ramadan: obligatory.
  ramadan,

  /// 9 Dhu al-Hijjah, for those not on Hajj.
  arafah,

  /// 10 Muharram.
  ashura,

  /// 9 Muharram, fasted with Ashura.
  tasua,

  /// 1–8 Dhu al-Hijjah.
  dhulHijjah,

  /// 13, 14, 15 of each Hijri month (Ayyam al-Bid).
  whiteDays,

  /// Every Monday.
  monday,

  /// Every Thursday.
  thursday,

  /// Six days of Shawwal after Eid (any 6 of 2–30 Shawwal).
  shawwal,

  /// Nothing special: a voluntary fast is still fine.
  ordinary;

  bool get forbidden => this == eid || this == tashreeq;
  bool get obligatory => this == ramadan;
  bool get recommended => !forbidden && !obligatory && this != ordinary;
}

/// The strongest meaning of [date] (forbidden beats everything; then
/// Ramadan; then the yearly Sunnah fasts; then the monthly and weekly ones).
FastDay fastDayFor(DateTime date) {
  final day = dateOnly(date);
  final h = HijriCalendar.fromDate(day);
  final m = h.hMonth, d = h.hDay;
  if ((m == 10 && d == 1) || (m == 12 && d == 10)) return FastDay.eid;
  if (m == 12 && d >= 11 && d <= 13) return FastDay.tashreeq;
  if (m == 9) return FastDay.ramadan;
  if (m == 12 && d == 9) return FastDay.arafah;
  if (m == 1 && d == 10) return FastDay.ashura;
  if (m == 1 && d == 9) return FastDay.tasua;
  if (m == 12 && d <= 8) return FastDay.dhulHijjah;
  if (d >= 13 && d <= 15) return FastDay.whiteDays;
  if (day.weekday == DateTime.monday) return FastDay.monday;
  if (day.weekday == DateTime.thursday) return FastDay.thursday;
  if (m == 10) return FastDay.shawwal;
  return FastDay.ordinary;
}

class UpcomingFast {
  const UpcomingFast(this.kind, this.date);

  final FastDay kind;

  /// Local midnight.
  final DateTime date;
}

/// The next day of each recommended kind (and Ramadan) from [today] on,
/// soonest first. A run of days (white days, Dhu al-Hijjah, Shawwal,
/// Ramadan) shows by its first day, or by today when it is under way: the
/// first time a kind turns up is always where its run starts.
List<UpcomingFast> upcomingFasts(DateTime today, {int horizonDays = 400}) {
  final start = dateOnly(today);
  final seen = <FastDay>{};
  final out = <UpcomingFast>[];
  for (var i = 0; i < horizonDays; i++) {
    final date = DateTime(start.year, start.month, start.day + i);
    final kind = fastDayFor(date);
    if ((kind.recommended || kind == FastDay.ramadan) && seen.add(kind)) {
      out.add(UpcomingFast(kind, date));
    }
  }
  return out;
}
