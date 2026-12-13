import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class DailyRemindersSection extends StatelessWidget {
  const DailyRemindersSection({
    super.key,
    required this.settings,
  });

  final ReminderSettings settings;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationSettingsCubit>();
    final l10n = context.l10n;

    return SettingsSection(
      title: l10n.settingsDailyReminders,
      child: SettingsSectionItem(
        icon: FontAwesomeIcons.bell,
        title: l10n.reminderTransactionReminders,
        subtitle: settings.localizedSummaryText(l10n),
        onTap: () => cubit.setEnabled(!settings.isEnabled),
        trailing: CustomSwitch(
          value: settings.isEnabled,
          onChanged: cubit.setEnabled,
        ),
      ),
    );
  }
}
