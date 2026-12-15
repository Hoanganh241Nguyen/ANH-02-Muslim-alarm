import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/widgets/invite_friends_sheet.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/points_celebration.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/premium_service.dart';
import '../../../../core/services/reward_points_service.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/compass_theme.dart';
import '../../../../core/theme/skin_backdrop.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/title_frame.dart';
import '../../../../core/widgets/tool_page.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../shop/presentation/pages/shop_page.dart';
import '../../../qibla/presentation/widgets/compass_effects.dart';
import '../../../tasbih/presentation/providers/tasbih_provider.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../azkar/presentation/pages/azkar_page.dart';
import '../../../home/presentation/widgets/home_daily_toolkit.dart';
import '../../../prayer_tracker/presentation/pages/prayer_tracker_page.dart';
import '../../../../core/widgets/app_bar_scroll_hide.dart';
import '../widgets/daily_gift_card.dart';
import '../widgets/prayer_periods_preview.dart';
import '../widgets/skin_home_preview.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/offline/offline_guard.dart';
import '../../../../core/prayer_alarm/adhan_background.dart';
import '../../../../core/prayer_alarm/prayer_alarm_model.dart';
import '../../../../core/prayer_alarm/prayer_alarm_screen.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// Pick an app skin or a tasbih bead. Unlocked items apply on tap; locked
/// ones open a sheet with the ways to unlock them (progress, rewarded ad,
/// Premium).
class SkinPage extends StatefulWidget {
  const SkinPage({super.key, this.initialTab = 0});

  /// 0 = app skins, 1 = tasbih beads, 2 = title frames, [compassTab] =
  /// Qibla compasses (only while SkinController.compassSkinsEnabled).
  final int initialTab;

  static const int compassTab = 3;

  /// The adhan screen pictures: last, after the compasses when offered.
  static int get adhanTab => SkinController.compassSkinsEnabled ? 4 : 3;

  static Future<void> open(BuildContext context, {int initialTab = 0}) {
    AnalyticsService().trackButtonTap('skins', 'open_tab_$initialTab');
    return Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => SkinPage(initialTab: initialTab)),
    );
  }

  @override
  State<SkinPage> createState() => _SkinPageState();
}

