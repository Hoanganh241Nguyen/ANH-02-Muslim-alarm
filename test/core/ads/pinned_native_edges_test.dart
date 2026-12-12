import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/ad_shimmer.dart';
import 'package:h01_muslim_alarm/core/ads/ad_unit_ids.dart';
import 'package:h01_muslim_alarm/core/ads/home_native_overlay.dart';
import 'package:h01_muslim_alarm/core/ads/prayer_screen_ads.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';

class _Remote implements RemoteConfigService {
  @override
  bool get adsGlobalOn => true;
  @override
  bool isNativeAdEnabled(ScreenAds type) => true;
  @override
  bool isBannerAdEnabled(ScreenAds type) => false;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The large native (here its shimmer: the ad never answers) touches the left,
/// right and bottom edges of the screen.
void main() {
  setUp(() {
    sl.registerSingleton<RemoteConfigService>(_Remote());
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
          'plugins.flutter.io/google_mobile_ads',
          (_) async => const StandardMethodCodec().encodeSuccessEnvelope(null),
        );
  });
  tearDown(() => sl.reset());

  const screen = Size(390, 800);

  Future<void> show(WidgetTester tester, Widget page, double inset) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = screen;
    tester.view.padding = FakeViewPadding(bottom: inset);
    tester.view.viewPadding = FakeViewPadding(bottom: inset);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(home: page));
    await tester.pump(const Duration(milliseconds: 200));
  }

  for (final inset in [0.0, 24.0]) {
    for (final type in [
      ScreenAds.qada,
      ScreenAds.prayerAlert,
      ScreenAds.giftWheel,
    ]) {
      testWidgets('${type.name}, system bar $inset', (tester) async {
        await show(
          tester,
          PrayerScreenAds(
            nativeType: type,
            bannerType: type,
            child: const SizedBox.expand(),
          ),
          inset,
        );
        final card = tester.getRect(find.byType(AdShimmer));
        expect(card.left, 0);
        expect(card.right, screen.width);
        expect(card.bottom, screen.height - inset);
        // The strip under it has the ad's color, down to the edge.
        final footer = tester.getRect(find.byType(PinnedAdFooter));
        expect(footer, Rect.fromLTRB(0, card.bottom, 390, 800));
        await tester.pumpWidget(const SizedBox());
      });
    }
  }

  testWidgets('Home', (tester) async {
    await show(
      tester,
      const Scaffold(
        body: HomeNativeOverlay(),
        bottomNavigationBar: PinnedAdFooter(),
      ),
      24,
    );
    final card = tester.getRect(find.byType(AdShimmer));
    expect(card, const Rect.fromLTRB(0, 476, 390, 776));
    await tester.pumpWidget(const SizedBox());
  });
}
