package com.money_flow.money_flow.widgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.Toast

class QuickAddWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        val views = QuickAddWidgetRenderer.buildRemoteViews(context)
        for (widgetId in appWidgetIds) {
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)

        when (intent.action) {
            ACTION_SELECT_CATEGORY -> handleSelectCategory(context, intent)
            ACTION_TAP_AMOUNT -> handleTapAmount(context, intent)
            ACTION_RESET_SELECTION -> handleResetSelection(context)
            ACTION_SUBMIT_TRANSACTION -> handleSubmitTransaction(context)
        }
    }

    private fun handleSelectCategory(context: Context, intent: Intent) {
        val index = intent.getIntExtra(EXTRA_INDEX, 0)
        WidgetPrefsRepository.setSelectedCategoryIndex(context, index)
        updateAll(context)
    }

    private fun handleTapAmount(context: Context, intent: Intent) {
        val index = intent.getIntExtra(EXTRA_INDEX, 0)
        val amounts = WidgetPrefsRepository.getQuickAmounts(context)
        if (index !in amounts.indices) return

        val tapped = amounts[index]
        if (WidgetPrefsRepository.isAdditiveMode(context)) {
            val nextAmount = WidgetPrefsRepository.getPendingAmount(context) + tapped
            WidgetPrefsRepository.setPendingAmountSelection(context, index, nextAmount)
        } else {
            val currentlySelected = WidgetPrefsRepository.getSelectedAmountIndex(context)
            if (currentlySelected == index && WidgetPrefsRepository.getPendingAmount(context) > 0.0) {
                WidgetPrefsRepository.setPendingAmountSelection(context, -1, 0.0)
            } else {
                WidgetPrefsRepository.setPendingAmountSelection(context, index, tapped)
            }
        }
        updateAll(context)
    }

    private fun handleResetSelection(context: Context) {
        val hasAmount = WidgetPrefsRepository.getPendingAmount(context) > 0.0 ||
            WidgetPrefsRepository.getSelectedAmountIndex(context) != -1
        if (hasAmount) {
            WidgetPrefsRepository.setPendingAmountSelection(context, -1, 0.0)
        } else {
            WidgetPrefsRepository.setSelectedCategoryIndex(context, 0)
        }
        updateAll(context)
    }

    private fun handleSubmitTransaction(context: Context) {
        val categories = WidgetPrefsRepository.getCategories(context)
        if (categories.isEmpty()) {
            Toast.makeText(
                context,
                WidgetPrefsRepository.getPinCategoriesToast(context),
                Toast.LENGTH_SHORT
            ).show()
            return
        }
        val selectedIdx = WidgetPrefsRepository.getSelectedCategoryIndex(context)
            .coerceIn(0, categories.lastIndex)
        val category = categories[selectedIdx]
        val amount = WidgetPrefsRepository.getPendingAmount(context)
        if (amount <= 0.0) {
            Toast.makeText(
                context,
                WidgetPrefsRepository.getSelectAmountToast(context),
                Toast.LENGTH_SHORT
            ).show()
            return
        }

        val feedback = PendingTransactionsStore.recordQuickTransaction(context, category, amount)
        Toast.makeText(context, feedback, Toast.LENGTH_SHORT).show()
        updateAll(context)
    }

    companion object {
        const val ACTION_SELECT_CATEGORY =
            "com.money_flow.money_flow.WIDGET_SELECT_CATEGORY"
        const val ACTION_TAP_AMOUNT =
            "com.money_flow.money_flow.WIDGET_TAP_AMOUNT"
        const val ACTION_RESET_SELECTION =
            "com.money_flow.money_flow.WIDGET_RESET_SELECTION"
        const val ACTION_SUBMIT_TRANSACTION =
            "com.money_flow.money_flow.WIDGET_SUBMIT_TRANSACTION"
        const val EXTRA_INDEX = "extra_index"

        fun updateAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val component = ComponentName(context, QuickAddWidgetProvider::class.java)
            val ids = manager.getAppWidgetIds(component)
            if (ids.isEmpty()) return
            val views = QuickAddWidgetRenderer.buildRemoteViews(context)
            for (id in ids) {
                manager.updateAppWidget(id, views)
            }
        }
    }
}
