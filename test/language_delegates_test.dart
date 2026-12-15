import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/language/app_localizations_delegates.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';
import 'package:intl/intl.dart';

void main() {
  // Crashlytics 1.2.2: "Null check operator used on a null value" in
  // showDialog, for languages Flutter has no Material texts for.
  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('dialogs, sheets and dates work in $locale', (tester) async {
      late BuildContext page;
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              page = context;
              return const Scaffold();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = AppLocalizations.of(page);
      expect(l10n.localeName, locale.languageCode);
      expect(CupertinoLocalizations.of(page).copyButtonLabel, isNotEmpty);

      showDialog<void>(context: page, builder: (_) => const Text('dialog'));
      await tester.pumpAndSettle();
      expect(find.text('dialog'), findsOneWidget);
      Navigator.of(page).pop();
      await tester.pumpAndSettle();
      showModalBottomSheet<void>(
        context: page,
        showDragHandle: true,
        builder: (_) => const Text('sheet'),
      );
      await tester.pumpAndSettle();
      expect(find.text('sheet'), findsOneWidget);

      final now = DateTime(2026, 12, 15, 5, 30);
      expect(DateFormat(l10n.hhMmA, l10n.localeName).format(now), isNotEmpty);
      expect(DateFormat.MMMMEEEEd(l10n.localeName).format(now), isNotEmpty);
      expect(
        NumberFormat.decimalPattern(l10n.localeName).format(1),
        isNotEmpty,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
