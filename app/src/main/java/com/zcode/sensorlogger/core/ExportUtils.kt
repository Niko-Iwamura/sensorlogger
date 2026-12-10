package com.zcode.sensorlogger.core

import android.content.Context
import android.content.Intent
import android.database.sqlite.SQLiteDatabase
import android.net.Uri
import androidx.core.content.FileProvider
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.io.FileOutputStream
import java.util.Locale
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

/**
 * Export formats supported by the original: a zipped folder of per-sensor
 * CSVs, JSON, SQLite, and KML for recordings containing Location.csv.
 * Exports are cached in the exports folder and reused when still fresh.
 */
object ExportUtils {

    private fun cacheDir(context: Context): File {
        val d = File(context.getExternalFilesDir(null) ?: context.filesDir, "exports")
        d.mkdirs()
        return d
    }

    fun exportZip(context: Context, recording: Recording): File {
        val out = File(cacheDir(context), recording.name + ".zip")
        if (isFresh(out, recording)) return out
        ZipOutputStream(FileOutputStream(out)).use { zip ->
            recording.dir.listFiles()
                ?.filter { it.isFile && it.name.endsWith(".csv") }
                ?.sortedBy { it.name }
                ?.forEach { f ->
                    zip.putNextEntry(ZipEntry(f.name))
                    f.inputStream().use { it.copyTo(zip) }
                    zip.closeEntry()
                }
        }
        return out
    }

    fun exportJson(context: Context, recording: Recording): File {
        val out = File(cacheDir(context), recording.name + ".json")
        if (isFresh(out, recording)) return out
        val root = JSONObject()
        recording.dir.listFiles()
            ?.filter { it.isFile && it.name.endsWith(".csv") && it.name != "Metadata.csv" && it.name != "Tags.csv" && it.name != "Manifest.csv" }
            ?.sortedBy { it.name }
            ?.forEach { f ->
                val lines = f.readLines()
                if (lines.size < 2) return@forEach
                val header = parseCsvLine(lines[0])
                val arr = JSONArray()
                for (i in 1 until lines.size) {
                    val parts = parseCsvLine(lines[i])
                    if (parts.size < header.size) continue
                    val row = JSONObject()
                    for (j in header.indices) {
                        val raw = parts[j]
                        row.put(header[j], raw.toDoubleOrNull() ?: raw)
                    }
                    arr.put(row)
                }
                root.put(f.name.removeSuffix(".csv"), arr)
            }
        FileOutputStream(out).use { it.write(root.toString(2).toByteArray(Charsets.UTF_8)) }
        return out
    }

    fun exportSqlite(context: Context, recording: Recording): File {
        val out = File(cacheDir(context), recording.name + ".sqlite")
        if (isFresh(out, recording)) return out
        if (out.exists()) out.delete()
        val db = SQLiteDatabase.openOrCreateDatabase(out, null)
        try {
            db.execSQL("CREATE TABLE metadata (key TEXT PRIMARY KEY, value TEXT NOT NULL)")
            db.execSQL("CREATE TABLE records (sensor TEXT NOT NULL, time INTEGER, seconds_elapsed REAL, values_json TEXT NOT NULL)")
            val metadata = File(recording.dir, "Metadata.csv")
            if (metadata.isFile) {
                metadata.forEachLine { line ->
                    val idx = line.indexOf(',')
                    if (idx > 0) db.execSQL(
                        "INSERT OR REPLACE INTO metadata(key,value) VALUES(?,?)",
                        arrayOf(line.substring(0, idx), line.substring(idx + 1)),
                    )
                }
            }
            recording.dir.listFiles()
                ?.filter { it.isFile && it.name.endsWith(".csv") && it.name != "Metadata.csv" && it.name != "Manifest.csv" }
                ?.sortedBy { it.name }
                ?.forEach { file ->
                    val lines = file.readLines()
                    if (lines.isEmpty()) return@forEach
                    val header = parseCsvLine(lines.first())
                    for (line in lines.drop(1)) {
                        val values = parseCsvLine(line)
                        if (values.size < 2) continue
                        val payload = JSONObject()
                        header.drop(2).forEachIndexed { index, column ->
                            val value = values.getOrNull(index + 2).orEmpty()
                            val number = value.toDoubleOrNull()
                            if (number != null) payload.put(column, number) else payload.put(column, value)
                        }
                        db.execSQL(
                            "INSERT INTO records(sensor,time,seconds_elapsed,values_json) VALUES(?,?,?,?)",
                            arrayOf<Any?>(file.name.removeSuffix(".csv"), values[0].toLongOrNull(), values[1].toDoubleOrNull(), payload.toString()),
                        )
                    }
                }
        } finally {
            db.close()
        }
        return out
    }

