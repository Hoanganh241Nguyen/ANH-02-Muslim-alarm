import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../navigation/app_route_observer.dart';
import 'ad_preloader.dart';
import 'ad_shimmer.dart';
import 'ad_unit_ids.dart';
import 'ads_service.dart';
import 'base_banner_ad.dart';
import 'base_native_ad.dart';
import 'home_native_overlay.dart' show HomeNativeStatus;

/// The Home ad layout for the screens people open around a prayer (Qibla,
/// Tasbih, prayer tracker, Qada, prayer guide): a large native pinned to the bottom on top of
/// the page with a collapse button, and the bottom banner once the native is
/// closed, failed or off, so the two never stack.
///
/// Like Home, the ads reload each time the user comes back to the screen
/// from another page, and after the user collapses the native it stays away
/// for [minGapAfterClose] (the banner shows meanwhile, then a fresh native).
/// For a type with [ScreenAds.nativeOncePerVisit] (Qibla) the native loads
/// once on opening and never again during the visit; only the banner
/// reloads on returning.
///
/// Wraps the page's own Scaffold; the page keeps its content clear of the
/// native through the bottom MediaQuery padding (SafeArea / scroll padding).
class PrayerScreenAds extends StatefulWidget {
  const PrayerScreenAds({
    super.key,
    required this.nativeType,
    required this.bannerType,
    required this.child,
  });

  final ScreenAds nativeType;
  final ScreenAds bannerType;
  final Widget child;

  static const Duration minGapAfterClose = Duration(seconds: 50);
  static const double _adHeight = 300;
  static const double _bottomGap = 8;
  static const double _reservedHeight = _adHeight + _bottomGap + 8;
  static const Duration _loadTimeout = Duration(seconds: 12);

  /// When the user last collapsed each screen's native.
  static final Map<ScreenAds, DateTime> _lastClosedByUser = {};

  @override
  State<PrayerScreenAds> createState() => _PrayerScreenAdsState();
}

class _PrayerScreenAdsState extends State<PrayerScreenAds> with RouteAware {
  HomeNativeStatus _status = HomeNativeStatus.pending;

  /// Bumped on each return to this screen: the native and banner are rebuilt
  /// with it as their key, so both load a fresh ad.
  int _round = 0;

  /// The banner's own round: with nativeOncePerVisit only it is bumped on
  /// return, so the banner reloads and the native stays as it is.
  int _bannerRound = 0;

  bool get _once => widget.nativeType.nativeOncePerVisit;
  Timer? _timeout;
  Timer? _gapTimer;
  PageRoute<dynamic>? _route;

  bool get _nativeOn =>
      AdsService.instance.enabled &&
      widget.nativeType.nativeAdUnitId.isNotEmpty;

  Duration _gapLeft() {
    final closed = PrayerScreenAds._lastClosedByUser[widget.nativeType];
    if (closed == null) return Duration.zero;
    final left =
        PrayerScreenAds.minGapAfterClose - DateTime.now().difference(closed);
    return left.isNegative ? Duration.zero : left;
  }

  @override
  void initState() {
    super.initState();
    _startRound();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute && route != _route) {
      if (_route != null) appRouteObserver.unsubscribe(this);
      _route = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    _timeout?.cancel();
    _gapTimer?.cancel();
    super.dispose();
  }

  /// Leaving for another page: have the next native loading already.
  @override
  void didPushNext() {
    if (_nativeOn && !_once) {
      unawaited(AdPreloader.instance.preloadNative(widget.nativeType));
    }
  }

  /// Back on this screen: fresh native and banner.
  @override
  void didPopNext() {
    if (!mounted) return;
    if (_once) {
      setState(() => _bannerRound++);
      return;
    }
    setState(() {
      _bannerRound++;
      _round++;
      _startRound();
    });
  }

  /// Decides whether this round starts with the native (pending) or the
  /// banner (done), and arms the timers.
  void _startRound() {
    _timeout?.cancel();
    _gapTimer?.cancel();
    if (!_nativeOn) {
      _status = HomeNativeStatus.done;
      return;
    }
    final left = _gapLeft();
    if (left > Duration.zero) {
      _status = HomeNativeStatus.done;
      // Once per visit: no fresh native later in this visit.
      if (!_once) _gapTimer = Timer(left, _showAfterGap);
      return;
    }
    _status = HomeNativeStatus.pending;
    _armLoadTimeout();
  }

  void _showAfterGap() {
    // Another page is on top: the return rebuilds the ads anyway.
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    setState(() {
      _status = HomeNativeStatus.pending;
      _round++;
    });
    _armLoadTimeout();
  }

  void _armLoadTimeout() {
    _timeout = Timer(PrayerScreenAds._loadTimeout, () {
      if (_status == HomeNativeStatus.pending) _close();
    });
  }

  void _close({bool byUser = false}) {
    _timeout?.cancel();
    if (byUser) {
      PrayerScreenAds._lastClosedByUser[widget.nativeType] = DateTime.now();
    }
    if (mounted && _status != HomeNativeStatus.done) {
      setState(() => _status = HomeNativeStatus.done);
    }
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final showing = _status == HomeNativeStatus.showing;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // While the native (or its shimmer) shows, the page keeps its
          // content clear of it.
          Positioned.fill(
            child: MediaQuery(
              data: media.copyWith(
                padding: media.padding.copyWith(
                  bottom:
                      media.padding.bottom +
                      (_status != HomeNativeStatus.done
                          ? PrayerScreenAds._reservedHeight
                          : 0),
                ),
              ),
              child: widget.child,
            ),
          ),
          if (_status != HomeNativeStatus.done)
            Positioned.fill(
              key: ValueKey('native-$_round'),
              child: _overlay(context, showing),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: _status == HomeNativeStatus.done
            ? BaseBannerAd(
                key: ValueKey('banner-$_round-$_bannerRound'),
                type: widget.bannerType,
              )
            : const SizedBox.shrink(),
      ),
    );
  }

  Widget _overlay(BuildContext context, bool showing) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.fromLTRB(12, 0, 12, PrayerScreenAds._bottomGap),
        child: DecoratedBox(
          // Shimmer while loading, then the ad, in the same card.
          decoration: BoxDecoration(
            color: kAdBackground,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x59000000),
                blurRadius: 18,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Stack(
            children: [
              BaseNativeAd(
                type: widget.nativeType,
                height: PrayerScreenAds._adHeight,
                decoration: BoxDecoration(
                  color: kAdBackground,
                  borderRadius: BorderRadius.circular(18),
                ),
                // One bad response would otherwise leave only the banner.
                retries: 2,
                onLoaded: () {
                  _timeout?.cancel();
                  if (mounted) {
                    setState(() => _status = HomeNativeStatus.showing);
                  }
                },
                onUnavailable: _close,
              ),
              // Level with the headline, in the room the template keeps at
              // the end of its header row (headerEndInsetDp), as on Home.
              if (showing)
                Positioned(
                  top: HomeNativeOverlayLayout.buttonTop,
                  right: HomeNativeOverlayLayout.buttonRight,
                  child: Semantics(
                    button: true,
                    label: MaterialLocalizations.of(context).closeButtonTooltip,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => _close(byUser: true),
                      child: Container(
                        width: HomeNativeOverlayLayout.buttonSize,
                        height: HomeNativeOverlayLayout.buttonSize,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0x33111827)),
                        ),
                        child: const Icon(
                          AppIcons.expandMore,
                          color: Color(0xFF374151),
                          size: 20,
                        ),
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
