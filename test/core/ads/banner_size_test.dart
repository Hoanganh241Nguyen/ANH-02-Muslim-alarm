// ignore_for_file: implementation_imports
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:h01_muslim_alarm/core/ads/ad_preloader.dart';
import 'package:h01_muslim_alarm/core/services/remote_config_service.dart';
import 'package:h01_muslim_alarm/injection_container.dart';

class _Rc implements RemoteConfigService {
  @override
  bool bannerAdaptiveOn = true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final asked = <String>[];
  late _Rc rc;
  double? height;

  setUp(() {
    asked.clear();
    sl.registerSingleton<RemoteConfigService>(rc = _Rc());
    messenger.setMockMethodCallHandler(instanceManager.channel, (call) async {
      asked.add(call.method);
      return height;
    });
  });

  tearDown(() async {
    messenger.setMockMethodCallHandler(instanceManager.channel, null);
    await sl.reset();
  });

  // In this order: a size, once known, is kept for the rest of the process.
  test('without an answer from the SDK the banner is 320x50', () async {
    height = null;
    expect(await adaptiveBannerSize(large: false), AdSize.banner);
  });

  test('the banner is as wide as the screen, asked for once', () async {
    height = 60;
    final size = await adaptiveBannerSize(large: false);
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    expect(size, isA<AnchoredAdaptiveBannerAdSize>());
    expect(size.width, view.physicalSize.width ~/ view.devicePixelRatio);
    expect(size.height, 60);
    await adaptiveBannerSize(large: false);
    expect(asked, ['AdSize#getAnchoredAdaptiveBannerAdSize']);
  });

  test('banner_adaptive_on_off off: back to 320x50', () async {
    rc.bannerAdaptiveOn = false;
    expect(await adaptiveBannerSize(large: false), AdSize.banner);
    expect(asked, isEmpty);
  });
}
