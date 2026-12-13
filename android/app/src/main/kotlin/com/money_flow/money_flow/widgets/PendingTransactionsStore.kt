package com.money_flow.money_flow.widgets

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

object PendingTransactionsStore {
    private const val KEY_PENDING_TRANSACTIONS = "pending_transactions"

    @Synchronized
    fun recordQuickTransaction(
        context: Context,
        category: WidgetCategoryItem,
        amount: Double
    ): String {
        val prefs = WidgetPrefsRepository.prefs(context)
        val existingRaw = prefs.getString(KEY_PENDING_TRANSACTIONS, "[]") ?: "[]"
        val arr = try {
            JSONArray(existingRaw)
        } catch (_: Exception) {
            JSONArray()
        }

        val now = Date()
        val isoFormatter = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS", Locale.US)
        val id = "widget_${System.currentTimeMillis()}_${System.nanoTime()}"

        arr.put(
            JSONObject()
                .put("id", id)
                .put("title", category.title)
                .put("amount", amount)
                .put("isExpense", category.isExpense)
                .put("dateIso", isoFormatter.format(now))
        )

        prefs.edit().putString(KEY_PENDING_TRANSACTIONS, arr.toString()).apply()
        WidgetPrefsRepository.clearPendingAmountSelection(context)

        val sign = if (category.isExpense) "-" else "+"
        val isArabic = WidgetPrefsRepository.isArabic(context)
        val currencyLabel = WidgetPrefsRepository.getCurrencyLabel(context)
        val compact = WidgetFormatters.formatCompactAmount(amount, useArabicDigits = isArabic)
        val formattedAmount = if (isArabic) {
            "\u200E$currencyLabel \u200E$compact $sign"
        } else {
            "$sign$compact $currencyLabel"
        }
        return WidgetPrefsRepository.getAddedToastTemplate(context)
            .replace("{category}", category.displayTitle)
            .replace("{amount}", formattedAmount)
    }

    @Synchronized
    fun consumePendingTransactions(context: Context): List<Map<String, Any>> {
        val prefs = WidgetPrefsRepository.prefs(context)
        val raw = prefs.getString(KEY_PENDING_TRANSACTIONS, null) ?: return emptyList()
        val result = mutableListOf<Map<String, Any>>()
        try {
            val arr = JSONArray(raw)
            for (i in 0 until arr.length()) {
                val obj = arr.optJSONObject(i) ?: continue
                result.add(
                    mapOf(
                        "id" to obj.optString("id", ""),
                        "title" to obj.optString("title", ""),
                        "amount" to obj.optDouble("amount", 0.0),
                        "isExpense" to obj.optBoolean("isExpense", true),
                        "dateIso" to obj.optString("dateIso", "")
                    )
                )
            }
        } catch (_: Exception) {
            // Return whatever parsed safely.
        } finally {
            prefs.edit().remove(KEY_PENDING_TRANSACTIONS).apply()
        }
        return result
    }
}
