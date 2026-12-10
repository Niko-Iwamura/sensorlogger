package com.zcode.sensorlogger.core

/**
 * Root-interface recording channels: cellular / Wi-Fi / Bluetooth radio
 * parameters and thermal zones, sampled through `su` while a recording
 * runs. Each channel behaves like a sensor in the checklist and writes
 * its own CSV into the recording folder.
 *
 * The parsers target the dumpsys / sysfs formats of Android 5–12 (the
 * rebuild targets a rooted Android 8 phone) with lenient regexes that
 * leave a field empty rather than fail the whole row.
 */
object RootChannels {

    const val CELLULAR = "root_cellular"
    const val WIFI = "root_wifi"
    const val BLUETOOTH = "root_bluetooth"
    const val THERMAL = "root_thermal"

    fun defs(): List<SensorDef> = listOf(
        SensorDef(
            CELLULAR, "Cellular (su)", "CellularRadio.csv",
            listOf("rsrp_dbm", "asu", "network_type", "operator"),
            isRoot = true, group = SensorCatalog.GROUP_ROOT,
        ),
        SensorDef(
            WIFI, "Wi-Fi (su)", "WifiRadio.csv",
            listOf("link", "signal_dbm", "noise_dbm", "ssid"),
            isRoot = true, group = SensorCatalog.GROUP_ROOT,
        ),
        SensorDef(
            BLUETOOTH, "Bluetooth (su)", "BluetoothRadio.csv",
            listOf("enabled", "bonded", "state"),
            isRoot = true, group = SensorCatalog.GROUP_ROOT,
        ),
        SensorDef(
            THERMAL, "Thermal (su)", "Thermal.csv",
            listOf("cpu_temp_c", "battery_temp_c"),
            isRoot = true, group = SensorCatalog.GROUP_ROOT,
        ),
    )

    fun isRootKey(key: String): Boolean =
        key == CELLULAR || key == WIFI || key == BLUETOOTH || key == THERMAL

    /** One sample of a channel, in CSV column order, or null when nothing parsed. */
    fun sample(key: String): List<String>? = when (key) {
        CELLULAR -> sampleCellular()
        WIFI -> sampleWifi()
        BLUETOOTH -> sampleBluetooth()
        THERMAL -> sampleThermal()
        else -> null
    }

    /** The command a channel runs, shown in the View Sensor screen. */
    fun command(key: String): String = when (key) {
        CELLULAR -> "su -c dumpsys telephony.registry"
        WIFI -> "su -c cat /proc/net/wireless; wpa_cli status; iw dev wlan0 link"
        BLUETOOTH -> "su -c dumpsys bluetooth_manager"
        THERMAL -> "su -c cat /sys/class/thermal/thermal_zone*/{type,temp}"
        else -> ""
    }

    private fun run(cmd: String): String = Su.run(cmd, true, 4000).out

    // ---- cellular ----

    private fun sampleCellular(): List<String>? {
        val out = run("dumpsys telephony.registry")
        if (out.isBlank()) return null
        val rsrp = Regex("rsrp=(-?\\d+)").find(out)?.groupValues?.get(1) ?: ""
        val asu = Regex("SignalStrength:\\s*(\\d+)").find(out)?.groupValues?.get(1) ?: ""
        val net = Regex("mDataNetworkType=(\\d+)")
            .find(out)?.groupValues?.get(1)?.let(::networkName) ?: ""
        val op = Regex("mOperatorAlphaLong=([^,\\n\\r]*)")
            .find(out)?.groupValues?.get(1)?.trim() ?: ""
        if (rsrp.isEmpty() && asu.isEmpty() && net.isEmpty() && op.isEmpty()) return null
        return listOf(rsrp, asu, net, op)
    }

    private fun networkName(id: String): String = when (id.toIntOrNull()) {
        0 -> "NONE"
        1, 2, 4, 5, 6, 7, 8, 12 -> "2G"
        3, 9, 10, 11, 15 -> "3G"
        13, 14 -> "LTE"
        18 -> "DC-HSPAP"
        20 -> "LTE-CA"
        21 -> "NR"
        else -> id
    }

