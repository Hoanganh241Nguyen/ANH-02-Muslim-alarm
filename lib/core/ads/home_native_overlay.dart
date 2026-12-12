import 'dart:async';

import 'package:flutter/material.dart';

import 'ad_collapse_button.dart';
import 'ad_gaps.dart';
import 'ad_preloader.dart';
import 'ad_shimmer.dart';
import 'ad_unit_ids.dart';
import 'ads_service.dart';
import 'base_native_ad.dart';
import '../offline/offline_gate.dart';

/// Where the Home native stands, so Main can lay out around it.
enum HomeNativeStatus {
  /// Still loading: Home's bottom banner waits, so two ads never stack.
  pending,

  /// On screen at the bottom: Home's content keeps clear of it.
  showing,

  /// Closed, failed or off: the bottom banner takes over.
  done,
}

/// A large native ad pinned to the bottom of Main (Home), on top of the
/// page, with a collapse button. Home's content stays visible above it and
/// scrolls clear of it; Home's banner only comes once it is gone, so the two
/// ads never overlap (a covered banner would count hidden impressions).
///
/// Nothing shows until the ad has loaded: while it loads, or when it fails
/// or is turned off, Main stays fully usable. Main rebuilds it (with a new
/// key) each time the user comes back to Home from another page, but it only
/// comes back once [minGapAfterClose] has passed since the user closed it.
class HomeNativeOverlay extends StatefulWidget {
  const HomeNativeOverlay({super.key});

  static final ValueNotifier<HomeNativeStatus> status = ValueNotifier(
    HomeNativeStatus.pending,
  );

  /// The "high" template: header, media and full-width CTA.
  static const double adHeight = 300;

  /// Height Home must keep free at its bottom while the ad shows.
  static const double reservedHeight = adHeight + 8;

  /// After the user collapses the ad, it stays away at least this long, even
  /// if they leave Home and come back sooner: the banner shows meanwhile,
  /// and a fresh native loads and shows once the gap is over.
  static const Duration minGapAfterClose = Duration(seconds: 50);

  static DateTime? _lastClosedByUser;

  /// Main tells it when an interstitial showed on the way back to Home: no
  /// native then, only the banner, until the user has stayed on Home for
  /// [RemoteConfigService.homeNativeAfterInter] (Main sets [HomeNativeInterGate.onReady]
  /// to bring the native back). Leaving Home clears it.
  static final HomeNativeInterGate interGate = HomeNativeInterGate(
    onReady: () {},
  );

  static bool get skipNext => interGate.skipNative;

  /// What a new overlay starts as: pending (it will try to load) unless ads
  /// are off or the user closed the last one under [minGapAfterClose] ago.
  static HomeNativeStatus initialStatus() {
    if (!AdsService.instance.enabled ||
        skipNext ||
        !OfflineGate.instance.online.value) {
      return HomeNativeStatus.done;
    }
    return _gapLeft() > Duration.zero
        ? HomeNativeStatus.done
        : HomeNativeStatus.pending;
  }

  /// Time until the native may show again after the user closed it.
  static Duration _gapLeft() {
    final closed = _lastClosedByUser;
    if (closed == null) return Duration.zero;
    final left = minGapAfterClose - DateTime.now().difference(closed);
    return left.isNegative ? Duration.zero : left;
  }

  /// If the ad has not loaded by then, give the slot to the banner.
  static const Duration _loadTimeout = Duration(seconds: 12);

  /// Dialogs and sheets open above every layer of the page, so Home's
  /// startup prompts (widget suggestion, daily message, battery) wait here
  /// until the ad is closed, failed or never showed, instead of covering it.
  /// False if it is still up after [max] (the prompt is then skipped).
  static Future<bool> waitUntilDone({
    Duration max = const Duration(minutes: 3),
  }) async {
    if (status.value == HomeNativeStatus.done) return true;
    final done = Completer<void>();
    void listener() {
      if (status.value == HomeNativeStatus.done && !done.isCompleted) {
        done.complete();
      }
    }

    status.addListener(listener);
    try {
      await done.future.timeout(max);
      return true;
    } on TimeoutException {
      return false;
    } finally {
      status.removeListener(listener);
    }
  }

  @override
  State<HomeNativeOverlay> createState() => _HomeNativeOverlayState();
}

class _HomeNativeOverlayState extends State<HomeNativeOverlay> {
  Timer? _timeout;
  Timer? _gapTimer;
  Timer? _leaveTimer;

