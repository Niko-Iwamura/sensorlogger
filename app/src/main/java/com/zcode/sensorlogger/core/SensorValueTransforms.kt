package com.zcode.sensorlogger.core

import kotlin.math.asin
import kotlin.math.atan2
import kotlin.math.pow
import kotlin.math.sqrt

/** Per-recording conversions from raw Android values to the recorded fields. */
class SensorValueTransforms {
    private var firstPressure: Double? = null
    private var firstStepCount: Double? = null

    private var zeroPending = false
    private var baseline: List<Double>? = null

    /** "Set Zero": the next orientation sample becomes the baseline. */
    fun resetOrientation() {
        zeroPending = true
    }

    /**
     * Orientation after Set Zero, as the original computes it: angles minus the
     * baseline angles, quaternion times the conjugate of the baseline.
     * [onZeroed] runs when the baseline is captured.
     */
    fun relativeOrientation(v: FloatArray, onZeroed: () -> Unit = {}): List<Double> {
        val raw = orientation(v) // qz, qy, qx, qw, roll, pitch, yaw
        if (zeroPending) {
            zeroPending = false
            baseline = raw
            onZeroed()
        }
        val r = baseline ?: return raw
        val (z, y, x, w) = raw
        val (bz, by, bx, bw) = r
        return listOf(
            -w * bz - x * by + y * bx + z * bw,
            -w * by + x * bz + y * bw - z * bx,
            -w * bx + x * bw - y * bz + z * by,
            w * bw + x * bx + y * by + z * bz,
            raw[4] - r[4],
            raw[5] - r[5],
            raw[6] - r[6],
        )
    }

    fun reset() {
        zeroPending = false
        baseline = null
        firstPressure = null
        firstStepCount = null
    }

    /** relativeAltitude (m from the first sample), pressure (hPa = mbar). */
    fun barometer(pressure: Double): List<Double> {
        val base = firstPressure ?: pressure.also { firstPressure = it }
        val altitude = 44330.0 * (1.0 - (pressure / base).pow(1.0 / 5.255))
        return listOf(altitude, pressure)
    }

    /** Steps since the first sample; a counter that goes backwards restarts the baseline. */
    fun steps(total: Double): List<Double> {
        val base = firstStepCount?.takeIf { it <= total } ?: total.also { firstStepCount = it }
        return listOf(total - base)
    }

    companion object {
        fun chargingCurrentMilliamps(microamps: Long): Double = microamps / 1_000.0

        /** Rotation vector to qz, qy, qx, qw, roll, pitch, yaw (radians, Android getOrientation frame). */
        fun orientation(v: FloatArray): List<Double> {
            val x = v[0].toDouble()
            val y = v[1].toDouble()
            val z = v[2].toDouble()
            val w = if (v.size > 3) v[3].toDouble() else sqrt((1.0 - x * x - y * y - z * z).coerceAtLeast(0.0))
            val yaw = atan2(2 * (x * y - z * w), 1 - 2 * (x * x + z * z))
            val pitch = asin((-2 * (y * z + x * w)).coerceIn(-1.0, 1.0))
            val roll = atan2(-2 * (x * z - y * w), 1 - 2 * (x * x + y * y))
            return listOf(z, y, x, w, roll, pitch, yaw)
        }
    }
}
