package com.zcode.sensorlogger.core

import org.junit.Assert.assertEquals
import org.junit.Test

class RecordingStatusTest {
    @Test
    fun currentProcessSessionShowsRecording() {
        assertEquals(
            RecordingStatus.RECORDING,
            resolveRecordingStatus("RECORDING", incompleteMarkerPresent = false, activeInThisProcess = true),
        )
    }

    @Test
    fun staleRecordingMarkerAfterProcessRestartIsUnverified() {
        assertEquals(
            RecordingStatus.UNVERIFIED,
            resolveRecordingStatus("RECORDING", incompleteMarkerPresent = false, activeInThisProcess = false),
        )
    }

    @Test
    fun explicitCompletedStateIsCompleted() {
        assertEquals(
            RecordingStatus.COMPLETED,
            resolveRecordingStatus("COMPLETED", incompleteMarkerPresent = false, activeInThisProcess = false),
        )
    }

    @Test
    fun explicitIncompleteStateIsIncomplete() {
        assertEquals(
            RecordingStatus.INCOMPLETE,
            resolveRecordingStatus("INCOMPLETE", incompleteMarkerPresent = false, activeInThisProcess = false),
        )
    }

    @Test
    fun incompleteMarkerOverridesCompletedSidecarState() {
        assertEquals(
            RecordingStatus.INCOMPLETE,
            resolveRecordingStatus("COMPLETED", incompleteMarkerPresent = true, activeInThisProcess = false),
        )
    }

    @Test
    fun missingOrUnknownStateIsUnverified() {
        assertEquals(
            RecordingStatus.UNVERIFIED,
            resolveRecordingStatus(null, incompleteMarkerPresent = false, activeInThisProcess = false),
        )
        assertEquals(
            RecordingStatus.UNVERIFIED,
            resolveRecordingStatus("future-value", incompleteMarkerPresent = false, activeInThisProcess = false),
        )
    }
}
