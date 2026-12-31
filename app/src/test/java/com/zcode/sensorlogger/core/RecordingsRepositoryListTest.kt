package com.zcode.sensorlogger.core

import java.io.File
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingsRepositoryListTest {

    @Test
    fun listScansPrivateAndBothLegacyRootsAndDeduplicatesOverlappingRoots() {
        val filesDir = Files.createTempDirectory("sensorlogger-list-files").toFile()
        val externalFilesDir = Files.createTempDirectory("sensorlogger-list-external").toFile()
        try {
            val privateRecording = File(filesDir, "private-session").apply { mkdirs() }
            writeMetadata(privateRecording, "Private session", "1700000001000")

            val privateLegacyRoot = File(filesDir, "Recordings")
            val privateLegacyRecording = File(privateLegacyRoot, "private-legacy-session").apply { mkdirs() }
            writeMetadata(privateLegacyRecording, "Private legacy session", "1700000002000")

            val externalLegacyRoot = File(externalFilesDir, "Recordings")
            val externalLegacyRecording = File(externalLegacyRoot, "external-legacy-session").apply { mkdirs() }
            writeMetadata(externalLegacyRecording, "External legacy session", "1700000003000")

            // Exercise the same listing implementation used by list(Context), without
            // constructing Android framework classes in a plain JVM unit test.
            val recordings = RecordingsRepository.list(filesDir, externalFilesDir)

            assertEquals(3, recordings.size)
            assertEquals(
                setOf("Private session", "Private legacy session", "External legacy session"),
                recordings.map { it.name }.toSet(),
            )
            assertEquals(
                1,
                recordings.count { it.dir.canonicalFile == privateLegacyRecording.canonicalFile },
            )
            assertTrue(recordings.all { it.status == RecordingStatus.UNVERIFIED })

            // When the external-files path aliases filesDir, the two legacy roots
            // overlap. The shared recording must still appear only once.
            val overlapping = RecordingsRepository.list(filesDir, filesDir)
            assertEquals(2, overlapping.size)
            assertEquals(
                setOf("Private session", "Private legacy session"),
                overlapping.map { it.name }.toSet(),
            )
        } finally {
            filesDir.deleteRecursively()
            externalFilesDir.deleteRecursively()
        }
    }

    private fun writeMetadata(directory: File, name: String, epoch: String) {
        File(directory, "Metadata.csv").writeText(
            MetadataV3Codec.encode(
                MetadataV3Snapshot(
                    deviceName = name,
                    recordingEpochTime = epoch,
                    recordingTime = directory.name,
                    recordingTimezone = "UTC",
                    appVersion = "1.72",
                    deviceId = "",
                    sensors = "Accelerometer",
                    sampleRateMs = "20",
                    standardisation = "false",
                    platformVersion = "35",
                ),
            ),
            Charsets.UTF_8,
        )
    }
}
