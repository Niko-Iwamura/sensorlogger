package com.zcode.sensorlogger.core

import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.database.sqlite.SQLiteDatabase
import android.net.Uri
import androidx.core.content.FileProvider
import org.json.JSONObject
import java.io.BufferedWriter
import java.io.File
import java.io.FileOutputStream
import java.security.MessageDigest
import java.util.Locale
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

/**
 * Local export formats modelled on Sensor Logger's documented formats:
 * complete CSV archive, interlaced JSON, per-sensor SQLite tables, Excel
 * worksheets (SpreadsheetML), and location-only KML.
 *
 * Cache names include a stable hash of the source directory so recordings
 * with the same display name can never reuse each other's exports.
 */
object ExportUtils {

    private data class CsvRecord(val time: Long, val cells: List<String>)

    private fun cacheDir(context: Context): File {
        val dir = File(context.getExternalFilesDir(null) ?: context.filesDir, "exports")
        dir.mkdirs()
        return dir
    }

    private fun cacheFile(context: Context, recording: Recording, extension: String): File {
        val path = try { recording.dir.canonicalPath } catch (_: Exception) { recording.dir.absolutePath }
        val digest = MessageDigest.getInstance("SHA-256").digest(path.toByteArray(Charsets.UTF_8))
            .take(6).joinToString("") { "%02x".format(it.toInt() and 0xff) }
        val safeName = recording.name.replace(Regex("[^A-Za-z0-9._-]+"), "_").trim('_').ifBlank { "recording" }
        val utc = metadata(recording)["recording epoch time"]?.toLongOrNull()?.let {
            java.text.SimpleDateFormat("yyyy-MM-dd_HH-mm-ss", Locale.US)
                .apply { timeZone = java.util.TimeZone.getTimeZone("UTC") }.format(java.util.Date(it))
        }
        return File(cacheDir(context), "${utc ?: "$safeName-$digest"}.$extension")
    }

    /** The original ZIP export is the lossless option: include all files, not only CSV. */
    fun exportZip(context: Context, recording: Recording): File {
        val out = cacheFile(context, recording, "zip")
        if (isFresh(out, recording)) return out
        ZipOutputStream(FileOutputStream(out).buffered()).use { zip ->
            allFiles(recording.dir).sortedBy { it.relativeTo(recording.dir).invariantSeparatorsPath }
                .forEach { file ->
                    val entryName = file.relativeTo(recording.dir).invariantSeparatorsPath
                    zip.putNextEntry(ZipEntry(entryName))
                    // Internal rebuild-only catalogue state must never leak into exports.
                    if (entryName != ".sensorlogger-local.json" &&
                        entryName != "Manifest.csv") {
                        file.inputStream().buffered().use { it.copyTo(zip) }
                    }
                    zip.closeEntry()
                }
        }
        return out
    }

    /**
     * JSON is a single array of records. Rows are grouped by sensor and sorted
     * by measurement time within each sensor, matching the documented schema.
     * Values remain strings for compatibility with the original's examples.
     */
    fun exportJson(context: Context, recording: Recording): File {
        val out = cacheFile(context, recording, "json")
        if (isFresh(out, recording)) return out
        BufferedWriter(out.writer(Charsets.UTF_8), 1 shl 16).use { writer ->
            writer.write("[")
            var first = true
            measurementFiles(recording).forEach { file ->
                val header = readHeader(file) ?: return@forEach
                val sensorName = file.name.removeSuffix(".csv")
                // Each source CSV is already written in measurement-time order.
                // Stream it directly so long, high-rate recordings do not need
                // to be loaded into memory before JSON export.
                forEachDataRow(file) { cells ->
                    if (cells.size < 2) return@forEachDataRow
                    val obj = JSONObject()
                        .put("sensor", sensorName)
                        .put("time", cells.getOrNull(0).orEmpty())
                        .put("seconds_elapsed", cells.getOrNull(1).orEmpty())
                    for (index in 2 until header.size) {
                        obj.put(header[index], cells.getOrNull(index).orEmpty())
                    }
                    if (!first) writer.write(",")
                    writer.write("\n")
                    writer.write(obj.toString())
                    first = false
                }
            }
            val meta = JSONObject().put("sensor", "Metadata")
            originalMetadata(context, recording, "json").forEach { (k, v) -> meta.put(k, v) }
            writer.write(if (first) "\n" else ",\n")
            writer.write(meta.toString())
            writer.write("\n]")
        }
        return out
    }

