package com.zcode.sensorlogger.ui

import android.content.res.ColorStateList
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageButton
import android.widget.ImageView
import android.widget.TextView
import androidx.core.content.ContextCompat
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.materialswitch.MaterialSwitch
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.SensorCatalog
import com.zcode.sensorlogger.core.SensorDef

/** Seven-section Logger list with separate warning, switch and preview controls. */
class SensorAdapter(
    sections: List<SensorCatalog.Section>,
    selected: Set<String>,
    private val onToggle: (key: String, on: Boolean) -> Unit,
    private val onOpen: (def: SensorDef) -> Unit,
) : RecyclerView.Adapter<RecyclerView.ViewHolder>() {
    private sealed interface Row {
        data class Header(val section: SensorCatalog.Section) : Row
        data class SensorRow(val def: SensorDef) : Row
    }
    private val rows: List<Row> = buildList {
        sections.forEach { section ->
            add(Row.Header(section))
            section.defs.forEach { add(Row.SensorRow(it)) }
        }
    }
    private var live: Map<String, String> = emptyMap()
    private var waitingKeys: Set<String> = emptySet()
    private var warningKeys: Set<String> = emptySet()
    private var selectedKeys: Set<String> = selected.toSet()

    fun setSelected(keys: Set<String>) {
        selectedKeys = keys.toSet()
        notifyDataSetChanged()
    }

    fun setWarnings(keys: Set<String>) {
        warningKeys = keys
        notifyDataSetChanged()
    }

    fun setLive(values: Map<String, String>, waiting: Set<String>) {
        live = values
        waitingKeys = waiting
        notifyDataSetChanged()
    }
    class HeaderHolder(v: View) : RecyclerView.ViewHolder(v) {
        val title: TextView = v.findViewById(R.id.section_title)
        val subtitle: TextView = v.findViewById(R.id.section_subtitle)
    }
    class SensorHolder(v: View) : RecyclerView.ViewHolder(v) {
        val icon: ImageView = v.findViewById(R.id.sensor_icon)
        val name: TextView = v.findViewById(R.id.sensor_name)
        val value: TextView = v.findViewById(R.id.sensor_value)
        val warning: ImageView = v.findViewById(R.id.sensor_warning)
        val preview: ImageButton = v.findViewById(R.id.sensor_preview)
        val reset: ImageButton = v.findViewById(R.id.sensor_reset)
        val sw: MaterialSwitch = v.findViewById(R.id.sensor_switch)
    }
    override fun getItemViewType(position: Int) = if (rows[position] is Row.Header) 0 else 1
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecyclerView.ViewHolder {
        val inflater = LayoutInflater.from(parent.context)
        return if (viewType == 0) HeaderHolder(inflater.inflate(R.layout.item_section_header, parent, false))
        else SensorHolder(inflater.inflate(R.layout.item_sensor, parent, false))
    }
    private fun iconFor(def: SensorDef): Int = when {
        def.isRoot -> R.drawable.ic_terminal
        def.key.contains("location") -> R.drawable.ic_globe
        def.key.contains("bluetooth") -> R.drawable.ic_share
        def.key.contains("battery") -> R.drawable.ic_root_key
        def.key == "brightness" || def.key == "light" -> R.drawable.ic_palette
        def.key == "camera" -> R.drawable.ic_info
        def.key.contains("microphone") || def.key.contains("heart") ||
            def.key.contains("activity") || def.key.contains("wrist") -> R.drawable.ic_health
        def.key == "network" || def.key == "wifi" -> R.drawable.ic_web
        else -> R.drawable.ic_tab_logger
    }

    override fun getItemCount() = rows.size
    override fun onBindViewHolder(holder: RecyclerView.ViewHolder, position: Int) {
        when (val row = rows[position]) {
            is Row.Header -> {
                val h = holder as HeaderHolder
                h.title.text = h.itemView.context.getString(row.section.titleRes)
                h.subtitle.text = h.itemView.context.getString(row.section.subtitleRes)
            }
            is Row.SensorRow -> {
                val h = holder as SensorHolder
                val def = row.def
                h.icon.setImageResource(iconFor(def))
                h.icon.imageTintList = ColorStateList.valueOf(
                    ContextCompat.getColor(h.itemView.context, R.color.accent)
                )
                h.name.text = def.title
                val waiting = def.key in waitingKeys && live[def.key] == null
                h.value.text = live[def.key] ?: def.subtitle.ifBlank {
                    if (waiting) h.itemView.context.getString(R.string.waiting_for_data_subtitle)
                    else def.columns.joinToString(", ")
                }
                h.warning.visibility = if (def.warning || def.key in warningKeys) View.VISIBLE else View.GONE
                h.sw.visibility = if (def.selectable) View.VISIBLE else View.GONE
                h.reset.visibility = if (def.key == "orientation" && com.zcode.sensorlogger.core.RecordingState.running && def.key in selectedKeys) View.VISIBLE else View.GONE
                h.reset.setOnClickListener { button ->
                    val context = button.context
                    com.google.android.material.dialog.MaterialAlertDialogBuilder(context)
                        .setTitle("Set Zero")
                        .setMessage("Zero the orientation angles until the end of this recording? Other sensors and earlier readings are not changed.")
                        .setPositiveButton("Set Zero") { _, _ ->
                            context.startService(
                                android.content.Intent(context, com.zcode.sensorlogger.core.RecordingService::class.java)
                                    .setAction(com.zcode.sensorlogger.core.RecordingService.ACTION_RESET_ORIENTATION),
                            )
                        }
                        .setNegativeButton(android.R.string.cancel, null)
                        .show()
                }
                h.sw.setOnCheckedChangeListener(null)
                h.sw.isChecked = def.key in selectedKeys
                h.sw.setOnCheckedChangeListener { _, checked -> if (def.selectable) onToggle(def.key, checked) }
                h.preview.contentDescription = h.itemView.context.getString(R.string.view_sensor_action, def.title)
                h.preview.setOnClickListener { onOpen(def) }
                h.itemView.setOnClickListener { onOpen(def) }
            }
        }
    }
}
