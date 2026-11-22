import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/daily_goal_reminder_service.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

void main() {
  tzdata.initializeTimeZones();

  group('parseReminderTime', () {
    test('parses HH:mm', () {
      expect(
        DailyGoalReminderService.parseReminderTime('20:05'),
        const TimeOfDay(hour: 20, minute: 5),
      );
      expect(
        DailyGoalReminderService.parseReminderTime('00:00'),
        const TimeOfDay(hour: 0, minute: 0),
      );
    });

    test('rejects missing or malformed values', () {
      for (final value in [null, '', '20', '24:00', '12:60', 'ab:cd', '1:2:3']) {
        expect(
          DailyGoalReminderService.parseReminderTime(value),
          isNull,
          reason: '$value',
        );
      }
    });
  });

  test('formatReminderTime round-trips through parseReminderTime', () {
    const time = TimeOfDay(hour: 7, minute: 5);
    final stored = DailyGoalReminderService.formatReminderTime(time);
    expect(stored, '07:05');
    expect(DailyGoalReminderService.parseReminderTime(stored), time);
  });

  group('nextInstanceOf', () {
    final jakarta = tz.getLocation('Asia/Jakarta');
    const reminder = TimeOfDay(hour: 20, minute: 0);

    test('later today when the time has not passed', () {
      final now = tz.TZDateTime(jakarta, 2026, 11, 20, 19, 59);
      expect(
        DailyGoalReminderService.nextInstanceOf(reminder, now),
        tz.TZDateTime(jakarta, 2026, 11, 20, 20),
      );
    });

    test('tomorrow when the time is now or has passed', () {
      for (final now in [
        tz.TZDateTime(jakarta, 2026, 11, 20, 20),
        tz.TZDateTime(jakarta, 2026, 11, 20, 23, 30),
      ]) {
        expect(
          DailyGoalReminderService.nextInstanceOf(reminder, now),
          tz.TZDateTime(jakarta, 2026, 11, 21, 20),
        );
      }
    });

    test('keeps local wall-clock time, not UTC', () {
      final now = tz.TZDateTime(jakarta, 2026, 11, 20, 8);
      final next = DailyGoalReminderService.nextInstanceOf(reminder, now);
      expect(next.hour, 20);
      expect(next.toUtc().hour, 13); // Jakarta is UTC+7
    });
  });

  test('goalLabel maps stored goals, defaulting to 10 pages', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(DailyGoalReminderService.goalLabel('5 pages', l10n), l10n.text5pages);
    expect(DailyGoalReminderService.goalLabel('20 pages', l10n), l10n.text20pages);
    expect(DailyGoalReminderService.goalLabel('1 Juz', l10n), l10n.text1juz);
    expect(DailyGoalReminderService.goalLabel(null, l10n), l10n.text10pages);
  });
}
