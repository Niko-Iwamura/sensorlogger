package com.zcode.sensorlogger.ui

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import android.widget.Toast
import androidx.fragment.app.Fragment
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.zcode.sensorlogger.MainActivity
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.util.ThemeStore

/** About information hierarchy; app settings now live in SettingsFragment. */
class AboutFragment : Fragment() {
    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_about, container, false)
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<MaterialToolbar>(R.id.toolbar).title = getString(R.string.tab_about)
        val info = try { requireContext().packageManager.getPackageInfo(requireContext().packageName, 0) } catch (_: Exception) { null }
        val version = info?.versionName ?: "?"
        val build = if (android.os.Build.VERSION.SDK_INT >= 28) info?.longVersionCode else info?.versionCode?.toLong()
        view.findViewById<TextView>(R.id.about_version).text =
            getString(R.string.version_build, version, build?.toString() ?: "?")

        val actions = mapOf(
            R.id.about_theme to { theme() },
            R.id.about_app_icon to { note(R.string.app_icon, R.string.about_not_available) },
            R.id.about_language to { note(R.string.language, R.string.about_not_available) },
            R.id.about_subscribe to { note(R.string.subscribe, R.string.cloud_not_available) },
            R.id.about_cloud to { note(R.string.cloud_title, R.string.cloud_not_available) },
            R.id.about_whats_new to { note(R.string.whats_new, R.string.whats_new_body) },
            R.id.about_help to { open("https://www.tszheichoi.com/sensorloggerhelp") },
            R.id.about_health to { (activity as? MainActivity)?.push(HealthCheckFragment(), "health") },
            R.id.about_resources to { note(R.string.resources, R.string.about_not_available) },
            R.id.about_units to { note(R.string.units, R.string.about_not_available) },
            R.id.about_coordinates to { note(R.string.coordinates, R.string.about_not_available) },
            R.id.about_sampling to { note(R.string.sampling, R.string.about_not_available) },
            R.id.about_deep_link to { note(R.string.deep_link, R.string.about_not_available) },
            R.id.about_skills to { note(R.string.skills, R.string.about_not_available) },
            R.id.about_sandbox to { note(R.string.sandbox, R.string.about_not_available) },
            R.id.about_sensor_zoo to { note(R.string.sensor_zoo, R.string.about_not_available) },
            R.id.about_feedback to { note(R.string.feedback, R.string.feedback_note) },
            R.id.about_website to { open("https://www.tszheichoi.com/sensorlogger") },
            R.id.about_privacy to { note(R.string.privacy, R.string.privacy_body) },
            R.id.about_terms to { note(R.string.terms, R.string.terms_body) },
            R.id.about_labs to { note(R.string.logger_labs, R.string.about_not_available) },
        )
        actions.forEach { (id, action) -> view.findViewById<View>(id).setOnClickListener { action() } }
        view.findViewById<View>(R.id.about_more_inspiration).setOnClickListener {
            open("https://www.tszheichoi.com/sensorlogger")
        }
    }
    private fun theme() {
        val names = arrayOf(getString(R.string.theme_system), getString(R.string.theme_light), getString(R.string.theme_dark))
        MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.about_theme)
            .setSingleChoiceItems(names, ThemeStore.mode(requireContext())) { dialog, which ->
                ThemeStore.setMode(requireContext(), which); dialog.dismiss()
            }.setNegativeButton(android.R.string.cancel, null).show()
    }
    private fun open(url: String) {
        try { startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url))) }
        catch (_: ActivityNotFoundException) { Toast.makeText(context, R.string.no_browser, Toast.LENGTH_SHORT).show() }
    }
    private fun note(title: Int, message: Int) = MaterialAlertDialogBuilder(requireContext())
        .setTitle(title).setMessage(message).setPositiveButton(android.R.string.ok, null).show()
}
