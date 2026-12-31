package com.zcode.sensorlogger

import android.content.Context
import android.content.Intent
import android.os.SystemClock
import androidx.core.content.ContextCompat
import androidx.test.core.app.ActivityScenario
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.google.android.material.bottomnavigation.BottomNavigationView
import com.zcode.sensorlogger.core.RecordingService
import com.zcode.sensorlogger.core.RecordingState
import com.zcode.sensorlogger.core.SelectionStore
import com.zcode.sensorlogger.core.SensorCatalog
import java.io.File
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith

/**
 * Physical-device smoke tests. These are intentionally separate from the host-JVM
 * suite: they exercise Activity launch, Android's foreground-service start path,
 * a real SensorManager source, app-private file I/O and terminal recording output.
 */
@RunWith(AndroidJUnit4::class)
class DeviceSmokeTest {

    @Test
    fun loggerActivityLaunchesWithLoggerTabSelected() {
        ActivityScenario.launch(MainActivity::class.java).use { scenario ->
            scenario.onActivity { activity ->
                assertTrue(activity.findViewById<android.view.View>(R.id.container) != null)
                val navigation = activity.findViewById<BottomNavigationView>(R.id.bottom_nav)
                assertTrue(navigation != null)
                assertEquals(R.id.nav_logger, navigation.selectedItemId)
            }
        }
    }

    @Test
    fun oneRealSensorCanBeRecordedAndFinalizedToPrivateFiles() {
        val context = ApplicationProvider.getApplicationContext<Context>()
        assertFalse(
            "A recording is already active; refusing to interfere with it",
            RecordingState.running || RecordingState.folderName != null,
        )

        val previousSelection = SelectionStore.selected(context)
        val available = SensorCatalog.available(context)
        val source = available.firstOrNull { it.key == "magnetometer" && it.sensorType != null }
            ?: available.firstOrNull { it.sensorType != null }
            ?: error("No usable Android hardware sensor is available")

        val startIntent = Intent(context, RecordingService::class.java)
            .setAction(RecordingService.ACTION_START)
        val stopIntent = Intent(context, RecordingService::class.java)
            .setAction(RecordingService.ACTION_STOP)

        var requestedStart = false
        var outputDirectory: File? = null
        try {
            // Keep the Activity visible so Android permits a foreground-service start.
            ActivityScenario.launch(MainActivity::class.java).use { _ ->
                // Isolate this test to one available hardware sensor and restore the
                // user's saved selection even when an assertion fails.
                SelectionStore.setSelected(context, setOf(source.key))
                ContextCompat.startForegroundService(context, startIntent)
                requestedStart = true

                awaitCondition("recording service to enter RECORDING", 15_000L) {
                    RecordingState.running && !RecordingState.folderName.isNullOrBlank()
                }

                val folderName = requireNotNull(RecordingState.folderName)
                val directory = File(context.filesDir, folderName)
                outputDirectory = directory
                val sourceFile = File(directory, source.csvName)

                awaitCondition("the selected hardware sensor to persist its first row", 12_000L) {
                    (RecordingState.rows[source.key] ?: 0L) > 0L
                }

                // Stop through the same explicit service action used by the app UI.
                context.startService(stopIntent)
                awaitCondition("recording finalization to finish", 20_000L) {
                    !RecordingState.running && RecordingState.folderName == null
                }

                assertTrue("Recording directory was not created", directory.isDirectory)
                assertTrue("Selected source CSV is missing", sourceFile.isFile)
                val rows = sourceFile.readLines(Charsets.UTF_8)
                assertTrue("Source CSV must contain a header and at least one sample", rows.size >= 2)
                assertTrue("Metadata.csv is missing", File(directory, "Metadata.csv").isFile)
                assertTrue("Manifest.csv is missing", File(directory, "Manifest.csv").isFile)
                assertTrue("Annotation.csv is missing", File(directory, "Annotation.csv").isFile)
                assertFalse(
                    "Successful recording unexpectedly has an incomplete marker",
                    File(directory, "RECORDING_INCOMPLETE.txt").exists(),
                )
                assertNull("Recording finalization reported an output error", RecordingState.outputError)
            }
        } finally {
            // Best-effort cleanup makes a failed assertion less likely to leave a
            // foreground recording running on the user's phone.
            if (requestedStart && RecordingState.folderName != null) {
                runCatching { context.startService(stopIntent) }
                runCatching {
                    awaitCondition("cleanup stop", 15_000L) {
                        !RecordingState.running && RecordingState.folderName == null
                    }
                }
            }
            SelectionStore.setSelected(context, previousSelection)
        }
    }

    private fun awaitCondition(description: String, timeoutMillis: Long, condition: () -> Boolean) {
        val deadline = SystemClock.elapsedRealtime() + timeoutMillis
        while (!condition() && SystemClock.elapsedRealtime() < deadline) {
            SystemClock.sleep(50L)
        }
        assertTrue("Timed out waiting for $description", condition())
    }
}
