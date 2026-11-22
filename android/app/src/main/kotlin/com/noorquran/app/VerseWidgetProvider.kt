package com.noorquran.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.util.Calendar

/**
 * "Ayah of the day" widget. Flutter hands over two weeks of verses; the
 * widget shows today's and wakes itself just after midnight for the next.
 */
class VerseWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        render(context, manager, ids)
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        when (intent.action) {
            ACTION_REFRESH,
            Intent.ACTION_DATE_CHANGED,
            Intent.ACTION_TIME_CHANGED,
            Intent.ACTION_TIMEZONE_CHANGED,
            Intent.ACTION_MY_PACKAGE_REPLACED,
            Intent.ACTION_BOOT_COMPLETED -> refreshAll(context)
        }
    }

    override fun onDisabled(context: Context) {
        alarms(context)?.cancel(refreshIntent(context))
    }

    companion object {
        private const val TAG = "VerseWidget"
        private const val ACTION_REFRESH = "com.noorquran.app.VERSE_WIDGET_REFRESH"
        private const val PREFS = "verse_widget"
        private const val KEY = "payload"

        fun save(context: Context, payload: String) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY, payload).apply()
        }

        fun refreshAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(ComponentName(context, VerseWidgetProvider::class.java))
            if (ids.isNotEmpty()) render(context, manager, ids)
        }

        private fun startOfToday(): Long = Calendar.getInstance().apply {
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis

        private fun render(context: Context, manager: AppWidgetManager, ids: IntArray) {
            val views = RemoteViews(context.packageName, R.layout.widget_verse)
            try {
                val raw = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(KEY, null)
                if (raw != null) {
                    val root = JSONObject(raw)
                    val verses = root.getJSONArray("verses")
                    val today = startOfToday()
                    var verse: JSONObject? = null
                    // Today's entry, else the latest one before today.
                    for (i in 0 until verses.length()) {
                        val v = verses.getJSONObject(i)
                        if (v.getLong("day") <= today) verse = v
                    }
                    if (verse == null && verses.length() > 0) verse = verses.getJSONObject(0)
                    root.optString("label").takeIf { it.isNotBlank() }?.let {
                        views.setTextViewText(R.id.verse_label, it)
                    }
                    if (verse != null) {
                        views.setTextViewText(R.id.verse_arabic, verse.getString("arabic"))
                        val translation = verse.optString("translation")
                        views.setViewVisibility(
                            R.id.verse_translation,
                            if (translation.isBlank()) View.GONE else View.VISIBLE,
                        )
                        views.setTextViewText(R.id.verse_translation, translation)
                        views.setTextViewText(R.id.verse_ref, verse.optString("ref"))
                    }
                }
            } catch (e: Exception) {
                Log.w(TAG, "Bad verse data", e)
            }
            views.setOnClickPendingIntent(R.id.verse_root, PrayerWidgetProvider.openAppIntent(context))
            for (id in ids) manager.updateAppWidget(id, views)
            scheduleMidnight(context)
        }

        private fun refreshIntent(context: Context): PendingIntent =
            PendingIntent.getBroadcast(
                context,
                1,
                Intent(context, VerseWidgetProvider::class.java).setAction(ACTION_REFRESH),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )

        private fun scheduleMidnight(context: Context) {
            val alarms = alarms(context) ?: return
            val trigger = startOfToday() + 24L * 60 * 60 * 1000 + 60_000
            try {
                // A few minutes late is fine for a daily verse.
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    alarms.setAndAllowWhileIdle(AlarmManager.RTC, trigger, refreshIntent(context))
                } else {
                    alarms.set(AlarmManager.RTC, trigger, refreshIntent(context))
                }
            } catch (e: Exception) {
                Log.w(TAG, "Could not schedule verse refresh", e)
            }
        }

        private fun alarms(context: Context) =
            context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager
    }
}
