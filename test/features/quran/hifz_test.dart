import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/domain/hifz.dart';

void main() {
  test('each ayah repeats, then the range loops', () {
    const s = HifzSettings(startIndex: 2, endIndex: 3, repeatEach: 2, rounds: 2);
    expect(s.playlist(), [2, 2, 3, 3, 2, 2, 3, 3]);
  });

  test('progress shows repetition and round', () {
    const s = HifzSettings(startIndex: 0, endIndex: 2, repeatEach: 3, rounds: 2);
    expect(s.progressAt(0), (repetition: 1, round: 1));
    expect(s.progressAt(4), (repetition: 2, round: 1));
    expect(s.progressAt(9), (repetition: 1, round: 2));
  });

  test('endless rounds are capped', () {
    const s = HifzSettings(startIndex: 0, endIndex: 0, repeatEach: 1, rounds: 0);
    expect(s.playlist().length, HifzSettings.endlessRounds);
  });
}
