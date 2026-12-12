import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../injection_container.dart' as di;
import '../ads/ads_service.dart';
import '../services/analytics_service.dart';
import '../services/remote_config_service.dart';

/// Offline mode. The app earns from ads, which cannot load offline, so the
/// extra tools ([RemoteConfigService.offlineGatedFeatures]) wait for a
/// connection. Worship never does: Quran, downloaded audio, Tasbih, prayer
/// times and the adhan, Qibla, Azkar, the 99 Names and the calendar always
/// work. Users without ads (Premium, remove ads) are never gated.
class OfflineGate with WidgetsBindingObserver {
  OfflineGate._();

  static final OfflineGate instance = OfflineGate._();

  /// Whether the internet is reachable. Starts true so nothing flashes
  /// "offline" before the first check.
  final ValueNotifier<bool> online = ValueNotifier(true);

  StreamSubscription<List<ConnectivityResult>>? _sub;
  Timer? _retry;
  bool _loggedThisSession = false;

  Future<void> start() async {
    WidgetsBinding.instance.addObserver(this);
    _sub ??= Connectivity().onConnectivityChanged.listen((_) => check());
    await check();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(check());
  }

  /// Checks again now: a network interface alone is not enough (captive
  /// Wi-Fi, no data plan), so a DNS lookup confirms it.
  Future<bool> check() async {
    var reachable = false;
    try {
      final types = await Connectivity().checkConnectivity();
      if (types.any((t) => t != ConnectivityResult.none)) {
        final r = await InternetAddress.lookup(
          'dns.google',
        ).timeout(const Duration(seconds: 3));
        reachable = r.isNotEmpty && r.first.rawAddress.isNotEmpty;
      }
    } catch (_) {
      reachable = false;
    }
    _set(reachable);
    return reachable;
  }

  void _set(bool value) {
    online.value = value;
    _retry?.cancel();
    if (!value) {
      // Some networks come back without a connectivity event.
      _retry = Timer(const Duration(seconds: 20), check);
      if (!_loggedThisSession) {
        _loggedThisSession = true;
        AnalyticsService().trackEvent(
          'app_offline',
          params: {'gate_on': _gateOn ? 1 : 0},
        );
      }
    }
  }

  RemoteConfigService get _rc => di.sl<RemoteConfigService>();

  // The first check runs alongside Remote Config's startup (main.dart), so
  // it may finish before the service is registered.
  bool get _gateOn =>
      di.sl.isRegistered<RemoteConfigService>() && _rc.offlineGateOn;

  static const _channel = MethodChannel('com.noorquran.app/location');

  /// Opens Android's Internet panel (or network settings). Coming back to
  /// the app checks the connection again (see [didChangeAppLifecycleState]).
  Future<void> openNetworkSettings() async {
    AnalyticsService().trackButtonTap('offline', 'open_network_settings');
    try {
      await _channel.invokeMethod<bool>('openNetworkSettings');
    } catch (_) {}
  }

  /// Whether offline mode limits the app right now.
  bool get gating => !online.value && _gateOn && AdsService.instance.enabled;

  /// Whether [feature] waits for a connection right now.
  bool blocks(String feature) =>
      gating && RemoteConfigService.offlineGatedFeatures.contains(feature);
}

/// Feature ids used with [OfflineGate.blocks] and Remote Config.
abstract final class OfflineFeature {
  static const gallery = 'gallery';
  static const khatm = 'khatm';
  static const zakat = 'zakat';
  static const qada = 'qada';
  static const ramadan = 'ramadan';
  static const fasting = 'fasting';
  static const skins = 'skins';
  static const qibla = 'qibla';
  static const names = 'names';
  static const calendar = 'calendar';
  static const tasbih = 'tasbih';
  static const message = 'message';
  static const azkar = 'azkar';
  static const guide = 'guide';
}
