package io.beldex.belnet_lib

import android.os.Handler
import android.os.Looper
import android.os.Process
import android.util.Log
import io.flutter.plugin.common.EventChannel
import java.io.BufferedReader
import java.io.InputStreamReader

/**
 * Streams the BelNet daemon's log lines to Dart (Analytics > Logs).
 *
 * The daemon (libbelnet, llarp) runs inside the app's own process and
 * writes to logcat. An app may read its own process's logcat without any
 * permission, so this runs `logcat --pid=<own pid>` and forwards the lines
 * whose tag belongs to the daemon. The last [BACKLOG] lines are replayed
 * first, so logs written before the Logs screen opened are not lost.
 */
class DaemonLogReader : EventChannel.StreamHandler {
    private val main = Handler(Looper.getMainLooper())
    @Volatile private var sink: EventChannel.EventSink? = null
    @Volatile private var process: java.lang.Process? = null
    private var thread: Thread? = null

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
        start()
    }

    override fun onCancel(arguments: Any?) {
        sink = null
        stop()
    }

    fun stop() {
        process?.destroy()
        process = null
        thread?.interrupt()
        thread = null
    }

    private fun start() {
        if (thread != null) return
        val t = Thread({ readLoop() }, "belnet-daemon-log")
        t.isDaemon = true
        thread = t
        t.start()
    }

    private fun readLoop() {
        try {
            val p = ProcessBuilder(
                "logcat", "-v", "time",
                "--pid=${Process.myPid()}",
                "-T", BACKLOG.toString()
            ).redirectErrorStream(true).start()
            process = p
            BufferedReader(InputStreamReader(p.inputStream)).use { reader ->
                while (!Thread.currentThread().isInterrupted) {
                    val line = reader.readLine() ?: break
                    val entry = parse(line) ?: continue
                    main.post { sink?.success(entry) }
                }
            }
        } catch (t: Throwable) {
            Log.w(TAG, "daemon log reader stopped: $t")
        } finally {
            process?.destroy()
            process = null
        }
    }

    companion object {
        private const val TAG = "DaemonLogReader"
        private const val BACKLOG = 300

        // "12-08 17:36:01.234 W/belnet  ( 1234): message"
        private val LINE = Regex(
            """^(\d\d-\d\d \d\d:\d\d:\d\d\.\d{3})\s+([VDIWEF])/(.+?)\s*\(\s*\d+\):\s?(.*)$"""
        )

        // Tags written by the daemon: the native router (llarp) and the
        // VpnService around it. App/UI tags are left out.
        private val DAEMON_TAG = Regex("belnet|lokinet|llarp", RegexOption.IGNORE_CASE)
        private val EXCLUDED_TAGS = setOf("BelnetLibPlugin", "callingbelnetDeamon", "NOTIFY", TAG)

        // BelnetDaemon messages that are internal noise, not daemon events.
        private val NOISE = listOf("Connected timer is ", "onStartCommand()", "onRevoke()")

        fun parse(line: String): Map<String, String>? {
            val m = LINE.find(line) ?: return null
            val (time, level, tag, message) = m.destructured
            if (tag in EXCLUDED_TAGS || !DAEMON_TAG.containsMatchIn(tag)) return null
            if (level == "V") return null
            if (message.isBlank() || NOISE.any { message.startsWith(it) }) return null
            return mapOf(
                "time" to time,
                "level" to level,
                "tag" to tag.trim(),
                "message" to message.trim()
            )
        }
    }
}
