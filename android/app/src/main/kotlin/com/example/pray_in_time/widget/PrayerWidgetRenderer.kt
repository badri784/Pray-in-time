package com.example.pray_in_time.widget

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.Typeface
import android.os.Build
import android.os.SystemClock
import android.text.SpannableString
import android.text.Spanned
import android.text.style.StyleSpan
import android.view.View
import android.widget.RemoteViews
import com.example.pray_in_time.MainActivity
import com.example.pray_in_time.R
import org.json.JSONArray
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

object PrayerWidgetRenderer {
    private const val FLUTTER_PREFS = "FlutterSharedPreferences"
    private const val KEY_THEME = "flutter.app_theme_mode"
    private const val KEY_LOCALE = "flutter.app_locale"
    private const val KEY_WIDGET_DAYS = "flutter.widget_prayer_days"
    private const val NATIVE_SCHEDULES_PREFS = "adhan_native_schedules"

    private val PRAYER_KEYS = listOf("fajr", "dhuhr", "asr", "maghrib", "isha")
    private val PRAYER_NAMES_AR = listOf("الفجر", "الظهر", "العصر", "المغرب", "العشاء")
    private val PRAYER_NAMES_EN = listOf("Fajr", "Dhuhr", "Asr", "Maghrib", "Isha")

    private val COL_IDS = intArrayOf(
        R.id.col_fajr,
        R.id.col_dhuhr,
        R.id.col_asr,
        R.id.col_maghrib,
        R.id.col_isha
    )
    private val LABEL_IDS = intArrayOf(
        R.id.tv_fajr_label,
        R.id.tv_dhuhr_label,
        R.id.tv_asr_label,
        R.id.tv_maghrib_label,
        R.id.tv_isha_label
    )
    private val TIME_IDS = intArrayOf(
        R.id.tv_fajr_time,
        R.id.tv_dhuhr_time,
        R.id.tv_asr_time,
        R.id.tv_maghrib_time,
        R.id.tv_isha_time
    )

    private data class DaySchedule(val timesMillis: LongArray)

    private data class ResolvedWidgetState(
        val nextPrayerIndex: Int,
        val nextPrayerMillis: Long,
        val prevPrayerMillis: Long,
        val activeDayTimes: LongArray?
    )

    fun updateAllWidgets(
        context: Context,
        referenceNowMillis: Long = System.currentTimeMillis()
    ) {
        val manager = AppWidgetManager.getInstance(context)
        val ids4x2 = manager.getAppWidgetIds(
            ComponentName(context, PrayerWidget4x2Provider::class.java)
        )
        if (ids4x2.isNotEmpty()) {
            updateWidgetsForIds(context, manager, ids4x2, isCompact = false, referenceNowMillis)
        }

        val ids2x2 = manager.getAppWidgetIds(
            ComponentName(context, PrayerWidget2x2Provider::class.java)
        )
        if (ids2x2.isNotEmpty()) {
            updateWidgetsForIds(context, manager, ids2x2, isCompact = true, referenceNowMillis)
        }
    }

