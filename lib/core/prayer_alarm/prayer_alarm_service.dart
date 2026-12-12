import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'prayer_alarm_method_channel.dart';
import 'prayer_alarm_model.dart';
import 'prayer_alarm_schedule_policy.dart';
import 'prayer_alarm_storage.dart';

class PrayerAlarmService {
  PrayerAlarmService({
    PrayerAlarmMethodChannel? methodChannel,
    PrayerAlarmStorage? storage,
  }) : _methodChannel = methodChannel ?? PrayerAlarmMethodChannel(),
       _storage = storage ?? PrayerAlarmStorage();

  final PrayerAlarmMethodChannel _methodChannel;
  final PrayerAlarmStorage _storage;
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> schedulePrayerAlarm({
    required int id,
    required String prayerName,
    required DateTime scheduledTime,
    String? prayerNameLocalized,
    String quote = '',
    String soundAsset = 'noti_adhan_al_afassi.mp3',
    int snoozeMinutes = 10,
    bool enabled = true,
    String? body,
  }) async {
    if (!enabled ||
        !PrayerAlarmSchedulePolicy.isSchedulable(
          scheduledTime,
          DateTime.now(),
        )) {
      return;
    }
    final alarm = PrayerAlarmModel(
      id: id,
      prayerName: prayerName,
      prayerNameLocalized:
          prayerNameLocalized ?? PrayerAlarmModel.localizedName(prayerName),
      scheduledTime: scheduledTime,
      quote: quote,
      soundAsset: soundAsset,
      snoozeMinutes: snoozeMinutes,
      enabled: enabled,
    );
    await _storage.save(alarm);
    await _methodChannel.schedule(alarm, body: body);
  }

  Future<void> cancelPrayerAlarm(int id) async {
    await _storage.delete(id);
    await _methodChannel.cancel(id);
    await _notificationsPlugin.cancel(id);
  }

  Future<void> cancelAllPrayerAlarms() async {
    await _storage.clear();
    await _methodChannel.cancelAll();
    await _notificationsPlugin.cancelAll();
  }

  Future<void> snoozePrayerAlarm(PrayerAlarmModel alarm) async {
    final snoozed = alarm.copyWith(
      id: snoozeIdFor(alarm.id),
      scheduledTime: DateTime.now().add(Duration(minutes: alarm.snoozeMinutes)),
    );
    await _storage.save(snoozed);
    await _methodChannel.snooze(alarm);
  }

  /// Must match PrayerAlarmReceiver.snoozeId on Android. Prayer alarm ids are
  /// consecutive (prayer index + day * 10), so `id + 1` would overwrite the
  /// next prayer's alarm; snoozes get their own range instead.
  static int snoozeIdFor(int id) =>
      id >= _snoozeIdBase ? id : _snoozeIdBase + id;

  static const int _snoozeIdBase = 5000;

  Future<void> startAlarmSound(PrayerAlarmModel alarm) {
    return _methodChannel.startSound(alarm);
  }

  /// Stops the athan for [id] everywhere and remembers it as handled natively,
  /// so no screen, rescheduling or duplicate alarm can start it again.
  Future<void> dismissPrayerAlarm(int id, {DateTime? scheduledTime}) =>
      _methodChannel.dismiss(id, scheduledTime: scheduledTime);

  Future<void> closeAlarmActivity() => _methodChannel.closeAlarmActivity();

  Future<void> vibrateOnly(PrayerAlarmModel alarm) =>
      _methodChannel.vibrateOnly(alarm);

  Future<void> openApp(
    int id, {
    DateTime? scheduledTime,
    String? target,
    String? prayerName,
  }) => _methodChannel.openApp(
    id,
    scheduledTime: scheduledTime,
    target: target,
    prayerName: prayerName,
  );

  Future<void> setAlarmMuted(bool muted) => _methodChannel.setMuted(muted);

  Future<bool> checkExactAlarmPermission() {
    return _methodChannel.checkExactAlarmPermission();
  }

  Future<void> requestExactAlarmPermission() {
    return _methodChannel.requestExactAlarmPermission();
  }

  Future<bool> checkFullScreenIntentPermission() {
    return _methodChannel.checkFullScreenIntentPermission();
  }

  Future<void> openFullScreenIntentSettings() {
    return _methodChannel.openFullScreenIntentSettings();
  }

  Future<bool> checkOverlayPermission() {
    return _methodChannel.checkOverlayPermission();
  }

  /// Opens the "Display over other apps" setting unless it is already on.
  Future<void> openOverlaySettings() {
    return _methodChannel.openOverlaySettings();
  }
}
