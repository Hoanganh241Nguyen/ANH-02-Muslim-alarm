import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'ad_revenue_logger.dart';
import 'ad_unit_ids.dart';
import 'ads_service.dart';
import '../../injection_container.dart';
import '../services/analytics_service.dart';
import '../services/remote_config_service.dart';
import '../theme/app_skin.dart';
import '../theme/skin_controller.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';

/// How long a loaded ad is kept before it is dropped and reloaded: Google
/// does not count impressions on ads shown more than an hour after loading.
const _maxAge = Duration(minutes: 55);

/// An ad requested ahead of the screen that shows it. [result] completes
/// with the loaded ad, or null when the request failed.
class PreloadedAd<T extends Ad> {
  PreloadedAd._();

  final Completer<T?> _completer = Completer<T?>();
  DateTime? _loadedAt;
  T? _ad;

  /// Forwarded from the ad's own listener to whichever widget took it.
  VoidCallback? onClicked;

  /// The placement that showed it (it may differ from the one it was
  /// preloaded for, see [AdPreloader.takeNative]); used for the revenue log.
  ScreenAds? shownAs;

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

  /// The request ended without an ad.
  bool get _failed => _completer.isCompleted && _ad == null;

  // Google drops impressions for ads shown more than an hour after loading.
  bool get _isExpired =>
      _loadedAt != null && DateTime.now().difference(_loadedAt!) > _maxAge;

  void _dispose() {
    _ad?.dispose();
    _ad = null;
    if (!_completer.isCompleted) _completer.complete(null);
  }
}

/// Starts native and banner requests as soon as the ads SDK is up, which is
/// while the native MainActivity is still showing its launch screen, so the
/// first screens of the app find their ads already loaded. A few seconds
/// later it queues the ads of the screens a session usually reaches, a couple
/// at a time, so those show at once too.
///
/// Each preloaded ad is handed to exactly one widget ([takeNative] /
/// [takeBanner]); a widget that finds nothing loads its own ad as before.
/// Placements shown again and again get a fresh ad queued once theirs is
/// taken; stale ads (older than [_maxAge]) are dropped and reloaded.
class AdPreloader {
  AdPreloader._();

  static final AdPreloader instance = AdPreloader._();

  // Show rate (impressions / loaded ads) drops with every ad loaded and
  // never shown. So nothing is preloaded for screens the user has not
  // opened, a native already loaded is kept when the skin changes (its CTA
  // keeps the old colors until the next one), and an expired ad is dropped
  // without loading another nobody asked for.

  /// List screens that show several natives while the user scrolls: once
  /// one is taken, the next is queued, since the user is already there.
  static const _repeating = {
    ScreenAds.quranList,
    ScreenAds.quranDetailList,
    ScreenAds.namesAllah,
    ScreenAds.azkarList,
    ScreenAds.azkarReader,
    ScreenAds.offlineDownloads,
  };

  /// Screens the user goes to from Home, by the screen_view names their
  /// visits are counted under (AnalyticsService), and the placement whose
  /// ad (native when true, banner when false) is kept ready for them.
  static const _nextScreens = <(ScreenAds, bool), List<String>>{
    // Qibla, Tasbih, prayer tracker, Qada and the guide share one native
    // (see [_sharesAd]), so one spare serves whichever is opened.
    (ScreenAds.pray, true): [
      'qibla_page',
      'tasbih_page',
      'prayer_tracker',
      'qada',
      'prayer_guide',
    ],
    // Quran: the native in the surah list and the page's bottom banner.
    (ScreenAds.quranList, true): ['quran_page'],
    (ScreenAds.tool, false): ['quran_page'],
    (ScreenAds.namesAllah, true): ['names_of_allah'],
    (ScreenAds.azkarList, true): ['azkar'],
    (ScreenAds.calendar, false): ['islamic_calendar'],
    // Azkar, Ramadan, Khatm, Zakat share the feature banner.
    (ScreenAds.feature, false): ['azkar', 'ramadan', 'khatm', 'zakat'],
  };

  /// Preloaded before this user's habits are known: what users of prayer
  /// apps open most from Home (prayer tools, then the Quran).
  static const _everyday = {
    ScreenAds.pray,
    ScreenAds.quranList,
    ScreenAds.tool,
  };

  /// Until Home has been opened this often, every screen in [_nextScreens]
  /// counts as a habit (nothing learned yet).
  static const _learnOpens = 5;

