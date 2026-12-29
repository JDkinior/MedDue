package com.meditime.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class MediTimeQuickWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.meditime_quick_widget).apply {
                val medName = widgetData.getString("next_dose_med_name", null) ?: "Todo al día"
                val doseTime = widgetData.getString("next_dose_time", null) ?: "--:--"
                val doseDetail = widgetData.getString("next_dose_detail", null) ?: "Sin dosis pendientes hoy"
                val docId = widgetData.getString("next_dose_doc_id", null) ?: ""
                val doseIsoTime = widgetData.getString("next_dose_iso_time", null) ?: ""
                val presentation = widgetData.getString("next_dose_presentation", null) ?: ""

                val parts = doseTime.trim().split(Regex("\\s+"), limit = 2)
                val timeMain = parts.getOrNull(0) ?: "--:--"
                val timePeriod = parts.getOrNull(1)?.replace(".", "")?.trim()?.uppercase() ?: ""

                setTextViewText(R.id.quick_widget_med_name, medName)
                setTextViewText(R.id.quick_widget_time_main, timeMain)
                if (timePeriod.isNotEmpty()) {
                    setTextViewText(R.id.quick_widget_time_period, timePeriod)
                    setViewVisibility(R.id.quick_widget_time_period, View.VISIBLE)
                } else {
                    setViewVisibility(R.id.quick_widget_time_period, View.GONE)
                }

                setTextViewText(R.id.quick_widget_med_detail, doseDetail)
                setImageViewResource(
                    R.id.quick_widget_presentation_icon,
                    WidgetIconHelper.iconForPresentation(presentation)
                )

                val launchIntent = HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java)
                setOnClickPendingIntent(R.id.quick_widget_root, launchIntent)

                val hasPendingDose = docId.isNotEmpty() && doseIsoTime.isNotEmpty()

                if (hasPendingDose) {
                    setViewVisibility(R.id.quick_widget_time_column, View.VISIBLE)
                    setViewVisibility(R.id.quick_widget_presentation_icon, View.VISIBLE)
                    setViewVisibility(R.id.quick_widget_done_badge, View.GONE)
                } else {
                    setViewVisibility(R.id.quick_widget_time_column, View.GONE)
                    setViewVisibility(R.id.quick_widget_presentation_icon, View.GONE)
                    setViewVisibility(R.id.quick_widget_done_badge, View.VISIBLE)
                }
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
