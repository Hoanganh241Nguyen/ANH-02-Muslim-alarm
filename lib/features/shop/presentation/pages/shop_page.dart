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
import '../../../../core/widgets/tool_page.dart';
import '../../../skins/presentation/pages/skin_page.dart';
import '../widgets/purchase_result_dialog.dart';
import '../../../../core/services/premium_service.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key, this.initialProductId});

  /// Plan selected when the page opens (e.g. the skin product from Skins).
  final String? initialProductId;

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final IAPService _iapService = IAPService();
  StreamSubscription<PurchaseDetails>? _purchaseSubscription;
  StreamSubscription<PurchaseDetails>? _failureSubscription;
  bool _isLoading = true;

  static const Set<String> _kProductIds = {
    ...PremiumService.productIds,
    'remove_ads',
    ...IAPService.allSkinProductIds,
    'custom_sounds',
    'full_bundle',
  };

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialProductId ?? _selectedId;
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

    _purchaseSubscription = _iapService.purchaseStream.listen(_onPurchased);
    _failureSubscription = _iapService.failureStream.listen(_onFailed);
  }

  /// Set while a result dialog is up, so a restore that brings back several
  /// products shows one dialog, not a stack.
  bool _resultShowing = false;

  /// Product the user last tapped buy on, for "Try again".
  String? _lastTriedId;

  static bool _isSkinProduct(String id) => IAPService.isSkinProduct(id);

  List<PurchasePerk> _perksFor(String id, AppLocalizations l10n) => [
    if (PremiumService.grantsPremium(id))
      (AppIcons.headphones, l10n.paywallBenefitOfflineAudio),
    if (id == 'remove_ads' || PremiumService.grantsPremium(id))
      (AppIcons.block, l10n.paywallBenefitNoAds),
    if (id == 'remove_ads') (AppIcons.menuBook, l10n.paywallBenefitFocus),
    if (_isSkinProduct(id) || PremiumService.grantsPremium(id))
      (AppIcons.palette, l10n.iapUnlockSkins),
    if (!PremiumService.isSubscription(id))
      (AppIcons.localFireDepartment, l10n.paywallBenefitLifetime),
  ];

  String _titleOf(String? id, AppLocalizations l10n) =>
      _allPlans(
        l10n,
      ).where((p) => p.id == id).map((p) => p.title).firstOrNull ??
      (id != null && _isSkinProduct(id) ? l10n.premiumThemes : id ?? '');

  Future<void> _onPurchased(PurchaseDetails details) async {
    if (!mounted) return;
    setState(() {});
    if (_resultShowing) return;
    final l10n = AppLocalizations.of(context);
    final id = details.productID;
    final opensSkins = _isSkinProduct(id) || id == _bundleId;
    AnalyticsService().trackEvent(
      'purchase_result',
      params: {'product': id, 'status': details.status.name},
    );
    _resultShowing = true;
    final action = await showPurchaseResultDialog(
      context,
      kind: details.status == PurchaseStatus.restored
          ? PurchaseResultKind.restored
          : PurchaseResultKind.success,
      productTitle: _titleOf(id, l10n),
      perks: _perksFor(id, l10n),
      primaryLabel: opensSkins ? l10n.iapChooseTheme : null,
    );
    _resultShowing = false;
    if (!mounted || !opensSkins || action != PurchaseResultAction.primary) {
      return;
    }
    final navigator = Navigator.of(context);
    navigator.pop();
    // Opened from the skins page: going back lands there already.
    final fromSkins =
        widget.initialProductId != null &&
        _isSkinProduct(widget.initialProductId!);
    if (!fromSkins) SkinPage.open(navigator.context);
  }

  Future<void> _onFailed(PurchaseDetails details) =>
      _showFailure(details.error?.code ?? details.error?.message);

  Future<void> _showFailure(String? detail) async {
    if (!mounted || _resultShowing) return;
    final l10n = AppLocalizations.of(context);
    final id = _lastTriedId;
    AnalyticsService().trackEvent(
      'purchase_result',
      params: {'product': id ?? '', 'status': 'error'},
    );
    _resultShowing = true;
    final action = await showPurchaseResultDialog(
      context,
      kind: PurchaseResultKind.failed,
      productTitle: _titleOf(id, l10n),
      errorDetail: detail,
    );
    _resultShowing = false;
    if (mounted && action == PurchaseResultAction.primary && id != null) {
      _handlePurchase(id);
    }
  }

  @override
  void dispose() {
    _purchaseSubscription?.cancel();
    _failureSubscription?.cancel();
    super.dispose();
  }

  static const _bundleId = 'full_bundle';
  String _selectedId = PremiumService.yearlyId;

  /// Products that nothing in the app unlocks yet. They stay hidden until
  /// the feature ships, so nobody pays for something they cannot use.
  /// The bundle only adds the hidden products on top of remove_ads, so it is
  /// hidden too until it is worth more than remove_ads alone.
  /// Remove ads and Premium themes are no longer sold on their own: Premium
  /// (yearly / lifetime) covers both. Older buyers keep them (restore still
  /// recognises the ids).
  static const Set<String> _hiddenProductIds = {
    // Not sold any more (Premium is the monthly / yearly subscription);
    // earlier buyers keep it.
    PremiumService.lifetimeId,
    'custom_sounds',
    _bundleId,
    'remove_ads',
  };

  List<_Plan> _plans(AppLocalizations l10n) => _allPlans(l10n)
      .where((p) => !_hiddenProductIds.contains(p.id) && !_isSkinProduct(p.id))
      .toList();

  List<_Plan> _allPlans(AppLocalizations l10n) => [
    _Plan(
      id: PremiumService.yearlyId,
      title: l10n.premiumYearlyTitle,
      description: l10n.premiumYearlyDesc,
      price: _getPrice(PremiumService.yearlyId, r'$14.99'),
      icon: AppIcons.star,
      isBestValue: true,
      trialDays: _iapService.freeTrialDays(PremiumService.yearlyId),
    ),
    _Plan(
      id: PremiumService.monthlyId,
      title: l10n.premiumMonthlyTitle,
      description: l10n.premiumMonthlyDesc,
      price: _getPrice(PremiumService.monthlyId, r'$2.99'),
      icon: AppIcons.autoAwesome,
      trialDays: _iapService.freeTrialDays(PremiumService.monthlyId),
    ),
    _Plan(
      id: PremiumService.lifetimeId,
      title: l10n.premiumLifetimeTitle,
      description: l10n.premiumLifetimeDesc,
      price: _getPrice(PremiumService.lifetimeId, r'$29.99'),
      icon: AppIcons.localFireDepartment,
    ),
    _Plan(
      id: _bundleId,
      title: l10n.fullBundle,
      description: l10n.allPremiumFeaturesAtADiscountedPrice,
      price: _getPrice(_bundleId, l10n.text799usd),
      icon: AppIcons.star,
    ),
    _Plan(
      id: 'remove_ads',
      title: l10n.removeAds,
      description: l10n.getAnAdFreeExperienceForever,
      price: _getPrice('remove_ads', l10n.text299usd),
      icon: AppIcons.block,
    ),
    _Plan(
      id: _iapService.skinProductId,
      title: l10n.premiumThemes,
      description: l10n.unlockAllAppThemesAndCustomizations,
      price: _getPrice(_iapService.skinProductId, l10n.text499usd),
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
    final plans = _plans(l10n);
    final selected = plans.firstWhere(
      // Any skin id selects the skin plan, whichever id Play sells it under.
      (p) => _isSkinProduct(_selectedId)
          ? _isSkinProduct(p.id)
          : p.id == _selectedId,
      orElse: () => plans.first,
    );
    final sheetColor = isDark ? AppColors.darkBackground : AppColors.ivory;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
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
                // Icon and title stay put; only the content below scrolls.
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: _Hero(
                    title: l10n.paywallTitle,
                    subtitle: l10n.paywallSubtitle,
                  ),
                ),
                Expanded(
                  child: _isLoading
                      ? Center(child: CircularProgressIndicator(color: accent))
                      : ShaderMask(
                          // Content fades out under the fixed header.
                          blendMode: BlendMode.dstIn,
                          shaderCallback: (rect) => const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black],
                            stops: [0, .04],
                          ).createShader(rect),
                          child: ListView(
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                            children: [
                              _BenefitsCard(
                                items: [
                                  (
                                    AppIcons.headphones,
                                    l10n.paywallBenefitOfflineAudio,
                                  ),
                                  (AppIcons.block, l10n.paywallBenefitNoAds),
                                  (AppIcons.menuBook, l10n.paywallBenefitFocus),
                                  (AppIcons.palette, l10n.iapUnlockSkins),
                                  (
                                    AppIcons.favorite,
                                    l10n.paywallBenefitSupport,
                                  ),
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
                        child: Text(
                          selected.trialDays != null
                              ? l10n.paywallStartTrial(selected.trialDays!)
                              : l10n.paywallContinue(selected.price),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        switch (selected.id) {
                          _ when selected.trialDays != null =>
                            selected.id == PremiumService.monthlyId
                                ? l10n.paywallTrialNoteMonthly(
                                    selected.trialDays!,
                                    selected.price,
                                  )
                                : l10n.paywallTrialNote(
                                    selected.trialDays!,
                                    selected.price,
                                  ),
                          PremiumService.monthlyId => l10n.paywallMonthlyNote,
                          PremiumService.yearlyId =>
                            l10n.paywallSubscriptionNote,
                          _ => l10n.paywallOneTimeNote,
                        },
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

  /// [id]'s regular price from Play (for a subscription, what renews),
  /// else [fallback] while Play has not answered.
  String _getPrice(String id, String fallback) =>
      _iapService.product(id)?.price ?? fallback;

  void _handlePurchase(String id) {
    AnalyticsService().trackButtonTap('shop', 'buy_$id');
    _lastTriedId = id;
    // The free trial offer when Play gives this user one, else the plan.
    final product = _iapService.freeTrial(id) ?? _iapService.product(id);
    if (product == null) {
      _showFailure(AppLocalizations.of(context).productUnavailableFriendly);
      return;
    }
    _iapService.buyProduct(product);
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
    this.trialDays,
  });

  final String id;
  final String title;
  final String description;
  final String price;

  /// Days of free trial Play offers this user on the plan, if any.
  final int? trialDays;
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
                          if (plan.trialDays != null) ...[
                            const SizedBox(height: 6),
                            Text(
                              AppLocalizations.of(
                                context,
                              ).paywallFreeTrialDays(plan.trialDays!),
                              style: TextStyle(
                                color: accent,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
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
