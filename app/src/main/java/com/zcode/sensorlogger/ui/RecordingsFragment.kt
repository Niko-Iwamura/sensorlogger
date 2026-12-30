package com.zcode.sensorlogger.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.CheckBox
import android.widget.ImageButton
import android.widget.TextView
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.snackbar.Snackbar
import com.zcode.sensorlogger.MainActivity
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.ExportUtils
import com.zcode.sensorlogger.core.Recording
import com.zcode.sensorlogger.core.RecordingStatus
import com.zcode.sensorlogger.core.RecordingsRepository
import com.zcode.sensorlogger.core.SortMode
import com.zcode.sensorlogger.util.Fmt
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Recording folders with Select / Cloud / WiFi / Sort toolbar actions and the count footer. */
class RecordingsFragment : Fragment() {
    private var sortMode = SortMode.NEWEST
    private var tagFilter: String? = null
    private val selected = HashSet<String>()
    private var selecting = false
    private lateinit var adapter: RecordingsAdapter
    private lateinit var list: RecyclerView
    private lateinit var emptyView: View
    private lateinit var cabBar: View
    private lateinit var cabCount: TextView
    private lateinit var footer: TextView
    private lateinit var clearCache: TextView

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_recordings, container, false)
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        list = view.findViewById(R.id.recordings_list)
        emptyView = view.findViewById(R.id.empty_view)
        cabBar = view.findViewById(R.id.cab_bar)
        cabCount = view.findViewById(R.id.cab_count)
        footer = view.findViewById(R.id.footer)
        clearCache = view.findViewById(R.id.clear_cache)
        adapter = RecordingsAdapter(
            onClick = { onRecordingClicked(it) },
            onLongClick = { enterSelection(it) },
            isChecked = { selected.contains(it.dir.absolutePath) },
            selectionMode = { selecting || selected.isNotEmpty() },
        )
        list.layoutManager = LinearLayoutManager(context)
        list.adapter = adapter
        val toolbar = view.findViewById<MaterialToolbar>(R.id.toolbar)
        toolbar.inflateMenu(R.menu.menu_sort)
        toolbar.setOnMenuItemClickListener { item ->
            when (item.itemId) {
                R.id.action_select -> {
                    selecting = !selecting
                    if (!selecting) selected.clear()
                    updateSelectionUi()
                }
                R.id.action_cloud -> info(R.string.cloud_title, R.string.cloud_not_available)
                R.id.action_wifi -> info(R.string.wifi_title, R.string.wifi_not_available)
                R.id.action_filter_tags -> showTagFilter()
                R.id.sort_newest -> sort(SortMode.NEWEST)
                R.id.sort_oldest -> sort(SortMode.OLDEST)
                R.id.sort_longest -> sort(SortMode.LONGEST)
                R.id.sort_shortest -> sort(SortMode.SHORTEST)
                R.id.sort_name_az -> sort(SortMode.NAME_AZ)
                R.id.sort_name_za -> sort(SortMode.NAME_ZA)
            }
            true
        }
        view.findViewById<ImageButton>(R.id.cab_export).setOnClickListener { exportSelected() }
        view.findViewById<ImageButton>(R.id.cab_delete).setOnClickListener { deleteSelected() }
        clearCache.setOnClickListener { clearExportCache() }
        reload()
    }
    override fun onResume() { super.onResume(); reload() }
    private fun sort(mode: SortMode) { sortMode = mode; reload() }

    private fun showTagFilter() {
        val tags = RecordingsRepository.list(requireContext())
            .flatMap { it.tags }
            .distinct()
            .sorted()
        val labels = listOf(getString(R.string.all_recordings)) + tags
        val selectedIndex = tagFilter?.let { tags.indexOf(it) + 1 }?.takeIf { it > 0 } ?: 0
        MaterialAlertDialogBuilder(requireContext())
            .setTitle(R.string.filter_by_tag)
            .setSingleChoiceItems(labels.toTypedArray(), selectedIndex) { dialog, which ->
                tagFilter = if (which == 0) null else tags[which - 1]
                dialog.dismiss()
                reload()
            }
            .setNegativeButton(android.R.string.cancel, null)
            .show()
    }
    private fun reload() {
        val items = RecordingsRepository.list(requireContext(), sortMode, tagFilter)
        adapter.submit(items)
        emptyView.visibility = if (items.isEmpty()) View.VISIBLE else View.GONE
        list.visibility = if (items.isEmpty()) View.GONE else View.VISIBLE
        footer.visibility = if (items.isEmpty()) View.GONE else View.VISIBLE
        clearCache.visibility = View.VISIBLE
        footer.text = if (items.size == 1) getString(R.string.showing_one)
            else getString(R.string.showing_count, items.size, items.size)
        if (selected.isNotEmpty() && items.none { selected.contains(it.dir.absolutePath) }) {
            selected.clear()
            selecting = false
        }
        updateSelectionUi()
    }
    private fun updateSelectionUi() {
        cabBar.visibility = if (selecting || selected.isNotEmpty()) View.VISIBLE else View.GONE
        cabCount.text = getString(R.string.n_selected, selected.size)
        adapter.submit(adapter.items.toList())
        view?.findViewById<MaterialToolbar>(R.id.toolbar)?.menu?.findItem(R.id.action_select)?.title =
            getString(if (selecting) R.string.cancel else R.string.select)
    }
    private fun onRecordingClicked(recording: Recording) {
        if (selecting || selected.isNotEmpty()) { toggleSelection(recording); return }
        (activity as? MainActivity)?.push(RecordingDetailFragment.newInstance(recording.dir.absolutePath), "recording_detail")
    }
    private fun enterSelection(recording: Recording) { selecting = true; toggleSelection(recording) }
    private fun toggleSelection(recording: Recording) {
        val key = recording.dir.absolutePath
        if (!selected.remove(key)) selected.add(key)
        updateSelectionUi()
    }
    private fun allSelected() = adapter.items.filter { selected.contains(it.dir.absolutePath) }
    private fun exportSelected() {
        val chosen = allSelected()
        if (chosen.isEmpty()) return
        Snackbar.make(requireView(), R.string.exporting, Snackbar.LENGTH_SHORT).show()
        val context = requireContext()
        lifecycleScope.launch {
            val files = withContext(Dispatchers.IO) {
                chosen.map { ExportUtils.exportZip(context.applicationContext, it) }
            }
            files.forEach { ExportUtils.share(context, it) }
        }
    }
    private fun deleteSelected() {
        val chosen = allSelected()
        if (chosen.isEmpty()) return
        MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.confirm_deletion)
            .setMessage(getString(R.string.delete_confirmation, chosen.size))
            .setPositiveButton(R.string.delete) { _, _ ->
                lifecycleScope.launch {
                    withContext(Dispatchers.IO) { chosen.forEach { RecordingsRepository.delete(it) } }
                    Toast.makeText(context, R.string.done, Toast.LENGTH_SHORT).show()
                    selected.clear(); selecting = false; reload()
                }
            }.setNegativeButton(android.R.string.cancel, null).show()
    }
    private fun clearExportCache() {
        val context = requireContext()
        val rootView = requireView()
        lifecycleScope.launch {
            val removed = withContext(Dispatchers.IO) { ExportUtils.clearCache(context.applicationContext) }
            Snackbar.make(rootView, getString(R.string.cache_cleared, removed), Snackbar.LENGTH_LONG).show()
        }
    }

    private fun info(title: Int, message: Int) =
        MaterialAlertDialogBuilder(requireContext()).setTitle(title).setMessage(message)
            .setPositiveButton(android.R.string.ok, null).show()
}

