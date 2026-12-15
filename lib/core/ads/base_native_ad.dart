import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_preloader.dart';
import 'ads_service.dart';
import 'ad_shimmer.dart';
import 'ad_unit_ids.dart';
import '../../injection_container.dart';
import '../services/remote_config_service.dart';
import '../offline/offline_gate.dart';

/// How far beyond the screen a list builds its items (default 250).
/// Lists with inline natives (Quran list / surah, 99 names, Azkar) use this
/// so a native slot starts loading about half a screen before it scrolls
/// into view: it is usually ready when seen, without loading natives for
/// parts of the list the user never reaches.
const ScrollCacheExtent kListAdPrefetchExtent = ScrollCacheExtent.pixels(500);

/// Height of the natives among list items (layout_native_template_small.xml):
/// its 128 picture plus the padding.
const double kListNativeHeight = 144;

class BaseNativeAd extends StatefulWidget {
  const BaseNativeAd({
    super.key,
    required this.type,
    required this.height,
    this.margin,
    this.decoration,
    this.showPlaceholder = true,
    this.onLoaded,
    this.onUnavailable,
    this.darkShimmer = false,
    this.retries = 0,
  });

  final ScreenAds type;
  final double height;
  final EdgeInsetsGeometry? margin;
  final BoxDecoration? decoration;
  final bool showPlaceholder;
  final VoidCallback? onLoaded;
  final VoidCallback? onUnavailable;

  /// Use the shimmer made for dark, translucent cards.
  final bool darkShimmer;

  /// Fresh requests sent after a failed one (the preloaded request
  /// included), when the failure may be one bad response ("Internal error");
  /// never after a no fill ([adRetryIsPointless]). 0 keeps the slot empty at
  /// once, for screens with a fixed request budget (language).
  final int retries;

  @override
  State<BaseNativeAd> createState() => _BaseNativeAdState();
}

