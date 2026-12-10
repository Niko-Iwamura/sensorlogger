package com.zcode.sensorlogger.ui

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.TextView
import android.widget.Toast
import androidx.fragment.app.Fragment
import com.google.android.material.appbar.MaterialToolbar
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.Su
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicBoolean

/**
 * The Console screen (the original has a Console route too): the su
 * diagnostics of the root interface - cellular / Wi-Fi / Bluetooth
 * parameters and full system properties.
 */
class ConsoleFragment : Fragment() {

    private val executor = Executors.newSingleThreadExecutor()
    private val busy = AtomicBoolean(false)
    private val output = StringBuilder()
    private var rootState = -1

    private lateinit var status: TextView
    private lateinit var console: TextView

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?,
    ): View = inflater.inflate(R.layout.fragment_console, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<MaterialToolbar>(R.id.toolbar).apply {
            setNavigationIcon(R.drawable.ic_back)
            setNavigationOnClickListener {
                requireActivity().onBackPressedDispatcher.onBackPressed()
            }
        }
        status = view.findViewById(R.id.root_status)
        console = view.findViewById(R.id.root_console)

        executor.execute {
            rootState = Su.checkRoot(4000)
            val text = when (rootState) {
                Su.ROOT_GRANTED -> getString(R.string.root_granted_full)
                Su.ROOT_DENIED -> getString(R.string.root_denied_full)
                else -> getString(R.string.root_no_su_full)
            }
            appendOutput(text + "\n")
        }

        fun run(cmd: String) {
            if (!busy.compareAndSet(false, true)) return
            executor.execute {
                val result = Su.run(cmd, rootState != Su.ROOT_NO_SU, 15000)
                appendOutput("\n$ " + cmd.take(60) + "...\n" + result.out.trim() + "\n")
                busy.set(false)
            }
        }
        view.findViewById<Button>(R.id.btn_cellular).setOnClickListener { run(Su.cmdCellular()) }
        view.findViewById<Button>(R.id.btn_wifi).setOnClickListener { run(Su.cmdWifi()) }
        view.findViewById<Button>(R.id.btn_bt).setOnClickListener { run(Su.cmdBt()) }
        view.findViewById<Button>(R.id.btn_props).setOnClickListener { run(Su.cmdProps()) }

        view.findViewById<Button>(R.id.btn_copy).setOnClickListener {
            val cm = context?.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
            cm?.setPrimaryClip(ClipData.newPlainText("root-diagnostics", output))
            Toast.makeText(context, R.string.copied, Toast.LENGTH_SHORT).show()
        }
    }

    private fun appendOutput(text: String) {
        output.append(text)
        if (output.length > 400_000) output.delete(0, output.length - 400_000)
        if (!isAdded) return
        requireActivity().runOnUiThread {
            console.text = output.toString()
        }
    }

    override fun onDestroy() {
        executor.shutdownNow()
        super.onDestroy()
    }
}
