package com.zcode.sensorlogger.ui

import android.os.Bundle
import android.text.InputType
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import com.google.android.material.bottomsheet.BottomSheetDialogFragment
import com.google.android.material.button.MaterialButton
import com.google.android.material.chip.Chip
import com.google.android.material.chip.ChipGroup
import com.zcode.sensorlogger.R

/**
 * The annotation panel of the original's logger screen: tap a preset to
 * log a timestamped annotation, or enter a custom one. The result is
 * delivered through the fragment result API and lands in the
 * recording's Tags.csv.
 */
class AnnotationDialogFragment : BottomSheetDialogFragment() {

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?,
    ): View = inflater.inflate(R.layout.dialog_annotation, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        val chips = view.findViewById<ChipGroup>(R.id.annotation_presets)
        val presets = resources.getStringArray(R.array.annotation_presets)
        for (preset in presets) {
            val chip = layoutInflater.inflate(R.layout.item_preset_chip, chips, false) as Chip
            chip.text = preset
            trackPress(chip)
            chip.setOnClickListener { submit(preset) }
            chips.addView(chip)
        }
        val custom = view.findViewById<EditText>(R.id.annotation_custom)
        custom.inputType = InputType.TYPE_CLASS_TEXT
        trackPress(view.findViewById(R.id.annotation_add))
        view.findViewById<MaterialButton>(R.id.annotation_add).setOnClickListener {
            val text = custom.text.toString().trim()
            if (text.isEmpty()) {
                custom.error = getString(R.string.required_field)
            } else submit(text)
        }
    }

    private var pressStartNs = 0L
    private var pressMs = 0.0

    @android.annotation.SuppressLint("ClickableViewAccessibility")
    private fun trackPress(button: View) = button.setOnTouchListener { _, event ->
        when (event.actionMasked) {
            android.view.MotionEvent.ACTION_DOWN -> pressStartNs = System.nanoTime()
            android.view.MotionEvent.ACTION_UP -> pressMs = (System.nanoTime() - pressStartNs) / 1_000_000.0
        }
        false
    }

    private fun submit(tag: String) {
        parentFragmentManager.setFragmentResult(
            RESULT_KEY, Bundle().apply { putString(RESULT_TAG, tag); putDouble(RESULT_PRESS_MS, pressMs) }
        )
        dismiss()
    }

    companion object {
        const val RESULT_KEY = "annotate"
        const val RESULT_TAG = "tag"
        const val RESULT_PRESS_MS = "press_ms"
    }
}
