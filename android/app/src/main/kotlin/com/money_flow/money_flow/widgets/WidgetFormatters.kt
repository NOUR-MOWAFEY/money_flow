package com.money_flow.money_flow.widgets

import android.graphics.Color
import java.text.NumberFormat
import java.util.Locale

object WidgetFormatters {

    fun formatCompactAmount(value: Double): String {
        val formatter = NumberFormat.getNumberInstance(Locale.US)
        return if (value == value.toLong().toDouble()) {
            formatter.maximumFractionDigits = 0
            formatter.format(value.toLong())
        } else {
            formatter.minimumFractionDigits = 0
            formatter.maximumFractionDigits = 2
            formatter.format(value)
        }
    }

    fun blendColors(base: Int, tint: Int, ratio: Float): Int {
        val inv = 1f - ratio
        val r = (Color.red(base) * inv + Color.red(tint) * ratio).toInt().coerceIn(0, 255)
        val g = (Color.green(base) * inv + Color.green(tint) * ratio).toInt().coerceIn(0, 255)
        val b = (Color.blue(base) * inv + Color.blue(tint) * ratio).toInt().coerceIn(0, 255)
        return Color.rgb(r, g, b)
    }
}
