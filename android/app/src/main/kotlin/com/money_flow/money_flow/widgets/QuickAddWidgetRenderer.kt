package com.money_flow.money_flow.widgets

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.graphics.Color
import android.view.View
import android.widget.RemoteViews
import com.money_flow.money_flow.MainActivity
import com.money_flow.money_flow.R
import java.io.File

object QuickAddWidgetRenderer {
    private val CATEGORY_CONTAINER_IDS = intArrayOf(
        R.id.cat_btn_0, R.id.cat_btn_1, R.id.cat_btn_2, R.id.cat_btn_3
    )
    private val CATEGORY_BG_IDS = intArrayOf(
        R.id.cat_bg_0, R.id.cat_bg_1, R.id.cat_bg_2, R.id.cat_bg_3
    )
    private val CATEGORY_STROKE_IDS = intArrayOf(
        R.id.cat_stroke_0, R.id.cat_stroke_1, R.id.cat_stroke_2, R.id.cat_stroke_3
    )
    private val CATEGORY_ICON_IDS = intArrayOf(
        R.id.cat_icon_0, R.id.cat_icon_1, R.id.cat_icon_2, R.id.cat_icon_3
    )

    private val AMOUNT_CONTAINER_IDS = intArrayOf(
        R.id.amt_btn_0, R.id.amt_btn_1, R.id.amt_btn_2, R.id.amt_btn_3
    )
    private val AMOUNT_BG_IDS = intArrayOf(
        R.id.amt_bg_0, R.id.amt_bg_1, R.id.amt_bg_2, R.id.amt_bg_3
    )
    private val AMOUNT_STROKE_IDS = intArrayOf(
        R.id.amt_stroke_0, R.id.amt_stroke_1, R.id.amt_stroke_2, R.id.amt_stroke_3
    )
    private val AMOUNT_LABEL_IDS = intArrayOf(
        R.id.amt_label_0, R.id.amt_label_1, R.id.amt_label_2, R.id.amt_label_3
    )

