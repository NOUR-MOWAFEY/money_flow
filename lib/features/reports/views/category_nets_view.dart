import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/view_models/category_nets_cubit/category_nets_cubit.dart';
import 'package:money_flow/features/reports/views/widgets/category_nets_view_body.dart';

class CategoryNetsView extends StatelessWidget {
  const CategoryNetsView({
    super.key,
    this.initialPeriod = ReportPeriod.weekly,
  });

  final ReportPeriod initialPeriod;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoryNetsCubit(
        HiveService(),
        initialPeriod: initialPeriod,
      ),
      child: Scaffold(
        appBar: CustomAppBar(title: context.l10n.reportsCategoryNetsTitle),
        body: const SafeArea(child: CategoryNetsViewBody()),
      ),
    );
  }
}
