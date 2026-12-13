package com.money_flow.money_flow.widgets

import org.json.JSONArray
import org.json.JSONObject
import java.util.Locale

data class WidgetCategoryItem(
    val title: String,
    val displayTitle: String = title,
    val isExpense: Boolean,
    val color: Int,
    val iconColor: Int,
    val containerColor: Int,
    val iconPath: String
) {
    fun toJson(): JSONObject = JSONObject()
        .put("title", title)
        .put("displayTitle", displayTitle)
        .put("isExpense", isExpense)
        .put("color", color)
        .put("iconColor", iconColor)
        .put("containerColor", containerColor)
        .put("iconPath", iconPath)

    companion object {
        fun defaults(): List<WidgetCategoryItem> {
            val isAr = Locale.getDefault().language == "ar"
            return listOf(
                defaultItem("Food", if (isAr) "طعام" else "Food"),
                defaultItem("Transport", if (isAr) "مواصلات" else "Transport"),
                defaultItem("Shopping", if (isAr) "تسوق" else "Shopping"),
                defaultItem("Bills", if (isAr) "فواتير" else "Bills")
            )
        }

        private fun defaultItem(title: String, displayTitle: String = title) = WidgetCategoryItem(
            title = title,
            displayTitle = displayTitle,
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
                val displayTitle = (map["displayTitle"] as? String)
                    ?.takeIf { it.isNotBlank() }
                    ?: title
                array.put(
                    WidgetCategoryItem(
                        title = title,
                        displayTitle = displayTitle,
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
                    val displayTitle = obj.optString("displayTitle", "").trim()
                        .ifEmpty { title }
                    items.add(
                        WidgetCategoryItem(
                            title = title,
                            displayTitle = displayTitle,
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
