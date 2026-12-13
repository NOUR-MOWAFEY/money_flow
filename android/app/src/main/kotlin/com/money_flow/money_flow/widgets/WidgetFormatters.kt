package com.money_flow.money_flow.widgets

import android.graphics.Color
import java.text.NumberFormat
import java.util.Locale

object WidgetFormatters {
    private const val WESTERN_DIGITS = "0123456789"
    private const val EASTERN_DIGITS = "٠١٢٣٤٥٦٧٨٩"

    private fun isAnyDigit(ch: Char): Boolean =
        (ch in '0'..'9') || (ch in '\u0660'..'\u0669')

    fun toArabicDigits(text: String): String {
        val sb = StringBuilder(text.length)
        for (i in text.indices) {
            val ch = text[i]
            val idx = WESTERN_DIGITS.indexOf(ch)
            when {
                idx >= 0 -> sb.append(EASTERN_DIGITS[idx])
                ch == '.' && i > 0 && i + 1 < text.length &&
                    isAnyDigit(text[i - 1]) && isAnyDigit(text[i + 1]) -> sb.append(',')
                else -> sb.append(ch)
            }
        }
        return sb.toString()
    }

    fun formatCompactAmount(value: Double, useArabicDigits: Boolean = false): String {
        val formatter = NumberFormat.getNumberInstance(Locale.US).apply {
            if (useArabicDigits) isGroupingUsed = false
        }
        val raw = if (value == value.toLong().toDouble()) {
            formatter.maximumFractionDigits = 0
            formatter.format(value.toLong())
        } else {
            formatter.minimumFractionDigits = 0
            formatter.maximumFractionDigits = 2
            formatter.format(value)
        }
        return if (useArabicDigits) toArabicDigits(raw) else raw
    }

    fun blendColors(base: Int, tint: Int, ratio: Float): Int {
        val inv = 1f - ratio
        val r = (Color.red(base) * inv + Color.red(tint) * ratio).toInt().coerceIn(0, 255)
        val g = (Color.green(base) * inv + Color.green(tint) * ratio).toInt().coerceIn(0, 255)
        val b = (Color.blue(base) * inv + Color.blue(tint) * ratio).toInt().coerceIn(0, 255)
        return Color.rgb(r, g, b)
    }
}
