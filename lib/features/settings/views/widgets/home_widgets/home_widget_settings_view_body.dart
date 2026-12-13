import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_cubit.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_state.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/home_widget_preview_section.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/widget_categories_link_section.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/widget_quick_amounts_section.dart';

class HomeWidgetSettingsViewBody extends StatelessWidget {
  const HomeWidgetSettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeWidgetSettingsCubit, HomeWidgetSettingsState>(
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          children: [
            const SizedBox(height: AppDimensions.topSpace),
            HomeWidgetPreviewSection(state: state),
            const SizedBox(height: AppDimensions.sectionsSpacing),
            WidgetCategoriesLinkSection(state: state),
            const SizedBox(height: AppDimensions.sectionsSpacing),
            WidgetQuickAmountsSection(
              settings: state.settings,
              currency: context.localizedCurrency(state.currency),
            ),
            const SizedBox(height: AppDimensions.viewBottomSpace),
          ],
        );
      },
    );
  }
}
