import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';
import '../../../home/domain/entities/prayer_time.dart';
import '../../data/prayer_tracker_store.dart';
import 'prayer_done_popup.dart';

/// Hasanat for marking a prayer; taken back if it is unmarked.
const prayerHasanat = 10;

String prayerLabel(AppLocalizations l10n, PrayerType type) => switch (type) {
  PrayerType.fajr => l10n.fajr,
  PrayerType.dhuhr => l10n.dhuhr,
  PrayerType.asr => l10n.asr,
  PrayerType.maghrib => l10n.maghrib,
  PrayerType.isha => l10n.isha,
};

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

  Future<void> _onTap(BuildContext context) async {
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
    final startsAt = this.startsAt;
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
    await gamification.addHasanat(prayed ? prayerHasanat : -prayerHasanat);
    if (prayed && context.mounted) {
      HapticFeedback.mediumImpact();
      await showPrayerDonePopup(
        context,
        prayer: prayer,
        day: day,
        hasanat: prayerHasanat,
      );
    }
  }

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
                child: Icon(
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
