package com.zcode.sensorlogger.core

import android.content.Context

/**
 * Persists the sensor selection and rate preset, like the original's
 * sensor checklist. Defaults match the original's out-of-the-box set.
 */
object SelectionStore {
    private const val PREFS = "selection"
    private const val KEY_SELECTED = "selected"
    private const val KEY_RATE = "rate"

    private val DEFAULT_SELECTED = setOf(
        "accelerometer", "gyroscope", "magnetometer", "barometer",
        SensorCatalog.LOCATION, SensorCatalog.BATTERY, SensorCatalog.BRIGHTNESS,
    )

    fun selected(context: Context): MutableSet<String> =
        prefs(context).getStringSet(KEY_SELECTED, DEFAULT_SELECTED)?.toMutableSet()
            ?: DEFAULT_SELECTED.toMutableSet()

    fun setSelected(context: Context, keys: Set<String>) {
        prefs(context).edit().putStringSet(KEY_SELECTED, keys).apply()
    }

    fun toggle(context: Context, key: String, on: Boolean) {
        val cur = selected(context)
        if (on) cur.add(key) else cur.remove(key)
        setSelected(context, cur)
    }

    fun rate(context: Context): Int =
        prefs(context).getInt(KEY_RATE, SensorCatalog.RATE_NORMAL)

    fun setRate(context: Context, rate: Int) {
        prefs(context).edit().putInt(KEY_RATE, rate).apply()
    }

    fun flag(context: Context, key: String, default: Boolean): Boolean =
        prefs(context).getBoolean(key, default)

    fun setFlag(context: Context, key: String, on: Boolean) {
        prefs(context).edit().putBoolean(key, on).apply()
    }

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}
