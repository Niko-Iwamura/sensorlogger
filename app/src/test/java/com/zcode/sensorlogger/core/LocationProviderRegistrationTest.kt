package com.zcode.sensorlogger.core

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class LocationProviderRegistrationTest {
    @Test
    fun networkPermissionFailureRollsBackPreviouslyRegisteredGps() {
        val calls = mutableListOf<String>()
        val permissionFailure = SecurityException("network permission revoked")

        val result = LocationProviderRegistration.register(
            registerGps = { calls += "gps" },
            registerNetwork = {
                calls += "network"
                throw permissionFailure
            },
            rollback = { calls += "rollback" },
        )

        assertEquals(listOf("gps", "network", "rollback"), calls)
        assertTrue(result is LocationProviderRegistrationResult.Rejected)
        result as LocationProviderRegistrationResult.Rejected
        assertSame(permissionFailure, result.permissionFailure)
        assertNull(result.rollbackFailure)
    }

    @Test
    fun rollbackFailureIsRetainedAlongsidePermissionFailure() {
        val permissionFailure = SecurityException("provider denied")
        val rollbackFailure = IllegalStateException("removeUpdates failed")

        val result = LocationProviderRegistration.register(
            registerGps = { },
            registerNetwork = { throw permissionFailure },
            rollback = { throw rollbackFailure },
        )

        assertTrue(result is LocationProviderRegistrationResult.Rejected)
        result as LocationProviderRegistrationResult.Rejected
        assertSame(permissionFailure, result.permissionFailure)
        assertSame(rollbackFailure, result.rollbackFailure)
    }

    @Test
    fun successfulRegistrationDoesNotRunRollback() {
        val calls = mutableListOf<String>()
        val result = LocationProviderRegistration.register(
            registerGps = { calls += "gps" },
            registerNetwork = { calls += "network" },
            rollback = { calls += "rollback" },
        )

        assertSame(LocationProviderRegistrationResult.Registered, result)
        assertEquals(listOf("gps", "network"), calls)
    }

    @Test
    fun gpsPermissionFailureStillAttemptsRollback() {
        var rollbackCalled = false
        val permissionFailure = SecurityException("gps permission denied")

        val result = LocationProviderRegistration.register(
            registerGps = { throw permissionFailure },
            registerNetwork = { error("network registration must not run") },
            rollback = { rollbackCalled = true },
        )

        assertTrue(rollbackCalled)
        assertFalse(result is LocationProviderRegistrationResult.Registered)
        result as LocationProviderRegistrationResult.Rejected
        assertSame(permissionFailure, result.permissionFailure)
        assertNull(result.rollbackFailure)
    }
}
