import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_policy.dart';
import 'ad_preloader.dart';
import 'ad_revenue_logger.dart';
import 'ad_unit_ids.dart';
import '../../injection_container.dart';
import '../services/remote_config_service.dart';

/// Where the in-app interstitial may show next; see
/// [AdsService.warmInterstitial].
enum InterTrigger { toolExit, surahExit, azkarDone }

class AdsService {
  AdsService._();

  static final AdsService instance = AdsService._();

  bool _initialized = false;

  /// False once ads are removed (purchase), or in a build made with
  /// `--dart-define=NO_ADS=true` (store screenshots).
  bool enabled = !const bool.fromEnvironment('NO_ADS');

  /// When true, Google's sample/test ad unit ids are served instead of the
  /// production ones. Defaults to debug builds so real impressions are never
  /// generated during development.
  bool get testMode =>
      const bool.fromEnvironment('ADS_TEST_MODE', defaultValue: kDebugMode);

  bool get appOpenEnabled => sl<RemoteConfigService>().adsOpenApp;
  bool get interstitialEnabled => sl<RemoteConfigService>().adsInterInApp;

  /// Temporarily off at the user's request (every build, whatever Remote
  /// Config says). Set back to false to bring the ad back.
  static const bool nativeFullscreenPaused = true;

  /// The native full screen after the splash (`native_fullscreen_on_off`).
  bool get interstitialSplashEnabled =>
      !nativeFullscreenPaused &&
      sl<RemoteConfigService>().isNativeAdEnabled(ScreenAds.nativeFullscreen);
  bool get rewardedEnabled => sl<RemoteConfigService>().adsRewarded;

  /// "Watch an ad" to try a skin (`rewarded_skin_on_off`).
  bool get rewardedSkinEnabled =>
      enabled && rewardedEnabled && sl<RemoteConfigService>().rewardedSkinOn;

  /// "Watch an ad" for x2 hasanat (`rewarded_prayer_x2_on_off`).
  /// Locked reciters can be opened with a rewarded ad. Off (or ads off for
  /// this user): every reciter is free (ReciterAccess).
  bool get rewardedReciterEnabled =>
      enabled && rewardedEnabled && sl<RemoteConfigService>().rewardedReciterOn;

  /// "Download all" of the offline translation asks for a rewarded ad first.
  bool get rewardedTranslationEnabled =>
      enabled &&
      rewardedEnabled &&
      sl<RemoteConfigService>().rewardedTranslationOn;

  bool get rewardedPrayerX2Enabled =>
      enabled &&
      rewardedEnabled &&
      sl<RemoteConfigService>().rewardedPrayerX2On;

  InterstitialAd? _interstitialAd;
  DateTime? _interstitialLoadedAt;
  final Map<RewardedPlacement, RewardedAd> _rewarded = {};
  final Map<RewardedPlacement, DateTime> _rewardedLoadedAt = {};

  /// Interstitial and rewarded ads older than this are reloaded instead of
  /// shown: Google does not count impressions an hour after loading.
  static const _fullscreenMaxAge = Duration(minutes: 55);

  static bool _isStale(DateTime? loadedAt) =>
      loadedAt != null &&
      DateTime.now().difference(loadedAt) > _fullscreenMaxAge;

  // Show rate: AdMob divides impressions by the ads that loaded, so every
  // ad loaded and never shown lowers it. Full screen ads are therefore not
  // loaded at launch nor reloaded right after a show; they load when one is
  // about to be wanted (a tool page opens, a prayer is marked, the app goes
  // to the background, an unlock sheet opens) and only while AdPolicy still
  // allows one this session. Stale ads are dropped, not replaced.

  /// Drops a stale interstitial; true if it did.
  bool _dropStaleInterstitial() {
    if (_interstitialAd == null || !_isStale(_interstitialLoadedAt)) {
      return false;
    }
    _interstitialAd?.dispose();
    _interstitialAd = null;
    return true;
  }

