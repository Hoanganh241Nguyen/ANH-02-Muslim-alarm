import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/home/domain/entities/prayer_time.dart';
import '../../features/home/presentation/widgets/home_daily_toolkit.dart';
import '../../features/prayer_tracker/data/prayer_tracker_store.dart';
import '../../features/prayer_tracker/presentation/widgets/prayer_check_button.dart';
import '../../features/qibla/presentation/pages/qibla_page.dart';
import '../../features/qibla/presentation/providers/qibla_provider.dart';
import '../ads/ad_policy.dart';
import '../ads/ad_unit_ids.dart';
import '../ads/ads_service.dart';
import '../widgets/tool_page.dart';
import 'alarm_launch_gate.dart';
import 'prayer_alarm_screen.dart';

/// Opens what a button of the athan screen asked for (see
/// [PrayerAlarmTarget]) in the app, once the splash is done: Quran, Qibla,
/// or marks the prayer as prayed on Home.
class AlarmOpenTarget {
  AlarmOpenTarget._();

  static void open(
    GlobalKey<NavigatorState> navigatorKey,
    String target,
    String? prayerName, {
    DateTime? at,
  }) {
    // Came from the athan: no app open or interstitial ad in this session
    // (docs/ads_plan.md R3).
    AdPolicy.instance.markOpenedFromNotification();
    AlarmLaunchGate.instance.runAfterSplash(
      () => _run(navigatorKey, target, prayerName, at),
    );
  }

  static void _run(
    GlobalKey<NavigatorState> navigatorKey,
    String target,
    String? prayerName,
    DateTime? at, [
    int attempt = 0,
  ]) {
    final context = navigatorKey.currentContext;
    if (context == null) {
      if (attempt < 50) {
        Future.delayed(
          const Duration(milliseconds: 100),
          () => _run(navigatorKey, target, prayerName, at, attempt + 1),
        );
      }
      return;
    }
    switch (target) {
      case PrayerAlarmTarget.quran:
        unawaited(HomeDailyToolkit.openQuran(context, from: 'prayer_alarm'));
      case PrayerAlarmTarget.qibla:
        unawaited(_openQibla(context));
      case PrayerAlarmTarget.pray:
        unawaited(_markPrayed(context, prayerName, at));
    }
  }

  static Future<void> _openQibla(BuildContext context) async {
    final qibla = context.read<QiblaProvider>();
    if (!qibla.isPermissionGranted) unawaited(qibla.init());
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await ToolPage.open(
      context,
      const QiblaPage(),
      prayerAds: (native: ScreenAds.qiblaCollap, banner: ScreenAds.qiblaCollap),
    );
  }

  /// [at]: the prayer's time. A reminder can be tapped the next morning.
  static Future<void> _markPrayed(
    BuildContext context,
    String? prayerName,
    DateTime? at,
  ) async {
    final name = (prayerName ?? '').trim().toLowerCase();
    final prayer = PrayerType.values.where((p) => p.name == name).firstOrNull;
    if (prayer == null) return;
    final day = at ?? DateTime.now();
    // Before the history is loaded nothing looks marked, and marking again
    // clears it.
    await PrayerTrackerStore.instance.ensureLoaded();
    if (!context.mounted) return;
    if (PrayerTrackerStore.instance.isPrayed(day, prayer)) return;
    unawaited(
      togglePrayerMark(
        context,
        prayer: prayer,
        day: day,
        source: 'prayer_alarm',
      ),
    );
  }
}
