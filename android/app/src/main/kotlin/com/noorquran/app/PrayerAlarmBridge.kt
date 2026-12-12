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

/**
 * [activity] is null when the activity is gone but its engine lives on
 * (audio_service keeps MainActivity's engine cached for background playback):
 * Dart still reschedules alarms then, and without a handler that threw
 * MissingPluginException (Crashlytics, since 1.0.6). Without an activity the
 * alarm work runs on the application context and screen-only calls are no-ops.
 */
class PrayerAlarmBridge(
    private val activity: Activity?,
    flutterEngine: FlutterEngine,
    context: Context = activity!!,
) {
    private val context: Context = context.applicationContext ?: context

    private val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "scheduleNativeAlarm" -> {
                    val alarm = alarmFrom(call.arguments)
                    PrayerAlarmReceiver.schedule(context, alarm)
                    result.success(true)
                }
                "cancelNativeAlarm" -> {
                    val id = call.argument<Int>("id") ?: 0
                    PrayerAlarmReceiver.cancel(context, id)
                    result.success(true)
                }
                "saveAdhanPlan" -> {
                    val plan = call.argument<String>("plan")
                    if (plan != null) AdhanPlan.save(context, plan)
                    result.success(plan != null)
                }
                "cancelAllNativeAlarms" -> {
                    AdhanPlan.clear(context)
                    PrayerAlarmStore.clear(context)
                    PrayerAlarmSoundService.stop(context)
                    result.success(true)
                }
                "vibrateOnlyPrayer" -> {
                    val alarm = alarmFrom(call.arguments)
                    (activity as? PrayerAlarmActivity)?.markDismissedByFlutter()
                    PrayerAlarmReceiver.vibrateOnlyFromNow(context, alarm)
                    result.success(true)
                }
                "takePendingVibratePrayers" -> {
                    result.success(PrayerAlarmStore.takePendingVibrate(context))
                }
                "snoozeNativeAlarm" -> {
                    val alarm = alarmFrom(call.arguments)
                    PrayerAlarmReceiver.snooze(context, alarm)
                    result.success(true)
                }
                "startAlarmSound" -> {
                    val alarm = alarmFrom(call.arguments)
                    // A Dart alarm screen built after the user pressed "Tắt" (late engine
                    // start, route rebuilt, in-app timer) must not bring the athan back.
                    if (PrayerAlarmReceiver.canRing(context, alarm)) {
                        PrayerAlarmReceiver.createChannel(context)
                        PrayerAlarmSoundService.start(context, alarm)
                        result.success(true)
                    } else {
                        result.success(false)
                    }
                }
                "dismissAlarm" -> {
                    val id = call.argument<Int>("id") ?: PrayerAlarmReceiver.DEFAULT_ID
                    val scheduledTime = call.argument<Number>("scheduledTime")?.toLong() ?: 0L
                    (activity as? PrayerAlarmActivity)?.markDismissedByFlutter()
                    PrayerAlarmReceiver.dismiss(context, id, scheduledTime)
                    result.success(true)
                }
                "setAlarmMuted" -> {
                    PrayerAlarmSoundService.setMuted(context, call.argument<Boolean>("muted") ?: true)
                    result.success(true)
                }
                "takeAlarmOpenTarget" -> {
                    result.success((activity as? MainActivity)?.takeAlarmOpenTarget())
                }
                "openApp" -> {
                    val id = call.argument<Int>("id") ?: PrayerAlarmReceiver.DEFAULT_ID
                    val scheduledTime = call.argument<Number>("scheduledTime")?.toLong() ?: 0L
                    // What to open in the app (quran, qibla, pray), from the alarm screen's
                    // buttons; null opens the app as it is.
                    val target = call.argument<String>("target")
                    val prayerName = call.argument<String>("prayerName")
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
                                alarmScreen.startActivity(
                                    android.content.Intent(alarmScreen, MainActivity::class.java)
                                        .addFlags(
                                            android.content.Intent.FLAG_ACTIVITY_NEW_TASK or
                                                android.content.Intent.FLAG_ACTIVITY_CLEAR_TOP,
                                        )
                                        .apply {
                                            if (target != null) {
                                                putExtra(MainActivity.EXTRA_OPEN_TARGET, target)
                                                putExtra(MainActivity.EXTRA_OPEN_PRAYER, prayerName)
                                                putExtra(MainActivity.EXTRA_OPEN_TIME, scheduledTime)
                                            }
                                        },
                                )
                            } catch (_: Exception) {
                            }
                        }
                        PrayerAlarmReceiver.dismiss(context, id, scheduledTime)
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
                    result.success(activity?.intent?.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD))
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
                    result.success(AlarmOverlayLauncher.canDrawOverlays(context))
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

    /** A button of the alarm screen opened the app on one of its tools. */
    fun dispatchOpenTarget(target: Map<String, Any?>) {
        channel.invokeMethod("onAlarmOpenTarget", target)
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
    }

    /**
     * An alarm sent by Dart. The alarm screen's model has no notification texts, so they
     * come from the alarm this activity was opened with (its intent extras), or the one
     * the sound service is playing.
     */
    private fun alarmFrom(arguments: Any?): PrayerAlarmData {
        val alarm = PrayerAlarmData.fromMap(arguments as? Map<*, *>)
        val opened = activity?.intent
            ?.takeIf { it.hasExtra(PrayerAlarmReceiver.EXTRA_ID) }
            ?.let { PrayerAlarmData.fromIntent(it) }
        return alarm
            .withTextsFrom(opened)
            .withTextsFrom(PrayerAlarmSoundService.currentAlarm)
            .withTextsFrom(PrayerAlarmStore.get(context, alarm.id))
    }

    private fun canScheduleExactAlarms(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return true
        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        return alarmManager.canScheduleExactAlarms()
    }

    private fun requestExactAlarmPermission() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || canScheduleExactAlarms()) return
        (activity ?: return).startActivity(
            Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM).apply {
                data = Uri.parse("package:${context.packageName}")
            },
        )
    }

    private fun canUseFullScreenIntent(): Boolean {
        if (Build.VERSION.SDK_INT < 34) return true
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        return manager.canUseFullScreenIntent()
    }

    private fun openFullScreenIntentSettings() {
        if (Build.VERSION.SDK_INT < 34 || canUseFullScreenIntent()) return
        (activity ?: return).startActivity(
            Intent("android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT").apply {
                data = Uri.parse("package:${context.packageName}")
            },
        )
    }

    /** "Display over other apps", so the alarm screen can open over the app in use. */
    private fun openOverlaySettings() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M ||
            AlarmOverlayLauncher.canDrawOverlays(context)
        ) {
            return
        }
        (activity ?: return).startActivity(
            Intent(
                Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                Uri.parse("package:${context.packageName}"),
            ),
        )
    }

    companion object {
        const val CHANNEL = "com.h01.muslim_alarm/alarm"
    }
}
