import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/gift_wheel_service.dart';
import 'package:h01_muslim_alarm/core/services/reward_points_service.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/wheel_greeting_dialog.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';

/// W5-W7 in docs/gift_wheel.md.
void main() {
  final wheel = GiftWheelService.instance;
  setUp(() => RewardPointsService.adsPerDayOverride = () => 0);

  bool? choice;
  Future<void> open(
    WidgetTester tester, {
    String lang = 'vi',
    double textScale = 1,
    Size size = const Size(400, 900),
  }) async {
    choice = null;
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                choice = await WheelGreetingDialog.show(context),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('W5: three lucky spins on the first day', (tester) async {
    wheel.reset(firstDay: true);
    await open(tester);
    expect(find.text('Bạn có 3 lượt quay may mắn'), findsOneWidget);
  });

  testWidgets('W5: one more spin on a later day', (tester) async {
    wheel.reset();
    await open(tester);
    expect(find.text('Bạn được cộng 1 lượt quay'), findsOneWidget);
    expect(find.textContaining('may mắn'), findsNothing);
  });

  testWidgets('W5: spins kept from ads are counted in', (tester) async {
    wheel
      ..reset()
      ..addAdReward();
    await open(tester);
    expect(find.text('Bạn được cộng 1 lượt quay'), findsOneWidget);
    expect(find.text('Bạn có 2 lượt quay'), findsOneWidget);
  });

  testWidgets('W6: the buttons, and a tap outside', (tester) async {
    wheel.reset();
    await open(tester);
    await tester.tap(find.text('Quay ngay'));
    await tester.pumpAndSettle();
    expect(choice, isTrue);

    await open(tester);
    await tester.tap(find.text('Để sau'));
    await tester.pumpAndSettle();
    expect(choice, isFalse);

    await open(tester);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(choice, isFalse);
    expect(wheel.spins, 1);
  });

  for (final lang in ['vi', 'en', 'ar']) {
    testWidgets('W7: fits a small phone with large text ($lang)', (
      tester,
    ) async {
      wheel.reset(firstDay: true);
      await open(
        tester,
        lang: lang,
        textScale: 1.5,
        size: const Size(320, 568),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
