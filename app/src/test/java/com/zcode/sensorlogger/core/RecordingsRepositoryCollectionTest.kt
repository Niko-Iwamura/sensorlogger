package com.zcode.sensorlogger.core

import java.io.File
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingsRepositoryCollectionTest {
    @Test
    fun canonicalPathDeduplicationRemovesDuplicateDiscoveryRoots() {
        val root = Files.createTempDirectory("sensorlogger-canonical-dedupe").toFile()
        try {
            val recording = File(root, "2023-11-14_22-13-20").apply { mkdirs() }
            val alternate = File(root, "unused/../2023-11-14_22-13-20")

            assertEquals(
                listOf(recording.canonicalPath),
                deduplicateRecordingDirectories(listOf(recording, alternate)).map { it.canonicalPath },
            )
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun oneBadDirectoryDoesNotHideOtherSuccessfulRecordings() {
        val root = Files.createTempDirectory("sensorlogger-independent-load").toFile()
        try {
            val first = File(root, "first").apply { mkdirs() }
            val broken = File(root, "broken").apply { mkdirs() }
            val last = File(root, "last").apply { mkdirs() }
            val failure = IllegalStateException("fixture unreadable directory")
            val errors = mutableListOf<Pair<File, Exception>>()

            val loaded = loadRecordingDirectoriesIndependently(
                directories = listOf(first, broken, last),
                loader = { directory ->
                    if (directory == broken) throw failure
                    directory.name
                },
                onError = { directory, error -> errors += directory to error },
            )

            assertEquals(listOf("first", "last"), loaded)
            assertEquals(1, errors.size)
            assertEquals(broken, errors.single().first)
            assertSame(failure, errors.single().second)
        } finally {
            root.deleteRecursively()
        }
    }
}
