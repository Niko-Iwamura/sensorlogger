package com.zcode.sensorlogger.core

/** Coordinate privacy transform used by the original Location Cloaking setting. */
enum class LocationCloakingMode {
    PRECISE,
    DEGREE_001,
    DEGREE_01,
    DROP,
}

data class CloakedCoordinates(
    val latitude: Double?,
    val longitude: Double?,
)

object LocationCloaking {
    fun apply(
        latitude: Double,
        longitude: Double,
        mode: LocationCloakingMode,
    ): CloakedCoordinates = when (mode) {
        LocationCloakingMode.PRECISE ->
            CloakedCoordinates(latitude, longitude)
        LocationCloakingMode.DROP ->
            CloakedCoordinates(null, null)
        LocationCloakingMode.DEGREE_001 ->
            CloakedCoordinates(roundFinite(latitude, 1000.0), roundFinite(longitude, 1000.0))
        LocationCloakingMode.DEGREE_01 ->
            CloakedCoordinates(roundFinite(latitude, 10.0), roundFinite(longitude, 10.0))
    }

    private fun roundFinite(value: Double, factor: Double): Double =
        if (value.isFinite()) kotlin.math.floor(value * factor + 0.5) / factor else value
}
