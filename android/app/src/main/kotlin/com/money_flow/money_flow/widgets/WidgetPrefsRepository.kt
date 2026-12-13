package com.money_flow.money_flow.widgets

import android.content.Context
import android.content.SharedPreferences
import org.json.JSONArray
import java.util.Locale

object WidgetPrefsRepository {
    private const val KEY_CURRENCY = "currency"
    private const val KEY_CURRENCY_LABEL = "currency_label"
    private const val KEY_LOCALE_CODE = "locale_code"
    private const val KEY_OPEN_APP_LABEL = "open_app_label"
    private const val KEY_ADD_LABEL_TEMPLATE = "add_label_template"
    private const val KEY_ADDED_TOAST_TEMPLATE = "added_toast_template"
    private const val KEY_PIN_CATEGORIES_TOAST = "pin_categories_toast"
    private const val KEY_SELECT_AMOUNT_TOAST = "select_amount_toast"
    private const val KEY_RESET_SELECTION_DESC = "reset_selection_desc"
    private const val KEY_PRIMARY_COLOR = "primary_color"
    private const val KEY_SURFACE_COLOR = "surface_color"
    private const val KEY_SURFACE_ELEVATED_COLOR = "surface_elevated_color"
    private const val KEY_BORDER_COLOR = "border_color"
    private const val KEY_TEXT_COLOR = "text_color"
    private const val KEY_ON_PRIMARY_COLOR = "on_primary_color"
    private const val KEY_IS_DARK = "is_dark"
    private const val KEY_AMOUNT_MODE = "amount_mode"
    private const val KEY_QUICK_AMOUNTS = "quick_amounts_json"
    private const val KEY_CATEGORIES = "categories_json"

    private const val KEY_SELECTED_CATEGORY_INDEX = "selected_category_index"
    private const val KEY_SELECTED_AMOUNT_INDEX = "selected_amount_index"
    private const val KEY_PENDING_AMOUNT = "pending_amount"

    fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences(WidgetConstants.PREFS_NAME, Context.MODE_PRIVATE)

    @Synchronized
    fun saveSyncedData(context: Context, data: Map<String, Any?>) {
        val editor = prefs(context).edit()

        (data["currency"] as? String)?.let { editor.putString(KEY_CURRENCY, it) }
        (data["currencyLabel"] as? String)?.let { editor.putString(KEY_CURRENCY_LABEL, it) }
        (data["localeCode"] as? String)?.let { editor.putString(KEY_LOCALE_CODE, it) }
        (data["openAppLabel"] as? String)?.let { editor.putString(KEY_OPEN_APP_LABEL, it) }
        (data["addLabelTemplate"] as? String)?.let {
            editor.putString(KEY_ADD_LABEL_TEMPLATE, it)
        }
        (data["addedToastTemplate"] as? String)?.let {
            editor.putString(KEY_ADDED_TOAST_TEMPLATE, it)
        }
        (data["pinCategoriesToast"] as? String)?.let {
            editor.putString(KEY_PIN_CATEGORIES_TOAST, it)
        }
        (data["selectAmountToast"] as? String)?.let {
            editor.putString(KEY_SELECT_AMOUNT_TOAST, it)
        }
        (data["resetSelectionDesc"] as? String)?.let {
            editor.putString(KEY_RESET_SELECTION_DESC, it)
        }
        (data["primaryColor"] as? Number)?.toInt()?.let {
            editor.putInt(KEY_PRIMARY_COLOR, it)
        }
        (data["surfaceColor"] as? Number)?.toInt()?.let {
            editor.putInt(KEY_SURFACE_COLOR, it)
        }
        (data["surfaceElevatedColor"] as? Number)?.toInt()?.let {
            editor.putInt(KEY_SURFACE_ELEVATED_COLOR, it)
        }
        (data["borderColor"] as? Number)?.toInt()?.let {
            editor.putInt(KEY_BORDER_COLOR, it)
        }
        (data["textColor"] as? Number)?.toInt()?.let {
            editor.putInt(KEY_TEXT_COLOR, it)
        }
        (data["onPrimaryColor"] as? Number)?.toInt()?.let {
            editor.putInt(KEY_ON_PRIMARY_COLOR, it)
        }
        (data["isDark"] as? Boolean)?.let { editor.putBoolean(KEY_IS_DARK, it) }
        (data["amountMode"] as? String)?.let { editor.putString(KEY_AMOUNT_MODE, it) }

        val quickAmounts = (data["quickAmounts"] as? List<*>)
            ?.mapNotNull { (it as? Number)?.toDouble() }
            ?: emptyList()
        if (quickAmounts.isNotEmpty()) {
            val arr = JSONArray()
            quickAmounts.forEach { arr.put(it) }
            editor.putString(KEY_QUICK_AMOUNTS, arr.toString())
        }

        val categoriesRaw = data["categories"] as? List<*>
        if (categoriesRaw != null) {
            editor.putString(
                KEY_CATEGORIES,
                WidgetCategoryItem.fromRawList(categoriesRaw).toString()
            )
        }

        editor.apply()

        val categories = getCategories(context)
        val selected = getSelectedCategoryIndex(context)
        if (categories.isNotEmpty() && selected >= categories.size) {
            setSelectedCategoryIndex(context, 0)
        }
    }

    fun getCurrency(context: Context): String =
        prefs(context).getString(KEY_CURRENCY, "EGP") ?: "EGP"

    fun isArabic(context: Context): Boolean {
        val saved = prefs(context).getString(KEY_LOCALE_CODE, null)
        return if (!saved.isNullOrBlank()) {
            saved == "ar"
        } else {
            Locale.getDefault().language == "ar"
        }
    }

