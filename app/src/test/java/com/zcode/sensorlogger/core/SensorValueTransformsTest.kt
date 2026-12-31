package com.zcode.sensorlogger.core

import org.junit.Assert.assertEquals
import org.junit.Test

class SensorValueTransformsTest {
    @Test fun stepsAreRelativeAndReset() {
        val t = SensorValueTransforms()
        assertEquals(0.0, t.steps(5000.0)[0], 0.0)
        assertEquals(7.0, t.steps(5007.0)[0], 0.0)
        t.reset()
        assertEquals(0.0, t.steps(5010.0)[0], 0.0)
    }

    @Test fun altitudeRisesAsPressureFalls() {
        val t = SensorValueTransforms()
        assertEquals(0.0, t.barometer(1013.25)[0], 1e-9)
        assertEquals(8.3, t.barometer(1012.25)[0], 0.1)
    }

    @Test fun currentIsMilliamps() =
        assertEquals(-450.0, SensorValueTransforms.chargingCurrentMilliamps(-450_000L), 0.0)

    @Test fun orientationQuarterTurnAboutZ() {
        val h = Math.sqrt(0.5).toFloat()
        assertEquals(-Math.PI / 2, SensorValueTransforms.orientation(floatArrayOf(0f, 0f, h, h))[6], 1e-6)
    }
}