    // ---- wi-fi ----

    private fun sampleWifi(): List<String>? {
        val out = run(
            "cat /proc/net/wireless 2>/dev/null; echo ---; " +
                "wpa_cli status 2>/dev/null; echo ---; " +
                "iw dev wlan0 link 2>/dev/null"
        )
        if (out.isBlank()) return null
        var link = ""
        var dbm = ""
        var noise = ""
        // wlan0: 0000   70.  -30.  -256.  (rows may carry a leading space)
        for (line in out.lineSequence()) {
            val trimmed = line.trim()
            if (!trimmed.startsWith("wlan")) continue
            val parts = trimmed.split(Regex("\\s+"))
            if (parts.size >= 4) {
                link = parts[2].trimEnd('.')
                val level = parts[3].trimEnd('.').toDoubleOrNull()
                noise = parts.getOrNull(4)?.trimEnd('.') ?: ""
                dbm = when {
                    level == null -> ""
                    level > 0 -> String.format(java.util.Locale.US, "%.0f", level - 256)
                    else -> String.format(java.util.Locale.US, "%.0f", level)
                }
                break
            }
        }
        // \b avoids matching the bssid= line; [=:] covers iw's "SSID: name"
        val ssid = Regex("(?i)\\bssid[=:] ?(.+)")
            .find(out)?.groupValues?.get(1)?.trim()
            ?: ""
        if (link.isEmpty() && dbm.isEmpty() && ssid.isEmpty()) return null
        return listOf(link, dbm, noise, ssid)
    }

    // ---- bluetooth ----

    private val MAC = Regex("([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}")

    private fun sampleBluetooth(): List<String>? {
        val out = run("dumpsys bluetooth_manager")
        if (out.isBlank()) return null
        val enabled = when (Regex("enabled: (true|false)").find(out)?.groupValues?.get(1)) {
            "true" -> "1"
            "false" -> "0"
            else -> ""
        }
        val state = Regex("state: (\\d+)").find(out)?.groupValues?.get(1) ?: ""
        // Count the bonded devices: the block after "Bonded devices:"
        // ends at the first blank line.
        var bonded = 0
        val idx = out.indexOf("Bonded devices:")
        if (idx >= 0) {
            val section = out.substring(idx + "Bonded devices:".length)
                .lineSequence()
                .drop(1)                       // the header line's tail is empty
                .takeWhile { it.isNotBlank() }
                .joinToString("\n")
            bonded = MAC.findAll(section).count()
        }
        if (enabled.isEmpty() && state.isEmpty() && bonded == 0) return null
        return listOf(enabled, bonded.toString(), state)
    }

    // ---- thermal ----

    private fun sampleThermal(): List<String>? {
        val out = run(
            "cat /sys/class/thermal/thermal_zone*/type 2>/dev/null; echo ---; " +
                "cat /sys/class/thermal/thermal_zone*/temp 2>/dev/null"
        )
        if (out.isBlank()) return null
        val split = out.split("---")
        if (split.size < 2) return null
        val types = split[0].lineSequence().map { it.trim() }
            .filter { it.isNotEmpty() && it[0] != '=' }.toList()
        val temps = split[1].lineSequence().mapNotNull { it.trim().toDoubleOrNull() }.toList()
        var cpu: Double? = null
        var battery: Double? = null
        for (i in types.indices) {
            val t = temps.getOrNull(i) ?: continue
            val c = if (t > 1000) t / 1000.0 else t
            when {
                types[i].contains("battery", ignoreCase = true) ->
                    battery = battery?.coerceAtLeast(c) ?: c
                types[i].contains("cpu", ignoreCase = true) || types[i].contains("soc", ignoreCase = true) ->
                    cpu = cpu?.coerceAtLeast(c) ?: c
            }
        }
        if (cpu == null && battery == null) return null
        return listOf(
            cpu?.let { String.format(java.util.Locale.US, "%.1f", it) } ?: "",
            battery?.let { String.format(java.util.Locale.US, "%.1f", it) } ?: "",
        )
    }
}
