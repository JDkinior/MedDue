package com.meditime.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class MediTimeMiniWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.meditime_mini_widget).apply {
                val doseTime = widgetData.getString("next_dose_time", null) ?: "--:--"
                val docId = widgetData.getString("next_dose_doc_id", null) ?: ""
                val doseIsoTime = widgetData.getString("next_dose_iso_time", null) ?: ""
                val presentation = widgetData.getString("next_dose_presentation", null) ?: ""

                setImageViewResource(
                    R.id.mini_widget_icon,
                    WidgetIconHelper.iconForPresentation(presentation)
                )

                val parts = doseTime.trim().split(Regex("\\s+"), limit = 2)
                val timeMain = parts.getOrNull(0) ?: "--:--"
                val rawPeriod = parts.getOrNull(1)?.trim()?.uppercase() ?: ""

                setTextViewText(R.id.mini_widget_time, timeMain)
                if (rawPeriod.isNotEmpty()) {
                    setTextViewText(R.id.mini_widget_period, rawPeriod)
                    setViewVisibility(R.id.mini_widget_period, View.VISIBLE)
                } else {
                    setViewVisibility(R.id.mini_widget_period, View.GONE)
                }

                val launchIntent = HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java)
                setOnClickPendingIntent(R.id.mini_widget_root, launchIntent)

                val hasPendingDose = docId.isNotEmpty() && doseIsoTime.isNotEmpty()
                if (hasPendingDose) {
                    setViewVisibility(R.id.mini_widget_pending_group, View.VISIBLE)
                    setViewVisibility(R.id.mini_widget_done_group, View.GONE)
                } else {
                    setViewVisibility(R.id.mini_widget_pending_group, View.GONE)
                    setViewVisibility(R.id.mini_widget_done_group, View.VISIBLE)
                }
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
