import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/reward_points_service.dart';
import 'package:h01_muslim_alarm/features/skins/presentation/widgets/daily_gift_card.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';

void main() {
  testWidgets('claim shows the gift as taken, on a narrow phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final points = RewardPointsService.instance;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: DailyGiftCard(onClaim: points.claimDailyGift),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('+60'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsNothing);

    await tester.tap(find.text('Nhận +10'));
    await tester.pump();
    expect(points.balance, 10);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
  });
}
