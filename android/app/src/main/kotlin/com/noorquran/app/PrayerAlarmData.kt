package com.noorquran.app

import android.content.Intent
import org.json.JSONObject

data class PrayerAlarmData(
    val id: Int,
    val prayerName: String,
    val prayerNameLocalized: String,
    val scheduledTime: Long,
    val quote: String,
    val soundAsset: String,
    val snoozeMinutes: Int,
    val enabled: Boolean,
    val body: String,
    /** The user set this prayer to vibrate: vibrate without playing the athan. */
    val vibrateOnly: Boolean = false,
    /** Whether the phone vibrates for this prayer, with or without the athan. */
    val vibrate: Boolean = true,
    /**
     * Notification texts in the app's language, sent by Dart. The defaults
     * only cover alarms scheduled by an older version (they used to be
     * hard-coded in Vietnamese for everyone).
     */
    val title: String = "",
    val dismissLabel: String = "",
    val snoozeLabel: String = "",
    val vibrateLabel: String = "",
) {
    val notificationTitle: String get() = title.ifEmpty { prayerNameLocalized.ifEmpty { prayerName } }
    val dismissText: String get() = dismissLabel.ifEmpty { "Stop" }
    val snoozeText: String get() = snoozeLabel.ifEmpty { "Snooze $snoozeMinutes min" }
    val vibrateText: String get() = vibrateLabel.ifEmpty { "Vibrate only" }

    /**
     * Fills texts this alarm lacks from [other], the same alarm as native knows it. The
     * Dart alarm screen sends back its own model (no notification texts), and the
     * notification rebuilt from it fell back to the English defaults.
     */
    fun withTextsFrom(other: PrayerAlarmData?): PrayerAlarmData =
        if (other == null || other.id != id) {
            this
        } else {
            copy(
                prayerNameLocalized = prayerNameLocalized.ifEmpty { other.prayerNameLocalized },
                quote = quote.ifEmpty { other.quote },
                body = body.ifEmpty { other.body },
                title = title.ifEmpty { other.title },
                dismissLabel = dismissLabel.ifEmpty { other.dismissLabel },
                snoozeLabel = snoozeLabel.ifEmpty { other.snoozeLabel },
                vibrateLabel = vibrateLabel.ifEmpty { other.vibrateLabel },
                vibrate = vibrate && other.vibrate,
            )
        }

    fun putInto(intent: Intent): Intent =
        intent.apply {
            putExtra(PrayerAlarmReceiver.EXTRA_ID, id)
            putExtra(PrayerAlarmReceiver.EXTRA_PRAYER_NAME, prayerName)
            putExtra(PrayerAlarmReceiver.EXTRA_PRAYER_NAME_LOCALIZED, prayerNameLocalized)
            putExtra(PrayerAlarmReceiver.EXTRA_SCHEDULED_TIME, scheduledTime)
            putExtra(PrayerAlarmReceiver.EXTRA_QUOTE, quote)
            putExtra(PrayerAlarmReceiver.EXTRA_SOUND_ASSET, soundAsset)
            putExtra(PrayerAlarmReceiver.EXTRA_SNOOZE_MINUTES, snoozeMinutes)
            putExtra(PrayerAlarmReceiver.EXTRA_ENABLED, enabled)
            putExtra(PrayerAlarmReceiver.EXTRA_BODY, body)
            putExtra(PrayerAlarmReceiver.EXTRA_VIBRATE_ONLY, vibrateOnly)
            putExtra(EXTRA_VIBRATE, vibrate)
            putExtra(EXTRA_TITLE, title)
            putExtra(EXTRA_DISMISS_LABEL, dismissLabel)
            putExtra(EXTRA_SNOOZE_LABEL, snoozeLabel)
            putExtra(EXTRA_VIBRATE_LABEL, vibrateLabel)
            putExtra(
                PrayerAlarmReceiver.EXTRA_PAYLOAD,
                JSONObject()
                    .put("id", id)
                    .put("prayerName", prayerName)
                    .put("prayerNameLocalized", prayerNameLocalized)
                    .put("prayerTime", scheduledTime)
                    .put("quote", quote)
                    .put("soundAsset", soundAsset)
                    .put("snoozeMinutes", snoozeMinutes)
                    .put("vibrateOnly", vibrateOnly)
                    .put("vibrate", vibrate)
                    .toString()
            )
        }

    companion object {
        private const val EXTRA_VIBRATE = "com.noorquran.app.extra.VIBRATE"
        private const val EXTRA_TITLE = "com.noorquran.app.extra.TITLE"
        private const val EXTRA_DISMISS_LABEL = "com.noorquran.app.extra.DISMISS_LABEL"
        private const val EXTRA_SNOOZE_LABEL = "com.noorquran.app.extra.SNOOZE_LABEL"
        private const val EXTRA_VIBRATE_LABEL = "com.noorquran.app.extra.VIBRATE_LABEL"

        fun fromIntent(intent: Intent): PrayerAlarmData =
            PrayerAlarmData(
                id = intent.getIntExtra(PrayerAlarmReceiver.EXTRA_ID, PrayerAlarmReceiver.DEFAULT_ID),
                prayerName = intent.getStringExtra(PrayerAlarmReceiver.EXTRA_PRAYER_NAME)
                    ?: intent.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD)
                    ?: "Prayer",
                prayerNameLocalized = intent.getStringExtra(PrayerAlarmReceiver.EXTRA_PRAYER_NAME_LOCALIZED)
                    ?: localizedName(intent.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD) ?: "Prayer"),
                scheduledTime = intent.getLongExtra(
                    PrayerAlarmReceiver.EXTRA_SCHEDULED_TIME,
                    System.currentTimeMillis(),
                ),
                quote = intent.getStringExtra(PrayerAlarmReceiver.EXTRA_QUOTE)
                    ?: "",
                soundAsset = intent.getStringExtra(PrayerAlarmReceiver.EXTRA_SOUND_ASSET)
                    ?: "noti_adhan_al_afassi.mp3",
                snoozeMinutes = intent.getIntExtra(PrayerAlarmReceiver.EXTRA_SNOOZE_MINUTES, 10),
                enabled = intent.getBooleanExtra(PrayerAlarmReceiver.EXTRA_ENABLED, true),
                body = intent.getStringExtra(PrayerAlarmReceiver.EXTRA_BODY) ?: "",
                vibrateOnly = intent.getBooleanExtra(PrayerAlarmReceiver.EXTRA_VIBRATE_ONLY, false),
                vibrate = intent.getBooleanExtra(EXTRA_VIBRATE, true),
                title = intent.getStringExtra(EXTRA_TITLE) ?: "",
                dismissLabel = intent.getStringExtra(EXTRA_DISMISS_LABEL) ?: "",
                snoozeLabel = intent.getStringExtra(EXTRA_SNOOZE_LABEL) ?: "",
                vibrateLabel = intent.getStringExtra(EXTRA_VIBRATE_LABEL) ?: "",
            )

        fun fromMap(map: Map<*, *>?): PrayerAlarmData {
            val prayerName = map?.get("prayerName") as? String
                ?: map?.get("payload") as? String
                ?: map?.get("title") as? String
                ?: "Prayer"
            return PrayerAlarmData(
                id = (map?.get("id") as? Number)?.toInt() ?: PrayerAlarmReceiver.DEFAULT_ID,
                prayerName = prayerName,
                prayerNameLocalized = map?.get("prayerNameLocalized") as? String ?: localizedName(prayerName),
                scheduledTime = (map?.get("scheduledTime") as? Number)?.toLong()
                    ?: (map?.get("triggerAtMillis") as? Number)?.toLong()
                    ?: System.currentTimeMillis(),
                quote = map?.get("quote") as? String
                    ?: "",
                soundAsset = map?.get("soundAsset") as? String ?: "noti_adhan_al_afassi.mp3",
                snoozeMinutes = (map?.get("snoozeMinutes") as? Number)?.toInt() ?: 10,
                enabled = map?.get("enabled") as? Boolean ?: true,
                body = map?.get("body") as? String ?: "",
                vibrateOnly = map?.get("vibrateOnly") as? Boolean ?: false,
                vibrate = map?.get("vibrate") as? Boolean ?: true,
                title = map?.get("alarmTitle") as? String ?: "",
                dismissLabel = map?.get("dismissLabel") as? String ?: "",
                snoozeLabel = map?.get("snoozeLabel") as? String ?: "",
                vibrateLabel = map?.get("vibrateLabel") as? String ?: "",
            )
        }

        fun localizedName(prayerName: String): String =
            when (prayerName.lowercase()) {
                // Fallback only (Dart sends the localized name); this used to
                // be Vietnamese for everyone.
                "fajr" -> "Fajr"
                "dhuhr" -> "Dhuhr"
                "asr" -> "Asr"
                "maghrib" -> "Maghrib"
                "isha" -> "Isha"
                else -> prayerName
            }
    }
}
