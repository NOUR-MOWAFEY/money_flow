import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_state.dart';
import 'package:money_flow/features/settings/views/pinned_categories_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class WidgetCategoriesLinkSection extends StatelessWidget {
  const WidgetCategoriesLinkSection({super.key, required this.state});

  final HomeWidgetSettingsState state;

  @override
  Widget build(BuildContext context) {
    final names = state.quickCategories.map((c) => c.title).join(', ');
    final modeLabel = state.pinnedMode == PinnedCategoriesMode.mostUsed
        ? 'Most Used'
        : 'Manual Pin';

    return SettingsSection(
      title: 'Quick Categories',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SettingsSectionItem(
            icon: FontAwesomeIcons.thumbtack,
            title: 'Customize 4 Categories',
            subtitle: '$modeLabel: $names',
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => const PinnedCategoriesView()),
            ),
          ),
          const SizedBox(height: 6),
          const CustomText(
            'Uses the same 4 pinned or most-used categories shown in Add Transaction.',
            color: AppColors.grey,
            style: TextStyle(fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }
}
