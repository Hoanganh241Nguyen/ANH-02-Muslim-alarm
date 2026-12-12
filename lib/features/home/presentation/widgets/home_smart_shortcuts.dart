import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../holy_message/exit_message_scope.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ad_preloader.dart';
import '../../../../core/widgets/feature_banner_scope.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../azkar/data/azkar_repository.dart';
import '../../../azkar/presentation/pages/azkar_reader_page.dart';
import '../../../khatm/data/khatm_store.dart';
import '../../../khatm/presentation/khatm_page.dart';
import '../../../ramadan/ramadan_page.dart';
import '../../../ramadan/ramadan_service.dart';
import '../../domain/entities/prayer_time.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/offline/offline_guard.dart';
import '../../../../core/widgets/app_icon.dart';

/// Two shortcuts that fit the moment, under the prayer list: the azkar for
/// this time of day, then Ramadan (when it is near) or today's Quran reading.
class HomeSmartShortcuts extends StatelessWidget {
  const HomeSmartShortcuts({super.key, required this.prayers});

  final List<PrayerTime> prayers;

  /// Azkar category for [now]: morning from Fajr, evening from Asr, sleep
  /// from Isha. Before Fajr counts as the night before.
  @visibleForTesting
  static String azkarKeyFor(DateTime now, Map<PrayerType, DateTime> times) {
    final fajr = times[PrayerType.fajr];
    final asr = times[PrayerType.asr];
    final isha = times[PrayerType.isha];
    if (fajr == null || asr == null || isha == null) {
      return now.hour < 12 ? 'morning' : 'evening';
    }
    if (now.isBefore(fajr) || !now.isBefore(isha)) return 'sleep';
    if (now.isBefore(asr)) return 'morning';
    return 'evening';
  }

  Future<void> _openAzkar(BuildContext context, String key) async {
    AnalyticsService().trackButtonTap('home', 'shortcut_azkar_$key');
    // The reader's native starts loading now, while the azkar are read from
    // disk, so it is up (or nearly) when the page opens.
    AdPreloader.instance.warmPage(native: ScreenAds.azkarReaderCollap);
    final categories = await AzkarRepository.instance.load();
    final category = categories.where((c) => c.key == key).firstOrNull;
    if (category == null || !context.mounted) return;
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExitMessageScope(
          screen: 'shortcut_azkar',
          child: AzkarReaderPage(category: category),
        ),
      ),
    );
  }

  /// Interstitials only show when a page is closed, never when it opens.
  Future<void> _push(BuildContext context, String id, Widget page) async {
    AnalyticsService().trackButtonTap('home', id);
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExitMessageScope(
          screen: id,
          child: FeatureBannerScope(child: page),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final key = azkarKeyFor(now, {for (final p in prayers) p.type: p.time});
    final azkarTitle = switch (key) {
      'morning' => l10n.azkarMorning,
      'evening' => l10n.azkarEvening,
      _ => '${l10n.azkarTitle} • ${l10n.azkarCatSleep}',
    };
    final azkarIcon = switch (key) {
      'morning' => Icons.wb_sunny_rounded,
      'evening' => Icons.wb_twilight_rounded,
      _ => Icons.bedtime_rounded,
    };
    final ramadan = RamadanService.statusFor(now);
    final khatm = KhatmStore.instance..ensureLoaded();

    return ListenableBuilder(
      listenable: khatm,
      builder: (context, _) {
        final Widget second;
        if (ramadan.inRamadan || ramadan.daysUntil <= 30) {
          second = _Shortcut(
            feature: OfflineFeature.ramadan,
            icon: AppIcons.ramadan,
            title: ramadan.inRamadan
                ? l10n.ramadanDayOf(ramadan.day)
                : l10n.ramadanDaysUntil(ramadan.daysUntil),
            onTap: () =>
                _push(context, 'shortcut_ramadan', const RamadanPage()),
          );
        } else {
          second = _Shortcut(
            feature: OfflineFeature.khatm,
            icon: Icons.auto_stories_rounded,
            title: khatm.hasPlan
                ? l10n.shortcutKhatmToday
                : l10n.shortcutStartKhatm,
            onTap: () => _push(context, 'shortcut_khatm', const KhatmPage()),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.shortcutsNow, style: AppTypography.sectionTitle(context)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _Shortcut(
                    feature: OfflineFeature.azkar,
                    icon: azkarIcon,
                    title: azkarTitle,
                    onTap: () => runOrWaitOnline(
                      context,
                      OfflineFeature.azkar,
                      () => _openAzkar(context, key),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: second),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.feature,
  });

  /// The [OfflineFeature] it opens: dimmed while that is gated offline.
  final String feature;
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.adaptiveAccent(context);
    final isDark = AppColors.isDark(context);
    return OfflineDim(
      feature: feature,
      child: _buildCard(context, accent, isDark),
    );
  }

  Widget _buildCard(BuildContext context, Color accent, bool isDark) {
    return Material(
      // Near-opaque card so the text stays readable over busy skin art.
      color: isDark
          ? Color.alphaBlend(
              accent.withValues(alpha: .12),
              AppColors.darkCard.withValues(alpha: .92),
            )
          : accent.withValues(alpha: .1),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: accent.withValues(alpha: .35)),
          ),
          child: Row(
            children: [
              AppIcon(icon, color: accent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body(
                    context,
                    size: 13,
                    weight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
