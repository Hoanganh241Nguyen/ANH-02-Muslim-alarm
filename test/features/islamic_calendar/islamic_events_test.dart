import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/islamic_calendar/domain/islamic_events.dart';

void main() {
  test('converts known Umm al-Qura dates of 1447 AH', () {
    expect(hijriToGregorian(1447, 9, 1), DateTime(2026, 2, 18)); // Ramadan
    expect(hijriToGregorian(1447, 10, 1), DateTime(2026, 3, 20)); // Eid al-Fitr
  });

  test('lists every event once, soonest first, from today on', () {
    final today = DateTime(2026, 3, 1); // in Ramadan 1447
    final events = upcomingIslamicEvents(today);

    expect(events.length, IslamicEvent.values.length);
    for (var i = 1; i < events.length; i++) {
      expect(events[i].date.isBefore(events[i - 1].date), isFalse);
    }
    expect(events.every((e) => !e.date.isBefore(today)), isTrue);
    // Ramadan already started, so its start is next year's.
    final ramadan = events.firstWhere(
      (e) => e.event == IslamicEvent.ramadanStart,
    );
    expect(ramadan.hijriYear, 1448);
    expect(events.first.event, IslamicEvent.laylatAlQadr);
  });

  test('counts days to an event', () {
    final today = DateTime(2026, 3, 19);
    final eid = upcomingIslamicEvents(
      today,
    ).firstWhere((e) => e.event == IslamicEvent.eidAlFitr);
    expect(eid.daysFrom(today), 1);
  });
}
