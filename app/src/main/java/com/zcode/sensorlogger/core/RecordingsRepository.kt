package com.zcode.sensorlogger.core

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.util.Locale

/** One recording folder, with the metadata the Records tab shows. */
data class Recording(
    val dir: File,
    val name: String,
    val startedAt: Long,
    val durationSec: Long,
    val sensorsCount: Int,
    val sizeBytes: Long,
    val tags: Set<String> = emptySet(),
    val status: RecordingStatus = RecordingStatus.UNVERIFIED,
)

enum class RecordingStatus(val storedValue: String) {
    RECORDING("RECORDING"),
    COMPLETED("COMPLETED"),
    INCOMPLETE("INCOMPLETE"),
    UNVERIFIED("UNVERIFIED"),
}

/** A stale RECORDING marker after process restart is evidence of interruption, not completion. */
internal fun resolveRecordingStatus(
    storedStatus: String?,
    incompleteMarkerPresent: Boolean,
    activeInThisProcess: Boolean,
): RecordingStatus {
    if (incompleteMarkerPresent) return RecordingStatus.INCOMPLETE
    return when (storedStatus) {
        "COMPLETED" -> RecordingStatus.COMPLETED
        "INCOMPLETE" -> RecordingStatus.INCOMPLETE
        "RECORDING" -> if (activeInThisProcess) RecordingStatus.RECORDING else RecordingStatus.UNVERIFIED
        else -> RecordingStatus.UNVERIFIED
    }
}

enum class SortMode { NEWEST, OLDEST, LONGEST, SHORTEST, NAME_AZ, NAME_ZA }

/**
 * Deduplicate the same recording directory when it appears under more than one
 * discovery root (for example app-private and legacy external paths).
 */
internal fun deduplicateRecordingDirectories(directories: List<File>): List<File> =
    directories.distinctBy { directory ->
        try {
            directory.canonicalPath
        } catch (_: Exception) {
            directory.absolutePath
        }
    }

/**
 * Resolve the three local catalogue roots and collect their immediate recording
 * directories. Kept free of Android Context so the actual filesystem discovery
 * can be exercised by ordinary JVM tests.
 */
internal fun discoverRecordingDirectories(
    filesDir: File,
    externalFilesDir: File?,
): List<File> {
    val roots = listOf(
        filesDir,
        File(externalFilesDir ?: filesDir, "Recordings"),
        File(filesDir, "Recordings"),
    )
    return deduplicateRecordingDirectories(
        roots.flatMap { base ->
            base.listFiles { child -> RecordingsRepository.isRecordingCandidate(child) }
                ?.toList()
                .orEmpty()
        },
    )
}

/**
 * Load independently so one unreadable/corrupt folder does not hide every other
 * recording from the Records screen. Callers receive each per-folder error.
 */
internal fun <T> loadRecordingDirectoriesIndependently(
    directories: List<File>,
    loader: (File) -> T,
    onError: (File, Exception) -> Unit,
): List<T> {
    val loaded = ArrayList<T>(directories.size)
    directories.forEach { directory ->
        try {
            loaded += loader(directory)
        } catch (error: Exception) {
            onError(directory, error)
        }
    }
    return loaded
}

/**
 * Reads original version-3 Metadata.csv plus a rebuild-local sidecar.
 * The sidecar keeps display names, tags and derived catalogue fields out of
 * the original-format metadata file.
 */
object RecordingsRepository {
    private const val LOCAL_INDEX = ".sensorlogger-local.json"
    private const val METADATA_HEADER =
        "version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version"

    fun root(context: Context): File =
        File(context.getExternalFilesDir(null) ?: context.filesDir, "Recordings")

    fun list(
        context: Context,
        mode: SortMode = SortMode.NEWEST,
        tagFilter: String? = null,
    ): List<Recording> =
        list(context.filesDir, context.getExternalFilesDir(null), mode, tagFilter)

