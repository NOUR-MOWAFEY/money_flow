import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/l10n/app_localizations.dart';

class ReminderPauseSection extends StatelessWidget {
  const ReminderPauseSection({
    super.key,
    required this.pauseMode,
  });

  final ReminderPauseMode pauseMode;

  String _description(AppLocalizations l10n) {
    return switch (pauseMode) {
      ReminderPauseMode.off => l10n.reminderPauseOffDesc,
      ReminderPauseMode.cooldown => l10n.reminderPauseCooldownDesc,
      ReminderPauseMode.restOfDay => l10n.reminderPauseAllDayDesc,
    };
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return SettingsSection(
      title: l10n.reminderPauseSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomToggleSwitch<ReminderPauseMode>(
            current: pauseMode,
            values: ReminderPauseMode.values,
            itemLabelBuilder: (mode) => mode.localizedLabel(l10n),
            backgroundColor: palette.surfaceElevated,
            onChanged: context.read<NotificationSettingsCubit>().setPauseMode,
          ),
          const SizedBox(height: 12),
          CustomText(
            _description(l10n),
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
