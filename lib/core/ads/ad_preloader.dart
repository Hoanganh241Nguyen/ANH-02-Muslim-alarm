import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'ad_unit_ids.dart';
import 'ads_service.dart';
import '../../injection_container.dart';
import '../services/remote_config_service.dart';

/// An ad requested ahead of the screen that shows it. [result] completes
/// with the loaded ad, or null when the request failed.
class PreloadedAd<T extends Ad> {
  PreloadedAd._();

  final Completer<T?> _completer = Completer<T?>();
  DateTime? _loadedAt;
  T? _ad;

  /// Forwarded from the ad's own listener to whichever widget took it.
  VoidCallback? onClicked;

  Future<T?> get result => _completer.future;

  /// The ad when it has already loaded, so a widget can show it at once.
  T? get readyAd => _ad;

  void _complete(T? ad) {
    if (_completer.isCompleted) {
      ad?.dispose();
      return;
    }
    _ad = ad;
    _loadedAt = ad == null ? null : DateTime.now();
    _completer.complete(ad);
  }

  // Google drops impressions for ads shown more than an hour after loading.
  bool get _isExpired =>
      _loadedAt != null &&
      DateTime.now().difference(_loadedAt!) > const Duration(minutes: 55);

  void _dispose() {
    _ad?.dispose();
    _ad = null;
    if (!_completer.isCompleted) _completer.complete(null);
  }
}

/// Starts native and banner requests as soon as the ads SDK is up, which is
/// while the native MainActivity is still showing its launch screen, so the
/// first screens of the app find their ads already loaded.
///
/// Each preloaded ad is handed to exactly one widget ([takeNative] /
/// [takeBanner]); a widget that finds nothing loads its own ad as before.
class AdPreloader {
  AdPreloader._();

  static final AdPreloader instance = AdPreloader._();

  final Map<ScreenAds, PreloadedAd<NativeAd>> _natives = {};
  final Map<ScreenAds, PreloadedAd<BannerAd>> _banners = {};

  /// Preloads the ads of the screens that open right after launch.
  Future<void> preloadStartupAds() async {
    unawaited(preloadBanner(ScreenAds.splash));

    final box = await Hive.openBox('onboarding_box');
    // Same rule as SplashPage: the full screen native follows the splash from
    // the 4th launch on (the splash counts this launch once it finishes).
    final openCount = (box.get('app_open_count', defaultValue: 0) as int) + 1;
    if (openCount >= 4 && AdsService.instance.interstitialSplashEnabled) {
      unawaited(preloadNative(ScreenAds.nativeFullscreen));
    }

    final onboardingDone = box.get('completed', defaultValue: false) == true;
    if (onboardingDone) {
      unawaited(preloadBanner(ScreenAds.home));
    } else {
      unawaited(preloadNative(ScreenAds.language1));
      unawaited(preloadNative(ScreenAds.language2));
    }
  }

  Future<void> preloadNative(ScreenAds type) async {
    final existing = _natives[type];
    if (existing != null && !existing._isExpired) return;
    existing?._dispose();

    final adUnitId = type.nativeAdUnitId;
    if (adUnitId.isEmpty ||
        !sl<RemoteConfigService>().isNativeAdEnabled(type)) {
      _natives.remove(type);
      return;
    }

    final pending = PreloadedAd<NativeAd>._();
    _natives[type] = pending;
    debugPrint('[Ads] Preloading native: type=${type.name}, unit=$adUnitId');
    final ad = buildNativeAd(
      type,
      NativeAdListener(
        onAdLoaded: (ad) {
          debugPrint('[Ads] Preloaded native: ${type.name}');
          pending._complete(ad as NativeAd);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          debugPrint(
            '[Ads] Preload native failed: type=${type.name}, '
            'code=${error.code}, message=${error.message}',
          );
          pending._complete(null);
          if (identical(_natives[type], pending)) _natives.remove(type);
        },
        onAdClicked: (_) => pending.onClicked?.call(),
      ),
    );
    await ad.load();
  }

  Future<void> preloadBanner(ScreenAds type) async {
    if (_banners.containsKey(type)) return;

    final adUnitId = type.bannerAdUnitId;
    if (adUnitId.isEmpty ||
        !sl<RemoteConfigService>().isBannerAdEnabled(type)) {
      return;
    }

    final pending = PreloadedAd<BannerAd>._();
    _banners[type] = pending;
    final size = await adaptiveBannerSize(large: type.usesLargeBanner);
    debugPrint(
      '[Ads] Preloading banner: type=${type.name}, unit=$adUnitId, '
      'size=${size.width}x${size.height}',
    );
    final ad = BannerAd(
      size: size,
      adUnitId: adUnitId,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('[Ads] Preloaded banner: ${type.name}');
          pending._complete(ad as BannerAd);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          debugPrint(
            '[Ads] Preload banner failed: type=${type.name}, '
            'code=${error.code}, message=${error.message}',
          );
          pending._complete(null);
          if (identical(_banners[type], pending)) _banners.remove(type);
        },
        onAdClicked: (_) => pending.onClicked?.call(),
      ),
    );
    await ad.load();
  }

  /// Hands over the preloaded native ad for [type], loaded or still loading.
  /// Returns null when there is none, or when it went stale.
  PreloadedAd<NativeAd>? takeNative(ScreenAds type) {
    final pending = _natives.remove(type);
    if (pending == null) return null;
    if (pending._isExpired) {
      pending._dispose();
      return null;
    }
    return pending;
  }

  PreloadedAd<BannerAd>? takeBanner(ScreenAds type) => _banners.remove(type);
}

/// Shared by [AdPreloader] and BaseNativeAd so a preloaded ad renders exactly
/// like one the widget requested itself.
NativeAd buildNativeAd(ScreenAds type, NativeAdListener listener) {
  return NativeAd(
    adUnitId: type.nativeAdUnitId,
    factoryId: type.nativeFactory.id,
    request: const AdRequest(),
    listener: listener,
    nativeAdOptions: NativeAdOptions(
      mediaAspectRatio: type == ScreenAds.nativeFullscreen
          ? MediaAspectRatio.portrait
          : null,
      videoOptions: VideoOptions(
        startMuted: true,
        customControlsRequested: false,
      ),
    ),
  );
}

/// The size BaseBannerAd uses for adaptive banners; pass
/// [ScreenAds.usesLargeBanner] as [large]. The small variant is the standard
/// 320x50 banner (the plain anchored adaptive size is deprecated).
Future<AdSize> adaptiveBannerSize({required bool large}) async {
  if (!large) return AdSize.banner;
  final width = MediaQueryData.fromView(
    WidgetsBinding.instance.platformDispatcher.views.first,
  ).size.width.truncate();
  return await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width) ??
      AdSize.banner;
}
