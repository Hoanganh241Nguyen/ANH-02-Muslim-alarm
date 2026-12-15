// ignore_for_file: implementation_imports
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:h01_muslim_alarm/core/ads/ad_preloader.dart';
import 'package:h01_muslim_alarm/core/ads/ad_unit_ids.dart';
import 'package:h01_muslim_alarm/core/ads/ads_service.dart';
import 'package:h01_muslim_alarm/core/ads/base_native_ad.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';

class _Rc implements RemoteConfigService {
  @override
  bool isNativeAdEnabled(ScreenAds type) => true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Counts the native requests that really reach the ads SDK.
void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final preloader = AdPreloader.instance;
  var requests = 0;

  /// Error code the fake SDK answers with; null = the ad loads.
  int? failWith;

  Future<void> event(int adId, String name, [Object? error]) =>
      messenger.handlePlatformMessage(
        instanceManager.channel.name,
        instanceManager.channel.codec.encodeMethodCall(
          MethodCall('onAdEvent', {
            'adId': adId,
            'eventName': name,
            'loadAdError': ?error,
          }),
        ),
        (_) {},
      );

  setUp(() {
    requests = 0;
    failWith = null;
    AdsService.instance.enabled = true;
    sl.registerSingleton<RemoteConfigService>(_Rc());
    messenger.setMockMethodCallHandler(instanceManager.channel, (call) async {
      if (call.method != 'loadNativeAd') return null;
      requests++;
      final id = (call.arguments as Map)['adId'] as int;
      final code = failWith;
      Future<void>.delayed(const Duration(milliseconds: 100), () {
        code == null
            ? event(id, 'onAdLoaded')
            : event(
                id,
                'onAdFailedToLoad',
                LoadAdError(code, 'test', 'test', null),
              );
      });
      return null;
    });
  });

  tearDown(() async {
    preloader.debugReset();
    messenger.setMockMethodCallHandler(instanceManager.channel, null);
    await sl.reset();
  });

  testWidgets('one spare is enough for Home and the page it opened', (
    tester,
  ) async {
    preloader.keepPinnedSpare(prefer: ScreenAds.home);
    preloader.keepPinnedSpare(prefer: ScreenAds.quranListCollap);
    await preloader.preloadNative(ScreenAds.home);
    await preloader.preloadNative(ScreenAds.quranListCollap);
    await tester.pump(const Duration(seconds: 1));
    expect(requests, 1);

    // The page opens on it, at once; Home's way back asks for the next one.
    expect(preloader.takeNative(ScreenAds.quranListCollap)?.readyAd, isNotNull);
    preloader.keepPinnedSpare(prefer: ScreenAds.home);
    await tester.pump(const Duration(seconds: 1));
    expect(requests, 2);
    expect(preloader.takeNative(ScreenAds.home)?.readyAd, isNotNull);
  });

  Future<bool> gaveUp(WidgetTester tester) async {
    var unavailable = false;
    await tester.pumpWidget(
      MaterialApp(
        home: BaseNativeAd(
          type: ScreenAds.home,
          height: 300,
          retries: 1,
          onUnavailable: () => unavailable = true,
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 2));
    return unavailable;
  }

  testWidgets('a no fill costs one request', (tester) async {
    failWith = 3;
    expect(await gaveUp(tester), isTrue);
    expect(requests, 1);
  });

  testWidgets('a bad answer is asked once more', (tester) async {
    failWith = 0;
    expect(await gaveUp(tester), isTrue);
    expect(requests, 2);
  });

  testWidgets('a preload without fill is not repeated by its screen', (
    tester,
  ) async {
    failWith = 3;
    await preloader.preloadNative(ScreenAds.home);
    await tester.pump(const Duration(seconds: 1));
    expect(await gaveUp(tester), isTrue);
    expect(requests, 1);
  });
}
