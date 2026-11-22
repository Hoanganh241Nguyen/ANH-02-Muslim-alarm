package com.noorquran.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.SystemClock
import android.text.format.DateFormat
import android.util.Log
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.util.Date

/**
 * Home screen widget: the next prayer with a live countdown and the five
 * prayers of that day.
 *
 * Flutter hands over several days of times (see [PrayerWidgetStore]), so the
 * widget keeps going without the app. It redraws itself when each prayer
 * starts, through an alarm set for that moment.
 */
class PrayerWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        render(context, manager, ids)
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        when (intent.action) {
            ACTION_REFRESH,
            Intent.ACTION_TIME_CHANGED,
            Intent.ACTION_TIMEZONE_CHANGED,
            Intent.ACTION_MY_PACKAGE_REPLACED,
            Intent.ACTION_BOOT_COMPLETED -> refreshAll(context)
        }
    }

    override fun onDisabled(context: Context) {
        // The countdown notification still needs the wake-ups.
        if (!PrayerWidgetStore.isCountdownEnabled(context)) {
            alarmManager(context)?.cancel(refreshIntent(context))
        }
    }

    companion object {
        private const val TAG = "PrayerWidget"
        private const val ACTION_REFRESH = "com.noorquran.app.PRAYER_WIDGET_REFRESH"

        private val cellIds = intArrayOf(
            R.id.widget_cell0, R.id.widget_cell1, R.id.widget_cell2,
            R.id.widget_cell3, R.id.widget_cell4,
        )
        private val nameIds = intArrayOf(
            R.id.widget_name0, R.id.widget_name1, R.id.widget_name2,
            R.id.widget_name3, R.id.widget_name4,
        )
        private val timeIds = intArrayOf(
            R.id.widget_time0, R.id.widget_time1, R.id.widget_time2,
            R.id.widget_time3, R.id.widget_time4,
        )

        /** Whether the launcher can place the widget from inside the app. */
        fun canPin(context: Context): Boolean =
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
                AppWidgetManager.getInstance(context).isRequestPinAppWidgetSupported

        /** Whether at least one widget is on the home screen. */
        fun hasWidget(context: Context): Boolean =
            AppWidgetManager.getInstance(context).getAppWidgetIds(
                ComponentName(context, PrayerWidgetProvider::class.java),
            ).isNotEmpty()

        /** Asks the launcher to place the widget; false if it cannot. */
        fun requestPin(context: Context): Boolean {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
            val manager = AppWidgetManager.getInstance(context)
            if (!manager.isRequestPinAppWidgetSupported) return false
            return manager.requestPinAppWidget(
                ComponentName(context, PrayerWidgetProvider::class.java),
                null,
                null,
            )
        }

        /** Redraws every placed widget, e.g. after Flutter sent new times. */
        fun refreshAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, PrayerWidgetProvider::class.java),
            )
            render(context, manager, ids)
        }

        private fun render(context: Context, manager: AppWidgetManager, ids: IntArray) {
            val now = System.currentTimeMillis()
            val data = PrayerWidgetStore.load(context)
            val next = data?.nextAfter(now)
            for (id in ids) {
                val views = if (data != null && next != null) {
                    filledViews(context, data, next, now)
                } else {
                    emptyViews(context)
                }
                views.setOnClickPendingIntent(R.id.widget_root, openAppIntent(context))
                manager.updateAppWidget(id, views)
            }
            val nextAt = if (data != null && next != null) data.days[next.day][next.index].at else null
            val notify = PrayerWidgetStore.isCountdownEnabled(context)
            PrayerCountdownNotification.update(
                context,
                if (notify && data != null && next != null) data else null,
                next,
            )
            // The same wake-up moves the widget and the notification on.
            scheduleRefresh(context, if (ids.isNotEmpty() || notify) nextAt else null)
        }

        private fun filledViews(
            context: Context,
            data: PrayerWidgetData,
            next: PrayerWidgetData.Position,
            now: Long,
        ): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.widget_prayer)
            val timeFormat = DateFormat.getTimeFormat(context)
            val day = data.days[next.day]
            val nextPrayer = day[next.index]

            views.setViewVisibility(R.id.widget_header, View.VISIBLE)
            views.setViewVisibility(R.id.widget_row, View.VISIBLE)
            views.setViewVisibility(R.id.widget_empty, View.GONE)
            if (data.nextLabel.isNotBlank()) {
                views.setTextViewText(R.id.widget_next_label, data.nextLabel)
            }
            views.setTextViewText(R.id.widget_next_name, nextPrayer.name)
            views.setTextViewText(R.id.widget_next_time, timeFormat.format(Date(nextPrayer.at)))
            if (data.location.isNotBlank()) {
                views.setViewVisibility(R.id.widget_location, View.VISIBLE)
                views.setTextViewText(R.id.widget_location, data.location)
            } else {
                views.setViewVisibility(R.id.widget_location, View.GONE)
            }

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                // Counts down on its own; the alarm at the prayer time redraws.
                val base = SystemClock.elapsedRealtime() + (nextPrayer.at - now)
                views.setChronometer(R.id.widget_countdown, base, null, true)
                views.setChronometerCountDown(R.id.widget_countdown, true)
                views.setViewVisibility(R.id.widget_countdown, View.VISIBLE)
            } else {
                views.setViewVisibility(R.id.widget_countdown, View.GONE)
            }

            for (i in cellIds.indices) {
                val prayer = day.getOrNull(i)
                if (prayer == null) {
                    views.setViewVisibility(cellIds[i], View.GONE)
                    continue
                }
                val active = i == next.index
                views.setViewVisibility(cellIds[i], View.VISIBLE)
                views.setTextViewText(nameIds[i], prayer.name)
                views.setTextViewText(timeIds[i], timeFormat.format(Date(prayer.at)))
                views.setInt(
                    cellIds[i],
                    "setBackgroundResource",
                    if (active) R.drawable.widget_prayer_cell_active else R.drawable.widget_prayer_cell,
                )
                views.setTextColor(nameIds[i], if (active) GOLD else WHITE_70)
                views.setTextColor(timeIds[i], if (active) GOLD else WHITE)
            }
            return views
        }

        private fun emptyViews(context: Context): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.widget_prayer)
            views.setViewVisibility(R.id.widget_header, View.GONE)
            views.setViewVisibility(R.id.widget_countdown, View.GONE)
            views.setViewVisibility(R.id.widget_row, View.GONE)
            views.setViewVisibility(R.id.widget_empty, View.VISIBLE)
            views.setTextViewText(R.id.widget_empty, context.getString(R.string.widget_prayer_empty))
            return views
        }

        fun openAppIntent(context: Context): PendingIntent {
            val intent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            }
            return PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }

        private fun refreshIntent(context: Context): PendingIntent {
            val intent = Intent(context, PrayerWidgetProvider::class.java).setAction(ACTION_REFRESH)
            return PendingIntent.getBroadcast(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }

        /** Wakes the widget right after [at] so the next prayer moves on. */
        private fun scheduleRefresh(context: Context, at: Long?) {
            val alarms = alarmManager(context) ?: return
            val pending = refreshIntent(context)
            if (at == null) {
                alarms.cancel(pending)
                return
            }
            val trigger = at + 1000
            try {
                // A plain inexact alarm may come up to an hour late, leaving
                // the countdown below zero. Use the exact-alarm access the
                // prayer alarms already hold; without it, the shortest window.
                val canExact = Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
                    alarms.canScheduleExactAlarms()
                when {
                    canExact && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M ->
                        alarms.setExactAndAllowWhileIdle(AlarmManager.RTC, trigger, pending)
                    canExact -> alarms.setExact(AlarmManager.RTC, trigger, pending)
                    else -> alarms.setWindow(AlarmManager.RTC, trigger, 60_000L, pending)
                }
            } catch (e: Exception) {
                Log.w(TAG, "Could not schedule widget refresh", e)
            }
        }

        private fun alarmManager(context: Context) =
            context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager

        private const val GOLD = 0xFFECC96B.toInt()
        private const val WHITE = 0xFFFFFFFF.toInt()
        private const val WHITE_70 = 0xB3FFFFFF.toInt()
    }
}

