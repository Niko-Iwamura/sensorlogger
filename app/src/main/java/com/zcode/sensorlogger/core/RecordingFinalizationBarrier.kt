package com.zcode.sensorlogger.core

import java.io.Closeable
import java.util.concurrent.TimeUnit

/**
 * Waits for every producer and accepted writer event before finalization.
 *
 * The Android service supplies its HandlerThread; host tests can supply an
 * ordinary Thread blocked on a latch. The main thread must never call await().
 */
internal class RecordingFinalizationBarrier<T : Closeable>(
    private val lifecycle: RecordingLifecycle<T>,
    private val pollerThread: Thread?,
) {
    fun await() {
        var interrupted = false

        // Join the platform poller first. It may still be inside a root command
        // or other blocking sampling call when STOPPING is requested.
        if (pollerThread != null) {
            while (pollerThread.isAlive) {
                try {
                    pollerThread.join()
                } catch (_: InterruptedException) {
                    interrupted = true
                }
            }
        }

        // The lifecycle gate is already closed by beginStopping(). Wait for any
        // producer that entered before STOPPING to finish its critical section.
        var producersQuiescent = false
        while (!producersQuiescent) {
            try {
                producersQuiescent = lifecycle.awaitProducersQuiescent(1, TimeUnit.DAYS)
            } catch (_: InterruptedException) {
                interrupted = true
            }
        }

        // Finally wait for all immutable events admitted before STOPPING to drain.
        var eventsDrained = false
        while (!eventsDrained) {
            try {
                eventsDrained = lifecycle.awaitEventsDrained(1, TimeUnit.DAYS)
            } catch (_: InterruptedException) {
                interrupted = true
            }
        }

        if (interrupted) Thread.currentThread().interrupt()
    }
}
