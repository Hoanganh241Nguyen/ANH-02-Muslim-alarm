import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../language/generated/app_localizations.dart';
import '../constants/app_colors.dart';
import '../l10n/localizations_lookup.dart';
import 'notification_service.dart';

/// The fixed-time reminders besides prayers: Friday (Jumu'ah and Surah
/// Al-Kahf) and morning/evening azkar.
enum IslamicReminder {
  friday(
    id: 8100,
    key: 'reminder_friday',
    time: TimeOfDay(hour: 10, minute: 0),
    weekday: DateTime.friday,
    enabledByDefault: true,
  ),
  azkarMorning(
    id: 8101,
    key: 'reminder_azkar_morning',
    time: TimeOfDay(hour: 7, minute: 0),
  ),
  azkarEvening(
    id: 8102,
    key: 'reminder_azkar_evening',
    time: TimeOfDay(hour: 17, minute: 0),
  );

  const IslamicReminder({
    required this.id,
    required this.key,
    required this.time,
    this.weekday,
    this.enabledByDefault = false,
  });

  /// Outside the prayer ids (day*10 + prayer), snoozes (5000+), the daily
  /// Quran reminder (8000) and the 9900 fallback.
  final int id;

  /// Hive key in the onboarding box holding the on/off choice.
  final String key;
  final TimeOfDay time;

  /// Set for a weekly reminder ([DateTime.monday]..[DateTime.sunday]).
  final int? weekday;
  final bool enabledByDefault;
}

class IslamicRemindersService {
  IslamicRemindersService._();

  static final IslamicRemindersService instance = IslamicRemindersService._();

  static const String channelId = 'islamic_reminders';

  static bool isEnabledIn(Box box, IslamicReminder reminder) =>
      box.get(reminder.key, defaultValue: reminder.enabledByDefault) == true;

  Future<void> setEnabled(IslamicReminder reminder, bool enabled) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(reminder.key, enabled);
    await _sync(box, reminder);
  }

  /// Turns both azkar reminders on or off together.
  Future<void> setAzkarEnabled(bool enabled) async {
    await setEnabled(IslamicReminder.azkarMorning, enabled);
    await setEnabled(IslamicReminder.azkarEvening, enabled);
  }

  /// (Re)schedules every reminder from the saved choices; at app start.
  Future<void> syncFromStorage() async {
    try {
      final box = await Hive.openBox(OnboardingGate.boxName);
      if (box.get(OnboardingGate.completedKey) != true) return;
      for (final reminder in IslamicReminder.values) {
        await _sync(box, reminder);
      }
    } catch (e) {
      debugPrint('Failed to schedule Islamic reminders: $e');
    }
  }

  Future<void> _sync(Box box, IslamicReminder reminder) async {
    try {
      final notifications = NotificationService();
      // Sets tz.local to the device zone before computing the fire time.
      await notifications.ensureInitialized();
      if (!isEnabledIn(box, reminder)) {
        await notifications.cancelNotification(reminder.id);
        return;
      }
      final l10n = localizationsFor(box.get('language') as String?);
      final (title, body) = _text(reminder, l10n);
      await notifications.scheduleDailyReminder(
        id: reminder.id,
        title: title,
        body: body,
        firstFireAt: nextFireAt(reminder, tz.TZDateTime.now(tz.local)),
        details: _details(l10n),
        weekly: reminder.weekday != null,
      );
    } catch (e) {
      debugPrint('Failed to schedule ${reminder.name}: $e');
    }
  }

  /// The next time [reminder] is due after [now].
  @visibleForTesting
  static tz.TZDateTime nextFireAt(IslamicReminder reminder, tz.TZDateTime now) {
    var at = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      reminder.time.hour,
      reminder.time.minute,
    );
    final weekday = reminder.weekday;
    while (!at.isAfter(now) || (weekday != null && at.weekday != weekday)) {
      at = tz.TZDateTime(
        now.location,
        at.year,
        at.month,
        at.day + 1,
        reminder.time.hour,
        reminder.time.minute,
      );
    }
    return at;
  }

  (String, String) _text(IslamicReminder reminder, AppLocalizations l10n) {
    switch (reminder) {
      case IslamicReminder.friday:
        return (l10n.fridayReminderTitle, l10n.fridayReminderBody);
      case IslamicReminder.azkarMorning:
        return (l10n.azkarMorning, l10n.azkarMorningReminderBody);
      case IslamicReminder.azkarEvening:
        return (l10n.azkarEvening, l10n.azkarEveningReminderBody);
    }
  }

  NotificationDetails _details(AppLocalizations l10n) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        l10n.islamicRemindersChannel,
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