    /** JVM-testable implementation behind the Android Context adapter above. */
    internal fun list(
        filesDir: File,
        externalFilesDir: File?,
        mode: SortMode = SortMode.NEWEST,
        tagFilter: String? = null,
    ): List<Recording> {
        val dirs = discoverRecordingDirectories(filesDir, externalFilesDir)
        val recordings = loadRecordingDirectoriesIndependently(
            directories = dirs,
            loader = ::load,
            onError = { directory, error ->
                android.util.Log.w(
                    "RecordingsRepository",
                    "Skipping unreadable recording directory: ${directory.absolutePath}",
                    error,
                )
            },
        )

        return recordings
            .filter { tagFilter.isNullOrBlank() || tagFilter in it.tags }
            .sortedWith(
                when (mode) {
                    SortMode.NEWEST -> compareByDescending<Recording> { it.startedAt }
                    SortMode.OLDEST -> compareBy { it.startedAt }
                    SortMode.LONGEST -> compareByDescending<Recording> { it.durationSec }
                    SortMode.SHORTEST -> compareBy<Recording> { it.durationSec }
                    SortMode.NAME_AZ -> compareBy<Recording> { it.name.lowercase(Locale.ROOT) }
                    SortMode.NAME_ZA -> compareByDescending<Recording> { it.name.lowercase(Locale.ROOT) }
                }
            )
    }

    /**
     * Original interrupted-session discovery scans immediate child files for
     * any .csv suffix. Metadata.csv-only and source-CSV-only folders qualify;
     * a CSV found only inside a nested subdirectory does not.
     */
    internal fun isRecordingCandidate(dir: File): Boolean =
        dir.isDirectory && dir.listFiles()?.any { child ->
            child.isFile && child.name.endsWith(".csv", ignoreCase = true)
        } == true

    fun load(dir: File): Recording {
        val metadata = readMetadata(dir)
        val local = readLocalIndex(dir)
        val started = metadata["recording epoch time"]?.toLongOrNull()
            ?: parseStampUtc(dir.name)
            ?: dir.lastModified()
        val duration = local.optLong("durationSec", metadata["recording duration (s)"]?.toLongOrNull() ?: 0L)
        val tags = local.optJSONArray("tags").toStringSet()
        val sensorCount = when {
            local.has("sensorCount") -> local.optInt("sensorCount")
            !metadata["sensors"].isNullOrBlank() -> metadata["sensors"]!!.split('|').count { it.isNotBlank() }
            else -> countSensorCsvFiles(dir)
        }
        val displayName = local.optString("name").takeIf { it.isNotBlank() } ?: dir.name
        val size = dir.walkTopDown().filter { it.isFile }.sumOf { it.length() }
        val status = resolveRecordingStatus(
            storedStatus = local.optString("recordingStatus").takeIf { it.isNotBlank() },
            incompleteMarkerPresent = File(dir, "RECORDING_INCOMPLETE.txt").isFile,
            activeInThisProcess = RecordingState.running && RecordingState.folderName == dir.name,
        )
        return Recording(dir, displayName, started, duration, sensorCount, size, tags, status)
    }

    /** Persist rebuild-local lifecycle state without changing original Metadata.csv bytes. */
    fun setRecordingStatus(dir: File, status: RecordingStatus): Boolean =
        updateLocalIndex(dir) { json -> json.put("recordingStatus", status.storedValue) }

    /** Original Metadata.csv v3 fields as a map; legacy key/value files remain readable. */
    fun readMetadata(dir: File): Map<String, String> {
        val file = File(dir, "Metadata.csv")
        if (!file.isFile) return emptyMap()
        return try {
            val lines = file.readLines(Charsets.UTF_8)
            if (lines.size >= 2 && lines.first().trim() == METADATA_HEADER) {
                val keys = parseCsvLine(lines[0])
                val values = parseCsvLine(lines[1])
                keys.mapIndexedNotNull { index, key ->
                    values.getOrNull(index)?.let { key to it }
                }.toMap()
            } else {
                lines.mapNotNull { line ->
                    val index = line.indexOf(',')
                    if (index <= 0) null
                    else line.substring(0, index).trim() to line.substring(index + 1).trim()
                }.toMap()
            }
        } catch (_: Exception) {
            emptyMap()
        }
    }

