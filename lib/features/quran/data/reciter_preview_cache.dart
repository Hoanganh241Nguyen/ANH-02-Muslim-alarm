import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'reciters.dart';

/// Keeps each reciter's preview sample (one short ayah, a few dozen KB) on
/// disk, so "listen" in the reciter picker plays at once instead of waiting
/// 1-2 s for the stream. [prefetch] fetches the missing ones in the
/// background when the picker opens; [fileFor] is used on tap.
class ReciterPreviewCache {
  ReciterPreviewCache._();
  static final ReciterPreviewCache instance = ReciterPreviewCache._();

  static const _concurrency = 4;
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
  final Set<String> _fetching = {};
  String? _dir;

  Future<String?> _dirPath() async {
    if (_dir != null) return _dir;
    try {
      final base = await getApplicationSupportDirectory();
      final dir = Directory('${base.path}/reciter_preview');
      if (!dir.existsSync()) dir.createSync(recursive: true);
      return _dir = dir.path;
    } catch (e) {
      debugPrint('[ReciterPreview] no cache dir: $e');
      return null;
    }
  }

  File _file(String dir, Reciter r) => File('$dir/${r.id}.mp3');

  /// The saved sample of [reciter], or null while it is not on disk yet.
  Future<File?> fileFor(Reciter reciter) async {
    final dir = await _dirPath();
    if (dir == null) return null;
    final file = _file(dir, reciter);
    return file.existsSync() && file.lengthSync() > 0 ? file : null;
  }

  /// Fetches the samples not saved yet, [first] (e.g. the reciters on
  /// screen) before the rest, a few at a time. Failures are skipped: that
  /// reciter then streams on tap as before.
  Future<void> prefetch(List<Reciter> reciters, int ayah) async {
    final dir = await _dirPath();
    if (dir == null) return;
    final queue = [
      for (final r in reciters)
        if (!_file(dir, r).existsSync() && !_fetching.contains(r.id)) r,
    ];
    Future<void> worker() async {
      while (queue.isNotEmpty) {
        final r = queue.removeAt(0);
        _fetching.add(r.id);
        final file = _file(dir, r);
        final part = '${file.path}.part';
        try {
          await _dio.download(r.remoteUrl(ayah), part);
          await File(part).rename(file.path);
        } catch (e) {
          debugPrint('[ReciterPreview] ${r.id} failed: $e');
          try {
            final leftover = File(part);
            if (leftover.existsSync()) leftover.deleteSync();
          } catch (_) {}
        } finally {
          _fetching.remove(r.id);
        }
      }
    }

    await Future.wait([for (var i = 0; i < _concurrency; i++) worker()]);
  }
}
