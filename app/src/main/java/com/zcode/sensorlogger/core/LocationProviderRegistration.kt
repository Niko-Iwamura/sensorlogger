package com.zcode.sensorlogger.core

/** Result of the two-provider Location registration sequence. */
internal sealed class LocationProviderRegistrationResult {
    data object Registered : LocationProviderRegistrationResult()

    data class Rejected(
        val permissionFailure: SecurityException,
        val rollbackFailure: Throwable?,
    ) : LocationProviderRegistrationResult()
}

/**
 * Registers GPS then Network in order. If either registration is denied, always
 * attempts to remove any provider listener that may already have registered.
 */
internal object LocationProviderRegistration {
    fun register(
        registerGps: () -> Unit,
        registerNetwork: () -> Unit,
        rollback: () -> Unit,
    ): LocationProviderRegistrationResult {
        return try {
            registerGps()
            registerNetwork()
            LocationProviderRegistrationResult.Registered
        } catch (error: SecurityException) {
            val rollbackFailure = try {
                rollback()
                null
            } catch (cleanupError: Throwable) {
                cleanupError
            }
            LocationProviderRegistrationResult.Rejected(error, rollbackFailure)
        }
    }
}
