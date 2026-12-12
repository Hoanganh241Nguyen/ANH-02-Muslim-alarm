import 'prayer_time.dart';

/// A time of day with its own alert settings (PrayerAlertPage): the five
/// prayers and sunrise. Sunrise is no prayer, so it is not a [PrayerType]: it
/// is never tracked, counted or shown as "next", and it is off until chosen.
enum AlertTime {
  fajr(PrayerType.fajr),
  sunrise(null),
  dhuhr(PrayerType.dhuhr),
  asr(PrayerType.asr),
  maghrib(PrayerType.maghrib),
  isha(PrayerType.isha);

  const AlertTime(this.prayer);

  final PrayerType? prayer;

  static AlertTime of(PrayerType prayer) =>
      values.firstWhere((t) => t.prayer == prayer);

  /// The English name native alarms are keyed by ("Fajr", "Sunrise").
  String get alarmName => name[0].toUpperCase() + name.substring(1);

  /// Last digit of the alarm ids: the prayers have 0 to 4.
  int get alarmIndex => prayer?.index ?? PrayerType.values.length;

  static bool isSunrise(String alarmName) =>
      alarmName.toLowerCase() == sunrise.name;
}
