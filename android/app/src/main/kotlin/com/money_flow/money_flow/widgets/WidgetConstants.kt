package com.money_flow.money_flow.widgets

import android.app.PendingIntent

object WidgetConstants {
    const val CHANNEL_NAME = "com.money_flow.money_flow/home_widget"
    const val PREFS_NAME = "money_flow_home_widget_prefs"
    const val DEFAULT_PRIMARY_COLOR = 0xFF0B6098.toInt()
    const val DEFAULT_SURFACE_COLOR = 0xFF303030.toInt()
    const val DEFAULT_SURFACE_ELEVATED_COLOR = 0xFF484848.toInt()
    const val DEFAULT_BORDER_COLOR = 0xFF454545.toInt()
    const val DEFAULT_TEXT_COLOR = 0xFFFFFFFF.toInt()
    const val DEFAULT_ON_PRIMARY_COLOR = 0xFFFFFFFF.toInt()
    const val DEFAULT_TILE_CONTAINER = 0xFF283540.toInt()
    const val DEFAULT_ICON_COLOR = 0xFFE0E0E0.toInt()

    const val EXTRA_WIDGET_ACTION = "extra_widget_action"
    const val EXTRA_CATEGORY_TITLE = "extra_category_title"
    const val EXTRA_IS_EXPENSE = "extra_is_expense"
    const val EXTRA_INITIAL_AMOUNT = "extra_initial_amount"
    const val ACTION_OPEN_ADD_TRANSACTION = "open_add_transaction"

    const val PENDING_INTENT_FLAGS =
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
}
