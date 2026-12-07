import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/tasbih/presentation/providers/tasbih_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('tasbih_test');
    // Answer every platform call: the support directory for path_provider,
    // an empty map for the rest (just_audio's per-player channels have random names,
    // so the click sound just stays silent).
    const codec = StandardMethodCodec();
    TestDefaultBinaryMessengerBinding
        .instance
        .defaultBinaryMessenger
        .allMessagesHandler = (channel, handler, message) async {
      final result = channel == 'plugins.flutter.io/path_provider'
          ? dir.path
          : <String, Object?>{};
      return codec.encodeSuccessEnvelope(result);
    };
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding
            .instance
            .defaultBinaryMessenger
            .allMessagesHandler =
        null;
    dir.deleteSync(recursive: true);
  });

  testWidgets('reset keeps 0 after the app reopens, today is kept', (t) async {
    await t.runAsync(() async {
      final first = TasbihProvider();
      await Future<void>.delayed(const Duration(milliseconds: 200));
      if (first.isSoundEnabled) first.toggleSound();
      for (var i = 0; i < 5; i++) {
        first.increment();
      }
      expect(first.count, 5);
      first.reset();
      expect(first.count, 0);
      // Let the debounced save reach the disk.
      await Future<void>.delayed(const Duration(milliseconds: 900));

      final reopened = TasbihProvider();
      await Future<void>.delayed(const Duration(milliseconds: 300));
      expect(reopened.count, 0);
      expect(reopened.stats.today, 5);
    });
  });
}