  /// Share of Home visits that went on to a screen for it to be a habit
  /// worth a spare ad (an ad loaded and never shown lowers the show rate).
  static const _habitShare = .15;

  /// Opened from a list screen, preload the screen it usually leads to.
  static const _leadsTo = {ScreenAds.quranList: ScreenAds.quranDetailList};

  /// Whether a native preloaded for [a] can be shown by [b]: Home and the
  /// prayer screens use the same unit, template and options.
  static bool _sharesAd(ScreenAds a, ScreenAds b) =>
      a == b || (a.hasCollapseButton && b.hasCollapseButton);

  /// Waits after launch before the session queue starts, so it does not
  /// compete with the splash and the first screen for bandwidth.
  static const _sessionDelay = Duration(seconds: 5);

  /// Ad requests in flight from the queue at once.
  static const _maxParallel = 2;

  /// A queued request that has neither loaded nor failed by then frees its
  /// slot (the ad still lands in the map if it loads later).
  static const _requestTimeout = Duration(seconds: 20);

  static const _staleCheckEvery = Duration(minutes: 10);

  final List<(ScreenAds, bool)> _queue = [];
  int _running = 0;
  Timer? _staleTimer;

  /// Placements already handed to a widget this session.
  final Set<(ScreenAds, bool)> _taken = {};

  /// Loads one queued ad; replaced in tests.
  @visibleForTesting
  Future<void> Function(ScreenAds type, bool native)? debugLoader;

  @visibleForTesting
  int get debugRunning => _running;

  @visibleForTesting
  List<(ScreenAds, bool)> get debugQueue => List.unmodifiable(_queue);

  @visibleForTesting
  void debugReset() {
    _queue.clear();
    _taken.clear();
    _running = 0;
  }

  bool get _adsOn => AdsService.instance.enabled;

  /// Starts the periodic drop of expired preloads. Screens the session may
  /// reach are no longer preloaded ahead of time (see the show-rate note).
  void startSession() {
    _staleTimer ??= Timer.periodic(_staleCheckEvery, (_) => _refreshStale());
  }

  void _enqueue(ScreenAds type, {required bool native}) {
    if (!_adsOn) return;
    final entry = (type, native);
    if (_queue.contains(entry)) return;
    _queue.add(entry);
    _pump();
  }

  void _pump() {
    while (_running < _maxParallel && _queue.isNotEmpty) {
      final (type, native) = _queue.removeAt(0);
      _running++;
      unawaited(
        _load(type, native).whenComplete(() {
          _running--;
          _pump();
        }),
      );
    }
  }

  Future<void> _load(ScreenAds type, bool native) async {
    if (!_adsOn) return;
    try {
      final loader = debugLoader;
      if (loader != null) return await loader(type, native);
      if (native) {
        await preloadNative(type);
        await _natives[type]?.result.timeout(
          _requestTimeout,
          onTimeout: () => null,
        );
      } else {
        await preloadBanner(type);
        await _banners[type]?.result.timeout(
          _requestTimeout,
          onTimeout: () => null,
        );
      }
    } catch (e) {
      debugPrint('[Ads] Session preload failed: ${type.name}: $e');
    }
  }

  /// Drops preloaded ads past [_maxAge]; the screen loads its own if it is
  /// opened later.
  void _refreshStale() {
    for (final entry in _natives.entries.toList()) {
      if (!entry.value._isExpired) continue;
      entry.value._dispose();
      _natives.remove(entry.key);
    }
    for (final entry in _banners.entries.toList()) {
      if (!entry.value._isExpired) continue;
      entry.value._dispose();
      _banners.remove(entry.key);
    }
  }

  /// After a widget takes a preloaded ad: remember it, and queue the next
  /// one for placements that come back.
  void _onTaken(ScreenAds type, bool native) {
    _taken.add((type, native));
    if (_repeating.contains(type)) _enqueue(type, native: native);
    final next = native ? _leadsTo[type] : null;
    if (next != null && !_hasSpare(next)) _enqueue(next, native: true);
  }

  bool _hasSpareBanner(ScreenAds type) {
    final banner = _banners[type];
    return banner != null && !banner._failed && !banner._isExpired;
  }

