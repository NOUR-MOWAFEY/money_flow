import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/home_widget_settings_view_body.dart';

class HomeWidgetSettingsView extends StatelessWidget {
  const HomeWidgetSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeWidgetSettingsCubit(),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'Quick Add Widget'),
        body: SafeArea(
          bottom: false,
          child: HomeWidgetSettingsViewBody(),
        ),
      ),
    );
  }
}
