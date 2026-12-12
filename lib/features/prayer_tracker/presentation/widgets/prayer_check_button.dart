import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ads_service.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/ua_events.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';
import '../../../home/domain/entities/prayer_time.dart';
import '../../data/prayer_hasanat_ledger.dart';
import '../../data/prayer_tracker_store.dart';
import 'prayer_done_popup.dart';
import '../../../../core/widgets/app_icon.dart';

/// Hasanat for marking a prayer; taken back if it is unmarked.
const prayerHasanat = 10;

String prayerLabel(AppLocalizations l10n, PrayerType type) => switch (type) {
  PrayerType.fajr => l10n.fajr,
  PrayerType.dhuhr => l10n.dhuhr,
  PrayerType.asr => l10n.asr,
  PrayerType.maghrib => l10n.maghrib,
  PrayerType.isha => l10n.isha,
};

/// Marks or unmarks [prayer] of [day]: refused (with a note) before the
/// prayer's time, adds or takes back hasanat, and celebrates a new mark.
/// Shared by the check buttons and the Home timeline.
Future<void> togglePrayerMark(
  BuildContext context, {
  required PrayerType prayer,
  required DateTime day,
  DateTime? startsAt,
  String source = 'home',
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final name = prayerLabel(l10n, prayer);
  void show(String text) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );

  final store = PrayerTrackerStore.instance;
  if (!store.isPrayed(day, prayer) &&
      startsAt != null &&
      DateTime.now().isBefore(startsAt)) {
    show(l10n.prayerNotYetTime(name));
    return;
  }

  final gamification = context.read<GamificationProvider>();
  final prayed = await store.toggle(day, prayer);
  AnalyticsService().trackButtonTap(
    source,
    prayed ? 'prayer_marked' : 'prayer_unmarked',
    params: {'prayer': prayer.name},
  );
  if (prayed) {
    final now = DateTime.now();
    unawaited(
      UaEvents.instance.prayerMarked(
        prayer: prayer.name,
        source: source,
        streak: store.currentStreak(now),
        dayOffset: DateTime(
          now.year,
          now.month,
          now.day,
        ).difference(DateTime(day.year, day.month, day.day)).inDays,
      ),
    );
  }
  final ledger = PrayerHasanatLedger.instance;
  if (!prayed) {
    // Takes back everything this mark paid, the x2 bonus included.
    final held = await ledger.held(day, prayer, fallback: prayerHasanat);
    await ledger.setHeld(day, prayer, 0);
    if (held != 0) await gamification.addHasanat(-held);
    return;
  }
  await gamification.addHasanat(prayerHasanat);
  await ledger.setHeld(day, prayer, prayerHasanat);
  // Marked again after an unmark (usually a mis-tap fixed): the hasanat
  // come back quietly, with no second popup, x2 offer or interstitial.
  if (await ledger.celebrated(day, prayer)) {
    HapticFeedback.lightImpact();
    return;
  }
  await ledger.markCelebrated(day, prayer);
  if (context.mounted) {
    HapticFeedback.mediumImpact();
    // Loads the after-prayer interstitial only if this mark may show it,
    // while the popup is up, so it is ready when the popup closes.
    final today = DateUtils.isSameDay(day, DateTime.now());
    if (today) AdsService.instance.warmPrayerDone();
    await showPrayerDonePopup(
      context,
      prayer: prayer,
      day: day,
      hasanat: prayerHasanat,
    );
    // Once the popup is gone: maybe the after-prayer interstitial, for
    // today's prayers only (editing past days never shows one). AdPolicy
    // keeps it rare and away from a rewarded ad watched in the popup.
    if (today) {
      unawaited(AdsService.instance.onPrayerDone());
    }
  }
}

/// Round check that marks [prayer] of [day] as prayed. A prayer can only be
/// marked once its time has come; past days can always be edited.
class PrayerCheckButton extends StatelessWidget {
  const PrayerCheckButton({
    super.key,
    required this.prayer,
    required this.day,
    this.startsAt,
    this.size = 36,
    this.source = 'home',
  });

  final PrayerType prayer;
  final DateTime day;

  /// When the prayer starts; null when unknown (always markable).
  final DateTime? startsAt;
  final double size;
  final String source;

  Future<void> _onTap(BuildContext context) => togglePrayerMark(
    context,
    prayer: prayer,
    day: day,
    startsAt: startsAt,
    source: source,
  );

  @override
  Widget build(BuildContext context) {
    final store = PrayerTrackerStore.instance..ensureLoaded();
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final accent = isDark ? AppColors.softGold : AppColors.emerald;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final prayed = store.isPrayed(day, prayer);
        final startsAt = this.startsAt;
        final upcoming = startsAt != null && DateTime.now().isBefore(startsAt);
        final idleColor = AppColors.adaptiveSecondaryText(
          context,
        ).withValues(alpha: upcoming ? .35 : .8);

        return Tooltip(
          message: l10n.markAsPrayed(prayerLabel(l10n, prayer)),
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => _onTap(context),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: prayed ? accent : Colors.transparent,
                  border: Border.all(
                    color: prayed ? accent : idleColor,
                    width: 1.6,
                  ),
                ),
                child: AppIcon(
                  AppIcons.check,
                  size: size * .58,
                  color: prayed
                      ? (isDark ? AppColors.darkBackground : Colors.white)
                      : idleColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
