package com.zcode.sensorlogger.core

import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorManager
import android.location.LocationManager
import com.zcode.sensorlogger.R
import kotlin.math.atan2
import kotlin.math.sqrt

data class SensorDef(
    val key: String, val title: String, val csvName: String, val columns: List<String>,
    val sensorType: Int? = null, val isLocation: Boolean = false, val isPolled: Boolean = false,
    val isRoot: Boolean = false, val needsLocationPermission: Boolean = false,
    val group: String = SensorCatalog.GROUP_INERTIAL, val subtitle: String = "",
    val selectable: Boolean = true, val isPlaceholder: Boolean = false, val warning: Boolean = false,
)

object SensorCatalog {
    const val LOCATION = "location"
    const val BATTERY = "battery"
    const val BATTERY_TEMP = "battery_temp"
    const val BRIGHTNESS = "brightness"

    // Seven Logger groups matching the original app's UI tree exactly
    const val GROUP_INERTIAL = "inertial"
    const val GROUP_NON_INERTIAL = "non_inertial"
    const val GROUP_VISION = "vision"
    const val GROUP_WATCH = "watch"
    const val GROUP_OTHER = "other"
    const val GROUP_DEVICE = "device"
    const val GROUP_BLUETOOTH = "bluetooth"
    const val GROUP_ROOT = GROUP_DEVICE // Root channels live within Device Properties
    const val GROUP_SENSORS = GROUP_INERTIAL
    const val GROUP_ADDITIONAL = GROUP_DEVICE

    private fun placeholder(key: String, title: String, subtitle: String, group: String) = SensorDef(
        key, title, "${key.replaceFirstChar { it.uppercase() }}.csv", emptyList(),
                                                                                                     group = group, subtitle = subtitle, selectable = false, isPlaceholder = true,
    )

        val ALL: List<SensorDef> = listOf(
            // Inertial
            SensorDef("accelerometer", "Accelerometer", "Accelerometer.csv", listOf("x", "y", "z"), Sensor.TYPE_LINEAR_ACCELERATION, group = GROUP_INERTIAL, subtitle = "Linear Acceleration"),
                                          SensorDef("gravity", "Gravity", "Gravity.csv", listOf("x", "y", "z"), Sensor.TYPE_GRAVITY, group = GROUP_INERTIAL, subtitle = "Gravity Vector"),
                                          SensorDef("gyroscope", "Gyroscope", "Gyroscope.csv", listOf("x", "y", "z"), Sensor.TYPE_GYROSCOPE, group = GROUP_INERTIAL, subtitle = "Rotation Rate"),
                                          SensorDef("orientation", "Orientation", "Orientation.csv", listOf("qx", "qy", "qz", "qw", "roll", "pitch", "yaw"), Sensor.TYPE_ROTATION_VECTOR, group = GROUP_INERTIAL, subtitle = "Device Orientation"),

                                          // Non-inertial
                                          SensorDef("magnetometer", "Magnetometer", "Magnetometer.csv", listOf("x", "y", "z"), Sensor.TYPE_MAGNETIC_FIELD, group = GROUP_NON_INERTIAL, subtitle = "Magnetic Field"),
                                          SensorDef("compass", "Compass", "Compass.csv", listOf("magneticBearing"), Sensor.TYPE_MAGNETIC_FIELD, group = GROUP_NON_INERTIAL, subtitle = "Magnetic Bearing · hold flat"),
                                          SensorDef("barometer", "Barometer", "Barometer.csv", listOf("relativeAltitude", "pressure"), Sensor.TYPE_PRESSURE, group = GROUP_NON_INERTIAL, subtitle = "Altitude & Pressure"),
                                          SensorDef(LOCATION, "Location", "Location.csv", listOf("latitude", "longitude", "altitude", "verticalAccuracy", "horizontalAccuracy", "speed", "speedAccuracy", "bearing", "bearingAccuracy"), isLocation = true, needsLocationPermission = true, group = GROUP_NON_INERTIAL, subtitle = "GPS Coordinates"),

                                          // Vision
                                          placeholder("camera", "Camera", "Images or Video · unavailable in this rebuild", GROUP_VISION),

                                          // Watch
                                          placeholder("watch_heart_rate", "Heart Rate", "Install WearOS App", GROUP_WATCH),
                                          placeholder("watch_wrist_motion", "Wrist Motion", "Install WearOS App", GROUP_WATCH),
                                          placeholder("watch_location", "Location", "Install WearOS App", GROUP_WATCH),
                                          placeholder("watch_barometer", "Barometer", "Install WearOS App", GROUP_WATCH),
                                          placeholder("watch_magnetometer", "Magnetometer", "Install WearOS App", GROUP_WATCH),
                                          placeholder("watch_microphone", "Microphone", "Install WearOS App", GROUP_WATCH),

                                          // Other
                                          placeholder("microphone", "Microphone", "Audio & Level · unavailable in this rebuild", GROUP_OTHER),
                                          SensorDef("light", "Light", "Light.csv", listOf("lux"), Sensor.TYPE_LIGHT, group = GROUP_OTHER, subtitle = "Ambient Brightness"),
                                          SensorDef("pedometer", "Pedometer", "Pedometer.csv", listOf("steps"), Sensor.TYPE_STEP_COUNTER, group = GROUP_OTHER, subtitle = "Step Count"),
                                          placeholder("activity", "Activity", "Walk, Run, Drive · unavailable in this rebuild", GROUP_OTHER),

                                          // Device Properties
                                          SensorDef(BATTERY, "Battery", "Battery.csv", listOf("batteryLevel", "batteryState", "lowPowerMode", "voltage", "chargingCurrent", "health"), isPolled = true, group = GROUP_DEVICE, subtitle = "Battery Level"),
                                          SensorDef("battery_temp", "Battery Temp", "BatteryTemp.csv", listOf("temperature"), isPolled = true, group = GROUP_DEVICE, subtitle = "Battery Temperature"),
                                          SensorDef(BRIGHTNESS, "Brightness", "Brightness.csv", listOf("brightness"), isPolled = true, group = GROUP_DEVICE, subtitle = "Screen Brightness"),
                                          placeholder("network", "Network", "Type & Quality · preview only", GROUP_DEVICE),
                                          placeholder("wifi", "WiFi", "Nearby Networks · preview only", GROUP_DEVICE),

                                          // Bluetooth Beacons
                                          placeholder("bluetooth_clear", "Clear", "Clear the nearby-device list", GROUP_BLUETOOTH),
                                          placeholder("bluetooth_scan", "Scan", "Scan for nearby Bluetooth beacons", GROUP_BLUETOOTH),
                                          placeholder("bluetooth", "Bluetooth", "All Nearby Devices · scan backend unavailable", GROUP_BLUETOOTH),
        ) + RootChannels.defs().map {
            it.copy(group = GROUP_ROOT, subtitle = "Root interface · sampled via su")
        }

