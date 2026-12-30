package com.zcode.sensorlogger.core

import java.nio.file.Files
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingPipelineTest {
    @Test
    fun oneSourceCanStartPersistStopCloseAndReopenCsv() {
        val directory = Files.createTempDirectory("sensorlogger-recording-pipeline").toFile()
        try {
            val lifecycle = RecordingLifecycle<RecordingWriter>()
            val firstSampleFinished = CountDownLatch(1)
            val finalized = CountDownLatch(1)

            assertTrue(lifecycle.beginStart())
            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x", "y", "z"),
                startedElapsedNs = 1_000_000_000L,
                epochOffsetNs = 1_700_000_000_000_000_000L,
            )
            lifecycle.ownWriter("accelerometer", writer)
            lifecycle.markRecording()

            assertEquals(
                "time,seconds_elapsed,x,y,z\n",
                writer.file.readText(Charsets.UTF_8),
            )
            assertTrue(lifecycle.dispatchEvent {
                writer.writeRow(
                    listOf("1.25", "-2.5", "9.81"),
                    measurementElapsedNs = 1_250_000_000L,
                )
                firstSampleFinished.countDown()
            })
            assertTrue(firstSampleFinished.await(1, TimeUnit.SECONDS))

            // STOPPING closes admission; accepted rows remain ahead of queue shutdown.
            assertTrue(lifecycle.beginStopping())
            assertFalse(lifecycle.dispatchEvent {
                writer.writeRow(listOf("late", "late", "late"), measurementElapsedNs = 2_000_000_000L)
            })

            val finalizer = Thread {
                RecordingFinalizationBarrier(lifecycle, null).await()
                lifecycle.ownedWriters().forEach { (_, ownedWriter) ->
                    ownedWriter.flush()
                    ownedWriter.close()
                }
                lifecycle.finish(success = true)
                finalized.countDown()
            }
            finalizer.start()

            assertTrue(finalized.await(2, TimeUnit.SECONDS))
            finalizer.join(1_000)
            assertFalse(finalizer.isAlive)
            assertEquals(RecordingPhase.COMPLETED, lifecycle.phase)
            assertNull(writer.ioFailure)
            assertEquals(1L, writer.rows)

            // Reopen from disk after finalization. This is a host filesystem
            // vertical slice, not yet a RecordsRepository/Android device test.
            val reopenedLines = writer.file.readLines(Charsets.UTF_8)
            assertEquals(2, reopenedLines.size)
            assertEquals("time,seconds_elapsed,x,y,z", reopenedLines[0])
            assertTrue(reopenedLines[1].contains(",1.25,-2.5,9.81"))
        } finally {
            directory.deleteRecursively()
        }
    }

    @Test
    fun oneSourceSessionIncludesInitialMetadataCatalogueDiscoveryAndRecoveryReadback() {
        val directory = Files.createTempDirectory("sensorlogger-recording-catalogue-pipeline").toFile()
        try {
            val lifecycle = RecordingLifecycle<RecordingWriter>()
            val firstSampleFinished = CountDownLatch(1)
            val finalized = CountDownLatch(1)

            assertTrue(lifecycle.beginStart())

            // Match service ordering: publish the initial metadata snapshot before
            // opening any source CSV writer, so a process death at this point still
            // leaves an immediately discoverable recording directory.
            val metadataFile = java.io.File(directory, "Metadata.csv")
            metadataFile.writeText(
                MetadataV3Codec.encode(
                    MetadataV3Snapshot(
                        deviceName = "Test device",
                        recordingEpochTime = "1700000000123",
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
            assertTrue(RecordingsRepository.isRecordingCandidate(directory))

            val writer = RecordingWriter.create(
                directory,
                "Accelerometer.csv",
                listOf("x", "y", "z"),
                startedElapsedNs = 1_000_000_000L,
                epochOffsetNs = 1_700_000_000_000_000_000L,
            )
            lifecycle.ownWriter("accelerometer", writer)
            lifecycle.markRecording()

            assertTrue(lifecycle.dispatchEvent {
                writer.writeRow(
                    listOf("1.25", "-2.5", "9.81"),
                    measurementElapsedNs = 1_250_000_000L,
                )
                firstSampleFinished.countDown()
            })
            assertTrue(firstSampleFinished.await(1, TimeUnit.SECONDS))

            assertTrue(lifecycle.beginStopping())
            val finalizer = Thread {
                RecordingFinalizationBarrier(lifecycle, null).await()
                lifecycle.ownedWriters().forEach { (_, ownedWriter) ->
                    ownedWriter.flush()
                    ownedWriter.close()
                }
                lifecycle.finish(success = true)
                finalized.countDown()
            }
            finalizer.start()

            assertTrue(finalized.await(2, TimeUnit.SECONDS))
            finalizer.join(1_000)
            assertFalse(finalizer.isAlive)
            assertEquals(RecordingPhase.COMPLETED, lifecycle.phase)
            assertNull(writer.ioFailure)

            // Reopen both outputs through the same repository read primitives used
            // by Records: immediate-child candidate detection and Metadata.csv parser.
            assertTrue(RecordingsRepository.isRecordingCandidate(directory))
            val metadata = RecordingsRepository.readMetadata(directory)
            assertEquals("3", metadata["version"])
            assertEquals("Test device", metadata["device name"])
            assertEquals("1700000000123", metadata["recording epoch time"])
            assertEquals("Accelerometer", metadata["sensors"])
            assertEquals("20", metadata["sampleRateMs"])

            val sourceLines = java.io.File(directory, "Accelerometer.csv")
                .readLines(Charsets.UTF_8)
            assertEquals(2, sourceLines.size)
            assertEquals("time,seconds_elapsed,x,y,z", sourceLines[0])
            assertTrue(sourceLines[1].contains(",1.25,-2.5,9.81"))

            // A persisted in-progress marker after process restart is deliberately
            // not promoted to completed; only an explicit terminal marker is.
            assertEquals(
                RecordingStatus.UNVERIFIED,
                resolveRecordingStatus("RECORDING", false, false),
            )
            assertEquals(
                RecordingStatus.COMPLETED,
                resolveRecordingStatus("COMPLETED", false, false),
            )
        } finally {
            directory.deleteRecursively()
        }
    }

}
