import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_events.dart';
import 'ad_notice.dart';
import 'consent_service.dart';
import 'ad_policy.dart';
import 'ad_preloader.dart';
import 'ad_revenue_logger.dart';
import 'ad_unit_ids.dart';
import '../../injection_container.dart';
import '../services/remote_config_service.dart';
import '../offline/offline_gate.dart';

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

  /// The native full screen after the splash.
  bool get interstitialSplashEnabled =>
      enabled &&
      !nativeFullscreenPaused &&
      sl<RemoteConfigService>().isNativeAdEnabled(ScreenAds.nativeFullscreen);
  bool get rewardedEnabled => sl<RemoteConfigService>().adsRewarded;

  /// "Watch an ad" to try a skin.
  bool get rewardedSkinEnabled => enabled && rewardedEnabled;

  /// Locked reciters can be opened with a rewarded ad. Off (or ads off for
  /// this user): every reciter is free (ReciterAccess).
  bool get rewardedReciterEnabled => enabled && rewardedEnabled;

  /// Downloading or sharing a premium gallery card asks for a rewarded ad.
  bool get rewardedGalleryEnabled => enabled && rewardedEnabled;

  /// "Download all" of the offline translation asks for a rewarded ad first.
  bool get rewardedTranslationEnabled => enabled && rewardedEnabled;

  /// "Watch an ad" for x2 hasanat.
  bool get rewardedPrayerX2Enabled => enabled && rewardedEnabled;

  InterstitialAd? _interstitialAd;
  DateTime? _interstitialLoadedAt;

  /// Waterfall tier of [_interstitialAd] (`inter_inapp_high`...), for
  /// analytics.
  String _interstitialPlacement = 'inter_inapp';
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
    // GDPR (EEA / UK): no ad request before the user answered. Consent from
    // an earlier session (or "not required") lets ads start at once, and
    // the status is refreshed meanwhile; on a first launch this waits for
    // the status (and the form, inside the EEA), at most a few seconds.
    final consent = ConsentService.instance;
    if (await consent.canRequestAds()) {
      unawaited(consent.gather());
    } else {
      await consent.gather();
      if (_initialized) return;
    }
    // Before awaiting the SDK: the splash builds right after this call, and
    // its banner must find the preload already registered. MainActivity has
    // started the SDK natively, and without mediation an ad may be requested
    // before initialization completes.
    // Our own phones get test ads in a local release build:
    // flutter build apk --release --dart-define=ADMOB_TEST_DEVICE_IDS=<id,id>
    // (ids from logcat "setTestDeviceIds"). Empty in store builds.
    const testDevices = String.fromEnvironment('ADMOB_TEST_DEVICE_IDS');
    if (testDevices.isNotEmpty) {
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(testDeviceIds: testDevices.split(',')),
      );
    }
    unawaited(AdPreloader.instance.preloadStartupAds());
    final status = await MobileAds.instance.initialize();
    _initialized = true;
    if (kDebugMode) {
      // Mediation adapters (Meta bidding): each should report ready.
      status.adapterStatuses.forEach(
        (name, s) =>
            debugPrint('[Ads] Adapter $name: ${s.state.name} ${s.description}'),
      );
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
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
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

  /// The in-app waterfall, highest floor first: `inter_inapp_high`, then the
  /// normal unit. Each one with no fill falls back to the next.
  List<(String, String)> _interTiers() => [
    (AdUnitIds.interstitialHigh, 'inter_inapp_high'),
    (AdUnitIds.interstitialNormal, 'inter_inapp'),
  ].where((t) => t.$1.isNotEmpty).toList();

  Future<void> loadInterstitial({int tier = 0}) async {
    if (!_initialized || !enabled || !interstitialEnabled) return;
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
    final tiers = _interTiers();
    if (tier >= tiers.length) return;
    final (adUnitId, placement) = tiers[tier];
    _interstitialLoading = true;
    final startedAt = DateTime.now();

    await InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('[Ads] Interstitial loaded');
          ad.onPaidEvent = AdRevenueLogger.callback(
            format: 'interstitial',
            placement: placement,
          );
          _interstitialLoading = false;
          _interstitialAd?.dispose();
          _interstitialAd = ad;
          _interstitialPlacement = placement;
          _interstitialLoadedAt = DateTime.now();
        },
        onAdFailedToLoad: (error) {
          _interstitialLoading = false;
          debugPrint('[Ads] Interstitial $placement failed: $error');
          AdEvents.loadFailed(
            format: 'interstitial',
            placement: placement,
            error: error,
            startedAt: startedAt,
          );
          if (tier + 1 < tiers.length) {
            unawaited(loadInterstitial(tier: tier + 1));
          }
        },
      ),
    );
  }

  bool _exitClaimed = false;

  /// Puts a loaded in-app interstitial in place, in tests.
  @visibleForTesting
  void debugSetInterstitial(InterstitialAd? ad) {
    _interstitialAd = ad;
    _interstitialLoadedAt = DateTime.now();
  }

  /// An interstitial is loaded and could show now (subject to AdPolicy).
  bool get interstitialReady => _interstitialAd != null;

  /// The page being opened over Home either shows its own exit
  /// interstitial later ([onToolExit] after Quran stops reciting) or must
  /// not get one (the athan screen): Home's next return skips its own.
  void claimNextExit() => _exitClaimed = true;

  /// Called by Home on each return from another page: [onToolExit] unless
  /// the page claimed its exit.
  Future<void> onReturnToHome() async {
    if (_exitClaimed) {
      _exitClaimed = false;
      return;
    }
    await onToolExit();
  }

  /// Called after the user closes a page back to Home (the in-app
  /// interstitial trigger, docs/ads_plan.md 2.4). Never waits for a load.
  Future<void> onToolExit() async {
    if (!enabled || !interstitialEnabled) return;
    // Something was finished in the tool: that break decides instead of the
    // every-Nth exit count.
    final pending = _takePendingBreak();
    if (pending != null) return onNaturalBreak(pending);
    if (!AdPolicy.instance.onToolExit()) {
      _logPolicySkip('inter_tool_exit');
      return;
    }
    _dropStaleInterstitial();
    // Loaded when the page opened (warmInterstitial); a load started now
    // would only be ready after the moment has passed.
    if (_interstitialAd == null) {
      _logOpportunity('inter_tool_exit', 'not_loaded');
      return;
    }
    await showInterstitial(opportunity: 'inter_tool_exit');
  }

  /// A tool (or "More") was tapped on Home or in "More": the in-app
  /// interstitial first, under the same gaps as on the way back to Home,
  /// then [open] once it is closed. Without one (gap, not loaded) [open]
  /// runs at once: the tap never waits for a load.
  Future<void> beforeTool(
    VoidCallback open, {
    String placement = 'inter_tool_open',
  }) async {
    if (!enabled || !interstitialEnabled) return open();
    if (!AdPolicy.instance.onToolExit()) {
      _logPolicySkip(placement);
      return open();
    }
    final shown = await showInterstitial(
      onClosed: open,
      opportunity: placement,
    );
    if (!shown) open();
  }

  // ------------------------------------------------ interstitial after splash

  InterstitialAd? _splashInter;
  DateTime? _splashInterLoadedAt;
  Completer<bool>? _splashInterLoading;

  /// The splash has moved on: an ad loading late goes to the in-app slot.
  bool _splashPassed = false;

  /// `inter_splash_on_off` (forced on in debug, like the other formats).
  bool get splashInterEnabled =>
      enabled && sl<RemoteConfigService>().interSplashOn;

  /// Starts loading the interstitial shown after the splash, from the
  /// launch preload (AdPreloader.preloadStartupAds). The caller has checked
  /// it is not the first launch; this checks the switch and that AdPolicy
  /// may still show one today, so none loads only to be thrown away.
  void prepareSplashInter() {
    if (!splashInterEnabled) return;
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
    if (!AdPolicy.instance.mayShowThisSession(FullscreenAd.interAfterSplash)) {
      debugPrint('[Ads] Splash interstitial not loaded: AdPolicy');
      return;
    }
    if (_splashInter != null || _splashInterLoading != null) return;
    // No unit of its own in AdMob yet: the in-app one.
    final adUnitId = AdUnitIds.interstitialNormal;
    if (adUnitId.isEmpty) return;
    final completer = Completer<bool>();
    _splashInterLoading = completer;
    final startedAt = DateTime.now();
    unawaited(
      InterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            debugPrint('[Ads] Splash interstitial loaded');
            ad.onPaidEvent = AdRevenueLogger.callback(
              format: 'interstitial',
              placement: 'inter_splash',
            );
            _splashInter?.dispose();
            _splashInter = ad;
            _splashInterLoadedAt = DateTime.now();
            _splashInterLoading = null;
            completer.complete(true);
            if (_splashPassed) releaseSplashInter();
          },
          onAdFailedToLoad: (error) {
            debugPrint('[Ads] Splash interstitial failed: $error');
            AdEvents.loadFailed(
              format: 'interstitial',
              placement: 'inter_splash',
              error: error,
              startedAt: startedAt,
            );
            _splashInterLoading = null;
            completer.complete(false);
          },
        ),
      ),
    );
  }

  /// Called as the splash ends (not on the first launch, not when an app
  /// open ad showed at launch): waits up to [wait] for the ad loading since
  /// launch and shows it when AdPolicy allows (caps, the gaps after an app
  /// open ad or another interstitial, never over the adhan screen). Never
  /// starts a load of its own. True when it showed; the caller then opens
  /// the next screen under it.
  Future<bool> showSplashInter(Duration wait) async {
    final shown = await _showSplashInter(wait);
    if (!shown) releaseSplashInter();
    return shown;
  }

  Future<bool> _showSplashInter(Duration wait) async {
    const placement = 'inter_splash';
    if (!splashInterEnabled) return false;
    final blocked = AdPolicy.instance.blockReason(
      FullscreenAd.interAfterSplash,
    );
    if (blocked != null) {
      debugPrint('[Ads] Splash interstitial skipped: $blocked');
      _logOpportunity(placement, AdEvents.reasonCode(blocked));
      return false;
    }
    final loading = _splashInterLoading;
    if (_splashInter == null && loading != null) {
      await loading.future.timeout(wait, onTimeout: () => false);
    }
    final ad = _splashInter;
    if (ad == null || _isStale(_splashInterLoadedAt)) {
      _logOpportunity(placement, 'not_loaded');
      return false;
    }
    if (_isShowingFullScreenAd || _rewardedJustClosed) {
      _logOpportunity(placement, 'other_ad_up');
      return false;
    }
    // Checked again: the wait may have crossed into the adhan screen.
    final late = AdPolicy.instance.blockReason(FullscreenAd.interAfterSplash);
    if (late != null) {
      _logOpportunity(placement, AdEvents.reasonCode(late));
      return false;
    }
    _splashInter = null;
    _isShowingFullScreenAd = true;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        _isShowingFullScreenAd = false;
        ad.dispose();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        debugPrint('[Ads] Splash interstitial show failed: $error');
        AdEvents.showFailed(
          format: 'interstitial',
          placement: placement,
          error: error,
        );
      },
      onAdClicked: (_) =>
          AdEvents.tapped(format: 'interstitial', placement: placement),
    );
    _logOpportunity(placement, 'shown');
    AdPolicy.instance.record(FullscreenAd.interAfterSplash);
    debugPrint('[Ads] Splash interstitial showing');
    ad.show();
    return true;
  }

  /// The splash went on without its interstitial (an app open ad showed,
  /// a cap or gap blocked it): it becomes the in-app one for the next tool
  /// exit when that slot is empty, instead of expiring unseen (show rate).
  void releaseSplashInter() {
    _splashPassed = true;
    final ad = _splashInter;
    if (ad == null) return;
    _splashInter = null;
    if (_interstitialAd != null || !interstitialEnabled) {
      ad.dispose();
      return;
    }
    ad.onPaidEvent = AdRevenueLogger.callback(
      format: 'interstitial',
      placement: 'inter_inapp',
    );
    _interstitialAd = ad;
    _interstitialPlacement = 'inter_inapp';
    _interstitialLoadedAt = _splashInterLoadedAt;
  }

  void _logOpportunity(
    String placement,
    String result, {
    String format = 'interstitial',
  }) => AdEvents.opportunity(
    format: format,
    placement: placement,
    result: result,
  );

  /// Logs why AdPolicy said no, unless it was only not the Nth event.
  void _logPolicySkip(String placement, {String format = 'interstitial'}) {
    final reason = AdPolicy.instance.lastSkip;
    if (reason == null || reason == AdPolicy.everyNSkip) return;
    _logOpportunity(placement, AdEvents.reasonCode(reason), format: format);
  }

  static String _breakPlacement(InterBreak kind) =>
      'inter_${kind.name.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}')}';

  InterstitialAd? _prayerDoneAd;
  bool _prayerDoneLoading = false;
  DateTime? _prayerDoneLoadedAt;

  bool get prayerDoneInterstitialEnabled =>
      enabled && sl<RemoteConfigService>().adsInterInApp;

  /// Loads the after-prayer interstitial (its own unit, `inter_prayer_done`).
  Future<void> loadPrayerDoneInterstitial() async {
    if (!_initialized || !prayerDoneInterstitialEnabled) return;
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
    if (_prayerDoneAd != null && !_isStale(_prayerDoneLoadedAt)) return;
    if (_prayerDoneLoading) return;
    _prayerDoneAd?.dispose();
    _prayerDoneAd = null;
    final adUnitId = AdUnitIds.interstitialPrayerDone;
    if (adUnitId.isEmpty) return;
    _prayerDoneLoading = true;
    final startedAt = DateTime.now();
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
          AdEvents.loadFailed(
            format: 'interstitial',
            placement: 'inter_prayer_done',
            error: error,
            startedAt: startedAt,
          );
        },
      ),
    );
  }

  /// Called as a prayer of today is marked, before its popup opens: loads
  /// the after-prayer interstitial only when this mark is one that may show
  /// it, so it is ready when the popup closes a few seconds later.
  void warmPrayerDone() {
    _rewardedSinceWarm = false;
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
    // A rewarded ad watched in the popup (x2 points) is enough for this
    // prayer: never a second full screen ad right after it, in any build.
    if (_rewardedSinceWarm || _rewardedJustClosed) {
      debugPrint('[Ads] Prayer done interstitial skipped: rewarded watched');
      _logOpportunity('inter_prayer_done', 'after_rewarded');
      return false;
    }
    if (!AdPolicy.instance.onPrayerDone()) {
      _logPolicySkip('inter_prayer_done');
      return false;
    }
    final ad = _prayerDoneAd;
    if (ad == null || _isStale(_prayerDoneLoadedAt) || _isShowingFullScreenAd) {
      _logOpportunity(
        'inter_prayer_done',
        _isShowingFullScreenAd && ad != null ? 'other_ad_up' : 'not_loaded',
      );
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
        AdEvents.showFailed(
          format: 'interstitial',
          placement: 'inter_prayer_done',
          error: error,
        );
      },
      onAdClicked: (_) => AdEvents.tapped(
        format: 'interstitial',
        placement: 'inter_prayer_done',
      ),
    );
    _logOpportunity('inter_prayer_done', 'shown');
    AdPolicy.instance.record(FullscreenAd.interPrayerDone);
    await _notice();
    ad.show();
    return true;
  }

  /// A rewarded ad was shown since the last prayer mark (warmPrayerDone).
  bool _rewardedSinceWarm = false;
  DateTime? _rewardedClosedAt;

  InterBreak? _pendingBreak;
  DateTime? _pendingBreakAt;

  /// Something was just finished inside a tool (a Tasbih goal, a gallery
  /// card saved or shared, today's Khatm portion). Nothing shows now: the
  /// next exit of the tool back to Home counts as that natural break.
  /// Loads the interstitial meanwhile so it is ready by then.
  void noteBreak(InterBreak kind) {
    if (!enabled || !interstitialEnabled) return;
    _pendingBreak = kind;
    _pendingBreakAt = DateTime.now();
    if (!_initialized || !OfflineGate.instance.online.value) return;
    final policy = AdPolicy.instance;
    if (!policy.mayShowThisSession(FullscreenAd.interInApp) ||
        !policy.nextBreakTriggers(kind)) {
      return;
    }
    _dropStaleInterstitial();
    if (_interstitialAd != null || _interstitialLoading) return;
    unawaited(loadInterstitial());
  }

  /// The pending break, if it is recent (a stale one would show an ad on a
  /// later, unrelated exit). Cleared either way.
  InterBreak? _takePendingBreak() {
    final kind = _pendingBreak;
    final at = _pendingBreakAt;
    _pendingBreak = null;
    _pendingBreakAt = null;
    if (kind == null || at == null) return null;
    return DateTime.now().difference(at).inMinutes < 30 ? kind : null;
  }

  /// A natural break in the app (see [InterBreak]): shows the in-app
  /// interstitial when AdPolicy allows it. Never waits
  /// for a load.
  Future<void> onNaturalBreak(InterBreak kind) async {
    if (!enabled || !interstitialEnabled) return;
    final placement = _breakPlacement(kind);
    if (!AdPolicy.instance.onNaturalBreak(kind)) {
      _logPolicySkip(placement);
      return;
    }
    _dropStaleInterstitial();
    if (_interstitialAd == null) {
      _logOpportunity(placement, 'not_loaded');
      return;
    }
    await showInterstitial(opportunity: placement);
  }

  /// Whether a rewarded ad was watched in the last 60 s: no interstitial
  /// right after the user chose to watch one. Checked in every build, debug
  /// included, unlike the other frequency rules.
  bool get _rewardedJustClosed {
    final at = _rewardedClosedAt;
    if (at == null) return false;
    return DateTime.now().difference(at).inSeconds < 60;
  }

  /// [opportunity]: the placement to log an `ad_opportunity` for.
  Future<bool> showInterstitial({
    VoidCallback? onClosed,
    String? opportunity,
  }) async {
    void skip(String result) {
      if (opportunity != null) _logOpportunity(opportunity, result);
    }

    if (_dropStaleInterstitial()) {
      skip('not_loaded');
      return false;
    }
    if (_rewardedJustClosed) {
      skip('after_rewarded');
      return false;
    }
    if (_isShowingFullScreenAd || _interstitialAd == null) {
      skip(_interstitialAd == null ? 'not_loaded' : 'other_ad_up');
      return false;
    }
    final ad = _interstitialAd!;
    final placement = _interstitialPlacement;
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
        AdEvents.showFailed(
          format: 'interstitial',
          placement: placement,
          error: error,
        );
        onClosed?.call();
      },
      onAdClicked: (_) =>
          AdEvents.tapped(format: 'interstitial', placement: placement),
    );
    skip('shown');
    AdPolicy.instance.record(FullscreenAd.interInApp);
    await _notice();
    ad.show();
    return true;
  }

  /// Set by the app: where the "Loading ad" notice is shown.
  GlobalKey<NavigatorState>? navigatorKey;

  /// A short "Loading ad" screen before an interstitial,
  /// so it never appears by surprise. Just a notice: nothing to tap.
  Future<void> _notice() async {
    final overlay = navigatorKey?.currentState?.overlay;
    if (overlay == null) return;
    final entry = OverlayEntry(builder: (context) => const AdNotice());
    overlay.insert(entry);
    await Future<void>.delayed(RemoteConfigService.interNotice);
    // Stays up while the ad's own screen slides in, so the page behind does
    // not flash in between.
    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 600), entry.remove),
    );
  }

  /// Loads the "x2 after a prayer" rewarded ad ahead of time, so the
  /// prayer popup can offer it at once. Home calls it when it is reached
  /// and on each return to the app (a rewarded ad expires after an hour),
  /// only while a prayer of today is still to be marked.
  void preloadPrayerX2() {
    if (!_initialized || !rewardedPrayerX2Enabled) return;
    if (!OfflineGate.instance.online.value) return;
    if (!AdPolicy.instance.canShowRewarded()) return;
    unawaited(loadRewarded(RewardedPlacement.prayerX2));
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
    // No ad requests offline.
    if (!OfflineGate.instance.online.value) return false;
    _dropStaleRewarded(placement);
    if (_rewarded[placement] != null) return true;
    final adUnitId = AdUnitIds.rewarded(placement);
    if (adUnitId.isEmpty) return false;

    var loading = _rewardedLoading[placement];
    if (loading == null) {
      final completer = Completer<bool>();
      loading = completer;
      _rewardedLoading[placement] = completer;
      final startedAt = DateTime.now();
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
              AdEvents.loadFailed(
                format: 'rewarded',
                placement: 'rewarded_${placement.name}',
                error: error,
                startedAt: startedAt,
              );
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
    _rewardedSinceWarm = true;
    final name = 'rewarded_${placement.name}';
    var earned = false;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        AdEvents.rewardedClosed(placement: name, rewarded: earned);
        _isShowingFullScreenAd = false;
        _rewardedClosedAt = DateTime.now();
        // The cooldown runs from the close, not the start: a 30 s video
        // would otherwise use up most of it.
        AdPolicy.instance.recordRewardedClosed();
        ad.dispose();
        onClosed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingFullScreenAd = false;
        ad.dispose();
        debugPrint('[Ads] Rewarded show failed: $error');
        AdEvents.showFailed(format: 'rewarded', placement: name, error: error);
        onClosed?.call();
      },
      onAdClicked: (_) => AdEvents.tapped(format: 'rewarded', placement: name),
    );
    ad.show(
      onUserEarnedReward: (_, reward) {
        earned = true;
        onRewarded(reward);
      },
    );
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
    if (!OfflineGate.instance.online.value) return; // No ad requests offline.
    final adUnitId = AdUnitIds.appOpen;
    if (adUnitId.isEmpty || _appOpenAd != null || _appOpenLoading) return;
    _appOpenLoading = true;
    final startedAt = DateTime.now();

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
          AdEvents.loadFailed(
            format: 'app_open',
            placement: 'app_open',
            error: error,
            startedAt: startedAt,
          );
        },
      ),
    );
  }

  /// The full screen ad of a cold start (Remote Config `splash_ad_format`):
  /// waits up to [wait] for the app open ad loaded at launch, then shows it.
  /// False when none came in time (the splash may show its native instead).
  Future<bool> showAppOpenAtLaunch(Duration wait) async {
    const placement = 'app_open_splash';
    final blocked = AdPolicy.instance.blockReason(FullscreenAd.appOpen);
    if (blocked != null || !enabled || !appOpenEnabled) {
      debugPrint('[Ads] Launch app open skipped: ${blocked ?? 'off'}');
      _logOpportunity(
        placement,
        blocked == null ? 'rc_off' : AdEvents.reasonCode(blocked),
        format: 'app_open',
      );
      return false;
    }
    final deadline = DateTime.now().add(wait);
    // Ads may still be starting (consent first); the launch load usually
    // comes from initialize(), else start one as soon as it can.
    while (!_appOpenFresh && DateTime.now().isBefore(deadline)) {
      if (_initialized && !_appOpenLoading && _appOpenAd == null) {
        unawaited(loadAppOpen());
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    return showAppOpenIfAvailable(placement: placement);
  }

  Future<bool> showAppOpenIfAvailable({String placement = 'app_open'}) async {
    void log(String result) =>
        _logOpportunity(placement, result, format: 'app_open');
    // The policy first, so a blocked return is logged as blocked even when
    // no ad was loaded for it.
    final blockedFirst = AdPolicy.instance.blockReason(FullscreenAd.appOpen);
    if (blockedFirst != null) {
      log(AdEvents.reasonCode(blockedFirst));
    } else if (_isShowingFullScreenAd || _appOpenAd == null) {
      log(_appOpenAd == null ? 'not_loaded' : 'other_ad_up');
    }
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
      log('not_loaded');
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
        AdEvents.showFailed(
          format: 'app_open',
          placement: 'app_open',
          error: error,
        );
      },
      onAdClicked: (_) =>
          AdEvents.tapped(format: 'app_open', placement: 'app_open'),
    );
    log('shown');
    debugPrint('[Ads] App open showing');
    ad.show();
    AdPolicy.instance.record(FullscreenAd.appOpen);
    return true;
  }

  void dispose() {
    _interstitialAd?.dispose();
    _splashInter?.dispose();
    _splashInter = null;
    for (final ad in _rewarded.values) {
      ad.dispose();
    }
    _appOpenAd?.dispose();
    _interstitialAd = null;
    _rewarded.clear();
    _appOpenAd = null;
  }
}
