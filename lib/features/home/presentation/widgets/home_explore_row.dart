import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../holy_message/exit_message_scope.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/widgets/feature_banner_scope.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../ramadan/ramadan_page.dart';
import '../../../../core/widgets/app_icon.dart';

/// No longer shown on Home: every tool moved to the Daily Toolkit, which
/// still opens them with [open].
class HomeExploreRow extends StatelessWidget {
  const HomeExploreRow({super.key});

  /// Interstitials only show when a feature is closed, never when it opens.
  /// Pages with [prayerAds] get the Home ad layout (native, then the
  /// [banner] placement or prayerAds' own), the others the shared feature
  /// banner.
  static Future<void> open(
    BuildContext context,
    String id,
    Widget page, {
    ScreenAds? prayerAds,
    ScreenAds? banner,
  }) async {
    AnalyticsService().trackButtonTap('home', id);
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExitMessageScope(
          screen: id,
          child: prayerAds == null
              ? FeatureBannerScope(child: page)
              : PrayerScreenAds(
                  nativeType: prayerAds,
                  bannerType: banner ?? prayerAds,
                  child: page,
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.exploreMore, style: AppTypography.sectionTitle(context)),
        const SizedBox(height: 12),
        // Everything else moved to page 2 of the Daily Toolkit.
        SizedBox(
          width: double.infinity,
          child: _ExploreTile(
            icon: AppIcons.ramadan,
            title: l10n.ramadanTitle,
            subtitle: l10n.ramadanSubtitle,
            onTap: () => open(context, 'open_ramadan', const RamadanPage()),
          ),
        ),
      ],
    );
  }
}

class _ExploreTile extends StatelessWidget {
  const _ExploreTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accent = AppColors.adaptiveAccent(context);
    return Material(
      color: AppColors.adaptiveCard(context),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          height: 128,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.adaptiveBorder(context)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? .18 : .12),
                  shape: BoxShape.circle,
                ),
                child: AppIcon(icon, color: accent, size: 20),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body(
                  context,
                  size: 14,
                  weight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
