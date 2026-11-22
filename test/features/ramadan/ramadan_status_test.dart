import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/ramadan/ramadan_service.dart';

void main() {
  test('before Ramadan: counts down to the coming one', () {
    final s = RamadanService.statusFor(DateTime(2026, 11, 22));
    expect(s.inRamadan, isFalse);
    expect(s.hijriYear, 1448);
    // Ramadan 1448 starts around 8 Feb 2027 (tabular calendar may differ
    // by a day from local sighting).
    expect(s.daysUntil, inInclusiveRange(76, 80));
    expect(s.length, inInclusiveRange(29, 30));
  });

  test('during Ramadan: day of the month', () {
    final s = RamadanService.statusFor(DateTime(2027, 2, 20));
    expect(s.inRamadan, isTrue);
    expect(s.day, inInclusiveRange(11, 14));
    expect(s.daysUntil, 0);
  });
}