    /** Rename without touching Metadata.csv; original metadata remains byte-stable. */
    fun rename(recording: Recording, newName: String): Boolean {
        val clean = newName.trim().replace(",", " ").replace("\n", " ").replace("\r", " ")
        if (clean.isEmpty() || clean == recording.name) return false
        return updateLocalIndex(recording.dir) { json -> json.put("name", clean) }
    }

    /** Replace a recording's local tag set. Duplicate and empty tags are discarded. */
    fun setTags(recording: Recording, tags: Collection<String>): Boolean {
        val clean = tags.map { it.trim() }
            .filter { it.isNotEmpty() }
            .distinct()
            .sorted()
        return updateLocalIndex(recording.dir) { json ->
            json.put("tags", JSONArray(clean))
        }
    }

    fun addTag(recording: Recording, tag: String): Boolean {
        val clean = tag.trim()
        if (clean.isEmpty()) return false
        return updateLocalIndex(recording.dir) { json ->
            val values = json.optJSONArray("tags").toStringSet().toMutableSet()
            values.add(clean)
            json.put("tags", JSONArray(values.sorted()))
        }
    }

    fun removeTag(recording: Recording, tag: String): Boolean =
        setTags(recording, recording.tags - tag)

    private fun updateLocalIndex(dir: File, update: (JSONObject) -> Unit): Boolean {
        return try {
            val file = File(dir, LOCAL_INDEX)
            val json = readLocalIndex(dir)
            update(json)
            file.writeText(json.toString(), Charsets.UTF_8)
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun readLocalIndex(dir: File): JSONObject {
        val file = File(dir, LOCAL_INDEX)
        return try {
            if (file.isFile) JSONObject(file.readText(Charsets.UTF_8)) else JSONObject()
        } catch (_: Exception) {
            JSONObject()
        }
    }

    private fun JSONArray?.toStringSet(): Set<String> {
        if (this == null) return emptySet()
        return buildSet {
            for (index in 0 until length()) {
                optString(index).takeIf { it.isNotBlank() }?.let(::add)
            }
        }
    }

    private fun countSensorCsvFiles(dir: File): Int =
        dir.walkTopDown().count { file ->
            file.isFile &&
                file.extension.equals("csv", ignoreCase = true) &&
                file.name !in setOf("Metadata.csv", "Manifest.csv", "Tags.csv", "Annotation.csv", "Rules.csv")
        }

    /** UTC folder stamp is the source of truth when older metadata lacks an epoch. */
    private fun parseStampUtc(name: String): Long? = try {
        java.text.SimpleDateFormat("yyyy-MM-dd_HH-mm-ss", Locale.US)
            .apply { isLenient = false; timeZone = java.util.TimeZone.getTimeZone("UTC") }
            .parse(name)?.time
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
        return recording.dir.walkTopDown().filter { it.isFile }
            .map { file -> "${file.relativeTo(recording.dir).invariantSeparatorsPath}: ${file.length()} B" }
            .toList()
    }

    private fun parseCsvLine(line: String): List<String> {
        val result = ArrayList<String>()
        val cell = StringBuilder()
        var quoted = false
        var index = 0
        while (index < line.length) {
            val ch = line[index]
            when {
                ch == '"' && quoted && index + 1 < line.length && line[index + 1] == '"' -> {
                    cell.append('"')
                    index++
                }
                ch == '"' -> quoted = !quoted
                ch == ',' && !quoted -> {
                    result += cell.toString()
                    cell.clear()
                }
                else -> cell.append(ch)
            }
            index++
        }
        result += cell.toString()
        return result
    }
}
