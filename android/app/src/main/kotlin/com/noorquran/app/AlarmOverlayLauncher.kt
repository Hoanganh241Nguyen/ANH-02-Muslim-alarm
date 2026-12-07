package com.noorquran.app

import android.content.Context
import android.content.Intent
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.util.Log
import android.view.Gravity
import android.view.View
import android.view.WindowManager

/**
 * Opens the alarm screen while the user is in another app.
 *
 * The full-screen notification only opens [PrayerAlarmActivity] on a locked or idle
 * screen; on an unlocked screen Android shows it as a heads-up and blocks activity starts
 * from the background. Holding "Display over other apps" is no longer enough on
 * Android 15+: the app must also have an overlay window on screen. So, when that
 * permission is granted, this shows a 1 px transparent overlay window, starts the
 * activity once that window is drawn, and removes the window again.
 */
object AlarmOverlayLauncher {
    private const val TAG = "AlarmOverlayLauncher"

    /** Wait for the window to be on screen before starting the activity. */
    private const val START_DELAY_MS = 120L

    /** The window goes away this long after the start, or earlier when the screen opens. */
    private const val WINDOW_TIMEOUT_MS = 4_000L

    private val main = Handler(Looper.getMainLooper())
    private var window: View? = null

    fun canDrawOverlays(context: Context): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.M || Settings.canDrawOverlays(context)

    /**
     * Starts [intent] (an activity intent with FLAG_ACTIVITY_NEW_TASK) from the background.
     * Returns false when the overlay permission is missing; the caller then falls back to
     * the full-screen notification alone.
     */
    fun launch(context: Context, intent: Intent): Boolean {
        if (!canDrawOverlays(context)) return false
        val app = context.applicationContext
        main.post {
            val shown = showWindow(app)
            main.postDelayed({
                try {
                    app.startActivity(intent)
                } catch (e: Exception) {
                    Log.e(TAG, "Could not open the alarm screen over other apps", e)
                }
                main.postDelayed({ release(app) }, WINDOW_TIMEOUT_MS)
            }, if (shown) START_DELAY_MS else 0L)
        }
        return true
    }

    /** Removes the helper window; called once the alarm screen is up. */
    fun release(context: Context) {
        main.post {
            val view = window ?: return@post
            window = null
            try {
                windowManager(context).removeView(view)
            } catch (e: Exception) {
                Log.w(TAG, "Overlay window already gone", e)
            }
        }
    }

    private fun showWindow(context: Context): Boolean {
        if (window != null) return true
        val type = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }
        val params = WindowManager.LayoutParams(
            1,
            1,
            type,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.START
        }
        return try {
            val view = View(context)
            windowManager(context).addView(view, params)
            window = view
            true
        } catch (e: Exception) {
            Log.w(TAG, "Could not add the overlay window", e)
            false
        }
    }

    private fun windowManager(context: Context): WindowManager =
        context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
}
