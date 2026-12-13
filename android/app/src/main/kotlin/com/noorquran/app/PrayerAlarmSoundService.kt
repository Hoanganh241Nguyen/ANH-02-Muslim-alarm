package com.noorquran.app

import android.app.Notification
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.media.AudioAttributes
import android.media.AudioDeviceInfo
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.MediaPlayer
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.SystemClock
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.Log
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import java.io.File
import kotlin.math.pow

class PrayerAlarmSoundService : Service() {
    private var mediaPlayer: MediaPlayer? = null
    private var audioManager: AudioManager? = null
    private var audioFocusRequest: AudioFocusRequest? = null
    private val handler = Handler(Looper.getMainLooper())
    private var playingAlarm: PrayerAlarmData? = null
        set(value) {
            if (value == null) {
                ringingSince = 0L
            } else if (value.scheduledTime != field?.scheduledTime) {
                finished = false
                ringingSince = SystemClock.elapsedRealtime()
            }
            field = value
            currentAlarm = value
        }

    // Latest start request seen: stopping with it keeps the service for a
    // start that is still on its way (see ACTION_STOP).
    private var lastStartId = 0

    // Speaker button on the alarm screen: silent (no athan, no vibration) while the
    // screen stays up; a later start for the same athan keeps it silent.
    private var muted = false

    // A sound played once ([playsOnce]) has ended: the vibration ended with it, and a
    // later start for the same athan must not bring either back.
    private var finished = false

    // Auto-stop after MAX_ALARM_DURATION_MS counts as the user stopping it, so a recreated
    // alarm screen cannot start the same athan again.
    private val timeoutRunnable = Runnable {
        val alarm = playingAlarm
        if (alarm != null) {
            PrayerAlarmReceiver.dismiss(this, alarm.id, alarm.scheduledTime)
            // The chime falls silent, but the prayer stays in the shade.
            if (isChime(alarm)) PrayerReminder.showAfterChime(this, alarm)
        }
        stopSelf(lastStartId)
    }

    private fun isChime(alarm: PrayerAlarmData) =
        AlertStyle.of(alarm.soundAsset, alarm.vibrateOnly) == AlertStyle.CHIME

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        lastStartId = startId
        if (intent == null) {
            stopSelf(startId)
            return START_NOT_STICKY
        }

        if (intent.action == ACTION_MUTE) {
            setMuted(intent.getBooleanExtra(EXTRA_MUTED, true))
            return START_NOT_STICKY
        }

        if (intent.action == ACTION_STOP) {
            // Stop the sound now, but end the service only if no start came in
            // after this stop: a bare stopSelf() also dropped a pending
            // startForegroundService() request before its onStartCommand ran,
            // and Android then crashed the app with
            // ForegroundServiceDidNotStartInTimeException (Crashlytics, 1.1.0+).
            handler.removeCallbacks(timeoutRunnable)
            playingAlarm = null
            PrayerAlarmStore.setPlaying(this, null)
            stopAudio()
            stopVibration()
            stopSelf(startId)
            return START_NOT_STICKY
        }

