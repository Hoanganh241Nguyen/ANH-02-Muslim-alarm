import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:h01_muslim_alarm/core/prayer_alarm/prayer_alarm_model.dart';
import 'package:h01_muslim_alarm/core/prayer_alarm/prayer_alarm_screen.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';

// The adhan screen must fit a mid-size phone (about 411 x 840 dp usable)
// without scrolling, so the swipe hint at the bottom stays visible.
void main() {
  setUpAll(() => initializeDateFormatting());

  for (final lang in ['id', 'en', 'vi', 'ar', 'fr', 'bn']) {
    for (final h in [700.0, 780.0, 840.0, 900.0]) {
      testWidgets('fits $lang at 411x$h', (tester) async {
        tester.view.physicalSize = Size(411 * 2.625, h * 2.625);
        tester.view.devicePixelRatio = 2.625;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: PrayerAlarmScreen(
              preview: true,
              alarm: PrayerAlarmModel(
                id: 1,
                prayerName: 'Fajr',
                prayerNameLocalized: 'Subuh',
                scheduledTime: DateTime(2026, 12, 11, 5, 10),
                quote: '',
                soundAsset: 'noti_adhan_al_afassi.mp3',
                snoozeMinutes: 10,
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
        // The swipe hint (last line) must be fully on screen.
        final hint = tester.getRect(
          find.byIcon(Icons.keyboard_arrow_up_rounded),
        );
        final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
        // ignore: avoid_print
        print('$lang h=$h hintBottom=${hint.bottom.toStringAsFixed(0)}');
        // Its text line sits just under the arrow.
        expect(hint.bottom + 18, lessThan(screen.height));
        expect(find.byType(Scrollable), findsNothing);
      });
    }
  }
}
