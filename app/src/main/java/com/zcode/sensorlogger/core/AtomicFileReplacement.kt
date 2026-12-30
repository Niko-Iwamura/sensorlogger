package com.zcode.sensorlogger.core

import android.system.Os
import java.io.File
import java.io.FileOutputStream
import java.io.IOException

/**
 * Replaces a file without exposing a partially-written destination.
 *
 * The temporary file is created beside the destination so rename stays on the
 * same filesystem. Its contents are flushed and synced before the atomic rename.
 * Android's POSIX rename replaces an existing destination atomically.
 */
internal object AtomicFileReplacement {

    fun write(
        destination: File,
        contents: String,
        writeAndSync: (File, String) -> Unit = ::writeAndSyncFile,
        replace: (File, File) -> Unit = ::renameAtomically,
        deleteTemporary: (File) -> Unit = ::deleteTemporaryFile,
    ) {
        val parent = destination.absoluteFile.parentFile
            ?: throw IOException("Destination has no parent directory: $destination")
        if (!parent.isDirectory) {
            throw IOException("Destination directory does not exist: $parent")
        }

        val temporary = File.createTempFile(destination.name + ".", ".tmp", parent)
        var replaced = false
        var failure: Throwable? = null
        try {
            writeAndSync(temporary, contents)
            replace(temporary, destination)
            replaced = true
        } catch (error: Throwable) {
            failure = error
            throw error
        } finally {
            if (!replaced && temporary.exists()) {
                try {
                    deleteTemporary(temporary)
                } catch (cleanupError: Throwable) {
                    if (failure != null) {
                        if (cleanupError !== failure) failure.addSuppressed(cleanupError)
                    } else {
                        throw cleanupError
                    }
                }
            }
        }
    }

    private fun writeAndSyncFile(file: File, contents: String) {
        FileOutputStream(file).use { output ->
            output.write(contents.toByteArray(Charsets.UTF_8))
            output.flush()
            output.fd.sync()
        }
    }

    private fun renameAtomically(source: File, destination: File) {
        Os.rename(source.absolutePath, destination.absolutePath)
    }

    private fun deleteTemporaryFile(file: File) {
        if (file.exists() && !file.delete()) {
            throw IOException("Could not remove temporary metadata file: $file")
        }
    }
}
