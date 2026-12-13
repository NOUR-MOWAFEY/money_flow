import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/view_header.dart';
import 'package:money_flow/features/settings/views/widgets/personalization_section.dart';
import 'package:money_flow/features/settings/views/widgets/preferences_section.dart';
import 'package:money_flow/features/settings/views/widgets/security_and_data_section.dart';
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
        children: [
          ViewHeader(title: context.l10n.settingsTitle),

          const UserMainInfo(),

          const SizedBox(height: AppDimensions.sectionsSpacing),

          const PreferencesSection(),

          const SizedBox(height: AppDimensions.sectionsSpacing),

          const PersonalizationSection(),

          const SizedBox(height: AppDimensions.sectionsSpacing),

          const SecurityAndDataSection(),

          const SizedBox(height: AppDimensions.viewBottomSpace),
        ],
      ),
    );
  }
}
