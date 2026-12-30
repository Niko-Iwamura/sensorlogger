package com.zcode.sensorlogger.core

import java.io.Closeable

/** Lifecycle states shared by the Android service and host-side tests. */
internal enum class RecordingPhase {
    IDLE,
    STARTING,
    RECORDING,
    STOPPING,
    COMPLETED,
    INCOMPLETE,
}

/**
 * Small JVM-only owner for one recording's state and opened writer resources.
 *
 * The registry deliberately outlives the active-source map: removing a source
 * from sampling must not discard the only reference capable of closing its file.
 * Android producer shutdown and queue-drain barriers are layered on this state
 * machine in the following P0-A step.
 */
internal class RecordingLifecycle<T : Closeable> {
    private val lock = Any()
    private var currentPhase = RecordingPhase.IDLE
    private val owned = LinkedHashMap<String, T>()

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

    /** Returns true only to the caller that owns this session's finalization. */
    fun beginStopping(): Boolean = synchronized(lock) {
        if (currentPhase != RecordingPhase.STARTING && currentPhase != RecordingPhase.RECORDING) {
            return@synchronized false
        }
        currentPhase = RecordingPhase.STOPPING
        true
    }

    /** Stable insertion-ordered snapshot, including writers removed from active sampling. */
    fun ownedWriters(): List<Pair<String, T>> = synchronized(lock) {
        owned.entries.map { it.key to it.value }
    }

    fun finish(success: Boolean) = synchronized(lock) {
        check(currentPhase == RecordingPhase.STOPPING) {
            "Cannot finish recording from $currentPhase"
        }
        currentPhase = if (success) RecordingPhase.COMPLETED else RecordingPhase.INCOMPLETE
    }
}
