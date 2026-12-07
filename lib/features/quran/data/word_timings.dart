import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// When each word of an ayah is recited in the app's ayah audio (Mishary
/// Alafasy, the same recordings the player streams).
///
/// `assets/json/word_timings.json` maps a surah number to one entry per
/// ayah: null when the timings don't fit the audio or the text, else a flat
/// list of `[token, startMs, endMs]` triples in recitation order, where
/// `token` indexes the ayah's Arabic text split on whitespace (see
/// [WordTimings.tokensOf]).
class WordTimings {
  WordTimings._();

  static Map<String, List<List<int>?>>? _data;
  static Future<void>? _loading;

  static bool get isLoaded => _data != null;

  /// Loads the table once; later calls return the same future.
  static Future<void> ensureLoaded() => _loading ??= _load();

  static Future<void> _load() async {
    try {
      final raw = await rootBundle.loadString('assets/json/word_timings.json');
      _data = await compute(_parse, raw);
    } catch (e) {
      debugPrint('Word timings unavailable: $e');
      _data = const {};
    }
  }

  static Map<String, List<List<int>?>> _parse(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return json.map(
      (surah, ayahs) => MapEntry(surah, [
        for (final ayah in ayahs as List<dynamic>)
          ayah == null ? null : List<int>.from(ayah as List<dynamic>),
      ]),
    );
  }

  /// Timings of one ayah, or null when unknown or not loaded yet.
  static List<int>? of(int surah, int ayah) {
    final ayahs = _data?['$surah'];
    if (ayahs == null || ayah < 1 || ayah > ayahs.length) return null;
    return ayahs[ayah - 1];
  }

  /// The ayah text split the way the timing tokens count it.
  static List<String> tokensOf(String text) =>
      text.trim().split(RegExp(r'\s+'));

  /// Token being recited at [ms]: the last word that has started, so the
  /// highlight stays on a word through the short pauses between words.
  /// Null before the first word.
  static int? tokenAt(List<int> timings, int ms) {
    final count = timings.length ~/ 3;
    var lo = 0;
    var hi = count - 1;
    var found = -1;
    while (lo <= hi) {
      final mid = (lo + hi) >> 1;
      if (timings[mid * 3 + 1] <= ms) {
        found = mid;
        lo = mid + 1;
      } else {
        hi = mid - 1;
      }
    }
    return found < 0 ? null : timings[found * 3];
  }
}
