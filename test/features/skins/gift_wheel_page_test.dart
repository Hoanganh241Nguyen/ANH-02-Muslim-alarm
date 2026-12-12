import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/gift_wheel_service.dart';
import 'package:h01_muslim_alarm/core/services/reward_points_service.dart';
import 'package:h01_muslim_alarm/core/theme/app_skin.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/pages/gift_wheel_page.dart';
import 'package:h01_muslim_alarm/core/theme/skin_controller.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/gift_wheel.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';

class FakeAds extends WheelAds {
  FakeAds({this.on = true, this.ready = true});

  bool on;
  bool ready;
  int shows = 0;
  Completer<bool>? loading;
  late VoidCallback earned;
  late VoidCallback closed;

  @override
  bool get available => on;

  @override
  Future<bool> load() => loading?.future ?? Future.value(ready);

  @override
  Future<bool> show({
    required VoidCallback onEarned,
    required VoidCallback onClosed,
  }) async {
    shows++;
    earned = onEarned;
    closed = onClosed;
    return true;
  }
}

/// Numbers (A1, G2...) are the test cases in docs/gift_wheel.md.
void main() {
  final wheel = GiftWheelService.instance;
  final points = RewardPointsService.instance;

  const spinLabel = 'Quay';
  const adLabel = 'Xem quảng cáo: +10 điểm, +1 lượt';
  const doneLabel = 'Hết lượt hôm nay, hẹn bạn ngày mai!';
  const notReady = 'Quảng cáo chưa sẵn sàng, vui lòng thử lại sau giây lát.';

  const celebrated = 'Nhận điểm thành công!';

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    // The celebration's chime: no audio in tests.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.ryanheise.just_audio.methods'),
          (_) async => <dynamic, dynamic>{},
        );
    wheel.reset();
    GiftWheelService.roll = () => 0; // 5 points
    RewardPointsService.adsPerDayOverride = () => 0;
  });
  tearDownAll(() => GiftWheelService.roll = GiftWheelService.defaultRoll);

  Future<void> pump(
    WidgetTester tester,
    FakeAds ads, {
    String lang = 'vi',
    bool still = false,
    double textScale = 1,
    Size size = const Size(400, 900),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: still,
            textScaler: TextScaler.linear(textScale),
          ),
          child: child!,
        ),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => GiftWheelPage(ads: ads)),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  /// The balance at the top, not the same points in the table of chances.
  int balanceShown(WidgetTester tester) => int.parse(
    tester
        .widgetList<Text>(find.textContaining('điểm'))
        .firstWhere((t) => t.style?.fontSize == 17)
        .data!
        .split(' ')
        .first,
  );

  bool buttonOn(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed != null;

  /// Lets the wheel stop and the celebration come and go.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 500));
    }
  }

  testWidgets('G2 G3: the result stays hidden and one spin is used', (
    tester,
  ) async {
    wheel.addAdReward(); // Two spins, so a double tap could take both.
    await pump(tester, FakeAds());
    final start = points.balance;
    await tester.tap(find.text(spinLabel));
    await tester.tap(find.text(spinLabel));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    expect(points.balance, start + 5); // saved already
    expect(wheel.spins, 1);
    expect(balanceShown(tester), start); // not on screen
    expect(buttonOn(tester), isFalse);

    await settle(tester);
    expect(find.text('Bạn nhận được 5 điểm'), findsOneWidget);
    expect(balanceShown(tester), start + 5);
    expect(buttonOn(tester), isTrue);
  });

  testWidgets('G4: leaving while it turns keeps the points', (tester) async {
    await pump(tester, FakeAds());
    final start = points.balance;
    await tester.tap(find.text(spinLabel));
    await tester.pump(const Duration(seconds: 1));
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await settle(tester);
    expect(find.byType(GiftWheelPage), findsNothing);
    expect(points.balance, start + 5);
    expect(tester.takeException(), isNull);
  });

  testWidgets('G5: no animations: the result shows at once', (tester) async {
    await pump(tester, FakeAds(), still: true);
    await tester.tap(find.text(spinLabel));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Bạn nhận được 5 điểm'), findsOneWidget);
    await settle(tester);
  });

  testWidgets('A1 A6: a watched ad pays once, then the wheel spins', (
    tester,
  ) async {
    wheel.spin();
    final ads = FakeAds();
    await pump(tester, ads);
    final start = points.balance;
    expect(find.text('Hôm nay còn 5/5 quảng cáo'), findsOneWidget);

    await tester.tap(find.text(adLabel));
    await tester.pump();
    ads
      ..earned()
      ..earned();
    await tester.pump();
    ads.closed();
    await tester.pump();
    // Nothing spins or celebrates on its own: the spin is the user's.
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(celebrated), findsNothing);
    expect(points.balance, start + 10);
    expect(wheel.spins, 1);
    expect(find.text('Đã nhận +10 điểm và 1 lượt quay'), findsOneWidget);
    expect(find.text(spinLabel), findsOneWidget);
    expect(buttonOn(tester), isTrue);

    await tester.tap(find.text(spinLabel));
    await settle(tester);
    expect(wheel.spins, 0);
    expect(points.balance, start + 15);
  });

  testWidgets('A2: no ads left: come back tomorrow', (tester) async {
    RewardPointsService.adsPerDayOverride = () => 1;
    wheel
      ..spin()
      ..addAdReward()
      ..spin();
    await pump(tester, FakeAds());
    expect(find.text(doneLabel), findsOneWidget);
    expect(find.text(adLabel), findsNothing);
    expect(buttonOn(tester), isFalse);
  });

  testWidgets('A3: an ad closed early pays nothing and can be retried', (
    tester,
  ) async {
    wheel.spin();
    final ads = FakeAds();
    await pump(tester, ads);
    final start = points.balance;
    await tester.tap(find.text(adLabel));
    await tester.pump();
    ads.closed();
    await tester.pump();
    expect(find.text(celebrated), findsNothing);
    expect(points.balance, start);
    expect(wheel.spins, 0);
    expect(wheel.adsLeftToday, 5);
    expect(buttonOn(tester), isTrue);
  });

  testWidgets('A4: no ad came: says so, nothing is lost', (tester) async {
    wheel.spin();
    final ads = FakeAds(ready: false);
    await pump(tester, ads);
    await tester.tap(find.text(adLabel));
    await tester.pump();
    await tester.pump();
    expect(find.text(notReady), findsOneWidget);
    expect(ads.shows, 0);
    expect(wheel.adsLeftToday, 5);
    expect(buttonOn(tester), isTrue);
  });

  testWidgets('A5: a reward reported after the close, or after leaving', (
    tester,
  ) async {
    wheel.spin();
    final ads = FakeAds();
    await pump(tester, ads);
    final start = points.balance;
    await tester.tap(find.text(adLabel));
    await tester.pump();
    ads
      ..closed()
      ..earned();
    await tester.pump();
    expect(points.balance, start + 10);
    expect(wheel.spins, 1);

    wheel.spin();
    await tester.pump();
    await tester.tap(find.text(adLabel));
    await tester.pump();
    ads.closed();
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await settle(tester);
    final left = points.balance;
    ads.earned();
    expect(points.balance, left + 10);
    expect(tester.takeException(), isNull);
  });

  testWidgets('A7: tapping again while the ad loads opens one ad', (
    tester,
  ) async {
    wheel.spin();
    final ads = FakeAds()..loading = Completer<bool>();
    await pump(tester, ads);
    await tester.tap(find.text(adLabel));
    await tester.tap(find.text(adLabel));
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    ads.loading!.complete(true);
    await tester.pump();
    await tester.pump();
    expect(ads.shows, 1);
  });

  testWidgets('A8: ads off: only the free spin', (tester) async {
    final ads = FakeAds(on: false);
    await pump(tester, ads, still: true);
    expect(find.text(spinLabel), findsOneWidget);
    await tester.tap(find.text(spinLabel));
    await settle(tester);
    expect(find.text(adLabel), findsNothing);
    expect(buttonOn(tester), isFalse);
  });

  testWidgets('O3: the chances on screen are the ones used', (tester) async {
    await pump(tester, FakeAds());
    expect(find.text('1%'), findsNothing); // only behind the info button
    await tester.tap(find.byTooltip('Tỉ lệ mỗi lượt quay'));
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 3),
    );
    for (final p in GiftWheelService.prizes) {
      expect(find.text('${p.percent}%'), findsOneWidget);
    }
    expect(find.text('100 điểm'), findsOneWidget);
    expect(find.text('Thêm 1 lượt quay'), findsOneWidget);
    expect(find.text('Giao diện cao cấp, miễn phí 3 ngày'), findsOneWidget);
    expect(find.text('Hạt tasbih cao cấp, miễn phí 3 ngày'), findsOneWidget);
  });

  testWidgets('P5: a won spin can be used at once', (tester) async {
    GiftWheelService.roll = () => 60; // 25 + 12 + 22 = 59: one more spin
    await pump(tester, FakeAds());
    await tester.tap(find.text(spinLabel));
    await settle(tester);
    expect(find.text('Thêm 1 lượt quay'), findsOneWidget);
    expect(find.text(spinLabel), findsOneWidget);
    expect(buttonOn(tester), isTrue);
  });

  for (final lang in ['vi', 'en', 'ar']) {
    testWidgets('P6: a won skin is shown and used ($lang)', (tester) async {
      GiftWheelService.roll = () => 30; // a skin for a day
      GiftWheelService.pick = (_) => 0; // Desert Dusk
      await pump(
        tester,
        FakeAds(),
        lang: lang,
        still: true,
        textScale: lang == 'vi' ? 1 : 1.5,
        size: lang == 'vi' ? const Size(400, 900) : const Size(320, 568),
      );
      await tester.tap(find.byType(FilledButton));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      expect(SkinController.instance.hasTrial('desert'), isTrue);
      expect(SkinController.current.id, isNot('desert')); // not on its own
      if (lang == 'vi') {
        await tester.tap(find.text('Dùng ngay'));
        await tester.pump(const Duration(seconds: 1));
        expect(SkinController.current.id, 'desert');
        // Stops the timer that ends the trial.
        SkinController.instance.select(AppSkins.emerald);
      }
    });
  }

  testWidgets('G10: the lamps blink while the wheel is still', (tester) async {
    Future<int> redraws(bool still) async {
      await tester.pumpWidget(const SizedBox());
      await pump(tester, FakeAds(), still: still);
      final lamps = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((p) => p.painter)
          .firstWhere((p) => '${p.runtimeType}' == '_LampsPainter')!;
      var count = 0;
      void listener() => count++;
      lamps.addListener(listener);
      await tester.pump(const Duration(seconds: 2));
      lamps.removeListener(listener);
      return count;
    }

    expect(await redraws(false), inInclusiveRange(3, 5));
    expect(await redraws(true), 0); // motion turned off on the phone
  });

  for (final lang in ['vi', 'en', 'ar']) {
    testWidgets('G6: fits a small phone with large text ($lang)', (
      tester,
    ) async {
      await pump(
        tester,
        FakeAds(),
        lang: lang,
        textScale: 1.5,
        size: const Size(320, 568),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(GiftWheel), findsOneWidget);
      wheel.spin(); // The longer ad button.
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }
}
