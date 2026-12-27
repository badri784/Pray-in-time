package com.example.pray_in_time

import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.util.Log
import android.view.KeyEvent
import android.view.WindowManager
import com.example.pray_in_time.adhan.AdhanPlaybackService
import com.example.pray_in_time.adhan.AdhanScheduler
import com.example.pray_in_time.widget.PrayerWidgetRenderer
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    companion object {
        private const val TAG = "MainActivity"
        private const val ADHAN_CHANNEL = "com.example.pray_in_time/adhan_alarm"
        private val alarmExecutor = Executors.newSingleThreadExecutor()
        private val mainHandler = Handler(Looper.getMainLooper())
    }

    private var previewPlayer: MediaPlayer? = null
    private var adhanChannel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // الأكواد دي هي المسؤولة عن إيقاظ الشاشة وعرضها فوق القفل
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
            )
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ADHAN_CHANNEL)
        adhanChannel = channel

        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "scheduleAdhan" -> {
                    val id = call.argument<Int>("id")
                    val prayerName = call.argument<String>("prayerName")
                    val epochMillis = call.argument<Number>("epochMillis")?.toLong()

                    if (id == null || prayerName == null || epochMillis == null) {
                        result.error("INVALID_ARGS", "Missing id, prayerName, or epochMillis", null)
                    } else {
                        val appContext = applicationContext
                        alarmExecutor.execute {
                            AdhanScheduler.schedule(appContext, id, prayerName, epochMillis)
                            mainHandler.post { result.success(true) }
                        }
                    }
                }

                "cancelAdhan" -> {
                    val id = call.argument<Int>("id")
                    if (id == null) {
                        result.error("INVALID_ARGS", "Missing id", null)
                    } else {
                        val appContext = applicationContext
                        alarmExecutor.execute {
                            AdhanScheduler.cancel(appContext, id)
                            mainHandler.post { result.success(true) }
                        }
                    }
                }

                "stopAdhan" -> {
                    val stopIntent = Intent(applicationContext, AdhanPlaybackService::class.java).apply {
                        action = AdhanPlaybackService.ACTION_STOP_ADHAN
                    }
                    applicationContext.startService(stopIntent)
                    result.success(true)
                }

                "playAdhanNow" -> {
                    val prayerName = call.argument<String>("prayerName") ?: "الصلاة"
                    val serviceIntent = Intent(applicationContext, AdhanPlaybackService::class.java).apply {
                        action = AdhanPlaybackService.ACTION_START_ADHAN
                        putExtra(AdhanScheduler.EXTRA_PRAYER_NAME, prayerName)
                    }
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        applicationContext.startForegroundService(serviceIntent)
                    } else {
                        applicationContext.startService(serviceIntent)
                    }
                    result.success(true)
                }

                "previewAdhan" -> {
                    val soundKey = call.argument<String>("soundKey") ?: "alarm"
                    startPreviewPlayer(soundKey)
                    result.success(true)
                }

                "stopPreview" -> {
                    stopPreviewPlayer()
                    result.success(true)
                }

                "updateWidgets" -> {
                    val appContext = applicationContext
                    alarmExecutor.execute {
                        PrayerWidgetRenderer.updateAllWidgets(appContext)
                        mainHandler.post { result.success(true) }
                    }
                }

                "getAppBuildNumber" -> {
                    try {
                        val pkgInfo = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                            packageManager.getPackageInfo(
                                packageName,
                                PackageManager.PackageInfoFlags.of(0)
                            )
                        } else {
                            @Suppress("DEPRECATION")
                            packageManager.getPackageInfo(packageName, 0)
                        }
                        val versionCode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                            pkgInfo.longVersionCode
                        } else {
                            @Suppress("DEPRECATION")
                            pkgInfo.versionCode.toLong()
                        }
                        result.success(versionCode)
                    } catch (e: Exception) {
                        result.success(0L)
                    }
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun startPreviewPlayer(soundKey: String) {
        stopPreviewPlayer()

        try {
            val resId = AdhanPlaybackService.resolveSoundResId(soundKey)
            val afd = resources.openRawResourceFd(resId)
            previewPlayer = MediaPlayer().apply {
                setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                        .build()
                )
                setDataSource(afd.fileDescriptor, afd.startOffset, afd.length)
                afd.close()
                isLooping = false
                setOnCompletionListener {
                    stopPreviewPlayer()
                    runOnUiThread {
                        adhanChannel?.invokeMethod("onPreviewCompleted", null)
                    }
                }
                setOnErrorListener { _, what, extra ->
                    Log.e(TAG, "Preview MediaPlayer error (what=$what, extra=$extra)")
                    stopPreviewPlayer()
                    runOnUiThread {
                        adhanChannel?.invokeMethod("onPreviewCompleted", null)
                    }
                    true
                }
                prepare()
                start()
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error starting preview MediaPlayer: ${e.message}", e)
            stopPreviewPlayer()
            runOnUiThread {
                adhanChannel?.invokeMethod("onPreviewCompleted", null)
            }
        }
    }

    private fun stopPreviewPlayer() {
        try {
            previewPlayer?.let { player ->
                if (player.isPlaying) {
                    player.stop()
                }
                player.release()
            }
        } catch (e: Exception) {
            Log.w(TAG, "Preview MediaPlayer release warning: ${e.message}")
        } finally {
            previewPlayer = null
        }
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (
            event.action == KeyEvent.ACTION_DOWN &&
            (event.keyCode == KeyEvent.KEYCODE_VOLUME_UP ||
                event.keyCode == KeyEvent.KEYCODE_VOLUME_DOWN) &&
            AdhanPlaybackService.isPlayingAdhan
        ) {
            val stopIntent = Intent(applicationContext, AdhanPlaybackService::class.java).apply {
                action = AdhanPlaybackService.ACTION_STOP_ADHAN
            }
            applicationContext.startService(stopIntent)
            return true
        }
        return super.dispatchKeyEvent(event)
    }

    override fun onPause() {
        stopPreviewPlayer()
        super.onPause()
    }

    override fun onDestroy() {
        stopPreviewPlayer()
        super.onDestroy()
    }
}
