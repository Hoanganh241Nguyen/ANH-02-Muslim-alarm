// The plugins' own test doubles.
// ignore_for_file: depend_on_referenced_packages

import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/quran/domain/entities/ayah.dart';
import 'package:h01_muslim_alarm/features/quran/domain/entities/surah.dart';
import 'package:h01_muslim_alarm/features/quran/presentation/pages/ayah_search_page.dart';
import 'package:h01_muslim_alarm/features/quran/presentation/provider/quran_provider.dart';
import 'package:h01_muslim_alarm/language/app_localizations_delegates.dart';
import 'package:h01_muslim_alarm/language/generated/app_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

class _FakeQuran extends ChangeNotifier implements QuranProvider {
  @override
  List<Ayah> get quranList => const [
    Ayah(
      number: 1,
      globalNumber: 1,
      surahNumber: 1,
      text: 'بِسْمِ ٱللَّهِ',
      transliteration: 'Bismillaah',
      translation: 'In the name of Allah',
      audioUrl: '',
      juz: 1,
      hizbQuarter: 1,
    ),
  ];

  @override
  List<Surah> get surahsAll => const [
    Surah(
      number: 1,
      name: 'الفاتحة',
      englishName: 'Al-Faatiha',
      englishTranslate: 'The Opening',
      revelationType: 'Meccan',
      numberOfAyahs: 7,
    ),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Directory dir;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    // Firebase Analytics answers nothing here.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
          'dev.flutter.pigeon.firebase_analytics_platform_interface'
          '.FirebaseAnalyticsHostApi.logEvent',
          (_) async => const StandardMessageCodec().encodeMessage([null]),
        );
    dir = await Directory.systemTemp.createTemp('ayah_search');
    Hive.init(dir.path);
  });

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  // Crashlytics: "object is unsendable" in _prepare, and search never opened.
  testWidgets('the search index is built in another isolate', (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(
        ChangeNotifierProvider<QuranProvider>.value(
          value: _FakeQuran(),
          child: const MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AyahSearchPage(initialQuery: 'name of'),
          ),
        ),
      );
      for (var i = 0; i < 100; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
        if (find.byType(CircularProgressIndicator).evaluate().isEmpty) break;
      }
    });
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.textContaining('Al-Faatiha'), findsOneWidget);
  });
}