    fun exportKml(context: Context, recording: Recording): File {
        val out = File(cacheDir(context), recording.name + ".kml")
        if (isFresh(out, recording)) return out
        val location = File(recording.dir, "Location.csv")
        val xml = StringBuilder("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n")
            .append("<kml xmlns=\"http://www.opengis.net/kml/2.2\"><Document>")
        if (location.isFile) {
            val lines = location.readLines()
            if (lines.isNotEmpty()) {
                val header = parseCsvLine(lines.first())
                val lat = header.indexOf("latitude")
                val lon = header.indexOf("longitude")
                val alt = header.indexOf("altitude")
                val time = header.indexOf("time")
                if (lat >= 0 && lon >= 0) lines.drop(1).forEach { line ->
                    val values = parseCsvLine(line)
                    val latitude = values.getOrNull(lat)?.toDoubleOrNull() ?: return@forEach
                    val longitude = values.getOrNull(lon)?.toDoubleOrNull() ?: return@forEach
                    val altitude = values.getOrNull(alt)?.toDoubleOrNull() ?: 0.0
                    xml.append("<Placemark><Point><altitudeMode>absolute</altitudeMode><coordinates>")
                        .append(String.format(Locale.US, "%.8f,%.8f,%.3f", longitude, latitude, altitude))
                        .append("</coordinates></Point>")
                    if (time >= 0) values.getOrNull(time)?.toLongOrNull()?.let {
                        xml.append("<TimeStamp><when>").append(RecordingWriter.iso(it / 1_000_000L)).append("</when></TimeStamp>")
                    }
                    xml.append("</Placemark>")
                }
            }
        }
        xml.append("</Document></kml>")
        out.writeText(xml.toString(), Charsets.UTF_8)
        return out
    }

    /** A recording can be finalized after its detail screen has been opened. */
    private fun isFresh(export: File, recording: Recording): Boolean {
        if (!export.isFile) return false
        val latestInput = recording.dir.listFiles()?.maxOfOrNull { it.lastModified() } ?: return false
        return export.lastModified() >= latestInput
    }

    /** Offer an exported file through the system share sheet. */
    fun share(context: Context, file: File) {
        val uri: Uri = FileProvider.getUriForFile(context, "com.zcode.sensorlogger.files", file)
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = when (file.extension.lowercase(Locale.US)) {
                "zip" -> "application/zip"
                "json" -> "application/json"
                "sqlite" -> "application/vnd.sqlite3"
                "kml" -> "application/vnd.google-earth.kml+xml"
                else -> "application/octet-stream"
            }
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        context.startActivity(Intent.createChooser(intent, file.name))
    }

    private fun parseCsvLine(line: String): List<String> {
        val result = ArrayList<String>()
        val cell = StringBuilder()
        var quoted = false
        var i = 0
        while (i < line.length) {
            val ch = line[i]
            when {
                ch == '"' && quoted && i + 1 < line.length && line[i + 1] == '"' -> { cell.append('"'); i++ }
                ch == '"' -> quoted = !quoted
                ch == ',' && !quoted -> { result += cell.toString(); cell.clear() }
                else -> cell.append(ch)
            }
            i++
        }
        result += cell.toString()
        return result
    }
}
