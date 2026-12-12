import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_state.dart';
import 'package:money_flow/features/settings/views/widgets/notifications/daily_reminders_section.dart';
import 'package:money_flow/features/settings/views/widgets/notifications/reminder_mode_section.dart';
import 'package:money_flow/features/settings/views/widgets/notifications/reminder_pause_section.dart';
import 'package:money_flow/features/settings/views/widgets/notifications/reminder_schedule_section.dart';

class NotificationSettingsViewBody extends StatelessWidget {
  const NotificationSettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationSettingsCubit, NotificationSettingsState>(
      listener: (context, state) {
        final message = state.infoMessage;
        if (message != null) {
          ShowToastification.warning(context, message);
          context.read<NotificationSettingsCubit>().clearMessage();
        }
      },
      builder: (context, state) {
        final settings = state.settings;

        return ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
            vertical: 16,
          ),
          children: [
            DailyRemindersSection(settings: settings),
            if (settings.isEnabled) ...[
              const SizedBox(height: 20),
              ReminderModeSection(mode: settings.mode),
              const SizedBox(height: 20),
              ReminderScheduleSection(settings: settings),
              const SizedBox(height: 20),
              ReminderPauseSection(pauseMode: settings.pauseMode),
            ],
            const SizedBox(height: AppDimensions.viewBottomSpace),
          ],
        );
      },
    );
  }
}
