package com.zcode.sensorlogger.core

import android.content.Context
import java.io.File

/** One recording folder, with the metadata the Recordings tab shows. */
data class Recording(
    val dir: File,
    val name: String,
    val startedAt: Long,
    val durationSec: Long,
    val sensorsCount: Int,
    val sizeBytes: Long,
)
enum class SortMode { NEWEST, OLDEST, LONGEST, SHORTEST, NAME_AZ, NAME_ZA }

/** Scans the Recordings root and reads Metadata.csv, like the original's list. */
object RecordingsRepository {

    fun root(context: Context): File =
        File(context.getExternalFilesDir(null) ?: context.filesDir, "Recordings")

    fun list(context: Context, mode: SortMode = SortMode.NEWEST): List<Recording> {
        val dirs = root(context).listFiles { f -> f.isDirectory } ?: return emptyList()
        return dirs.map { load(it) }
            .sortedWith(
                when (mode) {
                    SortMode.NEWEST -> compareByDescending<Recording> { it.startedAt }
                    SortMode.OLDEST -> compareBy { it.startedAt }
                    SortMode.LONGEST -> compareByDescending<Recording> { it.durationSec }
                    SortMode.SHORTEST -> compareBy { it.durationSec }
                    SortMode.NAME_AZ -> compareBy { it.name }
                    SortMode.NAME_ZA -> compareByDescending<Recording> { it.name }
                }
            )
    }

    fun load(dir: File): Recording {
        var duration = 0L
        var sensors = 0
        var explicitSensorCount: Int? = null
        var recordedEpochMs: Long? = null
        var displayName: String? = null
        val meta = File(dir, "Metadata.csv")
        if (meta.isFile) {
            try {
                meta.readLines().forEach { line ->
                    val idx = line.indexOf(',')
                    if (idx <= 0) return@forEach
                    val key = line.substring(0, idx).trim()
                    val value = line.substring(idx + 1).trim()
                    when (key) {
                        "recording duration (s)" -> duration = value.toLongOrNull() ?: 0L
                        "recording name" -> if (value.isNotEmpty()) displayName = value
                        "sensor count" -> explicitSensorCount = value.toIntOrNull()
                        "recording epoch time" -> recordedEpochMs = value.toLongOrNull()
                        "recording time" -> recordedEpochMs = parseIsoUtc(value) ?: recordedEpochMs
                        "recording started at" -> recordedEpochMs = parseIsoUtc(value) ?: recordedEpochMs
                        // The original's display list contains titles with spaces;
                        // count actual per-sensor CSV files instead of splitting it.
                    }
                }
            } catch (_: Exception) {
            }
        }
        if (explicitSensorCount != null) {
            sensors = explicitSensorCount ?: 0
        } else {
            sensors = dir.listFiles()?.count {
                it.isFile && it.extension.equals("csv", ignoreCase = true) &&
                    it.name !in setOf("Metadata.csv", "Manifest.csv", "Tags.csv")
            } ?: 0
        }
        val size = dir.listFiles()?.sumOf { it.length() } ?: 0L
        val started = recordedEpochMs ?: parseStampLocal(dir.name) ?: dir.lastModified()
        return Recording(dir, displayName ?: dir.name, started, duration, sensors, size)
    }

    /**
     * Rename a recording: like the original, the folder keeps its UTC
     * stamp and the display name is stored in Metadata.csv.
     */
    fun rename(recording: Recording, newName: String): Boolean {
        val clean = newName.trim().replace(",", " ")
        if (clean.isEmpty() || clean == recording.name) return false
        val meta = File(recording.dir, "Metadata.csv")
        val lines = if (meta.isFile) meta.readLines().toMutableList() else mutableListOf()
        val idx = lines.indexOfFirst { it.startsWith("recording name,") }
        if (idx >= 0) lines[idx] = "recording name,$clean"
        else lines.add("recording name,$clean")
        return try {
            meta.writeText(lines.joinToString("\n") + "\n")
            true
        } catch (_: Exception) {
            false
        }
    }

    /** Local folder stamp; new recordings carry an explicit UTC epoch in metadata. */
    private fun parseStampLocal(name: String): Long? = try {
        java.text.SimpleDateFormat("yyyy-MM-dd_HH-mm-ss", java.util.Locale.US)
            .parse(name)?.time
    } catch (_: Exception) {
        null
    }

    private fun parseIsoUtc(value: String): Long? = try {
        java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", java.util.Locale.US)
            .apply { timeZone = java.util.TimeZone.getTimeZone("UTC") }
            .parse(value)?.time
    } catch (_: Exception) {
        null
    }

    fun delete(recording: Recording): Boolean =
        recording.dir.deleteRecursively()

    /** File list with rows/bytes for the details screen, from Manifest.csv. */
    fun manifestLines(recording: Recording): List<String> {
        val manifest = File(recording.dir, "Manifest.csv")
        if (manifest.isFile) {
            return manifest.readLines().drop(1).filter { it.isNotBlank() }
        }
        return recording.dir.listFiles()?.sortedBy { it.name }?.map { "${it.name}: ${it.length()} B" }
            ?: emptyList()
    }
}
