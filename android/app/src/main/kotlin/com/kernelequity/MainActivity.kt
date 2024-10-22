package com.kernelequity

import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL_CONTACT = "com.kernelequity/contact"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_CONTACT)
            .setMethodCallHandler { call, result ->
                if (call.method == "save") {
                    val data = call.arguments as? Map<String, Any>
                    ContactManager.save(this, data);
                    result.success(true)
                } else {
                    result.notImplemented()
                }
            }
    }

}
