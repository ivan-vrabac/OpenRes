package com.example.openres

import android.util.Log
import com.google.firebase.messaging.FirebaseMessagingService
import com.google.firebase.messaging.RemoteMessage

/**
 * Firebase Cloud Messaging: the server's push only says "something new", with no text in it. Google
 * wakes the app, and the same check as the 15-minute one fetches the notification from the inbox,
 * so settings and limits stay on the server and nothing is shown twice. No background service runs.
 */
class PushService : FirebaseMessagingService() {
    override fun onMessageReceived(message: RemoteMessage) {
        // Google may lower a push to normal priority (then a sleeping phone holds it back): visible in logcat
        if (message.priority != message.originalPriority)
            Log.w("OpenResPush", "priority lowered: ${message.originalPriority} to ${message.priority}")
        try { Poller.pollOnce(applicationContext, 0, fromPush = true) } catch (e: Exception) { Log.w("OpenResPush", "check failed: $e") }
    }

    override fun onNewToken(token: String) {
        Thread { Poller.sendPushToken(applicationContext, token) }.start()
    }
}
