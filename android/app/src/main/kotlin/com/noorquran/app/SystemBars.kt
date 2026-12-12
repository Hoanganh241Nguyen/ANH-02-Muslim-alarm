package com.noorquran.app

import android.view.Window
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat

/**
 * Status bar shown, navigation bar hidden. Dart asks for the same
 * (SystemUiMode.manual, top only), but in that mode Flutter leaves the
 * navigation bar on screen once a swipe (or, before Android 11, any touch)
 * has brought it back. Here it hides again on its own.
 */
object SystemBars {
    fun hideNavigationBar(window: Window) {
        WindowCompat.getInsetsController(window, window.decorView).apply {
            systemBarsBehavior =
                WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            hide(WindowInsetsCompat.Type.navigationBars())
        }
    }
}
