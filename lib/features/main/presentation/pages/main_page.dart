import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/prayer_alarm/prayer_alarm_screen.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/invite_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ad_preloader.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/navigation/app_route_observer.dart';
import '../../../../core/ads/base_banner_ad.dart';
import '../../../../core/ads/home_native_overlay.dart';
import '../../../../core/widgets/tool_page.dart';
import '../../../../core/services/gift_wheel_service.dart';
import '../../../../core/services/holy_message_service.dart';
import '../../../../core/prayer_alarm/alarm_display_prompt.dart';
import '../../../../core/update/app_update_prompt.dart';
import '../../../../injection_container.dart' as di;
import '../../../../core/services/onboarding_funnel.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../discover/discover_dialog.dart';
import '../../../discover/discover_service.dart';
import '../../../home/presentation/widgets/home_daily_toolkit.dart';
import '../../../home_widget/widget_prompt.dart';
import '../../../shop/presentation/pages/shop_page.dart';
import '../../../skins/presentation/pages/gift_wheel_page.dart';
import '../../../skins/presentation/widgets/wheel_greeting_dialog.dart';

import '../../../home/presentation/pages/home_page.dart';
import '../../../home/presentation/providers/prayer_time_provider.dart';
import '../../../../core/offline/offline_gate.dart';
import '../../../../core/offline/offline_guard.dart';
import '../../../../core/widgets/app_icon.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, this.fromOnboarding = false});

  /// Opened by finishing onboarding: no launch paywall this time.
  final bool fromOnboarding;

  @override
  State<MainPage> createState() => _MainPageState();
}

/// The app's root: Home on the app background with the banner ad. The
/// tools that used to be bottom-nav tabs open from Home's Daily Toolkit.
class _MainPageState extends State<MainPage> with RouteAware {
  /// Bumped each time the user comes back to Home from another page: the
  /// Home native is rebuilt with it as its key, so it loads a fresh ad. The
  /// banner sees to itself ([BaseBannerAd.refreshEvery]).
  int _adRound = 0;

  /// The launch paywall opens once per app process (Main can be rebuilt,
  /// e.g. after a language change, without counting as a new launch).
  static bool _launchPaywallDone = false;

  /// True while the launch paywall covers Home: Home's ads wait under it,
  /// so none is loaded unseen, and load fresh once it is closed.
  bool _paywallUp = false;

  /// True while the update dialog is due or open: like the paywall, it
  /// comes first, and Home's ads load only once it is closed.
  bool _updateUp = false;

  /// True while the offline dialog is due or open: offline, it replaces
  /// the update dialog and the paywall (neither can work without internet).
  bool _offlineUp = false;

  /// True while the dialog about today's free spins is due or open: it
  /// follows the paywall and the update dialog, and Home's ads wait for it.
  bool _greetingUp = false;

  /// The spins dialog was shown in this launch: no other prompt after it.
  bool _greeted = false;

  /// Done once the launch dialogs are over: the startup prompts come after.
  final Completer<void> _launchGateDone = Completer<void>();

  bool get _launchGateUp =>
      _paywallUp || _updateUp || _offlineUp || _greetingUp;

  static bool get _greetingDue =>
      !SkinController.instance.isPremium &&
      GiftWheelService.instance.greetingDue;

