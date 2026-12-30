package com.zcode.sensorlogger.core

import java.io.Closeable
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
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
        assertTrue(lifecycle.awaitEventsDrained(1, TimeUnit.SECONDS))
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
        assertTrue(lifecycle.awaitEventsDrained(1, TimeUnit.SECONDS))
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

    @Test
    fun acceptedEventsRunInOrderAndEventsAfterStopAreRejected() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val received = java.util.Collections.synchronizedList(mutableListOf<Int>())

        assertTrue(lifecycle.beginStart())
        lifecycle.markRecording()
        assertTrue(lifecycle.dispatchEvent { received += 1 })
        assertTrue(lifecycle.dispatchEvent { received += 2 })
        assertTrue(lifecycle.beginStopping())
        assertFalse(lifecycle.dispatchEvent { received += 3 })

        assertTrue(lifecycle.awaitEventsDrained(2, TimeUnit.SECONDS))
        lifecycle.finish(success = true)
        assertEquals(listOf(1, 2), received.toList())
    }

    @Test
    fun finalizerCannotPassQueueWhileAcceptedEventIsInFlight() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val entered = CountDownLatch(1)
        val release = CountDownLatch(1)

        assertTrue(lifecycle.beginStart())
        lifecycle.markRecording()
        assertTrue(lifecycle.dispatchEvent {
            entered.countDown()
            check(release.await(2, TimeUnit.SECONDS))
        })
        assertTrue(entered.await(1, TimeUnit.SECONDS))
        assertTrue(lifecycle.beginStopping())

        assertFalse(lifecycle.awaitEventsDrained(20, TimeUnit.MILLISECONDS))
        release.countDown()
        assertTrue(lifecycle.awaitEventsDrained(2, TimeUnit.SECONDS))
        lifecycle.finish(success = true)
    }


    @Test
    fun stoppingClosesProducerGateAndWaitsForInFlightProducer() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val entered = CountDownLatch(1)
        val release = CountDownLatch(1)
        val producer = Thread {
            if (lifecycle.beginProducer()) {
                try {
                    entered.countDown()
                    check(release.await(2, TimeUnit.SECONDS))
                } finally {
                    lifecycle.endProducer()
                }
            }
        }

        assertTrue(lifecycle.beginStart())
        lifecycle.markRecording()
        producer.start()
        assertTrue(entered.await(1, TimeUnit.SECONDS))

        assertTrue(lifecycle.beginStopping())
        assertFalse(lifecycle.beginProducer())
        assertFalse(lifecycle.awaitProducersQuiescent(20, TimeUnit.MILLISECONDS))

        release.countDown()
        assertTrue(lifecycle.awaitProducersQuiescent(1, TimeUnit.SECONDS))
        producer.join(1_000)
        assertFalse(producer.isAlive)
        assertTrue(lifecycle.awaitEventsDrained(1, TimeUnit.SECONDS))
        lifecycle.finish(success = true)
    }

    @Test
    fun fullQueueFailsStopAndRejectsLaterEventsWithoutDroppingAcceptedWork() {
        val lifecycle = RecordingLifecycle<FakeWriter>(eventQueueCapacity = 1)
        val entered = CountDownLatch(1)
        val release = CountDownLatch(1)
        val received = java.util.Collections.synchronizedList(mutableListOf<Int>())

        assertTrue(lifecycle.beginStart())
        lifecycle.markRecording()
        assertTrue(lifecycle.dispatchEvent {
            entered.countDown()
            check(release.await(2, TimeUnit.SECONDS))
            received += 1
        })
        assertTrue(entered.await(1, TimeUnit.SECONDS))
        assertTrue(lifecycle.dispatchEvent { received += 2 })

        // One task is running and one is queued; the next submission must fail.
        assertFalse(lifecycle.dispatchEvent { received += 3 })
        assertTrue(lifecycle.eventFailure() is RecordingQueueOverflowException)
        assertFalse(lifecycle.dispatchEvent { received += 4 })

        assertTrue(lifecycle.beginStopping())
        release.countDown()
        assertTrue(lifecycle.awaitEventsDrained(2, TimeUnit.SECONDS))
        lifecycle.finish(success = false)
        assertEquals(listOf(1, 2), received.toList())
    }

    @Test
    fun eventFailureIsRetainedUntilAfterDrain() {
        val lifecycle = RecordingLifecycle<FakeWriter>()
        val expected = IllegalStateException("fixture failure")

        assertTrue(lifecycle.beginStart())
        lifecycle.markRecording()
        assertTrue(lifecycle.dispatchEvent { throw expected })
        assertTrue(lifecycle.beginStopping())
        assertTrue(lifecycle.awaitEventsDrained(2, TimeUnit.SECONDS))
        assertEquals(expected, lifecycle.eventFailure())
        lifecycle.finish(success = false)
    }
}
