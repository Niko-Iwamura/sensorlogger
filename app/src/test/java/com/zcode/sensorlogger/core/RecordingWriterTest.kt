package com.zcode.sensorlogger.core

import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingWriterTest {
    @Test
    fun closeIsIdempotentAndDoesNotChangeSuccessfulOutput() {
        val directory = Files.createTempDirectory("sensorlogger-writer-close").toFile()
        try {
            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x", "y", "z"),
                startedElapsedNs = 100L,
                epochOffsetNs = 1_000_000_000L,
            )
            writer.writeRow(listOf("1", "2", "3"), measurementElapsedNs = 200L)
            writer.close()

            assertNull(writer.ioFailure)
            val bytesAfterFirstClose = writer.file.readBytes()
            writer.close()

            assertNull(writer.ioFailure)
            assertEquals(bytesAfterFirstClose.toList(), writer.file.readBytes().toList())
        } finally {
            directory.deleteRecursively()
        }
    }


    @Test
    fun headerIsFlushedBeforeWriterIsReturned() {
        val directory = Files.createTempDirectory("sensorlogger-writer-header").toFile()
        try {
            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x", "y", "z"),
                startedElapsedNs = 100L,
                epochOffsetNs = 1_000_000_000L,
            )

            assertEquals(
                "time,seconds_elapsed,x,y,z\\n",
                writer.file.readText(Charsets.UTF_8),
            )
            writer.close()
        } finally {
            directory.deleteRecursively()
        }
    }

    @Test
    fun firstAcceptedRowIsFlushedBeforeWriteReturns() {
        val directory = Files.createTempDirectory("sensorlogger-writer-first-row").toFile()
        try {
            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x"),
                startedElapsedNs = 100L,
                epochOffsetNs = 1_000_000_000L,
            )
            writer.writeRow(listOf("first"), measurementElapsedNs = 200L)

            val lines = writer.file.readLines(Charsets.UTF_8)
            assertEquals(2, lines.size)
            assertEquals("time,seconds_elapsed,x", lines[0])
            assertTrue(lines[1].endsWith(",first"))
            assertEquals(1L, writer.rows)
            assertNull(writer.ioFailure)
            writer.close()
        } finally {
            directory.deleteRecursively()
        }
    }

    @Test
    fun writeAfterCloseIsRejectedAndRetainedAsFailure() {
        val directory = Files.createTempDirectory("sensorlogger-writer-after-close").toFile()
        try {
            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x"),
                startedElapsedNs = 100L,
                epochOffsetNs = 1_000_000_000L,
            )
            writer.close()
            val rowsAtClose = writer.rows

            writer.writeRow(listOf("late"), measurementElapsedNs = 200L)

            assertEquals(rowsAtClose, writer.rows)
            assertEquals("Write attempted after writer close", writer.ioFailure?.message)
        } finally {
            directory.deleteRecursively()
        }
    }
}
