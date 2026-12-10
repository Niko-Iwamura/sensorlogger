package com.zcode.sensorlogger.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment
import com.google.android.material.chip.ChipGroup
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.zcode.sensorlogger.R

/** Participant / Investigator toggle with the reference empty-state layout. */
class StudiesFragment : Fragment() {
    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_studies, container, false)
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        val modes = view.findViewById<ChipGroup>(R.id.study_mode)
        val participant = view.findViewById<View>(R.id.participant_state)
        val investigator = view.findViewById<View>(R.id.investigator_state)
        fun update() {
            val asParticipant = modes.checkedChipId == R.id.study_participant
            participant.visibility = if (asParticipant) View.VISIBLE else View.GONE
            investigator.visibility = if (asParticipant) View.GONE else View.VISIBLE
        }
        modes.setOnCheckedStateChangeListener { _, _ -> update() }
        update()
        view.findViewById<View>(R.id.join_study).setOnClickListener { explain(R.string.join_study) }
        view.findViewById<View>(R.id.create_study).setOnClickListener { explain(R.string.create_study) }
    }
    private fun explain(title: Int) = MaterialAlertDialogBuilder(requireContext())
        .setTitle(title).setMessage(R.string.study_cloud_needed)
        .setPositiveButton(android.R.string.ok, null).show()
}
