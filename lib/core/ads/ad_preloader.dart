import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'ad_events.dart';
import 'ad_revenue_logger.dart';
import 'ad_unit_ids.dart';
import 'ad_policy.dart';
import 'ads_service.dart';
import '../../injection_container.dart';
import '../services/analytics_service.dart';
import '../services/remote_config_service.dart';
import '../theme/app_skin.dart';
import '../theme/skin_controller.dart';
import '../../features/onboarding/presentation/pages/onboarding_gate.dart';
import '../offline/offline_gate.dart';

/// How long a loaded ad is kept before it is dropped and reloaded: Google
/// does not count impressions on ads shown more than an hour after loading.
const _maxAge = Duration(minutes: 55);

/// Whether asking again at once is pointless: Google had no ad to give (3, or
/// 9 from mediation) or refuses the request (1). Every such retry is one more
/// unmatched request, and Google advises against loading from a failed load;
/// the next opportunity asks again. Other errors (0 internal, 2 network) are
/// often one bad answer.
bool adRetryIsPointless(int errorCode) => const {1, 3, 9}.contains(errorCode);

/// An ad requested ahead of the screen that shows it. [result] completes
/// with the loaded ad, or null when the request failed.
class PreloadedAd<T extends Ad> {
  PreloadedAd._();

  final Completer<T?> _completer = Completer<T?>();
  DateTime? _loadedAt;
  T? _ad;

  /// Error code of the failed load; null when it loaded, or threw.
  int? errorCode;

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
      // AdMob's automatic refresh reports the same banner as loaded again.
      if (!identical(ad, _ad)) ad?.dispose();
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

  /// Screens whose next native is queued once one is taken.
  ///
  /// The scrolling lists (Quran list / detail, 99 names, Azkar, which
  /// shares the Quran units) are not here any more (2026-12-10): every slot
  /// that scrolled into the build area queued one more spare, on top of the
  /// slot's own request, even when nothing preloaded was taken. Most were
  /// never seen, so native_quran_list / _quran_detail / _99_names had a low
  /// show rate, and the bursts of requests on one unit lowered match rate.
  /// Their slots now request only for themselves, as they come into view.
  static const _repeating = {ScreenAds.offlineDownloads};

  /// Screens the user goes to from Home, by the screen_view names their
  /// visits are counted under (AnalyticsService), and the placement whose
  /// ad (native when true, banner when false) is kept ready for them.
  static const _nextScreens = <(ScreenAds, bool), List<String>>{
    // The natives among the list items. The Quran and Azkar banners only come
    // once the pinned native is gone, so they are not readied.
    (ScreenAds.quranList, true): ['quran_page'],
    (ScreenAds.namesAllah, true): ['names_of_allah'],
    (ScreenAds.azkarList, true): ['azkar'],
    (ScreenAds.calendar, false): ['islamic_calendar'],
    // Ramadan, Khatm, Zakat share the feature banner.
    (ScreenAds.feature, false): ['ramadan', 'khatm', 'zakat'],
  };

  /// Until Home has been opened this often, every screen in [_nextScreens]
  /// is skipped (nothing learned yet).
  static const _learnOpens = 5;

  /// Share of Home visits that went on to a screen for it to be a habit
  /// worth a spare ad (an ad loaded and never shown lowers the show rate).
  /// Raised from 15% (2026-12-11): only screens this user nearly always
  /// opens get a spare; the rest load as they open (and list slots a bit
  /// ahead of scrolling into view), which keeps the show rate high.
  static const _habitShare = .4;

  /// Opened from a list screen, preload the screen it usually leads to.
  /// Empty: the surah page's first native sits after 8 ayahs (none at all
  /// in short surahs, the most read ones), so a detail native preloaded
  /// from the list was mostly never shown.
  static const Map<ScreenAds, ScreenAds> _leadsTo = {};

  /// Whether a native preloaded for [a] can be shown by [b]: same pool
  /// (ScreenAds.nativePool), i.e. same template and options.
  ///
  /// The collapsible natives (Home, Qibla, Quran...) keep one spare between
  /// them (2026-12-14). Home used to have its own besides the shared one, and
  /// each page one more when another opened over it: up to three loaded, one
  /// shown. Whoever opens next takes it, and the next one is requested
  /// [afterScreenOpens] later, so it is there for the way back too.
  @visibleForTesting
  static bool sharesAdForTest(ScreenAds a, ScreenAds b) => _sharesAd(a, b);

  static bool _sharesAd(ScreenAds a, ScreenAds b) {
    if (a == b) return true;
    return a.nativePool != null && a.nativePool == b.nativePool;
  }

