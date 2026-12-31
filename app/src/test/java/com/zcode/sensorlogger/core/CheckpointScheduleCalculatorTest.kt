package com.zcode.sensorlogger.core

import java.util.Calendar
import java.util.TimeZone
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class CheckpointScheduleCalculatorTest {

    @Test
    fun disabledPolicyHasNoDeadline() {
        assertNull(
            CheckpointScheduleCalculator.firstDeadline(
                CheckpointPolicy(),
                sessionStartElapsedRealtimeMs = 10_000L,
                nowWallClockMs = 1_000_000L,
                timeZone = utc,
            ),
        )
    }

    @Test
    fun relativeDeadlinesStayAnchoredToSessionStart() {
        val first = CheckpointScheduleCalculator.relativeDeadline(
            sessionStartElapsedRealtimeMs = 5_000L,
            intervalHours = 2,
            checkpointIndex = 1,
        )
        val second = CheckpointScheduleCalculator.relativeDeadline(
            sessionStartElapsedRealtimeMs = 5_000L,
            intervalHours = 2,
            checkpointIndex = 2,
        )

        assertEquals(7_205_000L, first)
        assertEquals(14_405_000L, second)
        assertEquals(
            CheckpointDeadline.ElapsedRealtime(first),
            CheckpointScheduleCalculator.firstDeadline(
                CheckpointPolicy(enabled = true, intervalHours = 2),
                sessionStartElapsedRealtimeMs = 5_000L,
                nowWallClockMs = 1_000_000L,
                timeZone = utc,
            ),
        )
    }

    @Test
    fun timeOfDayUsesNextLocalHourMultiple() {
        val now = localEpoch(2026, Calendar.JANUARY, 2, 10, 37, utc)
        val expected = localEpoch(2026, Calendar.JANUARY, 2, 12, 0, utc)

        assertEquals(
            expected,
            CheckpointScheduleCalculator.nextTimeOfDayDeadline(now, 2, utc),
        )
    }

    @Test
    fun timeOfDaySkipsBoundaryLessThanTenSecondsAway() {
        val now = localEpoch(2026, Calendar.JANUARY, 2, 11, 59, utc) + 55_000L
        val expected = localEpoch(2026, Calendar.JANUARY, 2, 14, 0, utc)

        assertEquals(
            expected,
            CheckpointScheduleCalculator.nextTimeOfDayDeadline(now, 2, utc),
        )
    }

    @Test
    fun springDstGapNormalizesToNextValidLocalTime() {
        val zone = TimeZone.getTimeZone("America/New_York")
        val now = localEpoch(2026, Calendar.MARCH, 8, 1, 30, zone)
        val deadline = CheckpointScheduleCalculator.nextTimeOfDayDeadline(now, 2, zone)
        val local = Calendar.getInstance(zone).apply { timeInMillis = deadline }

        assertEquals(3, local.get(Calendar.HOUR_OF_DAY))
        assertEquals(0, local.get(Calendar.MINUTE))
        assertTrue(deadline > now)
    }

    @Test
    fun fallDstOverlapProducesAFutureBoundaryFromEitherOccurrence() {
        val zone = TimeZone.getTimeZone("America/New_York")
        val firstOneThirty = localEpoch(2026, Calendar.NOVEMBER, 1, 1, 30, zone, daylight = true)
        val secondOneThirty = localEpoch(2026, Calendar.NOVEMBER, 1, 1, 30, zone, daylight = false)

        val firstDeadline = CheckpointScheduleCalculator.nextTimeOfDayDeadline(firstOneThirty, 1, zone)
        val secondDeadline = CheckpointScheduleCalculator.nextTimeOfDayDeadline(secondOneThirty, 1, zone)

        assertTrue(firstDeadline > firstOneThirty)
        assertTrue(secondDeadline > secondOneThirty)
        assertEquals(
            localEpoch(2026, Calendar.NOVEMBER, 1, 2, 0, zone, daylight = false),
            firstDeadline,
        )
        assertEquals(firstDeadline, secondDeadline)
    }

    @Test
    fun timeZoneChangeIsAppliedWhenNextDeadlineIsCalculated() {
        val now = localEpoch(2026, Calendar.JANUARY, 2, 10, 30, utc)
        val utcDeadline = CheckpointScheduleCalculator.nextTimeOfDayDeadline(now, 4, utc)
        val amsterdam = TimeZone.getTimeZone("Europe/Amsterdam")
        val localDeadline = CheckpointScheduleCalculator.nextTimeOfDayDeadline(now, 4, amsterdam)

        assertTrue(utcDeadline > now)
        assertTrue(localDeadline > now)
        assertTrue(utcDeadline != localDeadline)
    }

    @Test(expected = IllegalArgumentException::class)
    fun zeroIntervalIsRejected() {
        CheckpointScheduleCalculator.relativeDeadline(0L, 0, 1L)
    }

    @Test(expected = ArithmeticException::class)
    fun relativeDeadlineOverflowIsRejected() {
        CheckpointScheduleCalculator.relativeDeadline(Long.MAX_VALUE, 24, 1L)
    }

    private fun localEpoch(
        year: Int,
        month: Int,
        day: Int,
        hour: Int,
        minute: Int,
        zone: TimeZone,
        daylight: Boolean? = null,
    ): Long {
        val calendar = Calendar.getInstance(zone).apply {
            clear()
            isLenient = false
            set(Calendar.YEAR, year)
            set(Calendar.MONTH, month)
            set(Calendar.DAY_OF_MONTH, day)
            set(Calendar.HOUR_OF_DAY, hour)
            set(Calendar.MINUTE, minute)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }
        val normal = calendar.timeInMillis
        if (daylight == null) return normal
        val actualDaylight = zone.inDaylightTime(java.util.Date(normal))
        if (actualDaylight == daylight) return normal
        return normal + if (daylight) -3_600_000L else 3_600_000L
    }

    private companion object {
        val utc: TimeZone = TimeZone.getTimeZone("UTC")
    }
}
