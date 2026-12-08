import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Ayah translations in the app language, from QuranEnc.com (Rowwad
/// Translation Center and partners). Fetched one surah at a time on first
/// use and kept on the device, so reading works offline afterwards.
///
/// QuranEnc allows republishing unmodified text with clear attribution and
/// the version; [attribution] gives that line. Languages without a QuranEnc
/// translation, and English (bundled), keep the bundled English text.
class QuranTranslationService {
  QuranTranslationService._();

  static final QuranTranslationService instance = QuranTranslationService._();

  /// App language code to QuranEnc translation key.
  static const Map<String, String> keys = {
    'am': 'amharic_zain',
    'az': 'azeri_musayev',
    'bn': 'bengali_rwwad',
    'bs': 'bosnian_rwwad',
    'de': 'german_bubenheim',
    'es': 'spanish_garcia',
    'fa': 'persian_ih',
    'fr': 'french_rashid',
    'gu': 'gujarati_omari',
    'ha': 'hausa_gummi',
    'hi': 'hindi_omari',
    'hr': 'croatian_rwwad',
    'id': 'indonesian_affairs',
    'ja': 'japanese_saeedsato',
    'km': 'khmer_rwwad',
    'kn': 'kannada_hamza',
    'ku': 'kurdish_bamoki',
    'ky': 'kyrgyz_hakimov',
    'lt': 'lithuanian_rwwad',
    'mk': 'macedonian_group',
    'ml': 'malayalam_kunhi',
    'nl': 'dutch_center',
    'pa': 'punjabi_arif',
    'pt': 'portuguese_nasr',
    'ro': 'romanian_project',
    'si': 'sinhalese_mahir',
    'sq': 'albanian_rwwad',
    'sr': 'serbian_rwwad',
    'sv': 'swedish_rwwad',
    'sw': 'swahili_rwwad',
    'ta': 'tamil_omar',
    'tr': 'turkish_rwwad',
    'vi': 'vietnamese_rwwad',
    'zh': 'chinese_makin',
  };

  static const _api = 'https://quranenc.com/api/v1';

  /// QuranEnc key for [languageCode], or null to keep the bundled English.
  static String? keyFor(String languageCode) =>
      keys[languageCode.split(RegExp('[-_]')).first];

  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
  final Map<String, Map<int, String>> _memory = {};
  final Map<String, Future<Map<int, String>?>> _inFlight = {};
  Map<String, dynamic>? _info;

  Future<Directory> _dir(String key) async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory('${base.path}/quran_translations/$key');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  /// Ayah number to translation for [surah] in [languageCode]; null when the
  /// language has no translation or it could not be fetched (offline).
  Future<Map<int, String>?> surah(String languageCode, int surah) {
    final key = keyFor(languageCode);
    if (key == null) return Future.value(null);
    final id = '$key/$surah';
    final cached = _memory[id];
    if (cached != null) return Future.value(cached);
    return _inFlight[id] ??= _load(key, surah).whenComplete(() {
      // Must not return the removed future: whenComplete would wait for it,
      // i.e. for itself, and never complete.
      _inFlight.remove(id);
    });
  }

  /// How many of the 114 surahs of [languageCode] are saved on the device
  /// (0 when the language uses the bundled English).
  Future<int> savedSurahCount(String languageCode) async {
    final key = keyFor(languageCode);
    if (key == null) return 0;
    try {
      final dir = await _dir(key);
      return dir
          .listSync()
          .whereType<File>()
          // Surahs only (`<n>.json`), not info.json.
          .where((f) => RegExp(r'/\d+\.json$').hasMatch(f.path))
          .length;
    } catch (_) {
      return 0;
    }
  }

  /// Saves the whole translation of [languageCode] for offline reading.
  /// Surahs already saved are skipped. [onProgress] gets the count saved so
  /// far; [isCancelled] is checked between surahs. Returns false if a surah
  /// could not be fetched (offline) or it was cancelled.
  Future<bool> downloadAll(
    String languageCode, {
    void Function(int saved)? onProgress,
    bool Function()? isCancelled,
  }) async {
    if (keyFor(languageCode) == null) return true;
    for (var number = 1; number <= 114; number++) {
      if (isCancelled?.call() ?? false) return false;
      final result = await surah(languageCode, number);
      if (result == null) return false;
      onProgress?.call(number);
    }
    return true;
  }

  /// Loads every surah of [languageCode] already saved on the device into
  /// memory, without fetching any (for search over the whole Quran).
  Future<void> warmSaved(String languageCode) async {
    final key = keyFor(languageCode);
    if (key == null) return;
    try {
      final dir = await _dir(key);
      for (var number = 1; number <= 114; number++) {
        if (_memory['$key/$number'] != null) continue;
        final file = File('${dir.path}/$number.json');
        if (!file.existsSync()) continue;
        _memory['$key/$number'] = _parse(
          jsonDecode(await file.readAsString()),
        );
      }
    } catch (e) {
      debugPrint('Quran translation $key warm-up failed: $e');
    }
  }

  /// Cached translation for [surah] if it is already on hand (no fetch).
  Map<int, String>? cachedSurah(String languageCode, int surah) {
    final key = keyFor(languageCode);
    return key == null ? null : _memory['$key/$surah'];
  }

  Future<Map<int, String>?> _load(String key, int surah) async {
    try {
      final file = File('${(await _dir(key)).path}/$surah.json');
      if (file.existsSync()) {
        final map = _parse(jsonDecode(await file.readAsString()));
        return _memory['$key/$surah'] = map;
      }
      final response = await _dio.get<Map<String, dynamic>>(
        '$_api/translation/sura/$key/$surah',
      );
      final result = response.data?['result'];
      if (result is! List || result.isEmpty) return null;
      final stored = {
        for (final row in result.cast<Map<String, dynamic>>())
          '${row['aya']}': row['translation'] as String? ?? '',
      };
      await file.writeAsString(jsonEncode(stored));
      return _memory['$key/$surah'] = _parse(stored);
    } catch (e) {
      debugPrint('Quran translation $key/$surah unavailable: $e');
      return null;
    }
  }

  static Map<int, String> _parse(dynamic json) => {
    for (final e in (json as Map).entries) int.parse('${e.key}'): '${e.value}',
  };

  /// "Title · QuranEnc.com · v1.2.3" for the translation in [languageCode].
  Future<String?> attribution(String languageCode) async {
    final key = keyFor(languageCode);
    if (key == null) return null;
    try {
      final file = File('${(await _dir(key)).path}/info.json');
      if (_info == null && file.existsSync()) {
        _info = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      }
      if (_info == null || _info!['key'] != key) {
        final response = await _dio.get<Map<String, dynamic>>(
          '$_api/translations/list',
        );
        final list = (response.data?['translations'] as List?) ?? const [];
        final entry = list.cast<Map<String, dynamic>>().firstWhere(
          (t) => t['key'] == key,
          orElse: () => const {},
        );
        if (entry.isEmpty) return 'QuranEnc.com';
        _info = {
          'key': key,
          'title': entry['title'],
          'version': entry['version'],
        };
        await file.writeAsString(jsonEncode(_info));
      }
      return '${_info!['title']} · QuranEnc.com · v${_info!['version']}';
    } catch (_) {
      return 'QuranEnc.com';
    }
  }
}
