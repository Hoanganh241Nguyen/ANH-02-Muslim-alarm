import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_preloader.dart';
import 'ads_service.dart';
import 'ad_shimmer.dart';
import 'ad_events.dart';
import 'ad_revenue_logger.dart';
import 'ad_unit_ids.dart';
import '../../injection_container.dart';
import '../constants/app_colors.dart';
import '../services/remote_config_service.dart';
import '../offline/offline_gate.dart';

enum CollapsibleDirection { top, bottom }

class BaseBannerAd extends StatefulWidget {
  const BaseBannerAd({
    super.key,
    required this.type,
    this.collapsibleDirection,
    this.backgroundColor,
    this.useAdaptiveSize = true,
    this.loadTimeout = const Duration(seconds: 15),
    this.onLoaded,
    this.onUnavailable,
    this.refreshEvery,
  });

  /// How long a banner stays before the next one slides in. Google recommends
  /// a minute or more: its tests found that refreshing faster hurts the fill
  /// rate (docs/ads_plan.md, 2026-12-14).
  static const Duration refreshInterval = Duration(seconds: 60);

  final ScreenAds type;
  final CollapsibleDirection? collapsibleDirection;

  /// Strip behind the banner and its shimmer; the skin's surface when null,
  /// so an empty slot never shows as a white band on the dark app.
  final Color? backgroundColor;
  final bool useAdaptiveSize;

  /// How long to wait for an ad before the slot collapses for good, so a
  /// request that never answers does not leave a placeholder forever. When
  /// null the shimmer stays until the request finishes.
  final Duration? loadTimeout;

  /// Slides a new banner in this often while the slot is in view; null leaves
  /// it to the ad unit's own automatic refresh. With both on, whichever comes
  /// first restarts the wait, so the two never add up. The slot then also
  /// looks after itself when the user comes back to its page: no new key, no
  /// request for a banner shown less than this long ago.
  final Duration? refreshEvery;

  /// Called once the banner is on screen.
  final VoidCallback? onLoaded;

  /// Called when the slot collapses: turned off, failed or timed out.
  final VoidCallback? onUnavailable;

  @override
  State<BaseBannerAd> createState() => _BaseBannerAdState();
}

