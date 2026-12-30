package com.zcode.sensorlogger.core

/** Values for the original-format version-3 Metadata.csv snapshot. */
internal data class MetadataV3Snapshot(
    val deviceName: String,
    val recordingEpochTime: String,
    val recordingTime: String,
    val recordingTimezone: String,
    val appVersion: String,
    val deviceId: String,
    val sensors: String,
    val sampleRateMs: String,
    val standardisation: String,
    val platformVersion: String,
)

/** Pure Kotlin serializer for the original 12-column v3 Metadata.csv byte layout. */
internal object MetadataV3Codec {
    const val HEADER =
        "version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version"

    fun encode(snapshot: MetadataV3Snapshot): String {
        val values = listOf(
            "3",
            snapshot.deviceName,
            snapshot.recordingEpochTime,
            snapshot.recordingTime,
            snapshot.recordingTimezone,
            "android",
            snapshot.appVersion,
            snapshot.deviceId,
            snapshot.sensors,
            snapshot.sampleRateMs,
            snapshot.standardisation,
            snapshot.platformVersion,
        )
        return HEADER + "\n" + values.joinToString(",") { csvCell(it) }
    }

    private fun csvCell(value: String): String {
        if (value.none { it == ',' || it == '"' || it == '\n' || it == '\r' }) return value
        return "\"" + value.replace("\"", "\"\"") + "\""
    }
}
