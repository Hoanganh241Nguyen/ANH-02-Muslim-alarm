import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/home_widget/widget_prompt.dart';

void main() {
  final now = DateTime(2026, 11, 22, 12);

  test('first ask is due right away', () {
    expect(WidgetPrompt.isDue(count: 0, now: now), isTrue);
  });

  test('second ask waits three days', () {
    expect(
      WidgetPrompt.isDue(
        count: 1,
        last: now.subtract(const Duration(days: 2)),
        now: now,
      ),
      isFalse,
    );
    expect(
      WidgetPrompt.isDue(
        count: 1,
        last: now.subtract(const Duration(days: 3)),
        now: now,
      ),
      isTrue,
    );
  });

  test('never more than twice', () {
    expect(
      WidgetPrompt.isDue(
        count: 2,
        last: now.subtract(const Duration(days: 30)),
        now: now,
      ),
      isFalse,
    );
  });
}