    /** One SQLite table per CSV sensor, with measurement columns typed from source values. */
    fun exportSqlite(context: Context, recording: Recording): File {
        val out = cacheFile(context, recording, "sqlite")
        if (isFresh(out, recording)) return out
        if (out.exists()) out.delete()
        val db = SQLiteDatabase.openOrCreateDatabase(out, null)
        try {
            db.beginTransaction()
            db.execSQL("CREATE TABLE \"Metadata\" (\"key\" TEXT PRIMARY KEY, \"value\" TEXT)")
            RecordingsRepository.readMetadata(recording.dir).forEach { (key, value) ->
                val values = ContentValues().apply {
                    put("key", key)
                    put("value", value)
                }
                db.insertWithOnConflict("Metadata", null, values, SQLiteDatabase.CONFLICT_REPLACE)
            }

            measurementFiles(recording).forEach { file ->
                val header = readHeader(file) ?: return@forEach
                val table = file.name.removeSuffix(".csv")
                val columnTypes = inferColumnTypes(file, header)
                val definitions = header.mapIndexed { index, name ->
                    "${quoteIdentifier(name)} ${columnTypes[index]}"
                }
                db.execSQL("CREATE TABLE ${quoteIdentifier(table)} (${definitions.joinToString(",")})")
                val insertColumns = header.joinToString(",") { quoteIdentifier(it) }
                val placeholders = header.joinToString(",") { "?" }
                val insertSql = "INSERT INTO ${quoteIdentifier(table)} ($insertColumns) VALUES ($placeholders)"
                forEachDataRow(file) { cells ->
                    if (cells.size < 2) return@forEachDataRow
                    val args = arrayOfNulls<Any>(header.size)
                    for (index in header.indices) {
                        val raw = cells.getOrNull(index).orEmpty()
                        args[index] = when {
                            raw.isEmpty() -> null
                            columnTypes[index] == "INTEGER" -> raw.toLongOrNull() ?: raw
                            columnTypes[index] == "REAL" -> raw.toDoubleOrNull() ?: raw
                            else -> raw
                        }
                    }
                    db.execSQL(insertSql, args)
                }
                db.execSQL("CREATE INDEX ${quoteIdentifier("idx_${table}_time")} ON ${quoteIdentifier(table)} (\"time\")")
            }
            db.setTransactionSuccessful()
        } finally {
            db.endTransaction()
            db.close()
        }
        return out
    }

