package com.zcode.sensorlogger.core

import kotlin.math.asin
import kotlin.math.atan2
import kotlin.math.pow
import kotlin.math.sqrt

/** Per-recording conversions from raw Android values to the recorded fields. */
class SensorValueTransforms {
    private var firstPressure: Double? = null
    private var firstStepCount: Double? = null

    private var lastRotation: DoubleArray? = null
    private var reference: DoubleArray? = null

    /** Makes the latest orientation the new zero; false before the first sample. */
    fun resetOrientation(): Boolean {
        reference = lastRotation ?: return false
        return true
    }

    /** Orientation relative to the last reset. */
    fun relativeOrientation(v: FloatArray): List<Double> {
        val raw = orientation(v) // qz, qy, qx, qw, ...
        val q = doubleArrayOf(raw[2], raw[1], raw[0], raw[3])
        lastRotation = q
        val r = reference ?: return raw
        val (ax, ay, az) = Triple(-r[0], -r[1], -r[2])
        val aw = r[3]
        return orientation(
            floatArrayOf(
                (aw * q[0] + ax * q[3] + ay * q[2] - az * q[1]).toFloat(),
                (aw * q[1] - ax * q[2] + ay * q[3] + az * q[0]).toFloat(),
                (aw * q[2] + ax * q[1] - ay * q[0] + az * q[3]).toFloat(),
                (aw * q[3] - ax * q[0] - ay * q[1] - az * q[2]).toFloat(),
            ),
        )
    }

    fun reset() {
        lastRotation = null
        reference = null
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
