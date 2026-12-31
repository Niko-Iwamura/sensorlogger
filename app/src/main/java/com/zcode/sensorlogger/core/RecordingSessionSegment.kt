package com.zcode.sensorlogger.core

import java.io.File

/**
 * One logical recording spanning zero or more output segments. The session ID is
 * stable for the entire Start/Stop lifetime; segment directories are separate
 * catalogue entries and must never be treated as the session identity.
 */
data class RecordingSession(
    val id: String,
    val startedAtEpochMillis: Long,
    val startedAtElapsedRealtimeNanos: Long,
    val checkpointPolicy: CheckpointPolicy = CheckpointPolicy(),
    val status: RecordingStatus = RecordingStatus.RECORDING,
    val activeSegmentId: String? = null,
    val segments: List<RecordingSegment> = emptyList(),
) {
    init {
        require(id.isNotBlank()) { "Session ID must not be blank" }
        require(startedAtElapsedRealtimeNanos >= 0L) { "Session monotonic start must not be negative" }
        require(segments.all { it.sessionId == id }) { "Every segment must belong to this session" }
        require(segments.map { it.id }.distinct().size == segments.size) { "Segment IDs must be unique within a session" }
        require(segments.map { it.canonicalDirectoryPath }.distinct().size == segments.size) {
            "Segment directories must be unique within a session"
        }
        require(segments.map { it.index }.distinct().size == segments.size) { "Segment indices must be unique within a session" }
        require(activeSegmentId == null || segments.any { it.id == activeSegmentId }) {
            "Active segment ID must reference a segment in this session"
        }
    }
}

/**
 * One output directory in a recording session. A segment remains independently
 * recoverable even when its finalization is incomplete or its end time is unknown.
 */
data class RecordingSegment(
    val id: String,
    val sessionId: String,
    val index: Int,
    val directory: File,
    val startedAtEpochMillis: Long,
    val startedAtElapsedRealtimeNanos: Long,
    val endedAtEpochMillis: Long? = null,
    val endedAtElapsedRealtimeNanos: Long? = null,
    val title: String? = null,
    val status: RecordingStatus = RecordingStatus.RECORDING,
    val fileNames: List<String> = emptyList(),
) {
    init {
        require(id.isNotBlank()) { "Segment ID must not be blank" }
        require(sessionId.isNotBlank()) { "Session ID must not be blank" }
        require(index > 0) { "Segment index must be one-based" }
        require(directory.path.isNotBlank()) { "Segment directory must not be blank" }
        require((endedAtEpochMillis == null) == (endedAtElapsedRealtimeNanos == null)) {
            "Segment end wall-clock and monotonic timestamps must be known together"
        }
        require(
            endedAtElapsedRealtimeNanos == null ||
                endedAtElapsedRealtimeNanos >= startedAtElapsedRealtimeNanos,
        ) { "Segment monotonic end must not precede its start" }
    }

    val canonicalDirectoryPath: String
        get() = try {
            directory.canonicalPath
        } catch (_: Exception) {
            directory.absolutePath
        }
}

enum class SegmentCommitResult {
    INSERTED,
    UPDATED,
    UNCHANGED,
}

/**
 * In-memory idempotency index for segment catalogue commits. Persistence remains
 * a repository concern; this index prevents duplicate IDs/paths during retries.
 */
class SegmentCatalogueIndex {
    private val segmentsById = LinkedHashMap<String, RecordingSegment>()
    private val idByCanonicalPath = HashMap<String, String>()

    @Synchronized
    fun commit(segment: RecordingSegment): SegmentCommitResult {
        val path = segment.canonicalDirectoryPath
        val existingById = segmentsById[segment.id]
        val existingIdForPath = idByCanonicalPath[path]

        require(existingById == null || existingById.canonicalDirectoryPath == path) {
            "Segment ID ${segment.id} is already bound to another directory"
        }
        require(existingIdForPath == null || existingIdForPath == segment.id) {
            "Segment directory $path is already bound to segment ID $existingIdForPath"
        }

        if (existingById == segment) return SegmentCommitResult.UNCHANGED

        segmentsById[segment.id] = segment
        idByCanonicalPath[path] = segment.id
        return if (existingById == null) SegmentCommitResult.INSERTED else SegmentCommitResult.UPDATED
    }

    @Synchronized
    fun find(segmentId: String): RecordingSegment? = segmentsById[segmentId]

    @Synchronized
    fun snapshot(): List<RecordingSegment> = segmentsById.values.toList()

    @Synchronized
    fun size(): Int = segmentsById.size
}
