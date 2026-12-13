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
        val isArabic = WidgetPrefsRepository.isArabic(context)
        val currencyLabel = WidgetPrefsRepository.getCurrencyLabel(context)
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
            isArabic,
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
            currencyLabel,
            isArabic,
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

            views.setContentDescription(CATEGORY_CONTAINER_IDS[i], cat.displayTitle)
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
        isArabic: Boolean,
        selectedAmtIndex: Int,
        unselectedTileFill: Int,
        primaryColor: Int,
        textColor: Int
    ) {
        val selectedAmtFill = WidgetFormatters.blendColors(unselectedTileFill, primaryColor, 0.28f)
        for (i in 0 until 4) {
            val value = amounts.getOrElse(i) { 50.0 }
            val text = WidgetFormatters.formatCompactAmount(value, useArabicDigits = isArabic)
            val isSelected = i == selectedAmtIndex
            val chipText = when {
                !isAdditive -> text
                isArabic -> "$text +"
                else -> "+$text"
            }
            views.setImageViewBitmap(
                AMOUNT_LABEL_IDS[i],
                WidgetTextBitmapRenderer.render(
                    context = context,
                    text = chipText,
                    textSizeSp = 17.5f,
                    minTextSizeSp = 13f,
                    maxWidthDp = 72f,
                    color = textColor,
                    forceLtr = true
                )
            )
            views.setContentDescription(AMOUNT_CONTAINER_IDS[i], chipText)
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
        currencyLabel: String,
        isArabic: Boolean,
        primaryColor: Int,
        surfaceColor: Int,
        textColor: Int,
        onPrimaryColor: Int,
        isDark: Boolean
    ) {
        val errorRed = Color.parseColor("#DD3C31")
        views.setInt(R.id.quick_add_submit_bg, "setColorFilter", primaryColor)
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
        views.setContentDescription(
            R.id.quick_add_reset_container,
            WidgetPrefsRepository.getResetSelectionDesc(context)
        )
        views.setOnClickPendingIntent(
            R.id.quick_add_reset_container,
            buildBroadcastIntent(context, QuickAddWidgetProvider.ACTION_RESET_SELECTION, 205, null)
        )

        if (pendingAmount > 0.0 && selectedCategory != null) {
            val sign = if (selectedCategory.isExpense) "-" else "+"
            val formatted = WidgetFormatters.formatCompactAmount(
                pendingAmount,
                useArabicDigits = isArabic
            )
            val addLabel = WidgetPrefsRepository.getAddLabelTemplate(context)
                .replace("{category}", selectedCategory.displayTitle)

            views.setViewVisibility(R.id.quick_add_submit_label_centered, View.GONE)
            views.setViewVisibility(R.id.quick_add_submit_split_row, View.VISIBLE)

            if (isArabic) {
                val signedText = "$formatted $sign"
                views.setViewVisibility(R.id.quick_add_submit_currency_left, View.VISIBLE)
                views.setViewVisibility(R.id.quick_add_submit_amount_left, View.VISIBLE)
                views.setViewVisibility(R.id.quick_add_submit_label_rtl, View.VISIBLE)
                views.setViewVisibility(R.id.quick_add_submit_label_ltr, View.GONE)
                views.setViewVisibility(R.id.quick_add_submit_amount_right, View.GONE)
                views.setImageViewBitmap(
                    R.id.quick_add_submit_currency_left,
                    WidgetTextBitmapRenderer.render(
                        context = context,
                        text = currencyLabel,
                        textSizeSp = 13f,
                        color = onPrimaryColor
                    )
                )
                views.setImageViewBitmap(
                    R.id.quick_add_submit_amount_left,
                    WidgetTextBitmapRenderer.render(
                        context = context,
                        text = signedText,
                        textSizeSp = 13f,
                        color = onPrimaryColor,
                        forceLtr = true
                    )
                )
                views.setImageViewBitmap(
                    R.id.quick_add_submit_label_rtl,
                    WidgetTextBitmapRenderer.render(
                        context = context,
                        text = addLabel,
                        textSizeSp = 13f,
                        minTextSizeSp = 10f,
                        maxWidthDp = 155f,
                        color = onPrimaryColor
                    )
                )
                views.setContentDescription(
                    R.id.quick_add_submit_container,
                    "$addLabel $currencyLabel $signedText"
                )
            } else {
                val signedText = "$sign$formatted $currencyLabel"
                views.setViewVisibility(R.id.quick_add_submit_currency_left, View.GONE)
                views.setViewVisibility(R.id.quick_add_submit_amount_left, View.GONE)
                views.setViewVisibility(R.id.quick_add_submit_label_rtl, View.GONE)
                views.setViewVisibility(R.id.quick_add_submit_label_ltr, View.VISIBLE)
                views.setViewVisibility(R.id.quick_add_submit_amount_right, View.VISIBLE)
                views.setImageViewBitmap(
                    R.id.quick_add_submit_label_ltr,
                    WidgetTextBitmapRenderer.render(
                        context = context,
                        text = addLabel,
                        textSizeSp = 13f,
                        minTextSizeSp = 10f,
                        maxWidthDp = 155f,
                        color = onPrimaryColor,
                        forceLtr = true
                    )
                )
                views.setImageViewBitmap(
                    R.id.quick_add_submit_amount_right,
                    WidgetTextBitmapRenderer.render(
                        context = context,
                        text = signedText,
                        textSizeSp = 13f,
                        color = onPrimaryColor,
                        forceLtr = true
                    )
                )
                views.setContentDescription(
                    R.id.quick_add_submit_container,
                    "$addLabel $signedText"
                )
            }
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
            val openLabel = WidgetPrefsRepository.getOpenAppLabel(context)
            views.setViewVisibility(R.id.quick_add_submit_label_centered, View.VISIBLE)
            views.setViewVisibility(R.id.quick_add_submit_split_row, View.GONE)
            views.setImageViewBitmap(
                R.id.quick_add_submit_label_centered,
                WidgetTextBitmapRenderer.render(
                    context = context,
                    text = openLabel,
                    textSizeSp = 14f,
                    minTextSizeSp = 11f,
                    maxWidthDp = 220f,
                    color = onPrimaryColor
                )
            )
            views.setContentDescription(R.id.quick_add_submit_container, openLabel)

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
