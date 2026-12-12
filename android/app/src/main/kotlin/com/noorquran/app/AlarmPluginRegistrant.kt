package com.noorquran.app

import android.util.Log
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.plugins.FlutterPlugin

/**
 * Plugins for the prayer alarm screen's engine: the app's generated list
 * (GeneratedPluginRegistrant) without audio_service.
 *
 * audio_service connects to its AudioService the moment it is registered, and
 * that service boots a second, headless engine running main(): the whole app
 * (splash sound, ads, Remote Config) behind the athan. The alarm plays its
 * sound natively and never needs audio_service, so it is left out here.
 *
 * firebase_messaging is left out too: pushes belong to the main app.
 *
 * Keep this list in step with GeneratedPluginRegistrant when plugins are
 * added or removed.
 */
object AlarmPluginRegistrant {
    private const val TAG = "AlarmPluginRegistrant"

    fun register(engine: FlutterEngine) {
        val plugins: List<() -> FlutterPlugin> = listOf(
            { com.ryanheise.audio_session.AudioSessionPlugin() },
            { dev.fluttercommunity.plus.device_info.DeviceInfoPlusPlugin() },
            { io.flutter.plugins.firebase.analytics.FlutterFirebaseAnalyticsPlugin() },
            { io.flutter.plugins.firebase.core.FlutterFirebaseCorePlugin() },
            { io.flutter.plugins.firebase.crashlytics.FlutterFirebaseCrashlyticsPlugin() },
            { io.flutter.plugins.firebase.firebaseremoteconfig.FirebaseRemoteConfigPlugin() },
            { com.hemanthraj.fluttercompass.FlutterCompassPlugin() },
            { com.dexterous.flutterlocalnotifications.FlutterLocalNotificationsPlugin() },
            { com.baseflow.geocoding.GeocodingPlugin() },
            { com.baseflow.geolocator.GeolocatorPlugin() },
            { io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin() },
            { io.flutter.plugins.inapppurchase.InAppPurchasePlugin() },
            { com.github.dart_lang.jni.JniPlugin() },
            { com.github.dart_lang.jni_flutter.JniFlutterPlugin() },
            { com.ryanheise.just_audio.JustAudioPlugin() },
            { com.tekartik.sqflite.SqflitePlugin() },
            { io.flutter.plugins.urllauncher.UrlLauncherPlugin() },
            { com.benjaminabel.vibration.VibrationPlugin() },
            { io.flutter.plugins.webviewflutter.WebViewFlutterPlugin() },
        )
        for (create in plugins) {
            try {
                engine.plugins.add(create())
            } catch (e: Exception) {
                Log.e(TAG, "Error registering plugin", e)
            }
        }
    }
}
