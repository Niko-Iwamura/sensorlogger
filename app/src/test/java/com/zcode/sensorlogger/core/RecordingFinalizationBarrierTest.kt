package com.zcode.sensorlogger.core

import java.io.Closeable
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingFinalizationBarrierTest {
    private class FakeWriter : Closeable {
        @Volatile var closeCalls = 0

        override fun close() {
            closeCalls++
        }
    }

    @Test
    fun writerCannotCloseUntilPollerAndAcceptedWriterEventBothFinish() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val writer = FakeWriter()
        val pollerEntered = CountDownLatch(1)
        val releasePoller = CountDownLatch(1)
        val writerEventEntered = CountDownLatch(1)
        val releaseWriterEvent = CountDownLatch(1)
        val finalized = CountDownLatch(1)

        assertTrue(lifecycle.beginStart())
        lifecycle.ownWriter("source", writer)
        lifecycle.markRecording()

        val poller = Thread {
            if (lifecycle.beginProducer()) {
                try {
                    pollerEntered.countDown()
                    check(releasePoller.await(2, TimeUnit.SECONDS))
                    // STOPPING has closed event admission, so this late result
                    // is rejected rather than being admitted after the boundary.
                    assertFalse(lifecycle.dispatchEvent { error("must not be admitted") })
                } finally {
                    lifecycle.endProducer()
                }
            }
        }

        assertTrue(lifecycle.dispatchEvent {
            writerEventEntered.countDown()
            check(releaseWriterEvent.await(2, TimeUnit.SECONDS))
        })
        poller.start()
        assertTrue(pollerEntered.await(1, TimeUnit.SECONDS))
        assertTrue(writerEventEntered.await(1, TimeUnit.SECONDS))
        assertTrue(lifecycle.beginStopping())

        val finalizer = Thread {
            RecordingFinalizationBarrier(lifecycle, poller).await()
            lifecycle.ownedWriters().forEach { it.second.close() }
            lifecycle.finish(success = true)
            finalized.countDown()
        }
        finalizer.start()

        assertFalse(finalized.await(20, TimeUnit.MILLISECONDS))
        assertEquals(0, writer.closeCalls)

        releasePoller.countDown()
        poller.join(1_000)
        assertFalse(poller.isAlive)

        // The poller is gone, but the previously accepted writer event is still
        // blocked. The finalizer must still not close the writer.
        assertFalse(finalized.await(20, TimeUnit.MILLISECONDS))
        assertEquals(0, writer.closeCalls)

        releaseWriterEvent.countDown()
        assertTrue(finalized.await(1, TimeUnit.SECONDS))
        finalizer.join(1_000)
        assertFalse(finalizer.isAlive)
        assertEquals(1, writer.closeCalls)
    }
}
