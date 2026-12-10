package com.zcode.sensorlogger.ui

import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.util.AttributeSet
import android.view.View
import kotlin.math.max
import kotlin.math.min

/** Native live-history line chart for the sensor detail screen. */
class SensorChartView @JvmOverloads constructor(context: Context, attrs: AttributeSet? = null) : View(context, attrs) {
    private val grid = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0xFFE0E0E0.toInt(); strokeWidth = 1f }
    private val labels = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0xFF666666.toInt(); textSize = 28f }
    private val paints = listOf(
        Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0xFFD84343.toInt(); strokeWidth = 3.5f; style = Paint.Style.STROKE },
        Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0xFF3688C8.toInt(); strokeWidth = 3.5f; style = Paint.Style.STROKE },
        Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0xFF30966A.toInt(); strokeWidth = 3.5f; style = Paint.Style.STROKE },
    )
    private val samples = ArrayList<FloatArray>()
    fun addSample(values: FloatArray) {
        if (values.isEmpty()) return
        samples.add(values.copyOf(min(3, values.size)))
        if (samples.size > 72) samples.removeAt(0)
        invalidate()
    }
    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        val left = 54f; val right = width - 18f; val top = 18f; val bottom = height - 46f
        if (right <= left || bottom <= top) return
        for (i in 0..4) {
            val y = top + (bottom - top) * i / 4f
            canvas.drawLine(left, y, right, y, grid)
        }
        canvas.drawLine(left, top, left, bottom, grid)
        canvas.drawText("Samples", (left + right) / 2f - 42f, height - 8f, labels)
        if (samples.size < 2) {
            canvas.drawText("Waiting for samples…", left + 14f, (top + bottom) / 2f, labels)
            return
        }
        val seriesCount = samples.maxOf { it.size }.coerceAtMost(3)
        for (axis in 0 until seriesCount) {
            var low = Float.POSITIVE_INFINITY; var high = Float.NEGATIVE_INFINITY
            samples.forEach { if (axis < it.size) { low = min(low, it[axis]); high = max(high, it[axis]) } }
            if (!low.isFinite() || !high.isFinite()) continue
            val range = max(0.0001f, high - low)
            val path = Path()
            samples.forEachIndexed { index, values ->
                val x = left + (right - left) * index / (samples.size - 1).toFloat()
                val value = if (axis < values.size) values[axis] else low
                val y = bottom - (value - low) / range * (bottom - top)
                if (index == 0) path.moveTo(x, y) else path.lineTo(x, y)
            }
            canvas.drawPath(path, paints[axis])
        }
    }
}
