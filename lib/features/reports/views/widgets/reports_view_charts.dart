import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/reports/view_models/reports_cubit/reports_cubit.dart';
import 'package:money_flow/features/reports/views/widgets/reports_bar_chart.dart';
import 'package:money_flow/features/reports/views/widgets/reports_category_nets_card.dart';
import 'package:money_flow/features/reports/views/widgets/reports_failure_body.dart';
import 'package:money_flow/features/reports/views/widgets/reports_highlights_card.dart';
import 'package:money_flow/features/reports/views/widgets/reports_loading_body.dart';
import 'package:money_flow/features/reports/views/widgets/reports_pie_chart.dart';
import 'package:money_flow/features/reports/views/widgets/reports_summary_grid.dart';

class ReportsViewCharts extends StatelessWidget {
  const ReportsViewCharts({super.key, required this.state});

  final ReportsState state;

  @override
  Widget build(BuildContext context) {
    if (state is ReportsSuccess) {
      final successState = state as ReportsSuccess;
      return Column(
        children: [
          ReportsSummaryGrid(
            statistics: successState.statistics,
            currency: successState.currency,
          ),
          const SizedBox(height: AppDimensions.chartSpacing),
          ReportsPieChart(items: successState.pieItems),
          const SizedBox(height: AppDimensions.chartSpacing),
          ReportsCategoryNetsCard(
            items: successState.categoryNets,
            currency: successState.currency,
            selectedPeriod: successState.selectedPeriod,
          ),
          const SizedBox(height: AppDimensions.chartSpacing),
          ReportsBarChart(data: successState.barData),
          const SizedBox(height: AppDimensions.chartSpacing),
          ReportsHighlightsCard(
            statistics: successState.statistics,
            currency: successState.currency,
          ),
        ],
      );
    } else if (state is ReportsFailure) {
      return ReportsFailureBody(message: (state as ReportsFailure).message);
    }
    return const ReportsLoadingBody();
  }
}
