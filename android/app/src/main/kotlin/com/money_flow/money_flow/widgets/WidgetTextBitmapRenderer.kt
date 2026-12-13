package com.money_flow.money_flow.widgets

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Typeface
import android.os.Build
import android.text.Layout
import android.text.StaticLayout
import android.text.TextDirectionHeuristics
import android.text.TextPaint
import android.util.TypedValue
import androidx.core.content.res.ResourcesCompat
import com.money_flow.money_flow.R
import kotlin.math.ceil

object WidgetTextBitmapRenderer {
    @Volatile
    private var cachedCairoBold: Typeface? = null

    private fun getCairoBold(context: Context): Typeface {
        cachedCairoBold?.let { return it }
        return synchronized(this) {
            cachedCairoBold ?: (ResourcesCompat.getFont(context, R.font.cairo_bold)
                ?: Typeface.DEFAULT_BOLD).also { cachedCairoBold = it }
        }
    }

    fun render(
        context: Context,
        text: String,
        textSizeSp: Float,
        color: Int,
        minTextSizeSp: Float = textSizeSp,
        maxWidthDp: Float? = null,
        forceLtr: Boolean = false
    ): Bitmap {
        val metrics = context.resources.displayMetrics
        val maxWidthPx = maxWidthDp?.let {
            TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, it, metrics)
                .toInt()
                .coerceAtLeast(1)
        }

        val paint = TextPaint(Paint.ANTI_ALIAS_FLAG or Paint.SUBPIXEL_TEXT_FLAG).apply {
            this.color = color
            this.typeface = getCairoBold(context)
        }

        var currentSp = textSizeSp
        paint.textSize = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, currentSp, metrics)
        if (maxWidthPx != null && minTextSizeSp < textSizeSp) {
            while (currentSp > minTextSizeSp &&
                Layout.getDesiredWidth(text, paint) > maxWidthPx
            ) {
                currentSp = (currentSp - 0.5f).coerceAtLeast(minTextSizeSp)
                paint.textSize =
                    TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, currentSp, metrics)
            }
        }

        val desiredWidth = ceil(Layout.getDesiredWidth(text, paint)).toInt().coerceAtLeast(1)
        val layoutWidth = if (maxWidthPx != null) {
            desiredWidth.coerceAtMost(maxWidthPx)
        } else {
            desiredWidth
        }

        val layout = buildStaticLayout(text, paint, layoutWidth, forceLtr)
        val bitmapHeight = layout.height.coerceAtLeast(1)
        val bitmap = Bitmap.createBitmap(layoutWidth, bitmapHeight, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        layout.draw(canvas)
        return bitmap
    }

    private fun buildStaticLayout(
        text: String,
        paint: TextPaint,
        width: Int,
        forceLtr: Boolean
    ): StaticLayout {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val direction = if (forceLtr) {
                TextDirectionHeuristics.LTR
            } else {
                TextDirectionHeuristics.FIRSTSTRONG_LTR
            }
            return StaticLayout.Builder.obtain(text, 0, text.length, paint, width)
                .setAlignment(Layout.Alignment.ALIGN_NORMAL)
                .setTextDirection(direction)
                .setMaxLines(1)
                .setIncludePad(false)
                .build()
        }

        @Suppress("DEPRECATION")
        return StaticLayout(
            text,
            paint,
            width,
            Layout.Alignment.ALIGN_NORMAL,
            1.0f,
            0.0f,
            false
        )
    }
}
