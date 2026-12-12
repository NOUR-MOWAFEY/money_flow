import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class ReminderModeSection extends StatelessWidget {
  const ReminderModeSection({
    super.key,
    required this.mode,
  });

  final ReminderMode mode;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final description = mode == ReminderMode.auto
        ? 'Automatically spaces your chosen number of reminders across the day.'
        : 'Pick the exact reminder count (1–5) and custom times.';

    return SettingsSection(
      title: 'Reminder Mode',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomToggleSwitch<ReminderMode>(
            current: mode,
            values: ReminderMode.values,
            itemLabelBuilder: (item) => item.label,
            backgroundColor: palette.surfaceElevated,
            onChanged: context.read<NotificationSettingsCubit>().setMode,
          ),
          const SizedBox(height: 12),
          CustomText(
            description,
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