        // startForeground() first, before any other work (see startAlarmForeground).
        // A second start for the athan already playing (e.g. from the Dart screen) may
        // lack the notification texts: keep the ones it started with.
        val alarm = PrayerAlarmData.fromIntent(intent).withTextsFrom(playingAlarm)
        if (!startAlarmForeground(alarm)) {
            stopSelf(startId)
            return START_NOT_STICKY
        }
        if (mediaPlayer == null && PrayerAlarmStore.isHandled(this, alarm.scheduledTime)) {
            // Stopped while this start request was in flight: startForeground() above
            // satisfied startForegroundService(); now go away without playing.
            Log.d(TAG, "Not playing prayer alarm that was already stopped: id=${alarm.id}")
            stopSelf(startId)
            return START_NOT_STICKY
        }
        if (muted || alarm.vibrateOnly || PrayerAlarmStore.isVibrateOnly(this, alarm.scheduledTime)) {
            // Set to vibrate (or muted): no athan, but still tracked so "Tắt" and the
            // timeout stop it.
            playingAlarm = alarm
            PrayerAlarmStore.setPlaying(this, alarm)
        } else {
            startAudio(alarm)
        }
        if (!muted && !finished && alarm.vibrate) startVibration()
        // Brief only when nothing can show the alarm (see PrayerAlarmReceiver.fire); a
        // later start from the alarm screen or the Dart side means a screen is up, so the
        // athan may then ring for the full time.
        val duration = if (intent.getBooleanExtra(EXTRA_BRIEF_ONLY, false)) {
            BRIEF_ALARM_DURATION_MS
        } else if (isChime(alarm)) {
            CHIME_DURATION_MS
        } else {
            MAX_ALARM_DURATION_MS
        }
        handler.removeCallbacks(timeoutRunnable)
        handler.postDelayed(timeoutRunnable, duration)
        return START_NOT_STICKY
    }

    /**
     * Android 10+ cần khai báo rõ loại foreground service; Android 12+ có thể từ chối
     * khởi động FGS khi app ở nền (ForegroundServiceStartNotAllowedException), còn
     * Android 14+ ném SecurityException nếu thiếu quyền theo loại.
     *
     * Đã gọi startForegroundService() thì service BẮT BUỘC phải gọi startForeground():
     * bắt lỗi rồi stopSelf() vẫn crash (ForegroundServiceDidNotStartInTimeException).
     * Vì vậy nếu notification đầy đủ lỗi thì thử lại bằng notification tối giản, rồi
     * mới bỏ cuộc (notification full-screen vẫn là phương án dự phòng).
     */
    private fun startAlarmForeground(alarm: PrayerAlarmData): Boolean {
        try {
            PrayerAlarmReceiver.createChannel(this, alarm.vibrate)
        } catch (e: Exception) {
            Log.e(TAG, "Could not create alarm channel", e)
        }
        val full = try {
            PrayerAlarmReceiver.buildAlarmNotification(this, alarm)
        } catch (e: Exception) {
            Log.e(TAG, "Could not build alarm notification", e)
            null
        }
        if (full != null && tryStartForeground(PrayerAlarmReceiver.notificationId(alarm.id), full)) return true
        val minimal = NotificationCompat.Builder(this, PrayerAlarmReceiver.channelIdFor(alarm))
            .setSmallIcon(android.R.drawable.ic_lock_idle_alarm)
            .setContentTitle(alarm.prayerNameLocalized.ifEmpty { alarm.prayerName })
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setCategory(NotificationCompat.CATEGORY_ALARM)
            .build()
        return tryStartForeground(PrayerAlarmReceiver.notificationId(alarm.id), minimal)
    }

    private fun tryStartForeground(id: Int, notification: Notification): Boolean =
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                startForeground(id, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK)
            } else {
                startForeground(id, notification)
            }
            true
        } catch (e: Exception) {
            Log.e(TAG, "Could not start alarm sound as a foreground service", e)
            false
        }

    private fun setMuted(value: Boolean) {
        val alarm = playingAlarm ?: return
        if (muted == value) return
        muted = value
        if (value) {
            stopAudio()
            stopVibration()
        } else {
            if (!alarm.vibrateOnly && !PrayerAlarmStore.isVibrateOnly(this, alarm.scheduledTime)) {
                startAudio(alarm)
            }
            if (alarm.vibrate) startVibration()
        }
    }

    override fun onDestroy() {
        handler.removeCallbacks(timeoutRunnable)
        playingAlarm = null
        PrayerAlarmStore.setPlaying(this, null)
        stopAudio()
        stopVibration()
        super.onDestroy()
    }

    /** App swiped away from recents while ringing: stop the athan with it. */
    override fun onTaskRemoved(rootIntent: Intent?) {
        val alarm = playingAlarm
        if (alarm != null) {
            Log.d(TAG, "Task removed while ringing: stopping athan id=${alarm.id}")
            PrayerAlarmReceiver.dismiss(this, alarm.id, alarm.scheduledTime)
        }
        stopSelf(lastStartId)
        super.onTaskRemoved(rootIntent)
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun startAudio(alarm: PrayerAlarmData) {
        if (mediaPlayer != null) return
        playingAlarm = alarm
        PrayerAlarmStore.setPlaying(this, alarm)
        audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager

        val focusGranted = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val request = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE)
                .setAudioAttributes(alarmAudioAttributes())
                .setOnAudioFocusChangeListener { }
                .build()
            audioFocusRequest = request
            audioManager?.requestAudioFocus(request) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED
        } else {
            @Suppress("DEPRECATION")
            audioManager?.requestAudioFocus(
                null,
                AudioManager.STREAM_ALARM,
                AudioManager.AUDIOFOCUS_GAIN_TRANSIENT,
            ) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED
        }

        if (!focusGranted) {
            Log.w(TAG, "Audio focus was not granted; trying to play alarm anyway")
        }

        mediaPlayer = MediaPlayer().apply {
            setAudioAttributes(alarmAudioAttributes())
            val localFile = resolveDownloadedSoundFile(alarm.soundAsset)
            val flutterAsset = if (localFile == null) openFlutterAudioAsset(alarm.soundAsset) else null
            if (localFile != null) {
                Log.d(TAG, "Playing downloaded prayer alarm sound: ${localFile.absolutePath}")
                setDataSource(localFile.absolutePath)
            } else if (flutterAsset != null) {
                Log.d(TAG, "Playing bundled Flutter prayer alarm sound: ${alarm.soundAsset}")
                setDataSource(
                    flutterAsset.fileDescriptor,
                    flutterAsset.startOffset,
                    flutterAsset.length,
                )
                flutterAsset.close()
            } else {
                val rawUri = resolveSoundUri(alarm.soundAsset)
                if (rawUri != null) {
                    Log.d(TAG, "Playing raw prayer alarm sound: $rawUri")
                    setDataSource(this@PrayerAlarmSoundService, rawUri)
                } else {
                    val remoteUrl = remoteSoundUrl(alarm.soundAsset)
                    if (remoteUrl != null) {
                        Log.w(TAG, "Prayer alarm sound is not local; streaming fallback: $remoteUrl")
                        setDataSource(remoteUrl)
                    } else {
                        Log.w(TAG, "Prayer alarm sound not found; using fallback tone")
                        setDataSource(this@PrayerAlarmSoundService, fallbackSoundUri())
                    }
                }
            }
            isLooping = !playsOnce(alarm.soundAsset)
            setOnCompletionListener {
                finished = true
                stopVibration()
            }
            val volume = mediumVolume()
            setVolume(volume, volume)
            setOnPreparedListener { it.start() }
            setOnErrorListener { player, _, _ ->
                player.release()
                mediaPlayer = null
                true
            }
            prepareAsync()
        }
    }

    /**
     * Player volume that makes the athan sound like the phone's alarm volume at its middle
     * step. Only ever turns it down: a phone already set at or below the middle plays at the
     * user's own volume, and the system's alarm volume is never changed.
     */
    private fun mediumVolume(): Float {
        val audio = audioManager ?: return 1f
        val stream = AudioManager.STREAM_ALARM
        val current = audio.getStreamVolume(stream)
        val medium = (audio.getStreamMaxVolume(stream) + 1) / 2
        if (current <= medium) return 1f
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return FALLBACK_MEDIUM_VOLUME
        return try {
            // The steps are not linear, so compare their real loudness.
            val speaker = AudioDeviceInfo.TYPE_BUILTIN_SPEAKER
            val drop = audio.getStreamVolumeDb(stream, medium, speaker) -
                audio.getStreamVolumeDb(stream, current, speaker)
            val volume = 10f.pow(drop / 20f)
            if (volume.isNaN()) FALLBACK_MEDIUM_VOLUME else volume.coerceIn(MIN_MEDIUM_VOLUME, 1f)
        } catch (e: RuntimeException) {
            Log.w(TAG, "Could not read the alarm volume curve", e)
            FALLBACK_MEDIUM_VOLUME
        }
    }

    private fun stopAudio() {
        mediaPlayer?.let {
            if (it.isPlaying) it.stop()
            it.release()
        }
        mediaPlayer = null

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            audioFocusRequest?.let { audioManager?.abandonAudioFocusRequest(it) }
        } else {
            @Suppress("DEPRECATION")
            audioManager?.abandonAudioFocus(null)
        }
        audioFocusRequest = null
    }

    private fun startVibration() {
        val pattern = longArrayOf(0, 700, 350, 700, 900)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val manager = getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
            manager.defaultVibrator.vibrate(VibrationEffect.createWaveform(pattern, 0))
        } else {
            @Suppress("DEPRECATION")
            val vibrator = getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator.vibrate(VibrationEffect.createWaveform(pattern, 0))
            } else {
                @Suppress("DEPRECATION")
                vibrator.vibrate(pattern, 0)
            }
        }
    }

    private fun stopVibration() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val manager = getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
            manager.defaultVibrator.cancel()
        } else {
            @Suppress("DEPRECATION")
            (getSystemService(Context.VIBRATOR_SERVICE) as Vibrator).cancel()
        }
    }

    private fun resolveSoundUri(soundAsset: String): Uri? {
        val resourceName = normalizeSoundName(soundAsset)
        val resId = resources.getIdentifier(resourceName, "raw", packageName)
        return if (resId != 0) Uri.parse("android.resource://$packageName/$resId") else null
    }

    private fun fallbackSoundUri(): Uri =
        Uri.parse("android.resource://$packageName/${R.raw.noti_default}")

    private fun resolveDownloadedSoundFile(soundAsset: String): File? {
        val name = normalizeSoundName(soundAsset)
        val candidates = listOf(
            File(getDir("flutter", Context.MODE_PRIVATE), "$name.mp3"),
            File(getDir("flutter", Context.MODE_PRIVATE), "$name.wav"),
            File(getDir("flutter", Context.MODE_PRIVATE), "$name.ogg"),
            File(filesDir, "$name.mp3"),
            File(filesDir, "$name.wav"),
            File(filesDir, "$name.ogg"),
            File(cacheDir, "$name.mp3"),
            File(cacheDir, "$name.wav"),
            File(cacheDir, "$name.ogg"),
        )
        return candidates.firstOrNull { it.exists() && it.length() > 0L }
    }

    private fun openFlutterAudioAsset(soundAsset: String) =
        normalizeSoundName(soundAsset).let { name ->
        listOf(
            "flutter_assets/assets/audio/$name",
            "flutter_assets/assets/audio/$name.mp3",
            "flutter_assets/assets/audio/$name.wav",
            "flutter_assets/assets/audio/$name.ogg",
            "flutter_assets/assets/sounds/$name",
            "flutter_assets/assets/sounds/$name.mp3",
            "flutter_assets/assets/sounds/$name.wav",
            "flutter_assets/assets/sounds/$name.ogg",
        ).firstNotNullOfOrNull { path ->
            try {
                assets.openFd(path)
            } catch (_: Exception) {
                null
            }
        }
    }

    /**
     * Short clips repeat until the athan is stopped. The "ding" and the full-length
     * recordings (named adhan_*) play once. Must match AdhanSound.playsOnce in Dart.
     */
    private fun playsOnce(soundAsset: String): Boolean =
        normalizeSoundName(soundAsset).let { it == "noti_default" || it.startsWith("adhan_") }

    private fun normalizeSoundName(soundAsset: String): String =
        soundAsset.substringAfterLast('/').substringBeforeLast(".")

    private fun remoteSoundUrl(soundAsset: String): String? =
        when (normalizeSoundName(soundAsset)) {
            "praying_adhan_from_masjid_al_haram" ->
                "https://f004.backblazeb2.com/file/m27-al-quran/notification/praying_adhan_from_masjid_al_haram.mp3"
            else -> null
        }

    private fun alarmAudioAttributes(): AudioAttributes =
        AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM)
            .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
            .build()

    companion object {
        /** The alarm this service is ringing, if any (for texts the Dart side lacks). */
        @Volatile
        var currentAlarm: PrayerAlarmData? = null
            private set

        /** When [currentAlarm] started ringing (elapsedRealtime), 0 when none rings. */
        @Volatile
        var ringingSince: Long = 0L
            private set

        private const val TAG = "PrayerAlarmSoundService"

        /** Medium volume when the phone's volume curve is unknown. */
        private const val FALLBACK_MEDIUM_VOLUME = .5f

        /** An athan must stay audible whatever curve the phone reports. */
        private const val MIN_MEDIUM_VOLUME = .2f
        private const val ACTION_STOP = "com.noorquran.app.action.STOP_SOUND"
        private const val ACTION_MUTE = "com.noorquran.app.action.MUTE_SOUND"
        private const val EXTRA_MUTED = "extra_muted"
        private const val MAX_ALARM_DURATION_MS = 10 * 60 * 1000L

        /** The chime repeats this long, then only its notification stays. */
        private const val CHIME_DURATION_MS = 60 * 1000L
        private const val EXTRA_BRIEF_ONLY = "extra_brief_only"

        /** How long the athan rings when no notification or screen can stop it. */
        private const val BRIEF_ALARM_DURATION_MS = 30 * 1000L

        fun start(context: Context, alarm: PrayerAlarmData, briefOnly: Boolean = false) {
            if (PrayerAlarmStore.isHandled(context, alarm.scheduledTime)) {
                Log.d(TAG, "Prayer alarm id=${alarm.id} was already stopped; not starting sound")
                return
            }
            val intent = Intent(context, PrayerAlarmSoundService::class.java).also {
                alarm.putInto(it)
                it.putExtra(EXTRA_BRIEF_ONLY, briefOnly)
            }
            try {
                ContextCompat.startForegroundService(context, intent)
            } catch (e: Exception) {
                // Android 12+: hệ thống có thể chặn khởi động FGS từ nền.
                Log.e(TAG, "Could not start prayer alarm sound service", e)
            }
        }

        /** Silences (or brings back) the athan ringing now, without stopping it. */
        fun setMuted(context: Context, muted: Boolean) {
            if (currentAlarm == null) return
            try {
                context.startService(
                    Intent(context, PrayerAlarmSoundService::class.java).apply {
                        action = ACTION_MUTE
                        putExtra(EXTRA_MUTED, muted)
                    },
                )
            } catch (e: IllegalStateException) {
                Log.w(TAG, "Could not mute the alarm sound", e)
            }
        }

        fun stop(context: Context) {
            val intent = Intent(context, PrayerAlarmSoundService::class.java).apply {
                action = ACTION_STOP
            }
            try {
                context.startService(intent)
            } catch (e: IllegalStateException) {
                Log.w(TAG, "Could not send stop action to alarm service; stopping service directly", e)
            }
            context.stopService(Intent(context, PrayerAlarmSoundService::class.java))
        }
    }
}
