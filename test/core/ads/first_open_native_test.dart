import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/ad_policy.dart';
import 'package:h01_muslim_alarm/core/ads/ad_preloader.dart';
import 'package:h01_muslim_alarm/core/ads/ad_unit_ids.dart';
import 'package:h01_muslim_alarm/core/ads/ads_service.dart';
import 'package:h01_muslim_alarm/core/ads/native_fullscreen_ad_page.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';

class _Rc implements RemoteConfigService {
  @override
  bool isNativeAdEnabled(ScreenAds type) => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The full screen native of the first launch (docs/ads_plan.md).
void main() {
  setUp(() {
    AdsService.instance.enabled = false;
    sl.registerSingleton<RemoteConfigService>(_Rc());
  });
  tearDown(() async {
    AdsService.instance.enabled = true;
    await sl.reset();
  });

  test('it is a full screen native that no other screen takes', () {
    expect(ScreenAds.firstOpen.nativeFactory, NativeAdFactoryId.fullscreen);
    expect(ScreenAds.firstOpen.nativePool, isNull);
    expect(ScreenAds.firstOpen.nativeAdUnitId, isNotEmpty);
  });

  test('the splash does not wait when nothing is loading', () async {
    expect(
      await AdPreloader.instance.firstOpenNative(const Duration(seconds: 3)),
      isNull,
    );
  });

  testWidgets('without an ad the next screen opens at once', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: NativeFullscreenAdPage(
          nextScreen: Text('onboarding'),
          type: ScreenAds.firstOpen,
          countedAs: FullscreenAd.interAfterSplash,
          buildBehind: false,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('onboarding'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);
  });
}
