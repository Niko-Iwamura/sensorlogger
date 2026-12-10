package com.zcode.sensorlogger.ui

import android.Manifest
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.os.BatteryManager
import android.os.Build
import android.os.Bundle
import android.os.StatFs
import android.os.Environment
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.core.content.ContextCompat
import androidx.fragment.app.Fragment
import com.google.android.material.appbar.MaterialToolbar
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.SensorCatalog
import com.zcode.sensorlogger.core.Su
import java.util.concurrent.Executors

/**
 * The Health Check screen of the original: location access,
 * notifications, storage, battery, sampling rate and root access, each
 * with a Granted / Warning status.
 */
class HealthCheckFragment : Fragment() {

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?,
    ): View = inflater.inflate(R.layout.fragment_health_check, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<MaterialToolbar>(R.id.toolbar).apply {
            setNavigationIcon(R.drawable.ic_back)
            setNavigationOnClickListener {
                requireActivity().onBackPressedDispatcher.onBackPressed()
            }
        }

        val granted = getString(R.string.status_granted)
        val warning = getString(R.string.status_warning)

        // Foreground location is sufficient when the user starts a location
        // foreground service from the visible Logger screen.
        val locationGranted =
            ContextCompat.checkSelfPermission(requireContext(), Manifest.permission.ACCESS_FINE_LOCATION) ==
                PackageManager.PERMISSION_GRANTED ||
            ContextCompat.checkSelfPermission(requireContext(), Manifest.permission.ACCESS_COARSE_LOCATION) ==
                PackageManager.PERMISSION_GRANTED
        view.findViewById<TextView>(R.id.check_location).text =
            if (locationGranted) granted else warning
        view.findViewById<TextView>(R.id.check_location_note).setText(
            if (locationGranted) R.string.location_always else R.string.location_while_use
        )

        // Notifications (Android 13+)
        view.findViewById<TextView>(R.id.check_notifications).text =
            if (Build.VERSION.SDK_INT < 33 ||
                ContextCompat.checkSelfPermission(
                    requireContext(), Manifest.permission.POST_NOTIFICATIONS
                ) == PackageManager.PERMISSION_GRANTED
            ) granted else warning
        view.findViewById<TextView>(R.id.check_notifications_note).setText(
            if (Build.VERSION.SDK_INT < 33 ||
                ContextCompat.checkSelfPermission(
                    requireContext(), Manifest.permission.POST_NOTIFICATIONS
                ) == PackageManager.PERMISSION_GRANTED
            ) R.string.notif_note_ok else R.string.notif_note_missing
        )

        // Storage
        val stat = StatFs(Environment.getExternalStorageDirectory().absolutePath)
        val freeMb = stat.availableBytes / (1024 * 1024)
        view.findViewById<TextView>(R.id.check_storage).text =
            getString(R.string.storage_free, freeMb)
        view.findViewById<TextView>(R.id.check_storage_note).setText(
            if (freeMb > 100) R.string.storage_note_ok else R.string.storage_note_low
        )

        // Battery
        val intent = requireContext().registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val level = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        val battery = if (level >= 0 && scale > 0) (level * 100 / scale) else -1
        view.findViewById<TextView>(R.id.check_battery).text =
            if (battery >= 0) getString(R.string.battery_level, battery) else warning
        view.findViewById<TextView>(R.id.check_battery_note).setText(
            if (battery in 0..20) R.string.battery_note_low else R.string.battery_note_ok
        )

        // Sensors
        val count = SensorCatalog.available(requireContext()).size
        view.findViewById<TextView>(R.id.check_sensors).text =
            getString(R.string.sensors_available, count)

        // Root, checked off the UI thread
        Executors.newSingleThreadExecutor().execute {
            val state = Su.checkRoot(4000)
            val text = when (state) {
                Su.ROOT_GRANTED -> getString(R.string.root_granted)
                Su.ROOT_DENIED -> getString(R.string.root_denied)
                else -> getString(R.string.root_no_su)
            }
            if (isAdded) {
                requireActivity().runOnUiThread {
                    view.findViewById<TextView>(R.id.check_root).text = text
                }
            }
        }
    }
}
