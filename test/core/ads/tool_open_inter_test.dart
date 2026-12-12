import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:h01_muslim_alarm/core/ads/ad_policy.dart';
import 'package:h01_muslim_alarm/core/ads/ads_service.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';
import 'package:hive/hive.dart';

class _Box implements Box {
  final _values = <dynamic, dynamic>{};

  @override
  dynamic get(key, {defaultValue}) => _values[key] ?? defaultValue;

  @override
  Future<void> put(key, value) async => _values[key] = value;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Rc implements RemoteConfigService {
  @override
  bool get adsGlobalOn => true;
  @override
  bool get adsInterInApp => true;
  @override
  int get gapInterInterSeconds => 45;
  @override
  int get gapInterOpenSeconds => 45;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Inter implements InterstitialAd {
  int shows = 0;

  @override
  FullScreenContentCallback<InterstitialAd>? fullScreenContentCallback;

  @override
  Future<void> show() async => shows++;

  @override
  Future<void> dispose() async {}

  void close() =>
      fullScreenContentCallback!.onAdDismissedFullScreenContent!(this);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Tapping a tool: the interstitial, then the tool (docs/ads_plan.md).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ads = AdsService.instance;
  late _Box box;
  late int opened;

  setUp(() {
    sl.registerSingleton<RemoteConfigService>(_Rc());
    AdPolicy.instance.box = box = _Box();
    opened = 0;
  });
  tearDown(() async {
    ads
      ..debugSetInterstitial(null)
      ..enabled = true;
    await sl.reset();
  });

  Future<void> lastInterAgo(int seconds) => box.put(
    'ads_last_inter_at',
    DateTime.now().subtract(Duration(seconds: seconds)).millisecondsSinceEpoch,
  );

  test(
    'the gap is over: the ad shows, the tool opens once it is closed',
    () async {
      await lastInterAgo(46);
      final ad = _Inter();
      ads.debugSetInterstitial(ad);
      await ads.beforeTool(() => opened++);
      expect(ad.shows, 1);
      expect(opened, 0);
      ad.close();
      expect(opened, 1);

      // The next tool, right after: within the gap.
      final next = _Inter();
      ads.debugSetInterstitial(next);
      await ads.beforeTool(() => opened++);
      expect(next.shows, 0);
      expect(opened, 2);
    },
  );

  test('within the gap the tool opens at once', () async {
    await lastInterAgo(20);
    final ad = _Inter();
    ads.debugSetInterstitial(ad);
    await ads.beforeTool(() => opened++);
    expect(ad.shows, 0);
    expect(opened, 1);
  });

  test('nothing loaded, or Premium: the tool opens at once', () async {
    await ads.beforeTool(() => opened++);
    expect(opened, 1);

    ads.enabled = false;
    final ad = _Inter();
    ads.debugSetInterstitial(ad);
    await ads.beforeTool(() => opened++);
    expect(ad.shows, 0);
    expect(opened, 2);
  });
}
