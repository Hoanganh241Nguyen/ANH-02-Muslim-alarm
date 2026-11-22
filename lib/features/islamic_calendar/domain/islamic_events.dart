import 'package:hijri/hijri_calendar.dart';

import '../../../language/generated/app_localizations.dart';

/// Transliterated Hijri month names. Used instead of the hijri package's
/// locale tables, which are global state and only cover a few languages.
const List<String> hijriMonthNames = [
  'Muharram',
  'Safar',
  "Rabi' al-Awwal",
  "Rabi' al-Thani",
  'Jumada al-Ula',
  'Jumada al-Akhirah',
  'Rajab',
  "Sha'ban",
  'Ramadan',
  'Shawwal',
  "Dhu al-Qi'dah",
  'Dhu al-Hijjah',
];

enum IslamicEvent {
  islamicNewYear(1, 1),
  ashura(1, 10),
  mawlid(3, 12),
  israMiraj(7, 27),
  midShaban(8, 15),
  ramadanStart(9, 1),
  laylatAlQadr(9, 27),
  eidAlFitr(10, 1),
  arafah(12, 9),
  eidAlAdha(12, 10);

  const IslamicEvent(this.hijriMonth, this.hijriDay);

  final int hijriMonth;
  final int hijriDay;

  String label(AppLocalizations l10n) => switch (this) {
    IslamicEvent.islamicNewYear => l10n.eventIslamicNewYear,
    IslamicEvent.ashura => l10n.eventAshura,
    IslamicEvent.mawlid => l10n.eventMawlid,
    IslamicEvent.israMiraj => l10n.eventIsraMiraj,
    IslamicEvent.midShaban => l10n.eventMidShaban,
    IslamicEvent.ramadanStart => l10n.eventRamadanStart,
    IslamicEvent.laylatAlQadr => l10n.eventLaylatAlQadr,
    IslamicEvent.eidAlFitr => l10n.eventEidAlFitr,
    IslamicEvent.arafah => l10n.eventArafah,
    IslamicEvent.eidAlAdha => l10n.eventEidAlAdha,
  };

  static IslamicEvent? on(int hijriMonth, int hijriDay) {
    for (final event in values) {
      if (event.hijriMonth == hijriMonth && event.hijriDay == hijriDay) {
        return event;
      }
    }
    return null;
  }
}

class UpcomingIslamicEvent {
  const UpcomingIslamicEvent({
    required this.event,
    required this.hijriYear,
    required this.date,
  });

  final IslamicEvent event;
  final int hijriYear;

  /// Gregorian date (local, midnight).
  final DateTime date;

  // Rounded so a daylight-saving change (a 23 or 25 hour day) still counts
  // as one day.
  int daysFrom(DateTime today) =>
      (date.difference(dateOnly(today)).inHours / 24).round();
}

/// Gregorian date of a Hijri date (Umm al-Qura).
DateTime hijriToGregorian(int year, int month, int day) {
  final date = HijriCalendar().hijriToGregorian(year, month, day);
  return DateTime(date.year, date.month, date.day);
}

/// Each event's next occurrence on or after [today], soonest first.
List<UpcomingIslamicEvent> upcomingIslamicEvents(DateTime today) {
  final todayDate = dateOnly(today);
  final hijriYear = HijriCalendar.fromDate(todayDate).hYear;
  final upcoming = <UpcomingIslamicEvent>[];
  for (final event in IslamicEvent.values) {
    for (final year in [hijriYear, hijriYear + 1]) {
      final date = hijriToGregorian(year, event.hijriMonth, event.hijriDay);
      if (!date.isBefore(todayDate)) {
        upcoming.add(
          UpcomingIslamicEvent(event: event, hijriYear: year, date: date),
        );
        break;
      }
    }
  }
  upcoming.sort((a, b) => a.date.compareTo(b.date));
  return upcoming;
}

/// [date] at local midnight.
DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);
