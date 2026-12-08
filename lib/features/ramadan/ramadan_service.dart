import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_colors.dart';
import '../../core/l10n/localizations_lookup.dart';
import '../../core/services/notification_service.dart';
import '../islamic_calendar/domain/islamic_events.dart' show hijriToGregorian;
import '../onboarding/presentation/pages/onboarding_gate.dart';

/// Where today falls relative to Ramadan (by the tabular Hijri calendar).
class RamadanStatus {
  const RamadanStatus({
    required this.hijriYear,
    required this.inRamadan,
    required this.day,
    required this.length,
    required this.daysUntil,
    required this.start,
  });

  /// First day of this (or the coming) Ramadan, Gregorian.
  final DateTime start;

  final int hijriYear;
  final bool inRamadan;

  /// Day of Ramadan (1-based) while [inRamadan].
  final int day;

  /// Days in this (or the coming) Ramadan.
  final int length;

  /// Days until Ramadan begins; 0 while in it.
  final int daysUntil;
}

class RamadanService extends ChangeNotifier {
  RamadanService._();

  static final RamadanService instance = RamadanService._();

  static const _fastBox = 'fasting_log';
  static const suhoorKey = 'ramadan_suhoor_reminder';
  static const suhoorLead = Duration(minutes: 45);
  static const _suhoorBaseId = 8200;

  static RamadanStatus statusFor(DateTime today) {
    final date = DateTime(today.year, today.month, today.day);
    final hijri = HijriCalendar.fromDate(date);
    if (hijri.hMonth == 9) {
      return RamadanStatus(
        hijriYear: hijri.hYear,
        inRamadan: true,
        day: hijri.hDay,
        length: hijri.getDaysInMonth(hijri.hYear, 9),
        daysUntil: 0,
        start: date.subtract(Duration(days: hijri.hDay - 1)),
      );
    }
    final year = hijri.hMonth < 9 ? hijri.hYear : hijri.hYear + 1;
    final start = hijriToGregorian(year, 9, 1);
    return RamadanStatus(
      hijriYear: year,
      inRamadan: false,
      day: 0,
      length: HijriCalendar().getDaysInMonth(year, 9),
      daysUntil: DateTime(
        start.year,
        start.month,
        start.day,
      ).difference(date).inDays,
      start: DateTime(start.year, start.month, start.day),
    );
  }

  Box? _box;

  Future<void> ensureLoaded() async {
    if (_box != null) return;
    _box = await Hive.openBox(_fastBox);
    notifyListeners();
  }

  bool isFasted(int hijriYear, int day) => _box?.get('$hijriYear-$day') == true;

  int fastedCount(int hijriYear, int length) => [
    for (var d = 1; d <= length; d++) isFasted(hijriYear, d),
  ].where((f) => f).length;

  Future<void> toggleFast(int hijriYear, int day) async {
    await ensureLoaded();
    final key = '$hijriYear-$day';
    if (isFasted(hijriYear, day)) {
      await _box!.delete(key);
    } else {
      await _box!.put(key, true);
    }
    notifyListeners();
  }

  static bool suhoorEnabledIn(Box box) =>
      box.get(suhoorKey, defaultValue: true) == true;

  Future<void> setSuhoorEnabled(bool enabled) async {
    final box = await Hive.openBox(OnboardingGate.boxName);
    await box.put(suhoorKey, enabled);
    if (!enabled) await _cancelSuhoor();
    // Re-armed on the next prayer time recompute when turned on.
  }

  Future<void> _cancelSuhoor() async {
    for (var i = 0; i < 7; i++) {
      await NotificationService().cancelNotification(_suhoorBaseId + i);
    }
  }

  List<DateTime>? _lastFajrs;

  /// Schedules suhoor reminders for the Ramadan days among [fajrs] (Fajr
  /// time of each of the coming days, today first).
  Future<void> syncSuhoor(List<DateTime> fajrs) async {
    if (listEquals(fajrs, _lastFajrs)) return;
    _lastFajrs = fajrs;
    try {
      final box = await Hive.openBox(OnboardingGate.boxName);
      if (!suhoorEnabledIn(box)) {
        await _cancelSuhoor();
        return;
      }
      final l10n = localizationsFor(box.get('language') as String?);
      final format = DateFormat(l10n.hhMmA, l10n.localeName);
      final now = DateTime.now();
      for (var i = 0; i < 7; i++) {
        final id = _suhoorBaseId + i;
        final fajr = i < fajrs.length ? fajrs[i] : null;
        final at = fajr?.subtract(suhoorLead);
        if (fajr == null ||
            at == null ||
            !at.isAfter(now) ||
            HijriCalendar.fromDate(fajr).hMonth != 9) {
          await NotificationService().cancelNotification(id);
          continue;
        }
        await NotificationService().scheduleOnce(
          id: id,
          title: l10n.ramadanSuhoorNotificationTitle,
          body: l10n.ramadanSuhoorNotificationBody(format.format(fajr)),
          at: at,
          details: NotificationDetails(
            android: AndroidNotificationDetails(
              'ramadan_reminders',
              l10n.ramadanTitle,
              importance: Importance.high,
              priority: Priority.high,
              color: AppColors.emerald,
            ),
            iOS: const DarwinNotificationDetails(presentAlert: true),
          ),
        );
      }
    } catch (e) {
      debugPrint('Could not schedule suhoor reminders: $e');
    }
  }
}
