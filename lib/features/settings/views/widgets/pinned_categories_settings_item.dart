import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_state.dart';
import 'package:money_flow/features/settings/views/pinned_categories_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class PinnedCategoriesSettingsItem extends StatelessWidget {
  const PinnedCategoriesSettingsItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PinnedCategoriesCubit(HiveService.instance)..load(),
      child: BlocBuilder<PinnedCategoriesCubit, PinnedCategoriesState>(
        builder: (context, state) {
          return SettingsSectionItem(
            icon: FontAwesomeIcons.thumbtack,
            title: context.l10n.settingsQuickCategories,
            subtitle: _buildSubtitle(context, state),
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => const PinnedCategoriesView()),
            ),
          );
        },
      ),
    );
  }

  String _buildSubtitle(BuildContext context, PinnedCategoriesState state) {
    final l10n = context.l10n;
    if (state.mode == PinnedCategoriesMode.mostUsed) {
      final count = state.mostUsedCategories.length;
      return count == 0
          ? l10n.settingsQuickCategoriesMostUsedEmpty
          : l10n.settingsQuickCategoriesMostUsedActive(count);
    }

    if (state.pinnedCategories.isEmpty) {
      return l10n.settingsQuickCategoriesEmpty;
    }

    final names = state.pinnedCategories
        .map((c) => context.localizedCategoryTitle(c.title))
        .join(', ');
    return l10n.settingsQuickCategoriesPinned(state.pinnedCount, names);
  }
}
