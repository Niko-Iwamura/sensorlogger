package com.zcode.sensorlogger.core

import android.os.SystemClock
import java.io.BufferedWriter
import java.io.Closeable
import java.io.File
import java.io.FileOutputStream
import java.io.IOException
import java.io.OutputStreamWriter
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

/**
 * One per-sensor CSV writer. The time column is Unix epoch nanoseconds,
 * reconstructed from Android's monotonic measurement clock. The elapsed
 * column is measured from the instant Start Recording was tapped.
 */
class RecordingWriter internal constructor(
    val file: File,
    private val writer: BufferedWriter,
    private val startedElapsedNs: Long,
    private val epochOffsetNs: Long,
) : Closeable {

    @Volatile var rows: Long = 0
        private set

    /** First storage error; retained so the service can stop rather than silently lose rows. */
    @Volatile var ioFailure: IOException? = null
        private set

    @Volatile private var closed = false
    private var firstAcceptedRowFlushed = false
    private var pendingHeader: String? = null

    private fun rememberFailure(error: IOException) {
        if (ioFailure == null) ioFailure = error
    }

    /** Hardware sensor values; pass SensorEvent.timestamp to retain sample time. */
    fun write(
        values: List<Double>,
        measurementElapsedNs: Long = SystemClock.elapsedRealtimeNanos(),
    ) = writeRow(values.map { fmt(it) }, measurementElapsedNs)

    /** String rows for root channels and annotations. Thread-safe. */
    @Synchronized
    fun writeRow(
        values: List<String>,
        measurementElapsedNs: Long = SystemClock.elapsedRealtimeNanos(),
    ) {
        if (closed) {
            rememberFailure(IOException("Write attempted after writer close"))
            return
        }
        if (ioFailure != null) return
        val epochNs = measurementElapsedNs + epochOffsetNs
        val elapsedSeconds = (measurementElapsedNs - startedElapsedNs) / 1_000_000_000.0
        val sb = StringBuilder(128)
        sb.append(epochNs).append(',')
            .append(String.format(Locale.US, "%.9f", elapsedSeconds))
        for (value in values) {
            sb.append(',').append(csvCell(value))
        }
        sb.append('\n')
        try {
            pendingHeader?.let { writer.write(it); pendingHeader = null }
            writer.write(sb.toString())
            rows++
            if (!firstAcceptedRowFlushed) {
                // writeRow is called on the serialized recording-writer executor.
                // Flush the first accepted sample so the initial data row does not
                // remain only in BufferedWriter memory until the periodic flush.
                writer.flush()
                firstAcceptedRowFlushed = true
            }
        } catch (error: IOException) {
            rememberFailure(error)
        }
    }

    @Synchronized
    fun flush() {
        if (closed) return
        try {
            writer.flush()
        } catch (error: IOException) {
            rememberFailure(error)
        }
    }

    @Synchronized
    override fun close() {
        if (closed) return
        // Mark closed before touching the stream: concurrent/repeated callers
        // cannot write or manufacture a second "Stream closed" failure.
        closed = true
        try {
            writer.flush()
        } catch (error: IOException) {
            rememberFailure(error)
        }
        try {
            writer.close()
        } catch (error: IOException) {
            rememberFailure(error)
        }
    }

    val bytes: Long get() = file.length()

    companion object {
        private val ISO = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
            timeZone = TimeZone.getTimeZone("UTC")
        }

        fun iso(millis: Long): String = synchronized(ISO) { ISO.format(Date(millis)) }

        /** Useful for converting wall-clock milliseconds (for metadata/KML). */
        fun epochNanos(millis: Long): Long = millis * 1_000_000L

        private fun fmt(value: Double): String = when {
            value.isNaN() -> ""
            value == value.toLong().toDouble() && kotlin.math.abs(value) < 1e15 -> value.toLong().toString()
            else -> String.format(Locale.US, "%.9f", value).trimEnd('0').trimEnd('.')
        }

        /** CSV quoting keeps arbitrary text annotations and BLE values parseable. */
        private fun csvCell(value: String): String {
            if (value.none { it == ',' || it == '"' || it == '\n' || it == '\r' }) return value
            return "\"" + value.replace("\"", "\"\"") + "\""
        }

        fun create(
            dir: File,
            csvName: String,
            columns: List<String>,
            startedElapsedNs: Long,
            epochOffsetNs: Long,
            headerWithFirstRow: Boolean = false,
        ): RecordingWriter {
            val file = File(dir, csvName)
            val stream = BufferedWriter(
                OutputStreamWriter(FileOutputStream(file), Charsets.UTF_8),
                1 shl 16,
            )
            try {
                val header = "time,seconds_elapsed" + columns.joinToString("") { ",${csvCell(it)}" } + "\n"
                val result = RecordingWriter(file, stream, startedElapsedNs, epochOffsetNs)
                if (headerWithFirstRow) {
                    result.pendingHeader = header
                } else {
                    // Flush the header before the caller registers a source producer.
                    // This is startup I/O, not sensor-callback I/O.
                    stream.write(header)
                    stream.flush()
                }
                return result
            } catch (error: Throwable) {
                try {
                    stream.close()
                } catch (closeError: Throwable) {
                    error.addSuppressed(closeError)
                }
                throw error
            }
        }
    }
}
