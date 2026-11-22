import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/islamic_reminders_service.dart';
import 'package:h01_muslim_alarm/core/services/verse_widget_service.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

void main() {
  tzdata.initializeTimeZones();
  final jakarta = tz.getLocation('Asia/Jakarta');

  test('Friday reminder fires on the coming Friday at 10:00', () {
    // Sunday 22 Nov 2026.
    final now = tz.TZDateTime(jakarta, 2026, 11, 22, 12);
    final at = IslamicRemindersService.nextFireAt(IslamicReminder.friday, now);
    expect(at.weekday, DateTime.friday);
    expect([at.year, at.month, at.day, at.hour], [2026, 11, 27, 10]);
  });

  test('Friday reminder later on a Friday moves to next week', () {
    final now = tz.TZDateTime(jakarta, 2026, 11, 27, 10, 30);
    final at = IslamicRemindersService.nextFireAt(IslamicReminder.friday, now);
    expect([at.month, at.day], [12, 4]);
  });

  test('daily azkar reminder is today or tomorrow', () {
    final morning = tz.TZDateTime(jakarta, 2026, 11, 22, 6);
    expect(
      IslamicRemindersService.nextFireAt(IslamicReminder.azkarMorning, morning).day,
      22,
    );
    final evening = tz.TZDateTime(jakarta, 2026, 11, 22, 18);
    final next =
        IslamicRemindersService.nextFireAt(IslamicReminder.azkarEvening, evening);
    expect([next.day, next.hour], [23, 17]);
  });

  test('reminder ids do not collide with other notifications', () {
    final ids = IslamicReminder.values.map((r) => r.id).toSet();
    expect(ids.length, IslamicReminder.values.length);
    for (final id in ids) {
      expect(id, isNot(inInclusiveRange(0, 69))); // prayer alarms
      expect(id, isNot(8000)); // daily Quran reminder
      expect(id, isNot(9900)); // fallback
    }
  });

  test('verse of the day changes daily and cycles through the list', () {
    final a = VerseWidgetService.verseIndexFor(DateTime(2026, 11, 22));
    final b = VerseWidgetService.verseIndexFor(DateTime(2026, 11, 23));
    expect(b, (a + 1) % VerseWidgetService.verses.length);
    expect(
      VerseWidgetService.verseIndexFor(DateTime(2026, 11, 22, 23, 59)),
      a,
    );
  });
}
