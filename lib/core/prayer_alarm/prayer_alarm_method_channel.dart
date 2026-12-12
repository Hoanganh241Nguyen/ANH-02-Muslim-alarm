import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'prayer_alarm_model.dart';

class PrayerAlarmMethodChannel {
  static const MethodChannel _channel = MethodChannel(
    'com.h01.muslim_alarm/alarm',
  );

  Future<void> schedule(PrayerAlarmModel alarm, {String? body}) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('scheduleNativeAlarm', {
      ...alarm.toJson(),
      'body': body ?? alarm.prayerNameLocalized,
      'payload': alarm.prayerName,
      'triggerAtMillis': alarm.scheduledTime.millisecondsSinceEpoch,
    });
  }

  Future<void> cancel(int id) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('cancelNativeAlarm', {'id': id});
  }

  Future<void> cancelAll() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('cancelAllNativeAlarms');
  }

  Future<void> snooze(PrayerAlarmModel alarm) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('snoozeNativeAlarm', alarm.toJson());
  }

  /// Stops this athan and sets its prayer to vibrate from now on (native
  /// keeps the choice until the app saves it, see takePendingVibratePrayers).
  Future<void> vibrateOnly(PrayerAlarmModel alarm) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('vibrateOnlyPrayer', alarm.toJson());
  }

  /// Prayers switched to "vibrate only" from an athan since the last call.
  Future<List<String>> takePendingVibratePrayers() async {
    if (defaultTargetPlatform != TargetPlatform.android) return const [];
    try {
      final list = await _channel.invokeListMethod<String>(
        'takePendingVibratePrayers',
      );
      return list ?? const [];
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
  }

  Future<void> startSound(PrayerAlarmModel alarm) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('startAlarmSound', alarm.toJson());
  }

  Future<void> dismiss(int id, {DateTime? scheduledTime}) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('dismissAlarm', {
      'id': id,
      if (scheduledTime != null)
        'scheduledTime': scheduledTime.millisecondsSinceEpoch,
    });
  }

  /// Stops the athan, closes the alarm screen and opens the app, on
  /// [target] (quran, qibla, pray) when given.
  Future<void> openApp(
    int id, {
    DateTime? scheduledTime,
    String? target,
    String? prayerName,
  }) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('openApp', {
      'id': id,
      'scheduledTime': scheduledTime?.millisecondsSinceEpoch ?? 0,
      'target': ?target,
      'prayerName': ?prayerName,
    });
  }

  /// Silences the athan ringing now (or brings it back) without stopping it.
  Future<void> setMuted(bool muted) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('setAlarmMuted', {'muted': muted});
  }

  /// The tool the alarm screen asked to open when it started the app
  /// (cold start); null when there is none.
  Future<Map<String, Object?>?> takeOpenTarget() async {
    if (defaultTargetPlatform != TargetPlatform.android) return null;
    try {
      final map = await _channel.invokeMapMethod<String, Object?>(
        'takeAlarmOpenTarget',
      );
      return map;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  Future<void> closeAlarmActivity() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('closeAlarmActivity');
  }

  Future<bool> checkExactAlarmPermission() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    return await _channel.invokeMethod<bool>('checkExactAlarmPermission') ??
        false;
  }

  Future<void> requestExactAlarmPermission() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('requestExactAlarmPermission');
  }

  Future<bool> checkFullScreenIntentPermission() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    return await _channel.invokeMethod<bool>(
          'checkFullScreenIntentPermission',
        ) ??
        false;
  }

  Future<void> openFullScreenIntentSettings() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('openFullScreenIntentSettings');
  }

  /// "Display over other apps": lets the alarm screen open over the app in use.
  Future<bool> checkOverlayPermission() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    return await _channel.invokeMethod<bool>('checkOverlayPermission') ?? false;
  }

  Future<void> openOverlaySettings() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _channel.invokeMethod<bool>('openOverlaySettings');
  }

  Future<String?> getInitialAlarmPayload() async {
    if (defaultTargetPlatform != TargetPlatform.android) return null;
    return _channel.invokeMethod<String>('getInitialAlarmPayload');
  }

  void setAlarmCallback(ValueChanged<String?> callback) {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onNativeAlarm') {
        callback(call.arguments as String?);
      }
    });
  }
}
