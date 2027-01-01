package com.zcode.sensorlogger.core

/** Order of Metadata.csv sources in an original 1.72 export: selected, Annotation, companions. */
object MetadataSensorOrder {
    private val COMPANIONS = listOf(
        "TotalAcceleration", "MagnetometerUncalibrated", "GyroscopeUncalibrated", "AccelerometerUncalibrated",
    )

    fun arrange(sources: List<Pair<String, String>>): List<Pair<String, String>> {
        val (companions, selected) = sources.partition { it.first in COMPANIONS }
        return selected + ("Annotation" to "") + companions.sortedBy { COMPANIONS.indexOf(it.first) }
    }
}
