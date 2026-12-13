import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/views/notification_settings_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class ReminderPreferenceItem extends StatefulWidget {
  const ReminderPreferenceItem({super.key});

  @override
  State<ReminderPreferenceItem> createState() => _ReminderPreferenceItemState();
}

class _ReminderPreferenceItemState extends State<ReminderPreferenceItem> {
  late final Stream<BoxEvent> _reminderStream;

  @override
  void initState() {
    super.initState();
    _reminderStream = HiveService.instance.userStorage.watchReminderSettings();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _reminderStream,
      builder: (context, _) {
        final settings = HiveService.instance.userStorage.getReminderSettings();
        final l10n = context.l10n;
        final modeLabel = settings.mode == ReminderMode.auto
            ? l10n.reminderModeAuto
            : l10n.reminderModeManual;
        final summary = settings.isEnabled
            ? l10n.reminderSummaryActive(modeLabel, settings.activeCount)
            : l10n.reminderSummaryOff;

        return SettingsSectionItem(
          icon: FontAwesomeIcons.bell,
          title: l10n.settingsDailyReminders,
          subtitle: summary,
          onTap: () => Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute(
              builder: (_) => const NotificationSettingsView(),
            ),
          ),
        );
      },
    );
  }
}
