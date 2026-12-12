package com.noorquran.app

import android.content.Context
import com.android.installreferrer.api.InstallReferrerClient
import com.android.installreferrer.api.InstallReferrerStateListener
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * The Play install referrer ("utm_source=invite&..." when the app was
 * installed from a friend's invite link), read once by Dart on the first
 * launch to give the welcome Points. Null when unavailable (not a Play
 * install, old Play Store, an error).
 */
object InstallReferrerChannel {
    private const val CHANNEL = "com.noorquran.app/install_referrer"

    fun register(context: Context, engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method != "getReferrer") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                read(context.applicationContext) { result.success(it) }
            }
    }

    private fun read(context: Context, done: (String?) -> Unit) {
        val client = try {
            InstallReferrerClient.newBuilder(context).build()
        } catch (e: Exception) {
            done(null)
            return
        }
        var answered = false
        fun answer(value: String?) {
            if (answered) return
            answered = true
            try {
                client.endConnection()
            } catch (_: Exception) {
            }
            done(value)
        }
        try {
            client.startConnection(object : InstallReferrerStateListener {
                override fun onInstallReferrerSetupFinished(code: Int) {
                    val value = if (code == InstallReferrerClient.InstallReferrerResponse.OK) {
                        try {
                            client.installReferrer.installReferrer
                        } catch (_: Exception) {
                            null
                        }
                    } else {
                        null
                    }
                    answer(value)
                }

                override fun onInstallReferrerServiceDisconnected() = answer(null)
            })
        } catch (e: Exception) {
            answer(null)
        }
    }
}
