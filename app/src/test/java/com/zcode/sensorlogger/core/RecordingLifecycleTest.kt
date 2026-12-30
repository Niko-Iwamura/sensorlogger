package com.zcode.sensorlogger.core

import java.io.Closeable
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingLifecycleTest {
    private class FakeWriter : Closeable {
        var closeCalls = 0
        override fun close() {
            closeCalls++
        }
    }

    @Test
    fun ownsWritersAcrossActiveSourceRemovalAndCompletesOnce() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val writer = FakeWriter()

        assertTrue(lifecycle.beginStart())
        lifecycle.ownWriter("accelerometer", writer)
        lifecycle.markRecording()

        // The active-source map may remove this source; lifecycle ownership remains.
        assertEquals(listOf("accelerometer"), lifecycle.ownedWriters().map { it.first })
        assertTrue(lifecycle.beginStopping())
        assertFalse(lifecycle.beginStopping())

        writer.close()
        lifecycle.finish(success = true)

        assertEquals(1, writer.closeCalls)
        assertEquals(RecordingPhase.COMPLETED, lifecycle.phase)
    }

    @Test
    fun newSessionClearsOnlyPriorTerminalOwnership() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val previous = FakeWriter()

        assertTrue(lifecycle.beginStart())
        lifecycle.ownWriter("previous", previous)
        lifecycle.markRecording()
        assertTrue(lifecycle.beginStopping())
        lifecycle.finish(success = false)

        assertTrue(lifecycle.beginStart())
        assertTrue(lifecycle.ownedWriters().isEmpty())
        assertEquals(RecordingPhase.STARTING, lifecycle.phase)
    }

    @Test
    fun refusesSecondStartUntilCurrentSessionStops() {
        val lifecycle = RecordingLifecycle<FakeWriter>()

        assertTrue(lifecycle.beginStart())
        assertFalse(lifecycle.beginStart())
        lifecycle.markRecording()
        assertFalse(lifecycle.beginStart())
    }
}
