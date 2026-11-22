package com.noorquran.app

import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.os.Build
import android.text.format.DateFormat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import java.util.Date

/**
 * Optional ongoing notification counting down to the next prayer. Redrawn
 * with the home widget at each prayer time, so it needs no running service.
 */
object PrayerCountdownNotification {
    private const val CHANNEL_ID = "prayer_countdown"
    private const val NOTIFICATION_ID = 7100

    /** Shows the countdown for [next] in [data], or removes it when null. */
    fun update(context: Context, data: PrayerWidgetData?, next: PrayerWidgetData.Position?) {
        val manager = NotificationManagerCompat.from(context)
        if (data == null || next == null) {
            manager.cancel(NOTIFICATION_ID)
            return
        }
        if (!manager.areNotificationsEnabled()) return
        ensureChannel(context)
        val prayer = data.days[next.day][next.index]
        val time = DateFormat.getTimeFormat(context).format(Date(prayer.at))
        val builder = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_prayer)
            .setContentTitle("${prayer.name} · $time")
            .setContentText(data.location.ifBlank { data.nextLabel })
            .setSubText(data.nextLabel.ifBlank { null })
            .setWhen(prayer.at)
            .setShowWhen(true)
            .setUsesChronometer(true)
            .setChronometerCountDown(true)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setSilent(true)
            .setCategory(NotificationCompat.CATEGORY_STATUS)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setColor(0xFF0F6B5A.toInt())
            .setContentIntent(PrayerWidgetProvider.openAppIntent(context))
        try {
            manager.notify(NOTIFICATION_ID, builder.build())
        } catch (e: SecurityException) {
            // Notification permission withdrawn.
        }
    }

    private fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = context.getSystemService(NotificationManager::class.java) ?: return
        if (manager.getNotificationChannel(CHANNEL_ID) != null) return
        val channel = NotificationChannel(
            CHANNEL_ID,
            context.getString(R.string.countdown_channel_name),
            NotificationManager.IMPORTANCE_LOW,
        ).apply {
            setShowBadge(false)
            setSound(null, null)
            enableVibration(false)
        }
        manager.createNotificationChannel(channel)
    }
}