    fun updateWidgetsForIds(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        isCompact: Boolean,
        referenceNowMillis: Long = System.currentTimeMillis()
    ) {
        val prefs = context.getSharedPreferences(FLUTTER_PREFS, Context.MODE_PRIVATE)
        val isDark = resolveIsDark(context, prefs.getString(KEY_THEME, null))
        val isArabic = resolveIsArabic(prefs.getString(KEY_LOCALE, null))
        val state = resolveWidgetState(context, prefs.getString(KEY_WIDGET_DAYS, null), referenceNowMillis)

        for (appWidgetId in appWidgetIds) {
            val views = buildRemoteViews(
                context = context,
                isCompact = isCompact,
                isDark = isDark,
                isArabic = isArabic,
                state = state,
                nowMillis = System.currentTimeMillis()
            )
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }

    private fun resolveIsDark(context: Context, savedTheme: String?): Boolean {
        return when (savedTheme) {
            "light" -> false
            "dark" -> true
            else -> {
                val nightModeFlags =
                    context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK
                nightModeFlags == Configuration.UI_MODE_NIGHT_YES
            }
        }
    }

    private fun resolveIsArabic(savedLocale: String?): Boolean {
        return when (savedLocale) {
            "ar" -> true
            "en" -> false
            else -> Locale.getDefault().language == "ar"
        }
    }

    private fun resolveWidgetState(
        context: Context,
        daysJson: String?,
        nowMillis: Long
    ): ResolvedWidgetState? {
        val days = parseWidgetDays(daysJson)
        if (days.isNotEmpty()) {
            for (dayIndex in days.indices) {
                val dayTimes = days[dayIndex].timesMillis
                for (prayerIdx in dayTimes.indices) {
                    val prayerTime = dayTimes[prayerIdx]
                    if (prayerTime > nowMillis) {
                        val prevMillis = when {
                            prayerIdx > 0 -> dayTimes[prayerIdx - 1]
                            dayIndex > 0 -> days[dayIndex - 1].timesMillis.last()
                            else -> prayerTime - 8 * 3_600_000L
                        }
                        return ResolvedWidgetState(
                            nextPrayerIndex = prayerIdx,
                            nextPrayerMillis = prayerTime,
                            prevPrayerMillis = prevMillis,
                            activeDayTimes = dayTimes
                        )
                    }
                }
            }
        }

        return resolveFallbackFromNativeSchedules(context, nowMillis)
    }

    private fun parseWidgetDays(daysJson: String?): List<DaySchedule> {
        if (daysJson.isNullOrBlank()) return emptyList()
        return try {
            val jsonArray = JSONArray(daysJson)
            val result = ArrayList<DaySchedule>(jsonArray.length())
            for (i in 0 until jsonArray.length()) {
                val obj = jsonArray.getJSONObject(i)
                val times = LongArray(PRAYER_KEYS.size) { idx ->
                    obj.getLong(PRAYER_KEYS[idx])
                }
                result.add(DaySchedule(times))
            }
            result
        } catch (_: Exception) {
            emptyList()
        }
    }

    private fun resolveFallbackFromNativeSchedules(
        context: Context,
        nowMillis: Long
    ): ResolvedWidgetState? {
        val nativePrefs = context.getSharedPreferences(NATIVE_SCHEDULES_PREFS, Context.MODE_PRIVATE)
        var earliestMillis = Long.MAX_VALUE
        var earliestKey = -1

        for ((key, value) in nativePrefs.all) {
            val alarmId = key.toIntOrNull() ?: continue
            val jsonStr = value as? String ?: continue
            try {
                val epochMillis = JSONObject(jsonStr).getLong("epochMillis")
                if (epochMillis > nowMillis && epochMillis < earliestMillis) {
                    earliestMillis = epochMillis
                    earliestKey = alarmId % 10
                }
            } catch (_: Exception) {
            }
        }

        if (earliestMillis == Long.MAX_VALUE) return null
        val prayerIdx = when (earliestKey) {
            0 -> 0
            2 -> 1
            3 -> 2
            4 -> 3
            5 -> 4
            else -> 0
        }
        return ResolvedWidgetState(
            nextPrayerIndex = prayerIdx,
            nextPrayerMillis = earliestMillis,
            prevPrayerMillis = earliestMillis - 6 * 3_600_000L,
            activeDayTimes = null
        )
    }

    private fun buildRemoteViews(
        context: Context,
        isCompact: Boolean,
        isDark: Boolean,
        isArabic: Boolean,
        state: ResolvedWidgetState?,
        nowMillis: Long
    ): RemoteViews {
        val layoutRes = when {
            isCompact && isArabic -> R.layout.widget_prayer_2x2_ar
            isCompact && !isArabic -> R.layout.widget_prayer_2x2_en
            !isCompact && isArabic -> R.layout.widget_prayer_4x2_ar
            else -> R.layout.widget_prayer_4x2_en
        }

        val views = RemoteViews(context.packageName, layoutRes)

        val accentColor = if (isDark) 0xFFF5A623.toInt() else 0xFF0E4128.toInt()
        val primaryText = if (isDark) 0xFFFFFFFF.toInt() else 0xFF17281F.toInt()
        val secondaryText = if (isDark) 0xFF8E9AAF.toInt() else 0xFF6E7A6E.toInt()
        val upcomingLabel = if (isDark) 0xE6FFFFFF.toInt() else 0xFF17281F.toInt()
        val passedLabel = if (isDark) 0x66FFFFFF.toInt() else 0x806E7A6E.toInt()
        val passedTime = if (isDark) 0x59FFFFFF.toInt() else 0x736E7A6E.toInt()
        val dividerColor = if (isDark) 0x1FFFFFFF else 0xFFEAE5DA.toInt()

        views.setInt(
            R.id.widget_root,
            "setBackgroundResource",
            if (isDark) R.drawable.widget_bg_dark else R.drawable.widget_bg_light
        )
        views.setOnClickPendingIntent(R.id.widget_root, createOpenAppPendingIntent(context))

        views.setTextViewText(
            R.id.tv_next_label,
            if (isArabic) "الصلاة القادمة" else "Next Prayer"
        )
        views.setTextColor(R.id.tv_next_label, accentColor)
        views.setTextColor(R.id.tv_next_prayer_name, primaryText)
        views.setTextColor(R.id.tv_next_prayer_time, secondaryText)
        views.setTextColor(R.id.chronometer_countdown, accentColor)

        if (!isCompact) {
            views.setTextViewText(
                R.id.tv_remaining_caption,
                if (isArabic) "متبقي على الأذان" else "Until Adhan"
            )
            views.setTextColor(R.id.tv_remaining_caption, secondaryText)
            views.setInt(R.id.tv_divider, "setBackgroundColor", dividerColor)
        }

        val names = if (isArabic) PRAYER_NAMES_AR else PRAYER_NAMES_EN
        val timeLocale = Locale(if (isArabic) "ar" else "en")
        val heroTimeFormatter = SimpleDateFormat("h:mm a", timeLocale)
        val compactTimeFormatter = SimpleDateFormat("h:mm", timeLocale)

        if (state == null) {
            views.setTextViewText(
                R.id.tv_next_prayer_name,
                if (isArabic) "صلاتي في وقتها" else "Pray in Time"
            )
            views.setTextViewText(
                R.id.tv_next_prayer_time,
                if (isArabic) "افتح التطبيق لتحديد الموقع" else "Open app to set location"
            )
            views.setChronometer(
                R.id.chronometer_countdown,
                SystemClock.elapsedRealtime(),
                "--:--",
                false
            )
            if (isCompact) {
                configureCompactProgress(views, isDark, 0)
            } else {
                bindEmptyPrayerRow(views, names, upcomingLabel, secondaryText)
            }
            return views
        }

        views.setTextViewText(R.id.tv_next_prayer_name, names[state.nextPrayerIndex])
        views.setTextViewText(
            R.id.tv_next_prayer_time,
            formatHeroTime(heroTimeFormatter, state.nextPrayerMillis, isArabic)
        )

        val remainingMillis = (state.nextPrayerMillis - nowMillis).coerceAtLeast(0L)
        val base = SystemClock.elapsedRealtime() + remainingMillis
        views.setChronometer(R.id.chronometer_countdown, base, null, true)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            views.setChronometerCountDown(R.id.chronometer_countdown, true)
        }

        if (isCompact) {
            val totalSpan = (state.nextPrayerMillis - state.prevPrayerMillis).coerceAtLeast(1L)
            val elapsed = (nowMillis - state.prevPrayerMillis).coerceIn(0L, totalSpan)
            val progress = ((elapsed.toDouble() / totalSpan.toDouble()) * 1000.0)
                .toInt()
                .coerceIn(0, 1000)
            configureCompactProgress(views, isDark, progress)
        } else {
            val dayTimes = state.activeDayTimes
            for (i in 0 until 5) {
                val labelText = names[i]
                val timeText = if (dayTimes != null) {
                    compactTimeFormatter.format(Date(dayTimes[i]))
                } else {
                    "--:--"
                }

                val isNext = i == state.nextPrayerIndex
                val isPassed = dayTimes != null && i < state.nextPrayerIndex

                if (isNext) {
                    views.setInt(
                        COL_IDS[i],
                        "setBackgroundResource",
                        if (isDark) R.drawable.widget_pill_dark else R.drawable.widget_pill_light
                    )
                    views.setTextViewText(LABEL_IDS[i], boldText(labelText))
                    views.setTextViewText(TIME_IDS[i], boldText(timeText))
                    views.setTextColor(LABEL_IDS[i], accentColor)
                    views.setTextColor(TIME_IDS[i], accentColor)
                } else {
                    views.setInt(COL_IDS[i], "setBackgroundColor", Color.TRANSPARENT)
                    views.setTextViewText(LABEL_IDS[i], labelText)
                    views.setTextViewText(TIME_IDS[i], timeText)
                    views.setTextColor(
                        LABEL_IDS[i],
                        if (isPassed) passedLabel else upcomingLabel
                    )
                    views.setTextColor(
                        TIME_IDS[i],
                        if (isPassed) passedTime else secondaryText
                    )
                }
            }
        }

        return views
    }

