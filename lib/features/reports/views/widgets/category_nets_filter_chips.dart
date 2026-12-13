import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/view_models/category_nets_cubit/category_nets_cubit.dart';

class CategoryNetsFilterChips extends StatelessWidget {
  const CategoryNetsFilterChips({super.key, required this.selectedFilter});

  final CategoryNetFilter selectedFilter;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: CategoryNetFilter.values.map((filter) {
        final isSelected = filter == selectedFilter;
        return Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: ChoiceChip(
            label: Text(filter.localizedLabel(context.l10n)),
            selected: isSelected,
            showCheckmark: false,
            selectedColor: palette.primary,
            backgroundColor: palette.surface,
            labelStyle: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? palette.onPrimary : palette.textSecondary,
            ),
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (_) =>
                context.read<CategoryNetsCubit>().changeFilter(filter),
          ),
        );
      }).toList(),
    );
  }
}