/** Prayer times Flutter saved for the widget. */
class PrayerWidgetData(
    val location: String,
    val nextLabel: String,
    val days: List<List<Prayer>>,
) {
    class Prayer(val name: String, val at: Long)
    class Position(val day: Int, val index: Int)

    fun nextAfter(now: Long): Position? {
        for ((d, day) in days.withIndex()) {
            for ((i, prayer) in day.withIndex()) {
                if (prayer.at > now) return Position(d, i)
            }
        }
        return null
    }

    companion object {
        fun parse(json: String): PrayerWidgetData? = try {
            val root = JSONObject(json)
            val daysJson = root.getJSONArray("days")
            val days = (0 until daysJson.length()).map { d ->
                val dayJson = daysJson.getJSONArray(d)
                (0 until dayJson.length()).map { i ->
                    val p = dayJson.getJSONObject(i)
                    Prayer(p.getString("name"), p.getLong("at"))
                }
            }
            PrayerWidgetData(
                location = root.optString("location"),
                nextLabel = root.optString("nextLabel"),
                days = days,
            )
        } catch (e: Exception) {
            Log.w("PrayerWidget", "Bad widget data", e)
            null
        }
    }
}

object PrayerWidgetStore {
    private const val PREFS = "prayer_widget"
    private const val KEY_PAYLOAD = "payload"
    private const val KEY_COUNTDOWN = "countdown_notification"

    fun isCountdownEnabled(context: Context): Boolean =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .getBoolean(KEY_COUNTDOWN, false)

    fun setCountdownEnabled(context: Context, enabled: Boolean) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .edit().putBoolean(KEY_COUNTDOWN, enabled).apply()
    }

    fun save(context: Context, payload: String) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .edit().putString(KEY_PAYLOAD, payload).apply()
    }

    fun load(context: Context): PrayerWidgetData? =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .getString(KEY_PAYLOAD, null)
            ?.let { PrayerWidgetData.parse(it) }
}
