package com.noorquran.app

import android.content.Context
import android.util.Log
import org.json.JSONObject
import java.util.TimeZone

/**
 * Months of prayer times computed by Dart (lib/core/prayer_alarm/adhan_plan.dart), so the
 * athan keeps ringing for someone who never opens the app: Dart only sets the next
 * [WINDOW_DAYS] days of alarms, and they used to run out a week after the last visit.
 *
 * [topUp] tops the alarms up to [WINDOW_DAYS] days ahead each time an athan fires and
 * after a reboot or app update. Opening the app replaces the plan.
 */
object AdhanPlan {
    private const val TAG = "AdhanPlan"
    private const val PREFS = "adhan_plan"
    private const val KEY_PLAN = "plan"
    private const val DAY_MS = 24L * 60 * 60 * 1000
    private const val WINDOW_DAYS = 7

    /**
     * Ids of alarms set from the plan: prayer index + slot * 10, slots 10..23 by calendar
     * day. Clear of Dart's (slots 0..6) and reused only after two weeks, so stopping an
     * old athan can never mark the one that took over its id.
     */
    private const val FIRST_SLOT = 10
    private const val SLOTS = 14

    fun idFor(prayerIndex: Int, at: Long, zone: TimeZone = TimeZone.getDefault()): Int {
        val day = Math.floorDiv(at + zone.getOffset(at), DAY_MS)
        return prayerIndex + (FIRST_SLOT + Math.floorMod(day, SLOTS.toLong()).toInt()) * 10
    }

    /** Stores the [json] plan and brings the alarms already set in line with it. */
    fun save(context: Context, json: String) {
        prefs(context).edit().putString(KEY_PLAN, json).apply()
        removeStale(context)
        refresh(context)
        topUp(context)
    }

    /** Alarms set from an older plan take over the new sound and vibration. */
    private fun refresh(context: Context) {
        try {
            val now = System.currentTimeMillis()
            val planned = upcoming(context, now).associateBy { it.id }
            for (alarm in pending(context, now)) {
                val fresh = planned[alarm.id] ?: continue
                if (fresh != alarm && keyOf(fresh) == keyOf(alarm)) {
                    PrayerAlarmReceiver.schedule(context, fresh)
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Could not refresh the athan alarms", e)
        }
    }

    fun clear(context: Context) {
        prefs(context).edit().clear().apply()
    }

    /** "Vibrate only" chosen from an athan: the plan's later alarms vibrate too. */
    fun setVibrateOnly(context: Context, prayerName: String) {
        val root = load(context) ?: return
        val prayers = root.optJSONArray("prayers") ?: return
        for (i in 0 until prayers.length()) {
            val prayer = prayers.getJSONObject(i)
            if (prayer.optString("prayerName").equals(prayerName, ignoreCase = true)) {
                prayer.put("vibrateOnly", true)
                prayer.put("vibrate", true)
            }
        }
        prefs(context).edit().putString(KEY_PLAN, root.toString()).apply()
    }

    /** Sets every planned athan of the next [WINDOW_DAYS] days that has no alarm yet. */
    fun topUp(context: Context) {
        try {
            val now = System.currentTimeMillis()
            val set = pending(context, now).map { keyOf(it) }.toSet()
            for (alarm in upcoming(context, now)) {
                if (keyOf(alarm) !in set) PrayerAlarmReceiver.schedule(context, alarm)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Could not top up the athan alarms", e)
        }
    }

    /**
     * Cancels pending alarms the plan does not have (moved to another city, prayer turned
     * off) and second alarms for the same athan (one from the plan, one just set by Dart).
     */
    private fun removeStale(context: Context) {
        try {
            val now = System.currentTimeMillis()
            val planned = upcoming(context, now).map { keyOf(it) }.toSet()
            val seen = mutableSetOf<String>()
            for (alarm in pending(context, now).sortedBy { it.id }) {
                // Beyond the window (just past its edge): not the plan's call yet.
                if (alarm.scheduledTime > now + WINDOW_DAYS * DAY_MS) continue
                val key = keyOf(alarm)
                if (key !in planned || !seen.add(key)) {
                    PrayerAlarmReceiver.cancel(context, alarm.id)
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Could not clean up the athan alarms", e)
        }
    }

    /** Prayer alarms waiting to ring, snoozes left out. */
    private fun pending(context: Context, now: Long): List<PrayerAlarmData> =
        PrayerAlarmStore.all(context).filter {
            !PrayerAlarmReceiver.isSnoozeId(it.id) && it.scheduledTime > now
        }

    private fun upcoming(context: Context, now: Long): List<PrayerAlarmData> {
        val root = load(context) ?: return emptyList()
        val prayers = root.optJSONArray("prayers") ?: return emptyList()
        val until = now + WINDOW_DAYS * DAY_MS
        val result = mutableListOf<PrayerAlarmData>()
        for (i in 0 until prayers.length()) {
            val prayer = prayers.getJSONObject(i)
            val times = prayer.getJSONArray("times")
            val name = prayer.getString("prayerName")
            for (t in 0 until times.length()) {
                val at = times.getLong(t)
                if (at <= now) continue
                if (at > until) break
                result += PrayerAlarmData(
                    id = idFor(prayer.getInt("index"), at),
                    prayerName = name,
                    prayerNameLocalized = prayer.optString("prayerNameLocalized", name),
                    scheduledTime = at,
                    quote = root.optString("quote"),
                    // Each prayer's own sound; a plan from an older version has one for all.
                    soundAsset = prayer.optString("soundAsset")
                        .ifEmpty { root.getString("soundAsset") },
                    snoozeMinutes = root.optInt("snoozeMinutes", 10),
                    enabled = true,
                    body = root.optString("body"),
                    vibrateOnly = prayer.optBoolean("vibrateOnly"),
                    vibrate = prayer.optBoolean("vibrate", true),
                    title = prayer.optString("alarmTitle"),
                    dismissLabel = root.optString("dismissLabel"),
                    snoozeLabel = root.optString("snoozeLabel"),
                    vibrateLabel = root.optString("vibrateLabel"),
                )
            }
        }
        return result
    }

    /** The same athan: same prayer, same minute. */
    private fun keyOf(alarm: PrayerAlarmData): String =
        alarm.prayerName.lowercase() + "|" + alarm.scheduledTime / 60_000L

    /** What [prayerName]'s reminder shows besides the alarm's own texts. */
    class Look(val picture: String?, val prayedLabel: String)

    fun look(context: Context, prayerName: String): Look? =
        try {
            val prayers = load(context)?.optJSONArray("prayers")
            (0 until (prayers?.length() ?: 0))
                .map { prayers!!.getJSONObject(it) }
                .firstOrNull { it.optString("prayerName").equals(prayerName, ignoreCase = true) }
                ?.let { Look(it.optString("picture").ifEmpty { null }, it.optString("prayedLabel")) }
        } catch (e: Exception) {
            Log.e(TAG, "Could not read the look of $prayerName", e)
            null
        }

    private fun load(context: Context): JSONObject? =
        prefs(context).getString(KEY_PLAN, null)?.let { JSONObject(it) }

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}
