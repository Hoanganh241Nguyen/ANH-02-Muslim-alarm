import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

extension QuietDispose on AudioPlayer {
  /// [dispose] for a page that is closing: never throws. When the Flutter
  /// engine is going away, just_audio's native side can be gone first and
  /// its dispose call then fails (MissingPluginException); the native player
  /// was released with it, so there is nothing left to do.
  Future<void> disposeQuietly() async {
    try {
      await dispose();
    } catch (e) {
      debugPrint('Audio player was already released: $e');
    }
  }
}
