package com.cubementor.cube_mentor

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Keep the screen on while the app is in the foreground, so it never
        // dims or locks mid-solve. The flag only applies while this window
        // is visible: Android releases it automatically when the app goes to
        // the background, and it needs no WAKE_LOCK permission.
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }
}
