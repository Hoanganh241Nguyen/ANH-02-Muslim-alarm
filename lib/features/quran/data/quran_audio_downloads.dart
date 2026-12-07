import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'reciters.dart';

/// Quran audio of the chosen [reciter]: one mp3 per ayah, streamed or saved
/// on the device a surah at a time (each reciter in its own folder).
///
/// Playback asks [uriFor] for each ayah and gets the saved file when there
/// is one, else the stream URL, so a downloaded surah plays without network.
/// A file only appears under its final name once fully written (downloads
/// go to `.part` first), so a half-finished download never plays.
class QuranAudioDownloads extends ChangeNotifier {
  QuranAudioDownloads._();
  static final QuranAudioDownloads instance = QuranAudioDownloads._();

  static const int _parallel = 4;

  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );

  String? _root;
  Box? _box;
  static const String _boxName = 'quran_audio_downloads';
  static const String _kReciter = 'reciter';

  /// Saved surahs of Alafasy keep the key used before reciters existed.
  static String _surahsKey(String reciterId) =>
      reciterId == Reciters.alafasy.id ? 'surahs' : 'surahs:$reciterId';

  Reciter _reciter = Reciters.alafasy;

  /// Reciter id -> surahs whose every ayah is saved.
  final Map<String, Set<int>> _done = {};
  final Map<int, double> _progress = {};
  final Map<int, CancelToken> _tokens = {};
  bool _downloadingAll = false;
  bool _stopAll = false;
  final Set<int> _userCancelled = {};

  /// The reciter the player uses and downloads are for.
  Reciter get reciter => _reciter;

  /// Name shown as the artist in the media notification.
  String get reciterName => _reciter.name;

  Set<int> _doneOf(String reciterId) =>
      _done.putIfAbsent(reciterId, () => <int>{});

  /// Surahs of the current reciter saved on the device.
  Set<int> get downloadedSurahs => Set.unmodifiable(_doneOf(_reciter.id));

  /// Surahs saved for [reciterId].
  int downloadedCountOf(String reciterId) => _doneOf(reciterId).length;

  bool isDownloaded(int surah) => _doneOf(_reciter.id).contains(surah);

  /// 0..1 while [surah] is downloading, else null.
  double? progressOf(int surah) => _progress[surah];

  bool isDownloading(int surah) => _progress.containsKey(surah);

  /// Surahs saved or on their way, every reciter together: what counts
  /// against the free limit.
  int get usedSlots =>
      _done.values.fold(0, (sum, s) => sum + s.length) + _progress.length;

  /// A "download all" run is going.
  bool get downloadingAll => _downloadingAll;

  String? _dirOf(String reciterId) =>
      _root == null ? null : '$_root/$reciterId';

  Future<void> init() async {
    try {
      final base = await getApplicationSupportDirectory();
      _root = '${base.path}/quran_audio';
      _box = await Hive.openBox(_boxName);
      _reciter = Reciters.byId(_box!.get(_kReciter) as String?);
      _done.clear();
      for (final r in Reciters.all) {
        final saved = (_box!.get(_surahsKey(r.id)) as List?)?.whereType<int>();
        if (saved != null && saved.isNotEmpty) _done[r.id] = saved.toSet();
      }
      _ensureDir(_reciter.id);
    } catch (e) {
      debugPrint('[QuranAudio] init failed: $e');
    }
  }

  void _ensureDir(String reciterId) {
    final path = _dirOf(reciterId);
    if (path == null) return;
    final dir = Directory(path);
    if (!dir.existsSync()) dir.createSync(recursive: true);
  }

  /// Switches the reciter (downloads under way stop: they were for the
  /// previous one). The caller rebuilds the playlist.
  Future<void> setReciter(Reciter reciter) async {
    if (reciter.id == _reciter.id) return;
    cancelAll();
    _reciter = reciter;
    _ensureDir(reciter.id);
    try {
      await _box?.put(_kReciter, reciter.id);
    } catch (_) {}
    notifyListeners();
  }

  /// The saved file of [globalAyah] when there is one, else its stream URL.
  Uri uriFor(int globalAyah) {
    final dir = _dirOf(_reciter.id);
    if (dir != null) {
      final file = File('$dir/$globalAyah.mp3');
      if (file.existsSync()) return Uri.file(file.path);
    }
    return Uri.parse(_reciter.remoteUrl(globalAyah));
  }

  /// Downloads every ayah of [surah] ([globalAyahs] = their global numbers)
  /// for the current reciter. Returns false if it failed or was cancelled;
  /// the ayahs already saved stay, so a retry only fetches the rest.
  Future<bool> downloadSurah(int surah, List<int> globalAyahs) async {
    final reciter = _reciter;
    final dir = _dirOf(reciter.id);
    if (dir == null || globalAyahs.isEmpty) return false;
    if (_doneOf(reciter.id).contains(surah)) return true;
    if (_progress.containsKey(surah)) return false;
    _ensureDir(reciter.id);

    final token = CancelToken();
    _tokens[surah] = token;
    _userCancelled.remove(surah);
    _progress[surah] = 0;
    notifyListeners();

    final queue = [...globalAyahs.reversed];
    var finished = 0;
    var ok = true;

    Future<void> worker() async {
      while (ok && queue.isNotEmpty) {
        final ayah = queue.removeLast();
        final file = File('$dir/$ayah.mp3');
        if (!file.existsSync()) {
          final part = '${file.path}.part';
          try {
            await _dio.download(
              reciter.remoteUrl(ayah),
              part,
              cancelToken: token,
            );
            await File(part).rename(file.path);
          } catch (e) {
            ok = false;
            if (!token.isCancelled) token.cancel();
            try {
              final leftover = File(part);
              if (leftover.existsSync()) leftover.deleteSync();
            } catch (_) {}
            return;
          }
        }
        finished++;
        // Switched reciter mid-way: this run was cancelled, stop reporting.
        if (_tokens[surah] == token) {
          _progress[surah] = finished / globalAyahs.length;
          notifyListeners();
        }
      }
    }

    await Future.wait(List.generate(_parallel, (_) => worker()));
    if (_tokens[surah] == token) {
      _progress.remove(surah);
      _tokens.remove(surah);
    }
    if (ok) {
      _doneOf(reciter.id).add(surah);
      await _save(reciter.id);
    }
    notifyListeners();
    return ok;
  }

  /// Downloads every surah not saved yet, one after another ([bySurah] =
  /// surah number to its global ayah numbers). Stops at the first failure
  /// (usually no network) or when [cancelAll] is called.
  Future<bool> downloadAll(Map<int, List<int>> bySurah) async {
    if (_downloadingAll) return false;
    _downloadingAll = true;
    _stopAll = false;
    notifyListeners();
    var ok = true;
    final surahs = bySurah.keys.toList()..sort();
    for (final surah in surahs) {
      if (_stopAll) {
        ok = false;
        break;
      }
      if (isDownloaded(surah)) continue;
      if (!await downloadSurah(surah, bySurah[surah]!)) {
        ok = false;
        break;
      }
    }
    _downloadingAll = false;
    notifyListeners();
    return ok;
  }

  void cancel(int surah) {
    final token = _tokens[surah];
    if (token == null) return;
    _userCancelled.add(surah);
    token.cancel();
  }

  /// Whether the last failed download of [surah] (or the "download all"
  /// run, for [surah] null) was stopped by the user rather than the network.
  /// Reading it clears it.
  bool takeCancelled([int? surah]) =>
      surah == null ? _stopAll : _userCancelled.remove(surah);

  void cancelAll() {
    _stopAll = true;
    _userCancelled.addAll(_tokens.keys);
    for (final token in _tokens.values) {
      token.cancel();
    }
    _tokens.clear();
    _progress.clear();
  }

  /// Removes the saved audio of [surah] for the current reciter.
  Future<void> delete(int surah, List<int> globalAyahs) async {
    cancel(surah);
    final dir = _dirOf(_reciter.id);
    if (dir != null) {
      for (final ayah in globalAyahs) {
        try {
          final file = File('$dir/$ayah.mp3');
          if (file.existsSync()) file.deleteSync();
        } catch (_) {}
      }
    }
    _doneOf(_reciter.id).remove(surah);
    await _save(_reciter.id);
    notifyListeners();
  }

  /// Bytes the saved audio of every reciter takes on the device.
  Future<int> usedBytes() async {
    final root = _root;
    if (root == null) return 0;
    var total = 0;
    try {
      final dir = Directory(root);
      if (!dir.existsSync()) return 0;
      await for (final entity in dir.list(recursive: true)) {
        if (entity is File && entity.path.endsWith('.mp3')) {
          total += await entity.length();
        }
      }
    } catch (_) {}
    return total;
  }

  Future<void> _save(String reciterId) async {
    try {
      await _box?.put(
        _surahsKey(reciterId),
        _doneOf(reciterId).toList()..sort(),
      );
    } catch (_) {}
  }
}
