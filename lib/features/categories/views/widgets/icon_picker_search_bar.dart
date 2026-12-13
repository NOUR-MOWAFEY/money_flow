import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_search_bar.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';

/// Search input for filtering category icons in the picker dialog.
class IconPickerSearchBar extends StatelessWidget {
  const IconPickerSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSearchBar(
      hint: context.l10n.catSearchIconsHint,
      onChanged: context.read<NewCategoryCubit>().searchIcons,
    );
  }
}