class RecordingsAdapter(
    private val onClick: (Recording) -> Unit,
    private val onLongClick: (Recording) -> Unit,
    private val isChecked: (Recording) -> Boolean,
    private val selectionMode: () -> Boolean,
) : RecyclerView.Adapter<RecordingsAdapter.Holder>() {
    var items: List<Recording> = emptyList()
        private set
    fun submit(newItems: List<Recording>) { items = newItems; notifyDataSetChanged() }
    class Holder(v: View) : RecyclerView.ViewHolder(v) {
        val name: TextView = v.findViewById(R.id.recording_name)
        val time: TextView = v.findViewById(R.id.recording_time)
        val meta: TextView = v.findViewById(R.id.recording_meta)
        val check: CheckBox = v.findViewById(R.id.recording_check)
    }
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int) =
        Holder(LayoutInflater.from(parent.context).inflate(R.layout.item_recording, parent, false))
    override fun getItemCount() = items.size
    private fun statusLabel(status: RecordingStatus): Int = when (status) {
        RecordingStatus.RECORDING -> R.string.recording_status_recording
        RecordingStatus.COMPLETED -> R.string.recording_status_completed
        RecordingStatus.INCOMPLETE -> R.string.recording_status_incomplete
        RecordingStatus.UNVERIFIED -> R.string.recording_status_unverified
    }

    override fun onBindViewHolder(holder: Holder, position: Int) {
        val rec = items[position]
        val ctx = holder.itemView.context
        holder.name.text = rec.name
        holder.time.text = SimpleDateFormat("HH:mm · yyyy-MM-dd", Locale.getDefault()).format(Date(rec.startedAt))
        holder.meta.text = buildString {
            append(Fmt.duration(rec.durationSec)); append(" · ")
            append(ctx.resources.getQuantityString(R.plurals.sensors_count, rec.sensorsCount, rec.sensorsCount))
            append(" · "); append(Fmt.bytes(rec.sizeBytes))
            append(" · "); append(ctx.getString(statusLabel(rec.status)))
        }
        val choosing = selectionMode()
        holder.check.visibility = if (choosing) View.VISIBLE else View.GONE
        holder.check.isChecked = isChecked(rec)
        holder.itemView.setOnClickListener { onClick(rec) }
        holder.itemView.setOnLongClickListener { onLongClick(rec); true }
    }
}
