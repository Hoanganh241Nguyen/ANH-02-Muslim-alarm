package com.noorquran.app

import android.app.Activity
import android.app.AlarmManager
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class PrayerAlarmBridge(
    private val activity: Activity,
    flutterEngine: FlutterEngine,
) {
    private val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "scheduleNativeAlarm" -> {
                    val alarm = PrayerAlarmData.fromMap(call.arguments as? Map<*, *>)
                    PrayerAlarmReceiver.schedule(activity, alarm)
                    result.success(true)
                }
                "cancelNativeAlarm" -> {
                    val id = call.argument<Int>("id") ?: 0
                    PrayerAlarmReceiver.cancel(activity, id)
                    result.success(true)
                }
                "cancelAllNativeAlarms" -> {
                    PrayerAlarmStore.clear(activity)
                    PrayerAlarmSoundService.stop(activity)
                    result.success(true)
                }
                "snoozeNativeAlarm" -> {
                    val alarm = PrayerAlarmData.fromMap(call.arguments as? Map<*, *>)
                    PrayerAlarmReceiver.snooze(activity, alarm)
                    result.success(true)
                }
                "startAlarmSound" -> {
                    val alarm = PrayerAlarmData.fromMap(call.arguments as? Map<*, *>)
                    // A Dart alarm screen built after the user pressed "Tắt" (late engine
                    // start, route rebuilt, in-app timer) must not bring the athan back.
                    if (PrayerAlarmReceiver.canRing(activity, alarm)) {
                        PrayerAlarmReceiver.createChannel(activity)
                        PrayerAlarmSoundService.start(activity, alarm)
                        result.success(true)
                    } else {
                        result.success(false)
                    }
                }
                "dismissAlarm" -> {
                    val id = call.argument<Int>("id") ?: PrayerAlarmReceiver.DEFAULT_ID
                    val scheduledTime = call.argument<Number>("scheduledTime")?.toLong() ?: 0L
                    (activity as? PrayerAlarmActivity)?.markDismissedByFlutter()
                    PrayerAlarmReceiver.dismiss(activity, id, scheduledTime)
                    result.success(true)
                }
                "openApp" -> {
                    val id = call.argument<Int>("id") ?: PrayerAlarmReceiver.DEFAULT_ID
                    val scheduledTime = call.argument<Number>("scheduledTime")?.toLong() ?: 0L
                    // Reply first: finishing the alarm screen while its engine is still
                    // handling this call (and while the app's engine starts) hung the app.
                    result.success(true)
                    android.os.Handler(android.os.Looper.getMainLooper()).post {
                        val alarmScreen = activity as? PrayerAlarmActivity
                        if (alarmScreen != null) {
                            // Open the app while the alarm screen is still visible, so the
                            // start is not blocked as a background launch.
                            alarmScreen.markDismissedByFlutter()
                            try {
                                activity.startActivity(
                                    android.content.Intent(activity, MainActivity::class.java)
                                        .addFlags(
                                            android.content.Intent.FLAG_ACTIVITY_NEW_TASK or
                                                android.content.Intent.FLAG_ACTIVITY_CLEAR_TOP,
                                        ),
                                )
                            } catch (_: Exception) {
                            }
                        }
                        PrayerAlarmReceiver.dismiss(activity, id, scheduledTime)
                    }
                }
                "closeAlarmActivity" -> {
                    // From the in-app prayer screen (MainActivity) Flutter just pops the
                    // route; finishing here would close the whole app.
                    (activity as? PrayerAlarmActivity)?.let {
                        it.markDismissedByFlutter()
                        it.finishAndRemoveTask()
                    }
                    result.success(true)
                }
                "getInitialAlarmPayload" -> {
                    result.success(activity.intent?.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD))
                }
                "checkExactAlarmPermission" -> {
                    result.success(canScheduleExactAlarms())
                }
                "requestExactAlarmPermission" -> {
                    requestExactAlarmPermission()
                    result.success(true)
                }
                "checkFullScreenIntentPermission" -> {
                    result.success(canUseFullScreenIntent())
                }
                "openFullScreenIntentSettings" -> {
                    openFullScreenIntentSettings()
                    result.success(true)
                }
                "checkOverlayPermission" -> {
                    result.success(AlarmOverlayLauncher.canDrawOverlays(activity))
                }
                "openOverlaySettings" -> {
                    openOverlaySettings()
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    fun dispatchAlarm(payload: String?) {
        channel.invokeMethod("onNativeAlarm", payload)
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
    }

    private fun canScheduleExactAlarms(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return true
        val alarmManager = activity.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        return alarmManager.canScheduleExactAlarms()
    }

    private fun requestExactAlarmPermission() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || canScheduleExactAlarms()) return
        activity.startActivity(
            Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM).apply {
                data = Uri.parse("package:${activity.packageName}")
            },
        )
    }

    private fun canUseFullScreenIntent(): Boolean {
        if (Build.VERSION.SDK_INT < 34) return true
        val manager = activity.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        return manager.canUseFullScreenIntent()
    }

    private fun openFullScreenIntentSettings() {
        if (Build.VERSION.SDK_INT < 34 || canUseFullScreenIntent()) return
        activity.startActivity(
            Intent("android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT").apply {
                data = Uri.parse("package:${activity.packageName}")
            },
        )
    }

    /** "Display over other apps", so the alarm screen can open over the app in use. */
    private fun openOverlaySettings() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M ||
            AlarmOverlayLauncher.canDrawOverlays(activity)
        ) {
            return
        }
        activity.startActivity(
            Intent(
                Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                Uri.parse("package:${activity.packageName}"),
            ),
        )
    }

    companion object {
        const val CHANNEL = "com.h01.muslim_alarm/alarm"
    }
}
