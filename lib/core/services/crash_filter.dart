/// Uncaught async errors the app recovers from on its own, so they are
/// reported to Crashlytics as non-fatal instead of as crashes.
class CrashFilter {
  const CrashFilter._();

  /// google_fonts downloads a font the first time it is used; offline (or
  /// with fonts.gstatic.com blocked) that download throws in a future nobody
  /// awaits. Text keeps rendering with the fallback font and the download is
  /// retried next time, so it is not a crash.
  static bool isRecoverable(Object error, StackTrace? stack) {
    final message = error.toString();
    if (message.contains('Failed to load font')) return true;
    // just_audio gives up a sound that another one replaced while it was
    // loading, and throws in a future of its own that nobody can await.
    if (message.contains('PlatformException(abort, Loading interrupted')) {
      return true;
    }
    // just_audio's native side went away with the Flutter engine, its
    // players released with it, before Dart could dispose of one.
    if (message.contains('MissingPluginException') &&
        message.contains('method dispose') &&
        message.contains('com.ryanheise.just_audio')) {
      return true;
    }
    final trace = stack?.toString() ?? '';
    return trace.contains('package:google_fonts/') &&
        (message.contains('SocketException') ||
            message.contains('ClientException') ||
            message.contains('HttpException'));
  }
}
