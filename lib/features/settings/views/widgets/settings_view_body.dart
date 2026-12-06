import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/widgets/view_header.dart';
import 'package:money_flow/features/settings/views/widgets/data_management_section.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets_section.dart';
import 'package:money_flow/features/settings/views/widgets/pinned_categories_section.dart';
import 'package:money_flow/features/settings/views/widgets/preferences_section.dart';
import 'package:money_flow/features/settings/views/widgets/security_section.dart';
import 'package:money_flow/features/settings/views/widgets/themes_section.dart';
import 'package:money_flow/features/settings/views/widgets/user_main_info.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.viewPadding,
      ),

      child: ListView(
        children: const [
          ViewHeader(title: 'Settings'),

          UserMainInfo(name: 'User'),

          SizedBox(height: AppDimensions.sectionsSpacing),

          PreferencesSection(),

          SizedBox(height: AppDimensions.sectionsSpacing),

          ThemesSection(),

          SizedBox(height: AppDimensions.sectionsSpacing),

          PinnedCategoriesSection(),

          SizedBox(height: AppDimensions.sectionsSpacing),

          HomeWidgetsSection(),

          SizedBox(height: AppDimensions.sectionsSpacing),

          SecuritySection(),

          SizedBox(height: AppDimensions.sectionsSpacing),

          DataManagementSection(),

          SizedBox(height: AppDimensions.viewBottomSpace),
        ],
      ),
    );
  }
}
