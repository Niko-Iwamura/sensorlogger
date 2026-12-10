package com.zcode.sensorlogger.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.button.MaterialButton
import com.google.android.material.chip.ChipGroup
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.zcode.sensorlogger.R

/** Stories / Recordings toggle with cloud empty states and the Create action. */
class StoriesFragment : Fragment() {
    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_stories, container, false)
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<MaterialToolbar>(R.id.toolbar).title = getString(R.string.tab_stories)
        val modes = view.findViewById<ChipGroup>(R.id.stories_mode)
        val stories = view.findViewById<View>(R.id.stories_empty_state)
        val recordings = view.findViewById<View>(R.id.stories_recordings_state)
        fun update() {
            val isStories = modes.checkedChipId == R.id.chip_stories
            stories.visibility = if (isStories) View.VISIBLE else View.GONE
            recordings.visibility = if (isStories) View.GONE else View.VISIBLE
        }
        modes.setOnCheckedStateChangeListener { _, _ -> update() }
        update()
        view.findViewById<MaterialButton>(R.id.create_story).setOnClickListener {
            MaterialAlertDialogBuilder(requireContext()).setTitle(R.string.create_story)
                .setMessage(R.string.cloud_not_available).setPositiveButton(android.R.string.ok, null).show()
        }
    }
}
