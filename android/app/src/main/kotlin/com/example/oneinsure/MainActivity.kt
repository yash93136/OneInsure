package com.example.oneinsure

import io.flutter.embedding.android.FlutterActivity
import android.content.ComponentCallbacks2

class MainActivity : FlutterActivity() {
    override fun onTrimMemory(level: Int) {
        super.onTrimMemory(level)
        if (level >= ComponentCallbacks2.TRIM_MEMORY_MODERATE) {
            flutterEngine?.renderer?.let {
                // Release Flutter's texture cache under memory pressure
            }
            System.gc()
        }
    }
}
