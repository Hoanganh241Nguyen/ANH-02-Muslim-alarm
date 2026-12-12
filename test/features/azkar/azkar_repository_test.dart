import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/azkar/data/azkar_repository.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations_en.dart';

void main() {
  final categories = AzkarRepository.parse(
    File(AzkarRepository.assetPath).readAsStringSync(),
  );

  test('bundled azkar load with text and counts', () {
    expect(categories.first.key, 'morning');
    expect(categories.map((c) => c.key), contains('iftar'));
    for (final c in categories) {
      expect(c.items, isNotEmpty, reason: c.key);
      for (final z in c.items) {
        expect(z.text.trim(), isNotEmpty);
        expect(z.count, greaterThanOrEqualTo(1));
        expect(z.translationFor('en'), isNotEmpty);
      }
    }
  });

  test('every category has card artwork of its own', () {
    final arts = [for (final c in categories) c.art];
    expect(arts, everyElement(isNotNull));
    expect(arts.toSet(), hasLength(arts.length));
  });

  test('falls back to English when the language has no translation', () {
    final z = categories.first.items.first;
    expect(z.translationFor('vi'), z.translationFor('en'));
    expect(z.translationFor('ru'), isNot(z.translationFor('en')));
  });

  test('every category has a translated title', () {
    final l10n = AppLocalizationsEn();
    for (final c in categories) {
      expect(c.title(l10n), isNot(c.key), reason: c.key);
    }
  });
}
