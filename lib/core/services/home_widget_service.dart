import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../language/generated/app_localizations.dart';

/// One prayer for the home screen widget.
class HomeWidgetPrayer {
  const HomeWidgetPrayer({required this.name, required this.time});

  final String name;
  final DateTime time;

  Map<String, Object> toJson() => {
    'name': name,
    'at': time.millisecondsSinceEpoch,
  };
}

/// Hands prayer times to the native home screen widget (Android only).
///
/// The widget runs without the app, so it gets several days of times at once
/// and picks the next prayer itself.
class HomeWidgetService {
  HomeWidgetService._();

  static final HomeWidgetService instance = HomeWidgetService._();

  static const MethodChannel _channel = MethodChannel(
    'com.noorquran.app/home_widget',
  );

  String? _lastPayload;

  /// Whether this platform has the widget at all.
  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Asks the launcher to place the widget. False when the launcher cannot
  /// do it from the app (the user then adds it from the widget list).
  Future<bool> requestPin() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('requestPin') ?? false;
    } catch (e) {
      debugPrint('Could not request the home widget: $e');
      return false;
    }
  }

  /// Whether the launcher can place the widget from inside the app.
  Future<bool> canPin() => _ask('canPin');

  /// Whether the widget is already on the home screen.
  Future<bool> hasWidget() => _ask('hasWidget');

  Future<bool> _ask(String method) async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>(method) ?? false;
    } catch (e) {
      debugPrint('Home widget $method failed: $e');
      return false;
    }
  }

  /// Hands the "Ayah of the day" widget its verses (JSON).
  Future<void> updateVerses(String payload) async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<bool>('updateVerses', {'payload': payload});
    } catch (e) {
      debugPrint('Could not update the verse widget: $e');
    }
  }

  /// Hive key (onboarding box) for the countdown notification switch.
  static const countdownKey = 'countdown_notification';

  /// Turns the ongoing next-prayer countdown notification on or off.
  Future<void> setCountdownNotification(bool enabled) async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<bool>('setCountdownNotification', {
        'enabled': enabled,
      });
    } catch (e) {
      debugPrint('Could not switch the countdown notification: $e');
    }
  }

  /// [days] holds each day's five prayers in order, starting with today.
  Future<void> update({
    required AppLocalizations l10n,
    required String location,
    required List<List<HomeWidgetPrayer>> days,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    if (days.isEmpty) return;
    final payload = jsonEncode({
      'location': location,
      'nextLabel': l10n.nextPrayer,
      'days': [
        for (final day in days) [for (final prayer in day) prayer.toJson()],
      ],
    });
    // The provider recomputes often with the same result.
    if (payload == _lastPayload) return;
    try {
      await _channel.invokeMethod<bool>('update', {'payload': payload});
      _lastPayload = payload;
    } catch (e) {
      debugPrint('Could not update the home widget: $e');
    }
  }
}