  /// The card slides down and fades before the slot is given up, so a
  /// failed load (or a close) does not make the shimmer vanish in one frame.
  bool _leaving = false;

  /// A failed load: BaseNativeAd drops its shimmer at once, so the card
  /// shows its own shimmer while it slides out.
  bool _leavingFromShimmer = false;

  static const Duration _leaveDuration = Duration(milliseconds: 280);

  HomeNativeStatus get _status => HomeNativeOverlay.status.value;

  set _status(HomeNativeStatus value) {
    if (HomeNativeOverlay.status.value == value) return;
    HomeNativeOverlay.status.value = value;
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    // Main sets this before building a new overlay; same value, so no
    // listener fires during the build.
    HomeNativeOverlay.status.value = HomeNativeOverlay.initialStatus();
    if (_status == HomeNativeStatus.pending) {
      _startLoadTimeout();
      return;
    }
    // Back on Home before the gap since the last close is over: the banner
    // shows for now, and the native loads once the gap ends.
    final left = HomeNativeOverlay._gapLeft();
    if (AdsService.instance.enabled && left > Duration.zero) {
      _gapTimer = Timer(left, _showAfterGap);
    }
  }

  void _showAfterGap() {
    // Another page is on top: Main rebuilds the overlay when the user
    // comes back, so there is nothing to do now.
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    _status = HomeNativeStatus.pending;
    _startLoadTimeout();
  }

  void _startLoadTimeout() {
    _timeout?.cancel();
    _timeout = Timer(HomeNativeOverlay._loadTimeout, () {
      if (_status == HomeNativeStatus.pending) _close();
    });
  }

  @override
  void dispose() {
    _timeout?.cancel();
    _gapTimer?.cancel();
    _leaveTimer?.cancel();
    super.dispose();
  }

  void _close() {
    _timeout?.cancel();
    if (_leaving || _status == HomeNativeStatus.done) return;
    // The slot is given up at once (Home eases its padding back and the
    // banner starts) while the card slides out on top.
    _leavingFromShimmer = _status == HomeNativeStatus.pending;
    if (mounted) _leaving = true;
    _status = HomeNativeStatus.done;
    if (!mounted) return;
    _leaveTimer = Timer(_leaveDuration, () {
      if (mounted) setState(() => _leaving = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_status == HomeNativeStatus.done && !_leaving) {
      return const SizedBox.shrink();
    }
    return Align(
      alignment: Alignment.bottomCenter,
      child: IgnorePointer(
        ignoring: _leaving,
        child: AnimatedSlide(
          offset: _leaving ? const Offset(0, .35) : Offset.zero,
          duration: _leaveDuration,
          curve: Curves.easeInCubic,
          child: AnimatedOpacity(
            opacity: _leaving ? 0 : 1,
            duration: _leaveDuration,
            curve: Curves.easeIn,
            child: DecoratedBox(
              // The card (shimmer while loading, then the ad) is there from the
              // start of the round.
              decoration: BoxDecoration(
                color: kAdBackground,
                borderRadius: kPinnedAdRadius,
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
                  if (_leaving && _leavingFromShimmer)
                    AdShimmer(
                      height: HomeNativeOverlay.adHeight,
                      borderRadius: kPinnedAdRadius,
                      layout: AdShimmerLayout.high,
                      headerEndInset: HomeNativeOverlayLayout.headerEndInset,
                    )
                  else
                    BaseNativeAd(
                      type: ScreenAds.home,
                      height: HomeNativeOverlay.adHeight,
                      decoration: BoxDecoration(
                        color: kAdBackground,
                        borderRadius: kPinnedAdRadius,
                      ),
                      // The launch preload is a single request; one bad response
                      // used to leave Home with only its banner for the session.
                      retries: 2,
                      onLoaded: () {
                        _timeout?.cancel();
                        _status = HomeNativeStatus.showing;
                      },
                      onUnavailable: _close,
                    ),
                  // Over the shimmer too, so the user can put the ad away
                  // without waiting for it to load.
                  AdCollapseButton(
                    onTap: () {
                      HomeNativeOverlay._lastClosedByUser = DateTime.now();
                      _close();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The strip of the system navigation bar under a pinned native, in the ad's
/// color: the card reaches the bottom edge of the screen while its call to
/// action stays clear of the system's buttons and gestures.
class PinnedAdFooter extends StatelessWidget {
  const PinnedAdFooter({super.key});

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: kAdBackground,
    child: SafeArea(top: false, child: const SizedBox(width: double.infinity)),
  );
}
