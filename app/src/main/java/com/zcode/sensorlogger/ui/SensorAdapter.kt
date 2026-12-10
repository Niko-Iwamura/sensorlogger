package com.zcode.sensorlogger.ui

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageButton
import android.widget.ImageView
import android.widget.TextView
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
        val name: TextView = v.findViewById(R.id.sensor_name)
        val value: TextView = v.findViewById(R.id.sensor_value)
        val warning: ImageView = v.findViewById(R.id.sensor_warning)
        val preview: ImageButton = v.findViewById(R.id.sensor_preview)
        val sw: MaterialSwitch = v.findViewById(R.id.sensor_switch)
    }
    override fun getItemViewType(position: Int) = if (rows[position] is Row.Header) 0 else 1
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecyclerView.ViewHolder {
        val inflater = LayoutInflater.from(parent.context)
        return if (viewType == 0) HeaderHolder(inflater.inflate(R.layout.item_section_header, parent, false))
        else SensorHolder(inflater.inflate(R.layout.item_sensor, parent, false))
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
                h.name.text = def.title
                val waiting = def.key in waitingKeys && live[def.key] == null
                h.value.text = live[def.key] ?: def.subtitle.ifBlank {
                    if (waiting) h.itemView.context.getString(R.string.waiting_for_data_subtitle)
                    else def.columns.joinToString(", ")
                }
                h.warning.visibility = if (def.warning || def.key in warningKeys) View.VISIBLE else View.GONE
                h.sw.visibility = if (def.selectable) View.VISIBLE else View.GONE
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
