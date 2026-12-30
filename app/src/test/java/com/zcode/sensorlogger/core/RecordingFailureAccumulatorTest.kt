package com.zcode.sensorlogger.core

import java.io.IOException
import org.junit.Assert.assertEquals
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class RecordingFailureAccumulatorTest {
    @Test
    fun everyDisposerRunsAndAllFailuresRemainVisible() {
        val primary = IOException("listener unregister failed")
        val secondary = IllegalStateException("wakelock release failed")
        val accumulator = RecordingFailureAccumulator(primary)
        val attempted = mutableListOf<String>()

        accumulator.attempt {
            attempted += "poll callback cancellation"
        }
        accumulator.attempt {
            attempted += "sensor unregister"
            throw primary
        }
        accumulator.attempt {
            attempted += "location unregister"
        }
        accumulator.attempt {
            attempted += "wakelock release"
            throw secondary
        }
        accumulator.attempt {
            attempted += "remaining resource disposal"
        }

        assertEquals(
            listOf(
                "poll callback cancellation",
                "sensor unregister",
                "location unregister",
                "wakelock release",
                "remaining resource disposal",
            ),
            attempted,
        )
        assertSame(primary, accumulator.failure())
        assertEquals(1, primary.suppressed.size)
        assertSame(secondary, primary.suppressed.single())
    }

    @Test
    fun firstAttemptedFailureBecomesPrimaryWhenNoStartupFailureExists() {
        val first = IOException("first disposer")
        val second = IOException("second disposer")
        val accumulator = RecordingFailureAccumulator()

        accumulator.attempt { throw first }
        accumulator.attempt { throw second }

        assertSame(first, accumulator.failure())
        assertTrue(accumulator.failure()!!.suppressed.contains(second))
    }

    @Test
    fun repeatedSameThrowableIsNotAddedAsItsOwnSuppressedException() {
        val failure = IOException("same")
        val accumulator = RecordingFailureAccumulator(failure)

        accumulator.record(failure)

        assertSame(failure, accumulator.failure())
        assertEquals(0, failure.suppressed.size)
    }
}
