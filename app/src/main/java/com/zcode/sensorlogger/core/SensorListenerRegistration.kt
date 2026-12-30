package com.zcode.sensorlogger.core

/** Result of attempting to register one physical Android sensor listener. */
internal sealed class SensorListenerRegistrationResult {
    data object Registered : SensorListenerRegistrationResult()

    data class Rejected(
        val sensorAvailable: Boolean,
        val permissionFailure: SecurityException?,
    ) : SensorListenerRegistrationResult()
}

/** Testable decision boundary around SensorManager's boolean/permission result. */
internal object SensorListenerRegistration {
    fun register(
        sensorAvailable: Boolean,
        registerListener: () -> Boolean,
    ): SensorListenerRegistrationResult {
        if (!sensorAvailable) {
            return SensorListenerRegistrationResult.Rejected(
                sensorAvailable = false,
                permissionFailure = null,
            )
        }
        return try {
            if (registerListener()) {
                SensorListenerRegistrationResult.Registered
            } else {
                SensorListenerRegistrationResult.Rejected(
                    sensorAvailable = true,
                    permissionFailure = null,
                )
            }
        } catch (error: SecurityException) {
            SensorListenerRegistrationResult.Rejected(
                sensorAvailable = true,
                permissionFailure = error,
            )
        }
    }
}