    fun getCurrencyLabel(context: Context): String {
        val saved = prefs(context).getString(KEY_CURRENCY_LABEL, null)
        if (!saved.isNullOrBlank()) return saved
        val raw = getCurrency(context)
        return if (isArabic(context) && raw.equals("EGP", ignoreCase = true)) {
            "ج.م"
        } else {
            raw
        }
    }

    fun getOpenAppLabel(context: Context): String {
        val fallback = if (isArabic(context)) "فتح ماني فلو" else "Open Money Flow"
        return prefs(context).getString(KEY_OPEN_APP_LABEL, null)
            ?.takeIf { it.isNotBlank() } ?: fallback
    }

    fun getAddLabelTemplate(context: Context): String {
        val fallback = if (isArabic(context)) "إضافة {category}" else "Add {category}"
        return prefs(context).getString(KEY_ADD_LABEL_TEMPLATE, null)
            ?.takeIf { it.isNotBlank() } ?: fallback
    }

    fun getAddedToastTemplate(context: Context): String {
        val fallback = if (isArabic(context)) {
            "تمت إضافة {category} {amount} ✓"
        } else {
            "Added {category} {amount} ✓"
        }
        return prefs(context).getString(KEY_ADDED_TOAST_TEMPLATE, null)
            ?.takeIf { it.isNotBlank() } ?: fallback
    }

    fun getPinCategoriesToast(context: Context): String {
        val fallback = if (isArabic(context)) {
            "ثبّت الفئات من إعدادات ماني فلو أولاً."
        } else {
            "Pin categories in Money Flow Settings first."
        }
        return prefs(context).getString(KEY_PIN_CATEGORIES_TOAST, null)
            ?.takeIf { it.isNotBlank() } ?: fallback
    }

    fun getSelectAmountToast(context: Context): String {
        val fallback = if (isArabic(context)) "اختر مبلغاً أولاً." else "Select an amount first."
        return prefs(context).getString(KEY_SELECT_AMOUNT_TOAST, null)
            ?.takeIf { it.isNotBlank() } ?: fallback
    }

    fun getResetSelectionDesc(context: Context): String {
        val fallback = if (isArabic(context)) "إعادة تعيين التحديد" else "Reset selection"
        return prefs(context).getString(KEY_RESET_SELECTION_DESC, null)
            ?.takeIf { it.isNotBlank() } ?: fallback
    }

    fun getPrimaryColor(context: Context): Int =
        prefs(context).getInt(KEY_PRIMARY_COLOR, WidgetConstants.DEFAULT_PRIMARY_COLOR)

    fun getSurfaceColor(context: Context): Int =
        prefs(context).getInt(KEY_SURFACE_COLOR, WidgetConstants.DEFAULT_SURFACE_COLOR)

    fun getSurfaceElevatedColor(context: Context): Int =
        prefs(context).getInt(
            KEY_SURFACE_ELEVATED_COLOR,
            WidgetConstants.DEFAULT_SURFACE_ELEVATED_COLOR
        )

    fun getBorderColor(context: Context): Int =
        prefs(context).getInt(KEY_BORDER_COLOR, WidgetConstants.DEFAULT_BORDER_COLOR)

    fun getTextColor(context: Context): Int =
        prefs(context).getInt(KEY_TEXT_COLOR, WidgetConstants.DEFAULT_TEXT_COLOR)

    fun getOnPrimaryColor(context: Context): Int =
        prefs(context).getInt(KEY_ON_PRIMARY_COLOR, WidgetConstants.DEFAULT_ON_PRIMARY_COLOR)

    fun isDarkTheme(context: Context): Boolean =
        prefs(context).getBoolean(KEY_IS_DARK, true)

    fun isAdditiveMode(context: Context): Boolean =
        prefs(context).getString(KEY_AMOUNT_MODE, "additive") == "additive"

    fun getQuickAmounts(context: Context): List<Double> {
        val raw = prefs(context).getString(KEY_QUICK_AMOUNTS, null)
        val defaults = listOf(5.0, 10.0, 20.0, 50.0)
        if (raw.isNullOrBlank()) return defaults
        return try {
            val arr = JSONArray(raw)
            val parsed = (0 until arr.length()).mapNotNull { idx ->
                val v = arr.optDouble(idx, -1.0)
                if (v > 0) v else null
            }
            if (parsed.size == 4) parsed else defaults
        } catch (_: Exception) {
            defaults
        }
    }

    fun getCategories(context: Context): List<WidgetCategoryItem> =
        WidgetCategoryItem.parseList(prefs(context).getString(KEY_CATEGORIES, null))

    fun getSelectedCategoryIndex(context: Context): Int =
        prefs(context).getInt(KEY_SELECTED_CATEGORY_INDEX, 0).coerceAtLeast(0)

    fun setSelectedCategoryIndex(context: Context, index: Int) {
        prefs(context).edit()
            .putInt(KEY_SELECTED_CATEGORY_INDEX, index.coerceAtLeast(0))
            .apply()
    }

    fun getSelectedAmountIndex(context: Context): Int =
        prefs(context).getInt(KEY_SELECTED_AMOUNT_INDEX, -1)

    fun getPendingAmount(context: Context): Double =
        prefs(context).getString(KEY_PENDING_AMOUNT, "0.0")?.toDoubleOrNull() ?: 0.0

    fun setPendingAmountSelection(context: Context, amountIndex: Int, amount: Double) {
        prefs(context).edit()
            .putInt(KEY_SELECTED_AMOUNT_INDEX, amountIndex)
            .putString(KEY_PENDING_AMOUNT, amount.coerceAtLeast(0.0).toString())
            .apply()
    }

    fun clearPendingAmountSelection(context: Context) {
        setPendingAmountSelection(context, -1, 0.0)
    }
}
