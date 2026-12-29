package com.meditime.app

import android.content.Context
import android.content.Intent
import android.view.View
import android.widget.RemoteViews
import android.widget.RemoteViewsService
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONArray

class MediTimeDoseListService : RemoteViewsService() {
    override fun onGetViewFactory(intent: Intent): RemoteViewsFactory {
        return DoseListRemoteViewsFactory(applicationContext)
    }
}

private data class DoseListItem(
    val docId: String,
    val medName: String,
    val time: String,
    val detail: String,
    val presentation: String,
    val isoTime: String
)

private class DoseListRemoteViewsFactory(
    private val context: Context
) : RemoteViewsService.RemoteViewsFactory {

    private var items: List<DoseListItem> = emptyList()

    override fun onCreate() {
        loadItems()
    }

    override fun onDataSetChanged() {
        loadItems()
    }

    private fun loadItems() {
        val prefs = HomeWidgetPlugin.getData(context)
        val jsonStr = prefs.getString("pending_doses_json", null)
        val parsed = mutableListOf<DoseListItem>()

        if (!jsonStr.isNullOrBlank()) {
            try {
                val arr = JSONArray(jsonStr)
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    parsed.add(
                        DoseListItem(
                            docId = obj.optString("docId", ""),
                            medName = obj.optString("medName", "Medicamento"),
                            time = obj.optString("time", "--:--"),
                            detail = obj.optString("detail", ""),
                            presentation = obj.optString("presentation", ""),
                            isoTime = obj.optString("isoTime", "")
                        )
                    )
                }
            } catch (_: Exception) {
                parsed.clear()
            }
        }

        if (parsed.isEmpty()) {
            val docId = prefs.getString("next_dose_doc_id", null) ?: ""
            val isoTime = prefs.getString("next_dose_iso_time", null) ?: ""
            if (docId.isNotEmpty() && isoTime.isNotEmpty()) {
                parsed.add(
                    DoseListItem(
                        docId = docId,
                        medName = prefs.getString("next_dose_med_name", null) ?: "Medicamento",
                        time = prefs.getString("next_dose_time", null) ?: "--:--",
                        detail = prefs.getString("next_dose_detail", null) ?: "",
                        presentation = prefs.getString("next_dose_presentation", null) ?: "",
                        isoTime = isoTime
                    )
                )
            }
        }

        items = parsed
    }

    override fun onDestroy() {
        items = emptyList()
    }

    override fun getCount(): Int = items.size

    override fun getViewAt(position: Int): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.meditime_dose_widget_item)
        if (position < 0 || position >= items.size) return views

        val item = items[position]
        val parts = item.time.trim().split(Regex("\\s+"), limit = 2)
        val timeMain = parts.getOrNull(0) ?: "--:--"
        val timePeriod = parts.getOrNull(1)?.replace(".", "")?.trim()?.uppercase() ?: ""

        views.setTextViewText(R.id.item_time_main, timeMain)
        if (timePeriod.isNotEmpty()) {
            views.setTextViewText(R.id.item_time_period, timePeriod)
            views.setViewVisibility(R.id.item_time_period, View.VISIBLE)
        } else {
            views.setViewVisibility(R.id.item_time_period, View.GONE)
        }

        views.setTextViewText(R.id.item_med_name, item.medName)
        views.setTextViewText(R.id.item_dose_detail, item.detail)
        views.setImageViewResource(
            R.id.item_presentation_icon,
            WidgetIconHelper.iconForPresentation(item.presentation)
        )

        views.setOnClickFillInIntent(R.id.dose_item_root, Intent())
        return views
    }

    override fun getLoadingView(): RemoteViews? = null

    override fun getViewTypeCount(): Int = 1

    override fun getItemId(position: Int): Long = position.toLong()

    override fun hasStableIds(): Boolean = false
}
