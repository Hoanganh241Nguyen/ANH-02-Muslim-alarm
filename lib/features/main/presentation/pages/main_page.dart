import 'dart:async';

import 'package:flutter/material.dart';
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
import '../../../../core/services/holy_message_service.dart';
import '../../../../core/services/battery_service.dart';
import '../../../../core/prayer_alarm/alarm_display_prompt.dart';
import '../../../../injection_container.dart' as di;
import '../../../../core/services/onboarding_funnel.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../home_widget/widget_prompt.dart';
import '../../../shop/presentation/pages/shop_page.dart';

import '../../../home/presentation/pages/home_page.dart';
import '../../../home/presentation/providers/prayer_time_provider.dart';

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
  /// Home native and banner are rebuilt with it as their key, so both load
  /// a fresh ad.
  int _adRound = 0;

  /// The launch paywall opens once per app process (Main can be rebuilt,
  /// e.g. after a language change, without counting as a new launch).
  static bool _launchPaywallDone = false;

  /// True while the launch paywall covers Home: Home's ads wait under it,
  /// so none is loaded unseen, and load fresh once it is closed.
  bool _paywallUp = false;

  @override
  void initState() {
    super.initState();
    // Before Home and the overlay build: Home's startup prompts read this,
    // and a value left from an earlier Main must not let them through.
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    _paywallUp = _shouldShowLaunchPaywall();
    if (_paywallUp) {
      // The startup prompts wait for the Home native, which only starts
      // once the paywall is closed: so they come after it.
      HomeNativeOverlay.status.value = HomeNativeStatus.pending;
    }
    OnboardingFunnel.mainReached();
    AdPolicy.instance.removeAdsOffer.addListener(_onRemoveAdsOffer);
    HomeNativeOverlay.status.addListener(_onHomeNativeStatus);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final prayerTimes = context.read<PrayerTimeProvider>();
      // No dialog yet: times come from a saved/estimated place (or a fix
      // when already allowed). The startup queue asks for location later.
      prayerTimes.fetchPrayerTimes(askPermission: false);
      if (_paywallUp) unawaited(_showLaunchPaywall());
      unawaited(_showStartupPrompt(prayerTimes));
    });
  }

  bool _shouldShowLaunchPaywall() {
    if (_launchPaywallDone) return false;
    _launchPaywallDone = true;
    if (widget.fromOnboarding || SkinController.instance.isPremium) {
      return false;
    }
    return di.sl<RemoteConfigService>().paywallHomeOn;
  }

  /// Every launch but the first (right after onboarding), the paywall opens
  /// as soon as Home is reached. Closing it shows Home with its ads.
  Future<void> _showLaunchPaywall() async {
    // Not under an app open / splash ad still on screen.
    final fullScreen = AdsService.instance.fullScreenShowing;
    while (fullScreen.value && mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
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
    HomeNativeOverlay.skipNext = false;
    unawaited(AdPreloader.instance.preloadNative(ScreenAds.home));
  }

  /// Back on Home from another page: fresh banner and native, unless an
  /// interstitial shows on the way back (closing a tool or prayer page):
  /// then no native this time, only the banner once the interstitial is
  /// closed, so the two never stack and no native loads behind it.
  @override
  void didPopNext() {
    if (_paywallUp) _paywallUp = false;
    unawaited(_refreshAdsOnReturn());
  }

  /// How long after coming back an interstitial may still start (closing
  /// Quran first stops the recitation).
  static const _interStartWindow = Duration(milliseconds: 500);

  Future<void> _refreshAdsOnReturn() async {
    final fullScreen = AdsService.instance.fullScreenShowing;
    if (!fullScreen.value) {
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
      HomeNativeOverlay.skipNext = true;
      HomeNativeOverlay.status.value = HomeNativeStatus.done;
      setState(() => _adRound++);
      return;
    }
    // Before the rebuild, so the new overlay's initState changes nothing.
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    setState(() => _adRound++);
  }

  Timer? _prepareNextTimer;

  /// Once Home's native has shown (or given up), and Home has had a moment
  /// to itself, ready the natives of the screens this user usually opens
  /// next, so they show without loading.
  void _onHomeNativeStatus() {
    _prepareNextTimer?.cancel();
    if (HomeNativeOverlay.status.value == HomeNativeStatus.pending) return;
    _prepareNextTimer = Timer(const Duration(seconds: 2), () {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        unawaited(AdPreloader.instance.prepareNextScreens());
      }
    });
  }

  @override
  void dispose() {
    _prepareNextTimer?.cancel();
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
          content: Row(
            children: [
              const Icon(AppIcons.autoAwesome, color: Colors.white, size: 20),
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

  /// The startup queue: one prompt per launch, never two at once, and only
  /// once the Home ad is closed or gone. In order: the location dialog
  /// (first time), then, except in the session right after onboarding,
  /// battery optimisation, showing the adhan over other apps, the home
  /// widget suggestion, the daily message.
  Future<void> _showStartupPrompt(PrayerTimeProvider prayerTimes) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    if (!await HomeNativeOverlay.waitUntilDone() || !mounted) return;
    bool free() => mounted && ModalRoute.of(context)?.isCurrent == true;

    if (await prayerTimes.askLocationIfNeeded()) return;
    // Onboarding just asked for notifications and alarms: leave the user
    // alone with Home for the rest of this first session.
    if (widget.fromOnboarding || !free()) return;

    if (await BatteryService.shouldShowPrompt()) {
      if (!mounted || !free()) return;
      unawaited(BatteryService.snoozePrompt());
      await showBatteryOptimizationDialog(context);
      return;
    }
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
    if (!mounted || !free()) return;
    await HolyMessageService.instance.showDailyMessageIfNeeded(context);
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
      body: Stack(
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
                  return MediaQuery(
                    data: media.copyWith(
                      padding: media.padding.copyWith(
                        bottom: media.padding.bottom + extra,
                      ),
                    ),
                    child: child!,
                  );
                },
                child: const HomePage(),
              ),
            ),
          ),
          // Top layer, pinned to the bottom.
          if (!_paywallUp)
            Positioned.fill(child: HomeNativeOverlay(key: ValueKey(_adRound))),
        ],
      ),
      // Keep the banner above the system navigation bar / gesture handle
      // when the app draws edge-to-edge. It waits for the Home native to be
      // closed (or to fail), so the two ads never stack.
      bottomNavigationBar: SafeArea(
        top: false,
        child: ValueListenableBuilder<HomeNativeStatus>(
          valueListenable: HomeNativeOverlay.status,
          builder: (context, status, _) =>
              !_paywallUp && status == HomeNativeStatus.done
              ? BaseBannerAd(key: ValueKey(_adRound), type: ScreenAds.home)
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
