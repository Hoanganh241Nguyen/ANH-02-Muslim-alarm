import 'dart:convert';

import 'package:adhan/adhan.dart';

import '../../features/home/domain/entities/prayer_time.dart';

/// Months of athan times handed to Android, which keeps setting the next
/// week of alarms from them while the app is not opened (AdhanPlan.kt).
/// Opening the app replaces the plan.
abstract final class AdhanPlan {
  static const days = 180;

  /// Each prayer's times from [from]'s day on, in milliseconds since the
  /// epoch. Stops early at a day with no computable times (polar regions).
  static Map<PrayerType, List<int>> times({
    required Coordinates coordinates,
    required CalculationParameters params,
    required DateTime from,
    int days = days,
  }) {
    final result = {for (final type in PrayerType.values) type: <int>[]};
    for (var i = 0; i < days; i++) {
      // By calendar day: adding 24 h skips or repeats one at a clock change.
      final date = DateTime(from.year, from.month, from.day + i);
      final List<DateTime> day;
      try {
        final p = PrayerTimes(coordinates, DateComponents.from(date), params);
        day = [p.fajr, p.dhuhr, p.asr, p.maghrib, p.isha];
      } catch (_) {
        break;
      }
      for (final type in PrayerType.values) {
        result[type]!.add(day[type.index].millisecondsSinceEpoch);
      }
    }
    return result;
  }

  /// Sunrise on the same days, for those who turned its alert on.
  static List<int> sunriseTimes({
    required Coordinates coordinates,
    required CalculationParameters params,
    required DateTime from,
  }) {
    final result = <int>[];
    for (var i = 0; i < days; i++) {
      final date = DateTime(from.year, from.month, from.day + i);
      try {
        final p = PrayerTimes(coordinates, DateComponents.from(date), params);
        result.add(p.sunrise.millisecondsSinceEpoch);
      } catch (_) {
        break;
      }
    }
    return result;
  }

  /// The JSON AdhanPlan.kt reads. [prayers] leaves out the silent ones.
  static String encode({
    required String soundAsset,
    required String quote,
    required String body,
    required String dismissLabel,
    required String snoozeLabel,
    required String vibrateLabel,
    required List<AdhanPlanPrayer> prayers,
  }) => jsonEncode({
    'soundAsset': soundAsset,
    'snoozeMinutes': 10,
    'quote': quote,
    'body': body,
    'dismissLabel': dismissLabel,
    'snoozeLabel': snoozeLabel,
    'vibrateLabel': vibrateLabel,
    'prayers': [
      for (final p in prayers)
        {
          'index': p.index,
          'prayerName': p.name,
          'prayerNameLocalized': p.localizedName,
          'alarmTitle': p.alarmTitle,
          'vibrateOnly': p.vibrateOnly,
          'vibrate': p.vibrate,
          'soundAsset': ?p.soundAsset,
          'picture': ?p.picture,
          'prayedLabel': ?p.prayedLabel,
          'times': p.times,
        },
    ],
  });
}

class AdhanPlanPrayer {
  const AdhanPlanPrayer({
    required this.index,
    required this.name,
    required this.localizedName,
    required this.alarmTitle,
    required this.vibrateOnly,
    this.vibrate = true,
    this.soundAsset,
    this.picture,
    this.prayedLabel,
    required this.times,
  });

  /// PrayerType.index, or AlertTime.alarmIndex for sunrise.
  final int index;

  /// The English name native alarms are keyed by ("Fajr").
  final String name;
  final String localizedName;
  final String alarmTitle;
  final bool vibrateOnly;
  final bool vibrate;

  /// This prayer's own sound; null for the plan's one.
  final String? soundAsset;

  /// On the chime's notification (PrayerReminder.kt).
  final String? picture;

  /// The notification's "mark as prayed" button; null leaves it out.
  final String? prayedLabel;
  final List<int> times;
}
