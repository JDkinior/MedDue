package com.meditime.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

class MediTimeMidiWidgetProvider : HomeWidgetProvider() {

    private fun minutesUntilDose(isoTime: String): Long? {
        if (isoTime.length < 19) return null
        return try {
            val parser = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US)
            val parsed = parser.parse(isoTime.substring(0, 19)) ?: return null
            (parsed.time - System.currentTimeMillis()) / 60000L
        } catch (_: Exception) {
            null
        }
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val currentHour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY)

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.meditime_midi_widget).apply {
                val doseTime = widgetData.getString("next_dose_time", null) ?: "--:--"
                val miniCount = widgetData.getString("widget_mini_count", null) ?: "0/0"
                val docId = widgetData.getString("next_dose_doc_id", null) ?: ""
                val doseIsoTime = widgetData.getString("next_dose_iso_time", null) ?: ""

                val countParts = miniCount.split("/")
                val tomadas = countParts.getOrNull(0)?.trim()?.toIntOrNull() ?: 0
                val total = countParts.getOrNull(1)?.trim()?.toIntOrNull() ?: 0
                val hasPendingDose = docId.isNotEmpty() && doseIsoTime.isNotEmpty()

                if (hasPendingDose) {
                    val minutesUntil = minutesUntilDose(doseIsoTime)
                    val bgRes = if (minutesUntil != null && minutesUntil < -5) {
                        R.drawable.meditime_midi_widget_urgent_bg
                    } else {
                        R.drawable.meditime_midi_widget_pending_bg
                    }
                    val message = when {
                        minutesUntil != null && minutesUntil < -5 -> "¡Aún estás a tiempo!"
                        minutesUntil != null && minutesUntil <= 30 -> "¡Ya casi es hora!"
                        tomadas > 0 -> "¡Vas súper bien!"
                        currentHour < 12 -> "¡Buen día!"
                        currentHour < 19 -> "¡No la olvides!"
                        else -> "Antes de dormir"
                    }

                    setInt(R.id.midi_widget_root, "setBackgroundResource", bgRes)
                    setTextViewText(R.id.midi_widget_message, message)
                    setTextViewText(R.id.midi_widget_pill, doseTime)
                } else if (total > 0) {
                    setInt(
                        R.id.midi_widget_root,
                        "setBackgroundResource",
                        R.drawable.meditime_midi_widget_done_bg
                    )
                    setTextViewText(R.id.midi_widget_message, "¡Lo lograste!")
                    setTextViewText(R.id.midi_widget_pill, "$tomadas/$total hoy")
                } else {
                    setInt(
                        R.id.midi_widget_root,
                        "setBackgroundResource",
                        R.drawable.meditime_midi_widget_pending_bg
                    )
                    setTextViewText(R.id.midi_widget_message, "¡Hola! Soy Midi")
                    setTextViewText(R.id.midi_widget_pill, "Pregúntame")
                }

                val midiUri = Uri.parse("meditime://midi_chat")
                val midiIntent = HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java,
                    midiUri
                )
                setOnClickPendingIntent(R.id.midi_widget_root, midiIntent)
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
