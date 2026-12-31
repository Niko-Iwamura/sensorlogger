package com.zcode.sensorlogger.core

import java.io.File
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingSessionSegmentTest {

    @Test
    fun sessionKeepsStableIdentityAcrossMultipleSegmentDirectories() {
        val root = Files.createTempDirectory("sensorlogger-session-model").toFile()
        try {
            val first = segment(root, "segment-001", "session-a", "segment-a", 1)
            val second = segment(root, "segment-002", "session-a", "segment-b", 2)
            val session = RecordingSession(
                id = "session-a",
                startedAtEpochMillis = 1_000L,
                startedAtElapsedRealtimeNanos = 5_000L,
                activeSegmentId = second.id,
                segments = listOf(first, second),
            )

            assertEquals("session-a", session.id)
            assertEquals(listOf(1, 2), session.segments.map { it.index })
            assertEquals(second.id, session.activeSegmentId)
            assertTrue(first.canonicalDirectoryPath != second.canonicalDirectoryPath)
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun sessionRejectsDuplicateSegmentDirectoryOrIdentity() {
        val root = Files.createTempDirectory("sensorlogger-session-duplicates").toFile()
        try {
            val first = segment(root, "segment-001", "session-a", "segment-a", 1)
            val duplicateId = first.copy(directory = File(root, "segment-other"), index = 2)
            assertThrows(IllegalArgumentException::class.java) {
                RecordingSession(
                    id = "session-a",
                    startedAtEpochMillis = 1L,
                    startedAtElapsedRealtimeNanos = 1L,
                    segments = listOf(first, duplicateId),
                )
            }

            val duplicatePath = first.copy(id = "segment-b", index = 2)
            assertThrows(IllegalArgumentException::class.java) {
                RecordingSession(
                    id = "session-a",
                    startedAtEpochMillis = 1L,
                    startedAtElapsedRealtimeNanos = 1L,
                    segments = listOf(first, duplicatePath),
                )
            }
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun catalogueCommitIsIdempotentAndAllowsStatusUpdateInPlace() {
        val root = Files.createTempDirectory("sensorlogger-segment-catalogue").toFile()
        try {
            val active = segment(root, "segment-001", "session-a", "segment-a", 1)
            val completed = active.copy(
                endedAtEpochMillis = 2_000L,
                endedAtElapsedRealtimeNanos = 6_000L,
                status = RecordingStatus.COMPLETED,
                fileNames = listOf("Accelerometer.csv", "Metadata.csv"),
            )
            val catalogue = SegmentCatalogueIndex()

            assertEquals(SegmentCommitResult.INSERTED, catalogue.commit(active))
            assertEquals(SegmentCommitResult.UNCHANGED, catalogue.commit(active))
            assertEquals(SegmentCommitResult.UPDATED, catalogue.commit(completed))
            assertEquals(1, catalogue.size())
            assertEquals(completed, catalogue.find("segment-a"))
            assertEquals(listOf(completed), catalogue.snapshot())
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun catalogueRejectsAnExistingSegmentIdMovingToAnotherPath() {
        val root = Files.createTempDirectory("sensorlogger-segment-id-path").toFile()
        try {
            val original = segment(root, "segment-001", "session-a", "segment-a", 1)
            val moved = original.copy(directory = File(root, "segment-002"))

            val catalogue = SegmentCatalogueIndex()
            catalogue.commit(original)
            assertThrows(IllegalArgumentException::class.java) { catalogue.commit(moved) }
            assertEquals(original, catalogue.find(original.id))
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun catalogueRejectsDifferentIdsClaimingTheSameCanonicalPath() {
        val root = Files.createTempDirectory("sensorlogger-segment-path-id").toFile()
        try {
            val original = segment(root, "segment-001", "session-a", "segment-a", 1)
            val alias = original.copy(
                id = "segment-b",
                index = 2,
                directory = File(root, "unused/../segment-001"),
            )
            val catalogue = SegmentCatalogueIndex()
            catalogue.commit(original)

            assertThrows(IllegalArgumentException::class.java) { catalogue.commit(alias) }
            assertEquals(1, catalogue.size())
            assertNotNull(catalogue.find("segment-a"))
            assertNull(catalogue.find("segment-b"))
        } finally {
            root.deleteRecursively()
        }
    }

    private fun segment(
        root: File,
        directoryName: String,
        sessionId: String,
        segmentId: String,
        index: Int,
    ) = RecordingSegment(
        id = segmentId,
        sessionId = sessionId,
        index = index,
        directory = File(root, directoryName).apply { mkdirs() },
        startedAtEpochMillis = 1_000L * index,
        startedAtElapsedRealtimeNanos = 5_000L * index,
    )
}
