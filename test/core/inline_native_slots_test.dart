import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/inline_native_slots.dart';

void main() {
  test('every item appears once, ads after every interval, max 3', () {
    for (final n in [0, 3, 5, 6, 12, 23, 40]) {
      final s = InlineNativeSlots(itemCount: n, interval: 5);
      final items = [
        for (var r = 0; r < s.rowCount; r++)
          if (!s.isAd(r)) s.itemAt(r),
      ];
      expect(items, List.generate(n, (i) => i), reason: 'n=$n');
      expect(s.adCount, lessThanOrEqualTo(3));
      if (s.rowCount > 0) expect(s.isAd(s.rowCount - 1), isFalse);
    }
    expect(const InlineNativeSlots(itemCount: 5, interval: 5).adCount, 0);
    const long = InlineNativeSlots(itemCount: 23, interval: 5);
    expect(long.adCount, 3);
    // First ad right after the 1st item, then after the 6th and 11th.
    expect([for (var r = 0; r < long.rowCount; r++) if (long.isAd(r)) r],
        [1, 7, 13]);
  });
}
