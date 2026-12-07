import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/core/ads/ad_preloader.dart';
import 'package:h01_muslim_alarm/core/ads/ad_unit_ids.dart';
import 'package:h01_muslim_alarm/core/ads/ads_service.dart';

void main() {
  final preloader = AdPreloader.instance;
  late List<Completer<void>> pending;
  late List<(ScreenAds, bool)> started;
  var maxRunning = 0;

  setUp(() {
    preloader.debugReset();
    AdsService.instance.enabled = true;
    pending = [];
    started = [];
    maxRunning = 0;
    preloader.debugLoader = (type, native) {
      started.add((type, native));
      if (preloader.debugRunning > maxRunning) {
        maxRunning = preloader.debugRunning;
      }
      final c = Completer<void>();
      pending.add(c);
      return c.future;
    };
  });

  tearDown(() => preloader.debugLoader = null);

  Future<void> finishAll() async {
    // Completing a request lets the queue start the next one.
    while (pending.isNotEmpty) {
      pending.removeAt(0).complete();
      await Future<void>.delayed(Duration.zero);
    }
  }

  test('the session preloads nothing for screens not opened yet', () async {
    preloader.startSession();
    await finishAll();
    expect(started, isEmpty);
  });

  test('list natives load two at a time when several are taken', () async {
    preloader.takeNative(ScreenAds.quranList);
    preloader.takeNative(ScreenAds.quranDetailList);
    preloader.takeNative(ScreenAds.namesAllah);
    expect(started.length, 2);
    await finishAll();
    expect(maxRunning, 2);
    expect(started.map((e) => e.$1), [
      ScreenAds.quranList,
      // Opened from the surah list: the surah's native is readied too.
      ScreenAds.quranDetailList,
      ScreenAds.quranDetailList,
      ScreenAds.namesAllah,
    ]);
  });

  test('the surah list readies the native of the surah page', () {
    preloader.takeNative(ScreenAds.quranList);
    expect(started, [
      (ScreenAds.quranList, true),
      (ScreenAds.quranDetailList, true),
    ]);
  });

  test('a repeating placement is reloaded once taken, a one-off is not', () {
    preloader.takeNative(ScreenAds.namesAllah);
    expect(started, [(ScreenAds.namesAllah, true)]);

    preloader.takeBanner(ScreenAds.splash);
    preloader.takeBanner(ScreenAds.tool);
    expect(started.length, 1);
  });

  test('nothing is queued once ads are turned off', () {
    AdsService.instance.enabled = false;
    preloader.startSession();
    preloader.takeNative(ScreenAds.quranList);
    expect(started, isEmpty);
    expect(preloader.debugQueue, isEmpty);
    AdsService.instance.enabled = true;
  });
}
