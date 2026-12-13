import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/data/models/pie_chart_item.dart';

class ReportsPieChartLegend extends StatelessWidget {
  const ReportsPieChartLegend({
    super.key,
    required this.items,
    required this.touchedIndex,
  });

  final List<PieChartItem> items;
  final int touchedIndex;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxItemWidth = constraints.maxWidth;

        return Wrap(
          spacing: 16,
          runSpacing: 10,
          alignment: WrapAlignment.start,
          children: items.asMap().entries.map((entry) {
            final isSelected = entry.key == touchedIndex;
            final item = entry.value;

            return ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxItemWidth),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: item.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: CustomText(
                      context.localizedCategoryTitle(item.title),
                      maxLines: 1,
                      color: isSelected ? palette.primary : palette.text,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected ? palette.primary : palette.text,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
