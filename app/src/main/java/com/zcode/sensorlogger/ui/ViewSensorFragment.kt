package com.zcode.sensorlogger.ui

import android.content.Intent
import android.content.IntentFilter
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.location.LocationManager
import android.os.BatteryManager
import android.os.Bundle
import android.provider.Settings
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageButton
import android.widget.TextView
import androidx.fragment.app.Fragment
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.materialswitch.MaterialSwitch
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.zcode.sensorlogger.MainActivity
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.RootChannels
import com.zcode.sensorlogger.core.SensorCatalog
import com.zcode.sensorlogger.core.SensorDef
import com.zcode.sensorlogger.core.Su
import com.zcode.sensorlogger.core.SelectionStore
import java.util.Locale
import java.util.concurrent.Executors

/** Chart-first sensor detail page with notes, setting shortcuts and units. */
class ViewSensorFragment : Fragment(), SensorEventListener {
    private lateinit var def: SensorDef
    private lateinit var chart: SensorChartView
    private lateinit var readings: TextView
    private lateinit var status: TextView
    private lateinit var sw: MaterialSwitch
    private var registered = false
    private var chartExpanded = false
    private val executor = Executors.newSingleThreadExecutor()

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_view_sensor, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        val key = requireArguments().getString(ARG_KEY) ?: "accelerometer"
        def = SensorCatalog.byKey(key) ?: SensorCatalog.ALL.first()
        view.findViewById<MaterialToolbar>(R.id.toolbar).apply {
            title = def.title
            setNavigationIcon(R.drawable.ic_back)
            setNavigationOnClickListener { requireActivity().onBackPressedDispatcher.onBackPressed() }
        }
        chart = view.findViewById(R.id.sensor_chart)
        readings = view.findViewById(R.id.latest_values)
        status = view.findViewById(R.id.latest_status)
        sw = view.findViewById(R.id.sensor_enabled)
        view.findViewById<TextView>(R.id.sensor_description).text = descriptionFor(def)
        view.findViewById<TextView>(R.id.sensor_notes).text =
            if (def.isPlaceholder) getString(R.string.placeholder_sensor_status) else getString(R.string.notes_generic)
        view.findViewById<TextView>(R.id.units_value).text = SensorCatalog.units(def)
        view.findViewById<View>(R.id.sensor_warning).visibility = if (def.warning) View.VISIBLE else View.GONE
        sw.isChecked = def.key in SelectionStore.selected(requireContext())
        sw.visibility = if (def.selectable) View.VISIBLE else View.GONE
        sw.setOnCheckedChangeListener { _, checked -> if (def.selectable) SelectionStore.toggle(requireContext(), def.key, checked) }

