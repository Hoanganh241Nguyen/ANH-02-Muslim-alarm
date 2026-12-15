package com.noorquran.app

import android.content.Context
import android.os.Build
import android.util.Log
import android.webkit.WebView
import java.io.File
import java.io.RandomAccessFile
import java.nio.channels.OverlappingFileLockException

/**
 * Keeps the ads' WebView from crashing the app at start.
 *
 * Since Android 9 only one process may use a WebView data directory, and the
 * WebView crashes the app when another one holds its lock. The app has a
 * single process, but an old one that Android killed can linger (a "zombie")
 * and still hold the lock when the app starts again. This run then uses a
 * spare directory: only WebView cookies and cache are separate, nothing of
 * the app's own.
 */
object WebViewDataDir {
    private const val TAG = "WebViewDataDir"
    private val SPARE_SUFFIXES = listOf("spare1", "spare2")

    /** Call first thing in the process, before anything creates a WebView. */
    fun avoidLocked(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) return
        try {
            if (!isLocked(context, null)) return
            val suffix = SPARE_SUFFIXES.firstOrNull { !isLocked(context, it) } ?: return
            WebView.setDataDirectorySuffix(suffix)
            Log.w(TAG, "WebView data is held by an old process; using $suffix")
        } catch (e: Exception) {
            // Leave it to the WebView, as before.
            Log.w(TAG, "Could not check the WebView data directory", e)
        }
    }

    /** The WebView's own lock file: app_webview[_suffix]/webview_data.lock. */
    private fun isLocked(context: Context, suffix: String?): Boolean {
        val dir = if (suffix == null) "app_webview" else "app_webview_$suffix"
        val file = File(File(context.applicationInfo.dataDir, dir), "webview_data.lock")
        // No WebView has run yet: nothing to hold.
        if (!file.exists()) return false
        return RandomAccessFile(file, "rw").use { opened ->
            val lock = try {
                opened.channel.tryLock()
            } catch (_: OverlappingFileLockException) {
                // This process has it already.
                return false
            }
            lock?.release()
            lock == null
        }
    }
}
