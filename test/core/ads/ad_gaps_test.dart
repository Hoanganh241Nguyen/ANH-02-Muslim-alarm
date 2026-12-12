import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/ad_gaps.dart';

void main() {
  group('AdGaps.block', () {
    final now = DateTime(2026, 12, 11, 12);
    DateTime ago(int s) => now.subtract(Duration(seconds: s));

    String? inter({DateTime? lastInter, DateTime? lastAppOpen}) => AdGaps.block(
      isInter: true,
      isAppOpen: false,
      now: now,
      lastInter: lastInter,
      lastAppOpen: lastAppOpen,
      interInterSeconds: 90,
      interOpenSeconds: 60,
    );

    String? appOpen({DateTime? lastInter, DateTime? lastAppOpen}) =>
        AdGaps.block(
          isInter: false,
          isAppOpen: true,
          now: now,
          lastInter: lastInter,
          lastAppOpen: lastAppOpen,
          interInterSeconds: 90,
          interOpenSeconds: 60,
        );

    test('nothing shown yet: no gap blocks', () {
      expect(inter(), isNull);
      expect(appOpen(), isNull);
    });

    test('inter-inter gap', () {
      expect(inter(lastInter: ago(89)), AdGaps.interInter);
      expect(inter(lastInter: ago(90)), isNull);
      expect(inter(lastInter: ago(300)), isNull);
    });

    test('app open then inter', () {
      expect(inter(lastAppOpen: ago(59)), AdGaps.appOpenThenInter);
      expect(inter(lastAppOpen: ago(60)), isNull);
    });

    test('inter then app open (the other way round)', () {
      expect(appOpen(lastInter: ago(59)), AdGaps.interThenAppOpen);
      expect(appOpen(lastInter: ago(60)), isNull);
    });

    test('an app open ad does not hold back the next app open ad here', () {
      // That is app_open_cooldown_seconds, kept by AdPolicy itself.
      expect(appOpen(lastAppOpen: ago(1)), isNull);
    });

    test('inter-inter is checked before app open-inter', () {
      expect(
        inter(lastInter: ago(10), lastAppOpen: ago(10)),
        AdGaps.interInter,
      );
    });

    test('a last show in the future (clock moved back) does not block', () {
      final future = now.add(const Duration(days: 1));
      expect(inter(lastInter: future, lastAppOpen: future), isNull);
      expect(appOpen(lastInter: future), isNull);
    });

    test('0 turns a gap off', () {
      expect(
        AdGaps.block(
          isInter: true,
          isAppOpen: false,
          now: now,
          lastInter: ago(1),
          lastAppOpen: ago(1),
          interInterSeconds: 0,
          interOpenSeconds: 0,
        ),
        isNull,
      );
    });

    test('other formats (native full screen) are not gap checked', () {
      expect(
        AdGaps.block(
          isInter: false,
          isAppOpen: false,
          now: now,
          lastInter: ago(1),
          lastAppOpen: ago(1),
          interInterSeconds: 90,
          interOpenSeconds: 60,
        ),
        isNull,
      );
    });
  });

  group('HomeNativeInterGate', () {
    const hold = Duration(seconds: 60);

    testWidgets('after an inter: banner only, native after the hold', (
      tester,
    ) async {
      var ready = 0;
      final gate = HomeNativeInterGate(onReady: () => ready++);
      gate.onReturn(interShown: true, hold: hold);
      expect(gate.skipNative, isTrue);
      expect(gate.waiting, isTrue);

      await tester.pump(const Duration(seconds: 59));
      expect(gate.skipNative, isTrue);
      expect(ready, 0);

      await tester.pump(const Duration(seconds: 1));
      expect(gate.skipNative, isFalse);
      expect(ready, 1);
      expect(gate.waiting, isFalse);
    });

    testWidgets('back without an inter: native as usual', (tester) async {
      var ready = 0;
      final gate = HomeNativeInterGate(onReady: () => ready++);
      gate.onReturn(interShown: false, hold: hold);
      expect(gate.skipNative, isFalse);
      await tester.pump(const Duration(seconds: 61));
      expect(ready, 0);
    });

    testWidgets('leaving Home during the hold cancels it', (tester) async {
      var ready = 0;
      final gate = HomeNativeInterGate(onReady: () => ready++);
      gate.onReturn(interShown: true, hold: hold);
      await tester.pump(const Duration(seconds: 30));
      gate.onLeave();
      expect(gate.skipNative, isFalse);
      await tester.pump(const Duration(seconds: 60));
      expect(ready, 0);
    });

    testWidgets('a new inter restarts the hold', (tester) async {
      var ready = 0;
      final gate = HomeNativeInterGate(onReady: () => ready++);
      gate.onReturn(interShown: true, hold: hold);
      await tester.pump(const Duration(seconds: 40));
      gate.onLeave();
      gate.onReturn(interShown: true, hold: hold);
      await tester.pump(const Duration(seconds: 40));
      expect(gate.skipNative, isTrue);
      expect(ready, 0);
      await tester.pump(const Duration(seconds: 20));
      expect(ready, 1);
    });

    testWidgets('a later return without an inter clears a pending hold', (
      tester,
    ) async {
      var ready = 0;
      final gate = HomeNativeInterGate(onReady: () => ready++);
      gate.onReturn(interShown: true, hold: hold);
      gate.onReturn(interShown: false, hold: hold);
      expect(gate.skipNative, isFalse);
      await tester.pump(const Duration(seconds: 61));
      expect(ready, 0);
    });

    testWidgets('the hold starts when the inter is closed', (tester) async {
      var ready = 0;
      final gate = HomeNativeInterGate(onReady: () => ready++);
      gate.holdWhileAdUp();
      expect(gate.skipNative, isTrue);
      await tester.pump(const Duration(minutes: 5)); // Ad still up.
      expect(ready, 0);
      expect(gate.skipNative, isTrue);
      gate.onReturn(interShown: true, hold: hold); // Closed.
      await tester.pump(const Duration(seconds: 59));
      expect(ready, 0);
      await tester.pump(const Duration(seconds: 1));
      expect(ready, 1);
    });

    testWidgets('hold 0: native at once even after an inter', (tester) async {
      final gate = HomeNativeInterGate(onReady: () {});
      gate.onReturn(interShown: true, hold: Duration.zero);
      expect(gate.skipNative, isFalse);
      expect(gate.waiting, isFalse);
    });
  });
}
