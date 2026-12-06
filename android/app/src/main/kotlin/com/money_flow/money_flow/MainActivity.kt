package com.money_flow.money_flow

import android.content.Intent
import com.money_flow.money_flow.widgets.WidgetBridgeHandler
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterFragmentActivity() {
    private val widgetBridge by lazy {
        WidgetBridgeHandler(applicationContext) { intent }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        widgetBridge.attach(flutterEngine)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        widgetBridge.handleNewIntent(intent)
    }
}