    fun buildRemoteViews(context: Context): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.widget_quick_add)
        val primaryColor = WidgetPrefsRepository.getPrimaryColor(context)
        val surfaceColor = WidgetPrefsRepository.getSurfaceColor(context)
        val surfaceElevatedColor = WidgetPrefsRepository.getSurfaceElevatedColor(context)
        val borderColor = WidgetPrefsRepository.getBorderColor(context)
        val textColor = WidgetPrefsRepository.getTextColor(context)
        val onPrimaryColor = WidgetPrefsRepository.getOnPrimaryColor(context)
        val isDark = WidgetPrefsRepository.isDarkTheme(context)
        val currency = WidgetPrefsRepository.getCurrency(context)
        val categories = WidgetPrefsRepository.getCategories(context)
        val amounts = WidgetPrefsRepository.getQuickAmounts(context)
        val isAdditive = WidgetPrefsRepository.isAdditiveMode(context)
        val pendingAmount = WidgetPrefsRepository.getPendingAmount(context)
        val selectedCatIndex = if (categories.isNotEmpty()) {
            WidgetPrefsRepository.getSelectedCategoryIndex(context)
                .coerceIn(0, categories.lastIndex)
        } else {
            0
        }
        val selectedAmtIndex = if (pendingAmount > 0.0) {
            WidgetPrefsRepository.getSelectedAmountIndex(context)
        } else {
            -1
        }

        views.setInt(R.id.quick_add_root_bg, "setColorFilter", surfaceColor)
        views.setInt(R.id.quick_add_root_stroke, "setColorFilter", borderColor)

        bindCategoriesRow(context, views, categories, selectedCatIndex, surfaceElevatedColor)
        bindAmountsRow(
            context,
            views,
            amounts,
            isAdditive,
            selectedAmtIndex,
            surfaceElevatedColor,
            primaryColor,
            textColor
        )
        bindActionsRow(
            context,
            views,
            categories.getOrNull(selectedCatIndex),
            pendingAmount,
            currency,
            primaryColor,
            surfaceColor,
            textColor,
            onPrimaryColor,
            isDark
        )
        return views
    }

    private fun bindCategoriesRow(
        context: Context,
        views: RemoteViews,
        categories: List<WidgetCategoryItem>,
        selectedCatIndex: Int,
        unselectedTileFill: Int
    ) {
        for (i in 0 until 4) {
            if (i >= categories.size) {
                views.setViewVisibility(CATEGORY_CONTAINER_IDS[i], View.INVISIBLE)
                continue
            }

            val cat = categories[i]
            val isSelected = i == selectedCatIndex
            views.setViewVisibility(CATEGORY_CONTAINER_IDS[i], View.VISIBLE)
            views.setInt(
                CATEGORY_BG_IDS[i],
                "setColorFilter",
                if (isSelected) cat.containerColor else unselectedTileFill
            )
            views.setViewVisibility(
                CATEGORY_STROKE_IDS[i],
                if (isSelected) View.VISIBLE else View.GONE
            )
            if (isSelected) {
                views.setInt(CATEGORY_STROKE_IDS[i], "setColorFilter", cat.iconColor)
            }

            val iconFile = if (cat.iconPath.isNotEmpty()) File(cat.iconPath) else null
            val bitmap = if (iconFile != null && iconFile.exists()) {
                BitmapFactory.decodeFile(iconFile.absolutePath)
            } else {
                null
            }
            if (bitmap != null) {
                views.setImageViewBitmap(CATEGORY_ICON_IDS[i], bitmap)
            } else {
                views.setImageViewResource(
                    CATEGORY_ICON_IDS[i],
                    R.drawable.ic_widget_category_fallback
                )
            }

            views.setContentDescription(CATEGORY_CONTAINER_IDS[i], cat.title)
            views.setOnClickPendingIntent(
                CATEGORY_CONTAINER_IDS[i],
                buildBroadcastIntent(
                    context,
                    QuickAddWidgetProvider.ACTION_SELECT_CATEGORY,
                    300 + i,
                    i
                )
            )
        }
    }

    private fun bindAmountsRow(
        context: Context,
        views: RemoteViews,
        amounts: List<Double>,
        isAdditive: Boolean,
        selectedAmtIndex: Int,
        unselectedTileFill: Int,
        primaryColor: Int,
        textColor: Int
    ) {
        val selectedAmtFill = WidgetFormatters.blendColors(unselectedTileFill, primaryColor, 0.28f)
        for (i in 0 until 4) {
            val value = amounts.getOrElse(i) { 50.0 }
            val text = WidgetFormatters.formatCompactAmount(value)
            val isSelected = i == selectedAmtIndex
            views.setTextViewText(AMOUNT_LABEL_IDS[i], if (isAdditive) "+$text" else text)
            views.setTextColor(AMOUNT_LABEL_IDS[i], textColor)
            views.setInt(
                AMOUNT_BG_IDS[i],
                "setColorFilter",
                if (isSelected) selectedAmtFill else unselectedTileFill
            )
            views.setViewVisibility(
                AMOUNT_STROKE_IDS[i],
                if (isSelected) View.VISIBLE else View.GONE
            )
            if (isSelected) {
                views.setInt(AMOUNT_STROKE_IDS[i], "setColorFilter", primaryColor)
            }
            views.setOnClickPendingIntent(
                AMOUNT_CONTAINER_IDS[i],
                buildBroadcastIntent(
                    context,
                    QuickAddWidgetProvider.ACTION_TAP_AMOUNT,
                    400 + i,
                    i
                )
            )
        }
    }

    private fun bindActionsRow(
        context: Context,
        views: RemoteViews,
        selectedCategory: WidgetCategoryItem?,
        pendingAmount: Double,
        currency: String,
        primaryColor: Int,
        surfaceColor: Int,
        textColor: Int,
        onPrimaryColor: Int,
        isDark: Boolean
    ) {
        val errorRed = Color.parseColor("#DD3C31")
        views.setInt(R.id.quick_add_submit_bg, "setColorFilter", primaryColor)
        views.setTextColor(R.id.quick_add_submit_label_centered, onPrimaryColor)
        views.setTextColor(R.id.quick_add_submit_label, onPrimaryColor)
        views.setTextColor(R.id.quick_add_submit_amount, onPrimaryColor)
        views.setInt(
            R.id.quick_add_reset_bg,
            "setColorFilter",
            WidgetFormatters.blendColors(
                surfaceColor,
                errorRed,
                if (isDark) 0.35f else 0.16f
            )
        )
        views.setInt(
            R.id.quick_add_reset_icon,
            "setColorFilter",
            if (isDark) textColor else errorRed
        )
        views.setOnClickPendingIntent(
            R.id.quick_add_reset_container,
            buildBroadcastIntent(context, QuickAddWidgetProvider.ACTION_RESET_SELECTION, 205, null)
        )

        if (pendingAmount > 0.0 && selectedCategory != null) {
            val sign = if (selectedCategory.isExpense) "-" else "+"
            val formatted = WidgetFormatters.formatCompactAmount(pendingAmount)
            views.setViewVisibility(R.id.quick_add_submit_label_centered, View.GONE)
            views.setViewVisibility(R.id.quick_add_submit_split_row, View.VISIBLE)
            views.setTextViewText(R.id.quick_add_submit_label, "Add ${selectedCategory.title}")
            views.setTextViewText(R.id.quick_add_submit_amount, "$sign$formatted $currency")
            views.setOnClickPendingIntent(
                R.id.quick_add_submit_container,
                buildBroadcastIntent(
                    context,
                    QuickAddWidgetProvider.ACTION_SUBMIT_TRANSACTION,
                    203,
                    null
                )
            )
        } else {
            views.setViewVisibility(R.id.quick_add_submit_label_centered, View.VISIBLE)
            views.setViewVisibility(R.id.quick_add_submit_split_row, View.GONE)
            views.setTextViewText(R.id.quick_add_submit_label_centered, "Open Money Flow")

            val openAppIntent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP
            }
            val openAppPending = PendingIntent.getActivity(
                context,
                204,
                openAppIntent,
                WidgetConstants.PENDING_INTENT_FLAGS
            )
            views.setOnClickPendingIntent(R.id.quick_add_submit_container, openAppPending)
        }
    }

    private fun buildBroadcastIntent(
        context: Context,
        action: String,
        requestCode: Int,
        index: Int?
    ): PendingIntent {
        val intent = Intent(context, QuickAddWidgetProvider::class.java).apply {
            this.action = action
            if (index != null) {
                putExtra(QuickAddWidgetProvider.EXTRA_INDEX, index)
            }
        }
        return PendingIntent.getBroadcast(
            context,
            requestCode,
            intent,
            WidgetConstants.PENDING_INTENT_FLAGS
        )
    }
}
