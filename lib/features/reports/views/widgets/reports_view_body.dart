import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/view_header.dart';
import 'package:money_flow/features/reports/view_models/reports_cubit/reports_cubit.dart';
import 'package:money_flow/features/reports/views/widgets/reports_animated_toggle.dart';
import 'package:money_flow/features/reports/views/widgets/reports_view_charts.dart';

class ReportsViewBody extends StatelessWidget {
  const ReportsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.viewPadding,
      ),
      child: ListView(
        children: [
          ViewHeader(title: context.l10n.reportsTitle),

          BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              final reportsCubit = context.read<ReportsCubit>();

              return Column(
                children: [
                  Center(
                    child: ReportsAnimatedToggle(
                      selectedPeriod: reportsCubit.selectedPeriod,
                      onChange: reportsCubit.changePeriod,
                    ),
                  ),

                  const SizedBox(height: 24),

                  ReportsViewCharts(state: state),
                ],
              );
            },
          ),

          const SizedBox(height: AppDimensions.viewBottomSpace),
        ],
      ),
    );
  }
}
