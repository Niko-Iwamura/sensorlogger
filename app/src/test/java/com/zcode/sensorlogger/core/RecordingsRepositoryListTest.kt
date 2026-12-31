package com.zcode.sensorlogger.core

import java.io.File
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Test

class RecordingsRepositoryListTest {

    @Test
    fun discoverScansPrivateAndBothLegacyRootsAndDeduplicatesOverlappingRoots() {
        val filesDir = Files.createTempDirectory("sensorlogger-list-files").toFile()
        val externalFilesDir = Files.createTempDirectory("sensorlogger-list-external").toFile()
        try {
            val privateRecording = recordingDirectory(filesDir, "private-session")
            val privateLegacyRecording = recordingDirectory(
                File(filesDir, "Recordings"),
                "private-legacy-session",
            )
            val externalLegacyRecording = recordingDirectory(
                File(externalFilesDir, "Recordings"),
                "external-legacy-session",
            )

            val discovered = discoverRecordingDirectories(filesDir, externalFilesDir)

            assertEquals(
                setOf(
                    privateRecording.canonicalFile,
                    privateLegacyRecording.canonicalFile,
                    externalLegacyRecording.canonicalFile,
                ),
                discovered.map { it.canonicalFile }.toSet(),
            )
            assertEquals(3, discovered.size)

            // With no external-files directory, its fallback is filesDir. The two
            // legacy-root entries therefore overlap and must be returned only once.
            val overlapping = discoverRecordingDirectories(filesDir, null)
            assertEquals(2, overlapping.size)
            assertEquals(
                setOf(
                    privateRecording.canonicalFile,
                    privateLegacyRecording.canonicalFile,
                ),
                overlapping.map { it.canonicalFile }.toSet(),
            )
        } finally {
            filesDir.deleteRecursively()
            externalFilesDir.deleteRecursively()
        }
    }

    private fun recordingDirectory(parent: File, name: String): File =
        File(parent, name).apply {
            check(mkdirs())
            File(this, "Accelerometer.csv").writeText("")
        }
}
