package com.zcode.sensorlogger.core

import java.util.Calendar
import java.util.TimeZone

enum class CheckpointMode {
    RELATIVE,
    TIME_OF_DAY,
}

/** Captured when a recording starts; disabled and 24-hour Relative are the original defaults. */
data class CheckpointPolicy(
    val enabled: Boolean = false,
    val intervalHours: Int = 24,
    val mode: CheckpointMode = CheckpointMode.RELATIVE,
)

sealed class CheckpointDeadline {
    data class ElapsedRealtime(val atMillis: Long) : CheckpointDeadline()
    data class WallClock(val atEpochMillis: Long) : CheckpointDeadline()
}

/**
 * Pure scheduling calculations. This is intentionally not wired to RecordingService yet:
 * live checkpoint transitions stay gated on Android service/device validation of P0-A.
 */
object CheckpointScheduleCalculator {
    private const val MILLIS_PER_HOUR = 60L * 60L * 1_000L
    private const val MIN_TIME_OF_DAY_DELAY_MS = 10_000L

    fun firstDeadline(
        policy: CheckpointPolicy,
        sessionStartElapsedRealtimeMs: Long,
        nowWallClockMs: Long,
        timeZone: TimeZone,
    ): CheckpointDeadline? {
        if (!policy.enabled) return null
        require(policy.intervalHours > 0) { "Checkpoint interval must be positive" }

        return when (policy.mode) {
            CheckpointMode.RELATIVE -> CheckpointDeadline.ElapsedRealtime(
                relativeDeadline(sessionStartElapsedRealtimeMs, policy.intervalHours, 1L),
            )
            CheckpointMode.TIME_OF_DAY -> CheckpointDeadline.WallClock(
                nextTimeOfDayDeadline(nowWallClockMs, policy.intervalHours, timeZone),
            )
        }
    }

    /**
     * Relative boundaries are anchored to the session's monotonic start, not the
     * callback's actual execution time, so delayed callbacks do not accumulate drift.
     * [checkpointIndex] is one-based.
     */
    fun relativeDeadline(
        sessionStartElapsedRealtimeMs: Long,
        intervalHours: Int,
        checkpointIndex: Long,
    ): Long {
        require(intervalHours > 0) { "Checkpoint interval must be positive" }
        require(checkpointIndex > 0L) { "Checkpoint index must be one-based" }
        val intervalMs = Math.multiplyExact(intervalHours.toLong(), MILLIS_PER_HOUR)
        val offsetMs = Math.multiplyExact(intervalMs, checkpointIndex)
        return Math.addExact(sessionStartElapsedRealtimeMs, offsetMs)
    }

    /**
     * Return the next local wall-clock hour multiple. Calendar is used instead of
     * java.time so this calculation remains available on the app's minSdk 24.
     * Lenient Calendar resolution follows local DST gap/overlap rules; the next
     * callback must recalculate using the then-current wall clock and time zone.
     */
    fun nextTimeOfDayDeadline(
        nowWallClockMs: Long,
        intervalHours: Int,
        timeZone: TimeZone,
    ): Long {
        require(intervalHours > 0) { "Checkpoint interval must be positive" }

        val calendar = Calendar.getInstance(timeZone.clone() as TimeZone).apply {
            isLenient = true
            timeInMillis = nowWallClockMs
        }
        val currentHour = calendar.get(Calendar.HOUR_OF_DAY)
        val nextHour = Math.multiplyExact(
            (currentHour / intervalHours + 1).toLong(),
            intervalHours.toLong(),
        ).let(Math::toIntExact)

        calendar.set(Calendar.MINUTE, 0)
        calendar.set(Calendar.SECOND, 0)
        calendar.set(Calendar.MILLISECOND, 0)
        calendar.set(Calendar.HOUR_OF_DAY, nextHour)

        if (calendar.timeInMillis - nowWallClockMs < MIN_TIME_OF_DAY_DELAY_MS) {
            calendar.add(Calendar.HOUR_OF_DAY, intervalHours)
        }
        return calendar.timeInMillis
    }
}
