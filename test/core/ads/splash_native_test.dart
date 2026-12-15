// ignore_for_file: implementation_imports

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:h01_muslim_alarm/core/ads/ad_policy.dart';
import 'package:h01_muslim_alarm/core/ads/ad_preloader.dart';
import 'package:h01_muslim_alarm/core/ads/ad_unit_ids.dart';
import 'package:h01_muslim_alarm/core/ads/ads_service.dart';
import 'package:h01_muslim_alarm/core/ads/native_fullscreen_ad_page.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';

class _Rc implements RemoteConfigService {
  @override
  bool get adsGlobalOn => true;
  @override
  bool isNativeAdEnabled(ScreenAds type) => true;
  @override
  int get gapInterInterSeconds => 45;
  @override
  int get gapInterOpenSeconds => 45;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The full screen native of the even app opens (docs/ads_plan.md).
void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final showing = AdsService.instance.fullScreenShowing;
  final requested = <int>[];

  Future<void> loaded(int adId) => messenger.handlePlatformMessage(
    instanceManager.channel.name,
    instanceManager.channel.codec.encodeMethodCall(
      MethodCall('onAdEvent', {'adId': adId, 'eventName': 'onAdLoaded'}),
    ),
    (_) {},
  );

  setUp(() {
    requested.clear();
    AdsService.instance.enabled = true;
    sl.registerSingleton<RemoteConfigService>(_Rc());
    messenger.setMockMethodCallHandler(instanceManager.channel, (call) async {
      if (call.method == 'loadNativeAd') {
        requested.add((call.arguments as Map)['adId'] as int);
      }
      return null;
    });
  });

  tearDown(() async {
    showing.value = false;
    AdPreloader.instance.debugReset();
    messenger.setMockMethodCallHandler(instanceManager.channel, null);
    await sl.reset();
  });

  test('the even app opens from the 4th on', () {
    final opens = [
      for (var n = 1; n <= 10; n++)
        if (AdPolicy.nativeFollowsSplash(n)) n,
    ];
    expect(opens, [4, 6, 8, 10]);
  });

  var closed = 0;
  Widget page() => MaterialApp(
    home: NativeFullscreenAdPage(
      nextScreen: const Text('home'),
      buildBehind: false,
      afterSplash: true,
      onClosed: () => closed++,
    ),
  );

  testWidgets('waits under the interstitial, then shows with a close button', (
    tester,
  ) async {
    closed = 0;
    await AdPreloader.instance.preloadNative(ScreenAds.nativeFullscreen);
    await loaded(requested.single);
    showing.value = true;
    await tester.pumpWidget(page());
    await tester.pump(const Duration(seconds: 20));
    expect(find.byType(AdWidget), findsNothing);
    expect(find.text('home'), findsNothing);

    showing.value = false;
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(AdWidget), findsOneWidget);
    expect(requested, hasLength(1));

    // Back does nothing before the close button is there, then closes it.
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(closed, 0);
    await tester.pump(const Duration(seconds: 3));
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(closed, 1);
    expect(find.text('home'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('none loaded by then: straight on to Home', (tester) async {
    closed = 0;
    await AdPreloader.instance.preloadNative(ScreenAds.nativeFullscreen);
    showing.value = true;
    await tester.pumpWidget(page());
    showing.value = false;
    await tester.pump();
    await tester.pump();
    expect(find.text('home'), findsOneWidget);
    expect(closed, 1);
    expect(requested, hasLength(1));
  });

  test('nothing loading: the splash does not wait', () async {
    expect(
      await AdPreloader.instance.splashNativeReady(const Duration(seconds: 3)),
      isFalse,
    );
  });
}
