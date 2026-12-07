import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../features/quran/domain/entities/ayah.dart';
import '../../features/quran/domain/entities/surah.dart';
import '../l10n/localizations_lookup.dart';
import '../../features/quran/data/quran_translation_service.dart';
import 'home_widget_service.dart';

/// Feeds the "Ayah of the day" home screen widget: short, well-known verses,
/// one per day, handed over two weeks at a time.
class VerseWidgetService {
  VerseWidgetService._();

  static final VerseWidgetService instance = VerseWidgetService._();

  /// (surah, ayah) pairs short enough for a widget.
  static const verses = [
    (2, 152),
    (2, 153),
    (2, 186),
    (2, 201),
    (3, 139),
    (3, 173),
    (3, 200),
    (7, 56),
    (11, 115),
    (13, 28),
    (14, 7),
    (16, 128),
    (20, 114),
    (25, 63),
    (29, 69),
    (40, 60),
    (50, 16),
    (93, 5),
    (94, 5),
    (94, 6),
    (2, 45),
    (3, 8),
    (17, 24),
    (28, 24),
    (9, 51),
  ];

  static const days = 14;

  /// Index into [verses] for [date]; the same for everyone on a given day.
  @visibleForTesting
  static int verseIndexFor(DateTime date) {
    final epochDay =
        DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
    return epochDay % verses.length;
  }

  Future<void> update({
    required List<Ayah> ayahs,
    required List<Surah> surahs,
  }) async {
    if (!HomeWidgetService.isSupported || ayahs.isEmpty) return;
    try {
      final byKey = {for (final a in ayahs) (a.surahNumber, a.number): a};
      final names = {for (final s in surahs) s.number: s.englishName};
      final language = appLanguageCode();
      final l10n = localizationsFor(language);
      // English is bundled; other languages come from QuranEnc when it has
      // one (fetched once, then cached). Otherwise no translation line.
      final english = language.startsWith('en');
      final translations = QuranTranslationService.instance;
      final today = DateTime.now();
      final entries = <Map<String, Object>>[];
      for (var i = 0; i < days; i++) {
        final date = DateTime(today.year, today.month, today.day + i);
        final (surah, number) = verses[verseIndexFor(date)];
        final ayah = byKey[(surah, number)];
        if (ayah == null) continue;
        entries.add({
          'day': DateTime(
            date.year,
            date.month,
            date.day,
          ).millisecondsSinceEpoch,
          'arabic': ayah.text,
          'translation': english
              ? ayah.translation
              : (await translations.surah(language, surah))?[number] ?? '',
          'ref': '${names[surah] ?? 'Surah $surah'} $surah:$number',
        });
      }
      await HomeWidgetService.instance.updateVerses(
        jsonEncode({'label': l10n.verseOfTheDay, 'verses': entries}),
      );
    } catch (e) {
      debugPrint('Could not update the verse widget: $e');
    }
  }
}
