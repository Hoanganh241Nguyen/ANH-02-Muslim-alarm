import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';
import 'notification_service.dart';

/// Daily Quran reading reminder at the time picked in onboarding
/// (`reminder_time`, "HH:mm"), mentioning the daily goal (`daily_goal`).
class DailyGoalReminderService {
  DailyGoalReminderService._();

  static final DailyGoalReminderService instance = DailyGoalReminderService._();

  /// Outside the prayer alarm ids (day*10 + prayer), snooze ids (5000+) and
  /// the 9900 fallback id.
  static const int notificationId = 8000;
  static const String channelId = 'daily_goal_reminder';
  static const String reminderTimeKey = 'reminder_time';
  static const String dailyGoalKey = 'daily_goal';

  /// Missing means on: reminders were on for everyone before this switch.
  static const String enabledKey = 'daily_reminder_enabled';

  static bool isEnabledIn(Box box) =>
      box.get(enabledKey, defaultValue: true) != false;

  /// "HH:mm" as stored in [reminderTimeKey].
  static String formatReminderTime(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';

  /// Turns the reminder on or off (Settings) and applies it right away.
  Future<void> setEnabled(bool enabled) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(enabledKey, enabled);
    await syncFromStorage();
  }

  /// Changes the reminder time (Settings); picking a time also turns it on.
  Future<void> setReminderTime(TimeOfDay time) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(reminderTimeKey, formatReminderTime(time));
    await box.put(enabledKey, true);
    await syncFromStorage();
  }

  /// Reads the saved goal and time and (re)schedules the repeating reminder.
  /// Does nothing until onboarding is completed; cancels it when turned off.
  Future<void> syncFromStorage() async {
    try {
      // Sets tz.local to the device zone before computing the fire time.
      await NotificationService().ensureInitialized();
      final box = await Hive.openBox(OnboardingGate.boxName);
      if (box.get(OnboardingGate.completedKey) != true) return;

      final time = parseReminderTime(box.get(reminderTimeKey) as String?);
      if (time == null || !isEnabledIn(box)) {
        await NotificationService().cancelNotification(notificationId);
        return;
      }

      final l10n = _localizations(box.get('language') as String?);
      final goal = box.get(dailyGoalKey) as String?;
      await NotificationService().scheduleDailyReminder(
        id: notificationId,
        title: l10n.dailyQuranReminder,
        body: '${l10n.dailyGoal}: ${goalLabel(goal, l10n)}',
        firstFireAt: nextInstanceOf(time, tz.TZDateTime.now(tz.local)),
        details: _details(l10n),
      );
    } catch (e, stackTrace) {
      debugPrint('Failed to schedule daily goal reminder: $e');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// "20:00" -> 20:00. Null for a missing or malformed value.
  static TimeOfDay? parseReminderTime(String? value) {
    if (value == null) return null;
    final parts = value.split(':');
    if (parts.length != 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
    return TimeOfDay(hour: hour, minute: minute);
  }

  /// The next [time] at or after [now], today or tomorrow.
  @visibleForTesting
  static tz.TZDateTime nextInstanceOf(TimeOfDay time, tz.TZDateTime now) {
    var scheduled = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  /// Localized label of a stored goal value ("10 pages", "1 Juz", ...).
  @visibleForTesting
  static String goalLabel(String? goal, AppLocalizations l10n) {
    switch (goal) {
      case '5 pages':
        return l10n.text5pages;
      case '20 pages':
        return l10n.text20pages;
      case '1 Juz':
        return l10n.text1juz;
      case '10 pages':
      default:
        return l10n.text10pages;
    }
  }

  AppLocalizations _localizations(String? languageCode) {
    final parts = (languageCode ?? 'en').split(RegExp('[-_]'));
    try {
      return lookupAppLocalizations(
        Locale(parts.first, parts.length > 1 ? parts[1] : null),
      );
    } on FlutterError {
      try {
        return lookupAppLocalizations(Locale(parts.first));
      } on FlutterError {
        return lookupAppLocalizations(const Locale('en'));
      }
    }
  }

  NotificationDetails _details(AppLocalizations l10n) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        l10n.dailyReminders,
        channelDescription: l10n.dailyQuranReminder,
        importance: Importance.high,
        priority: Priority.high,
        playSound: true,
        sound: const RawResourceAndroidNotificationSound('noti_default'),
        color: AppColors.emerald,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
        presentBanner: true,
        sound: 'noti_default.mp3',
      ),
    );
  }
}
