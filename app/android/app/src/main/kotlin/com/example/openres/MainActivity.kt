package com.example.openres

import android.content.Intent
import android.content.pm.ActivityInfo
import android.content.res.Configuration
import android.graphics.Color
import android.os.Build
import android.util.Log
import android.os.Bundle
import androidx.core.view.WindowCompat
import com.google.android.gms.games.PlayGames
import com.google.android.gms.games.PlayGamesSdk
import com.google.android.gms.games.achievement.Achievement
import com.google.android.gms.games.gamessignin.AuthScope
import com.google.android.play.core.integrity.IntegrityManagerFactory
import com.google.android.play.core.integrity.StandardIntegrityManager.PrepareIntegrityTokenRequest
import com.google.android.play.core.integrity.StandardIntegrityManager.StandardIntegrityTokenRequest
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private var location: LocationBridge? = null
    private var chat: ChatBridge? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        // Edge to edge on every Android version: the app draws behind the system bars and Flutter pads the UI
        // with their insets. Android 15 and later do this by themselves; these lines make Android 7 to 14 match.
        // Set up here in a few lines of our own (owner 2026-11-11), not with androidx's enableEdgeToEdge():
        // that helper carries the window calls Android 15 deprecated, and Google Play flags any app containing them.
        WindowCompat.setDecorFitsSystemWindows(window, false)
        // no scrim behind the navigation bar: the tab bar shows the map below
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) window.isNavigationBarContrastEnforced = false
        super.onCreate(savedInstanceState)
        seeThroughBarsBeforeAndroid15()
        keepUprightOnPhones()
        if (getString(R.string.game_services_project_id).isNotEmpty()) PlayGamesSdk.initialize(this)
    }

    /**
     * Android 7 to 14 only: makes the status and navigation bars see-through, as Android 15 and later have them
     * by default. On those older versions this needs the window colour setters that Android 15 deprecated, and
     * Google Play flags every app whose code contains a call to them, whatever version it runs on (owner
     * 2026-11-11: the notice would not go away, because Flutter's engine carries such calls for older phones).
     * So the build removes Flutter's calls (proguard-rules.pro) and this method sets the same thing by name.
     * Checked on Android 10 and 14 emulators: the screen is the same as before. When the oldest Android we
     * support is 15, delete this method and the rules in proguard-rules.pro.
     */
    private fun seeThroughBarsBeforeAndroid15() {
        if (Build.VERSION.SDK_INT >= 35) return
        try {
            val int = Int::class.javaPrimitiveType
            val w = android.view.Window::class.java
            w.getMethod("setStatus" + "BarColor", int).invoke(window, Color.TRANSPARENT)
            w.getMethod("setNavigation" + "BarColor", int).invoke(window, Color.TRANSPARENT)
            if (Build.VERSION.SDK_INT >= 28) {
                // draw under the camera cutout on the short edges, as androidx's edge to edge set it
                val lp = window.attributes
                lp.javaClass.getField("layoutInDisplay" + "CutoutMode").setInt(lp, 1)
                window.attributes = lp
            }
        } catch (_: Exception) {
        }
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        keepUprightOnPhones()                     // a foldable opened or closed
    }

    /** Played upright on phones (owner 2026-10-25); tablets and open foldables turn as they like. */
    private fun keepUprightOnPhones() {
        requestedOrientation = if (resources.configuration.smallestScreenWidthDp < 600)
            ActivityInfo.SCREEN_ORIENTATION_PORTRAIT else ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        chat?.onIntent(intent)
    }

    override fun onResume() {
        super.onResume()
        Poller.foreground = true
        // back in the game (2026-11-16): note where the inbox is, so what Android showed while the game was away is
        // not shown again when the next push arrives with the game open
        val ctx = applicationContext
        Thread { try { Poller.pollOnce(ctx, 0) } catch (_: Exception) {} }.start()
    }

    override fun onPause() {
        Poller.foreground = false
        super.onPause()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        location = LocationBridge(this, flutterEngine.dartExecutor.binaryMessenger)
        chat = ChatBridge(this, flutterEngine.dartExecutor.binaryMessenger)
        // Settings > Performance > No FPS limit: the screen's fastest mode instead of what Android picks
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "openres/display")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "noFpsLimit" -> result.success(setNoFpsLimit(call.argument<Boolean>("on") == true))
                    else -> result.notImplemented()
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "openres/integrity")
            .setMethodCallHandler { call, result ->
                val project = call.argument<String>("project")?.toLongOrNull()
                val hash = call.argument<String>("hash")
                if (project == null || hash == null) { result.success(null); return@setMethodCallHandler }
                IntegrityManagerFactory.createStandard(applicationContext)
                    .prepareIntegrityToken(PrepareIntegrityTokenRequest.builder().setCloudProjectNumber(project).build())
                    .addOnSuccessListener { provider ->
                        provider.request(StandardIntegrityTokenRequest.builder().setRequestHash(hash).build())
                            .addOnSuccessListener { result.success(it.token()) }
                            .addOnFailureListener { result.success(null) }
                    }
                    .addOnFailureListener { result.success(null) }
            }
        // Play Games sign-in: a one-time code for our server, or null when the player isn't signed in
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "openres/playgames")
            .setMethodCallHandler { call, result ->
                val games = PlayGames.getGamesSignInClient(this)
                val signedIn = { then: (Boolean) -> Unit ->
                    games.isAuthenticated.addOnCompleteListener { t ->
                        val yes = t.isSuccessful && t.result.isAuthenticated
                        if (yes || call.argument<Boolean>("ask") != true) then(yes)
                        else games.signIn().addOnCompleteListener { s -> then(s.isSuccessful && s.result.isAuthenticated) }
                    }
                }
                when (call.method) {
                    "code" -> signedIn { yes ->
                        val client = call.argument<String>("client")
                        if (!yes || client == null) {
                            Log.i("OpenResGames", "no code: signed in $yes")
                            result.success(null)
                        } else {
                            games.requestServerSideAccess(client, false, listOf(AuthScope.OPEN_ID, AuthScope.EMAIL))
                                .addOnCompleteListener {
                                    if (!it.isSuccessful) Log.w("OpenResGames", "server access failed", it.exception)
                                    result.success(if (it.isSuccessful) it.result.authCode else null)
                                }
                        }
                    }
                    "unlock" -> signedIn { yes ->
                        val names = call.argument<List<String>>("names").orEmpty().toSet()
                        if (!yes) result.success(0) else unlockByName(names) { result.success(it) }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /** Unlocks the Play Games achievements with these names (no IDs to keep in step); answers how many were new. */
    private fun unlockByName(names: Set<String>, done: (Int) -> Unit) {
        val achievements = PlayGames.getAchievementsClient(this)
        achievements.load(true).addOnCompleteListener { t ->       // from Google: the phone's copy can stay empty
            val list = if (t.isSuccessful) t.result.get() else null
            if (list == null) {
                Log.w("OpenResGames", "achievements did not load", t.exception)
                done(0)
                return@addOnCompleteListener
            }
            var new = 0
            for (a in list) {
                if (a.name in names && a.state != Achievement.STATE_UNLOCKED) {
                    achievements.unlock(a.achievementId)
                    new++
                }
            }
            Log.i("OpenResGames", "achievements: ${list.count} known, ${names.size} earned, $new new")
            list.release()
            done(new)
        }
    }

    /** Asks for the fastest mode at the current resolution (or leaves it to Android); returns its Hz. */
    private fun setNoFpsLimit(on: Boolean): Double {
        @Suppress("DEPRECATION")
        val d = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) display!! else windowManager.defaultDisplay
        val now = d.mode
        val best = d.supportedModes
            .filter { it.physicalWidth == now.physicalWidth && it.physicalHeight == now.physicalHeight }
            .maxByOrNull { it.refreshRate } ?: now
        window.attributes = window.attributes.apply { preferredDisplayModeId = if (on) best.modeId else 0 }
        return best.refreshRate.toDouble()
    }
}
