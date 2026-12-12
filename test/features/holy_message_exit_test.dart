import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/services/holy_message_service.dart';
import 'package:h01_muslim_alarm/core/services/premium_service.dart';
import 'package:h01_muslim_alarm/core/widgets/base_app_bar.dart';
import 'package:h01_muslim_alarm/core/widgets/feature_scaffold.dart';
import 'package:h01_muslim_alarm/features/holy_message/exit_message_scope.dart';
import 'package:h01_muslim_alarm/features/holy_message/holy_message_card.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';

void main() {
  setUp(() {
    ExitMessageScope.tracking = false;
    PremiumService.instance.active.value = false;
  });

  Future<void> openScreen(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ExitMessageScope(
                  screen: 'test',
                  paywall: (_) => const Scaffold(body: Text('paywall')),
                  child: const FeatureScaffold(
                    title: 'title',
                    body: Center(child: Text('screen')),
                  ),
                ),
              ),
            ),
            child: const Text('home'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('home'));
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }

  testWidgets('Continue leaves the screen', (tester) async {
    await openScreen(tester);
    await tester.tap(find.byType(AppBackButton));
    await tester.pumpAndSettle();
    expect(find.text('screen'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(find.text('screen'), findsNothing);
  });

  testWidgets('back on the reminder leaves too', (tester) async {
    await openScreen(tester);
    await back(tester);
    expect(find.text('Premium'), findsOneWidget);
    await back(tester);
    expect(find.text('screen'), findsNothing);
  });

  testWidgets('Premium opens the paywall, then back asks again', (
    tester,
  ) async {
    await openScreen(tester);
    await back(tester);
    await tester.tap(find.text('Premium'));
    await tester.pumpAndSettle();
    expect(find.text('paywall'), findsOneWidget);
    await back(tester);
    expect(find.text('screen'), findsOneWidget);
    await back(tester);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('shown on every back, by the arrow or the system', (
    tester,
  ) async {
    await openScreen(tester);
    for (var i = 0; i < 4; i++) {
      if (i.isEven) {
        await back(tester);
      } else {
        await tester.tap(find.byType(AppBackButton));
        await tester.pumpAndSettle();
      }
      expect(find.text('Premium'), findsOneWidget);
      expect(find.text('screen'), findsOneWidget); // not left yet
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('screen'), findsNothing);
      await tester.tap(find.text('home'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Premium users leave without it', (tester) async {
    PremiumService.instance.active.value = true;
    await openScreen(tester);
    await back(tester);
    expect(find.text('screen'), findsNothing);
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.8;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openScreen(tester);
    await back(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('Premium'), findsOneWidget);
  });

  test('the source is taken off the end of a hadith', () {
    expect(splitHadith('Be kind. (Sahih Bukhari)'), (
      words: 'Be kind.',
      source: 'Sahih Bukhari',
    ));
    expect(splitHadith('\u4ec1\u6148\u3002\uFF08Muslim\uFF09'), (
      words: '\u4ec1\u6148\u3002',
      source: 'Muslim',
    ));
    expect(splitHadith('No source'), (words: 'No source', source: null));
  });

  test('every language names the source of every message', () async {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = await AppLocalizations.delegate.load(locale);
      for (var i = 0; i < holyMessageArt.length; i++) {
        final message = HolyMessageService.messageAt(l10n, i);
        expect(splitHadith(message).source, isNotNull, reason: '$locale $i');
      }
    }
  });
}
