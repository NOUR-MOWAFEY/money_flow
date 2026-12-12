import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class PinnedModeSection extends StatelessWidget {
  const PinnedModeSection({super.key, required this.mode});

  final PinnedCategoriesMode mode;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final description = mode == PinnedCategoriesMode.mostUsed
        ? 'Automatically shows your top 4 most frequently used categories when adding a transaction.'
        : 'Manually pick up to 4 categories to pin under the category field when adding a transaction.';

    return SettingsSection(
      title: 'Quick Selection Mode',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomToggleSwitch<PinnedCategoriesMode>(
            current: mode,
            values: PinnedCategoriesMode.values,
            itemLabelBuilder: (item) => item.label,
            backgroundColor: palette.surfaceElevated,
            onChanged: (selected) {
              context.read<PinnedCategoriesCubit>().setMode(selected);
            },
          ),

          const SizedBox(height: 12),

          CustomText(
            description,
            color: palette.textMuted,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
          ),

          const SizedBox(height: AppDimensions.topSpace / 4),
        ],
      ),
    );
  }
}
