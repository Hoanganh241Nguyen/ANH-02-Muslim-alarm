package com.noorquran.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.media.AudioAttributes
import android.net.Uri
import android.os.Build
import android.text.format.DateFormat
import android.util.Log
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import io.flutter.FlutterInjector
import java.util.Date

/** What a prayer time shows, from the sound chosen for it (AdhanSound in Dart). */
enum class AlertStyle {
    /** A recorded adhan: the full-screen adhan. */
    ADHAN,

    /** The ding, or no sound: an ordinary notification. */
    REMINDER,

    /** The chime: a notification with the prayer's picture that rings for a minute. */
    CHIME;

    companion object {
        fun of(soundAsset: String, silent: Boolean): AlertStyle {
            if (silent) return REMINDER
            return when (soundAsset.substringAfterLast('/').substringBeforeLast('.')) {
                "noti_default" -> REMINDER
                "prayer_alarm_tone" -> CHIME
                else -> ADHAN
            }
        }
    }
}

/** The two notifications for prayers that do not open the full-screen adhan. */
object PrayerReminder {
    private const val TAG = "PrayerReminder"

    /** One for all: the next prayer's reminder takes the place of the last one. */
    private const val NOTIFICATION_ID = 69_999

    private const val REQUEST_OPEN_OFFSET = 80_000
    private const val REQUEST_PRAYED_OFFSET = 90_000

    /** Opens the app as it is (AlarmOpenTarget in Dart does nothing more for it). */
    private const val TARGET_HOME = "home"
    private const val TARGET_PRAY = "pray"

    // Sound and vibration belong to the channel, so each pair has its own.
    private const val CHANNEL_DING = "prayer_reminder_ding_v1"
    private const val CHANNEL_DING_STILL = "prayer_reminder_ding_still_v1"
    private const val CHANNEL_VIBRATE = "prayer_reminder_vibrate_v1"
    private const val CHANNEL_SILENT = "prayer_reminder_silent_v1"

    /** A notification picture is about twice as wide as it is high. */
    private const val PICTURE_WIDTH = 900

    /** Slides down, makes its one sound (none if [silent]) and stays until swiped away. */
    fun show(context: Context, alarm: PrayerAlarmData, silent: Boolean) {
        val channel = when {
            silent && alarm.vibrate -> CHANNEL_VIBRATE
            silent -> CHANNEL_SILENT
            alarm.vibrate -> CHANNEL_DING
            else -> CHANNEL_DING_STILL
        }
        val notification = base(context, alarm, channel)
            .setAutoCancel(true)
            .apply {
                // Before channels (Android 8) the notification carries these itself.
                if (!silent) setSound(dingUri(context))
                if (alarm.vibrate) setVibrate(VIBRATION)
                addPrayedAction(this, context, alarm)
            }
            .build()
        post(context, notification)
    }

    /** The chime while it rings: its sound is PrayerAlarmSoundService's. */
    fun chime(
        context: Context,
        alarm: PrayerAlarmData,
        stop: PendingIntent,
        snooze: PendingIntent,
    ): Notification =
        withPicture(base(context, alarm, PrayerAlarmReceiver.channelIdFor(alarm)), context, alarm)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            // Android 14 lets it be swiped away even so: that stops the sound too.
            .setDeleteIntent(stop)
            .addAction(android.R.drawable.ic_menu_close_clear_cancel, alarm.dismissText, stop)
            .addAction(android.R.drawable.ic_popup_sync, alarm.snoozeText, snooze)
            .build()

    /** The chime rang its minute unanswered: what stays in the shade, without a sound. */
    fun showAfterChime(context: Context, alarm: PrayerAlarmData) {
        val notification = withPicture(base(context, alarm, CHANNEL_SILENT), context, alarm)
            .setAutoCancel(true)
            .setSilent(true)
            .apply { addPrayedAction(this, context, alarm) }
            .build()
        post(context, notification)
    }

    fun cancel(context: Context) =
        NotificationManagerCompat.from(context).cancel(NOTIFICATION_ID)

    private fun post(context: Context, notification: Notification) {
        try {
            createChannels(context)
            NotificationManagerCompat.from(context).notify(NOTIFICATION_ID, notification)
        } catch (e: SecurityException) {
            Log.w(TAG, "POST_NOTIFICATIONS is not granted; no prayer reminder", e)
        }
    }

