package com.zcode.sensorlogger.ui

import android.os.Bundle
import android.text.InputType
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import android.widget.TextView
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.button.MaterialButton
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.snackbar.Snackbar
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.ExportUtils
import com.zcode.sensorlogger.core.Recording
import com.zcode.sensorlogger.core.RecordingStatus
import com.zcode.sensorlogger.core.RecordingsRepository
import com.zcode.sensorlogger.util.Fmt
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

/**
 * The Details screen of a recording: manifest, Rename, Delete, and local
 * exports in the original's ZIP, JSON and SQLite families.
 */
class RecordingDetailFragment : Fragment() {

    private var recording: Recording? = null
    private lateinit var filesText: TextView
    private lateinit var statsText: TextView
    private lateinit var list: RecyclerView

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?,
    ): View = inflater.inflate(R.layout.fragment_recording_detail, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        val path = requireArguments().getString(ARG_PATH) ?: run {
            requireActivity().onBackPressedDispatcher.onBackPressed()
            return
        }
        recording = RecordingsRepository.load(File(path))
        val rec = recording ?: return

        view.findViewById<MaterialToolbar>(R.id.toolbar).apply {
            title = rec.name
            setNavigationIcon(R.drawable.ic_back)
            setNavigationOnClickListener {
                requireActivity().onBackPressedDispatcher.onBackPressed()
            }
            inflateMenu(R.menu.menu_recording_detail)
            setOnMenuItemClickListener { item ->
                when (item.itemId) {
                    R.id.action_rename -> confirmRename()
                    R.id.action_tags -> manageTags()
                    R.id.action_delete -> confirmDelete()
                }
                true
            }
        }
        filesText = view.findViewById(R.id.file_count)
        statsText = view.findViewById(R.id.recording_stats)
        list = view.findViewById(R.id.file_list)

        view.findViewById<MaterialButton>(R.id.export_recording)
            .setOnClickListener { showExportOptions() }

        reload(rec)
    }

    private fun reload(rec: Recording) {
        val files = RecordingsRepository.manifestLines(rec)
        filesText.text = getString(R.string.file_count, files.size)
        statsText.text = buildString {
            append(Fmt.duration(rec.durationSec))
            append(" · ")
            append(resources.getQuantityString(R.plurals.sensors_count, rec.sensorsCount, rec.sensorsCount))
            append(" · ")
            append(Fmt.bytes(rec.sizeBytes))
            append(" · ")
            append(getString(when (rec.status) {
                RecordingStatus.RECORDING -> R.string.recording_status_recording
                RecordingStatus.COMPLETED -> R.string.recording_status_completed
                RecordingStatus.INCOMPLETE -> R.string.recording_status_incomplete
                RecordingStatus.UNVERIFIED -> R.string.recording_status_unverified
            }))
        }
        list.layoutManager = LinearLayoutManager(context)
        list.adapter = FileAdapter(files)
    }

    private fun showExportOptions() {
        val labels = arrayOf(
            getString(R.string.export_zip),
            getString(R.string.export_json),
            getString(R.string.export_sqlite),
        )
        MaterialAlertDialogBuilder(requireContext())
            .setTitle(R.string.export_recording)
            .setItems(labels) { _, which ->
                when (which) {
                    0 -> export { context, rec -> ExportUtils.exportZip(context, rec) }
                    1 -> export { context, rec -> ExportUtils.exportJson(context, rec) }
                    2 -> export { context, rec -> ExportUtils.exportSqlite(context, rec) }
                }
            }
            .show()
    }

    private fun export(maker: (android.content.Context, Recording) -> File) {
        val rec = recording ?: return
        val context = requireContext()
        Snackbar.make(requireView(), R.string.exporting, Snackbar.LENGTH_SHORT).show()
        lifecycleScope.launch {
            val file = withContext(Dispatchers.IO) { maker(context.applicationContext, rec) }
            ExportUtils.share(context, file)
        }
    }

    private fun manageTags() {
        val rec = recording ?: return
        val input = EditText(requireContext()).apply {
            setText(rec.tags.sorted().joinToString(", "))
            hint = getString(R.string.tags_comma_separated)
            inputType = InputType.TYPE_CLASS_TEXT
            setSingleLine()
        }
        MaterialAlertDialogBuilder(requireContext())
            .setTitle(R.string.recording_tags)
            .setMessage(R.string.recording_tags_hint)
            .setView(input)
            .setPositiveButton(android.R.string.ok) { _, _ ->
                val tags = input.text.toString().split(',')
                if (RecordingsRepository.setTags(rec, tags)) {
                    recording = RecordingsRepository.load(rec.dir)
                    Toast.makeText(context, R.string.tags_saved, Toast.LENGTH_SHORT).show()
                    recording?.let(::reload)
                } else {
                    Toast.makeText(context, R.string.tags_save_failed, Toast.LENGTH_LONG).show()
                }
            }
            .setNegativeButton(android.R.string.cancel, null)
            .show()
    }

    private fun confirmRename() {
        val rec = recording ?: return
        val input = EditText(requireContext()).apply {
            setText(rec.name)
            inputType = InputType.TYPE_CLASS_TEXT
            setSingleLine()
        }
        MaterialAlertDialogBuilder(requireContext())
            .setTitle(R.string.rename_recording)
            .setView(input)
            .setPositiveButton(R.string.rename_recording) { _, _ ->
                val name = input.text.toString()
                if (name.isNotBlank() && RecordingsRepository.rename(rec, name)) {
                    recording = RecordingsRepository.load(rec.dir)
                    view?.findViewById<MaterialToolbar>(R.id.toolbar)?.title = name
                    Toast.makeText(context, R.string.done, Toast.LENGTH_SHORT).show()
                }
            }
            .setNegativeButton(android.R.string.cancel, null)
            .show()
    }

    private fun confirmDelete() {
        val rec = recording ?: return
        MaterialAlertDialogBuilder(requireContext())
            .setTitle(R.string.confirm_deletion)
            .setMessage(getString(R.string.delete_confirmation, 1))
            .setPositiveButton(R.string.delete) { _, _ ->
                lifecycleScope.launch {
                    withContext(Dispatchers.IO) { RecordingsRepository.delete(rec) }
                    requireActivity().onBackPressedDispatcher.onBackPressed()
                }
            }
            .setNegativeButton(android.R.string.cancel, null)
            .show()
    }

    class FileAdapter(private val files: List<String>) :
        RecyclerView.Adapter<FileAdapter.Holder>() {

        class Holder(v: View) : RecyclerView.ViewHolder(v) {
            val text: TextView = v.findViewById(android.R.id.text1)
        }

        override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): Holder =
            Holder(
                LayoutInflater.from(parent.context).inflate(R.layout.item_file, parent, false)
            )

        override fun getItemCount(): Int = files.size

        override fun onBindViewHolder(holder: Holder, position: Int) {
            holder.text.text = files[position]
        }
    }

    companion object {
        private const val ARG_PATH = "path"
        fun newInstance(dirPath: String): RecordingDetailFragment =
            RecordingDetailFragment().apply {
                arguments = Bundle().apply { putString(ARG_PATH, dirPath) }
            }
    }
}