class _BaseBannerAdState extends State<BaseBannerAd>
    with WidgetsBindingObserver {
  /// Shown the moment it loads (it used to wait out 2 s of shimmer); this
  /// only avoids a one-frame shimmer flash.
  static const _minimumShimmerDuration = Duration(milliseconds: 150);

  static const _slideDuration = Duration(milliseconds: 350);

  BannerAd? _bannerAd;
  Timer? _minimumShimmerTimer;
  Timer? _loadTimeoutTimer;
  int _loadToken = 0;
  bool _isLoading = false;
  bool _reloadOnResume = false;

  /// When the app went to the background, to reload a banner left there
  /// long enough that Android may have killed its WebView (it then shows
  /// as a blank white box).
  DateTime? _pausedAt;
  static const _staleAfter = Duration(seconds: 30);
  bool _canShowAd = false;
  bool _hideAdSlot = false;
  bool _notifiedLoaded = false;
  bool _notifiedUnavailable = false;
  // Height of the banner being loaded, so the shimmer does not jump.
  double? _expectedHeight;

  /// The banner went on screen while a full-screen ad (or the background)
  /// covered the app. Its WebView then often never draws: the slot shows
  /// only the "Test Ad" / AdChoices overlay on an empty strip. Such a banner
  /// is replaced by a fresh one once the app is uncovered.
  bool _shownWhileCovered = false;

  bool get _covered {
    final state = WidgetsBinding.instance.lifecycleState;
    return AdsService.instance.fullScreenShowing.value ||
        (state != null && state != AppLifecycleState.resumed);
  }

  void _markIfCovered() {
    if (_bannerAd != null && _canShowAd && _covered) {
      debugPrint('[Ads] Banner shown while covered: ${widget.type.name}');
      _shownWhileCovered = true;
    }
  }

  void _onFullScreenChanged() {
    if (!AdsService.instance.fullScreenShowing.value) _refreshIfDrawnCovered();
  }

  void _refreshIfDrawnCovered() {
    if (!mounted || _covered) return;
    if (!_shownWhileCovered) {
      if (!_hideAdSlot) unawaited(_refreshIfDue());
      return;
    }
    _shownWhileCovered = false;
    debugPrint('[Ads] Banner reloaded after cover: ${widget.type.name}');
    _disposeBanner();
    unawaited(_load());
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AdsService.instance.fullScreenShowing.addListener(_onFullScreenChanged);
    unawaited(_load());
  }

  @override
  void didUpdateWidget(covariant BaseBannerAd oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.type != widget.type ||
        oldWidget.collapsibleDirection != widget.collapsibleDirection ||
        oldWidget.useAdaptiveSize != widget.useAdaptiveSize) {
      _disposeBanner();
      unawaited(_load());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _pausedAt ??= DateTime.now();
      return;
    }
    if (state != AppLifecycleState.resumed) return;
    final pausedAt = _pausedAt;
    _pausedAt = null;
    final stale =
        pausedAt != null &&
        _bannerAd != null &&
        DateTime.now().difference(pausedAt) >= _staleAfter;
    if (_reloadOnResume || stale) {
      _reloadOnResume = false;
      _shownWhileCovered = false;
      _disposeBanner();
      unawaited(_load());
      return;
    }
    _refreshIfDrawnCovered();
  }

  Future<void> _load() async {
    if (_isLoading) return;
    final token = ++_loadToken;
    final adUnitId = widget.type.bannerAdUnitId;
    // Bought (no ads) or offline: no request at all; the slot collapses
    // like a disabled one.
    if (adUnitId.isEmpty ||
        !AdsService.instance.enabled ||
        !OfflineGate.instance.online.value ||
        !sl<RemoteConfigService>().isBannerAdEnabled(widget.type)) {
      debugPrint('[Ads] Banner skipped: ${widget.type.name}');
      if (mounted) {
        setState(() => _hideAdSlot = true);
      } else {
        _hideAdSlot = true;
      }
      _armRefresh();
      _notifyUnavailable();
      return;
    }

    // Preloads are plain adaptive banners, so only those slots can use one.
    final preloaded =
        widget.collapsibleDirection == null && widget.useAdaptiveSize
        ? AdPreloader.instance.takeBanner(widget.type)
        : null;
    preloaded?.onClicked = () => _reloadOnResume = true;
    final readyAd = preloaded?.readyAd;
    if (readyAd != null) {
      debugPrint('[Ads] Using preloaded banner: ${widget.type.name}');
      setState(() {
        _bannerAd = readyAd;
        _canShowAd = true;
        _hideAdSlot = false;
      });
      _markIfCovered();
      _armRefresh();
      _notifyLoaded();
      return;
    }

    _isLoading = true;
    _canShowAd = false;
    _hideAdSlot = false;
    _startTimers(token);

    if (preloaded != null) {
      debugPrint('[Ads] Waiting for preloaded banner: ${widget.type.name}');
      unawaited(
        adaptiveBannerSize(large: widget.type.usesLargeBanner).then((size) {
          if (mounted && token == _loadToken) {
            setState(() => _expectedHeight = size.height.toDouble());
          }
        }),
      );
      final ad = await preloaded.result;
      if (ad != null) {
        _onAdLoaded(ad, token);
      } else {
        _onAdFailed(token);
      }
      return;
    }

    final size = widget.useAdaptiveSize
        ? await adaptiveBannerSize(large: widget.type.usesLargeBanner)
        : AdSize.banner;
    if (!mounted || token != _loadToken || _hideAdSlot) return;
    setState(() => _expectedHeight = size.height.toDouble());

    debugPrint(
      '[Ads] Loading banner: type=${widget.type.name}, '
      'unit=$adUnitId, size=${size.width}x${size.height}',
    );

    await _request(
      size,
      onLoaded: (ad) => _onAdLoaded(ad, token),
      onFailed: () => _onAdFailed(token),
    );
  }

  /// Sends one banner request; exactly one of the callbacks answers it.
  ///
  /// AdMob's automatic refresh (a setting of the ad unit) reports on the same
  /// ad again, long after: "loaded" for the new creative it already shows, or
  /// "failed" when it found none and keeps the old one. Both used to dispose
  /// the banner on screen.
  Future<void> _request(
    AdSize size, {
    required void Function(BannerAd ad) onLoaded,
    required VoidCallback onFailed,
  }) async {
    final extras = widget.collapsibleDirection == null
        ? null
        : {'collapsible': widget.collapsibleDirection!.name};
    var answered = false;

    final ad = BannerAd(
      size: size,
      adUnitId: widget.type.bannerAdUnitId,
      request: AdRequest(extras: extras),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (answered) {
            debugPrint('[Ads] Banner refreshed by AdMob: ${widget.type.name}');
            // Its clock is the one that counts then, not ours.
            if (identical(ad, _bannerAd)) _armRefresh();
            return;
          }
          answered = true;
          onLoaded(ad as BannerAd);
        },
        onAdFailedToLoad: (ad, error) {
          AdEvents.loadFailed(
            format: 'banner',
            placement: 'banner_${widget.type.name}',
            error: error,
          );
          debugPrint(
            '[Ads] Banner failed: type=${widget.type.name}, '
            'unit=${widget.type.bannerAdUnitId}, code=${error.code}, '
            'domain=${error.domain}, message=${error.message}',
          );
          if (answered) return;
          answered = true;
          ad.dispose();
          onFailed();
        },
        onAdClicked: (_) {
          AdEvents.tapped(
            format: 'banner',
            placement: 'banner_${widget.type.name}',
          );
          _reloadOnResume = true;
        },
        onPaidEvent: AdRevenueLogger.callback(
          format: 'banner',
          placement: 'banner_${widget.type.name}',
        ),
      ),
    );

    try {
      await ad.load();
    } catch (e) {
      debugPrint('[Ads] Banner load threw: type=${widget.type.name}, $e');
      if (answered) return;
      answered = true;
      ad.dispose();
      onFailed();
    }
  }

  // ---------------------------------------------------------------- refresh

  Timer? _refreshTimer;
  bool _refreshDue = false;
  bool _refreshing = false;

  /// The banner sliding out, disposed once it is gone.
  BannerAd? _outgoing;
  Timer? _outgoingTimer;

  /// Whether the page with this banner is the one on top.
  bool _onTop = true;

  /// The next banner is due [BaseBannerAd.refreshEvery] from now.
  void _armRefresh() {
    _refreshTimer?.cancel();
    _refreshDue = false;
    final every = widget.refreshEvery;
    if (every == null) return;
    _refreshTimer = Timer(every, () {
      _refreshDue = true;
      // A slot left empty fills only on the next return to the page: one
      // appearing under the user's finger would shift the content.
      if (!_hideAdSlot) _refreshIfDue();
    });
  }

  /// Asks for the next banner when it is due and this one can be seen: no
  /// request under another page, behind a full screen ad or in the
  /// background. The current banner stays until the next one has loaded, and
  /// for another round when none came.
  Future<void> _refreshIfDue() async {
    if (!_refreshDue || _refreshing || _isLoading) return;
    if (!mounted || !_onTop || _covered) return;
    if (!AdsService.instance.enabled ||
        !OfflineGate.instance.online.value ||
        !sl<RemoteConfigService>().isBannerAdEnabled(widget.type)) {
      _armRefresh();
      return;
    }
    _refreshDue = false;
    _refreshing = true;
    final token = _loadToken;
    final size = widget.useAdaptiveSize
        ? await adaptiveBannerSize(large: widget.type.usesLargeBanner)
        : AdSize.banner;
    if (!mounted || token != _loadToken) return;
    debugPrint('[Ads] Refreshing banner: ${widget.type.name}');
    await _request(
      size,
      onLoaded: (ad) {
        if (!mounted || token != _loadToken) {
          ad.dispose();
          return;
        }
        _refreshing = false;
        _retire(_bannerAd);
        setState(() {
          _bannerAd = ad;
          _canShowAd = true;
          _hideAdSlot = false;
        });
        _markIfCovered();
        _armRefresh();
      },
      onFailed: () {
        if (!mounted || token != _loadToken) return;
        _refreshing = false;
        _armRefresh();
      },
    );
  }

  void _retire(BannerAd? ad) {
    _outgoingTimer?.cancel();
    _outgoing?.dispose();
    _outgoing = ad;
    if (ad == null) return;
    _outgoingTimer = Timer(_slideDuration * 2, () {
      if (!mounted) return;
      setState(() {
        _outgoing?.dispose();
        _outgoing = null;
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final onTop = ModalRoute.isCurrentOf(context) ?? true;
    final returned = onTop && !_onTop;
    _onTop = onTop;
    if (returned) unawaited(_refreshIfDue());
  }

  void _onAdLoaded(BannerAd ad, int token) {
    if (!mounted || token != _loadToken || _hideAdSlot) {
      ad.dispose();
      return;
    }
    debugPrint('[Ads] Banner loaded: ${widget.type.name}');
    setState(() {
      if (!identical(_bannerAd, ad)) _bannerAd?.dispose();
      _bannerAd = ad;
      _isLoading = false;
      // Past the minimum shimmer already: show it right away.
      if (_minimumShimmerTimer?.isActive != true) _canShowAd = true;
    });
    _armRefresh();
    _markIfCovered();
    if (_canShowAd) _notifyLoaded();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _bannerAd;
    if (_hideAdSlot || !AdsService.instance.enabled) {
      return const SizedBox.shrink();
    }
    // The skin's surface, not the light native-template grey: a light strip
    // (and a light shimmer while the request is out, up to [loadTimeout])
    // read as a white band across the dark app.
    final background = widget.backgroundColor ?? AppColors.darkSurface;
    if (ad == null || !_canShowAd) {
      final height = _expectedHeight ?? AdSize.banner.height.toDouble();
      return ColoredBox(
        color: background,
        child: AdShimmer(
          height: height,
          backgroundColor: background,
          layout: AdShimmerLayout.banner,
          dark: widget.backgroundColor == null,
        ),
      );
    }

    // Full-width strip, so a fixed-size banner sits centered like the
    // shimmer before it.
    return ColoredBox(
      color: background,
      child: SizedBox(
        width: double.infinity,
        height: ad.size.height.toDouble(),
        // The next banner pushes this one out to the left, like a slide. No
        // taps on either meanwhile, so none lands on the wrong ad.
        child: IgnorePointer(
          ignoring: _outgoing != null,
          child: ClipRect(
            child: AnimatedSwitcher(
              duration: _slideDuration,
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) => SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(child.key == ValueKey(ad) ? 1 : -1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
              child: Center(
                key: ValueKey(ad),
                child: SizedBox(
                  width: ad.size.width.toDouble(),
                  height: ad.size.height.toDouble(),
                  child: AdWidget(ad: ad),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _disposeBanner() {
    _minimumShimmerTimer?.cancel();
    _loadTimeoutTimer?.cancel();
    _refreshTimer?.cancel();
    _refreshDue = false;
    _refreshing = false;
    _retire(null);
    _bannerAd?.dispose();
    _bannerAd = null;
    _canShowAd = false;
    _hideAdSlot = false;
    _isLoading = false;
  }

  void _onAdFailed(int token) {
    if (!mounted || token != _loadToken) return;
    _isLoading = false;
    // Inside the minimum shimmer the timer collapses the slot instead.
    if (_minimumShimmerTimer?.isActive != true) {
      _collapse();
    }
  }

  void _startTimers(int token) {
    _minimumShimmerTimer?.cancel();
    _loadTimeoutTimer?.cancel();
    _minimumShimmerTimer = Timer(_minimumShimmerDuration, () {
      if (!mounted || token != _loadToken) return;
      if (_bannerAd != null) {
        setState(() => _canShowAd = true);
        _markIfCovered();
        _notifyLoaded();
      } else if (!_isLoading) {
        // The request already failed.
        _collapse();
      }
      // Still loading: keep the shimmer until it finishes.
    });
    final loadTimeout = widget.loadTimeout;
    if (loadTimeout != null) {
      _loadTimeoutTimer = Timer(loadTimeout, () {
        if (!mounted || token != _loadToken || _bannerAd != null) return;
        _collapse();
      });
    }
  }

  void _collapse() {
    setState(() {
      _hideAdSlot = true;
      _isLoading = false;
    });
    _armRefresh();
    _notifyUnavailable();
  }

  void _notifyLoaded() {
    if (_notifiedLoaded) return;
    _notifiedLoaded = true;
    // Callers may setState in onLoaded; this can run inside initState.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onLoaded?.call();
    });
  }

  void _notifyUnavailable() {
    if (_notifiedUnavailable) return;
    _notifiedUnavailable = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onUnavailable?.call();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AdsService.instance.fullScreenShowing.removeListener(_onFullScreenChanged);
    _disposeBanner();
    super.dispose();
  }
}