    private fun base(context: Context, alarm: PrayerAlarmData, channel: String): NotificationCompat.Builder {
        val time = DateFormat.getTimeFormat(context).format(Date(alarm.scheduledTime))
        val text = if (alarm.body.isEmpty()) time else "$time · ${alarm.body}"
        return NotificationCompat.Builder(context, channel)
            .setSmallIcon(R.drawable.ic_stat_prayer)
            .setContentTitle(alarm.notificationTitle)
            .setContentText(text)
            .setStyle(NotificationCompat.BigTextStyle().bigText(text))
            .setWhen(alarm.scheduledTime)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setCategory(NotificationCompat.CATEGORY_REMINDER)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setContentIntent(openApp(context, alarm, TARGET_HOME, REQUEST_OPEN_OFFSET))
    }

    /** "Mark Fajr as prayed": opens the app and marks it. None for sunrise, no prayer. */
    private fun addPrayedAction(
        builder: NotificationCompat.Builder,
        context: Context,
        alarm: PrayerAlarmData,
    ) {
        val label = AdhanPlan.look(context, alarm.prayerName)?.prayedLabel.orEmpty()
        if (label.isEmpty()) return
        builder.addAction(
            R.drawable.ic_stat_prayer,
            label,
            openApp(context, alarm, TARGET_PRAY, REQUEST_PRAYED_OFFSET),
        )
    }

    private fun openApp(
        context: Context,
        alarm: PrayerAlarmData,
        target: String,
        requestOffset: Int,
    ): PendingIntent =
        PendingIntent.getActivity(
            context,
            alarm.id + requestOffset,
            Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP
                putExtra(MainActivity.EXTRA_REMINDER_ID, alarm.id)
                putExtra(MainActivity.EXTRA_OPEN_TARGET, target)
                putExtra(MainActivity.EXTRA_OPEN_PRAYER, alarm.prayerName)
                putExtra(MainActivity.EXTRA_OPEN_TIME, alarm.scheduledTime)
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    private fun withPicture(
        builder: NotificationCompat.Builder,
        context: Context,
        alarm: PrayerAlarmData,
    ): NotificationCompat.Builder {
        val picture = AdhanPlan.look(context, alarm.prayerName)?.picture
            ?.let { loadPicture(context, it) } ?: return builder
        return builder.setLargeIcon(picture).setStyle(
            NotificationCompat.BigPictureStyle()
                .bigPicture(picture)
                // Expanded, the picture is already there in full.
                .bigLargeIcon(null as Bitmap?)
                .setSummaryText(alarm.body.ifEmpty { null }),
        )
    }

    /** The middle of the (upright) adhan picture [asset], small enough for a notification. */
    private fun loadPicture(context: Context, asset: String): Bitmap? =
        try {
            val key = FlutterInjector.instance().flutterLoader().getLookupKeyForAsset(asset)
            val size = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            context.assets.open(key).use { BitmapFactory.decodeStream(it, null, size) }
            val options = BitmapFactory.Options().apply {
                inSampleSize = maxOf(1, size.outWidth / PICTURE_WIDTH)
                inPreferredConfig = Bitmap.Config.RGB_565
            }
            context.assets.open(key).use { BitmapFactory.decodeStream(it, null, options) }?.let {
                val height = minOf(it.height, it.width / 2)
                Bitmap.createBitmap(it, 0, (it.height - height) / 2, it.width, height)
            }
        } catch (e: Exception) {
            Log.w(TAG, "Could not load the picture $asset", e)
            null
        }

    /** By name: the number behind R.raw changes between builds, and channels keep theirs. */
    private fun dingUri(context: Context): Uri = Uri.parse(
        "${ContentResolver.SCHEME_ANDROID_RESOURCE}://${context.packageName}/raw/" +
            context.resources.getResourceEntryName(R.raw.noti_default),
    )

    private val VIBRATION = longArrayOf(0, 300, 200, 300)

    private fun createChannels(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        fun channel(id: String, name: String, ding: Boolean, vibrate: Boolean) =
            NotificationChannel(id, name, NotificationManager.IMPORTANCE_HIGH).apply {
                description = "A notification at prayer times, without the adhan screen"
                lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                enableVibration(vibrate)
                if (vibrate) vibrationPattern = VIBRATION
                if (ding) {
                    setSound(
                        dingUri(context),
                        AudioAttributes.Builder()
                            .setUsage(AudioAttributes.USAGE_NOTIFICATION_EVENT)
                            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                            .build(),
                    )
                } else {
                    setSound(null, null)
                }
            }
        manager.createNotificationChannels(
            listOf(
                channel(CHANNEL_DING, "Prayer reminders", ding = true, vibrate = true),
                channel(CHANNEL_DING_STILL, "Prayer reminders (no vibration)", ding = true, vibrate = false),
                channel(CHANNEL_VIBRATE, "Prayer reminders (vibrate only)", ding = false, vibrate = true),
                channel(CHANNEL_SILENT, "Prayer reminders (silent)", ding = false, vibrate = false),
            ),
        )
    }
}
