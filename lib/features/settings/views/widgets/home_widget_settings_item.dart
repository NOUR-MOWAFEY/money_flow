import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_cubit.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_state.dart';
import 'package:money_flow/features/settings/views/home_widget_settings_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class HomeWidgetSettingsItem extends StatelessWidget {
  const HomeWidgetSettingsItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeWidgetSettingsCubit(),
      child: BlocBuilder<HomeWidgetSettingsCubit, HomeWidgetSettingsState>(
        builder: (context, state) {
          final amounts = state.settings.normalizedAmounts
              .map(HomeWidgetSettings.formatChipAmount)
              .join(', ');

          return SettingsSectionItem(
            icon: FontAwesomeIcons.tableCellsLarge,
            title: context.l10n.settingsQuickAddWidget,
            subtitle: context.l10n.settingsQuickAddWidgetSubtitle(
              amounts,
              context.localizedCurrency(state.currency),
            ),
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => const HomeWidgetSettingsView()),
            ),
          );
        },
      ),
    );
  }
}
