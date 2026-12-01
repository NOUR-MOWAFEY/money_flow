import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_state.dart';
import 'package:money_flow/features/settings/views/pinned_categories_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class PinnedCategoriesSection extends StatelessWidget {
  const PinnedCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PinnedCategoriesCubit(HiveService.instance)..load(),
      child: BlocBuilder<PinnedCategoriesCubit, PinnedCategoriesState>(
        builder: (context, state) {
          return SettingsSection(
            title: 'Pinned Categories',
            child: SettingsSectionItem(
              icon: FontAwesomeIcons.thumbtack,
              title: 'Quick Categories',
              subtitle: _buildSubtitle(state),
              onTap: () => Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(
                  builder: (_) => const PinnedCategoriesView(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _buildSubtitle(PinnedCategoriesState state) {
    if (state.mode == PinnedCategoriesMode.mostUsed) {
      final count = state.mostUsedCategories.length;
      return count == 0
          ? 'Most used (no transactions yet)'
          : 'Most used (top $count active)';
    }

    if (state.pinnedCategories.isEmpty) {
      return 'Choose up to 4 categories or use most used';
    }

    final names = state.pinnedCategories.map((c) => c.title).join(', ');
    return '${state.pinnedCount}/4 pinned: $names';
  }
}
