import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/prayer_screen_ads.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/gift_wheel_service.dart';
import '../../../../core/services/reward_points_service.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../core/widgets/base_app_bar.dart';
import '../../../../core/widgets/points_celebration.dart';
import '../../../../core/widgets/tool_page.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../tasbih/presentation/providers/tasbih_provider.dart';
import '../widgets/gift_wheel.dart';
import '../widgets/wheel_prize_dialog.dart';
import '../widgets/wheel_ticks.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/scroll_fade.dart';

/// The rewarded ads of the wheel (replaceable in tests).
class WheelAds {
  const WheelAds();

  /// Ads are on and today's shared cap of rewarded ads is not reached.
  bool get available =>
      AdsService.instance.rewardedSkinEnabled &&
      AdPolicy.instance.canShowRewarded();

  /// True once an ad is ready to show.
  Future<bool> load() =>
      AdsService.instance.ensureRewarded(RewardedPlacement.wheel);

  Future<bool> show({
    required VoidCallback onEarned,
    required VoidCallback onClosed,
  }) => AdsService.instance.showRewarded(
    RewardedPlacement.wheel,
    onRewarded: (_) => onEarned(),
    onClosed: onClosed,
  );
}

/// The gift wheel: one button that spins while there are spins, then offers
/// an ad for another one. The chances are behind the info button by the points.
class GiftWheelPage extends StatefulWidget {
  const GiftWheelPage({super.key, this.ads = const WheelAds()});

  final WheelAds ads;

  /// [source]: where it was opened from, for Firebase (docs/gift_wheel.md).
  static Future<void> open(BuildContext context, {required String source}) {
    // Its own event, so the users who opened the wheel can be read straight
    // from Firebase's event list; the screen view fills "Pages and screens".
    AnalyticsService()
      ..trackEvent('gift_wheel_open', params: {'source': source})
      ..trackScreenView('gift_wheel', source: source);
    // Home shows no interstitial on the way back: the user may just have
    // watched an ad for a spin, or been paid.
    AdsService.instance.claimNextExit();
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        // The page ends above the native, so it never covers the spin button;
        // once it is closed the banner takes its place.
        builder: (_) => const PrayerScreenAds(
          nativeType: ScreenAds.giftWheel,
          bannerType: ScreenAds.feature,
          child: GiftWheelPage(),
        ),
      ),
    );
  }

  @override
  State<GiftWheelPage> createState() => _GiftWheelPageState();
}

