import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/notifications/notification_settings_view_body.dart';

class NotificationSettingsView extends StatelessWidget {
  const NotificationSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationSettingsCubit(),
      child: Scaffold(
        appBar: CustomAppBar(title: context.l10n.settingsDailyReminders),
        body: const SafeArea(
          bottom: false,
          child: NotificationSettingsViewBody(),
        ),
      ),
    );
  }
}
