import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/constants/app_icons.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/iap_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/tool_page.dart';
import '../../../skins/presentation/pages/skin_page.dart';
import '../widgets/purchase_result_dialog.dart';
import '../../../../core/services/premium_service.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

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
    // Closing the shop back to Home: no interstitial right after it.
    AdsService.instance.claimNextExit();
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
    if (PremiumService.grantsPremium(id))
      (Icons.record_voice_over_rounded, l10n.paywallBenefitReciters),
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
    if (!mounted) return;
    // Bought: nothing left to sell here, so the paywall closes at once.
    final navigator = Navigator.of(context);
    navigator.pop();
    if (!opensSkins || action != PurchaseResultAction.primary) return;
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
      perMonth: _yearlyPerMonth(),
      savePercent: _yearlySavePercent(),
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
                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        // Round outline so the way out is easy to see.
                        style: IconButton.styleFrom(
                          shape: CircleBorder(
                            side: BorderSide(
                              color: text.withValues(alpha: .55),
                              width: 1.4,
                            ),
                          ),
                          backgroundColor: Colors.black.withValues(alpha: .2),
                        ),
                        icon: AppIcon(AppIcons.close, color: text, size: 20),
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
                // Everything fits one screen: the gaps between hero, benefits
                // and plans shrink to fit, and only on very short screens (or
                // with huge text) does the content scroll.
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, box) => ScrollFade(
                      bottom: true,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: box.maxHeight),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _Hero(
                                  title: l10n.paywallTitle,
                                  subtitle: l10n.paywallSubtitle,
                                ),
                                const Spacer(),
                                const SizedBox(height: 12),
                                _BenefitsCard(
                                  items: [
                                    (
                                      AppIcons.headphones,
                                      l10n.paywallBenefitOfflineAudio,
                                    ),
                                    (AppIcons.block, l10n.paywallBenefitNoAds),
                                    (
                                      Icons.record_voice_over_rounded,
                                      l10n.paywallBenefitReciters,
                                    ),
                                    (
                                      AppIcons.menuBook,
                                      l10n.paywallBenefitFocus,
                                    ),
                                    (AppIcons.palette, l10n.iapUnlockSkins),
                                    (
                                      AppIcons.favorite,
                                      l10n.paywallBenefitSupport,
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                const SizedBox(height: 14),
                                if (_isLoading)
                                  Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: accent,
                                      ),
                                    ),
                                  )
                                else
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
                                    const SizedBox(height: 12),
                                  ],
                                const SizedBox(height: 8),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Solid footer so the CTA never sits on the background art.
                Container(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    12,
                    20,
                    10 + mediaQuery.padding.bottom,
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
                      const SizedBox(height: 6),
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
                        style: TextStyle(color: muted, fontSize: 11.5),
                      ),
                      // Debug builds only: test the purchase flow without
                      // paying. Never in a release build.
                      if (kDebugMode)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton.icon(
                              onPressed: () => _iapService
                                  .debugSimulatePurchase(selected.id),
                              icon: const AppIcon(Icons.bug_report, size: 16),
                              label: const Text('DEBUG: Mua thành công'),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.redAccent,
                              ),
                            ),
                            TextButton(
                              onPressed: () async {
                                await _iapService.debugResetPurchases();
                                if (mounted) setState(() {});
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.redAccent,
                              ),
                              child: const Text('Reset'),
                            ),
                          ],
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

  /// The yearly price divided by 12, in Play's currency; null until Play
  /// has answered (a made-up figure would mislead).
  String? _yearlyPerMonth() {
    final yearly = _iapService.product(PremiumService.yearlyId);
    if (yearly == null || yearly.rawPrice <= 0) return null;
    final perMonth = yearly.rawPrice / 12;
    return NumberFormat.currency(
      symbol: yearly.currencySymbol,
      decimalDigits: perMonth >= 100 ? 0 : 2,
    ).format(perMonth);
  }

  /// Saving of yearly over 12 months of monthly, when both prices are
  /// known in the same currency and the saving is real.
  int? _yearlySavePercent() {
    final yearly = _iapService.product(PremiumService.yearlyId);
    final monthly = _iapService.product(PremiumService.monthlyId);
    if (yearly == null || monthly == null) return null;
    if (yearly.currencyCode != monthly.currencyCode) return null;
    final full = monthly.rawPrice * 12;
    if (full <= 0) return null;
    final pct = ((1 - yearly.rawPrice / full) * 100).floor();
    return pct >= 5 ? pct : null;
  }

  /// [id]'s regular price from Play (for a subscription, what renews),
  /// else [fallback] while Play has not answered.
  String _getPrice(String id, String fallback) =>
      _iapService.product(id)?.price ?? fallback;

  Future<void> _handlePurchase(String id) async {
    AnalyticsService().trackButtonTap('shop', 'buy_$id');
    _lastTriedId = id;
    // The free trial offer when Play gives this user one, else the plan.
    final product = _iapService.freeTrial(id) ?? _iapService.product(id);
    if (product == null) {
      _showFailure(AppLocalizations.of(context).productUnavailableFriendly);
      return;
    }
    if (await _iapService.buyProduct(product) || !mounted) return;
    _showFailure(AppLocalizations.of(context).productUnavailableFriendly);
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
    this.perMonth,
    this.savePercent,
  });

  final String id;
  final String title;
  final String description;
  final String price;

  /// Days of free trial Play offers this user on the plan, if any.
  final int? trialDays;
  final IconData icon;
  final bool isBestValue;

  /// Yearly price spread over 12 months, formatted, once Play has prices.
  final String? perMonth;

  /// How much cheaper the yearly plan is than 12 monthly payments.
  final int? savePercent;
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
          width: 52,
          height: 52,
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.softGold.withValues(alpha: .1),
            border: Border.all(color: AppColors.softGold.withValues(alpha: .4)),
            boxShadow: [
              BoxShadow(
                color: AppColors.softGold.withValues(alpha: .22),
                blurRadius: 28,
              ),
            ],
          ),
          child: AppIcon(
            Icons.workspace_premium_rounded,
            color: AppColors.softGold,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTypography.displayIslamic(color: text, size: 24),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(color: muted, fontSize: 13, height: 1.3),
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
    final l10n = AppLocalizations.of(context);
    final isDark = AppColors.isDark(context);
    final text = AppColors.adaptiveText(context);
    final muted = AppColors.adaptiveSecondaryText(context);
    final accent = AppColors.adaptiveAccent(context);
    final onAccent = isDark ? AppColors.darkBackground : Colors.white;
    final card = AppColors.adaptiveCard(context, lightAlpha: .95);
    final radius = BorderRadius.circular(20);
    final badge = [
      if (plan.isBestValue) bestValueLabel,
      if (plan.savePercent != null) l10n.paywallSavePercent(plan.savePercent!),
    ].join(' · ');

    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedScale(
        scale: selected || !showSelector ? 1 : .97,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          // Leave room above for the badge that sits on the border.
          margin: EdgeInsets.only(top: badge.isEmpty ? 0 : 10),
          decoration: BoxDecoration(
            borderRadius: radius,
            // Selected: tinted with the accent and glowing, so the plan the
            // button buys stands out from the rest of the page.
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: selected
                  ? [
                      Color.alphaBlend(
                        accent.withValues(alpha: isDark ? .28 : .2),
                        card,
                      ),
                      Color.alphaBlend(
                        accent.withValues(alpha: isDark ? .1 : .06),
                        card,
                      ),
                    ]
                  : [card, card],
            ),
            border: Border.all(
              color: selected
                  ? accent
                  : AppColors.adaptiveBorder(context, alpha: .16),
              width: selected ? 2 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: isDark ? .35 : .28),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? .2 : .05),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: onTap,
                  borderRadius: radius,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      14,
                      badge.isEmpty ? 14 : 18,
                      14,
                      14,
                    ),
                    child: Row(
                      children: [
                        if (showSelector) ...[
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected ? accent : Colors.transparent,
                              border: Border.all(
                                color: selected
                                    ? accent
                                    : muted.withValues(alpha: .5),
                                width: 2,
                              ),
                            ),
                            child: selected
                                ? AppIcon(
                                    Icons.check_rounded,
                                    size: 16,
                                    color: onAccent,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                        ],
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
                              // The trial when Play offers one (what matters
                              // most), else the plan's description.
                              Text(
                                plan.trialDays != null
                                    ? l10n.paywallFreeTrialDays(plan.trialDays!)
                                    : plan.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: plan.trialDays != null
                                    ? TextStyle(
                                        color: accent,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                      )
                                    : TextStyle(
                                        color: muted.withValues(alpha: .9),
                                        fontSize: 12.5,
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
                                color: selected || !showSelector
                                    ? accent
                                    : text,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 3),
                            if (plan.perMonth != null)
                              Text(
                                l10n.paywallPerMonth(plan.perMonth!),
                                style: TextStyle(
                                  color: muted,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              )
                            else if (!showSelector)
                              Text(
                                lifetimeLabel,
                                style: TextStyle(
                                  color: accent,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (badge.isNotEmpty)
                Positioned(
                  top: -11,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          accent,
                          Color.lerp(accent, AppColors.gold, .45)!,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withValues(alpha: .35),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        color: onAccent,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .3,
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
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
      decoration: BoxDecoration(
        color: AppColors.adaptiveCard(context, lightAlpha: .86),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.softGold.withValues(alpha: .16)),
      ),
      child: Column(
        children: [
          for (final (icon, label) in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: isDark ? .16 : .1),
                    ),
                    child: AppIcon(icon, color: accent, size: 15),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: text,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                      ),
                    ),
                  ),
                  AppIcon(AppIcons.checkCircle, color: accent, size: 17),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
