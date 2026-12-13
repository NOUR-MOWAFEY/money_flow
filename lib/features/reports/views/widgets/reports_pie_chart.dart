import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/data/models/pie_chart_item.dart';
import 'package:money_flow/features/reports/views/widgets/reports_card.dart';
import 'package:money_flow/features/reports/views/widgets/reports_pie_chart_legend.dart';

class ReportsPieChart extends StatefulWidget {
  const ReportsPieChart({super.key, this.items});

  final List<PieChartItem>? items;

  @override
  State<ReportsPieChart> createState() => _ReportsPieChartState();
}

class _ReportsPieChartState extends State<ReportsPieChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final chartItems = widget.items ?? const [];
    final hasData = chartItems.isNotEmpty;

    return ReportsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            context.l10n.reportsSpendingBreakdown,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: context.palette.text,
            ),
          ),
          const SizedBox(height: 20),
          if (!hasData)
            SizedBox(
              height: 180,
              child: Center(
                child: CustomText(
                  context.l10n.reportsNoExpensesPeriod,
                  style: TextStyle(
                    color: context.palette.textMuted,
                    fontSize: 14,
                  ),
                ),
              ),
            )
          else ...[
            SizedBox(
              height: 180,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (event, pieTouchResponse) {
                      final nextIndex =
                          (!event.isInterestedForInteractions ||
                              pieTouchResponse == null ||
                              pieTouchResponse.touchedSection == null)
                          ? -1
                          : pieTouchResponse
                                .touchedSection!
                                .touchedSectionIndex;
                      if (touchedIndex != nextIndex) {
                        setState(() {
                          touchedIndex = nextIndex;
                        });
                      }
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  sectionsSpace: 3,
                  centerSpaceRadius: 42,
                  sections: _buildSections(chartItems),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ReportsPieChartLegend(items: chartItems, touchedIndex: touchedIndex),
          ],
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildSections(List<PieChartItem> items) {
    return List.generate(items.length, (i) {
      final isTouched = i == touchedIndex;
      final item = items[i];

      return PieChartSectionData(
        color: item.color,
        value: item.value,
        title: context.localizeDigits('${item.value.toInt()}%'),
        radius: isTouched ? 58.0 : 50.0,
        titleStyle: TextStyle(
          fontSize: isTouched ? 16.0 : 12.0,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: const [Shadow(color: Colors.black45, blurRadius: 2)],
        ),
      );
    });
  }
}
