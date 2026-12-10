package com.zcode.sensorlogger.core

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
 * One per-sensor CSV writer, faithful to the original layout:
 * header `time,seconds_elapsed,<fields>`, Unix epoch nanoseconds in the
 * time column,
 * buffered appends with a periodic flush (the original flushes about
 * once a second).
 */
class RecordingWriter private constructor(
    val file: File,
    private val writer: BufferedWriter,
    private val startedAt: Long,
) : Closeable {

    @Volatile var rows: Long = 0
        private set

    /** Numeric row (hardware sensors, polled values). */
    fun write(values: List<Double>) = writeRow(values.map { fmt(it) })

    /** String row (root-interface channels, annotations). Thread-safe. */
    @Synchronized
    fun writeRow(values: List<String>) {
        val now = System.currentTimeMillis()
        val sb = StringBuilder(128)
        sb.append(epochNanos(now)).append(',')
            .append(String.format(Locale.US, "%.3f", (now - startedAt) / 1000.0))
        for (v in values) {
            sb.append(',').append(v)
        }
        sb.append('\n')
        try {
            writer.write(sb.toString())
            rows++
        } catch (_: IOException) {
        }
    }

    @Synchronized
    fun flush() {
        try {
            writer.flush()
        } catch (_: IOException) {
        }
    }

    @Synchronized
    override fun close() {
        flush()
        try {
            writer.close()
        } catch (_: IOException) {
        }
    }

    val bytes: Long get() = file.length()

    companion object {
        private val ISO = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
            timeZone = TimeZone.getTimeZone("UTC")
        }

        fun iso(millis: Long): String = synchronized(ISO) { ISO.format(Date(millis)) }

        /** Sensor Logger's exported `time` column is UTC epoch nanoseconds. */
        fun epochNanos(millis: Long): Long = millis * 1_000_000L

        private fun fmt(v: Double): String = when {
            v.isNaN() -> ""
            v == v.toLong().toDouble() && kotlin.math.abs(v) < 1e15 -> v.toLong().toString()
            else -> String.format(Locale.US, "%.6f", v).trimEnd('0').trimEnd('.')
        }

        fun create(dir: File, csvName: String, columns: List<String>, startedAt: Long): RecordingWriter {
            val f = File(dir, csvName)
            val w = BufferedWriter(OutputStreamWriter(FileOutputStream(f), Charsets.UTF_8), 1 shl 16)
            w.write("time,seconds_elapsed")
            for (c in columns) w.write(",$c")
            w.write("\n")
            return RecordingWriter(f, w, startedAt)
        }
    }
}
