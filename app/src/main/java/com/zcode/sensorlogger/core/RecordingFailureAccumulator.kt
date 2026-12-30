package com.zcode.sensorlogger.core

/**
 * Thread-safe accumulator for failure-safe resource disposal/finalization.
 *
 * The first failure remains primary; later independent cleanup failures are
 * retained as suppressed exceptions. Every attempted action runs regardless
 * of earlier failures.
 */
internal class RecordingFailureAccumulator(initialFailure: Throwable? = null) {
    private var firstFailure: Throwable? = initialFailure

    @Synchronized
    fun record(error: Throwable) {
        val existing = firstFailure
        if (existing == null) {
            firstFailure = error
        } else if (existing !== error) {
            existing.addSuppressed(error)
        }
    }

    @Synchronized
    fun attempt(action: () -> Unit) {
        try {
            action()
        } catch (error: Throwable) {
            record(error)
        }
    }

    @Synchronized
    fun failure(): Throwable? = firstFailure
}