        view.findViewById<ImageButton>(R.id.chart_expand).setOnClickListener {
            chartExpanded = !chartExpanded
            chart.layoutParams = chart.layoutParams.apply {
                height = (resources.displayMetrics.density * if (chartExpanded) 340 else 220).toInt()
            }
        }
        view.findViewById<View>(R.id.change_sampling).setOnClickListener {
            val type = def.sensorType
            if (type == null) {
                (activity as? MainActivity)?.push(SettingsFragment(), "settings")
                return@setOnClickListener
            }
            val values = listOf(null, SensorCatalog.RATE_NORMAL, SensorCatalog.RATE_UI,
                SensorCatalog.RATE_GAME, SensorCatalog.RATE_FASTEST)
            val current = if (SelectionStore.hasRate(requireContext(), def.key))
                SelectionStore.rate(requireContext(), def.key) else null
            MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.setting_change_sampling)
                .setSingleChoiceItems(arrayOf("Use global", "Normal (~5 Hz)", "UI (~16 Hz)", "Game (~50 Hz)", "Fastest"),
                    values.indexOf(current)) { dialog, i ->
                    SelectionStore.setRate(requireContext(), def.key, values[i])
                    (requireContext().getSystemService(android.content.Context.SENSOR_SERVICE) as SensorManager)
                        .unregisterListener(this)
                    startLive(type)
                    dialog.dismiss()
                }.show()
        }
        view.findViewById<View>(R.id.log_additional_data).setOnClickListener {
            MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.setting_log_additional_data)
                .setMessage(R.string.settings_not_implemented)
                .setPositiveButton(android.R.string.ok, null).show()
        }
        view.findViewById<View>(R.id.sensor_reference).setOnClickListener {
            MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.reference_sensor)
                .setMessage(R.string.reference_not_available)
                .setPositiveButton(android.R.string.ok, null).show()
        }
        when {
            def.sensorType != null -> startLive(def.sensorType!!)
            def.key == SensorCatalog.BATTERY -> showBattery()
            def.key == SensorCatalog.BATTERY_TEMP -> showBatteryTemperature()
            def.key == SensorCatalog.BRIGHTNESS -> showBrightness()
            def.key == SensorCatalog.LOCATION -> showLocationProviders()
            def.isRoot -> sampleRoot()
            else -> { chart.visibility = View.GONE; status.setText(R.string.placeholder_sensor_status) }
        }
    }

    private fun descriptionFor(sensor: SensorDef) = when (sensor.key) {
        "accelerometer" -> getString(R.string.description_accelerometer)
        "gravity" -> getString(R.string.description_gravity)
        "gyroscope" -> getString(R.string.description_gyroscope)
        "magnetometer" -> getString(R.string.description_magnetometer)
        "barometer" -> getString(R.string.description_barometer)
        "location" -> getString(R.string.description_location)
        else -> sensor.subtitle.ifBlank { getString(R.string.description_generic) }
    }
    private fun startLive(type: Int) {
        val sm = requireContext().getSystemService(android.content.Context.SENSOR_SERVICE) as SensorManager
        sm.getDefaultSensor(type)?.let {
            try {
                registered = sm.registerListener(this, it, SelectionStore.rate(requireContext(), def.key))
                status.setText(if (registered) R.string.live_readings_hint else R.string.no_sensor)
            } catch (_: SecurityException) {
                status.setText(R.string.activity_recognition_needed)
            }
        } ?: status.setText(R.string.no_sensor)
    }
    private fun showBattery() {
        val intent = requireContext().registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val level = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        if (level >= 0 && scale > 0) {
            readings.text = String.format(Locale.US, "%.0f%%", level * 100.0 / scale)
            status.setText(R.string.live_readings_hint)
        } else status.setText(R.string.waiting_for_data_subtitle)
    }
    private fun showBatteryTemperature() {
        val intent = requireContext().registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val temperatureTenthsC = intent?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, Int.MIN_VALUE)
            ?: Int.MIN_VALUE
        if (temperatureTenthsC != Int.MIN_VALUE) {
            readings.text = String.format(Locale.US, "%.1f °C", temperatureTenthsC / 10.0)
            status.setText(R.string.live_readings_hint)
        } else status.setText(R.string.waiting_for_data_subtitle)
    }

    private fun showBrightness() {
        try {
            val value = Settings.System.getInt(requireContext().contentResolver, Settings.System.SCREEN_BRIGHTNESS)
            readings.text = value.toString()
            status.setText(R.string.live_readings_hint)
        } catch (_: Exception) { status.setText(R.string.waiting_for_data_subtitle) }
    }
    private fun showLocationProviders() {
        val lm = requireContext().getSystemService(android.content.Context.LOCATION_SERVICE) as LocationManager
        readings.text = lm.allProviders.joinToString("\n")
        status.setText(R.string.location_providers_hint)
    }
    private fun sampleRoot() {
        status.setText(R.string.sampling_root)
        executor.execute {
            val granted = Su.checkRoot(4000) == Su.ROOT_GRANTED
            val sample = if (granted) try { RootChannels.sample(def.key) } catch (_: Throwable) { null } else null
            activity?.runOnUiThread {
                if (!isAdded) return@runOnUiThread
                if (sample != null) {
                    readings.text = def.columns.zip(sample).joinToString("\n") { (col, value) -> "$col = $value" }
                    status.setText(R.string.sampled_via_su)
                } else {
                    readings.text = ""
                    status.setText(if (granted) R.string.no_root_sample else R.string.root_not_available)
                }
            }
        }
    }
    override fun onSensorChanged(event: SensorEvent?) {
        if (event == null || !isAdded) return
        val values = SensorCatalog.eventValues(def, event.values)
        chart.addSample(values.map { it.toFloat() }.toFloatArray())
        readings.text = values.mapIndexed { i, value ->
            "${def.columns.getOrElse(i) { "V$i" }}: ${String.format(Locale.US, "%.3f", value)}"
        }.joinToString("\n")
    }
    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}
    override fun onDestroyView() {
        if (registered) {
            val sm = requireContext().getSystemService(android.content.Context.SENSOR_SERVICE) as SensorManager
            sm.unregisterListener(this)
        }
        super.onDestroyView()
    }
    override fun onDestroy() { executor.shutdownNow(); super.onDestroy() }

    companion object {
        private const val ARG_KEY = "key"
        fun newInstance(key: String) = ViewSensorFragment().apply {
            arguments = Bundle().apply { putString(ARG_KEY, key) }
        }
    }
}
