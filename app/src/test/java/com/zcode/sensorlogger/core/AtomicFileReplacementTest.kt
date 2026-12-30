package com.zcode.sensorlogger.core

import java.io.File
import java.io.IOException
import java.nio.file.Files
import java.nio.file.StandardCopyOption.ATOMIC_MOVE
import java.nio.file.StandardCopyOption.REPLACE_EXISTING
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Rule
import org.junit.Test
import org.junit.rules.TemporaryFolder

class AtomicFileReplacementTest {

    @Rule\n    @JvmField\n    val temporaryFolder = TemporaryFolder()

    @Test
    fun replacesExistingSnapshotWithCompleteSyncedTemporaryFile() {
        val directory = temporaryFolder.newFolder()
        val destination = File(directory, "Metadata.csv")
        destination.writeText("old-complete-snapshot")

        AtomicFileReplacement.write(
            destination = destination,
            contents = "new-complete-v3-snapshot",
            replace = { source, target ->
                Files.move(source.toPath(), target.toPath(), ATOMIC_MOVE, REPLACE_EXISTING)
            },
        )

        assertEquals("new-complete-v3-snapshot", destination.readText())
        assertEquals(listOf("Metadata.csv"), directory.listFiles()!!.map { it.name })
    }

    @Test
    fun temporaryWriteFailureLeavesPreviousSnapshotAndCleansTemporaryFile() {
        val directory = temporaryFolder.newFolder()
        val destination = File(directory, "Metadata.csv")
        destination.writeText("old-complete-snapshot")
        val writeFailure = IOException("injected temp write/sync failure")

        try {
            AtomicFileReplacement.write(
                destination = destination,
                contents = "new-snapshot",
                writeAndSync = { _, _ -> throw writeFailure },
                replace = { _, _ -> throw AssertionError("replace must not run") },
            )
            throw AssertionError("expected write failure")
        } catch (actual: IOException) {
            assertSame(writeFailure, actual)
        }

        assertEquals("old-complete-snapshot", destination.readText())
        assertEquals(listOf("Metadata.csv"), directory.listFiles()!!.map { it.name })
    }

    @Test
    fun replacementFailureLeavesPreviousSnapshotAndCleansTemporaryFile() {
        val directory = temporaryFolder.newFolder()
        val destination = File(directory, "Metadata.csv")
        destination.writeText("old-complete-snapshot")

        try {
            AtomicFileReplacement.write(
                destination = destination,
                contents = "new-snapshot",
                replace = { _, _ -> throw IOException("injected rename failure") },
            )
            throw AssertionError("expected replacement failure")
        } catch (actual: IOException) {
            assertEquals("injected rename failure", actual.message)
        }

        assertEquals("old-complete-snapshot", destination.readText())
        assertEquals(listOf("Metadata.csv"), directory.listFiles()!!.map { it.name })
    }

    @Test
    fun cleanupFailureIsSuppressedOnOriginalWriteFailure() {
        val directory = temporaryFolder.newFolder()
        val destination = File(directory, "Metadata.csv")
        destination.writeText("old-complete-snapshot")
        val writeFailure = IOException("primary write failure")
        val cleanupFailure = IOException("temporary cleanup failure")
        var temporary: File? = null

        try {
            AtomicFileReplacement.write(
                destination = destination,
                contents = "new-snapshot",
                writeAndSync = { file, _ ->
                    temporary = file
                    throw writeFailure
                },
                deleteTemporary = { throw cleanupFailure },
            )
            throw AssertionError("expected write failure")
        } catch (actual: IOException) {
            assertSame(writeFailure, actual)
            assertEquals(1, actual.suppressed.size)
            assertSame(cleanupFailure, actual.suppressed.single())
        }

        assertEquals("old-complete-snapshot", destination.readText())
        assertTrue(temporary!!.exists())
        assertTrue(temporary!!.delete())
        assertFalse(directory.listFiles()!!.any { it.name.endsWith(".tmp") })
    }
}
