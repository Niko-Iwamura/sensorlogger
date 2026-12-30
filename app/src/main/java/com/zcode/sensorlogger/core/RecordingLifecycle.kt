package com.zcode.sensorlogger.core

import java.io.Closeable
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.ExecutorService
import java.util.concurrent.RejectedExecutionException
import java.util.concurrent.ThreadPoolExecutor
import java.util.concurrent.TimeUnit

/** Lifecycle states shared by the Android service and host-side tests. */
internal enum class RecordingPhase {
    IDLE,
    STARTING,
    RECORDING,
    STOPPING,
    COMPLETED,
    INCOMPLETE,
}

/** Queue saturation is a recording failure, not a silent sample-drop policy. */
internal class RecordingQueueOverflowException(capacity: Int) :
    IllegalStateException("Recording event queue capacity ($capacity) exhausted; stopping to avoid silent sample loss")

/**
 * Owns one recording's state, writer resources and ordered event queue.
 *
 * The active-source map is deliberately separate from this owner registry:
 * rejecting a source must not discard the only reference capable of closing
 * its file. Event submission and STOPPING use the same lock, so every accepted
 * event is ordered before executor shutdown and every later event is rejected.
 */
internal class RecordingLifecycle<T : Closeable>(private val eventQueueCapacity: Int = 8192) {
    init {
        require(eventQueueCapacity > 0) { "eventQueueCapacity must be positive" }
    }
    private val lock = Any()
    private var currentPhase = RecordingPhase.IDLE
    private val owned = LinkedHashMap<String, T>()
    private var eventExecutor: ExecutorService? = null
    private var firstEventFailure: Throwable? = null
    private var producerAdmissionOpen = false
    private var activeProducers = 0

    val phase: RecordingPhase
        get() = synchronized(lock) { currentPhase }

    /** Begin a new session only after the previous session reached a terminal state. */
    fun beginStart(): Boolean = synchronized(lock) {
        if (currentPhase != RecordingPhase.IDLE &&
            currentPhase != RecordingPhase.COMPLETED &&
            currentPhase != RecordingPhase.INCOMPLETE
        ) {
            return@synchronized false
        }
        owned.clear()
        firstEventFailure = null
        producerAdmissionOpen = true
        activeProducers = 0
        eventExecutor = ThreadPoolExecutor(
            1,
            1,
            0L,
            TimeUnit.MILLISECONDS,
            ArrayBlockingQueue(eventQueueCapacity),
            { runnable -> Thread(runnable, "sensorlogger-recording-writer").apply { isDaemon = true } },
            ThreadPoolExecutor.AbortPolicy(),
        )
        currentPhase = RecordingPhase.STARTING
        true
    }

    /** Adopt a newly opened writer before publishing it to any source callback. */
    fun ownWriter(key: String, writer: T) = synchronized(lock) {
        check(currentPhase == RecordingPhase.STARTING || currentPhase == RecordingPhase.RECORDING) {
            "Cannot add writer while recording is $currentPhase"
        }
        check(!owned.containsKey(key)) { "Writer already owned for key: $key" }
        owned[key] = writer
    }

    fun markRecording() = synchronized(lock) {
        check(currentPhase == RecordingPhase.STARTING) {
            "Cannot enter RECORDING from $currentPhase"
        }
        currentPhase = RecordingPhase.RECORDING
    }

    /**
     * Submit one immutable event. Submission and beginStopping are serialized:
     * if this returns true, the event is guaranteed to be ahead of queue shutdown.
     */
    fun dispatchEvent(event: () -> Unit): Boolean = synchronized(lock) {
        if (currentPhase != RecordingPhase.STARTING && currentPhase != RecordingPhase.RECORDING) {
            return@synchronized false
        }
        // Once any task fails or the bounded queue saturates, fail-stop admission:
        // accepted work is drained, but new samples are never silently dropped.
        if (firstEventFailure != null) return@synchronized false
        val executor = eventExecutor ?: return@synchronized false
        try {
            executor.execute {
                try {
                    event()
                } catch (error: Throwable) {
                    synchronized(lock) {
                        if (firstEventFailure == null) firstEventFailure = error
                    }
                }
            }
            true
        } catch (_: RejectedExecutionException) {
            if (firstEventFailure == null) {
                firstEventFailure = RecordingQueueOverflowException(eventQueueCapacity)
            }
            false
        }
    }

    /**
     * Admit one producer operation (currently the polled/root sampling pass).
     * STOPPING closes this gate under the same lock as event admission.
     */
    fun beginProducer(): Boolean = synchronized(lock) {
        if (!producerAdmissionOpen ||
            (currentPhase != RecordingPhase.STARTING && currentPhase != RecordingPhase.RECORDING)
        ) {
            return@synchronized false
        }
        activeProducers++
        true
    }

    /** Must be called from finally for every successful beginProducer(). */
    fun endProducer() = synchronized(lock) {
        check(activeProducers > 0) { "endProducer called without a matching beginProducer" }
        activeProducers--
        (lock as java.lang.Object).notifyAll()
    }

    /** Wait until every producer admitted before STOPPING has left its critical work section. */
    fun awaitProducersQuiescent(timeout: Long, unit: TimeUnit): Boolean {
        var remainingNanos = unit.toNanos(timeout)
        val deadline = System.nanoTime() + remainingNanos
        synchronized(lock) {
            while (activeProducers > 0) {
                if (remainingNanos <= 0L) return false
                val millis = remainingNanos / 1_000_000L
                val nanos = (remainingNanos % 1_000_000L).toInt()
                (lock as java.lang.Object).wait(millis, nanos)
                remainingNanos = deadline - System.nanoTime()
            }
            return true
        }
    }

    /** First exception thrown by an accepted event, observed after queue drain. */
    fun eventFailure(): Throwable? = synchronized(lock) { firstEventFailure }

    /**
     * Atomically closes event admission and the executor. The executor continues
     * draining every task accepted before this transition.
     */
    fun beginStopping(): Boolean = synchronized(lock) {
        if (currentPhase != RecordingPhase.STARTING && currentPhase != RecordingPhase.RECORDING) {
            return@synchronized false
        }
        currentPhase = RecordingPhase.STOPPING
        producerAdmissionOpen = false
        eventExecutor?.shutdown()
        true
    }

    /** Wait for all previously accepted events. Call from the finalizer, never the writer thread. */
    fun awaitEventsDrained(timeout: Long, unit: TimeUnit): Boolean {
        val executor = synchronized(lock) { eventExecutor } ?: return true
        return executor.awaitTermination(timeout, unit)
    }

    /** Stable insertion-ordered snapshot, including writers removed from active sampling. */
    fun ownedWriters(): List<Pair<String, T>> = synchronized(lock) {
        owned.entries.map { it.key to it.value }
    }

    fun finish(success: Boolean) = synchronized(lock) {
        check(currentPhase == RecordingPhase.STOPPING) {
            "Cannot finish recording from $currentPhase"
        }
        check(eventExecutor?.isTerminated != false) {
            "Cannot finish recording before the accepted event queue drains"
        }
        check(activeProducers == 0) {
            "Cannot finish recording while producer work remains in flight"
        }
        currentPhase = if (success) RecordingPhase.COMPLETED else RecordingPhase.INCOMPLETE
    }
}
