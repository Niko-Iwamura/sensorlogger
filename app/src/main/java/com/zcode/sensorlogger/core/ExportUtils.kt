package com.zcode.sensorlogger.core

import android.content.Context
import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.io.FileOutputStream
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

/**
 * The two free-tier export formats of the original: a zipped folder of
 * per-sensor CSVs, and a single JSON document. Exports are cached in the
 * exports folder and reused, like the original's export cache.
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
                val header = lines[0].split(',')
                val arr = JSONArray()
                for (i in 1 until lines.size) {
                    val parts = lines[i].split(',')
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
            type = if (file.extension == "zip") "application/zip" else "application/json"
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        context.startActivity(Intent.createChooser(intent, file.name))
    }
}