        fun byKey(key: String): SensorDef? = ALL.firstOrNull { it.key == key }

        fun available(context: Context): List<SensorDef> {
            val sm = context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
            val lm = context.getSystemService(Context.LOCATION_SERVICE) as LocationManager
            return ALL.filter { def ->
                when {
                    def.isRoot -> Su.hasSuBinary()
                    def.isPlaceholder -> true
                    def.sensorType != null -> sm.getDefaultSensor(def.sensorType) != null
                    def.isLocation -> lm.allProviders.any { it == LocationManager.GPS_PROVIDER || it == LocationManager.NETWORK_PROVIDER }
                    else -> true
                }
            }
        }

        data class Section(val groupId: String, val titleRes: Int, val subtitleRes: Int, val defs: List<SensorDef>)

        fun sections(context: Context): List<Section> {
            val avail = available(context)
            val order = listOf(
                Triple(GROUP_INERTIAL, R.string.section_inertial, R.string.subtitle_inertial),
                               Triple(GROUP_NON_INERTIAL, R.string.section_non_inertial, R.string.subtitle_non_inertial),
                               Triple(GROUP_VISION, R.string.section_vision, R.string.subtitle_vision),
                               Triple(GROUP_WATCH, R.string.section_watch, R.string.subtitle_watch),
                               Triple(GROUP_OTHER, R.string.section_other, R.string.subtitle_other),
                               Triple(GROUP_DEVICE, R.string.section_device, R.string.subtitle_device),
                               Triple(GROUP_BLUETOOTH, R.string.section_bluetooth, R.string.subtitle_bluetooth),
            )
            return order.mapNotNull { (id, title, subtitle) ->
                val defs = avail.filter { it.group == id }
                if (defs.isEmpty()) null else Section(id, title, subtitle, defs)
            }
        }

        /** Original Compass transform: magnetic-vector bearing, with no tilt compensation. */
        fun eventValues(def: SensorDef, values: FloatArray): List<Double> {
            if (def.key == "orientation" && values.size >= 3) return SensorValueTransforms.orientation(values)
            if (def.key != "compass") return values.map { it.toDouble() }
            if (values.size < 3) return listOf(0.0)
            val x = values[0].toDouble()
            val y = values[1].toDouble()
            val z = values[2].toDouble()
            val magnitude = sqrt(x * x + y * y + z * z)
            if (!magnitude.isFinite() || magnitude == 0.0) return listOf(0.0)
            val degrees = Math.toDegrees(atan2(x / magnitude, y / magnitude))
            val bearing = if (degrees > 0.0) 360.0 - degrees else -degrees
            return listOf(bearing)
        }

        fun units(def: SensorDef): String = when (def.key) {
            "accelerometer", "gravity", "linear_acceleration" -> "m/s² (x, y, z)"
            "gyroscope" -> "rad/s (x, y, z)"
            "magnetometer" -> "µT (x, y, z)"
            "orientation" -> "quaternion; rad (roll, pitch, yaw)"
            "compass" -> "° from magnetic north"
            "barometer" -> "m, hPa"
            "proximity" -> "cm"
            "battery" -> "%"
            "battery_temp" -> "°C"
            "brightness" -> "0–1 (fraction)"
            "location" -> "deg, deg, m, m, m, m/s, m/s, deg, deg"
            "light" -> "lx"
            "pedometer" -> "steps"
            RootChannels.CELLULAR -> "dBm, asu, -, -"
            RootChannels.WIFI -> "link, dBm, dBm, -"
            RootChannels.BLUETOOTH -> "0/1, count, state"
            RootChannels.THERMAL -> "°C, °C"
            else -> "Not available in this rebuild"
        }

        /** Original defaults: inertial and magnetic about 100 Hz, other hardware at the maximum rate. */
        const val RATE_100HZ = 10_000

        fun defaultRate(def: SensorDef): Int = when {
            def.group == GROUP_INERTIAL || def.key == "magnetometer" || def.key == "compass" -> RATE_100HZ
            else -> SensorManager.SENSOR_DELAY_FASTEST
        }

        const val RATE_NORMAL = SensorManager.SENSOR_DELAY_NORMAL
        const val RATE_UI = SensorManager.SENSOR_DELAY_UI
        const val RATE_GAME = SensorManager.SENSOR_DELAY_GAME
        const val RATE_FASTEST = SensorManager.SENSOR_DELAY_FASTEST
        }