class _GiftWheelPageState extends State<GiftWheelPage>
    with SingleTickerProviderStateMixin {
  final _wheel = GiftWheelService.instance;
  final _points = RewardPointsService.instance;

  late final AnimationController _turns = AnimationController.unbounded(
    vsync: this,
  );

  static const _spinTime = Duration(milliseconds: 4200);
  static const _spinCurve = Curves.easeOutQuart;

  final WheelTicks _ticks = WheelTicks();
  int _sliceFelt = 0;
  DateTime _feltAt = DateTime(0);

  bool _spinning = false;
  bool _waitingForAd = false;

  /// The line under the wheel: what just happened; null = the usual one.
  String? _message;

  /// Balance on screen. Held while the wheel turns: the points are saved
  /// before it starts, and showing them would give the result away.
  late int _balance = _points.balance;

  @override
  void initState() {
    super.initState();
    _points.addListener(_syncBalance);
    _turns.addListener(_feelSlice);
    if (_wheel.spins == 0) _preloadAd();
  }

  @override
  void dispose() {
    _points.removeListener(_syncBalance);
    _ticks.dispose();
    _turns.dispose();
    super.dispose();
  }

  /// Analytics never blocks a spin or an ad (and needs Firebase).
  static void _track(String button) {
    try {
      AnalyticsService().trackButtonTap('wheel', button);
    } catch (_) {}
  }

  void _syncBalance() {
    if (_spinning || !mounted) return;
    setState(() => _balance = _points.balance);
  }

  bool get _adOffered => _wheel.adsLeftToday > 0 && widget.ads.available;

  void _preloadAd() {
    if (_adOffered) unawaited(widget.ads.load());
  }

  Future<void> _spin() async {
    if (_spinning) return;
    // Before spin(): its points must not reach the balance on screen yet.
    _spinning = true;
    final tasbih = Provider.of<TasbihProvider?>(context, listen: false);
    final win = _wheel.spin(
      skins: [
        for (final skin in AppSkins.all)
          if (skin.adUnlockable && !SkinController.instance.isUnlocked(skin))
            skin.id,
      ],
      beads: [
        if (tasbih != null)
          for (final bead in TasbihBeadShape.values)
            if (!bead.premiumOnly && !tasbih.isBeadUnlocked(bead))
              bead.trialKey,
      ],
    );
    if (win == null) {
      setState(() => _spinning = false);
      return;
    }
    _track('spin');
    final l10n = AppLocalizations.of(context);
    setState(() => _message = null);
    HapticFeedback.lightImpact();
    // The last spin: the ad for the next one loads while the wheel turns.
    if (_wheel.spins == 0) _preloadAd();

    final target = wheelTurnsFor(win.index, from: _turns.value);
    if (MediaQuery.disableAnimationsOf(context)) {
      _turns.value = target;
    } else {
      final sound = await _ticks.prepare(
        wheelTickTimes(
          from: _turns.value,
          to: target,
          slices: GiftWheelService.prizes.length,
          duration: _spinTime,
          curve: _spinCurve,
        ),
      );
      if (!mounted) return;
      if (sound) _ticks.play();
      try {
        await _turns
            .animateTo(target, duration: _spinTime, curve: _spinCurve)
            .orCancel;
      } on TickerCanceled {
        return; // Left the page: the points are in the balance already.
      }
    }
    if (!mounted) return;
    setState(() {
      _spinning = false;
      _balance = _points.balance;
      _message = wheelWinText(l10n, win);
    });
    await _celebrate(win);
  }

  Future<void> _celebrate(WheelWin win) async {
    final l10n = AppLocalizations.of(context);
    switch (win.kind) {
      case WheelPrizeKind.points:
        await showPointsCelebration(
          context,
          points: win.amount,
          balance: _balance,
        );
      case WheelPrizeKind.spins:
        await showPointsCelebration(
          context,
          points: win.amount,
          unit: l10n.giftWheelSpinUnit(win.amount),
          title: l10n.giftWheelMoreSpins,
          total: l10n.giftWheelSubtitleSpins(_wheel.spins),
        );
      case WheelPrizeKind.skin || WheelPrizeKind.bead:
        await WheelPrizeDialog.show(context, win);
    }
  }

  /// A light tap in the hand as each slice passes, once they are slow enough
  /// to be felt apart.
  void _feelSlice() {
    if (!_spinning) return;
    final slice = (_turns.value * GiftWheelService.prizes.length).round();
    if (slice == _sliceFelt) return;
    _sliceFelt = slice;
    final now = DateTime.now();
    if (now.difference(_feltAt) < const Duration(milliseconds: 90)) return;
    _feltAt = now;
    HapticFeedback.selectionClick();
  }

  Future<void> _watchAd() async {
    if (_waitingForAd) return;
    _track('ad');
    final l10n = AppLocalizations.of(context);
    setState(() {
      _waitingForAd = true;
      _message = null;
    });
    // No celebration here: right after the ad it read as the result of a spin
    // the user never made. The button turns into "Spin" and waits for them.
    var paid = false;
    final ready = await widget.ads.load();
    final shown =
        ready &&
        await widget.ads.show(
          // Before or after the close, depending on the device: paid at
          // once either way, even if this page is gone by then.
          onEarned: () {
            if (paid) return;
            paid = true;
            _wheel.addAdReward();
            if (!mounted) return;
            setState(
              () =>
                  _message = l10n.giftWheelAdEarned(GiftWheelService.adPoints),
            );
          },
          onClosed: () {
            if (mounted) setState(() => _waitingForAd = false);
          },
        );
    if (!shown && mounted) {
      setState(() {
        _waitingForAd = false;
        _message = l10n.skinAdNotReady;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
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
                    title: l10n.giftWheelTitle,
                    titleColor: AppColors.darkText,
                    padding: EdgeInsets.zero,
                    leading: const AppBackButton(),
                  ),
                ),
                Expanded(
                  child: ListenableBuilder(
                    listenable: _wheel,
                    builder: (context, _) => LayoutBuilder(
                      builder: (context, box) =>
                          _body(context, l10n, box.maxHeight),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, AppLocalizations l10n, double height) {
    final accent = AppColors.softGold;
    // While the wheel turns its spin is used already: keep the same button.
    final canSpin = _spinning || _wheel.spins > 0;
    final offerAd = !canSpin && (_waitingForAd || _adOffered);
    final String status;
    if (_message != null) {
      status = _message!;
    } else if (_spinning) {
      status = '';
    } else if (canSpin) {
      status = l10n.giftWheelSubtitleSpins(_wheel.spins);
    } else if (offerAd) {
      status = l10n.giftWheelAdsLeft(
        _wheel.adsLeftToday,
        GiftWheelService.adsPerDay,
      );
    } else {
      status = l10n.giftWheelDone;
    }
    return ScrollFade(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppIcon(Icons.stars_rounded, color: accent),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        l10n.pointsBalance(_balance),
                        style: TextStyle(
                          color: accent,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.giftWheelOdds,
                      onPressed: () => _Odds.show(context),
                      icon: AppIcon(
                        Icons.info_outline_rounded,
                        size: 20,
                        color: AppColors.darkSecondaryText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      // Leaves the button on screen above the ad.
                      maxWidth: (height - 188).clamp(180, 340),
                    ),
                    child: GiftWheel(turns: _turns),
                  ),
                ),
                const SizedBox(height: 14),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.adaptiveText(context),
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    backgroundColor: accent,
                    foregroundColor: AppColors.darkBackground,
                    disabledBackgroundColor: accent.withValues(alpha: .35),
                    disabledForegroundColor: AppColors.darkText,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _spinning || _waitingForAd
                      ? null
                      : canSpin
                      ? _spin
                      : offerAd
                      ? _watchAd
                      : null,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_waitingForAd)
                        SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.darkText,
                          ),
                        )
                      else if (offerAd)
                        const AppIcon(Icons.play_circle_fill_rounded),
                      if (offerAd || _waitingForAd) const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          offerAd
                              ? l10n.giftWheelWatchAd(GiftWheelService.adPoints)
                              : l10n.giftWheelSpin,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// What a spin can give and how likely each is. AdMob asks for this to be
/// open to the user before a rewarded ad with prizes by chance.
class _Odds extends StatelessWidget {
  const _Odds();

  static Future<void> show(BuildContext context) => showDialog<void>(
    context: context,
    builder: (_) => const Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(24),
      child: SingleChildScrollView(child: _Odds()),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColors.softGold;
    final prizes = [...GiftWheelService.prizes]
      ..sort(
        (a, b) => a.kind == b.kind
            ? a.amount.compareTo(b.amount)
            : a.kind.index.compareTo(b.kind.index),
      );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: .2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.giftWheelOdds,
            style: TextStyle(
              color: AppColors.darkText,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          for (final prize in prizes)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Icon(
                    switch (prize.kind) {
                      WheelPrizeKind.points => Icons.stars_rounded,
                      WheelPrizeKind.spins => Icons.refresh_rounded,
                      WheelPrizeKind.skin => Icons.palette_rounded,
                      WheelPrizeKind.bead => Icons.blur_circular_rounded,
                    },
                    size: 18,
                    color: accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      wheelPrizeName(l10n, prize.kind, prize.amount),
                      style: TextStyle(
                        color: AppColors.darkText,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${prize.percent}%',
                    style: TextStyle(
                      color: accent,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Text(
            l10n.giftWheelNote(GiftWheelService.insteadPoints),
            style: TextStyle(
              color: AppColors.darkSecondaryText,
              fontSize: 12,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
