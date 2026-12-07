import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_preloader.dart';
import 'ads_service.dart';
import 'ad_shimmer.dart';
import 'ad_revenue_logger.dart';
import 'ad_unit_ids.dart';
import '../../injection_container.dart';
import '../services/remote_config_service.dart';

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
  });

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

  BannerAd? _bannerAd;
  Timer? _minimumShimmerTimer;
  Timer? _loadTimeoutTimer;
  int _loadToken = 0;
  bool _isLoading = false;
  bool _reloadOnResume = false;
  bool _canShowAd = false;
  bool _hideAdSlot = false;
  bool _notifiedLoaded = false;
  bool _notifiedUnavailable = false;
  // Height of the banner being loaded, so the shimmer does not jump.
  double? _expectedHeight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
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
    if (state == AppLifecycleState.resumed && _reloadOnResume) {
      _reloadOnResume = false;
      _disposeBanner();
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    if (_isLoading) return;
    final token = ++_loadToken;
    final adUnitId = widget.type.bannerAdUnitId;
    if (adUnitId.isEmpty ||
        !sl<RemoteConfigService>().isBannerAdEnabled(widget.type)) {
      debugPrint('[Ads] Banner skipped: ${widget.type.name}');
      if (mounted) {
        setState(() => _hideAdSlot = true);
      } else {
        _hideAdSlot = true;
      }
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

    final extras = widget.collapsibleDirection == null
        ? null
        : {'collapsible': widget.collapsibleDirection!.name};

    final ad = BannerAd(
      size: size,
      adUnitId: adUnitId,
      request: AdRequest(extras: extras),
      listener: BannerAdListener(
        onAdLoaded: (ad) => _onAdLoaded(ad as BannerAd, token),
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          if (token != _loadToken) return;
          debugPrint(
            '[Ads] Banner failed: type=${widget.type.name}, '
            'unit=$adUnitId, code=${error.code}, '
            'domain=${error.domain}, message=${error.message}',
          );
          _onAdFailed(token);
        },
        onAdClicked: (_) {
          _reloadOnResume = true;
        },
        onPaidEvent: AdRevenueLogger.callback(
          format: 'banner',
          placement: 'banner_${widget.type.name}',
        ),
      ),
    );

    await ad.load();
  }

  void _onAdLoaded(BannerAd ad, int token) {
    if (!mounted || token != _loadToken || _hideAdSlot) {
      ad.dispose();
      return;
    }
    debugPrint('[Ads] Banner loaded: ${widget.type.name}');
    setState(() {
      _bannerAd?.dispose();
      _bannerAd = ad;
      _isLoading = false;
      // Past the minimum shimmer already: show it right away.
      if (_minimumShimmerTimer?.isActive != true) _canShowAd = true;
    });
    if (_canShowAd) _notifyLoaded();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _bannerAd;
    if (_hideAdSlot || !AdsService.instance.enabled) {
      return const SizedBox.shrink();
    }
    final background = widget.backgroundColor ?? kAdBackground;
    if (ad == null || !_canShowAd) {
      return AdShimmer(
        height: _expectedHeight ?? AdSize.banner.height.toDouble(),
        backgroundColor: background,
        layout: AdShimmerLayout.banner,
      );
    }

    // Full-width strip, so a fixed-size banner sits centered like the
    // shimmer before it.
    return ColoredBox(
      color: background,
      child: SizedBox(
        width: double.infinity,
        height: ad.size.height.toDouble(),
        child: Center(
          child: SizedBox(
            width: ad.size.width.toDouble(),
            height: ad.size.height.toDouble(),
            child: AdWidget(ad: ad),
          ),
        ),
      ),
    );
  }

  void _disposeBanner() {
    _minimumShimmerTimer?.cancel();
    _loadTimeoutTimer?.cancel();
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
    _disposeBanner();
    super.dispose();
  }
}
