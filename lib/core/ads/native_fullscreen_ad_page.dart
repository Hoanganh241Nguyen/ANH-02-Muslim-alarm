import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../services/remote_config_service.dart';
import 'ad_events.dart';
import 'ad_policy.dart';
import 'ad_preloader.dart';
import 'ads_service.dart';
import 'base_native_ad.dart';
import 'ad_unit_ids.dart';
import '../widgets/app_icon.dart';

class NativeFullscreenAdPage extends StatefulWidget {
  const NativeFullscreenAdPage({
    super.key,
    required this.nextScreen,
    this.type = ScreenAds.nativeFullscreen,
    this.countedAs = FullscreenAd.interAfterSplash,
    this.buildBehind = true,
    this.afterSplash = false,
    this.onClosed,
  });

  /// Analytics placement of the one on even app opens.
  static const afterSplashPlacement = 'native_after_splash';

  final Widget nextScreen;
  final ScreenAds type;

  /// Which of AdPolicy's counts it adds to.
  final FullscreenAd countedAs;

  /// Whether [nextScreen] gets ready under the ad. Not when it has natives of
  /// its own that would show unseen (onboarding): it then opens on closing.
  final bool buildBehind;

  /// The native of the even app opens: it may be pushed under the splash
  /// interstitial, and then only starts once that one is closed, so it does
  /// not show (nor count its close delay) unseen.
  final bool afterSplash;

  /// Called once, as [nextScreen] takes over.
  final VoidCallback? onClosed;

  @override
  State<NativeFullscreenAdPage> createState() => _NativeFullscreenAdPageState();
}

class _NativeFullscreenAdPageState extends State<NativeFullscreenAdPage> {
  bool _adClosed = false;
  bool _adLoaded = false;
  bool _canClose = false;
  Timer? _closeTimer;
  Timer? _loadTimer;

  /// Another full screen ad is still on top: nothing is built under it.
  late bool _covered =
      widget.afterSplash && AdsService.instance.fullScreenShowing.value;

  @override
  void initState() {
    super.initState();
    if (_covered) {
      AdsService.instance.fullScreenShowing.addListener(_onUncovered);
    } else {
      _start();
    }
  }

  Future<void> _onUncovered() async {
    final showing = AdsService.instance.fullScreenShowing;
    if (showing.value) return;
    showing.removeListener(_onUncovered);
    // It had the whole interstitial to load; asked now too because the adhan
    // screen may have opened meanwhile.
    final ready = await AdPreloader.instance.splashNativeReady(Duration.zero);
    if (!mounted) return;
    final blocked = AdPolicy.instance.blockReason(widget.countedAs);
    if (!ready || blocked != null) {
      AdEvents.opportunity(
        format: 'native',
        placement: NativeFullscreenAdPage.afterSplashPlacement,
        result: blocked == null ? 'not_loaded' : AdEvents.reasonCode(blocked),
      );
      _closeAd();
      return;
    }
    setState(() => _covered = false);
    _start();
  }

  void _start() {
    // An ad that has not loaded by then is dropped, so it never pops up late
    // over the screen being used.
    _loadTimer = Timer(RemoteConfigService.nativeFullscreenLoadTimeout, () {
      if (!_adLoaded) _closeAd();
    });
  }

  void _onLoaded() {
    if (!mounted || _adLoaded || _adClosed) return;
    _loadTimer?.cancel();
    AdPolicy.instance.record(widget.countedAs);
    if (widget.afterSplash) {
      AdEvents.opportunity(
        format: 'native',
        placement: NativeFullscreenAdPage.afterSplashPlacement,
        result: 'shown',
      );
    }
    setState(() => _adLoaded = true);
    // The close button appears a little after the ad is on screen.
    _closeTimer = Timer(RemoteConfigService.nativeFullscreenCloseDelay, () {
      if (mounted) setState(() => _canClose = true);
    });
  }

  @override
  void dispose() {
    _closeTimer?.cancel();
    _loadTimer?.cancel();
    AdsService.instance.fullScreenShowing.removeListener(_onUncovered);
    super.dispose();
  }

  void _closeAd() {
    if (_adClosed || !mounted) return;
    widget.onClosed?.call();
    setState(() => _adClosed = true);
  }

  @override
  Widget build(BuildContext context) {
    // Back closes the ad like its button, instead of leaving the app.
    return PopScope(
      canPop: _adClosed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _canClose) _closeAd();
      },
      child: Scaffold(
        body: Stack(
          children: [
            if (widget.buildBehind || _adClosed)
              Positioned.fill(child: widget.nextScreen),
            if (!_adClosed && _covered)
              const Positioned.fill(
                child: ColoredBox(color: Color(0xFF111827)),
              ),
            if (!_adClosed && !_covered)
              Positioned.fill(
                child: BaseNativeAd(
                  type: widget.type,
                  height: double.infinity,
                  decoration: const BoxDecoration(color: Color(0xFF111827)),
                  showPlaceholder: false,
                  onLoaded: _onLoaded,
                  // Can be called while the slot is being built (gone offline).
                  onUnavailable: () => WidgetsBinding.instance
                      .addPostFrameCallback((_) => _closeAd()),
                ),
              ),
            if (!_adClosed && _adLoaded && _canClose)
              SafeArea(
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Material(
                      color: Colors.black.withValues(alpha: .48),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _closeAd,
                        child: const SizedBox(
                          width: 28,
                          height: 28,
                          child: AppIcon(
                            AppIcons.close,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
