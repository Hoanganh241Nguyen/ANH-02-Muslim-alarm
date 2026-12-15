// ignore_for_file: implementation_imports
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:h01_muslim_alarm/core/ads/ad_unit_ids.dart';
import 'package:h01_muslim_alarm/core/ads/ads_service.dart';
import 'package:h01_muslim_alarm/core/ads/base_banner_ad.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';

class _Rc implements RemoteConfigService {
  @override
  bool isBannerAdEnabled(ScreenAds type) => true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// What happens to a banner on screen when a newer one is asked for, by
/// AdMob's own automatic refresh or by the app.
void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final requested = <int>[];
  final disposed = <int>[];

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
    requested.clear();
    disposed.clear();
    AdsService.instance.enabled = true;
    sl.registerSingleton<RemoteConfigService>(_Rc());
    messenger.setMockMethodCallHandler(instanceManager.channel, (call) async {
      final args = call.arguments;
      if (call.method == 'loadBannerAd') requested.add(args['adId'] as int);
      if (call.method == 'disposeAd') disposed.add(args['adId'] as int);
      return null;
    });
  });

  tearDown(() async {
    messenger.setMockMethodCallHandler(instanceManager.channel, null);
    await sl.reset();
  });

  Future<int> open(WidgetTester tester, Widget banner) async {
    await tester.pumpWidget(MaterialApp(home: banner));
    await tester.pump(const Duration(milliseconds: 200));
    await event(requested.single, 'onAdLoaded');
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(AdWidget), findsOneWidget);
    return requested.single;
  }

  const banner = BaseBannerAd(type: ScreenAds.home, useAdaptiveSize: false);

  testWidgets('AdMob refreshing the banner keeps it on screen', (tester) async {
    final id = await open(tester, banner);
    await event(id, 'onAdLoaded');
    await tester.pump();
    expect(disposed, isEmpty);
    expect(find.byType(AdWidget), findsOneWidget);
  });

  testWidgets('a refresh without fill keeps the old banner', (tester) async {
    final id = await open(tester, banner);
    await event(id, 'onAdFailedToLoad', LoadAdError(3, 't', 't', null));
    await tester.pump();
    expect(disposed, isEmpty);
    expect(find.byType(AdWidget), findsOneWidget);
  });

  const rotating = BaseBannerAd(
    type: ScreenAds.home,
    useAdaptiveSize: false,
    refreshEvery: BaseBannerAd.refreshInterval,
  );

  testWidgets('without refreshEvery the app asks for no other', (tester) async {
    await open(tester, banner);
    await tester.pump(const Duration(minutes: 5));
    expect(requested, hasLength(1));
  });

  testWidgets('a new banner slides in after a minute', (tester) async {
    final first = await open(tester, rotating);
    await tester.pump(const Duration(seconds: 58));
    expect(requested, hasLength(1));
    await tester.pump(const Duration(seconds: 2));
    expect(requested, hasLength(2));
    // The old one stays until the new one has loaded.
    expect(disposed, isEmpty);
    await event(requested.last, 'onAdLoaded');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(AdWidget), findsNWidgets(2));
    expect(disposed, isEmpty);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AdWidget), findsOneWidget);
    expect(disposed, [first]);
    await tester.pump(const Duration(seconds: 60));
    expect(requested, hasLength(3));
  });

  testWidgets('without fill the old one stays for another minute', (
    tester,
  ) async {
    await open(tester, rotating);
    await tester.pump(const Duration(seconds: 60));
    await event(
      requested.last,
      'onAdFailedToLoad',
      LoadAdError(3, 't', 't', null),
    );
    await tester.pump();
    expect(disposed, [requested.last]);
    expect(find.byType(AdWidget), findsOneWidget);
    await tester.pump(const Duration(seconds: 58));
    expect(requested, hasLength(2));
    await tester.pump(const Duration(seconds: 3));
    expect(requested, hasLength(3));
  });

  testWidgets("AdMob's own refresh restarts the minute", (tester) async {
    final id = await open(tester, rotating);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(seconds: 45));
      await event(id, 'onAdLoaded');
    }
    expect(requested, hasLength(1));
  });

  testWidgets('no request under another page, one on coming back', (
    tester,
  ) async {
    await open(tester, rotating);
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.push(MaterialPageRoute<void>(builder: (_) => const Text('page')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(minutes: 3));
    expect(requested, hasLength(1));
    nav.pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(requested, hasLength(2));
  });

  testWidgets('a quick look at another page costs no request', (tester) async {
    await open(tester, rotating);
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    nav.push(MaterialPageRoute<void>(builder: (_) => const Text('page')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    nav.pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(requested, hasLength(1));
  });

  testWidgets('nothing is asked behind a full screen ad', (tester) async {
    await open(tester, rotating);
    final showing = AdsService.instance.fullScreenShowing..value = true;
    await tester.pump(const Duration(minutes: 2));
    expect(requested, hasLength(1));
    showing.value = false;
    await tester.pump();
    expect(requested, hasLength(2));
  });
}
