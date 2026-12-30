package com.zcode.sensorlogger.core

import android.content.Context
import android.content.ContextWrapper
import java.io.File
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingsRepositoryListTest {

    @Test
    fun listScansPrivateAndLegacyRootsAndDeduplicatesOverlappingRoots() {
        val filesDir = Files.createTempDirectory("sensorlogger-list-files").toFile()
        try {
            val privateRecording = File(filesDir, "private-session").apply { mkdirs() }
            writeMetadata(privateRecording, "Private session", "1700000001000")

            val legacyRoot = File(filesDir, "Recordings")
            val legacyRecording = File(legacyRoot, "legacy-session").apply { mkdirs() }
            writeMetadata(legacyRecording, "Legacy session", "1700000002000")

            // getExternalFilesDir() deliberately resolves to filesDir in this fixture.
            // Therefore root(context) and filesDir/Recordings are the same root;
            // the production list() must not emit the same session twice.
            val context = object : ContextWrapper(null) {
                override fun getFilesDir(): File = filesDir
                override fun getExternalFilesDir(type: String?): File = filesDir
            }

            val recordings = RecordingsRepository.list(context)

            assertEquals(2, recordings.size)
            assertEquals(
                setOf("Private session", "Legacy session"),
                recordings.map { it.name }.toSet(),
            )
            assertEquals(
                1,
                recordings.count { it.dir.canonicalFile == legacyRecording.canonicalFile },
            )
            assertTrue(recordings.all { it.status == RecordingStatus.UNVERIFIED })
        } finally {
            filesDir.deleteRecursively()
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