class _SkinPageState extends State<SkinPage> {
  @override
  void initState() {
    super.initState();
    // Opened from anywhere: the "NEW" highlight on Home has done its job.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => SkinController.instance.markSkinsSeen(),
    );
  }

  @override
  Widget build(BuildContext context) =>
      OfflineGuard(feature: OfflineFeature.skins, builder: _buildPage);

  Widget _buildPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    final compasses = SkinController.compassSkinsEnabled;
    final tabCount = compasses ? 5 : 4;
    return DefaultTabController(
      length: tabCount,
      initialIndex: widget.initialTab.clamp(0, tabCount - 1),
      child: AppBarScrollHide(
        child: Scaffold(
          backgroundColor: AppColors.darkBackground,
          body: Stack(
            children: [
              const Positioned.fill(child: AppBackground()),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                      child: AppTopBar(
                        title: l10n.skinsTitle,
                        titleColor: AppColors.darkText,
                        padding: EdgeInsets.zero,
                        leading: const AppBackButton(),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.darkCard.withValues(alpha: .8),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: accent.withValues(alpha: .2)),
                      ),
                      // One font size for every tab: the size at which the
                      // longest label fits its share, so no tab looks smaller.
                      child: LayoutBuilder(
                        builder: (context, box) {
                          final labels = [
                            l10n.skinsTabApp,
                            l10n.skinsTabBeads,
                            l10n.skinsTabFrames,
                            if (compasses) l10n.skinsTabCompass,
                            l10n.skinsTabAdhan,
                          ];
                          final fontSize = _sharedTabFontSize(
                            context,
                            labels,
                            box.maxWidth / labels.length - 12 - 8,
                          );
                          return TabBar(
                            dividerColor: Colors.transparent,
                            labelPadding: const EdgeInsets.symmetric(
                              horizontal: 6,
                            ),
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicator: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            labelColor: AppColors.darkBackground,
                            unselectedLabelColor: AppColors.darkSecondaryText,
                            labelStyle: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: fontSize,
                            ),
                            unselectedLabelStyle: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: fontSize,
                            ),
                            tabs: [for (final l in labels) _FitTab(l)],
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          const _SkinsTab(),
                          const _BeadsTab(),
                          const _FramesTab(),
                          if (compasses) const _CompassTab(),
                          const _AdhanTab(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Largest size up to 14 at which every label in [labels] fits [maxWidth]
/// (bold), so all tabs share it.
double _sharedTabFontSize(
  BuildContext context,
  List<String> labels,
  double maxWidth,
) {
  const base = 14.0;
  final scaler = MediaQuery.textScalerOf(context);
  var widest = 0.0;
  for (final label in labels) {
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: base),
      ),
      maxLines: 1,
      textDirection: Directionality.of(context),
      textScaler: scaler,
    )..layout();
    if (painter.width > widest) widest = painter.width;
    painter.dispose();
  }
  if (widest <= maxWidth || maxWidth <= 0) return base;
  return (base * maxWidth / widest).clamp(9.0, base);
}

/// Tab label that shrinks to fit instead of being cut off (long words in
/// some languages, three tabs side by side).
class _FitTab extends StatelessWidget {
  const _FitTab(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Tab(
    height: 40,
    child: FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1)),
  );
}

/// "6d 4h", "5h", "12m": time left on a trial.
String _shortDuration(Duration d) {
  if (d.inDays >= 1) {
    final h = d.inHours % 24;
    return h == 0 ? '${d.inDays}d' : '${d.inDays}d ${h}h';
  }
  return d.inHours >= 1 ? '${d.inHours}h' : '${d.inMinutes.clamp(1, 59)}m';
}

// ---------------------------------------------------------------------------
// Skins

class _SkinsTab extends StatelessWidget {
  const _SkinsTab();

  @override
  Widget build(BuildContext context) {
    final controller = SkinController.instance;

    return ListenableBuilder(
      listenable: Listenable.merge([controller, RewardPointsService.instance]),
      builder: (context, _) {
        return ScrollFade(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: _PointsBar()),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 12,
                    childAspectRatio: .52,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final skin = AppSkins.all[index];
                    return _SkinCard(
                      skin: skin,
                      unlocked: controller.isUnlocked(skin),
                      selected: controller.selectedId == skin.id,
                      trialLeft: controller.isOwned(skin)
                          ? null
                          : controller.trialLeft(skin.id),
                      onTap: () => _onSkinTap(context, skin),
                    );
                  }, childCount: AppSkins.all.length),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onSkinTap(BuildContext context, AppSkin skin) {
    final controller = SkinController.instance;
    if (controller.isUnlocked(skin)) {
      AnalyticsService().trackButtonTap('skins', 'apply_${skin.id}');
      controller.select(skin);
      return;
    }
    final l10n = AppLocalizations.of(context);
    _showUnlockSheet(
      context,
      title: skinName(l10n, skin),
      preview: SizedBox(width: 100, height: 182, child: _skinPreview(skin)),
      analyticsId: 'skin_${skin.id}',
      // Premium-only skins open with Premium alone (no ad trial).
      allowAd: !skin.premiumOnly,
      note: skin.id == SkinController.ramadanId
          ? l10n.skinRamadanPremiumNote
          : null,
      onUnlocked: () {
        controller.startTrial(skin.id);
        controller.select(skin);
      },
      pointsCost: skin.pointsCost > 0 ? skin.pointsCost : null,
      onRedeemed: () async {
        await controller.unlockForever(skin.id);
        controller.select(skin);
      },
    );
  }
}

/// A skin's preview: the prayer-time skin shows its four periods side by
/// side, so it reads as a theme that changes through the day.
Widget _skinPreview(AppSkin skin) => skin.followsPrayerTimes
    ? const PrayerPeriodsPreview()
    : _SkinPreview(skin: skin);

String skinName(AppLocalizations l10n, AppSkin skin) => switch (skin.id) {
  'desert' => l10n.skinDesert,
  'medina' => l10n.skinMedina,
  'andalus' => l10n.skinAndalus,
  'isfahan' => l10n.skinIsfahan,
  'amethyst' => l10n.skinAmethyst,
  'onyx_gold' => l10n.skinOnyxGold,
  'ramadan' => l10n.skinRamadan,
  'prayer_time' => l10n.skinPrayerTime,
  _ => l10n.skinEmerald,
};

/// "Free now" during Ramadan, "free all month of Ramadan" the rest of the
/// year.
String _ramadanFreeText(AppLocalizations l10n) => SkinController.isRamadanNow
    ? l10n.skinRamadanFreeNow
    : l10n.skinRamadanFreeLine;

String _skinDescription(AppLocalizations l10n, AppSkin skin) =>
    switch (skin.id) {
      'desert' => l10n.skinDesertDesc,
      'medina' => l10n.skinMedinaDesc,
      'andalus' => l10n.skinAndalusDesc,
      'isfahan' => l10n.skinIsfahanDesc,
      'amethyst' => l10n.skinAmethystDesc,
      'onyx_gold' => l10n.skinOnyxGoldDesc,
      'ramadan' => l10n.skinRamadanDesc,
      'prayer_time' => l10n.skinPrayerTimeDesc,
      _ => l10n.skinEmeraldDesc,
    };

class _SkinCard extends StatelessWidget {
  const _SkinCard({
    required this.skin,
    required this.unlocked,
    required this.selected,
    required this.onTap,
    this.trialLeft,
  });

  final AppSkin skin;
  final bool unlocked;
  final bool selected;
  final Duration? trialLeft;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    return Material(
      color: AppColors.darkCard.withValues(alpha: .86),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: selected ? accent : accent.withValues(alpha: .16),
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _skinPreview(skin),
                    if (!unlocked)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: ColoredBox(
                          color: Colors.black.withValues(alpha: .45),
                          child: Center(
                            child: CircleAvatar(
                              radius: 22,
                              backgroundColor: Colors.black.withValues(
                                alpha: .55,
                              ),
                              child: AppIcon(
                                skin.premiumOnly
                                    ? Icons.workspace_premium_rounded
                                    : Icons.lock_rounded,
                                color: skin.premiumOnly
                                    ? AppColors.hasanatGold
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: _TierBadge(tier: skin.tier),
                    ),
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: _PreviewButton(
                        onTap: () => _showItemPreview(
                          context,
                          title: skinName(l10n, skin),
                          note: skin.id == SkinController.ramadanId
                              ? _ramadanFreeText(l10n)
                              : null,
                          unlocked: unlocked,
                          onUse: onTap,
                          // The Home screen in this skin's colors.
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: SizedBox(
                              width: 320,
                              height: 640,
                              child: FittedBox(
                                child: SkinHomePreview(skin: skin),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (skin.followsPrayerTimes)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: _LiveBadge(text: l10n.skinPrayerTimeBadge),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                skinName(l10n, skin),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.darkText,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              // The Ramadan skin says plainly that it is free all month.
              if (skin.id == SkinController.ramadanId)
                Text(
                  _ramadanFreeText(l10n),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.hasanatGold,
                    fontSize: 11.5,
                    height: 1.3,
                    fontWeight: FontWeight.w800,
                  ),
                )
              else
                Text(
                  _skinDescription(l10n, skin),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.darkSecondaryText,
                    fontSize: 11.5,
                    height: 1.3,
                  ),
                ),
              const SizedBox(height: 8),
              _StatusPill(
                selected: selected,
                unlocked: unlocked,
                premium: skin.premiumOnly,
                trialLeft: trialLeft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small phone-screen preview drawn in the skin's own colors.
class _SkinPreview extends StatelessWidget {
  const _SkinPreview({required this.skin});

  final AppSkin skin;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        fit: StackFit.expand,
        children: [
          SkinBackdropView(
            skin: skin,
            scale: .5,
            cacheWidth: (200 * dpr).round(),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 34, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 6,
                  decoration: BoxDecoration(
                    color: skin.secondaryText.withValues(alpha: .6),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 72,
                  height: 10,
                  decoration: BoxDecoration(
                    color: skin.text,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  height: 46,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: skin.card.withValues(alpha: .86),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: skin.accent.withValues(alpha: .3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 50,
                        height: 5,
                        color: skin.secondaryText.withValues(alpha: .7),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: .62,
                          minHeight: 5,
                          color: skin.accent,
                          backgroundColor: Colors.white.withValues(alpha: .1),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    for (var i = 0; i < 3; i++) ...[
                      if (i > 0) const SizedBox(width: 5),
                      Expanded(
                        child: Container(
                          height: 28,
                          decoration: BoxDecoration(
                            color: skin.card.withValues(alpha: .86),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: skin.accent.withValues(alpha: .22),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const Spacer(),
                Container(
                  height: 22,
                  decoration: BoxDecoration(
                    color: skin.accent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Beads

class _BeadsTab extends StatelessWidget {
  const _BeadsTab();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TasbihProvider>();
    final selected = provider.beadShape;

    return ScrollFade(
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: _PointsBar()),
          SliverToBoxAdapter(child: _BeadShowcase(shape: selected)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 10,
                childAspectRatio: .66,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final shape = TasbihBeadShape.values[index];
                return _BeadCard(
                  shape: shape,
                  unlocked: provider.isBeadUnlocked(shape),
                  selected: shape == selected,
                  trialLeft: provider.isBeadOwned(shape)
                      ? null
                      : SkinController.instance.trialLeft(shape.trialKey),
                  onTap: () => _onBeadTap(context, provider, shape),
                );
              }, childCount: TasbihBeadShape.values.length),
            ),
          ),
        ],
      ),
    );
  }

  void _onBeadTap(
    BuildContext context,
    TasbihProvider provider,
    TasbihBeadShape shape,
  ) {
    if (provider.isBeadUnlocked(shape)) {
      AnalyticsService().trackButtonTap('skins', 'bead_${shape.name}');
      provider.setBeadShape(shape);
      return;
    }
    final l10n = AppLocalizations.of(context);
    _showUnlockSheet(
      context,
      title: shape.localizedName(l10n),
      preview: Image.asset(shape.imageAsset, width: 110, height: 110),
      analyticsId: 'bead_${shape.name}',
      onUnlocked: () => provider.unlockBeadShape(shape),
      pointsCost: shape.pointsCost,
      onRedeemed: () async => provider.ownBeadForever(shape),
    );
  }
}

/// The chosen bead on a short silk strand, as on the Tasbih screen.
class _BeadShowcase extends StatelessWidget {
  const _BeadShowcase({required this.shape});

  final TasbihBeadShape shape;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: RadialGradient(
          colors: [
            shape.highlightColor.withValues(alpha: .22),
            AppColors.darkCard.withValues(alpha: .85),
          ],
          radius: .9,
        ),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .2)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // String and beads share one centre line, above the name.
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 32,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 2.4,
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  color: shape.highlightColor.withValues(alpha: .55),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final size in const [40.0, 54.0, 84.0, 54.0, 40.0])
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Image.asset(
                          shape.imageAsset,
                          width: size,
                          height: size,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 12,
            child: Text(
              shape.localizedName(l10n),
              style: TextStyle(
                color: AppColors.darkText,
                fontWeight: FontWeight.w800,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BeadCard extends StatelessWidget {
  const _BeadCard({
    required this.shape,
    required this.unlocked,
    required this.selected,
    required this.onTap,
    this.trialLeft,
  });

  final TasbihBeadShape shape;
  final bool unlocked;
  final bool selected;
  final Duration? trialLeft;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    return Material(
      color: AppColors.darkCard.withValues(alpha: .86),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(6, 10, 6, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? accent : accent.withValues(alpha: .14),
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: _TierBadge(tier: shape.level, small: true),
              ),
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Decoded at tile size, and faded by the image itself
                    // (an Opacity layer per tile is costly while scrolling).
                    Image.asset(
                      shape.imageAsset,
                      fit: BoxFit.contain,
                      cacheWidth: 240,
                      opacity: AlwaysStoppedAnimation(unlocked ? 1 : .45),
                      filterQuality: FilterQuality.medium,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: _PreviewButton(
                        small: true,
                        onTap: () => _showItemPreview(
                          context,
                          title: shape.localizedName(l10n),
                          unlocked: unlocked,
                          onUse: onTap,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                shape.imageAsset,
                                width: 220,
                                height: 220,
                              ),
                              _BeadShowcase(shape: shape),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (!unlocked)
                      AppIcon(
                        shape.premiumOnly
                            ? Icons.workspace_premium_rounded
                            : Icons.lock_rounded,
                        color: shape.premiumOnly
                            ? AppColors.hasanatGold
                            : Colors.white,
                        size: 26,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                shape.localizedName(l10n),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.darkText,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              _StatusPill(
                selected: selected,
                unlocked: unlocked,
                compact: true,
                premium: shape.premiumOnly,
                trialLeft: trialLeft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared pieces

class _ProgressChip extends StatelessWidget {
  const _ProgressChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 4, 16, 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.softGold.withValues(alpha: .14),
          borderRadius: BorderRadius.circular(99),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(icon, size: 16, color: AppColors.softGold),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                color: AppColors.softGold,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TierBadge extends StatelessWidget {
  const _TierBadge({required this.tier, this.small = false});

  final int tier;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 6 : 8,
        vertical: small ? 2 : 3,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .45),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .4)),
      ),
      child: Text(
        'Lv $tier',
        style: TextStyle(
          color: AppColors.softGold,
          fontSize: small ? 10 : 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.selected,
    required this.unlocked,
    this.premium = false,
    this.compact = false,
    this.trialLeft,
  });

  final bool selected;
  final bool unlocked;
  final bool premium;
  final bool compact;

  /// Set while the item is open through a rewarded-ad trial (24 h by default).
  final Duration? trialLeft;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    final trial = trialLeft;
    final trialText = trial == null
        ? null
        : l10n.skinTrialLeft(_shortDuration(trial));
    final (label, bg, fg, icon) = selected
        ? (
            trialText ?? l10n.skinInUse,
            accent,
            AppColors.darkBackground,
            trialText == null ? AppIcons.check : Icons.timer_outlined,
          )
        : trialText != null
        ? (
            trialText,
            accent.withValues(alpha: .16),
            accent,
            Icons.timer_outlined,
          )
        : unlocked
        ? (
            l10n.skinApply,
            accent.withValues(alpha: .16),
            accent,
            null as IconData?,
          )
        // Locked: an Unlock button; the card's tap opens the unlock sheet
        // with both ways to open it (rewarded trial, Premium).
        : (
            l10n.skinUnlockButton,
            premium ? AppColors.hasanatGold : accent,
            AppColors.darkBackground,
            premium ? Icons.workspace_premium_rounded : Icons.lock_open_rounded,
          );
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: compact ? 5 : 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            AppIcon(icon, size: compact ? 12 : 14, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontSize: compact ? 10.5 : 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Shows the skins rewarded ad and calls [onEarned] once the reward has
/// come in and the ad is closed. [onWaiting] reports while it still loads.
/// Returns false when no ad could be shown, after a "not ready" toast
/// unless [toastIfNotShown] is false (the caller shows it in its sheet).
Future<bool> _showRewardedAd(
  ScaffoldMessengerState messenger,
  AppLocalizations l10n, {
  required VoidCallback onEarned,
  required ValueChanged<bool> onWaiting,
  bool toastIfNotShown = true,
}) async {
  // Still loading (opened a moment ago): wait for it.
  if (!AdsService.instance.isRewardedReady(RewardedPlacement.skin)) {
    onWaiting(true);
    await AdsService.instance.ensureRewarded(RewardedPlacement.skin);
    onWaiting(false);
  }
  // The SDK may report the reward before or after the ad is closed,
  // depending on the device: grant once both have happened, whichever
  // comes last (checking only on close missed rewards that came after it).
  var earned = false;
  var closed = false;
  var granted = false;
  void grant() {
    if (granted || !earned || !closed) return;
    granted = true;
    onEarned();
  }

  final shown = await AdsService.instance.showRewarded(
    RewardedPlacement.skin,
    onRewarded: (_) {
      earned = true;
      grant();
    },
    onClosed: () {
      closed = true;
      grant();
    },
  );
  if (!shown && toastIfNotShown) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.skinAdNotReady)));
  }
  return shown;
}

/// Ways to unlock a locked skin or bead: a rewarded ad opens that one item
/// for SkinController.trialDuration, points open it for good, Premium opens
/// everything for good.
void _showUnlockSheet(
  BuildContext context, {
  required String title,
  required Widget preview,
  required String analyticsId,
  required VoidCallback onUnlocked,
  int? pointsCost,
  Future<void> Function()? onRedeemed,
  bool allowAd = true,
  String? note,
}) {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  // Inner builders below shadow `context` with the sheet's own.
  final pageContext = context;
  final points = RewardPointsService.instance;
  // The rewarded ad loads when someone opens a locked item, not when the
  // page opens: most visits never watch one, and an ad loaded and not
  // shown lowers the show rate. It is usually ready by the time they tap.
  final adShown = allowAd && AdsService.instance.rewardedSkinEnabled;
  if (adShown) {
    unawaited(AdsService.instance.loadRewarded(RewardedPlacement.skin));
  }
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    // Size to the content (and scroll on short screens) instead of the
    // default 9/16 cap, which cut off the Premium button.
    isScrollControlled: true,
    builder: (sheetContext) {
      var waitingForAd = false;
      return SafeArea(
        child: ScrollFade(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                preview,
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.darkText,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (note != null) ...[
                  const SizedBox(height: 6),
                  _NoteChip(text: note),
                ],
                const SizedBox(height: 16),
                if (adShown) ...[
                  StatefulBuilder(
                    builder: (context, setButtonState) => FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: waitingForAd
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const AppIcon(AppIcons.playCircleFill),
                      label: Text(_watchAdLabel(l10n)),
                      onPressed: waitingForAd
                          ? null
                          : () async {
                              AnalyticsService().trackButtonTap(
                                'skins',
                                'ad_$analyticsId',
                              );
                              final shown = await _showRewardedAd(
                                messenger,
                                l10n,
                                onWaiting: (waiting) {
                                  if (sheetContext.mounted) {
                                    setButtonState(
                                      () => waitingForAd = waiting,
                                    );
                                  }
                                },
                                onEarned: () {
                                  onUnlocked();
                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(_trialToast(l10n, title)),
                                    ),
                                  );
                                },
                              );
                              if (shown && sheetContext.mounted) {
                                Navigator.pop(sheetContext);
                              }
                            },
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (pointsCost != null && onRedeemed != null) ...[
                  ListenableBuilder(
                    listenable: points,
                    builder: (context, _) {
                      final enough = points.balance >= pointsCost;
                      return FilledButton.tonalIcon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: AppIcon(
                          enough
                              ? Icons.stars_rounded
                              : Icons.checklist_rounded,
                        ),
                        label: Text(
                          enough
                              ? l10n.pointsRedeem(pointsCost)
                              : '${l10n.pointsNeedMore(pointsCost - points.balance)}'
                                    ' · ${l10n.pointsTasksButton}',
                        ),
                        onPressed: () async {
                          if (!enough) {
                            AnalyticsService().trackButtonTap(
                              'skins',
                              'points_tasks_$analyticsId',
                            );
                            // One sheet at a time: tasks replace this one
                            // rather than stacking over it.
                            Navigator.of(sheetContext).pop();
                            if (pageContext.mounted) {
                              _showTasksSheet(pageContext);
                            }
                            return;
                          }
                          if (!points.spend(pointsCost, item: analyticsId)) {
                            return;
                          }
                          await onRedeemed();
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(l10n.pointsUnlockedToast(title)),
                            ),
                          );
                          if (sheetContext.mounted) Navigator.pop(sheetContext);
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                ],
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    foregroundColor: AppColors.hasanatGold,
                    side: BorderSide(
                      color: AppColors.hasanatGold.withValues(alpha: .6),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const AppIcon(Icons.workspace_premium_rounded),
                  label: Text(l10n.skinGetPremium),
                  onPressed: () {
                    AnalyticsService().trackButtonTap(
                      'skins',
                      'premium_$analyticsId',
                    );
                    Navigator.pop(sheetContext);
                    // Premium opens every skin and bead, plus the rest.
                    navigator.push<void>(
                      MaterialPageRoute(
                        builder: (_) => const ShopPage(
                          initialProductId: PremiumService.yearlyId,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Points balance and the way to today's tasks, above the skins and beads.
class _PointsBar extends StatelessWidget {
  const _PointsBar();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final points = RewardPointsService.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([points, SkinController.instance]),
      builder: (context, _) {
        // Premium already owns everything: no points to earn for.
        if (SkinController.instance.isPremium) return const SizedBox.shrink();
        final left =
            (points.dailyGiftReady ? 1 : 0) +
            [
              for (final t in DailyTask.values)
                if (_taskVisible(t) && !points.isDone(t)) t,
            ].length;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Material(
            color: AppColors.darkCard.withValues(alpha: .86),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                AnalyticsService().trackButtonTap('skins', 'points_tasks');
                _showTasksSheet(context);
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.softGold.withValues(alpha: .2),
                  ),
                ),
                child: Row(
                  children: [
                    AppIcon(Icons.stars_rounded, color: AppColors.softGold),
                    const SizedBox(width: 8),
                    // Counts up to a new balance so a gain is seen.
                    TweenAnimationBuilder<int>(
                      tween: IntTween(end: points.balance),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => Text(
                        l10n.pointsBalance(value),
                        style: TextStyle(
                          color: AppColors.softGold,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.pointsTasksSubtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.darkSecondaryText,
                          fontSize: 11.5,
                          height: 1.25,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Badge(
                      isLabelVisible: left > 0,
                      label: Text('$left'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.softGold,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          l10n.pointsTasksButton,
                          style: TextStyle(
                            color: AppColors.darkBackground,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The gift wheel takes the place of the ad task.
bool _taskVisible(DailyTask task) => task != DailyTask.watchAd;

String _taskLabel(AppLocalizations l10n, DailyTask task) => switch (task) {
  DailyTask.prayers => l10n.pointsTaskPrayers,
  DailyTask.quran => l10n.pointsTaskQuran,
  DailyTask.tasbih => l10n.pointsTaskTasbih,
  DailyTask.azkar => l10n.pointsTaskAzkar,
  DailyTask.invite => l10n.pointsTaskInvite,
  DailyTask.watchAd => l10n.pointsTaskWatchAd(
    RewardPointsService.instance.adsToday.clamp(
      0,
      RewardPointsService.adTasksPerDay,
    ),
    RewardPointsService.adTasksPerDay,
  ),
};

/// Today's tasks, each with its points and whether it is done; the ad task
/// can be done right here.
void _showTasksSheet(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  final points = RewardPointsService.instance;
  if (_taskVisible(DailyTask.watchAd) && points.adsLeftToday > 0) {
    unawaited(AdsService.instance.loadRewarded(RewardedPlacement.skin));
  }
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      var waitingForAd = false;
      // A toast would sit behind this sheet: say it in the sheet instead.
      var adNotReady = false;
      late StateSetter setSheetState;
      Future<void> watchAd() async {
        AnalyticsService().trackButtonTap('skins', 'points_ad');
        setSheetState(() => adNotReady = false);
        final shown = await _showRewardedAd(
          messenger,
          l10n,
          toastIfNotShown: false,
          onWaiting: (waiting) {
            if (sheetContext.mounted) {
              setSheetState(() => waitingForAd = waiting);
            }
          },
          onEarned: () {
            if (points.complete(DailyTask.watchAd)) {
              showPointsCelebration(
                sheetContext.mounted ? sheetContext : navigator.context,
                points: DailyTask.watchAd.points,
                balance: points.balance,
              );
            }
            // Next one ready for the
            // next tap.
            if (points.adsLeftToday > 0) {
              unawaited(
                AdsService.instance.loadRewarded(RewardedPlacement.skin),
              );
            }
          },
        );
        if (!shown && sheetContext.mounted) {
          setSheetState(() => adNotReady = true);
        }
      }

      return SafeArea(
        child: StatefulBuilder(
          builder: (context, setState) {
            setSheetState = setState;
            return ListenableBuilder(
              listenable: points,
              builder: (context, _) => ScrollFade(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.pointsTasksTitle,
                              style: TextStyle(
                                color: AppColors.darkText,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          AppIcon(
                            Icons.stars_rounded,
                            color: AppColors.softGold,
                          ),
                          const SizedBox(width: 4),
                          // Counts up to a new balance so a gain is seen.
                          TweenAnimationBuilder<int>(
                            tween: IntTween(end: points.balance),
                            duration: const Duration(milliseconds: 900),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, _) => Text(
                              l10n.pointsBalance(value),
                              style: TextStyle(
                                color: AppColors.softGold,
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.pointsTasksSubtitle,
                        style: TextStyle(
                          color: AppColors.darkSecondaryText,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      DailyGiftCard(
                        onClaim: () {
                          AnalyticsService().trackButtonTap(
                            'skins',
                            'daily_gift',
                          );
                          final gift = points.claimDailyGift();
                          if (gift == 0) return;
                          showPointsCelebration(
                            sheetContext,
                            points: gift,
                            balance: points.balance,
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      for (final task in DailyTask.values)
                        if (_taskVisible(task))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _TaskRow(
                              label: _taskLabel(l10n, task),
                              points: task.points,
                              done: points.isDone(task),
                              onTap: points.isDone(task)
                                  ? null
                                  : task == DailyTask.watchAd
                                  ? (waitingForAd ? null : watchAd)
                                  : () {
                                      AnalyticsService().trackButtonTap(
                                        'skins',
                                        'points_task_${task.name}',
                                      );
                                      Navigator.of(sheetContext).pop();
                                      unawaited(
                                        _openTask(navigator.context, task),
                                      );
                                    },
                              highlight:
                                  task == DailyTask.watchAd &&
                                  !points.isDone(task),
                              action:
                                  task == DailyTask.watchAd &&
                                      !points.isDone(task)
                                  ? _AdPlayBadge(waiting: waitingForAd)
                                  : null,
                            ),
                          ),
                      if (adNotReady)
                        Text(
                          l10n.skinAdNotReady,
                          style: TextStyle(
                            color: AppColors.darkSecondaryText,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.label,
    required this.points,
    required this.done,
    this.action,
    this.onTap,
    this.highlight = false,
  });

  final String label;
  final int points;
  final bool done;
  final Widget? action;

  /// The ad task, done right here: gold card with a glow so it stands out.
  final bool highlight;

  /// Opens the screen where this task is done; null when it can't be.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.softGold;
    final row = Ink(
      padding: EdgeInsets.fromLTRB(
        12,
        highlight ? 12 : 10,
        10,
        highlight ? 12 : 10,
      ),
      decoration: BoxDecoration(
        color: highlight ? null : AppColors.darkCard.withValues(alpha: .86),
        gradient: highlight
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(
                    accent.withValues(alpha: .32),
                    AppColors.darkCard,
                  ),
                  Color.alphaBlend(
                    accent.withValues(alpha: .1),
                    AppColors.darkCard,
                  ),
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          width: highlight ? 1.5 : 1,
          color: highlight
              ? accent.withValues(alpha: .9)
              : done
              ? accent.withValues(alpha: .5)
              : accent.withValues(alpha: .15),
        ),
        boxShadow: highlight
            ? [
                BoxShadow(
                  color: accent.withValues(alpha: .35),
                  blurRadius: 16,
                  spreadRadius: -2,
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          AppIcon(
            highlight
                ? Icons.ondemand_video_rounded
                : done
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked,
            color: done || highlight ? accent : AppColors.darkSecondaryText,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.darkText,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                decoration: done ? TextDecoration.lineThrough : null,
                decorationColor: AppColors.darkSecondaryText,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '+$points',
            style: TextStyle(
              color: accent,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
          if (action != null) ...[const SizedBox(width: 6), action!],
          if (onTap != null && action == null) ...[
            const SizedBox(width: 2),
            AppIcon(
              Icons.chevron_right_rounded,
              color: AppColors.darkSecondaryText,
              size: 22,
            ),
          ],
        ],
      ),
    );
    if (onTap == null) return row;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: row,
      ),
    );
  }
}

/// Opens the screen where [task] is done, the same way home opens it.
Future<void> _openTask(BuildContext context, DailyTask task) async {
  switch (task) {
    case DailyTask.quran:
      await HomeDailyToolkit.openQuran(context, from: 'skins');
    case DailyTask.tasbih:
      await HomeDailyToolkit.openTasbih(context, from: 'skins');
    case DailyTask.prayers:
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const PrayerScreenAds(
            nativeType: ScreenAds.pray,
            bannerType: ScreenAds.pray,
            child: PrayerTrackerPage(),
          ),
        ),
      );
    case DailyTask.azkar:
      AdsService.instance.warmInterstitial(InterTrigger.toolExit);
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const PrayerScreenAds(
            nativeType: ScreenAds.azkarListCollap,
            bannerType: ScreenAds.feature,
            child: AzkarPage(),
          ),
        ),
      );
    case DailyTask.invite:
      await showInviteFriendsSheet(context, from: 'skins');
    case DailyTask.watchAd:
      break;
  }
}

/// Gold play disc on the ad task (the whole row is the button).
class _AdPlayBadge extends StatelessWidget {
  const _AdPlayBadge({required this.waiting});

  final bool waiting;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.softGold;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent,
        boxShadow: [
          BoxShadow(color: accent.withValues(alpha: .5), blurRadius: 10),
        ],
      ),
      child: waiting
          ? SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.darkBackground,
              ),
            )
          : AppIcon(
              Icons.play_arrow_rounded,
              color: AppColors.darkBackground,
              size: 26,
            ),
    );
  }
}

/// One line under the title of the unlock sheet, e.g. how a Premium-only
/// skin can also be had for free.
class _NoteChip extends StatelessWidget {
  const _NoteChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final gold = AppColors.hasanatGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: gold.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: gold.withValues(alpha: .5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(Icons.workspace_premium_rounded, size: 16, color: gold),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.darkText,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Auto" tag on the prayer-time skin's card.
class _LiveBadge extends StatelessWidget {
  const _LiveBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.softGold,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(
            Icons.schedule_rounded,
            size: 11,
            color: AppColors.darkBackground,
          ),
          const SizedBox(width: 3),
          Text(
            text,
            style: TextStyle(
              color: AppColors.darkBackground,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Title frames (all free)

class _FramesTab extends StatelessWidget {
  const _FramesTab();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final names = [
      l10n.frameNone,
      l10n.frameCartouche,
      l10n.frameClassic,
      l10n.frameMihrab,
      l10n.frameOttoman,
      l10n.frameStar,
      l10n.frameVine,
      l10n.frameBeads,
      l10n.frameRoyal,
    ];
    return ListenableBuilder(
      listenable: SkinController.instance,
      builder: (context, _) {
        final selected = SkinController.instance.titleFrame;
        final accent = AppColors.softGold;
        return ScrollFade(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
            children: [
              _ProgressChip(
                icon: Icons.auto_awesome_rounded,
                text: l10n.frameHint,
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < TitleFrame.count; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () {
                      AnalyticsService().trackButtonTap('skins', 'frame_$i');
                      SkinController.instance.setTitleFrame(i);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                      decoration: BoxDecoration(
                        color: AppColors.darkCard.withValues(alpha: .82),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: i == selected
                              ? accent
                              : accent.withValues(alpha: .15),
                          width: i == selected ? 1.6 : 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Center(
                            child: TitleFrame(
                              style: i,
                              color: accent,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Al-Faatiha',
                                    style: TextStyle(
                                      color: AppColors.darkText,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    'The Opening',
                                    style: TextStyle(
                                      color: AppColors.darkSecondaryText,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  names[i],
                                  style: TextStyle(
                                    color: AppColors.darkSecondaryText,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              if (i == selected)
                                AppIcon(
                                  Icons.check_circle_rounded,
                                  color: accent,
                                  size: 20,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// The labels say the rewarded trial length in days when it is whole days, else in hours.
String _watchAdLabel(AppLocalizations l10n) {
  final hours = SkinController.trialDuration.inHours;
  return hours > 0 && hours % 24 == 0
      ? l10n.skinWatchAdDays(hours ~/ 24)
      : l10n.skinWatchAdHours(hours);
}

String _trialToast(AppLocalizations l10n, String name) {
  final hours = SkinController.trialDuration.inHours;
  return hours > 0 && hours % 24 == 0
      ? l10n.skinTrialToastDays(name, hours ~/ 24)
      : l10n.skinTrialToastHours(name, hours);
}

// ---------------------------------------------------------------------------
// Compasses

String compassName(AppLocalizations l10n, CompassSkin? compass) =>
    switch (compass?.id) {
      null => l10n.compassFollowTheme,
      'crystal_emerald' => l10n.compassCrystalEmerald,
      'brass_filigree' => l10n.compassBrassFiligree,
      'malachite' => l10n.compassMalachite,
      'ivory_ebony' => l10n.compassIvoryEbony,
      'stained_glass' => l10n.compassStainedGlass,
      _ => l10n.compassAstrolabe,
    };

/// Standalone Qibla compasses: "Match theme" first, then the ones bought
/// on their own (rewarded-ad trial, points, Premium).
class _CompassTab extends StatelessWidget {
  const _CompassTab();

  @override
  Widget build(BuildContext context) {
    final controller = SkinController.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([controller, RewardPointsService.instance]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final active = controller.activeCompass;
        return ScrollFade(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: _PointsBar()),
              SliverToBoxAdapter(
                child: _CompassShowcase(
                  theme: controller.compassTheme,
                  name: compassName(l10n, active),
                ),
              ),
              SliverToBoxAdapter(
                child: _ProgressChip(
                  icon: Icons.auto_awesome_rounded,
                  text: l10n.compassHint,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: .74,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    if (index == 0) {
                      return _CompassCard(
                        theme: CompassTheme.of(SkinController.current),
                        name: l10n.compassFollowTheme,
                        unlocked: true,
                        selected: active == null,
                        onTap: () {
                          AnalyticsService().trackButtonTap(
                            'skins',
                            'compass_theme',
                          );
                          controller.selectCompass(null);
                        },
                      );
                    }
                    final compass = CompassSkins.all[index - 1];
                    return _CompassCard(
                      theme: compass.theme,
                      name: compassName(l10n, compass),
                      tier: compass.tier,
                      unlocked: controller.isCompassUnlocked(compass),
                      selected: active?.id == compass.id,
                      trialLeft: controller.isCompassOwned(compass)
                          ? null
                          : controller.trialLeft(compass.trialKey),
                      onTap: () => _onCompassTap(context, compass),
                    );
                  }, childCount: CompassSkins.all.length + 1),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onCompassTap(BuildContext context, CompassSkin compass) {
    final controller = SkinController.instance;
    if (controller.isCompassUnlocked(compass)) {
      AnalyticsService().trackButtonTap('skins', 'compass_${compass.id}');
      controller.selectCompass(compass);
      return;
    }
    final l10n = AppLocalizations.of(context);
    _showUnlockSheet(
      context,
      title: compassName(l10n, compass),
      preview: Padding(
        padding: const EdgeInsets.all(12),
        child: CompassFace(theme: compass.theme, size: 150, animate: true),
      ),
      analyticsId: 'compass_${compass.id}',
      onUnlocked: () => controller.trialCompass(compass),
      pointsCost: compass.pointsCost,
      onRedeemed: () => controller.ownCompass(compass),
    );
  }
}

/// The compass in use, large and with its live effects.
class _CompassShowcase extends StatelessWidget {
  const _CompassShowcase({required this.theme, required this.name});

  final CompassTheme theme;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 6),
      padding: const EdgeInsets.fromLTRB(0, 18, 0, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: RadialGradient(
          colors: [
            theme.glow.withValues(alpha: .16),
            AppColors.darkCard.withValues(alpha: .85),
          ],
          radius: .9,
        ),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .2)),
      ),
      child: Column(
        children: [
          CompassFace(theme: theme, size: 190, animate: true),
          const SizedBox(height: 10),
          Text(
            name,
            style: TextStyle(
              color: AppColors.darkText,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompassCard extends StatelessWidget {
  const _CompassCard({
    required this.theme,
    required this.name,
    required this.unlocked,
    required this.selected,
    required this.onTap,
    this.tier,
    this.trialLeft,
  });

  final CompassTheme theme;
  final String name;
  final bool unlocked;
  final bool selected;
  final VoidCallback onTap;

  /// Null for "Match theme".
  final int? tier;
  final Duration? trialLeft;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.softGold;
    return Material(
      color: AppColors.darkCard.withValues(alpha: .86),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? accent : accent.withValues(alpha: .14),
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: tier == null
                    ? AppIcon(
                        Icons.palette_outlined,
                        size: 18,
                        color: accent.withValues(alpha: .8),
                      )
                    : _TierBadge(tier: tier!, small: true),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final size = math.min(box.maxWidth, box.maxHeight);
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        Opacity(
                          opacity: unlocked ? 1 : .5,
                          child: CompassFace(theme: theme, size: size),
                        ),
                        if (!unlocked)
                          const AppIcon(
                            Icons.lock_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: _PreviewButton(
                            small: true,
                            onTap: () => _showItemPreview(
                              context,
                              title: name,
                              unlocked: unlocked,
                              onUse: onTap,
                              child: CompassFace(
                                theme: theme,
                                size: 280,
                                animate: true,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 6),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.darkText,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              _StatusPill(
                selected: selected,
                unlocked: unlocked,
                compact: true,
                trialLeft: trialLeft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Adhan screen pictures

/// Opens the locked adhan picture [asset] (ad trial, points or Premium) and
/// picks it, for [prayer] only when given.
void showAdhanUnlockSheet(
  BuildContext context,
  String asset, {
  String? prayer,
  required VoidCallback onOpened,
}) {
  final controller = SkinController.instance;
  final name = asset.split('/').last.split('.').first;
  _showUnlockSheet(
    context,
    title: AppLocalizations.of(context).adhanBackgroundTitle,
    preview: ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image(
        image: ResizeImage(AssetImage(asset), width: 300),
        width: 120,
        height: 213,
        fit: BoxFit.cover,
      ),
    ),
    analyticsId: 'adhan_$name',
    onUnlocked: () async {
      await controller.trialAdhan(asset, prayer: prayer);
      onOpened();
    },
    pointsCost: AdhanBackground.locked[asset]?.points,
    onRedeemed: () async {
      await controller.ownAdhan(asset, prayer: prayer);
      onOpened();
    },
  );
}

class _AdhanTab extends StatefulWidget {
  const _AdhanTab();

  @override
  State<_AdhanTab> createState() => _AdhanTabState();
}

class _AdhanTabState extends State<_AdhanTab> {
  late String _selected = AdhanBackground.current();

  Future<void> _onTap(String asset) async {
    final controller = SkinController.instance;
    final name = asset.split('/').last.split('.').first;
    if (controller.isAdhanUnlocked(asset)) {
      AnalyticsService().trackButtonTap('skins', 'adhan_$name');
      setState(() => _selected = asset);
      await AdhanBackground.select(asset);
      return;
    }
    showAdhanUnlockSheet(
      context,
      asset,
      onOpened: () {
        if (mounted) setState(() => _selected = asset);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = SkinController.instance;
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge([controller, RewardPointsService.instance]),
      builder: (context, _) {
        // A trial that ran out falls back to the default picture.
        final selected = AdhanBackground.isUnlocked(_selected)
            ? _selected
            : AdhanBackground.current();
        return Stack(
          children: [
            ScrollFade(
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: _PointsBar()),
                  SliverToBoxAdapter(
                    child: _ProgressChip(
                      icon: Icons.wallpaper_rounded,
                      text: l10n.adhanBackgroundSubtitle,
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 10,
                            childAspectRatio: .5,
                          ),
                      delegate: SliverChildBuilderDelegate((context, i) {
                        final asset = AdhanBackground.options[i];
                        return _AdhanCard(
                          asset: asset,
                          tier: AdhanBackground.locked[asset]?.tier,
                          unlocked: controller.isAdhanUnlocked(asset),
                          selected: asset == selected,
                          trialLeft: controller.isAdhanOwned(asset)
                              ? null
                              : controller.trialLeft(
                                  AdhanBackground.trialKey(asset),
                                ),
                          onTap: () => _onTap(asset),
                        );
                      }, childCount: AdhanBackground.options.length),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AdhanCard extends StatelessWidget {
  const _AdhanCard({
    required this.asset,
    required this.unlocked,
    required this.selected,
    required this.onTap,
    this.tier,
    this.trialLeft,
  });

  final String asset;
  final bool unlocked;
  final bool selected;
  final VoidCallback onTap;

  /// Null for free pictures.
  final int? tier;
  final Duration? trialLeft;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.softGold;
    return Material(
      color: AppColors.darkCard.withValues(alpha: .86),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? accent : accent.withValues(alpha: .14),
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Opacity(
                        opacity: unlocked ? 1 : .55,
                        child: Image(
                          image: ResizeImage(AssetImage(asset), width: 300),
                          fit: BoxFit.cover,
                        ),
                      ),
                      if (tier != null)
                        Positioned(
                          top: 6,
                          left: 6,
                          child: _TierBadge(tier: tier!, small: true),
                        ),
                      if (!unlocked)
                        const Center(
                          child: AppIcon(
                            Icons.lock_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      Positioned(
                        bottom: 6,
                        right: 6,
                        child: _PreviewButton(
                          small: true,
                          onTap: () => previewAdhan(context, asset),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 5),
              _StatusPill(
                selected: selected,
                unlocked: unlocked,
                compact: true,
                trialLeft: trialLeft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The adhan screen as it will look with [asset] (the chosen picture when
/// null): silent, every button just closes it. Works for locked pictures.
/// The adhan screen as [prayer] shows it, without sound or ads.
void previewAdhan(
  BuildContext context,
  String? asset, {
  String prayer = 'Maghrib',
  String? prayerLocalized,
  DateTime? at,
}) {
  final name = asset?.split('/').last.split('.').first ?? 'selected';
  AnalyticsService().trackButtonTap('skins', 'adhan_preview_$name');
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => PrayerAlarmScreen(
        preview: true,
        background: asset,
        alarm: PrayerAlarmModel(
          id: 0,
          prayerName: prayer,
          prayerNameLocalized:
              prayerLocalized ?? PrayerAlarmModel.localizedName(prayer),
          scheduledTime: at ?? DateTime.now(),
          quote: AppLocalizations.of(context).adhanPreviewQuote,
        ),
      ),
    ),
  );
}

/// Eye button on a theme item: a look at it, locked or not.
class _PreviewButton extends StatelessWidget {
  const _PreviewButton({required this.onTap, this.small = false});

  final VoidCallback onTap;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final size = small ? 30.0 : 36.0;
    return Material(
      color: Colors.black.withValues(alpha: .55),
      shape: CircleBorder(
        side: BorderSide(color: AppColors.softGold.withValues(alpha: .5)),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox.square(
          dimension: size,
          child: AppIcon(
            Icons.visibility_rounded,
            size: small ? 16 : 19,
            color: AppColors.softGold,
          ),
        ),
      ),
    );
  }
}

/// A large look at a theme item, with the way to use it (or unlock it).
void _showItemPreview(
  BuildContext context, {
  required String title,
  required Widget child,
  required bool unlocked,
  required VoidCallback onUse,
  String? note,
}) {
  AnalyticsService().trackButtonTap('skins', 'preview_item');
  final l10n = AppLocalizations.of(context);
  showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: .8),
    builder: (dialogContext) => Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () => Navigator.pop(dialogContext),
              icon: const AppIcon(Icons.close_rounded, color: Colors.white),
            ),
          ),
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * .6,
              ),
              child: FittedBox(child: SizedBox(width: 320, child: child)),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.darkText,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          if (note != null) ...[
            const SizedBox(height: 6),
            Text(
              note,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.hasanatGold,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: AppColors.softGold,
                foregroundColor: AppColors.darkBackground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: AppIcon(
                unlocked ? Icons.check_rounded : Icons.lock_open_rounded,
              ),
              label: Text(unlocked ? l10n.skinApply : l10n.skinUnlockButton),
              onPressed: () {
                Navigator.pop(dialogContext);
                onUse();
              },
            ),
          ),
        ],
      ),
    ),
  );
}
