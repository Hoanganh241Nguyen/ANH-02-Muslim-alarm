import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/gift_wheel_service.dart';
import 'package:h01_muslim_alarm/core/services/premium_service.dart';
import 'package:h01_muslim_alarm/core/services/reward_points_service.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/gift_wheel_button.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';

/// H1-H3 and H5 in docs/gift_wheel.md.
void main() {
  final wheel = GiftWheelService.instance;

  setUp(() {
    wheel.reset();
    GiftWheelService.roll = () => 0;
    RewardPointsService.adsPerDayOverride = () => 0;
    PremiumService.instance.active.value = false;
  });
  tearDownAll(() {
    GiftWheelService.roll = GiftWheelService.defaultRoll;
    PremiumService.instance.active.value = false;
  });

  Future<void> pump(WidgetTester tester, {VoidCallback? onTap}) =>
      tester.pumpWidget(
        MaterialApp(
          locale: const Locale('vi'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Center(child: GiftWheelButton(onTap: onTap ?? () {})),
          ),
        ),
      );

  final face = find.byType(GestureDetector);

  testWidgets('H1: shows the spins waiting and opens the wheel', (
    tester,
  ) async {
    var opened = 0;
    wheel.addAdReward();
    await pump(tester, onTap: () => opened++);
    expect(find.text('2'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Vòng quay quà tặng, Bạn có 2 lượt quay'),
      findsOneWidget,
    );
    await tester.tap(face);
    expect(opened, 1);
  });

  testWidgets('H2: turns once, not in a loop', (tester) async {
    await pump(tester);
    await tester.pump();
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle(); // Would time out on a loop.
  });

  testWidgets('H3: no spin left: no count, still there', (tester) async {
    await pump(tester);
    expect(find.text('1'), findsOneWidget);
    wheel.spin();
    await tester.pumpAndSettle();
    expect(find.text('1'), findsNothing);
    expect(face, findsOneWidget);
  });

  testWidgets('H5: hidden for Premium, as soon as it is bought', (
    tester,
  ) async {
    await pump(tester);
    expect(face, findsOneWidget);
    PremiumService.instance.active.value = true;
    await tester.pumpAndSettle();
    expect(face, findsNothing);
  });
}
