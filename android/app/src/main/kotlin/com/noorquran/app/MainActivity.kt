package com.noorquran.app

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.provider.Settings
import com.ryanheise.audioservice.AudioServiceActivity
import com.google.android.gms.ads.MobileAds
import com.noorquran.app.ads.NativeAdTemplateFactory
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin

class MainActivity : AudioServiceActivity() {
    private val CHANNEL = "com.noorquran.app/battery"
    private var initialAlarmPayload: String? = null
    private var alarmBridge: PrayerAlarmBridge? = null
    private var batteryChannel: MethodChannel? = null
    private val LOCATION_CHANNEL = "com.noorquran.app/location"
    private var locationChannel: MethodChannel? = null
    private val SPLASH_CHANNEL = "com.noorquran.app/splash"
    private var splashChannel: MethodChannel? = null
    private val HOME_WIDGET_CHANNEL = "com.noorquran.app/home_widget"
    private var homeWidgetChannel: MethodChannel? = null
    // True once the Flutter UI is really on screen, i.e. the launch theme is
    // gone. Dart can run and render well before that on a cold start.
    private var flutterUiDisplayed = false

    // Whether the app came back to the front from a notification or alarm
    // tap (not from the launcher or recents). The intent arrives before
    // onResume, so Dart can ask at once instead of waiting for the plugin's
    // tap callback; reset when the app goes to the background.
    private var resumedFromNotification = false

    // Whether the app itself opened another screen (system settings, the
    // share sheet, Play billing, a browser, a full screen ad...) since Dart
    // last asked. Returning from one of those is part of using the app, so
    // no app open ad shows then; a return the user makes on their own
    // (launcher, recents) always may. Plugins start these through this
    // activity, and Activity.startActivity ends up in startActivityForResult.
    private var launchedOwnActivity = false

    // launchedOwnActivity as it was when the app went to the background.
    private var stoppedForOwnActivity = false

    override fun startActivityForResult(intent: Intent, requestCode: Int, options: Bundle?) {
        launchedOwnActivity = true
        super.startActivityForResult(intent, requestCode, options)
    }

