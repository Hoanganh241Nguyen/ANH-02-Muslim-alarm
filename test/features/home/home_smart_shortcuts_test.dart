import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/home/domain/entities/prayer_time.dart';
import 'package:h01_muslim_alarm/features/home/presentation/widgets/home_smart_shortcuts.dart';

void main() {
  final day = DateTime(2026, 11, 22);
  final times = {
    PrayerType.fajr: day.add(const Duration(hours: 5)),
    PrayerType.dhuhr: day.add(const Duration(hours: 12)),
    PrayerType.asr: day.add(const Duration(hours: 15)),
    PrayerType.maghrib: day.add(const Duration(hours: 18)),
    PrayerType.isha: day.add(const Duration(hours: 19, minutes: 30)),
  };
  String at(int h) =>
      HomeSmartShortcuts.azkarKeyFor(day.add(Duration(hours: h)), times);

  test('azkar shortcut follows the prayer times', () {
    expect(at(3), 'sleep'); // before Fajr
    expect(at(8), 'morning');
    expect(at(16), 'evening');
    expect(at(21), 'sleep');
  });
}
