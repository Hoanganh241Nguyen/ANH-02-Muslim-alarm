import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/constants/app_icons.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/iap_service.dart';
import '../../../../core/theme/app_typography.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final IAPService _iapService = IAPService();
  StreamSubscription<PurchaseDetails>? _purchaseSubscription;
  bool _isLoading = true;

  static const Set<String> _kProductIds = {
    'remove_ads',
    'premium_themes',
    'custom_sounds',
    'full_bundle',
  };

  @override
  void initState() {
    super.initState();
    _initIAP();
  }

  Future<void> _initIAP() async {
    await _iapService.initialize();
    await _iapService.loadProducts(_kProductIds);
    if (!mounted) return;

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }

    _purchaseSubscription = _iapService.purchaseStream.listen((
      purchaseDetails,
    ) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        final name =
            _allPlans(l10n)
                .where((p) => p.id == purchaseDetails.productID)
                .map((p) => p.title)
                .firstOrNull ??
            purchaseDetails.productID;
        final message = purchaseDetails.status == PurchaseStatus.restored
            ? l10n.purchaseRestored(name)
            : l10n.purchaseSuccessful(name);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: AppColors.emerald),
        );
        setState(() {}); // Refresh to update UI if needed
      }
    });
  }

  @override
  void dispose() {
    _purchaseSubscription?.cancel();
    super.dispose();
  }

  static const _bundleId = 'full_bundle';
  String _selectedId = 'remove_ads';

  /// Products that nothing in the app unlocks yet. They stay hidden until
  /// the feature ships, so nobody pays for something they cannot use.
  /// The bundle only adds the hidden products on top of remove_ads, so it is
  /// hidden too until it is worth more than remove_ads alone.
  static const Set<String> _hiddenProductIds = {
    'premium_themes',
    'custom_sounds',
    _bundleId,
  };

  List<_Plan> _plans(AppLocalizations l10n) =>
      _allPlans(l10n).where((p) => !_hiddenProductIds.contains(p.id)).toList();

  List<_Plan> _allPlans(AppLocalizations l10n) => [
    _Plan(
      id: _bundleId,
      title: l10n.fullBundle,
      description: l10n.allPremiumFeaturesAtADiscountedPrice,
      price: _getPrice(_bundleId, l10n.text799usd),
      icon: AppIcons.star,
      isBestValue: true,
    ),
    _Plan(
      id: 'remove_ads',
      title: l10n.removeAds,
      description: l10n.getAnAdFreeExperienceForever,
      price: _getPrice('remove_ads', l10n.text299usd),
      icon: AppIcons.block,
    ),
    _Plan(
      id: 'premium_themes',
      title: l10n.premiumThemes,
      description: l10n.unlockAllAppThemesAndCustomizations,
      price: _getPrice('premium_themes', l10n.text499usd),
      icon: AppIcons.palette,
    ),
    _Plan(
      id: 'custom_sounds',
      title: l10n.customPrayerSounds,
      description: l10n.personalizeYourAdhanNotifications,
      price: _getPrice('custom_sounds', l10n.text199usd),
      icon: AppIcons.musicNote,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final text = AppColors.adaptiveText(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final accent = AppColors.adaptiveAccent(context);
    final mediaQuery = MediaQuery.of(context);
    final backgroundCacheWidth =
        (mediaQuery.size.width * mediaQuery.devicePixelRatio).round();
    final plans = _plans(l10n);
    final selected = plans.firstWhere(
      (p) => p.id == _selectedId,
      orElse: () => plans.first,
    );
    final sheetColor = isDark ? AppColors.darkBackground : AppColors.ivory;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            isDark
                ? 'assets/images/bg_darkmode.webp'
                : 'assets/images/img_background.webp',
            fit: BoxFit.cover,
            cacheWidth: backgroundCacheWidth,
            filterQuality: FilterQuality.low,
          ),
          if (isDark)
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.darkBackground.withValues(alpha: .18),
              ),
            ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(AppIcons.close, color: text),
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).closeButtonTooltip,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _restore,
                        child: Text(
                          l10n.restorePurchases,
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _isLoading
                      ? Center(child: CircularProgressIndicator(color: accent))
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          children: [
                            _Hero(
                              title: l10n.paywallTitle,
                              subtitle: l10n.paywallSubtitle,
                            ),
                            const SizedBox(height: 22),
                            _BenefitsCard(
                              items: [
                                (AppIcons.block, l10n.paywallBenefitNoAds),
                                (AppIcons.menuBook, l10n.paywallBenefitFocus),
                                (
                                  AppIcons.localFireDepartment,
                                  l10n.paywallBenefitLifetime,
                                ),
                                (AppIcons.favorite, l10n.paywallBenefitSupport),
                              ],
                            ),
                            const SizedBox(height: 22),
                            if (plans.length > 1) ...[
                              Text(
                                l10n.paywallChoosePlan,
                                style: TextStyle(
                                  color: text,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                            for (final plan in plans) ...[
                              _PlanTile(
                                plan: plan,
                                selected: plan.id == selected.id,
                                bestValueLabel: l10n.bestValue,
                                lifetimeLabel: l10n.paywallLifetime,
                                showSelector: plans.length > 1,
                                onTap: () =>
                                    setState(() => _selectedId = plan.id),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ],
                        ),
                ),
                // Solid footer so the CTA never sits on the background art.
                Container(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    14,
                    20,
                    14 + mediaQuery.padding.bottom,
                  ),
                  decoration: BoxDecoration(
                    color: sheetColor.withValues(alpha: .96),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    border: Border(
                      top: BorderSide(color: accent.withValues(alpha: .18)),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FilledButton(
                        onPressed: _isLoading
                            ? null
                            : () => _handlePurchase(selected.id),
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: isDark
                              ? AppColors.darkBackground
                              : Colors.white,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        child: Text(l10n.paywallContinue(selected.price)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.paywallOneTimeNote,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _restore() {
    AnalyticsService().trackButtonTap('shop', 'restore_purchases');
    _iapService.restorePurchases();
  }

  String _getPrice(String id, String fallback) {
    try {
      final product = _iapService.products.firstWhere((p) => p.id == id);
      return product.price;
    } catch (_) {
      return fallback;
    }
  }

  void _handlePurchase(String id) {
    AnalyticsService().trackButtonTap('shop', 'buy_$id');
    try {
      final product = _iapService.products.firstWhere((p) => p.id == id);
      _iapService.buyProduct(product);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).productUnavailableFriendly,
          ),
        ),
      );
    }
  }
}

class _Plan {
  const _Plan({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
    this.isBestValue = false,
  });

  final String id;
  final String title;
  final String description;
  final String price;
  final IconData icon;
  final bool isBestValue;
}

class _Hero extends StatelessWidget {
  const _Hero({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final text = AppColors.adaptiveText(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.softGold.withValues(alpha: .1),
            border: Border.all(color: AppColors.softGold.withValues(alpha: .4)),
            boxShadow: [
              BoxShadow(
                color: AppColors.softGold.withValues(alpha: .22),
                blurRadius: 36,
              ),
            ],
          ),
          child: SvgPicture.asset('assets/images/icon/nav/ic_premium.svg'),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTypography.displayIslamic(color: text, size: 30),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(color: muted, fontSize: 14, height: 1.35),
        ),
      ],
    );
  }
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.plan,
    required this.selected,
    required this.bestValueLabel,
    required this.lifetimeLabel,
    required this.onTap,
    this.showSelector = true,
  });

  final _Plan plan;
  final bool selected;
  final String bestValueLabel;
  final String lifetimeLabel;
  final bool showSelector;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final text = AppColors.adaptiveText(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final accent = AppColors.adaptiveAccent(context);
    final onAccent = isDark ? AppColors.darkBackground : Colors.white;

    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: AppColors.adaptiveCard(context, lightAlpha: .92),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: selected
                ? accent
                : AppColors.adaptiveBorder(context, alpha: .12),
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  16,
                  plan.isBestValue ? 22 : 16,
                  16,
                  16,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: isDark ? .16 : .1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(plan.icon, color: accent, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.title,
                            style: TextStyle(
                              color: text,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            plan.description,
                            style: TextStyle(
                              color: muted.withValues(alpha: .9),
                              fontSize: 13,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          plan.price,
                          style: TextStyle(
                            color: accent,
                            fontSize: showSelector ? 15 : 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        if (!showSelector) ...[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: .16),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              lifetimeLabel,
                              style: TextStyle(
                                color: accent,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                        if (showSelector) const SizedBox(height: 8),
                        if (showSelector)
                          Icon(
                            selected
                                ? AppIcons.checkCircle
                                : AppIcons.radioButtonOff,
                            color: selected
                                ? accent
                                : muted.withValues(alpha: .5),
                            size: 22,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (plan.isBestValue)
                Positioned(
                  top: 0,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      bestValueLabel,
                      style: TextStyle(
                        color: onAccent,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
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

class _BenefitsCard extends StatelessWidget {
  const _BenefitsCard({required this.items});

  final List<(IconData, String)> items;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final text = AppColors.adaptiveText(context);
    final accent = AppColors.adaptiveAccent(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
      decoration: BoxDecoration(
        color: AppColors.adaptiveCard(context, lightAlpha: .86),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .16)),
      ),
      child: Column(
        children: [
          for (final (icon, label) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: isDark ? .16 : .1),
                    ),
                    child: Icon(icon, color: accent, size: 18),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: text,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                  Icon(AppIcons.checkCircle, color: accent, size: 20),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
