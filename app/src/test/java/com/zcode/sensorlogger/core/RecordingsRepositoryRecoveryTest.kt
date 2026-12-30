package com.zcode.sensorlogger.core

import java.io.File
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingsRepositoryRecoveryTest {
    @Test
    fun metadataOnlyFolderIsDiscoverable() {
        val root = Files.createTempDirectory("sensorlogger-metadata-only").toFile()
        try {
            val recording = File(root, "2023-11-14_22-13-20").apply { mkdirs() }
            File(recording, "Metadata.csv").writeText(
                MetadataV3Codec.encode(snapshot()),
                Charsets.UTF_8,
            )

            assertTrue(RecordingsRepository.isRecordingCandidate(recording))
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun immediateSourceCsvWithoutMetadataIsDiscoverable() {
        val root = Files.createTempDirectory("sensorlogger-source-only").toFile()
        try {
            val recording = File(root, "2023-11-14_22-13-20").apply { mkdirs() }
            File(recording, "Accelerometer.csv").writeText("time,seconds_elapsed,x\n")

            assertTrue(RecordingsRepository.isRecordingCandidate(recording))
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun zeroByteImmediateCsvStillSatisfiesPresencePredicateButStatusIsUnverified() {
        val root = Files.createTempDirectory("sensorlogger-zero-byte-csv").toFile()
        try {
            val recording = File(root, "2023-11-14_22-13-20").apply { mkdirs() }
            val empty = File(recording, "Accelerometer.csv")
            empty.createNewFile()

            assertEquals(0L, empty.length())
            assertTrue(RecordingsRepository.isRecordingCandidate(recording))
            assertEquals(
                RecordingStatus.UNVERIFIED,
                resolveRecordingStatus(
                    storedStatus = null,
                    incompleteMarkerPresent = false,
                    activeInThisProcess = false,
                ),
            )
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun mediaOnlyFolderDoesNotSatisfyCsvRecoveryPredicate() {
        val root = Files.createTempDirectory("sensorlogger-media-only").toFile()
        try {
            val recording = File(root, "2023-11-14_22-13-20").apply { mkdirs() }
            File(recording, "Camera.mp4").writeBytes(byteArrayOf(0, 1, 2))

            assertFalse(RecordingsRepository.isRecordingCandidate(recording))
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun nestedOnlyCsvDoesNotQualify() {
        val root = Files.createTempDirectory("sensorlogger-nested-only").toFile()
        try {
            val recording = File(root, "2023-11-14_22-13-20").apply { mkdirs() }
            val nested = File(recording, "segment-0").apply { mkdirs() }
            File(nested, "Accelerometer.csv").writeText("time,seconds_elapsed,x\n")

            assertFalse(RecordingsRepository.isRecordingCandidate(recording))
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun v3MetadataWrittenByCodecIsReadBackByRecordsRepository() {
        val root = Files.createTempDirectory("sensorlogger-metadata-readback").toFile()
        try {
            File(root, "Metadata.csv").writeText(
                MetadataV3Codec.encode(snapshot()),
                Charsets.UTF_8,
            )

            val metadata = RecordingsRepository.readMetadata(root)
            assertEquals("3", metadata["version"])
            assertEquals("1700000000123", metadata["recording epoch time"])
            assertEquals("2023-11-14_22-13-20", metadata["recording time"])
            assertEquals("Pixel 8", metadata["device name"])
            assertEquals("Accelerometer|Gyroscope", metadata["sensors"])
        } finally {
            root.deleteRecursively()
        }
    }

    private fun snapshot() = MetadataV3Snapshot(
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
    )
}