  /// A native ready or loading that [type] could show.
  bool _hasSpare(ScreenAds type) => _natives.entries.any(
    (e) => _sharesAd(e.key, type) && !e.value._failed && !e.value._isExpired,
  );

  /// Home has settled (its native shown or given up): keep one native ready
  /// for each screen this user habitually opens from Home, so it shows the
  /// moment they get there. Learned from their own visit counts; a screen
  /// they rarely open gets nothing preloaded.
  Future<void> prepareNextScreens() async {
    if (!_adsOn) return;
    final analytics = AnalyticsService();
    await analytics.init();
    final homeVisits = analytics.counter('screen:home_page_widget');
    for (final MapEntry(key: (type, native), value: screens)
        in _nextScreens.entries) {
      if (native ? _hasSpare(type) : _hasSpareBanner(type)) continue;
      if (homeVisits >= _learnOpens) {
        final visits = screens.fold<int>(
          0,
          (sum, screen) => sum + analytics.counter('screen:$screen'),
        );
        if (visits / homeVisits < _habitShare) continue;
      } else if (!_everyday.contains(type)) {
        // Nothing learned yet: only what most users open (prayer, Quran).
        continue;
      }
      _enqueue(type, native: native);
    }
  }

  final Map<ScreenAds, PreloadedAd<NativeAd>> _natives = {};
  final Map<ScreenAds, PreloadedAd<BannerAd>> _banners = {};

  /// Preloads the ads of the screens that open right after launch.
  Future<void> preloadStartupAds() async {
    if (!_adsOn) return;
    unawaited(preloadBanner(ScreenAds.splash));
    unawaited(Future.delayed(_sessionDelay, startSession));

    final box = await Hive.openBox('onboarding_box');
    // Same rule as SplashPage: the full screen native follows the splash from
    // launch `native_fullscreen_min_open_count` on (the splash counts this launch
    // once it finishes), and never before onboarding is done.
    final openCount = (box.get('app_open_count', defaultValue: 0) as int) + 1;
    if (OnboardingGate.isCompleted(box) &&
        openCount >= sl<RemoteConfigService>().nativeFullscreenMinOpenCount &&
        AdsService.instance.interstitialSplashEnabled) {
      unawaited(preloadNative(ScreenAds.nativeFullscreen));
    }

    // Main opens with its native overlay (HomeNativeOverlay): loaded from
    // the splash on, also on the first run (ready when onboarding ends).
    // Home's banner is not preloaded: it only shows once that native is
    // closed, which may never happen in a short session; it loads then.
    unawaited(preloadNative(ScreenAds.home));
    if (!OnboardingGate.isCompleted(box)) {
      unawaited(preloadNative(ScreenAds.language1));
      unawaited(preloadNative(ScreenAds.language2));
      unawaited(preloadNative(ScreenAds.onboardingFeatures));
      unawaited(preloadNative(ScreenAds.onboardingPermission));
      unawaited(preloadNative(ScreenAds.onboardingSetup));
    }
  }

  Future<void> preloadNative(ScreenAds type) async {
    if (!_adsOn) return;
    final existing = _natives[type];
    // A failure kept for a one-off placement must not block a new request
    // when the screen asks again (Home asks each time the user leaves it;
    // keeping the failure left Home without its native for the session).
    if (existing != null && !existing._isExpired && !existing._failed) return;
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
      placement: () => (pending.shownAs ?? type).name,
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
          // A one-off placement keeps the failure, so its widget takes it and
          // shows nothing instead of sending a second request (the language
          // screen allows two in all). Repeating ones are retried later.
          if (identical(_natives[type], pending) && _repeating.contains(type)) {
            _natives.remove(type);
          }
        },
        onAdClicked: (_) => pending.onClicked?.call(),
      ),
    );
    await ad.load();
  }

  Future<void> preloadBanner(ScreenAds type) async {
    if (!_adsOn) return;
    final existing = _banners[type];
    if (existing != null && !existing._isExpired) return;
    existing?._dispose();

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
        onPaidEvent: AdRevenueLogger.callback(
          format: 'banner',
          placement: 'banner_${type.name}',
        ),
      ),
    );
    await ad.load();
  }

  /// Hands over the preloaded native ad for [type], loaded or still loading.
  /// Returns null when there is none, or when it went stale.
  ///
  /// With none of its own, a loaded one preloaded for a placement that shows
  /// the same ad ([_sharesAd]) is taken instead.
  PreloadedAd<NativeAd>? takeNative(ScreenAds type) {
    var key = type;
    if (!_natives.containsKey(type)) {
      for (final entry in _natives.entries) {
        if (_sharesAd(entry.key, type) &&
            entry.value.readyAd != null &&
            !entry.value._isExpired) {
          key = entry.key;
          debugPrint(
            '[Ads] ${type.name} takes the native preloaded for ${key.name}',
          );
          break;
        }
      }
    }
    final pending = _natives.remove(key);
    pending?.shownAs = type;
    _onTaken(type, true);
    if (pending == null) return null;
    if (pending._isExpired || !_adsOn) {
      pending._dispose();
      return null;
    }
    return pending;
  }

  PreloadedAd<BannerAd>? takeBanner(ScreenAds type) {
    final pending = _banners.remove(type);
    _onTaken(type, false);
    if (pending == null) return null;
    if (pending._isExpired || !_adsOn) {
      pending._dispose();
      return null;
    }
    return pending;
  }
}

