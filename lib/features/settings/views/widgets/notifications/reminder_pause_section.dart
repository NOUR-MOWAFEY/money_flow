import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class ReminderPauseSection extends StatelessWidget {
  const ReminderPauseSection({
    super.key,
    required this.pauseMode,
  });

  final ReminderPauseMode pauseMode;

  String get _description {
    return switch (pauseMode) {
      ReminderPauseMode.off =>
        'All scheduled reminders fire normally even after you log a transaction.',
      ReminderPauseMode.cooldown =>
        'Skips reminders scheduled within 3 hours after you log a transaction.',
      ReminderPauseMode.restOfDay =>
        'Skips all remaining reminders for the rest of today once you log.',
    };
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SettingsSection(
      title: 'Pause After Logging',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomToggleSwitch<ReminderPauseMode>(
            current: pauseMode,
            values: ReminderPauseMode.values,
            itemLabelBuilder: (mode) => mode.label,
            backgroundColor: palette.surfaceElevated,
            onChanged: context.read<NotificationSettingsCubit>().setPauseMode,
          ),
          const SizedBox(height: 12),
          CustomText(
            _description,
            color: palette.textMuted,
            style: TextStyle(
              fontSize: 12,
              color: palette.textMuted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
