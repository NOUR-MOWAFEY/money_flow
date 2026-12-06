package com.money_flow.money_flow.widgets

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class WidgetBridgeHandler(
    private val context: Context,
    private val initialIntentProvider: () -> Intent?
) {
    private var channel: MethodChannel? = null

    fun attach(flutterEngine: FlutterEngine) {
        val methodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            WidgetConstants.CHANNEL_NAME
        )
        channel = methodChannel

        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "syncWidgetData" -> {
                    @Suppress("UNCHECKED_CAST")
                    val args = call.arguments as? Map<String, Any?> ?: emptyMap()
                    WidgetPrefsRepository.saveSyncedData(context, args)
                    QuickAddWidgetProvider.updateAll(context)
                    result.success(null)
                }

                "consumePendingTransactions" -> {
                    result.success(PendingTransactionsStore.consumePendingTransactions(context))
                }

                "getInitialLaunchAction" -> {
                    result.success(extractLaunchPayload(initialIntentProvider()))
                }

                "requestPinWidget" -> {
                    result.success(requestPinQuickAddWidget())
                }

                else -> result.notImplemented()
            }
        }
    }

    fun handleNewIntent(intent: Intent) {
        val payload = extractLaunchPayload(intent) ?: return
        channel?.invokeMethod("onLaunchAction", payload)
    }

    private fun extractLaunchPayload(sourceIntent: Intent?): Map<String, Any?>? {
        if (sourceIntent == null) return null
        val action = sourceIntent.getStringExtra(WidgetConstants.EXTRA_WIDGET_ACTION)
            ?: return null

        val payload = mutableMapOf<String, Any?>("action" to action)
        sourceIntent.getStringExtra(WidgetConstants.EXTRA_CATEGORY_TITLE)?.let {
            payload["categoryTitle"] = it
        }
        if (sourceIntent.hasExtra(WidgetConstants.EXTRA_IS_EXPENSE)) {
            payload["isExpense"] = sourceIntent.getBooleanExtra(
                WidgetConstants.EXTRA_IS_EXPENSE,
                true
            )
        }
        if (sourceIntent.hasExtra(WidgetConstants.EXTRA_INITIAL_AMOUNT)) {
            payload["initialAmount"] = sourceIntent.getDoubleExtra(
                WidgetConstants.EXTRA_INITIAL_AMOUNT,
                0.0
            )
        }

        // Consume extras so rotation or recreation does not replay the route.
        sourceIntent.removeExtra(WidgetConstants.EXTRA_WIDGET_ACTION)
        sourceIntent.removeExtra(WidgetConstants.EXTRA_CATEGORY_TITLE)
        sourceIntent.removeExtra(WidgetConstants.EXTRA_IS_EXPENSE)
        sourceIntent.removeExtra(WidgetConstants.EXTRA_INITIAL_AMOUNT)

        return payload
    }

    private fun requestPinQuickAddWidget(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        val appWidgetManager = AppWidgetManager.getInstance(context)
        if (!appWidgetManager.isRequestPinAppWidgetSupported) return false

        return appWidgetManager.requestPinAppWidget(
            ComponentName(context, QuickAddWidgetProvider::class.java),
            null,
            null
        )
    }
}
