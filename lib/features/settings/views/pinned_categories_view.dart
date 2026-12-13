import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/pinned_categories_view_body.dart';

class PinnedCategoriesView extends StatelessWidget {
  const PinnedCategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PinnedCategoriesCubit(HiveService.instance)..load(),
      child: Scaffold(
        appBar: CustomAppBar(title: context.l10n.pinnedCategoriesTitle),
        body: SafeArea(
          bottom: false,
          child: PinnedCategoriesViewBody(),
        ),
      ),
    );
  }
}
