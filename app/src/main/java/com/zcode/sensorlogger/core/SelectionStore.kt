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

    /** Per-sensor override; falls back to the global preset. */
    fun rate(context: Context, key: String): Int {
        val p = prefs(context)
        return when {
            p.contains("rate_$key") -> p.getInt("rate_$key", RATE_UNSET)
            p.contains(KEY_RATE) -> p.getInt(KEY_RATE, SensorCatalog.RATE_NORMAL)
            else -> SensorCatalog.byKey(key)?.let { SensorCatalog.defaultRate(it) } ?: SensorCatalog.RATE_NORMAL
        }
    }

    fun hasGlobalRate(context: Context): Boolean = prefs(context).contains(KEY_RATE)

    /** Converts Android's named sampling-delay constants to their documented periods. */
    fun periodUs(context: Context, key: String): Long = periodUs(rate(context, key))

    /** SensorManager's named delay values are enum-like constants, not literal microseconds. */
    fun periodUs(rateUsOrDelay: Int): Long = when (rateUsOrDelay) {
        SensorCatalog.RATE_FASTEST -> 0L
        SensorCatalog.RATE_UI -> 66_667L
        SensorCatalog.RATE_GAME -> 20_000L
        SensorCatalog.RATE_NORMAL -> 200_000L
        else -> rateUsOrDelay.toLong().coerceAtLeast(0L)
    }

    private const val RATE_UNSET = -1

    fun hasRate(context: Context, key: String): Boolean = prefs(context).contains("rate_$key")

    fun setRate(context: Context, key: String, rate: Int?) {
        val edit = prefs(context).edit()
        if (rate == null) edit.remove("rate_$key") else edit.putInt("rate_$key", rate)
        edit.apply()
    }

    fun flag(context: Context, key: String, default: Boolean): Boolean =
        prefs(context).getBoolean(key, default)

    fun setFlag(context: Context, key: String, on: Boolean) {
        prefs(context).edit().putBoolean(key, on).apply()
    }

    fun locationCloakingMode(context: Context): LocationCloakingMode =
        runCatching {
            LocationCloakingMode.valueOf(
                prefs(context).getString("location_cloak_mode", LocationCloakingMode.PRECISE.name)
                    ?: LocationCloakingMode.PRECISE.name
            )
        }.getOrDefault(LocationCloakingMode.PRECISE)

    fun setLocationCloakingMode(context: Context, mode: LocationCloakingMode) {
        prefs(context).edit().putString("location_cloak_mode", mode.name).apply()
    }

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}
