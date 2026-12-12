import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/widgets/art_card.dart';

void main() {
  test('every card art is bundled and no two are the same picture', () {
    final seen = <String, CardArt>{};
    for (final art in CardArt.values) {
      final file = File(art.asset);
      expect(file.existsSync(), isTrue, reason: art.name);
      final bytes = file.readAsBytesSync().join(',');
      expect(seen[bytes], isNull, reason: art.name);
      seen[bytes] = art;
    }
  });

  test('a scene is used by one card only', () {
    final uses = <String, List<String>>{};
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      if (file.path.endsWith('art_card.dart')) continue;
      // The dialog shows the picture of the tool it opens, on purpose.
      if (file.path.endsWith('discover_service.dart')) continue;
      for (final m in RegExp(
        r'CardArt\.([a-zA-Z]+)\b(?!\.)',
      ).allMatches(file.readAsStringSync())) {
        uses.putIfAbsent(m[1]!, () => []).add(file.path);
      }
    }
    for (final art in CardArt.values) {
      expect(uses[art.name]?.length ?? 0, lessThan(2), reason: art.name);
    }
  });
}
