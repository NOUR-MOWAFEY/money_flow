import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_divider.dart';
import 'package:money_flow/features/settings/views/widgets/home_widget_settings_item.dart';
import 'package:money_flow/features/settings/views/widgets/pinned_categories_settings_item.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/themes_settings_item.dart';

class PersonalizationSection extends StatelessWidget {
  const PersonalizationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsSection(
      title: 'Personalization',
      child: Column(
        children: [
          ThemesSettingsItem(),
          CustomDivider(),
          PinnedCategoriesSettingsItem(),
          CustomDivider(),
          HomeWidgetSettingsItem(),
        ],
      ),
    );
  }
}
