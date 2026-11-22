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
    final trace = stack?.toString() ?? '';
    return trace.contains('package:google_fonts/') &&
        (message.contains('SocketException') ||
            message.contains('ClientException') ||
            message.contains('HttpException'));
  }
}
