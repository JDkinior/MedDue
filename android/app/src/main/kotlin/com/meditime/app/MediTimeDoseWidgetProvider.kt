package com.meditime.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.net.Uri
import android.os.Build
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetBackgroundIntent
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class MediTimeDoseWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.meditime_dose_widget).apply {
                val docId = widgetData.getString("next_dose_doc_id", null) ?: ""
                val doseIsoTime = widgetData.getString("next_dose_iso_time", null) ?: ""

                val launchIntent = HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java)
                setOnClickPendingIntent(R.id.widget_root, launchIntent)

                val hasPendingDose = docId.isNotEmpty() && doseIsoTime.isNotEmpty()

                if (hasPendingDose) {
                    setViewVisibility(R.id.widget_doses_container, View.VISIBLE)
                    setViewVisibility(R.id.widget_actions_container, View.VISIBLE)
                    setViewVisibility(R.id.widget_done_container, View.GONE)

                    val serviceIntent = Intent(context, MediTimeDoseListService::class.java).apply {
                        putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId)
                        data = Uri.parse(toUri(Intent.URI_INTENT_SCHEME))
                    }
                    setRemoteAdapter(R.id.widget_doses_list, serviceIntent)

                    val templateIntent = Intent(context, MainActivity::class.java)
                    val templateFlags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE
                    } else {
                        PendingIntent.FLAG_UPDATE_CURRENT
                    }
                    val templatePendingIntent = PendingIntent.getActivity(
                        context,
                        appWidgetId,
                        templateIntent,
                        templateFlags
                    )
                    setPendingIntentTemplate(R.id.widget_doses_list, templatePendingIntent)

                    val encodedDocId = Uri.encode(docId)
                    val encodedTime = Uri.encode(doseIsoTime)

                    val takeUri = Uri.parse("meditime://take_dose?docId=$encodedDocId&doseTime=$encodedTime")
                    val takeIntent = HomeWidgetBackgroundIntent.getBroadcast(context, takeUri)
                    setOnClickPendingIntent(R.id.widget_btn_take_dose, takeIntent)

                    val postponeUri = Uri.parse("meditime://postpone_dose?docId=$encodedDocId&doseTime=$encodedTime")
                    val postponeIntent = HomeWidgetBackgroundIntent.getBroadcast(context, postponeUri)
                    setOnClickPendingIntent(R.id.widget_btn_postpone_dose, postponeIntent)

                    val skipUri = Uri.parse("meditime://skip_dose?docId=$encodedDocId&doseTime=$encodedTime")
                    val skipIntent = HomeWidgetBackgroundIntent.getBroadcast(context, skipUri)
                    setOnClickPendingIntent(R.id.widget_btn_skip_dose, skipIntent)
                } else {
                    setViewVisibility(R.id.widget_doses_container, View.GONE)
                    setViewVisibility(R.id.widget_actions_container, View.GONE)
                    setViewVisibility(R.id.widget_done_container, View.VISIBLE)
                }
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
            appWidgetManager.notifyAppWidgetViewDataChanged(appWidgetId, R.id.widget_doses_list)
        }
    }
}
