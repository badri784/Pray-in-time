package com.example.pray_in_time.widget

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context

class PrayerWidget4x2Provider : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        PrayerWidgetRenderer.updateWidgetsForIds(
            context = context,
            appWidgetManager = appWidgetManager,
            appWidgetIds = appWidgetIds,
            isCompact = false
        )
    }

    override fun onEnabled(context: Context) {
        super.onEnabled(context)
        PrayerWidgetRenderer.updateAllWidgets(context)
    }
}
