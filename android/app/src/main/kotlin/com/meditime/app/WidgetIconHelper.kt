package com.meditime.app

object WidgetIconHelper {
    fun iconForPresentation(presentation: String?): Int {
        val clean = presentation?.lowercase()?.trim() ?: ""
        return when {
            clean.contains("capsul") || clean.contains("cápsul") -> R.drawable.ic_pill_blue
            clean.contains("comprim") ||
                clean.contains("gragea") ||
                clean.contains("tablet") ||
                clean.contains("pastill") ||
                clean.contains("dragee") -> R.drawable.ic_med_tablet
            clean.contains("sobre") ||
                clean.contains("sachet") ||
                clean.contains("envelope") ||
                clean.contains("pouch") ||
                clean.contains("packet") -> R.drawable.ic_med_sachet
            clean.contains("jarabe") ||
                clean.contains("syrup") ||
                clean.contains("xarope") -> R.drawable.ic_med_syrup
            clean.contains("gota") ||
                clean.contains("drop") ||
                clean.contains("emuls") -> R.drawable.ic_med_drop
            clean.contains("suspens") -> R.drawable.ic_med_suspension
            else -> R.drawable.ic_pill_blue
        }
    }
}
