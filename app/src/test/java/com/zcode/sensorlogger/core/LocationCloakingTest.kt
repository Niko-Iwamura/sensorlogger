package com.zcode.sensorlogger.core

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class LocationCloakingTest {
    @Test
    fun preciseModeLeavesCoordinatesUntouched() {
        val result = LocationCloaking.apply(51.507351, -0.127758, LocationCloakingMode.PRECISE)
        assertEquals(51.507351, result.latitude!!, 0.0)
        assertEquals(-0.127758, result.longitude!!, 0.0)
    }

    @Test
    fun thousandthDegreeModeRoundsBothAxes() {
        val result = LocationCloaking.apply(51.507351, -0.127758, LocationCloakingMode.DEGREE_001)
        assertEquals(51.507, result.latitude!!, 1e-12)
        assertEquals(-0.128, result.longitude!!, 1e-12)
    }

    @Test
    fun tenthDegreeModeUsesJavaScriptRoundSemanticsForNegativeCoordinates() {
        val result = LocationCloaking.apply(-1.25, 1.25, LocationCloakingMode.DEGREE_01)
        assertEquals(-1.2, result.latitude!!, 1e-12)
        assertEquals(1.3, result.longitude!!, 1e-12)
    }

    @Test
    fun dropModeNullsBothCoordinates() {
        val result = LocationCloaking.apply(51.5, -0.1, LocationCloakingMode.DROP)
        assertNull(result.latitude)
        assertNull(result.longitude)
    }

    @Test
    fun nonFiniteValuesAreNotRoundedIntoNumbers() {
        val result = LocationCloaking.apply(Double.NaN, Double.POSITIVE_INFINITY, LocationCloakingMode.DEGREE_001)
        assertEquals(true, result.latitude!!.isNaN())
        assertEquals(Double.POSITIVE_INFINITY, result.longitude!!, 0.0)
    }
}
