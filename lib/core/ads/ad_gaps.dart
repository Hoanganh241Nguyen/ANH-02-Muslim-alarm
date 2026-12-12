import 'dart:async';

/// The minimum gaps between two full screen ads, as pure rules (no Remote
/// Config, no storage) so they can be unit tested. AdPolicy feeds them the
/// last show times it keeps and the Remote Config values:
///
/// * [interInterSeconds], `gap_inter_inter`: no interstitial this soon after
///   another interstitial;
/// * [interOpenSeconds], `gap_inter_open`: no interstitial this soon after an
///   app open ad, and no app open ad this soon after an interstitial.
///
/// Two app open ads are kept apart by AdPolicy itself
/// (`app_open_cooldown_seconds`).
///
/// 0 (or less) turns a gap off.
abstract final class AdGaps {
  static const interInter = 'inter-inter gap';
  static const appOpenThenInter = 'app open-inter gap';
  static const interThenAppOpen = 'inter-app open gap';

  /// Why a full screen ad cannot show yet because of a gap, or null.
  /// [isInter]: the ad is an interstitial; [isAppOpen]: an app open ad.
  static String? block({
    required bool isInter,
    required bool isAppOpen,
    required DateTime now,
    DateTime? lastInter,
    DateTime? lastAppOpen,
    required int interInterSeconds,
    required int interOpenSeconds,
  }) {
    // A last show "in the future" means the clock was moved back: it does
    // not block, or no ad would show until the clock caught up.
    bool within(DateTime? last, int seconds) {
      if (seconds <= 0 || last == null) return false;
      final since = now.difference(last);
      return !since.isNegative && since < Duration(seconds: seconds);
    }

    if (isInter) {
      if (within(lastInter, interInterSeconds)) return interInter;
      if (within(lastAppOpen, interOpenSeconds)) return appOpenThenInter;
    }
    if (isAppOpen && within(lastInter, interOpenSeconds)) {
      return interThenAppOpen;
    }
    return null;
  }
}

/// Home's native after an interstitial (docs/ads_plan.md 2.4b):
///
/// * back on Home with an interstitial on the way: no native, only the
///   banner; once the user has stayed on Home for [hold]
///   (`RemoteConfigService.homeNativeAfterInter`), the native may load again
///   ([onReady] is called);
/// * back on Home without an interstitial: the native as usual;
/// * leaving Home cancels the wait (the next return decides again).
class HomeNativeInterGate {
  HomeNativeInterGate({required this.onReady});

  /// Called when the hold after an interstitial is over.
  void Function() onReady;

  Timer? _timer;
  bool _skip = false;

  /// True while Home must keep to its banner because of an interstitial.
  bool get skipNative => _skip;

  /// Whether the hold is still running.
  bool get waiting => _timer?.isActive ?? false;

  /// The user is back on Home; [interShown]: an interstitial showed on the
  /// way back.
  void onReturn({required bool interShown, required Duration hold}) {
    _timer?.cancel();
    _timer = null;
    if (!interShown || hold <= Duration.zero) {
      _skip = false;
      return;
    }
    _skip = true;
    _timer = Timer(hold, () {
      _timer = null;
      _skip = false;
      onReady();
    });
  }

  /// An interstitial is on screen over Home: no native, and no hold yet;
  /// call [onReturn] once it is closed, so the hold counts time on Home.
  void holdWhileAdUp() {
    _timer?.cancel();
    _timer = null;
    _skip = true;
  }

  /// The user left Home for another page.
  void onLeave() {
    _timer?.cancel();
    _timer = null;
    _skip = false;
  }
}