    private fun configureCompactProgress(views: RemoteViews, isDark: Boolean, progress: Int) {
        if (isDark) {
            views.setViewVisibility(R.id.progress_next_prayer_dark, View.VISIBLE)
            views.setViewVisibility(R.id.progress_next_prayer_light, View.GONE)
            views.setProgressBar(R.id.progress_next_prayer_dark, 1000, progress, false)
        } else {
            views.setViewVisibility(R.id.progress_next_prayer_dark, View.GONE)
            views.setViewVisibility(R.id.progress_next_prayer_light, View.VISIBLE)
            views.setProgressBar(R.id.progress_next_prayer_light, 1000, progress, false)
        }
    }

    private fun bindEmptyPrayerRow(
        views: RemoteViews,
        names: List<String>,
        labelColor: Int,
        timeColor: Int
    ) {
        for (i in 0 until 5) {
            views.setInt(COL_IDS[i], "setBackgroundColor", Color.TRANSPARENT)
            views.setTextViewText(LABEL_IDS[i], names[i])
            views.setTextViewText(TIME_IDS[i], "--:--")
            views.setTextColor(LABEL_IDS[i], labelColor)
            views.setTextColor(TIME_IDS[i], timeColor)
        }
    }

    private fun formatHeroTime(
        formatter: SimpleDateFormat,
        epochMillis: Long,
        isArabic: Boolean
    ): String {
        val raw = formatter.format(Date(epochMillis))
        if (!isArabic) return raw
        return raw.replace("AM", "ص").replace("PM", "م")
    }

    private fun boldText(text: String): CharSequence {
        return SpannableString(text).apply {
            setSpan(StyleSpan(Typeface.BOLD), 0, text.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
        }
    }

    private fun createOpenAppPendingIntent(context: Context): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        return PendingIntent.getActivity(
            context,
            8801,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }
}
