import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/crash_filter.dart';

void main() {
  test('google_fonts download failure is recoverable', () {
    final error = Exception(
      'Failed to load font with url https://fonts.gstatic.com/s/a/x.ttf: '
      "ClientException with SocketException: Failed host lookup: 'fonts.gstatic.com'",
    );
    expect(CrashFilter.isRecoverable(error, StackTrace.empty), isTrue);
  });

  test('network error thrown inside google_fonts is recoverable', () {
    final stack = StackTrace.fromString(
      '#0 _httpFetchFontAndSaveToDevice '
      '(package:google_fonts/src/google_fonts_base.dart:268)',
    );
    expect(
      CrashFilter.isRecoverable(
        Exception('SocketException: Failed host lookup'),
        stack,
      ),
      isTrue,
    );
  });

  test('other errors stay fatal', () {
    expect(CrashFilter.isRecoverable(StateError('boom'), null), isFalse);
    final stack = StackTrace.fromString(
      '#0 main (package:h01_muslim_alarm/main.dart:10)',
    );
    expect(
      CrashFilter.isRecoverable(Exception('SocketException'), stack),
      isFalse,
    );
  });
}
