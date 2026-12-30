package com.zcode.sensorlogger.core

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class MetadataV3CodecTest {
    @Test
    fun writesExactTwelveColumnHeaderAndSingleRowWithoutFinalNewline() {
        val encoded = MetadataV3Codec.encode(
            MetadataV3Snapshot(
                deviceName = "Pixel 8",
                recordingEpochTime = "1700000000123",
                recordingTime = "2023-11-14_22-13-20",
                recordingTimezone = "Europe/Berlin",
                appVersion = "1.72",
                deviceId = "",
                sensors = "Accelerometer|Gyroscope",
                sampleRateMs = "20|20",
                standardisation = "false",
                platformVersion = "35",
            ),
        )

        val lines = encoded.split('\n')
        assertEquals(2, lines.size)
        assertEquals(MetadataV3Codec.HEADER, lines[0])
        assertEquals(12, lines[1].split(',').size)
        assertFalse(encoded.endsWith("\n"))
    }

    @Test
    fun quotesCommaQuoteAndLineBreakCharactersWithoutChangingColumnCount() {
        val encoded = MetadataV3Codec.encode(
            MetadataV3Snapshot(
                deviceName = "Device, \"A\"\nsecond line",
                recordingEpochTime = "1700000000123",
                recordingTime = "session",
                recordingTimezone = "Zone",
                appVersion = "1.72",
                deviceId = "",
                sensors = "Sensor|Other",
                sampleRateMs = "20|40",
                standardisation = "false",
                platformVersion = "35",
            ),
        )

        assertTrue(encoded.contains("\"Device, \"\"A\"\"\nsecond line\""))
        assertEquals(2, encoded.count { it == '\n' } - 1 + 1) // header newline plus quoted row newline
    }
}
