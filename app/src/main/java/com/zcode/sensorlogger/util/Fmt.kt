package com.zcode.sensorlogger.util

import java.util.Locale

object Fmt {
    fun bytes(b: Long): String = when {
        b >= 1 shl 30 -> String.format(Locale.US, "%.1f GB", b / 1073741824.0)
        b >= 1 shl 20 -> String.format(Locale.US, "%.1f MB", b / 1048576.0)
        b >= 1 shl 10 -> String.format(Locale.US, "%.1f KB", b / 1024.0)
        else -> "$b B"
    }

    fun duration(totalSec: Long): String {
        val h = totalSec / 3600
        val m = (totalSec % 3600) / 60
        val s = totalSec % 60
        return if (h > 0) String.format(Locale.US, "%dh %02dm", h, m)
        else String.format(Locale.US, "%02d:%02d", m, s)
    }
}