  /// Waits after launch before the session queue starts, so it does not
  /// compete with the splash and the first screen for bandwidth.
  static const _sessionDelay = Duration(seconds: 5);

  /// Ad requests in flight from the queue at once.
  static const _maxParallel = 2;

  /// A queued request that has neither loaded nor failed by then frees its
  /// slot (the ad still lands in the map if it loads later).
  static const _requestTimeout = Duration(seconds: 20);

  static const _staleCheckEvery = Duration(minutes: 10);

  /// How long requests for later wait once a screen opens: loading an ad is
  /// work on the main thread, and it held up drawing the screen and the ad
  /// already there for it.
  static const afterScreenOpens = Duration(seconds: 2);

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
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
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
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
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
      } else {
        continue; // Nothing learned yet.
      }
      _enqueue(type, native: native);
    }
  }

  /// Keeps one collapsible native ready for whichever screen with one
  /// (Quran, surah, 99 names, Azkar, More, Qibla, Tasbih...) opens next, so
  /// it shows with the screen instead of after a few seconds of shimmer.
  ///
  /// Called once the user starts using Home (not for a glance at the prayer
  /// times, see MainPage), as they leave it, and each time such a screen's
  /// native shows. All these screens share it, so at most one is left unseen
  /// when the session ends.
  ///
  /// [prefer]: whose unit to request it with, when that one is on.
  void keepPinnedSpare({ScreenAds? prefer}) {
    if (!_adsOn || !OfflineGate.instance.online.value) return;
    if (_hasSpare(ScreenAds.pray)) return;
    final isOn = sl<RemoteConfigService>().isNativeAdEnabled;
    final type =
        prefer != null && prefer.nativeAdUnitId.isNotEmpty && isOn(prefer)
        ? prefer
        : pinnedSpareType(isOn);
    if (type != null) _enqueue(type, native: true);
  }

  /// The screens with a collapsible native, by the names their visits are
  /// counted under.
  static const _pinnedScreens = [
    'quran_page',
    'names_of_allah',
    'azkar',
    'qibla_page',
    'tasbih_page',
    'prayer_tracker',
    'prayer_guide',
    'gift_wheel',
  ];

  /// This user opens such a screen on most launches: the spare may load
  /// without waiting for a sign that they will.
  Future<bool> usuallyOpensTools() async {
    final analytics = AnalyticsService();
    await analytics.init();
    return isToolHabit(
      launches: analytics.counter('screen:home_page_widget'),
      visits: _pinnedScreens.fold(
        0,
        (sum, screen) => sum + analytics.counter('screen:$screen'),
      ),
    );
  }

  @visibleForTesting
  static bool isToolHabit({required int launches, required int visits}) =>
      launches >= _learnOpens && visits >= launches;

  /// The placement whose unit the shared spare is requested with: the first
  /// one Remote Config leaves on.
  @visibleForTesting
  static ScreenAds? pinnedSpareType(bool Function(ScreenAds type) isOn) {
    for (final type in [
      ScreenAds.pray,
      ...ScreenAds.values.where((t) => t.nativeInsetsPage),
    ]) {
      if (type.nativeAdUnitId.isNotEmpty && isOn(type)) return type;
    }
    return null;
  }

  final Map<ScreenAds, PreloadedAd<NativeAd>> _natives = {};
  final Map<ScreenAds, PreloadedAd<BannerAd>> _banners = {};

  /// Preloads the ads of the screens that open right after launch.
  Future<void> preloadStartupAds() async {
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
    if (!_adsOn) return;
    unawaited(preloadBanner(ScreenAds.splash));
    unawaited(Future.delayed(_sessionDelay, startSession));

    final box = await Hive.openBox('onboarding_box');
    // The splash counts this launch once it finishes.
    final openCount = (box.get('app_open_count', defaultValue: 0) as int) + 1;
    // Same rule as SplashPage, so none loads only to be thrown away.
    if (OnboardingGate.isCompleted(box) &&
        AdPolicy.nativeFollowsSplash(openCount) &&
        AdsService.instance.nativeAfterSplashEnabled &&
        sl<RemoteConfigService>().splashAdFormat != 'app_open') {
      unawaited(preloadNative(ScreenAds.nativeFullscreen));
    }
    // After the splash: a full screen native on the very first launch (over
    // before onboarding starts), the interstitial on every later one, unless
    // the launch ad is an app open ad only (`splash_ad_format`), which leaves
    // it nothing to do.
    if (openCount == 1) {
      unawaited(prepareFirstOpenNative());
    } else if (sl<RemoteConfigService>().splashAdFormat != 'app_open') {
      AdsService.instance.prepareSplashInter();
    }

    // Main opens with its native overlay (HomeNativeOverlay): loaded from
    // the splash on. On the first run it loads at the last onboarding step
    // (OnboardingPage): many leave before, and it was never shown to them.
    // Home's banner is not preloaded: it only shows once that native is
    // closed, which may never happen in a short session; it loads then.
    if (OnboardingGate.isCompleted(box)) {
      unawaited(preloadNative(ScreenAds.home));
    }
    // First run: only the language step's natives. Each later step's native
    // loads one step ahead (OnboardingPage), so users who leave early do
    // not leave 3 loaded, never seen natives behind.
    if (!OnboardingGate.isCompleted(box)) {
      unawaited(preloadNative(ScreenAds.language1));
      unawaited(preloadNative(ScreenAds.language2));
    }
  }

  Future<ScreenAds?>? _firstOpen;
  bool _firstOpenPassed = false;

  /// Loads the full screen native of the first launch. Its own unit first;
  /// when that gives none, the older full screen unit.
  Future<ScreenAds?> prepareFirstOpenNative() =>
      _firstOpen ??= _loadFirstOpenNative();

  Future<ScreenAds?> _loadFirstOpenNative() async {
    if (!AdsService.instance.splashInterEnabled ||
        !AdPolicy.instance.mayShowThisSession(FullscreenAd.interAfterSplash)) {
      return null;
    }
    for (final type in [ScreenAds.firstOpen, ScreenAds.nativeFullscreen]) {
      if (_firstOpenPassed) return null;
      await preloadNative(type);
      if (await _natives[type]?.result != null) return type;
    }
    return null;
  }

  /// The splash of the first launch is over: the placement whose native is
  /// ready, waiting up to [wait] for the one loading since launch. Null when
  /// none came; a later one is dropped, never shown over onboarding.
  Future<ScreenAds?> firstOpenNative(Duration wait) async {
    final type = await _firstOpen?.timeout(wait, onTimeout: () => null);
    if (type == null) {
      _firstOpenPassed = true;
      for (final late in [ScreenAds.firstOpen, ScreenAds.nativeFullscreen]) {
        _natives.remove(late)?._dispose();
      }
    }
    return type;
  }

  /// Whether the full screen native after the splash is ready, waiting up to
  /// [wait] for the one loading since launch. One that is still not there is
  /// dropped, never shown late over Home.
  Future<bool> splashNativeReady(Duration wait) async {
    const type = ScreenAds.nativeFullscreen;
    final pending = _natives[type];
    if (pending == null) return false;
    if (pending.readyAd != null) return true;
    if (wait > Duration.zero) {
      final ad = await pending.result.timeout(wait, onTimeout: () => null);
      if (ad != null) return true;
    }
    if (identical(_natives[type], pending)) _natives.remove(type);
    pending._dispose();
    return false;
  }

  /// The user just tapped through to a page that shows [native] and/or
  /// [banner]: start their requests now, before any loading the page does
  /// first. A spare already ready (or a request in flight) is kept, and the
  /// page's own widgets then take it instead of sending another request.
  void warmPage({ScreenAds? native, ScreenAds? banner}) {
    if (!_adsOn || !OfflineGate.instance.online.value) return;
    if (native != null && !_hasSpare(native)) unawaited(preloadNative(native));
    if (banner != null && !_hasSpareBanner(banner)) {
      unawaited(preloadBanner(banner));
    }
  }

  Future<void> preloadNative(ScreenAds type) async {
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
    if (!_adsOn) return;
    final existing = _natives[type];
    // A failure kept for a one-off placement must not block a new request
    // when the screen asks again (Home asks each time the user leaves it;
    // keeping the failure left Home without its native for the session).
    if (existing != null && !existing._isExpired && !existing._failed) return;
    // Another placement's spare will do: never two in stock for one pool.
    if (_hasSpare(type)) return;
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
          pending.errorCode = error.code;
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
    // load() can throw (PlatformException "No ad…", Crashlytics 1.1.8)
    // instead of calling onAdFailedToLoad: treat it as a failed load.
    try {
      await ad.load();
    } catch (e) {
      debugPrint('[Ads] Preload native threw: type=${type.name}, $e');
      ad.dispose();
      pending._complete(null);
      if (identical(_natives[type], pending) && _repeating.contains(type)) {
        _natives.remove(type);
      }
    }
  }

  Future<void> preloadBanner(ScreenAds type) async {
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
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
          // An automatic refresh without an ad: the banner stays.
          if (pending.readyAd != null) return;
          ad.dispose();
          debugPrint(
            '[Ads] Preload banner failed: type=${type.name}, '
            'code=${error.code}, message=${error.message}',
          );
          AdEvents.loadFailed(
            format: 'banner',
            placement: 'banner_${type.name}',
            error: error,
          );
          pending._complete(null);
          if (identical(_banners[type], pending)) _banners.remove(type);
        },
        onAdClicked: (_) {
          AdEvents.tapped(format: 'banner', placement: 'banner_${type.name}');
          pending.onClicked?.call();
        },
        onPaidEvent: AdRevenueLogger.callback(
          format: 'banner',
          placement: 'banner_${type.name}',
        ),
      ),
    );
    try {
      await ad.load();
    } catch (e) {
      debugPrint('[Ads] Preload banner threw: type=${type.name}, $e');
      ad.dispose();
      pending._complete(null);
      if (identical(_banners[type], pending)) _banners.remove(type);
    }
  }

  /// Hands over the preloaded native ad for [type], loaded or still loading.
  /// Returns null when there is none, or when it went stale.
  ///
  /// With none of its own, a loaded one preloaded for a placement that shows
  /// the same ad ([_sharesAd]) is taken instead, or one still loading, which
  /// comes sooner than a new request.
  PreloadedAd<NativeAd>? takeNative(ScreenAds type) {
    var key = type;
    if (_natives[type]?._failed ?? true) {
      final shared = _natives.entries
          .where(
            (e) =>
                _sharesAd(e.key, type) &&
                !e.value._failed &&
                !e.value._isExpired,
          )
          .toList();
      final entry =
          shared.where((e) => e.value.readyAd != null).firstOrNull ??
          shared.firstOrNull;
      if (entry != null) {
        key = entry.key;
        debugPrint(
          '[Ads] ${type.name} takes the native preloaded for ${key.name}',
        );
      }
    }
    final pending = _natives.remove(key);
    pending?.shownAs = type;
    // Only a spare actually handed over calls for the next one; a slot
    // that found none requests its own ad.
    if (pending != null) {
      _onTaken(type, true);
    } else {
      _taken.add((type, true));
    }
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
      onAdFailedToLoad: (ad, error) {
        AdEvents.loadFailed(
          format: 'native',
          placement: 'native_${type.name}',
          error: error,
        );
        listener.onAdFailedToLoad?.call(ad, error);
      },
      onAdOpened: listener.onAdOpened,
      onAdWillDismissScreen: listener.onAdWillDismissScreen,
      onAdClosed: listener.onAdClosed,
      onAdImpression: listener.onAdImpression,
      onAdClicked: (ad) {
        AdEvents.tapped(
          format: 'native',
          placement: 'native_${placement?.call() ?? type.name}',
        );
        listener.onAdClicked?.call(ad);
      },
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
      mediaAspectRatio: switch (type.nativeFactory) {
        NativeAdFactoryId.fullscreen => MediaAspectRatio.portrait,
        // Its picture tile is square.
        NativeAdFactoryId.small => MediaAspectRatio.square,
        _ => null,
      },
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
/// [ScreenAds.usesLargeBanner] as [large]. The small variant is the anchored
/// adaptive banner: as wide as the screen and about 60dp tall on a phone, so
/// more and larger creatives compete for it than for the fixed 320x50. With
/// `banner_adaptive_on_off` off, or when the SDK gives no size, it is 320x50.
Future<AdSize> adaptiveBannerSize({required bool large}) async {
  if (!large && !sl<RemoteConfigService>().bannerAdaptiveOn) {
    return AdSize.banner;
  }
  final width = MediaQueryData.fromView(
    WidgetsBinding.instance.platformDispatcher.views.first,
  ).size.width.truncate();
  // The same width always gets the same height: asked once.
  final known = _bannerSizes[(large, width)];
  if (known != null) return known;
  AdSize? size;
  try {
    size = large
        ? await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width)
        // Deprecated for the large one, which is twice as tall (123dp on a
        // Pixel 4a) and takes too much of the page; still supported.
        // ignore: deprecated_member_use
        : await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(width);
  } catch (e) {
    debugPrint('[Ads] No adaptive banner size: $e');
  }
  if (size == null || size.height <= 0) return AdSize.banner;
  return _bannerSizes[(large, width)] = size;
}

final Map<(bool, int), AdSize> _bannerSizes = {};
