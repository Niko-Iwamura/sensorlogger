package com.zcode.sensorlogger.core

import org.junit.Assert.assertFalse
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class SensorListenerRegistrationTest {
    @Test
    fun unavailableHardwareDoesNotCallSensorManager() {
        var called = false
        val result = SensorListenerRegistration.register(sensorAvailable = false) {
            called = true
            true
        }

        assertFalse(called)
        assertTrue(result is SensorListenerRegistrationResult.Rejected)
        result as SensorListenerRegistrationResult.Rejected
        assertFalse(result.sensorAvailable)
        assertTrue(result.permissionFailure == null)
    }

    @Test
    fun falseReturnIsDistinctFromMissingHardwareAndPermissionFailure() {
        var called = false
        val result = SensorListenerRegistration.register(sensorAvailable = true) {
            called = true
            false
        }

        assertTrue(called)
        assertTrue(result is SensorListenerRegistrationResult.Rejected)
        result as SensorListenerRegistrationResult.Rejected
        assertTrue(result.sensorAvailable)
        assertTrue(result.permissionFailure == null)
    }

    @Test
    fun securityExceptionIsRetainedForDiagnostics() {
        val permissionFailure = SecurityException("sensor permission denied")
        val result = SensorListenerRegistration.register(sensorAvailable = true) {
            throw permissionFailure
        }

        assertTrue(result is SensorListenerRegistrationResult.Rejected)
        result as SensorListenerRegistrationResult.Rejected
        assertTrue(result.sensorAvailable)
        assertSame(permissionFailure, result.permissionFailure)
    }

    @Test
    fun successfulRegistrationIsReported() {
        val result = SensorListenerRegistration.register(sensorAvailable = true) { true }

        assertSame(SensorListenerRegistrationResult.Registered, result)
    }
}