  @override
  void initState() {
    super.initState();
    // Before Home and the overlay build: Home's startup prompts read this,
    // and a value left from an earlier Main must not let them through.
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    final online = OfflineGate.instance.online.value;
    _offlineUp = OfflineDialog.shouldShowNow;
    _updateUp = online && AppUpdatePrompt.shouldShowNow;
    _paywallUp = online && _shouldShowLaunchPaywall();
    _greetingUp = online && _greetingDue;
    if (_launchGateUp) {
      // The startup prompts wait for the Home native, which only starts
      // once the paywall is closed: so they come after it.
      HomeNativeOverlay.status.value = HomeNativeStatus.pending;
    }
    OnboardingFunnel.mainReached();
    AdPolicy.instance.removeAdsOffer.addListener(_onRemoveAdsOffer);
    HomeNativeOverlay.status.addListener(_onHomeNativeStatus);
    HomeNativeOverlay.interGate.onReady = _onNativeHoldOver;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Home may open with its native already settled (held back after the
      // launch interstitial): nothing changes then, so no listener runs.
      _onHomeNativeStatus();
      unawaited(
        AdPreloader.instance.usuallyOpensTools().then((habit) {
          if (!mounted || !habit) return;
          _toolHabit = true;
          _onHomeNativeStatus();
        }),
      );
      final prayerTimes = context.read<PrayerTimeProvider>();
      // No dialog yet: times come from a saved/estimated place (or a fix
      // when already allowed). The startup queue asks for location later.
      prayerTimes.fetchPrayerTimes(askPermission: false);
      unawaited(prayerTimes.applyVibrateChoicesFromAlarms());
      unawaited(_runLaunchGate().whenComplete(_launchGateDone.complete));
      unawaited(_showStartupPrompt(prayerTimes));
    });
  }

  bool _shouldShowLaunchPaywall() {
    if (_launchPaywallDone) return false;
    _launchPaywallDone = true;
    if (widget.fromOnboarding || SkinController.instance.isPremium) {
      return false;
    }
    final rc = di.sl<RemoteConfigService>();
    if (!rc.paywallHomeOn) return false;
    // Both boxes are open by now (splash and AdPolicy opened them).
    if (!Hive.isBoxOpen('onboarding_box')) return false;
    final box = Hive.box('onboarding_box');
    final opens = box.get('app_open_count', defaultValue: 0) as int;
    final every = rc.paywallHomeEveryNOpens;
    if (every > 1 && opens % every != 0) return false;
    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';
    final shownToday = box.get('paywall_home_day') == today
        ? box.get('paywall_home_count', defaultValue: 0) as int
        : 0;
    const cap = RemoteConfigService.paywallHomeMaxPerDay;
    if (shownToday >= cap) return false;
    box.put('paywall_home_day', today);
    box.put('paywall_home_count', shownToday + 1);
    return true;
  }

  /// The update dialog (when Play has a newer version), then the launch
  /// paywall, before Home's ads and startup prompts.
  // The prayer popup's "x2" rewarded ad is no longer loaded ahead from Home
  // and on every return (2026-12-11): most expired unwatched and halved the
  // rewarded show rate. The popup loads it when it opens (PrayerDonePopup).

  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () {
      if (_nativeDueOnResume) {
        _nativeDueOnResume = false;
        // After any app open ad this return brings (AppAds).
        unawaited(
          Future<void>.delayed(const Duration(seconds: 2), () async {
            await _waitForFullScreenAd();
            _onNativeHoldOver();
          }),
        );
      }
      // "Vibrate only" chosen on an athan while the app was in background.
      unawaited(
        context.read<PrayerTimeProvider>().applyVibrateChoicesFromAlarms(),
      );
      unawaited(_greetOnNewDay());
    },
  );

  Future<void> _runLaunchGate() async {
    _lifecycle; // Starts listening for returns to the app.
    if (_offlineUp) {
      await _waitForFullScreenAd();
      if (!mounted) return;
      await OfflineDialog.show(context);
      if (!mounted) return;
      HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
      _adRound++;
      setState(() => _offlineUp = false);
      return;
    }
    // The paywall comes first; the other launch dialogs (update) follow
    // once it is closed.
    if (_paywallUp) {
      _updateAfterPaywall = _updateUp || _greetingUp;
      await _showLaunchPaywall();
      _updateAfterPaywall = false;
      if (!mounted) return;
    }
    if (_updateUp) {
      await _waitForFullScreenAd();
      if (!mounted) return;
      await AppUpdatePrompt.show(context);
      if (!mounted) return;
      // Like coming back from the paywall: settle the Home native's status
      // before the overlay builds, or Home keeps its space.
      HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
      _adRound++;
      setState(() => _updateUp = false);
    }
    if (_greetingUp) await _greet();
    // Installed from a friend's invite: their welcome Points.
    if (!mounted) return;
    await _waitForFullScreenAd();
    if (!mounted) return;
    await InviteService.instance.showWelcomeIfPending(context);
  }

  /// Tells about today's free spins, once a day, with a button to the wheel.
  Future<void> _greet() async {
    // Not under an app open / splash ad still on screen.
    await _waitForFullScreenAd();
    if (!mounted) return;
    // Bought Premium on the paywall, or the adhan or another page is on top:
    // not now, the next launch or return to the app tries again.
    if (_greetingDue &&
        PrayerAlarmScreen.openCount == 0 &&
        ModalRoute.of(context)?.isCurrent == true) {
      GiftWheelService.instance.markGreeted();
      _greeted = true;
      final spin = await WheelGreetingDialog.show(context);
      if (!mounted) return;
      if (spin) {
        await GiftWheelPage.open(context, source: 'greeting');
        if (!mounted) return;
        // Home's return was under the launch gate and left the wheel's claim
        // on the exit ad: clears it, so a later page is not skipped instead.
        await AdsService.instance.onReturnToHome();
        if (!mounted) return;
      }
    }
    // As after the update dialog: Home's ads start now.
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    _adRound++;
    setState(() => _greetingUp = false);
  }

  /// The app was left open overnight: the new day's spin is told on the
  /// first return to Home.
  Future<void> _greetOnNewDay() async {
    if (!_launchGateDone.isCompleted || _launchGateUp || !_greetingDue) return;
    // Let an app open ad of this return come up first.
    await Future<void>.delayed(const Duration(seconds: 1));
    await _waitForFullScreenAd();
    if (!mounted ||
        _launchGateUp ||
        !_greetingDue ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    setState(() => _greetingUp = true);
    await _greet();
  }

  /// The update dialog still has to show after the launch paywall: coming
  /// back from the paywall then keeps Home's ads waiting for it.
  bool _updateAfterPaywall = false;

  Future<void> _waitForFullScreenAd() async {
    final fullScreen = AdsService.instance.fullScreenShowing;
    while (fullScreen.value && mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
  }

  /// Every launch but the first (right after onboarding), the paywall opens
  /// as soon as Home is reached. Closing it shows Home with its ads.
  Future<void> _showLaunchPaywall() async {
    // Not under an app open / splash ad still on screen.
    await _waitForFullScreenAd();
    if (!mounted) return;
    await Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => const ShopPage()));
    if (!mounted) return;
    setState(() => _paywallUp = false);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) appRouteObserver.subscribe(this, route);
  }

  /// Leaving Home for another page: start loading the next Home native now,
  /// so it is ready when the user comes back.
  @override
  void didPushNext() {
    // Every page closes back to Home with an interstitial (within the
    // Remote Config gaps): have one ready by then.
    AdsService.instance.warmInterstitial(InterTrigger.toolExit);
    HomeNativeOverlay.interGate.onLeave();
    _homeNativeTimer?.cancel();
    // Behind the launch paywall Home's first native is still waiting.
    if (_launchGateUp) return;
    _homeNativeTimer = Timer(AdPreloader.afterScreenOpens, () {
      AdPreloader.instance.keepPinnedSpare(prefer: ScreenAds.home);
    });
  }

  /// Home's next native, requested once the page just opened has drawn.
  Timer? _homeNativeTimer;

  /// Back on Home from another page: the native preloaded when the user
  /// left Home (didPushNext). If an interstitial shows on the way back, the
  /// native comes once it is closed, so the two never stack.
  @override
  void didPopNext() {
    // Back before the timer: Home's native requests its own ad.
    _homeNativeTimer?.cancel();
    _touched = false;
    // The launch paywall or a startup prompt closing is not a page closing.
    final fromGate = _launchGateUp;
    if (_paywallUp) _paywallUp = false;
    // Back from the launch paywall with the update dialog still to come:
    // the ads refresh once that dialog is closed (_runLaunchGate).
    if (_updateAfterPaywall) return;
    if (_updateUp) _updateUp = false;
    if (_offlineUp) _offlineUp = false;
    // Back from any page: the in-app interstitial, limited only by the
    // Remote Config gaps.
    if (!fromGate) {
      unawaited(AdsService.instance.onReturnToHome());
    }
    unawaited(_refreshAdsOnReturn(mayShowInter: !fromGate));
  }

  /// How long after coming back an interstitial may still start (closing
  /// Quran first stops the recitation).
  static const _interStartWindow = Duration(milliseconds: 500);

  Future<void> _refreshAdsOnReturn({required bool mayShowInter}) async {
    final fullScreen = AdsService.instance.fullScreenShowing;
    // Wait for a possible interstitial only when one is loaded: otherwise
    // the native (preloaded when the user left Home) shows at once.
    // None follows the launch paywall: waiting there rebuilt a Home native
    // that had just shown, and loaded a second one.
    if (mayShowInter &&
        !fullScreen.value &&
        AdsService.instance.interstitialReady) {
      await Future<void>.delayed(_interStartWindow);
      if (!mounted) return;
    }
    if (fullScreen.value) {
      // Nothing changes under the interstitial; once it is gone, the banner.
      while (fullScreen.value) {
        final closed = Completer<void>();
        void listener() {
          if (!fullScreen.value && !closed.isCompleted) closed.complete();
        }

        fullScreen.addListener(listener);
        await closed.future;
        fullScreen.removeListener(listener);
      }
      if (!mounted) return;
      // The native loaded when the user left Home shows as soon as the
      // interstitial is closed (owner's decision, 2026-12-11): no banner-only
      // hold on a return from a page. The hold after the splash
      // interstitial (`homeNativeAfterInter`) is unchanged.
      HomeNativeOverlay.interGate.onReturn(
        interShown: false,
        hold: Duration.zero,
      );
      HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
      setState(() => _adRound++);
      _onHomeNativeStatus();
      return;
    }
    HomeNativeOverlay.interGate.onReturn(
      interShown: false,
      hold: Duration.zero,
    );
    // Before the rebuild, so the new overlay's initState changes nothing.
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    setState(() => _adRound++);
    _onHomeNativeStatus();
  }

  /// The app was in the background when the hold after an interstitial
  /// ended: the native loads once the user is back.
  bool _nativeDueOnResume = false;

  /// The user has stayed on Home long enough after an interstitial: a
  /// fresh native (the banner gives way once it has loaded).
  void _onNativeHoldOver() {
    debugPrint(
      '[Ads] Home native hold over: mounted=$mounted gate=$_launchGateUp '
      'current=${mounted ? ModalRoute.of(context)?.isCurrent : null} '
      'state=${WidgetsBinding.instance.lifecycleState}',
    );
    if (!mounted || _launchGateUp) return;
    // Another page on top: the next return to Home decides.
    if (ModalRoute.of(context)?.isCurrent != true) return;
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      _nativeDueOnResume = true;
      return;
    }
    // Not over an ad that is showing now (an app open ad on a return).
    if (AdsService.instance.fullScreenShowing.value) {
      _nativeDueOnResume = true;
      return;
    }
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    setState(() => _adRound++);
  }

  Timer? _prepareNextTimer;

  /// The user has touched Home since it last opened (a scroll, closing the
  /// native, a tap): they are staying, and may open a tool next.
  bool _touched = false;

  /// This user opens a tool on most launches.
  bool _toolHabit = false;

  void _onHomeTouched() {
    if (_touched) return;
    _touched = true;
    _onHomeNativeStatus();
  }

  /// Once Home's native has shown (or given up), ready the ads of the
  /// screens the user may open next, so they show without loading. Not for
  /// a user who only glances at the prayer times and leaves: those ads were
  /// loaded on every launch and never seen (docs/ads_plan.md, 2026-12-14).
  void _onHomeNativeStatus() {
    _prepareNextTimer?.cancel();
    if (HomeNativeOverlay.status.value == HomeNativeStatus.pending) return;
    if (!_touched && !_toolHabit) return;
    // At once: the user may open a screen within a second or two.
    if (mounted) AdPreloader.instance.keepPinnedSpare();
    _prepareNextTimer = Timer(const Duration(seconds: 2), () {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        unawaited(AdPreloader.instance.prepareNextScreens());
        // "More" shows one as it opens; unused, it is kept for the next
        // return to Home.
        AdsService.instance.warmInterstitial(InterTrigger.toolExit);
      }
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    HomeNativeOverlay.interGate.onLeave();
    HomeNativeOverlay.interGate.onReady = () {};
    _prepareNextTimer?.cancel();
    _homeNativeTimer?.cancel();
    HomeNativeOverlay.status.removeListener(_onHomeNativeStatus);
    appRouteObserver.unsubscribe(this);
    AdPolicy.instance.removeAdsOffer.removeListener(_onRemoveAdsOffer);
    super.dispose();
  }

  /// After many full screen ads in a day, a light offer to remove them
  /// (docs/ads_plan.md R11), once Home is back on top. Never blocks.
  Future<void> _onRemoveAdsOffer() async {
    if (!AdPolicy.instance.removeAdsOffer.value) return;
    for (var i = 0; i < 15; i++) {
      await Future<void>.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      if (ModalRoute.of(context)?.isCurrent != true) continue;
      AdPolicy.instance.removeAdsOffer.value = false;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          // A snack bar with an action stays for good otherwise, over the ads.
          persist: false,
          content: Row(
            children: [
              const AppIcon(
                AppIcons.autoAwesome,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(l10n.removeAds)),
            ],
          ),
          action: SnackBarAction(
            label: '›',
            onPressed: () => Navigator.of(
              context,
            ).push<void>(MaterialPageRoute(builder: (_) => const ShopPage())),
          ),
        ),
      );
      return;
    }
  }

  /// The startup queue: one prompt per launch, never two at once. First
  /// the location dialog (first time), without waiting for the Home ad: until
  /// it is answered the prayer times are only estimated from the time zone.
  /// The others come once the Home ad is closed or gone, in order: the update dialog when Play has a newer version, then,
  /// except in the session right after onboarding,
  /// showing the adhan over other apps, the home
  /// widget suggestion, the daily message (once a day), else the dialog
  /// about a feature that fits the moment.
  Future<void> _showStartupPrompt(PrayerTimeProvider prayerTimes) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    await _launchGateDone.future;
    if (!mounted) return;
    bool free() => mounted && ModalRoute.of(context)?.isCurrent == true;

    await _waitForFullScreenAd();
    if (free() && await prayerTimes.askLocationIfNeeded()) return;
    if (!mounted) return;
    if (!await HomeNativeOverlay.waitUntilDone() || !mounted) return;

    // Another page was on top just now: ask here instead.
    if (await prayerTimes.askLocationIfNeeded()) return;
    // An outdated install hears about the new version every session.
    if (OfflineGate.instance.online.value &&
        !OfflineDialog.shownThisSession &&
        await AppUpdatePrompt.shouldShow()) {
      if (!mounted || !free()) return;
      await AppUpdatePrompt.show(context);
      return;
    }
    // Onboarding just asked for notifications and alarms: leave the user
    // alone with Home for the rest of this first session.
    if (widget.fromOnboarding || !free()) return;

    // No battery-optimisation prompt: the adhan is a setAlarmClock alarm,
    // which fires in Doze and may start its service whatever the battery
    // setting. The switch stays in Settings for phones that need it.
    if (await AlarmDisplayPrompt.shouldShow()) {
      if (!mounted || !free()) return;
      await AlarmDisplayPrompt.show(context);
      return;
    }
    if (await WidgetPrompt.shouldShow() &&
        await _prayerTimesShown(prayerTimes)) {
      // Let the user take in the times before asking.
      await Future<void>.delayed(const Duration(seconds: 2));
      final next = prayerTimes.nextPrayer;
      if (!mounted || !free() || next == null) return;
      await WidgetPrompt.show(
        context,
        prayers: prayerTimes.prayerTimes,
        next: next,
        location: prayerTimes.currentAddress,
      );
      return;
    }
    if (_greeted) return;
    final discoverOn = di.sl<RemoteConfigService>().discoverDialogOn;
    if (HolyMessageService.instance.shouldShowMessage() &&
        (!discoverOn ||
            await DiscoverService.instance.takeMessageTurn(DateTime.now()))) {
      if (!mounted || !free()) return;
      await HolyMessageService.instance.showDailyMessageIfNeeded(context);
      return;
    }
    if (!discoverOn) return;
    // Up to 30 s for the times: the words depend on them.
    await _prayerTimesShown(prayerTimes);
    if (!mounted || !free() || PrayerAlarmScreen.openCount > 0) return;
    final pick = await DiscoverService.instance.next(
      DateTime.now(),
      prayerTimes.prayerTimes,
    );
    if (!mounted || !free()) return;
    final params = {'topic': pick.topic.name};
    unawaited(
      AnalyticsService().trackEvent('discover_dialog_show', params: params),
    );
    if (!await DiscoverDialog.show(context, pick) || !mounted) return;
    unawaited(
      AnalyticsService().trackButtonTap('discover', 'open', params: params),
    );
    HomeDailyToolkit.openTool(context, pick.topic.tool);
  }

  /// Waits (up to 30 s) until the prayer times are on screen.
  Future<bool> _prayerTimesShown(PrayerTimeProvider prayerTimes) async {
    for (var i = 0; i < 60; i++) {
      if (!mounted) return false;
      if (prayerTimes.prayerTimes.isNotEmpty &&
          prayerTimes.nextPrayer != null) {
        return true;
      }
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false,
      body: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _onHomeTouched(),
        child: Stack(
          children: [
            const Positioned.fill(child: AppBackground()),
            Positioned.fill(
              child: RepaintBoundary(
                // While the Home native (or its shimmer) is at the bottom, Home's content
                // keeps clear of it (its SafeArea reads this padding). Always
                // wrapped, so Home keeps its state when the ad comes and goes.
                child: ValueListenableBuilder<HomeNativeStatus>(
                  valueListenable: HomeNativeOverlay.status,
                  builder: (context, status, child) {
                    final media = MediaQuery.of(context);
                    // Also while its shimmer shows, so nothing jumps when
                    // the ad comes in.
                    final extra = status != HomeNativeStatus.done
                        ? HomeNativeOverlay.reservedHeight
                        : 0.0;
                    // Eased, so Home does not jump when the slot is given up.
                    return TweenAnimationBuilder<double>(
                      tween: Tween(end: extra),
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      child: child,
                      builder: (context, value, child) => MediaQuery(
                        data: media.copyWith(
                          padding: media.padding.copyWith(
                            bottom: media.padding.bottom + value,
                          ),
                        ),
                        child: child!,
                      ),
                    );
                  },
                  child: const HomePage(),
                ),
              ),
            ),
            // Top layer, pinned to the bottom.
            if (!_launchGateUp)
              Positioned.fill(
                child: HomeNativeOverlay(key: ValueKey(_adRound)),
              ),
          ],
        ),
      ),
      // Keep the banner above the system navigation bar / gesture handle
      // when the app draws edge-to-edge. It waits for the Home native to be
      // closed (or to fail), so the two ads never stack.
      bottomNavigationBar: ValueListenableBuilder<HomeNativeStatus>(
        valueListenable: HomeNativeOverlay.status,
        builder: (context, status, _) =>
            !_launchGateUp && status != HomeNativeStatus.done
            ? const PinnedAdFooter()
            : SafeArea(
                top: false,
                child: _launchGateUp
                    ? const SizedBox.shrink()
                    : const BaseBannerAd(
                        type: ScreenAds.home,
                        refreshEvery: BaseBannerAd.refreshInterval,
                      ),
              ),
      ),
    );
  }
}
