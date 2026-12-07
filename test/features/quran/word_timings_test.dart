import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/data/word_timings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('tokenAt follows the recitation and holds through pauses', () {
    const t = [0, 30, 360, 1, 370, 1050, 2, 1060, 1640];
    expect(WordTimings.tokenAt(t, 0), isNull);
    expect(WordTimings.tokenAt(t, 30), 0);
    expect(WordTimings.tokenAt(t, 365), 0);
    expect(WordTimings.tokenAt(t, 700), 1);
    expect(WordTimings.tokenAt(t, 99999), 2);
  });

  test('every timed token exists in the ayah text', () async {
    await WordTimings.ensureLoaded();
    final ayahs =
        jsonDecode(File('assets/json/ayah_full.json').readAsStringSync())
            as List<dynamic>;
    var timed = 0;
    for (final a in ayahs.cast<Map<String, dynamic>>()) {
      final t = WordTimings.of(a['idSurah'] as int, a['numberInSurah'] as int);
      if (t == null) continue;
      timed++;
      final tokens = WordTimings.tokensOf(a['arabic'] as String);
      for (var i = 0; i < t.length; i += 3) {
        expect(t[i], lessThan(tokens.length));
      }
    }
    expect(timed, greaterThan(6200));
  });
}
