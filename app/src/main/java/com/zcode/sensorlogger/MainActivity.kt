package com.zcode.sensorlogger

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import androidx.appcompat.app.AppCompatDelegate
import androidx.fragment.app.Fragment
import androidx.fragment.app.FragmentManager
import com.google.android.material.bottomnavigation.BottomNavigationView
import com.zcode.sensorlogger.ui.AboutFragment
import com.zcode.sensorlogger.ui.LoggerFragment
import com.zcode.sensorlogger.ui.RecordingsFragment
import com.zcode.sensorlogger.ui.StudiesFragment
import com.zcode.sensorlogger.ui.StoriesFragment
import com.zcode.sensorlogger.util.ThemeStore

/**
 * Five-tab shell like the original's TopLevelTabBar (Logger, Recordings,
 * Studies, Stories, About), with stack navigation on top: child screens
 * (View Sensor, Details, Console, Health Check...) are pushed and popped
 * like the original's native stack navigator, with the tab bar staying
 * visible underneath.
 */
class MainActivity : AppCompatActivity() {

    private val tabs = mapOf(
        R.id.nav_logger to { LoggerFragment() },
        R.id.nav_recordings to { RecordingsFragment() },
        R.id.nav_studies to { StudiesFragment() },
        R.id.nav_stories to { StoriesFragment() },
        R.id.nav_about to { AboutFragment() },
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        AppCompatDelegate.setDefaultNightMode(ThemeStore.nightMode(this))
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        val nav = findViewById<BottomNavigationView>(R.id.bottom_nav)
        nav.setOnItemSelectedListener { item ->
            showTab(item.itemId)
            true
        }
        nav.setOnItemReselectedListener { popChildScreens() }
        if (savedInstanceState == null) {
            nav.selectedItemId = R.id.nav_logger
            showTab(R.id.nav_logger)
        }
    }

    /** Switch to a root tab, from child fragments (e.g. the gear icon). */
    fun selectTab(id: Int) {
        popChildScreens()
        findViewById<BottomNavigationView>(R.id.bottom_nav).selectedItemId = id
    }

    /** Push a child screen on top of the current tab, like the original stack. */
    fun push(fragment: Fragment, tag: String) {
        supportFragmentManager.beginTransaction()
            .setCustomAnimations(
                R.anim.slide_in_right, R.anim.fade_out,
                R.anim.fade_in, R.anim.slide_out_right,
            )
            .replace(R.id.container, fragment, tag)
            .addToBackStack(tag)
            .commit()
    }

    /** Pop everything above the current tab root. */
    fun popChildScreens() {
        val fm = supportFragmentManager
        if (fm.backStackEntryCount > 0) {
            fm.popBackStack(null, FragmentManager.POP_BACK_STACK_INCLUSIVE)
        }
    }

    private fun showTab(id: Int) {
        popChildScreens()
        val tag = "tab_$id"
        val fm = supportFragmentManager
        if (fm.findFragmentByTag(tag) != null && fm.backStackEntryCount == 0) return
        val factory = tabs[id] ?: return
        fm.beginTransaction()
            .replace(R.id.container, factory() as Fragment, tag)
            .commit()
    }
}
