import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio/just_audio.dart';
import '../../../../core/services/audio_player_dispose.dart';
import '../../../../core/ads/ad_events.dart';
import '../../../../core/ads/ad_policy.dart';
import '../../../../core/ads/ad_preloader.dart';
import '../../../../core/ads/ad_unit_ids.dart';
import '../../../../core/ads/base_banner_ad.dart';
import '../../../../core/ads/native_fullscreen_ad_page.dart';
import '../../../../core/ads/ads_service.dart';
import '../../../../core/ads/home_native_overlay.dart';
import '../../../../core/prayer_alarm/alarm_launch_gate.dart';
import '../../../../core/services/onboarding_funnel.dart';
import '../../../../language/generated/app_localizations.dart';
import '../../../../core/services/audio_download_service.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/iap_service.dart';
import '../../../../core/services/remote_config_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/skin_controller.dart';
import '../../../../injection_container.dart';
import '../../../../features/onboarding/presentation/pages/onboarding_gate.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  // Whether "Remove ads" was bought: hides the ads notice.
  late final Future<bool> _adsRemoved = IAPService().isAdsRemoved();

  static const _splashVolume = 1.0;
  static const _minimumSplashDuration = Duration(milliseconds: 2200);
  // With the splash banner on, the splash stays until the banner has been on
  // screen for [_bannerVisibleDuration], but never past this.
  static const _maximumSplashDuration = RemoteConfigService.splashMaxDuration;
  static const _bannerVisibleDuration = Duration(seconds: 2);
  static const _fadeOutDuration = Duration(milliseconds: 420);
  static const _fadeOutSteps = 10;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isFadingOutSound = false;
  bool _didPrecache = false;
  static const _splashChannel = MethodChannel('com.noorquran.app/splash');
  DateTime? _bannerShownAt;
  bool _bannerUnavailable = false;
  final Completer<void> _bannerSettled = Completer<void>();

  @override
  void initState() {
    super.initState();
    AlarmLaunchGate.instance.splashStarted();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _scaleAnimation = Tween<double>(
      begin: .94,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, .045),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    AnalyticsService().trackScreenView('splash', source: 'app_launch');
    _controller.forward();
    _playSplashSound();
    _initializeApp();
  }

  Future<void> _playSplashSound() async {
    try {
      await _audioPlayer.setAsset('assets/sounds/splash.m4a');
      await _audioPlayer.setVolume(_splashVolume);
      await _audioPlayer.play();
    } catch (e) {
      debugPrint('Error playing splash sound: $e');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didPrecache) return;
    _didPrecache = true;
    precacheImage(AssetImage(SkinController.current.splashAsset), context);
    precacheImage(const AssetImage('assets/images/app_icon.webp'), context);
  }

  @override
  void dispose() {
    _controller.dispose();
    unawaited(_audioPlayer.disposeQuietly());
    super.dispose();
  }

  Future<void> _initializeApp() async {
    unawaited(
      AudioDownloadService().downloadAdhanFiles().catchError(
        (e) => debugPrint('Error downloading adhan files: $e'),
      ),
    );

    // On a cold start the launch screen can cover this page for seconds
    // after it has built and even rendered, so time the splash from when it
    // is actually on screen.
    await _waitUntilOnScreen();
    final visibleAt = DateTime.now();
    debugPrint('[Splash] visible');
    final onboardingBox = await Hive.openBox(OnboardingGate.boxName);
    unawaited(
      OnboardingFunnel.splashVisible(
        onboardingDone: onboardingBox.get(OnboardingGate.completedKey) == true,
      ),
    );

    await Future.delayed(_minimumSplashDuration);

    if (sl<RemoteConfigService>().isBannerAdEnabled(ScreenAds.splash)) {
      await _waitForBanner(visibleAt);
    }

    if (mounted) {
      await _fadeOutSplashSound();
    }

    if (mounted) {
      _navigateToMain();
    }
  }

  Future<void> _waitUntilOnScreen() async {
    await WidgetsBinding.instance.waitUntilFirstFrameRasterized;
    if (defaultTargetPlatform != TargetPlatform.android) return;

    // MainActivity reports when the Flutter UI replaces the launch theme.
    final displayed = Completer<void>();
    void markDisplayed() {
      if (!displayed.isCompleted) displayed.complete();
    }

    _splashChannel.setMethodCallHandler((call) async {
      if (call.method == 'uiDisplayed') markDisplayed();
    });
    try {
      if (await _splashChannel.invokeMethod<bool>('isUiDisplayed') == true) {
        markDisplayed();
      }
      await displayed.future.timeout(
        const Duration(seconds: 8),
        onTimeout: () {},
      );
    } on PlatformException catch (_) {
      // Not wired up: the rendered first frame is the best we know.
    } on MissingPluginException catch (_) {
    } finally {
      _splashChannel.setMethodCallHandler(null);
    }
  }

  /// Keeps the splash until the banner has been seen for
  /// [_bannerVisibleDuration], or it is unavailable, never past
  /// [_maximumSplashDuration] from [visibleAt].
  Future<void> _waitForBanner(DateTime visibleAt) async {
    final deadline = visibleAt.add(_maximumSplashDuration);
    if (_bannerShownAt == null && !_bannerUnavailable) {
      final left = deadline.difference(DateTime.now());
      if (left > Duration.zero) {
        await _bannerSettled.future.timeout(left, onTimeout: () {});
      }
    }

    final shownAt = _bannerShownAt;
    if (shownAt == null) return;
    // A preloaded banner can be up before the splash is visible.
    final seenFrom = shownAt.isAfter(visibleAt) ? shownAt : visibleAt;
    var until = seenFrom.add(_bannerVisibleDuration);
    if (until.isAfter(deadline)) until = deadline;
    final wait = until.difference(DateTime.now());
    if (wait > Duration.zero) await Future.delayed(wait);
  }

  void _onBannerShown() {
    _bannerShownAt ??= DateTime.now();
    if (!_bannerSettled.isCompleted) _bannerSettled.complete();
  }

  void _onBannerUnavailable() {
    _bannerUnavailable = true;
    if (!_bannerSettled.isCompleted) _bannerSettled.complete();
  }

  Future<void> _fadeOutSplashSound() async {
    if (_isFadingOutSound || !_audioPlayer.playing) return;
    _isFadingOutSound = true;
    final stepDelay = _fadeOutDuration ~/ _fadeOutSteps;

    try {
      for (var i = _fadeOutSteps; i >= 0; i--) {
        if (!mounted) return;
        await _audioPlayer.setVolume(_splashVolume * i / _fadeOutSteps);
        await Future.delayed(stepDelay);
      }
      await _audioPlayer.stop();
    } catch (e) {
      debugPrint('Error fading splash sound: $e');
    }
  }

  void _navigateToMain() async {
    if (!mounted) return;

    final box = await Hive.openBox(OnboardingGate.boxName);
    final openCount = (box.get('app_open_count', defaultValue: 0) as int) + 1;
    await box.put('app_open_count', openCount);
    unawaited(OnboardingFunnel.splashDone());

    if (mounted) {
      Widget nextScreen = const OnboardingGate();

      // Never in the first-run flow: only once onboarding is done.
      // `splash_ad_format`: an app open ad instead of (or before) the
      // native page. Shown over the next screen, so closing it lands there.
      final rc = sl<RemoteConfigService>();
      final format = rc.splashAdFormat;
      final tryAppOpen =
          OnboardingGate.isCompleted(box) &&
          openCount >= RemoteConfigService.splashAppOpenMinOpenCount &&
          (format == 'app_open' || format == 'app_open_then_native');
      var appOpenShown = false;
      if (tryAppOpen) {
        appOpenShown = await AdsService.instance.showAppOpenAtLaunch(
          RemoteConfigService.splashAppOpenWait,
        );
        if (!mounted) return;
      }

      // After the splash (`inter_splash_on_off`): a full screen native on the
      // very first launch, before onboarding; the interstitial on every
      // later one, but not right after an app open ad. The even ones add a
      // full screen native behind it (AdPolicy.nativeFollowsSplash).
      final firstLaunch = openCount == 1;
      if (firstLaunch) nextScreen = await _withFirstOpenNative(nextScreen);
      if (!mounted) return;
      var interShown = false;
      if (!firstLaunch && !appOpenShown && format != 'app_open') {
        final withNative =
            OnboardingGate.isCompleted(box) &&
            AdPolicy.nativeFollowsSplash(openCount) &&
            AdsService.instance.nativeAfterSplashEnabled;
        final waiting = Stopwatch()..start();
        interShown = await AdsService.instance.showSplashInter(
          RemoteConfigService.interSplashWait,
        );
        if (!mounted) return;
        if (withNative) {
          nextScreen = await _withSplashNative(
            nextScreen,
            interShown: interShown,
            wait: RemoteConfigService.interSplashWait - waiting.elapsed,
          );
          if (!mounted) return;
        } else if (interShown && OnboardingGate.isCompleted(box)) {
          // Home opens under it: its banner only, and the native once the
          // user has stayed on Home `homeNativeAfterInter`, as
          // after an interstitial on the way back from a tool.
          final gate = HomeNativeOverlay.interGate..holdWhileAdUp();
          final showing = AdsService.instance.fullScreenShowing;
          void onClosed() {
            if (showing.value) return;
            showing.removeListener(onClosed);
            if (gate.skipNative && !gate.waiting) _holdHomeNative();
          }

          showing.addListener(onClosed);
          onClosed();
        }
      } else {
        AdsService.instance.releaseSplashInter();
      }

      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => nextScreen,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );
            return FadeTransition(
              opacity: curved,
              child: ScaleTransition(
                scale: Tween<double>(begin: .985, end: 1).animate(curved),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 520),
        ),
      );
      // A prayer alarm opened from a notification during this launch goes on
      // top of the first screen, not under the splash's replacement.
      AlarmLaunchGate.instance.splashDone();
    }
  }

  static void _holdHomeNative() => HomeNativeOverlay.interGate.onReturn(
    interShown: true,
    hold: RemoteConfigService.homeNativeAfterInter,
  );

  /// [next] behind the full screen native of an even launch: after the
  /// interstitial now showing, or in its place when none did, waiting up to
  /// [wait]. [next] alone when there is no native to show.
  Future<Widget> _withSplashNative(
    Widget next, {
    required bool interShown,
    required Duration wait,
  }) async {
    if (!interShown) {
      final ready = await AdPreloader.instance.splashNativeReady(wait);
      final blocked = AdPolicy.instance.blockReason(
        FullscreenAd.interAfterSplash,
      );
      if (!ready || blocked != null) {
        AdEvents.opportunity(
          format: 'native',
          placement: NativeFullscreenAdPage.afterSplashPlacement,
          result: blocked == null ? 'not_loaded' : AdEvents.reasonCode(blocked),
        );
        return next;
      }
    }
    // Home opens once it is closed, with its banner only for a while.
    HomeNativeOverlay.interGate.holdWhileAdUp();
    return NativeFullscreenAdPage(
      nextScreen: next,
      buildBehind: false,
      afterSplash: true,
      onClosed: _holdHomeNative,
    );
  }

  /// [next] behind the first launch's full screen native, or [next] alone
  /// when there is none to show.
  Future<Widget> _withFirstOpenNative(Widget next) async {
    const placement = 'native_first_open';
    const kind = FullscreenAd.interAfterSplash;
    final ads = AdsService.instance;
    if (!ads.splashInterEnabled) return next;
    final type = await AdPreloader.instance.firstOpenNative(
      RemoteConfigService.interSplashWait,
    );
    // Asked after the wait: the adhan screen may have opened meanwhile.
    final blocked = AdPolicy.instance.blockReason(kind);
    AdEvents.opportunity(
      format: 'native',
      placement: placement,
      result: type == null
          ? 'not_loaded'
          : blocked == null
          ? 'shown'
          : AdEvents.reasonCode(blocked),
    );
    if (type == null || blocked != null) return next;
    return NativeFullscreenAdPage(
      nextScreen: next,
      type: type,
      countedAs: kind,
      buildBehind: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final backgroundCacheWidth =
        (mediaQuery.size.width * mediaQuery.devicePixelRatio).round();

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            SkinController.current.splashAsset,
            fit: BoxFit.cover,
            cacheWidth: backgroundCacheWidth,
            filterQuality: FilterQuality.low,
          ),
          // Overlay gradient để text rõ hơn
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.2),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
          Column(
            children: [
              Expanded(child: _buildBranding(context)),
              // Sits over the background, so when the splash banner is
              // turned off remotely it collapses without leaving a gap.
              SafeArea(
                top: false,
                child: BaseBannerAd(
                  type: ScreenAds.splash,
                  // The splash decides when to move on (its own cap is shorter
                  // than the banner's load timeout).
                  onLoaded: _onBannerShown,
                  onUnavailable: _onBannerUnavailable,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBranding(BuildContext context) {
    return RepaintBoundary(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 4),
                // The icon art is square; round it like a launcher icon.
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .28),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Image.asset(
                      'assets/images/app_icon.webp',
                      width: 108,
                      height: 108,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // QURAN - elegant / premium
                        Text(
                          'QURAN',
                          style:
                              AppTypography.displayIslamic(
                                color: Colors.white,
                                size: 44,
                              ).copyWith(
                                letterSpacing: 3.2,
                                shadows: const [
                                  Shadow(
                                    color: Color(0x40000000),
                                    offset: Offset(0, 2),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                        ),

                        const SizedBox(width: 10),

                        // PRO
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFFFFE6A1),
                                Color(0xFFE1B84E),
                                Color(0xFFC6952C),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'PRO',
                            style: AppTypography.caption(
                              context,
                              color: const Color(0xFF124D3A),
                              size: 10,
                              weight: FontWeight.w800,
                            ).copyWith(letterSpacing: 1.4, height: 1),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Ornament
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 28,
                          height: 1,
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                        const SizedBox(width: 9),
                        const Text(
                          '◆',
                          style: TextStyle(
                            color: Color(0xFFE7C568),
                            fontSize: 7,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Container(
                          width: 28,
                          height: 1,
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'PRAYER  •  QURAN  •  QIBLA',
                      style: AppTypography.caption(
                        context,
                        color: Colors.white.withValues(alpha: 0.68),
                        size: 11,
                        weight: FontWeight.w500,
                      ).copyWith(letterSpacing: 2.2),
                    ),
                  ],
                ),
                const Spacer(flex: 3),
                const SpinKitThreeBounce(color: Colors.white, size: 22.0),
                const SizedBox(height: 22),
                Text(
                  AppLocalizations.of(context).preparingYourSpiritualJourney,
                  style: AppTypography.caption(
                    context,
                    color: Colors.white.withValues(alpha: 0.56),
                    size: 12,
                    weight: FontWeight.w500,
                  ).copyWith(fontStyle: FontStyle.italic, letterSpacing: .7),
                ),
                // Ads may follow the splash: say so unless ads were removed.
                FutureBuilder<bool>(
                  future: _adsRemoved,
                  builder: (context, snapshot) {
                    if (snapshot.data != false) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        AppLocalizations.of(context).splashAdsNotice,
                        textAlign: TextAlign.center,
                        style: AppTypography.caption(
                          context,
                          color: Colors.white.withValues(alpha: 0.5),
                          size: 11,
                          weight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