    override fun startIntentSenderForResult(
        intent: android.content.IntentSender,
        requestCode: Int,
        fillInIntent: Intent?,
        flagsMask: Int,
        flagsValues: Int,
        extraFlags: Int,
        options: Bundle?,
    ) {
        launchedOwnActivity = true
        super.startIntentSenderForResult(
            intent, requestCode, fillInIntent, flagsMask, flagsValues, extraFlags, options,
        )
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        captureAlarmPayload(intent)
        // Start the ads SDK now, alongside Firebase and Remote Config in Dart,
        // so it is ready by the time Dart preloads the splash and onboarding
        // ads. Dart's MobileAds.initialize() then just picks up this run.
        Thread { MobileAds.initialize(applicationContext) }.start()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        captureAlarmPayload(intent)
        resumedFromNotification = isNotificationIntent(intent)
        // Only forward an alarm carried by THIS intent: re-dispatching an old payload on
        // every launcher tap reopened the alarm screen (and its athan) after it was stopped.
        intent.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD)
            ?.takeIf { it.isNotBlank() }
            ?.let { payload -> alarmBridge?.dispatchAlarm(payload) }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "native_temple_high",
            NativeAdTemplateFactory(this, R.layout.layout_native_template_high)
        )
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "native_temple_small",
            NativeAdTemplateFactory(this, R.layout.layout_native_template_small)
        )
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "native_row",
            NativeAdTemplateFactory(this, R.layout.layout_native_template_row)
        )
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "native_language",
            NativeAdTemplateFactory(this, R.layout.layout_native_template_language)
        )
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "native_fullscreen",
            NativeAdTemplateFactory(this, R.layout.layout_native_template_fullscreen)
        )

        batteryChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        batteryChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "isBatteryOptimizationIgnored" -> {
                    result.success(isBatteryOptimizationIgnored())
                }
                "requestIgnoreBatteryOptimizations" -> {
                    requestIgnoreBatteryOptimizations()
                    result.success(true)
                }
                "openAutostartSettings" -> {
                    openAutostartSettings()
                    result.success(true)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }

        // Device time zone (IANA id), used to estimate the location when
        // location permission is not granted.
        locationChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, LOCATION_CHANNEL)
        locationChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "getTimeZoneId" -> result.success(java.util.TimeZone.getDefault().id)
                else -> result.notImplemented()
            }
        }

        // Lets the splash time itself (and its banner) from when it can
        // actually be seen.
        splashChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SPLASH_CHANNEL)
        splashChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "isUiDisplayed" -> result.success(flutterUiDisplayed)
                // Read by AppAds on resume (no app open ad then, R3).
                "resumedFromNotification" -> result.success(resumedFromNotification)
                // Read (and cleared) by AppAds on resume.
                "returnedFromOwnActivity" -> {
                    result.success(stoppedForOwnActivity)
                    stoppedForOwnActivity = false
                }
                else -> result.notImplemented()
            }
        }

        // Prayer times for the home screen widget.
        homeWidgetChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, HOME_WIDGET_CHANNEL)
        homeWidgetChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "update" -> {
                    val payload = call.argument<String>("payload")
                    if (payload != null) {
                        PrayerWidgetStore.save(applicationContext, payload)
                        PrayerWidgetProvider.refreshAll(applicationContext)
                    }
                    result.success(payload != null)
                }
                "requestPin" -> result.success(PrayerWidgetProvider.requestPin(this))
                "canPin" -> result.success(PrayerWidgetProvider.canPin(this))
                "updateVerses" -> {
                    val payload = call.argument<String>("payload")
                    if (payload != null) {
                        VerseWidgetProvider.save(applicationContext, payload)
                        VerseWidgetProvider.refreshAll(applicationContext)
                    }
                    result.success(payload != null)
                }
                "hasWidget" -> result.success(PrayerWidgetProvider.hasWidget(this))
                "setCountdownNotification" -> {
                    PrayerWidgetStore.setCountdownEnabled(
                        applicationContext,
                        call.argument<Boolean>("enabled") == true,
                    )
                    PrayerWidgetProvider.refreshAll(applicationContext)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }

        alarmBridge = PrayerAlarmBridge(this, flutterEngine)
    }

    override fun onFlutterUiDisplayed() {
        super.onFlutterUiDisplayed()
        flutterUiDisplayed = true
        splashChannel?.invokeMethod("uiDisplayed", null)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        batteryChannel?.setMethodCallHandler(null)
        batteryChannel = null
        locationChannel?.setMethodCallHandler(null)
        locationChannel = null
        splashChannel?.setMethodCallHandler(null)
        splashChannel = null
        homeWidgetChannel?.setMethodCallHandler(null)
        homeWidgetChannel = null
        alarmBridge?.dispose()
        alarmBridge = null
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "native_temple_high")
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "native_temple_small")
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "native_row")
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "native_language")
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "native_fullscreen")
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onStop() {
        super.onStop()
        resumedFromNotification = false
        stoppedForOwnActivity = launchedOwnActivity
        launchedOwnActivity = false
    }

    override fun onResume() {
        super.onResume()
        // A screen that did not send the app to the background (a dialog
        // like activity) must not mark the next real return.
        launchedOwnActivity = false
    }

    // flutter_local_notifications opens the app with SELECT_NOTIFICATION (or
    // a *_NOTIFICATION_ACTION for buttons); the prayer alarm adds its payload.
    private fun isNotificationIntent(intent: Intent?): Boolean {
        if (intent == null) return false
        val action = intent.action ?: ""
        return action.contains("NOTIFICATION") ||
            !intent.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD).isNullOrBlank()
    }

    private fun captureAlarmPayload(intent: Intent?) {
        val payload = intent?.getStringExtra(PrayerAlarmReceiver.EXTRA_PAYLOAD)
        if (!payload.isNullOrBlank()) {
            initialAlarmPayload = payload
        }
    }

    private fun isBatteryOptimizationIgnored(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
            return pm.isIgnoringBatteryOptimizations(packageName)
        }
        return true
    }

    private fun requestIgnoreBatteryOptimizations() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            try {
                val intent = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS)
                intent.data = Uri.parse("package:$packageName")
                startActivity(intent)
            } catch (e: Exception) {
                openAppDetailsSettings()
            }
        }
    }

    private fun openAppDetailsSettings() {
        val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
        intent.data = Uri.parse("package:$packageName")
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        startActivity(intent)
    }

    private fun openAutostartSettings() {
        val intent = Intent()
        val manufacturer = Build.MANUFACTURER.lowercase()
        try {
            when {
                manufacturer.contains("xiaomi") -> intent.setClassName("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity")
                manufacturer.contains("oppo") -> intent.setClassName("com.coloros.safecenter", "com.coloros.safecenter.permission.startup.StartupAppListActivity")
                manufacturer.contains("vivo") -> intent.setClassName("com.vivo.permissionmanager", "com.vivo.permissionmanager.activity.BgStartUpManagerActivity")
                manufacturer.contains("huawei") -> intent.setClassName("com.huawei.systemmanager", "com.huawei.systemmanager.optimize.process.ProtectActivity")
                else -> {
                    intent.action = Settings.ACTION_SETTINGS
                }
            }
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            startActivity(intent)
        } catch (e: Exception) {
            openAppDetailsSettings()
        }
    }
}
