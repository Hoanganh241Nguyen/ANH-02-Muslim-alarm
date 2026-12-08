import 'package:adhan/adhan.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../../language/generated/app_localizations.dart';
import '../../features/azkar/data/azkar_progress_store.dart';
import '../constants/app_colors.dart';
import '../l10n/localizations_lookup.dart';
import '../location/prayer_calculation.dart';
import 'notification_service.dart';

/// The reminders besides prayers: Friday (Jumu'ah and Surah Al-Kahf) at a
/// fixed time, and morning/evening azkar after Fajr and Asr ([time] is their
/// fallback when no location is known yet).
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
    azkarCategory: 'morning',
    key: 'reminder_azkar_morning',
    time: TimeOfDay(hour: 7, minute: 0),
  ),
  azkarEvening(
    id: 8102,
    azkarCategory: 'evening',
    key: 'reminder_azkar_evening',
    time: TimeOfDay(hour: 17, minute: 0),
  );

  const IslamicReminder({
    required this.id,
    required this.key,
    required this.time,
    this.weekday,
    this.enabledByDefault = false,
    this.azkarCategory,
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

  /// The azkar category this reminds of; null for the Friday reminder.
  final String? azkarCategory;

  bool get isAzkar => azkarCategory != null;
}

class IslamicRemindersService {
  IslamicRemindersService._();

  static final IslamicRemindersService instance = IslamicRemindersService._();

  static const String channelId = 'islamic_reminders';

  /// Azkar reminders come this long after Fajr (morning) and Asr (evening).
  static const azkarDelayAfterPrayer = Duration(minutes: 20);

  /// Azkar reminders are scheduled one by one for this many days ahead, since
  /// prayer times move every day; app starts and location changes top it up.
  static const azkarDaysAhead = 7;

  /// One-off azkar reminder id for a weekday: 8111-8117 (morning) and
  /// 8121-8127 (evening), so a week never reuses one.
  static int azkarIdFor(IslamicReminder reminder, int weekday) =>
      (reminder == IslamicReminder.azkarMorning ? 8110 : 8120) + weekday;

  // Place and day the azkar reminders were last scheduled for.
  String? _azkarScheduledFor;

  // Where the prayer times were last computed. An estimated location is not
  // saved to Hive, so turning reminders on later still needs this.
  (Coordinates, String?)? _lastPlace;

  /// Minutes before each prayer to post a "get ready" notification; 0 is
  /// off. Kept in the onboarding box under [prePrayerKey].
  static const prePrayerKey = 'pre_prayer_minutes';
  static const prePrayerOptions = [5, 10, 15, 20, 30];

  /// Pre-prayer reminder id for day [day] (0..6) and prayer [prayerIndex]:
  /// 8300-8364, clear of the other ids (prayers 0-64, snoozes 5000+,
  /// Quran 8000, Friday/azkar 8100-8127, suhoor 8200-8206, fallback 9900).
  static int prePrayerIdFor(int day, int prayerIndex) =>
      8300 + day * 10 + prayerIndex;

  static int prePrayerMinutesIn(Box box) {
    final v = box.get(prePrayerKey);
    return v is int && v > 0 ? v : 0;
  }

  /// Bumped when the pre-prayer minutes change, so the prayer schedule is
  /// rebuilt (PrayerTimeProvider listens).
  final ValueNotifier<int> prePrayerChanged = ValueNotifier(0);

  Future<void> setPrePrayerMinutes(int minutes) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(prePrayerKey, minutes);
    prePrayerChanged.value++;
  }

  /// Notification look of these reminders, for the pre-prayer ones too.
  NotificationDetails detailsFor(AppLocalizations l10n) => _details(l10n);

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

  /// Reschedules the azkar reminders around the prayer times at
  /// [coordinates]. Cheap to call on every prayer time refresh: it only
  /// works when the place or the day changed.
  Future<void> syncAzkarFor(
    Coordinates coordinates,
    String? countryCode,
  ) async {
    final now = DateTime.now();
    final signature =
        '${coordinates.latitude.toStringAsFixed(3)},'
        '${coordinates.longitude.toStringAsFixed(3)},$countryCode,'
        '${now.year}-${now.month}-${now.day}';
    _lastPlace = (coordinates, countryCode);
    if (signature == _azkarScheduledFor) return;
    try {
      final box = await Hive.openBox(OnboardingGate.boxName);
      if (box.get(OnboardingGate.completedKey) != true) return;
      _azkarScheduledFor = signature;
      for (final reminder in IslamicReminder.values.where((r) => r.isAzkar)) {
        await _syncAzkar(box, reminder, place: (coordinates, countryCode));
      }
    } catch (e) {
      debugPrint('Failed to schedule azkar reminders: $e');
    }
  }

  /// Drops today's reminder for [category] once it has been read.
  Future<void> skipAzkarToday(String category) async {
    for (final reminder in IslamicReminder.values) {
      if (reminder.azkarCategory != category) continue;
      try {
        await NotificationService().cancelNotification(
          azkarIdFor(reminder, DateTime.now().weekday),
        );
      } catch (e) {
        debugPrint('Failed to skip ${reminder.name}: $e');
      }
    }
  }

  Future<void> _syncAzkar(
    Box box,
    IslamicReminder reminder, {
    (Coordinates, String?)? place,
  }) async {
    final notifications = NotificationService();
    await notifications.ensureInitialized();
    // Clear the fixed-time repeat and the per-day ones, then rebuild.
    await notifications.cancelNotification(reminder.id);
    for (var weekday = 1; weekday <= 7; weekday++) {
      await notifications.cancelNotification(azkarIdFor(reminder, weekday));
    }
    if (!isEnabledIn(box, reminder)) return;

    final l10n = localizationsFor(box.get('language') as String?);
    final (title, body) = _text(reminder, l10n);
    final details = _details(l10n);
    final at = place ?? _lastPlace ?? await _savedPlace();
    if (at == null) {
      // No location yet: remind at the fixed fallback time every day.
      await notifications.scheduleDailyReminder(
        id: reminder.id,
        title: title,
        body: body,
        firstFireAt: nextFireAt(reminder, tz.TZDateTime.now(tz.local)),
        details: details,
        weekly: false,
      );
      return;
    }
    final doneToday = await AzkarProgressStore.isDoneToday(
      reminder.azkarCategory!,
    );
    for (final when in azkarTimesFor(
      reminder,
      at.$1,
      at.$2,
      DateTime.now(),
      skipToday: doneToday,
    )) {
      await notifications.scheduleOnce(
        id: azkarIdFor(reminder, when.weekday),
        title: title,
        body: body,
        at: when,
        details: details,
      );
    }
  }

  /// When the azkar reminders fall over the next [azkarDaysAhead] days:
  /// [azkarDelayAfterPrayer] after Fajr (morning) or Asr (evening), skipping
  /// times already past and, with [skipToday], today's.
  @visibleForTesting
  static List<DateTime> azkarTimesFor(
    IslamicReminder reminder,
    Coordinates coordinates,
    String? countryCode,
    DateTime now, {
    bool skipToday = false,
  }) {
    final params = prayerParametersFor(coordinates, countryCode);
    final times = <DateTime>[];
    for (var i = 0; i < azkarDaysAhead; i++) {
      if (i == 0 && skipToday) continue;
      final day = DateTime(now.year, now.month, now.day + i);
      final prayers = PrayerTimes(
        coordinates,
        DateComponents.from(day),
        params,
      );
      final prayer = reminder == IslamicReminder.azkarMorning
          ? prayers.fajr
          : prayers.asr;
      final at = prayer.add(azkarDelayAfterPrayer);
      if (at.isAfter(now)) times.add(at);
    }
    return times;
  }

  /// The last location the prayer times used (saved by PrayerTimeProvider).
  Future<(Coordinates, String?)?> _savedPlace() async {
    final box = await Hive.openBox('last_location');
    final lat = box.get('lat');
    final lng = box.get('lng');
    if (lat is! double || lng is! double) return null;
    final country = box.get('country');
    return (Coordinates(lat, lng), country is String ? country : null);
  }

  Future<void> _sync(Box box, IslamicReminder reminder) async {
    if (reminder.isAzkar) {
      try {
        await _syncAzkar(box, reminder);
      } catch (e) {
        debugPrint('Failed to schedule ${reminder.name}: $e');
      }
      return;
    }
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
