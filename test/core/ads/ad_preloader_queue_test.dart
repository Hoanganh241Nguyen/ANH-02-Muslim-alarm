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

  // 2026-12-10: a list slot that finds no spare requests only its own ad;
  // queueing one more per slot left most of them unseen (low show rate on
  // native_quran_list / _quran_detail / _99_names).
  test('list slots that find no spare queue nothing more', () async {
    preloader.takeNative(ScreenAds.quranList);
    preloader.takeNative(ScreenAds.quranDetailList);
    preloader.takeNative(ScreenAds.namesAllah);
    preloader.takeNative(ScreenAds.azkarList);
    preloader.takeNative(ScreenAds.azkarReader);
    await finishAll();
    expect(started, isEmpty);
    expect(preloader.debugQueue, isEmpty);
  });

  test('the surah list no longer readies the surah page native', () {
    preloader.takeNative(ScreenAds.quranList);
    expect(started, isEmpty);
  });

  test('taking a banner does not queue another', () {
    preloader.takeBanner(ScreenAds.splash);
    preloader.takeBanner(ScreenAds.tool);
    expect(started, isEmpty);
  });

  test('natives that look the same share one pool', () {
    // Small list template: a spare loaded for one serves the others.
    for (final t in [
      ScreenAds.quranDetailList,
      ScreenAds.azkarList,
      ScreenAds.azkarReader,
      ScreenAds.offlineDownloads,
    ]) {
      expect(t.nativePool, ScreenAds.quranList.nativePool);
    }
    // Home layout with the collapse button.
    expect(ScreenAds.qiblaCollap.nativePool, ScreenAds.home.nativePool);
    expect(ScreenAds.home.nativePool, isNot(ScreenAds.quranList.nativePool));
    // Placements that must keep their own ad.
    for (final t in [
      ScreenAds.namesAllah,
      ScreenAds.language1,
      ScreenAds.onboardingSetup,
      ScreenAds.nativeFullscreen,
      ScreenAds.follow,
    ]) {
      expect(t.nativePool, isNull);
    }
  });

  test('list screens get the collapsible native on top of their items', () {
    for (final (pinned, inline) in [
      (ScreenAds.quranListCollap, ScreenAds.quranList),
      (ScreenAds.surahDetailCollap, ScreenAds.quranDetailList),
      (ScreenAds.namesAllahCollap, ScreenAds.namesAllah),
      (ScreenAds.azkarListCollap, ScreenAds.azkarList),
      (ScreenAds.azkarReaderCollap, ScreenAds.azkarReader),
      (ScreenAds.offlineDownloadsCollap, ScreenAds.offlineDownloads),
      (ScreenAds.moreToolsCollap, ScreenAds.moreTools),
      (ScreenAds.prayerGuide, ScreenAds.prayerGuideList),
    ]) {
      // Same template, button and pool as Home's native.
      expect(pinned.nativeFactory, ScreenAds.home.nativeFactory);
      expect(pinned.hasCollapseButton, isTrue);
      expect(pinned.nativePool, ScreenAds.home.nativePool);
      // The page ends above it; its inline natives are unchanged.
      expect(pinned.nativeInsetsPage, isTrue);
      expect(inline.nativeInsetsPage, isFalse);
      expect(inline.hasCollapseButton, isFalse);
      expect(inline.nativePool, isNot(pinned.nativePool));
    }
    for (final t in [ScreenAds.home, ScreenAds.qiblaCollap, ScreenAds.pray]) {
      expect(t.nativeInsetsPage, isFalse);
    }
  });

  // 2026-12-14: one spare in all, not one for Home plus one for the pages.
  test('Home and the pages with a collapsible native share one spare', () {
    for (final (a, b) in [
      (ScreenAds.home, ScreenAds.home),
      (ScreenAds.home, ScreenAds.qiblaCollap),
      (ScreenAds.qiblaCollap, ScreenAds.home),
      (ScreenAds.quranListCollap, ScreenAds.surahDetailCollap),
    ]) {
      expect(AdPreloader.sharesAdForTest(a, b), isTrue);
    }
    expect(
      AdPreloader.sharesAdForTest(ScreenAds.home, ScreenAds.quranList),
      isFalse,
    );
  });

  test('a no fill is not asked again at once, a bad answer is', () {
    expect([1, 3, 9].every(adRetryIsPointless), isTrue);
    expect([0, 2].any(adRetryIsPointless), isFalse);
  });

  test('the spare waits for a touch unless tools are a habit', () {
    expect(AdPreloader.isToolHabit(launches: 4, visits: 20), isFalse);
    expect(AdPreloader.isToolHabit(launches: 10, visits: 9), isFalse);
    expect(AdPreloader.isToolHabit(launches: 10, visits: 10), isTrue);
  });

  test('the shared spare uses the first placement left on', () {
    expect(AdPreloader.pinnedSpareType((_) => true), ScreenAds.pray);
    final other = AdPreloader.pinnedSpareType((t) => t != ScreenAds.pray)!;
    // Whatever it was loaded for, every screen with a pinned native takes it.
    for (final t in [
      ScreenAds.quranListCollap,
      ScreenAds.surahDetailCollap,
      ScreenAds.qiblaCollap,
      ScreenAds.home,
    ]) {
      expect(AdPreloader.sharesAdForTest(other, t), isTrue);
    }
    expect(AdPreloader.pinnedSpareType((_) => false), isNull);
  });

  test('no shared spare while ads are off', () {
    AdsService.instance.enabled = false;
    preloader.keepPinnedSpare();
    expect(started, isEmpty);
    AdsService.instance.enabled = true;
  });

  test('warming a page while ads are off sends nothing', () {
    AdsService.instance.enabled = false;
    preloader.warmPage(native: ScreenAds.pray, banner: ScreenAds.feature);
    expect(started, isEmpty);
    AdsService.instance.enabled = true;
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
