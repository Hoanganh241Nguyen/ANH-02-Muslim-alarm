import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/ad_gaps.dart';
import 'package:h01_muslim_alarm/core/ads/ad_policy.dart';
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
  _Rc({this.requirePermissions = false});

  final bool requirePermissions;

  @override
  bool get fullscreenRequirePermissions => requirePermissions;
  @override
  bool get adsGlobalOn => true;
  @override
  bool get fullscreenSkipFromNotification => false;
  @override
  int get comebackGraceDays => 0;
  @override
  int get fullscreenQuietMinutesAroundPrayer => 0;
  @override
  int get fullscreenMaxPerDay => 8;
  @override
  int get appOpenMaxPerDay => 4;
  @override
  int get gapInterInterSeconds => 90;
  @override
  int get gapInterOpenSeconds => 60;
  @override
  int get appOpenCooldownSeconds => 180;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Debug builds skip these rules, so this only runs with
/// `flutter test --dart-define=ADS_POLICY=true`.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final policy = AdPolicy.instance;
  late _Box box;

  Future<void> firstLaunch({bool requirePermissions = false}) async {
    sl.registerSingleton<RemoteConfigService>(
      _Rc(requirePermissions: requirePermissions),
    );
    policy.box = box = _Box();
    await policy.init();
  }

  tearDown(() => sl.reset());

  group(
    'first launch',
    () {
      const inters = [FullscreenAd.interInApp, FullscreenAd.interPrayerDone];

      test('interstitials show, whatever permission is missing', () async {
        await firstLaunch(requirePermissions: true);
        for (final kind in [...inters, FullscreenAd.interAfterSplash]) {
          expect(policy.mayShowThisSession(kind), isTrue);
          expect(policy.blockReason(kind), isNull);
        }
      });

      test('only the gap holds them back, however many were shown', () async {
        await firstLaunch();
        for (var i = 0; i < 20; i++) {
          policy.record(FullscreenAd.interInApp);
        }
        for (final kind in inters) {
          expect(policy.blockReason(kind), AdGaps.interInter);
          expect(policy.mayShowThisSession(kind), isTrue);
        }
        // The gap (90 s) is over.
        final past = DateTime.now().subtract(const Duration(seconds: 91));
        await box.put('ads_last_inter_at', past.millisecondsSinceEpoch);
        for (final kind in inters) {
          expect(policy.blockReason(kind), isNull);
        }
        // The one after the splash has no gap.
        policy.record(FullscreenAd.interInApp);
        expect(policy.blockReason(FullscreenAd.interAfterSplash), isNull);
      });

      test('app open ads keep their rules', () async {
        await firstLaunch();
        expect(policy.mayShowThisSession(FullscreenAd.appOpen), isFalse);
        expect(
          policy.blockReason(FullscreenAd.appOpen),
          'open count: first launch',
        );
      });
    },
    skip: const bool.fromEnvironment('ADS_POLICY')
        ? false
        : 'needs --dart-define=ADS_POLICY=true',
  );
}
