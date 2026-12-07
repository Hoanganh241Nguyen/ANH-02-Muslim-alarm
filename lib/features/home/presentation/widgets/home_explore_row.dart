import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/widgets/feature_banner_scope.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../azkar/data/azkar_progress_store.dart';
import '../../../azkar/presentation/pages/azkar_page.dart';
import '../../../guide/prayer_guide_page.dart';
import '../../../khatm/presentation/khatm_page.dart';
import '../../../qada/presentation/qada_page.dart';
import '../../../ramadan/ramadan_page.dart';
import '../../../zakat/zakat_page.dart';

/// Home's occasional tools (the everyday ones are in the Daily Toolkit).
class HomeExploreRow extends StatelessWidget {
  const HomeExploreRow({super.key});

  /// Interstitials only show when a feature is closed, never when it opens.
  /// Prayer pages ([prayerAds]) get the Home ad layout (native + banner),
  /// the others the shared feature banner.
  Future<void> _open(
    BuildContext context,
    String id,
    Widget page, {
    ScreenAds? prayerAds,
  }) async {
    AnalyticsService().trackButtonTap('home', id);
    // Have an interstitial ready by the time the page is closed.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => prayerAds == null
            ? FeatureBannerScope(child: page)
            : PrayerScreenAds(
                nativeType: prayerAds,
                bannerType: prayerAds,
                child: page,
              ),
      ),
    );
    unawaited(AdsService.instance.onToolExit());
  }

  /// Two tiles per row.
  Widget _tileGrid(List<Widget> tiles) {
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: tiles[i]),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < tiles.length ? tiles[i + 1] : const SizedBox(),
              ),
            ],
          ),
        ],
      ],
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
        _tileGrid([
          ListenableBuilder(
            listenable: AzkarProgressStore.instance..ensureLoaded(),
            builder: (context, _) {
              // A check after each of today's finished azkar.
              String part(String label, String category) =>
                  AzkarProgressStore.instance.isDone(category)
                  ? '$label ✓'
                  : label;
              return _ExploreTile(
                icon: Icons.wb_twilight_rounded,
                title: l10n.azkarTitle,
                subtitle:
                    '${part(l10n.azkarCatMorning, 'morning')}'
                    ' · ${part(l10n.azkarCatEvening, 'evening')}',
                onTap: () => _open(context, 'open_azkar', const AzkarPage()),
              );
            },
          ),
          _ExploreTile(
            icon: Icons.nights_stay_rounded,
            title: l10n.ramadanTitle,
            subtitle: l10n.ramadanSubtitle,
            onTap: () => _open(context, 'open_ramadan', const RamadanPage()),
          ),
          _ExploreTile(
            icon: Icons.auto_stories_rounded,
            title: l10n.khatmTitle,
            subtitle: l10n.khatmSubtitle,
            onTap: () => _open(context, 'open_khatm', const KhatmPage()),
          ),
          _ExploreTile(
            icon: Icons.volunteer_activism_rounded,
            title: l10n.zakatTitle,
            subtitle: l10n.zakatSubtitle,
            onTap: () => _open(context, 'open_zakat', const ZakatPage()),
          ),
          _ExploreTile(
            icon: Icons.water_drop_rounded,
            title: l10n.guideTitle,
            subtitle: l10n.guideSubtitle,
            onTap: () => _open(
              context,
              'open_prayer_guide',
              const PrayerGuidePage(),
              prayerAds: ScreenAds.prayerGuide,
            ),
          ),
          _ExploreTile(
            icon: Icons.history_rounded,
            title: l10n.qadaTitle,
            subtitle: l10n.qadaSubtitle,
            onTap: () => _open(
              context,
              'open_qada',
              const QadaPage(),
              prayerAds: ScreenAds.qada,
            ),
          ),
        ]),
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
                child: Icon(icon, color: accent, size: 20),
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
