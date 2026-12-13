import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    final names = state.quickCategories
        .map((c) => context.localizedCategoryTitle(c.title))
        .join(', ');
    final modeLabel = state.pinnedMode == PinnedCategoriesMode.mostUsed
        ? l10n.mostUsedModeLabel
        : l10n.widgetManualPinLabel;

    return SettingsSection(
      title: l10n.settingsQuickCategories,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SettingsSectionItem(
            icon: FontAwesomeIcons.thumbtack,
            title: l10n.widgetCustomizeCategoriesTitle,
            subtitle: '$modeLabel: $names',
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => const PinnedCategoriesView()),
            ),
          ),
          const SizedBox(height: 6),
          CustomText(
            l10n.widgetCategoriesSharedNote,
            color: AppColors.grey,
            style: const TextStyle(fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }
}
