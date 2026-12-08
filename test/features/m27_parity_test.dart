import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/home/presentation/pages/location_picker_page.dart';
import 'package:h01_muslim_alarm/features/quran/presentation/pages/ayah_search_page.dart';
import 'package:h01_muslim_alarm/core/services/islamic_reminders_service.dart';

void main() {
  test('Arabic search ignores harakat and alef variants', () {
    final verse = normalizeArabic('ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ');
    expect(verse.contains(normalizeArabic('الحمد لله')), isTrue);
    expect(verse.contains(normalizeArabic('رب العلمين')), isTrue);
  });

  test('transliteration search ignores apostrophes and case', () {
    expect(
      normalizeLatin("Alhamdu lillaahi Rabbil 'aalameen").contains(
        normalizeLatin('rabbil aalameen'),
      ),
      isTrue,
    );
  });

  test('city search folds diacritics', () {
    expect(WorldCities.fold('São Paulo'), 'sao paulo');
    expect(WorldCities.fold('Hà Nội'), 'ha noi');
    expect(WorldCities.fold('Đà Nẵng'), 'da nang');
  });

  test('pre-prayer ids stay in their own range', () {
    final ids = {
      for (var d = 0; d < 7; d++)
        for (var p = 0; p < 5; p++) IslamicRemindersService.prePrayerIdFor(d, p),
    };
    expect(ids.length, 35);
    expect(ids.every((id) => id >= 8300 && id < 8400), isTrue);
  });
}