class _BaseNativeAdState extends State<BaseNativeAd>
    with AutomaticKeepAliveClientMixin {
  /// The ad shows the moment it loads (it used to sit behind 2 s of
  /// shimmer even when it came back in a fraction of that); this only
  /// stops a near-instant load from flashing the shimmer for one frame.
  static const _minimumShimmerDuration = Duration(milliseconds: 150);

  NativeAd? _nativeAd;
  Timer? _minimumShimmerTimer;
  int _loadToken = 0;
  bool _canShowAd = false;
  bool _hideAdSlot = false;
  bool _notifiedUnavailable = false;
  bool _loadCompleted = false;
  bool _loadFailed = false;
  int _retriesLeft = 0;

  /// In a lazy list (Quran list / detail, 99 names) a slot scrolled off
  /// screen used to be disposed with its ad, and scrolling back sent a new
  /// request: requests went up, show and match rate down. A slot with an
  /// ad now stays alive; empty or failed slots are still let go.
  @override
  bool get wantKeepAlive => _nativeAd != null && !_hideAdSlot;

  @override
  void initState() {
    super.initState();
    _retriesLeft = widget.retries;
    unawaited(_load());
  }

  @override
  void didUpdateWidget(covariant BaseNativeAd oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.type != widget.type) {
      _disposeAd();
      _retriesLeft = widget.retries;
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final token = ++_loadToken;
    final adUnitId = widget.type.nativeAdUnitId;
    // Bought (no ads) or offline: no request at all; the slot collapses
    // like a disabled one.
    if (adUnitId.isEmpty ||
        !AdsService.instance.enabled ||
        !OfflineGate.instance.online.value ||
        !sl<RemoteConfigService>().isNativeAdEnabled(widget.type)) {
      debugPrint(
        '[Ads] Native skipped: type=${widget.type.name}, '
        'unit=${adUnitId.isNotEmpty}, ads=${AdsService.instance.enabled}, '
        'online=${OfflineGate.instance.online.value}, '
        'remote=${sl<RemoteConfigService>().isNativeAdEnabled(widget.type)}',
      );
      _loadCompleted = true;
      _loadFailed = true;
      if (mounted) {
        setState(() => _hideAdSlot = true);
      } else {
        _hideAdSlot = true;
      }
      _notifyUnavailable();
      return;
    }

    final preloaded = AdPreloader.instance.takeNative(widget.type);
    final readyAd = preloaded?.readyAd;
    if (readyAd != null) {
      // Loaded while the app was starting: show it at once, no shimmer.
      debugPrint('[Ads] Using preloaded native: ${widget.type.name}');
      setState(() {
        _nativeAd = readyAd;
        _canShowAd = true;
        _hideAdSlot = false;
        _notifiedUnavailable = false;
        _loadCompleted = true;
        _loadFailed = false;
      });
      // Callers may setState in onLoaded; this can run inside initState.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && token == _loadToken) widget.onLoaded?.call();
      });
      return;
    }

    setState(() {
      _canShowAd = false;
      _hideAdSlot = false;
      _notifiedUnavailable = false;
      _loadCompleted = false;
      _loadFailed = false;
    });
    _startMinimumShimmerTimer(token);

    if (preloaded != null) {
      // Still in flight from app start: wait for it instead of a 2nd request.
      debugPrint('[Ads] Waiting for preloaded native: ${widget.type.name}');
      final ad = await preloaded.result;
      if (ad != null) {
        _onAdLoaded(ad, token);
        return;
      }
      if (!mounted || token != _loadToken) return;
      final code = preloaded.errorCode;
      if (_retriesLeft <= 0 || (code != null && adRetryIsPointless(code))) {
        _onAdFailed(token);
        return;
      }
      _retriesLeft--;
      debugPrint(
        '[Ads] Preloaded native failed, requesting again: '
        '${widget.type.name}',
      );
    }

    _request(token, adUnitId);
  }

  void _request(int token, String adUnitId) {
    debugPrint(
      '[Ads] Loading native: type=${widget.type.name}, '
      'unit=$adUnitId, factory=${widget.type.nativeFactory.id}',
    );

    final ad = buildNativeAd(
      widget.type,
      NativeAdListener(
        onAdLoaded: (ad) => _onAdLoaded(ad as NativeAd, token),
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          debugPrint(
            '[Ads] Native failed: type=${widget.type.name}, '
            'unit=$adUnitId, code=${error.code}, '
            'domain=${error.domain}, message=${error.message}',
          );
          if (mounted &&
              token == _loadToken &&
              _retriesLeft > 0 &&
              !adRetryIsPointless(error.code)) {
            _retriesLeft--;
            // A short pause: an immediate retry often gets the same answer.
            Timer(const Duration(seconds: 1), () {
              if (mounted && token == _loadToken) _request(token, adUnitId);
            });
            return;
          }
          _onAdFailed(token);
        },
      ),
    );

    // load() can throw (PlatformException "No NativeAd…", Crashlytics 1.1.8)
    // instead of calling onAdFailedToLoad: treat it as a failed load.
    ad.load().catchError((Object e) {
      debugPrint('[Ads] Native load threw: type=${widget.type.name}, $e');
      ad.dispose();
      if (mounted && token == _loadToken) _onAdFailed(token);
    });
  }

  void _onAdLoaded(NativeAd ad, int token) {
    if (!mounted || token != _loadToken || _hideAdSlot) {
      ad.dispose();
      return;
    }
    setState(() {
      _nativeAd?.dispose();
      _nativeAd = ad;
      _loadCompleted = true;
      if (_minimumShimmerTimer?.isActive != true) {
        _canShowAd = true;
      }
    });
    if (_canShowAd) {
      widget.onLoaded?.call();
    }
  }

  void _onAdFailed(int token) {
    if (token != _loadToken || !mounted) return;
    setState(() {
      _loadCompleted = true;
      _loadFailed = true;
      if (_minimumShimmerTimer?.isActive != true) {
        _hideAdSlot = true;
      }
    });
    if (_hideAdSlot) {
      _notifyUnavailable();
    }
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    updateKeepAlive();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (_hideAdSlot || !AdsService.instance.enabled) {
      return const SizedBox.shrink();
    }

    final ad = _nativeAd;
    if ((ad == null || !_canShowAd) && !widget.showPlaceholder) {
      return const SizedBox.shrink();
    }

    final borderRadius = widget.decoration?.borderRadius;
    final resolvedBorderRadius = borderRadius is BorderRadius
        ? borderRadius
        : null;

    return Container(
      height: widget.height,
      margin: widget.margin,
      decoration:
          widget.decoration ?? const BoxDecoration(color: kAdBackground),
      clipBehavior: widget.decoration == null ? Clip.none : Clip.antiAlias,
      child: ad == null || !_canShowAd
          ? _shimmer(resolvedBorderRadius)
          // This template is see-through: the shimmer would show behind the ad.
          : widget.type.nativeFactory == NativeAdFactoryId.language
          ? AdWidget(ad: ad)
          : _AdOverShimmer(ad: ad, shimmer: _shimmer(resolvedBorderRadius)),
    );
  }

  Widget _shimmer(BorderRadius? resolvedBorderRadius) => AdShimmer(
    height: widget.height,
    backgroundColor: widget.decoration?.color ?? kAdBackground,
    borderRadius: resolvedBorderRadius,
    layout: switch (widget.type.nativeFactory) {
      NativeAdFactoryId.high => AdShimmerLayout.high,
      NativeAdFactoryId.small => AdShimmerLayout.small,
      NativeAdFactoryId.row => AdShimmerLayout.row,
      NativeAdFactoryId.language => AdShimmerLayout.language,
      NativeAdFactoryId.fullscreen => AdShimmerLayout.fullscreen,
    },
    headerEndInset: widget.type.hasCollapseButton
        ? HomeNativeOverlayLayout.headerEndInset
        : 0,
    dark: widget.darkShimmer,
  );

  void _disposeAd() {
    _minimumShimmerTimer?.cancel();
    _nativeAd?.dispose();
    _nativeAd = null;
    _canShowAd = false;
    _hideAdSlot = false;
    _loadCompleted = false;
    _loadFailed = false;
  }

  void _startMinimumShimmerTimer(int token) {
    _minimumShimmerTimer?.cancel();
    _minimumShimmerTimer = Timer(_minimumShimmerDuration, () {
      if (!mounted || token != _loadToken) return;
      setState(() {
        if (_nativeAd != null) {
          _canShowAd = true;
        } else if (_loadCompleted || _loadFailed) {
          _hideAdSlot = true;
        }
      });
      if (_canShowAd) {
        widget.onLoaded?.call();
      }
      if (_hideAdSlot) {
        _notifyUnavailable();
      }
    });
  }

  void _notifyUnavailable() {
    if (_notifiedUnavailable) return;
    _notifiedUnavailable = true;
    widget.onUnavailable?.call();
  }

  @override
  void dispose() {
    _disposeAd();
    super.dispose();
  }
}

/// The ad over its shimmer: the platform view takes a moment to draw (more on
/// a slow phone, while the screen is still opening), and until then the card
/// was an empty grey box. The shimmer goes once the ad has had time to cover
/// it.
class _AdOverShimmer extends StatefulWidget {
  const _AdOverShimmer({required this.ad, required this.shimmer});

  final NativeAd ad;
  final Widget shimmer;

  @override
  State<_AdOverShimmer> createState() => _AdOverShimmerState();
}

class _AdOverShimmerState extends State<_AdOverShimmer> {
  static const _drawTime = Duration(seconds: 8);

  late final Timer _timer = Timer(_drawTime, () {
    if (mounted) setState(() => _drawn = true);
  });
  bool _drawn = false;

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      if (!_drawn) widget.shimmer,
      AdWidget(key: const ValueKey('ad'), ad: widget.ad),
    ],
  );
}
