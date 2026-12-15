package com.noorquran.app

import android.app.Application

class QuranApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        WebViewDataDir.avoidLocked(this)
    }
}
