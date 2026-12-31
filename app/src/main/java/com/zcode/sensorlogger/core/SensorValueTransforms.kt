package com.zcode.sensorlogger.core

import kotlin.math.asin
import kotlin.math.atan2
import kotlin.math.pow
import kotlin.math.sqrt

/** Per-recording conversions from raw Android values to the recorded fields. */
class SensorValueTransforms {
    private var firstPressure: Double? = null
    private var firstStepCount: Double? = null

    fun reset() {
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

        /** Rotation vector to qx, qy, qz, qw, roll, pitch, yaw (radians, Android getOrientation frame). */
        fun orientation(v: FloatArray): List<Double> {
            val x = v[0].toDouble()
            val y = v[1].toDouble()
            val z = v[2].toDouble()
            val w = if (v.size > 3) v[3].toDouble() else sqrt((1.0 - x * x - y * y - z * z).coerceAtLeast(0.0))
            val yaw = atan2(2 * (x * y - z * w), 1 - 2 * (x * x + z * z))
            val pitch = asin((-2 * (y * z + x * w)).coerceIn(-1.0, 1.0))
            val roll = atan2(-2 * (x * z - y * w), 1 - 2 * (x * x + y * y))
            return listOf(x, y, z, w, roll, pitch, yaw)
        }
    }
}
