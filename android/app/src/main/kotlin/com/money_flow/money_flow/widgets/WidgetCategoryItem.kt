package com.money_flow.money_flow.widgets

import org.json.JSONArray
import org.json.JSONObject

data class WidgetCategoryItem(
    val title: String,
    val isExpense: Boolean,
    val color: Int,
    val iconColor: Int,
    val containerColor: Int,
    val iconPath: String
) {
    fun toJson(): JSONObject = JSONObject()
        .put("title", title)
        .put("isExpense", isExpense)
        .put("color", color)
        .put("iconColor", iconColor)
        .put("containerColor", containerColor)
        .put("iconPath", iconPath)

    companion object {
        fun defaults(): List<WidgetCategoryItem> = listOf(
            defaultItem("Food"),
            defaultItem("Transport"),
            defaultItem("Shopping"),
            defaultItem("Bills")
        )

        private fun defaultItem(title: String) = WidgetCategoryItem(
            title = title,
            isExpense = true,
            color = WidgetConstants.DEFAULT_PRIMARY_COLOR,
            iconColor = WidgetConstants.DEFAULT_ICON_COLOR,
            containerColor = WidgetConstants.DEFAULT_TILE_CONTAINER,
            iconPath = ""
        )

        fun fromRawList(raw: List<*>): JSONArray {
            val array = JSONArray()
            for (item in raw) {
                val map = item as? Map<*, *> ?: continue
                val title = map["title"] as? String ?: continue
                array.put(
                    WidgetCategoryItem(
                        title = title,
                        isExpense = map["isExpense"] as? Boolean ?: true,
                        color = (map["color"] as? Number)?.toInt()
                            ?: WidgetConstants.DEFAULT_PRIMARY_COLOR,
                        iconColor = (map["iconColor"] as? Number)?.toInt()
                            ?: WidgetConstants.DEFAULT_ICON_COLOR,
                        containerColor = (map["containerColor"] as? Number)?.toInt()
                            ?: WidgetConstants.DEFAULT_TILE_CONTAINER,
                        iconPath = map["iconPath"] as? String ?: ""
                    ).toJson()
                )
            }
            return array
        }

        fun parseList(rawJson: String?): List<WidgetCategoryItem> {
            if (rawJson.isNullOrBlank()) return defaults()
            return try {
                val array = JSONArray(rawJson)
                val items = mutableListOf<WidgetCategoryItem>()
                for (i in 0 until array.length()) {
                    val obj = array.optJSONObject(i) ?: continue
                    val title = obj.optString("title", "").trim()
                    if (title.isEmpty()) continue
                    items.add(
                        WidgetCategoryItem(
                            title = title,
                            isExpense = obj.optBoolean("isExpense", true),
                            color = obj.optInt("color", WidgetConstants.DEFAULT_PRIMARY_COLOR),
                            iconColor = obj.optInt("iconColor", WidgetConstants.DEFAULT_ICON_COLOR),
                            containerColor = obj.optInt(
                                "containerColor",
                                WidgetConstants.DEFAULT_TILE_CONTAINER
                            ),
                            iconPath = obj.optString("iconPath", "")
                        )
                    )
                }
                items
            } catch (_: Exception) {
                emptyList()
            }
        }
    }
}
