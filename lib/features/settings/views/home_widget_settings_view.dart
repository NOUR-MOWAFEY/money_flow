import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/home_widget_settings_view_body.dart';

class HomeWidgetSettingsView extends StatelessWidget {
  const HomeWidgetSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeWidgetSettingsCubit(),
      child: Scaffold(
        appBar: CustomAppBar(title: context.l10n.settingsQuickAddWidget),
        body: const SafeArea(
          bottom: false,
          child: HomeWidgetSettingsViewBody(),
        ),
      ),
    );
  }
}