/// Shared by [AdPreloader] and BaseNativeAd so a preloaded ad renders exactly
/// like one the widget requested itself.
///
/// [placement] names the placement in the revenue log when it is only known
/// at show time (a preloaded ad taken by another placement).
NativeAd buildNativeAd(
  ScreenAds type,
  NativeAdListener listener, {
  String Function()? placement,
}) {
  return NativeAd(
    adUnitId: type.nativeAdUnitId,
    factoryId: type.nativeFactory.id,
    request: const AdRequest(),
    // Every native (preloaded or requested by its widget) reports its
    // revenue; the caller's listener is kept as is.
    listener: NativeAdListener(
      onAdLoaded: listener.onAdLoaded,
      onAdFailedToLoad: listener.onAdFailedToLoad,
      onAdOpened: listener.onAdOpened,
      onAdWillDismissScreen: listener.onAdWillDismissScreen,
      onAdClosed: listener.onAdClosed,
      onAdImpression: listener.onAdImpression,
      onAdClicked: listener.onAdClicked,
      onPaidEvent: (ad, valueMicros, precision, currencyCode) =>
          AdRevenueLogger.log(
            ad: ad,
            valueMicros: valueMicros,
            precision: precision,
            currencyCode: currencyCode,
            format: 'native',
            placement: 'native_${placement?.call() ?? type.name}',
          ),
    ),
    customOptions: {
      ...nativeCtaColors(SkinController.current),
      // HomeNativeOverlay draws its collapse button at the end of the
      // headline row.
      if (type.hasCollapseButton)
        'headerEndInsetDp': HomeNativeOverlayLayout.headerEndInset,
    },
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

/// Where Home's native overlay puts its collapse button, shared with the
/// template so the headline leaves room for it.
abstract final class HomeNativeOverlayLayout {
  /// Width kept free at the end of the template's header row.
  static const double headerEndInset = 48;

  /// The button's distance from the ad's right edge, clear of the AdChoices
  /// icon the SDK puts in the top right corner.
  static const double buttonRight = 18;

  /// The button's distance from the ad's top, level with the headline.
  static const double buttonTop = 8;

  static const double buttonSize = 28;
}

/// CTA colors for the native templates, as ARGB ints read by
/// NativeAdTemplateFactory: `primary` for the light templates (high, small),
/// `accent` for the dark ones (language, fullscreen), each with a text color
/// that stays readable on it.
Map<String, Object> nativeCtaColors(AppSkin skin) {
  double contrast(Color a, Color b) {
    final la = a.computeLuminance(), lb = b.computeLuminance();
    return (la > lb ? la + .05 : lb + .05) / (la > lb ? lb + .05 : la + .05);
  }

  // Whichever of white and the skin's dark background reads better on it.
  int onColor(Color fill) =>
      (contrast(fill, Colors.white) >= contrast(fill, skin.background)
              ? Colors.white
              : skin.background)
          .toARGB32();
  return {
    'ctaPrimary': skin.primary.toARGB32(),
    'ctaOnPrimary': onColor(skin.primary),
    'ctaAccent': skin.accent.toARGB32(),
    'ctaOnAccent': onColor(skin.accent),
    // Border of the call to action: the skin's highlight (gold in the
    // default skin), as on the app's own buttons and cards.
    'ctaBorder': skin.accent.toARGB32(),
  };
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