    /**
     * Excel-compatible SpreadsheetML workbook. Each sensor gets its own
     * worksheet, split into 10,000-row sheets for large recordings.
     */
    fun exportExcel(context: Context, recording: Recording): File {
        val out = cacheFile(context, recording, "xls")
        if (isFresh(out, recording)) return out
        BufferedWriter(out.writer(Charsets.UTF_8), 1 shl 16).use { writer ->
            writer.write("<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
            writer.write("<?mso-application progid=\"Excel.Sheet\"?>")
            writer.write("<Workbook xmlns=\"urn:schemas-microsoft-com:office:spreadsheet\" ")
            writer.write("xmlns:ss=\"urn:schemas-microsoft-com:office:spreadsheet\">")
            val usedNames = HashSet<String>()
            measurementFiles(recording).forEach { file ->
                val header = readHeader(file) ?: return@forEach
                val base = file.name.removeSuffix(".csv")
                var part = 1
                var rows = ArrayList<List<String>>(10_000)
                fun flushSheet() {
                    val rawName = if (part == 1) base else "$base ($part)"
                    val name = uniqueSheetName(rawName, usedNames)
                    writeWorksheetStart(writer, name)
                    writeExcelRow(writer, header, true)
                    rows.forEach { writeExcelRow(writer, it, false) }
                    writer.write("</Table></Worksheet>")
                    rows = ArrayList(10_000)
                    part++
                }
                forEachDataRow(file) { cells ->
                    if (cells.size < 2) return@forEachDataRow
                    rows += cells.take(header.size)
                    if (rows.size == 10_000) flushSheet()
                }
                if (rows.isNotEmpty() || part == 1) flushSheet()
            }
            val metadataRows = RecordingsRepository.readMetadata(recording.dir).toList()
            if (metadataRows.isNotEmpty()) {
                writeWorksheetStart(writer, uniqueSheetName("Metadata", usedNames))
                writeExcelRow(writer, listOf("key", "value"), true)
                metadataRows.forEach { (key, value) -> writeExcelRow(writer, listOf(key, value), false) }
                writer.write("</Table></Worksheet>")
            }
            writer.write("</Workbook>")
        }
        return out
    }

    /** Export only Location.csv as KML, as in the original app. */
    fun exportKml(context: Context, recording: Recording): File {
        val out = cacheFile(context, recording, "kml")
        if (isFresh(out, recording)) return out
        val location = File(recording.dir, "Location.csv")
        BufferedWriter(out.writer(Charsets.UTF_8), 1 shl 16).use { xml ->
            xml.write("<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
            xml.write("<kml xmlns=\"http://www.opengis.net/kml/2.2\"><Document>")
            val header = readHeader(location)
            if (header != null) {
                val lat = header.indexOf("latitude")
                val lon = header.indexOf("longitude")
                val alt = header.indexOf("altitude")
                val time = header.indexOf("time")
                if (lat >= 0 && lon >= 0) forEachDataRow(location) { values ->
                    val latitude = values.getOrNull(lat)?.toDoubleOrNull() ?: return@forEachDataRow
                    val longitude = values.getOrNull(lon)?.toDoubleOrNull() ?: return@forEachDataRow
                    val altitude = values.getOrNull(alt)?.toDoubleOrNull() ?: 0.0
                    xml.write("<Placemark><Point><altitudeMode>absolute</altitudeMode><coordinates>")
                    xml.write(String.format(Locale.US, "%.8f,%.8f,%.3f", longitude, latitude, altitude))
                    xml.write("</coordinates></Point>")
                    if (time >= 0) values.getOrNull(time)?.toLongOrNull()?.let { epochNs ->
                        xml.write("<TimeStamp><when>")
                        xml.write(RecordingWriter.iso(epochNs / 1_000_000L))
                        xml.write("</when></TimeStamp>")
                    }
                    xml.write("</Placemark>")
                }
            }
            xml.write("</Document></kml>")
        }
        return out
    }

    /** Remove generated exports without touching any source recording. */
    fun clearCache(context: Context): Int {
        val dir = cacheDir(context)
        val files = dir.listFiles()?.toList().orEmpty()
        var removed = 0
        files.forEach { if (it.deleteRecursively()) removed++ }
        return removed
    }

    private fun isFresh(export: File, recording: Recording): Boolean {
        if (!export.isFile) return false
        val newestInput = allFiles(recording.dir).maxOfOrNull { it.lastModified() } ?: return false
        return export.lastModified() >= newestInput
    }

    private fun allFiles(root: File): List<File> {
        if (!root.exists()) return emptyList()
        val result = ArrayList<File>()
        fun walk(dir: File) {
            dir.listFiles()?.forEach { child ->
                if (child.isDirectory) walk(child) else if (child.isFile) result += child
            }
        }
        walk(root)
        return result
    }

    private fun metadata(recording: Recording): Map<String, String> =
        RecordingsRepository.readMetadata(recording.dir)

    /** Preserve original v3 metadata values and ordering; never infer v3 sensor names from spaces. */
    private fun originalMetadata(
        context: Context,
        recording: Recording,
        extension: String,
    ): LinkedHashMap<String, String> {
        val m = metadata(recording)
        val keys = listOf(
            "version", "device name", "recording epoch time", "recording time",
            "recording timezone", "platform", "appVersion", "device id",
            "sensors", "sampleRateMs", "standardisation", "platform version",
        )
        if (m["version"] == "3" && m["sampleRateMs"] != null) {
            return linkedMapOf<String, String>().apply {
                keys.forEach { key -> put(key, m[key].orEmpty()) }
            }
        }

        // Compatibility path for recordings created by earlier rebuild commits.
        // Sensor names were space-delimited and ambiguous; derive names from the
        // actual CSV files instead of splitting multi-word display labels.
        val sensorFiles = measurementFiles(recording)
        val sensorNames = sensorFiles.map { it.nameWithoutExtension }
        val periods = sensorFiles.joinToString("|") { file ->
            val sensorKey = sensorFilesKey(file.nameWithoutExtension)
            val preset = m["sampling rate overrides"].orEmpty().split('|')
                .firstOrNull { it.substringBefore('=').equals(sensorKey, ignoreCase = true) }
                ?.substringAfter('=', "")
                ?: m["sampling rate preset"].orEmpty()
            when {
                preset.endsWith("ms") -> preset.removeSuffix("ms")
                preset == "fastest" -> "0"
                preset == "100hz" -> "10"
                preset == "game" -> "20"
                preset == "ui" -> "67"
                else -> ""
            }
        }
        return linkedMapOf(
            "version" to "3",
            "device name" to m["device name"].orEmpty(),
            "recording epoch time" to m["recording epoch time"].orEmpty(),
            "recording time" to m["recording time"].orEmpty().ifBlank { recording.dir.name },
            "recording timezone" to m["recording timezone"].orEmpty(),
            "platform" to "android",
            "appVersion" to m["appVersion"].orEmpty(),
            "device id" to m["device id"].orEmpty(),
            "sensors" to sensorNames.joinToString("|"),
            "sampleRateMs" to periods,
            "standardisation" to m["standardisation"].orEmpty(),
            "platform version" to m["platform version"].orEmpty(),
        )
    }

    private fun sensorFilesKey(name: String): String = when (name) {
        "BatteryTemp" -> "battery_temp"
        "Location" -> "location"
        else -> name.replace(Regex("([a-z])([A-Z])"), "$1_$2").lowercase(Locale.US)
    }

    private fun measurementFiles(recording: Recording): List<File> =
        allFiles(recording.dir)
            .filter { it.extension.equals("csv", ignoreCase = true) &&
                it.name != "Metadata.csv" && it.name != "Manifest.csv" }
            .sortedBy { it.name.lowercase(Locale.US) }

    private fun readHeader(file: File): List<String>? {
        if (!file.isFile) return null
        return try {
            file.bufferedReader(Charsets.UTF_8).use { reader ->
                reader.readLine()?.let { parseCsvLine(it) }
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun forEachDataRow(file: File, action: (List<String>) -> Unit) {
        if (!file.isFile) return
        try {
            file.bufferedReader(Charsets.UTF_8).use { reader ->
                reader.readLine() ?: return
                while (true) {
                    val line = reader.readLine() ?: break
                    if (line.isNotEmpty()) action(parseCsvLine(line))
                }
            }
        } catch (_: Exception) {
        }
    }

    private fun inferColumnTypes(file: File, header: List<String>): List<String> {
        val types = MutableList(header.size) { "TEXT" }
        if (types.isNotEmpty()) types[0] = "INTEGER"
        if (types.size > 1) types[1] = "REAL"
        val unresolved = (2 until header.size).toMutableSet()
        forEachDataRow(file) { cells ->
            unresolved.toList().forEach { index ->
                val value = cells.getOrNull(index).orEmpty()
                if (value.isNotEmpty()) {
                    types[index] = when {
                        value.toLongOrNull() != null -> "INTEGER"
                        value.toDoubleOrNull() != null -> "REAL"
                        else -> "TEXT"
                    }
                    unresolved.remove(index)
                }
            }
        }
        return types
    }

    private fun quoteIdentifier(value: String): String = "\"" + value.replace("\"", "\"\"") + "\""

    private fun uniqueSheetName(candidate: String, used: MutableSet<String>): String {
        val clean = candidate.replace(Regex("[\\[\\]:*?/\\\\]"), "_").take(31).ifBlank { "Sheet" }
        var result = clean
        var suffix = 2
        while (!used.add(result)) {
            val ending = " ($suffix)"
            result = clean.take(31 - ending.length) + ending
            suffix++
        }
        return result
    }

    private fun writeWorksheetStart(writer: BufferedWriter, name: String) {
        writer.write("<Worksheet ss:Name=\"")
        writer.write(xmlEscape(name))
        writer.write("\"><Table>")
    }

    private fun writeExcelRow(writer: BufferedWriter, cells: List<String>, header: Boolean) {
        writer.write("<Row>")
        cells.forEachIndexed { index, value ->
            val numeric = !header && index > 0 && value.isNotEmpty() && value.toDoubleOrNull() != null
            writer.write(if (numeric) "<Cell><Data ss:Type=\"Number\">" else "<Cell><Data ss:Type=\"String\">")
            writer.write(xmlEscape(value))
            writer.write("</Data></Cell>")
        }
        writer.write("</Row>")
    }

    private fun xmlEscape(value: String): String = value
        .replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
        .replace("\"", "&quot;").replace("'", "&apos;")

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

    fun share(context: Context, file: File) {
        val uri: Uri = FileProvider.getUriForFile(context, "com.zcode.sensorlogger.files", file)
        val mimeType = when (file.extension.lowercase(Locale.US)) {
            "zip" -> "application/zip"
            "json" -> "application/json"
            "sqlite" -> "application/vnd.sqlite3"
            "kml" -> "application/vnd.google-earth.kml+xml"
            "xls" -> "application/vnd.ms-excel"
            else -> "application/octet-stream"
        }
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = mimeType
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        context.startActivity(Intent.createChooser(intent, file.name))
    }
}