  /// Drops a stale rewarded ad for [placement]; true if it did.
  bool _dropStaleRewarded(RewardedPlacement placement) {
    if (_rewarded[placement] == null ||
        !_isStale(_rewardedLoadedAt[placement])) {
      return false;
    }
    _rewarded.remove(placement)?.dispose();
    return true;
  }

  AppOpenAd? _appOpenAd;
  DateTime? _appOpenLoadedAt;

  /// True while an interstitial, app open or rewarded ad covers the app;
  /// Home listens so its native never loads behind one.
  final ValueNotifier<bool> fullScreenShowing = ValueNotifier(false);

  bool get _isShowingFullScreenAd => fullScreenShowing.value;
  set _isShowingFullScreenAd(bool value) => fullScreenShowing.value = value;

  Future<void> initialize() async {
    if (_initialized || !enabled) return;
    // Before awaiting the SDK: the splash builds right after this call, and
    // its banner must find the preload already registered. MainActivity has
    // started the SDK natively, and without mediation an ad may be requested
    // before initialization completes.
    unawaited(AdPreloader.instance.preloadStartupAds());
    final status = await MobileAds.instance.initialize();
    _initialized = true;
    if (kDebugMode) {
      // Mediation adapters (Meta bidding): each should report ready.
      status.adapterStatuses.forEach((name, s) =>
          debugPrint('[Ads] Adapter $name: ${s.state.name} ${s.description}'));
    }
    // The one full screen ad loaded at launch: a quick return (home, then
    // recents) would otherwise come back before the load started at pause
    // finishes. Skipped while AdPolicy will not allow one this session.
    prepareAppOpen();
    // No full screen ad is loaded here (see the show-rate note above):
    // interstitials load in warmInterstitial / warmPrayerDone, the app open
    // ad in prepareAppOpen, rewarded ads where they are offered.
  }

  bool _interstitialLoading = false;

  /// Loads the in-app interstitial ahead of [trigger] (a tool page opening,
  /// a surah or azkar reader opening), only when the next such event may
  /// show one and AdPolicy has not used up this session's or today's caps.
  void warmInterstitial(InterTrigger trigger) {
    if (!_initialized || !enabled || !interstitialEnabled) return;
    final policy = AdPolicy.instance;
    if (!policy.mayShowThisSession(FullscreenAd.interInApp)) return;
    final next = switch (trigger) {
      InterTrigger.toolExit => policy.nextToolExitTriggers(),
      InterTrigger.surahExit => policy.nextBreakTriggers(InterBreak.surahExit),
      InterTrigger.azkarDone => policy.nextBreakTriggers(InterBreak.azkarDone),
    };
    if (!next) return;
    _dropStaleInterstitial();
    if (_interstitialAd != null || _interstitialLoading) return;
    unawaited(loadInterstitial());
  }

