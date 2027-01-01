package com.zcode.sensorlogger.core

import org.junit.Assert.assertEquals
import org.junit.Test

class MetadataSensorOrderTest {
    @Test fun annotationPrecedesCompanionsInOriginalOrder() {
        val input = listOf("AccelerometerUncalibrated", "Accelerometer", "TotalAcceleration").map { it to "10" }
        assertEquals(
            listOf("Accelerometer", "Annotation", "TotalAcceleration", "AccelerometerUncalibrated"),
            MetadataSensorOrder.arrange(input).map { it.first },
        )
    }
}
