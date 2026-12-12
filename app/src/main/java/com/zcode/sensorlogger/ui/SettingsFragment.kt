package com.zcode.sensorlogger.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.chip.ChipGroup
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.SensorCatalog
import com.zcode.sensorlogger.core.SelectionStore
import com.zcode.sensorlogger.core.LocationCloakingMode

/** Separate gear destination matching the original's All Settings hierarchy. */
class SettingsFragment : Fragment() {
    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_settings, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<MaterialToolbar>(R.id.toolbar).apply {
            title = getString(R.string.all_settings)
            setNavigationIcon(R.drawable.ic_back)
            setNavigationOnClickListener { requireActivity().onBackPressedDispatcher.onBackPressed() }
        }
        val chips = view.findViewById<ChipGroup>(R.id.settings_rate_group)
        val choices = listOf(
            SensorCatalog.RATE_NORMAL to R.id.rate_normal,
            SensorCatalog.RATE_UI to R.id.rate_ui,
            SensorCatalog.RATE_GAME to R.id.rate_game,
            SensorCatalog.RATE_FASTEST to R.id.rate_fastest,
        )
        choices.forEach { (rate, id) ->
            chips.findViewById<com.google.android.material.chip.Chip>(id)
                .setOnCheckedChangeListener { _, checked -> if (checked) SelectionStore.setRate(requireContext(), rate) }
        }
        chips.check(choices.firstOrNull { it.first == SelectionStore.rate(requireContext()) }?.second ?: R.id.rate_normal)
        view.findViewById<View>(R.id.settings_recording_workflow).setOnClickListener {
            val keys = listOf("confirm_end" to true, "keep_awake" to false)
            val state = keys.map { SelectionStore.flag(requireContext(), it.first, it.second) }.toBooleanArray()
            MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.settings_recording_workflow)
                .setMultiChoiceItems(arrayOf("Confirm before ending", "Keep awake (Logger screen)"), state) { _, i, on ->
                    SelectionStore.setFlag(requireContext(), keys[i].first, on)
                }
                .setPositiveButton(android.R.string.ok, null).show()
        }
        val items = listOf(
            R.id.settings_rule_engine to R.string.settings_rule_engine,
            R.id.settings_data_streaming to R.string.settings_data_streaming,
            R.id.settings_location_cloaking to R.string.settings_location_cloaking,
            R.id.settings_sensor_configuration to R.string.settings_sensor_configuration,
            R.id.settings_standardisation to R.string.settings_standardisation,
            R.id.settings_sensor_zoo to R.string.settings_sensor_zoo,
            R.id.settings_timestamps to R.string.settings_timestamps,
            R.id.settings_sensor_sections to R.string.settings_sensor_sections,
            R.id.settings_annotations to R.string.settings_annotations,
            R.id.settings_device_settings to R.string.settings_device_settings,
            R.id.settings_language to R.string.language,
            R.id.settings_export to R.string.settings_export,
        )
        items.forEach { (id, title) ->
            view.findViewById<View>(id).setOnClickListener {
                if (id == R.id.settings_location_cloaking) {
                    showLocationCloakingDialog()
                } else {
                    MaterialAlertDialogBuilder(requireContext()).setTitle(title)
                        .setMessage(R.string.settings_not_implemented)
                        .setPositiveButton(android.R.string.ok, null).show()
                }
            }
        }
    }

    private fun showLocationCloakingDialog() {
        val modes = listOf(
            LocationCloakingMode.PRECISE,
            LocationCloakingMode.DEGREE_001,
            LocationCloakingMode.DEGREE_01,
            LocationCloakingMode.DROP,
        )
        val labels = arrayOf(
            getString(R.string.location_cloak_precise),
            getString(R.string.location_cloak_001),
            getString(R.string.location_cloak_01),
            getString(R.string.location_cloak_drop),
        )
        val current = SelectionStore.locationCloakingMode(requireContext())
        MaterialAlertDialogBuilder(requireContext())
            .setTitle(R.string.settings_location_cloaking)
            .setSingleChoiceItems(labels, modes.indexOf(current)) { dialog, which ->
                SelectionStore.setLocationCloakingMode(requireContext(), modes[which])
                dialog.dismiss()
            }
            .setNegativeButton(android.R.string.cancel, null)
            .show()
    }
}