  /// Loads `inter_inapp_high` first when `inter_inapp_use_high_floor` is
  /// on, falling back to the normal unit if it has no fill.
  Future<void> loadInterstitial({bool? high}) async {
    if (!_initialized || !enabled || !interstitialEnabled) return;
    final useHigh = high ?? sl<RemoteConfigService>().interInAppUseHighFloor;
    final adUnitId = useHigh
        ? AdUnitIds.interstitialHigh
        : AdUnitIds.interstitialNormal;
    if (adUnitId.isEmpty) return;
    _interstitialLoading = true;

    await InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('[Ads] Interstitial loaded');
          ad.onPaidEvent = AdRevenueLogger.callback(
            format: 'interstitial',
            placement: useHigh ? 'inter_inapp_high' : 'inter_inapp',
          );
          _interstitialLoading = false;
          _interstitialAd?.dispose();
          _interstitialAd = ad;
          _interstitialLoadedAt = DateTime.now();
        },
        onAdFailedToLoad: (error) {
          _interstitialLoading = false;
          debugPrint('[Ads] Interstitial failed: $error');
          if (useHigh) unawaited(loadInterstitial(high: false));
        },
      ),
    );
  }

  /// Called after the user closes a tool or feature page (the only
  /// interstitial trigger, docs/ads_plan.md 2.4). Never waits for a load.
  Future<void> onToolExit() async {
    if (!enabled || !interstitialEnabled) return;
    if (!AdPolicy.instance.onToolExit()) return;
    _dropStaleInterstitial();
    // Loaded when the page opened (warmInterstitial); a load started now
    // would only be ready after the moment has passed.
    if (_interstitialAd == null) return;
    await showInterstitial();
  }

  InterstitialAd? _prayerDoneAd;
  bool _prayerDoneLoading = false;
  DateTime? _prayerDoneLoadedAt;

  bool get prayerDoneInterstitialEnabled =>
      enabled && sl<RemoteConfigService>().interPrayerDoneOn;

  /// Loads the after-prayer interstitial (its own unit, `inter_prayer_done`).
  Future<void> loadPrayerDoneInterstitial() async {
    if (!_initialized || !prayerDoneInterstitialEnabled) return;
    if (_prayerDoneAd != null && !_isStale(_prayerDoneLoadedAt)) return;
    if (_prayerDoneLoading) return;
    _prayerDoneAd?.dispose();
    _prayerDoneAd = null;
    final adUnitId = AdUnitIds.interstitialPrayerDone;
    if (adUnitId.isEmpty) return;
    _prayerDoneLoading = true;
    await InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('[Ads] Prayer done interstitial loaded');
          ad.onPaidEvent = AdRevenueLogger.callback(
            format: 'interstitial',
            placement: 'inter_prayer_done',
          );
          _prayerDoneLoading = false;
          _prayerDoneAd?.dispose();
          _prayerDoneAd = ad;
          _prayerDoneLoadedAt = DateTime.now();
        },
        onAdFailedToLoad: (error) {
          _prayerDoneLoading = false;
          debugPrint('[Ads] Prayer done interstitial failed: $error');
        },
      ),
    );
  }

  /// Called as a prayer of today is marked, before its popup opens: loads
  /// the after-prayer interstitial only when this mark is one that may show
  /// it, so it is ready when the popup closes a few seconds later.
  void warmPrayerDone() {
    if (!_initialized || !prayerDoneInterstitialEnabled) return;
    final policy = AdPolicy.instance;
    if (!policy.nextPrayerDoneTriggers() ||
        !policy.mayShowThisSession(FullscreenAd.interPrayerDone)) {
      return;
    }
    unawaited(loadPrayerDoneInterstitial());
  }

  /// Called once the "prayer done" popup has closed, for a prayer of today.
  /// Shows the after-prayer interstitial only when AdPolicy allows it (every
  /// Nth prayer, daily caps, shared in-app caps, and the cooldown a rewarded
  /// ad just watched in the popup starts). Never waits for a load.
  Future<bool> onPrayerDone() async {
    if (!prayerDoneInterstitialEnabled) return false;
    if (!AdPolicy.instance.onPrayerDone()) return false;
    final ad = _prayerDoneAd;
    if (ad == null || _isStale(_prayerDoneLoadedAt) || _isShowingFullScreenAd) {
      return false;
    }
    _prayerDoneAd = null;
    _isShowingFullScreenAd = true;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        _isShowingFullScreenAd = false;
        ad.dispose();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        debugPrint('[Ads] Prayer done interstitial show failed: $error');
      },
    );
    ad.show();
    AdPolicy.instance.record(FullscreenAd.interPrayerDone);
    return true;
  }

  /// A natural break in the app (see [InterBreak]): shows the in-app
  /// interstitial when its switch is on and AdPolicy allows it. Never waits
  /// for a load.
  Future<void> onNaturalBreak(InterBreak kind) async {
    if (!enabled || !interstitialEnabled) return;
    final rc = sl<RemoteConfigService>();
    final on = switch (kind) {
      InterBreak.surahExit => rc.interSurahExitOn,
      InterBreak.azkarDone => rc.interAzkarDoneOn,
    };
    if (!on || !AdPolicy.instance.onNaturalBreak(kind)) return;
    _dropStaleInterstitial();
    if (_interstitialAd == null) return;
    await showInterstitial();
  }

  Future<bool> showInterstitial({VoidCallback? onClosed}) async {
    if (_dropStaleInterstitial()) return false;
    if (_isShowingFullScreenAd || _interstitialAd == null) return false;
    final ad = _interstitialAd!;
    _interstitialAd = null;
    _isShowingFullScreenAd = true;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        onClosed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        debugPrint('[Ads] Interstitial show failed: $error');
        onClosed?.call();
      },
    );
    ad.show();
    AdPolicy.instance.record(FullscreenAd.interInApp);
    return true;
  }

  /// Rewarded loads in flight, completing with whether the ad loaded.
  final Map<RewardedPlacement, Completer<bool>> _rewardedLoading = {};

  /// Loads a rewarded ad for [placement] unless one is loaded or loading.
  /// Call it where the ad is offered (an unlock sheet, the prayer popup),
  /// not ahead of time: one the user does not watch lowers the show rate.
  Future<void> loadRewarded(RewardedPlacement placement) async {
    await ensureRewarded(placement);
  }

  /// Loads a rewarded ad for [placement] if needed and waits for it; true
  /// when one is ready, false when it failed or took longer than [timeout].
  Future<bool> ensureRewarded(
    RewardedPlacement placement, {
    Duration timeout = const Duration(seconds: 8),
  }) async {
    if (!_initialized || !enabled || !rewardedEnabled) return false;
    _dropStaleRewarded(placement);
    if (_rewarded[placement] != null) return true;
    final adUnitId = AdUnitIds.rewarded(placement);
    if (adUnitId.isEmpty) return false;

    var loading = _rewardedLoading[placement];
    if (loading == null) {
      final completer = Completer<bool>();
      loading = completer;
      _rewardedLoading[placement] = completer;
      unawaited(
        RewardedAd.load(
          adUnitId: adUnitId,
          request: const AdRequest(),
          rewardedAdLoadCallback: RewardedAdLoadCallback(
            onAdLoaded: (ad) {
              debugPrint('[Ads] Rewarded ${placement.name} loaded');
              ad.onPaidEvent = AdRevenueLogger.callback(
                format: 'rewarded',
                placement: 'rewarded_${placement.name}',
              );
              _rewarded[placement]?.dispose();
              _rewarded[placement] = ad;
              _rewardedLoadedAt[placement] = DateTime.now();
              _rewardedLoading.remove(placement);
              completer.complete(true);
            },
            onAdFailedToLoad: (error) {
              debugPrint('[Ads] Rewarded ${placement.name} failed: $error');
              _rewardedLoading.remove(placement);
              completer.complete(false);
            },
          ),
        ),
      );
    }
    return loading.future.timeout(timeout, onTimeout: () => false);
  }

  /// Whether a rewarded ad for [placement] is loaded and can be shown now.
  bool isRewardedReady(RewardedPlacement placement) =>
      enabled &&
      !_dropStaleRewarded(placement) &&
      _rewarded[placement] != null &&
      !_isShowingFullScreenAd &&
      AdPolicy.instance.canShowRewarded();

  Future<bool> showRewarded(
    RewardedPlacement placement, {
    required void Function(RewardItem reward) onRewarded,
    VoidCallback? onClosed,
  }) async {
    if (_dropStaleRewarded(placement)) return false;
    final ad = _rewarded[placement];
    if (_isShowingFullScreenAd || ad == null) return false;
    if (!AdPolicy.instance.canShowRewarded()) return false;
    _rewarded.remove(placement);
    _isShowingFullScreenAd = true;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        onClosed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        debugPrint('[Ads] Rewarded show failed: $error');
        onClosed?.call();
      },
    );
    ad.show(onUserEarnedReward: (_, reward) => onRewarded(reward));
    AdPolicy.instance.recordRewarded();
    return true;
  }

  bool _appOpenLoading = false;

  /// App open ads expire four hours after loading.
  bool get _appOpenFresh =>
      _appOpenAd != null &&
      _appOpenLoadedAt != null &&
      DateTime.now().difference(_appOpenLoadedAt!) <= const Duration(hours: 4);

  /// Called when the app goes to the background: makes sure a fresh app
  /// open ad is ready, so the next return shows one at once (a failed or
  /// expired load is retried here instead of leaving nothing to show).
  /// Skipped when AdPolicy will not allow one again this session (daily
  /// cap, notification session...), so no ad loads only to expire.
  void prepareAppOpen() {
    if (!_initialized || !enabled || _appOpenFresh) return;
    if (!appOpenEnabled) {
      debugPrint('[Ads] App open not loaded: ads_open_app off');
      return;
    }
    if (!AdPolicy.instance.mayShowThisSession(FullscreenAd.appOpen)) {
      debugPrint(
        '[Ads] App open not loaded: '
        '${AdPolicy.instance.blockReason(FullscreenAd.appOpen) ?? 'session cap'}',
      );
      return;
    }
    _appOpenAd?.dispose();
    _appOpenAd = null;
    unawaited(loadAppOpen());
  }

  Future<void> loadAppOpen() async {
    if (!_initialized || !enabled || !appOpenEnabled) return;
    final adUnitId = AdUnitIds.appOpen;
    if (adUnitId.isEmpty || _appOpenAd != null || _appOpenLoading) return;
    _appOpenLoading = true;

    await AppOpenAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('[Ads] App open loaded');
          ad.onPaidEvent = AdRevenueLogger.callback(
            format: 'app_open',
            placement: 'app_open',
          );
          _appOpenLoading = false;
          _appOpenAd?.dispose();
          _appOpenAd = ad;
          _appOpenLoadedAt = DateTime.now();
        },
        onAdFailedToLoad: (error) {
          _appOpenLoading = false;
          debugPrint('[Ads] App open failed: $error');
        },
      ),
    );
  }

  Future<bool> showAppOpenIfAvailable() async {
    if (_isShowingFullScreenAd || _appOpenAd == null) {
      debugPrint(
        '[Ads] App open not shown: '
        '${_appOpenAd == null ? 'none loaded' : 'another ad is up'}',
      );
      // The next trip to the background loads one (prepareAppOpen).
      return false;
    }
    final blocked = AdPolicy.instance.blockReason(FullscreenAd.appOpen);
    if (blocked != null) {
      debugPrint('[Ads] App open not shown: $blocked');
      return false;
    }
    if (_appOpenLoadedAt == null ||
        DateTime.now().difference(_appOpenLoadedAt!) >
            const Duration(hours: 4)) {
      _appOpenAd?.dispose();
      _appOpenAd = null;
      return false;
    }

    final ad = _appOpenAd!;
    _appOpenAd = null;
    _isShowingFullScreenAd = true;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        _isShowingFullScreenAd = false;
        ad.dispose();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        debugPrint('[Ads] App open show failed: $error');
      },
    );
    debugPrint('[Ads] App open showing');
    ad.show();
    AdPolicy.instance.record(FullscreenAd.appOpen);
    return true;
  }

  void dispose() {
    _interstitialAd?.dispose();
    for (final ad in _rewarded.values) {
      ad.dispose();
    }
    _appOpenAd?.dispose();
    _interstitialAd = null;
    _rewarded.clear();
    _appOpenAd = null;
  }
}
