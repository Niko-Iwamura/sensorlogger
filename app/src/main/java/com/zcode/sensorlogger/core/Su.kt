package com.zcode.sensorlogger.core

import java.io.BufferedReader
import java.io.File
import java.io.InputStreamReader

/**
 * Minimal su/sh helper for the root interface. On rooted phones every
 * command runs through su; without root the same command runs via plain
 * sh so the user still sees the (usually permission-denied) output.
 * Used both by the recording channels (RootChannels) and the console.
 */
object Su {

    const val ROOT_NO_SU = 0
    const val ROOT_DENIED = 1
    const val ROOT_GRANTED = 2

    @Volatile
    private var suBinaryCache: Boolean? = null

    private val SU_PATHS = arrayOf(
        "/system/bin/su", "/system/xbin/su", "/sbin/su",
        "/vendor/bin/su", "/su/bin/su", "/magisk/.core/bin/su",
        "/system/sd/xbin/su",
    )

    class Result(val out: String, val exit: Int)

    fun run(cmd: String, tryRoot: Boolean, timeoutMs: Long): Result {
        if (tryRoot && hasSuBinary()) {
            val r = exec(arrayOf("su", "-c", cmd), timeoutMs)
            if (r != null && (r.exit == 0 || !r.out.contains("not found"))) return r
        }
        return exec(arrayOf("sh", "-c", cmd), timeoutMs)
            ?: Result("sh failed\n", -1)
    }

    private fun exec(cmdline: Array<String>, timeoutMs: Long): Result? = try {
        val p = ProcessBuilder(*cmdline).redirectErrorStream(true).start()
        val killer = Thread {
            try {
                Thread.sleep(timeoutMs)
                p.destroy()
            } catch (_: InterruptedException) {
            }
        }
        killer.isDaemon = true
        killer.start()
        val out = StringBuilder()
        BufferedReader(InputStreamReader(p.inputStream, "UTF-8")).use { r ->
            val buf = CharArray(8192)
            while (true) {
                val n = r.read(buf)
                if (n <= 0) break
                out.append(buf, 0, n)
                if (out.length > 512 * 1024) {
                    out.append("\n[output truncated]")
                    p.destroy()
                    break
                }
            }
        }
        val exit = try {
            p.waitFor()
        } finally {
            killer.interrupt()
        }
        Result(out.toString(), exit)
    } catch (t: Throwable) {
        Result("failed: $t\n", -1)
    }

    fun hasSuBinary(): Boolean {
        suBinaryCache?.let { return it }
        val found = SU_PATHS.any { File(it).exists() } || try {
            val p = ProcessBuilder("sh", "-c", "command -v su")
                .redirectErrorStream(true).start()
            val line = BufferedReader(InputStreamReader(p.inputStream, "UTF-8")).readLine()
            p.waitFor()
            !line.isNullOrBlank()
        } catch (_: Throwable) {
            false
        }
        suBinaryCache = found
        return found
    }

    fun checkRoot(timeoutMs: Long): Int {
        if (!hasSuBinary()) return ROOT_NO_SU
        val r = exec(arrayOf("su", "-c", "id"), timeoutMs)
        return if (r != null && r.exit == 0 && r.out.contains("uid=0")) ROOT_GRANTED else ROOT_DENIED
    }

    // Command sets, ported from the earlier prototype.

    fun cmdCellular(): String =
        "echo '=== getprop telephony/radio ===';" +
            "getprop | grep -iE 'gsm|ril|radio|telephony|sim' | head -60;" +
            "echo; echo '=== dumpsys telephony.registry ===';" +
            "dumpsys telephony.registry | head -60;" +
            "echo; echo '=== dumpsys phone ===';" +
            "dumpsys phone | head -30"

    fun cmdWifi(): String =
        "echo '=== getprop wifi/wlan/dhcp ===';" +
            "getprop | grep -iE 'wifi|wlan|dhcp' | head -40;" +
            "echo; echo '=== /proc/net/wireless ===';" +
            "cat /proc/net/wireless;" +
            "echo; echo '=== ip addr ===';" +
            "ip addr 2>/dev/null || ifconfig -a;" +
            "echo; echo '=== dumpsys wifi ===';" +
            "dumpsys wifi | head -70;" +
            "echo; echo '=== wpa_cli status ===';" +
            "wpa_cli status 2>/dev/null || echo 'wpa_cli not available'"

    fun cmdBt(): String =
        "echo '=== getprop bluetooth ===';" +
            "getprop | grep -iE 'bluetooth|bt\\.' | head -40;" +
            "echo; echo '=== dumpsys bluetooth_manager ===';" +
            "dumpsys bluetooth_manager 2>/dev/null | head -60;" +
            "echo; echo '=== dumpsys bluetooth ===';" +
            "dumpsys bluetooth 2>/dev/null | head -40;" +
            "echo; echo '=== bluetooth address ===';" +
            "settings get global bluetooth_address;" +
            "echo; echo '=== hcitool dev ===';" +
            "hcitool dev 2>/dev/null || echo 'hcitool not available'"

    fun cmdProps(): String = "getprop"
}
