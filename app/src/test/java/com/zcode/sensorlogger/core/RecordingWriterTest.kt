package com.zcode.sensorlogger.core

import java.io.BufferedWriter
import java.io.File
import java.io.IOException
import java.io.Writer
import java.nio.file.Files
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingWriterTest {
    private class ControlledWriter : Writer() {
        private val text = StringBuilder()
        var nextFlushFailure: IOException? = null
        var closeFailure: IOException? = null

        override fun write(cbuf: CharArray, off: Int, len: Int) {
            text.append(cbuf, off, len)
        }

        override fun flush() {
            val failure = nextFlushFailure
            nextFlushFailure = null
            if (failure != null) throw failure
        }

        override fun close() {
            val failure = closeFailure
            closeFailure = null
            if (failure != null) throw failure
        }

        fun content(): String = text.toString()
    }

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
                "time,seconds_elapsed,x,y,z\n",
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
    fun firstGenuineIoFailureIsPreservedAcrossLaterFlushAndCloseFailures() {
        val directory = Files.createTempDirectory("sensorlogger-writer-first-io-error").toFile()
        try {
            val sink = ControlledWriter()
            val writer = RecordingWriter(
                File(directory, "Injected.csv"),
                BufferedWriter(sink),
                startedElapsedNs = 100L,
                epochOffsetNs = 1_000_000_000L,
            )
            val first = IOException("first flush failure")
            sink.nextFlushFailure = first

            writer.writeRow(listOf("value"), measurementElapsedNs = 200L)
            assertSame(first, writer.ioFailure)

            sink.nextFlushFailure = IOException("later flush failure")
            writer.flush()
            sink.nextFlushFailure = IOException("close-time flush failure")
            sink.closeFailure = IOException("close failure")
            writer.close()
            writer.close()

            assertSame(first, writer.ioFailure)
            assertTrue(sink.content().contains(",value\n"))
        } finally {
            directory.deleteRecursively()
        }
    }

    @Test
    fun concurrentWriteFlushAndCloseHaveALinearizableOutcome() {
        val directory = Files.createTempDirectory("sensorlogger-writer-concurrent-close").toFile()
        try {
            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x"),
                startedElapsedNs = 100L,
                epochOffsetNs = 1_000_000_000L,
            )
            val ready = CountDownLatch(3)
            val start = CountDownLatch(1)
            val threads = listOf(
                Thread {
                    ready.countDown()
                    check(start.await(2, TimeUnit.SECONDS))
                    writer.writeRow(listOf("raced"), measurementElapsedNs = 200L)
                },
                Thread {
                    ready.countDown()
                    check(start.await(2, TimeUnit.SECONDS))
                    writer.flush()
                },
                Thread {
                    ready.countDown()
                    check(start.await(2, TimeUnit.SECONDS))
                    writer.close()
                },
            )

            threads.forEach { it.start() }
            assertTrue(ready.await(1, TimeUnit.SECONDS))
            start.countDown()
            threads.forEach { it.join(2_000) }
            assertTrue(threads.none { it.isAlive })

            val failure = writer.ioFailure
            assertTrue(
                failure == null || failure.message == "Write attempted after writer close",
            )
            assertTrue(failure?.message != "Stream closed")
            writer.close()

            val lines = writer.file.readLines(Charsets.UTF_8)
            assertEquals(1L + writer.rows, lines.size.toLong())
            assertTrue(writer.rows == 0L || writer.rows == 1L)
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
