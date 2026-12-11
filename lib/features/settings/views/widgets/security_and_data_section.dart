import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/widgets/custom_divider.dart';
import 'package:money_flow/features/data_management/views/backup_view.dart';
import 'package:money_flow/features/data_management/views/reset_view.dart';
import 'package:money_flow/features/data_management/views/restore_view.dart';
import 'package:money_flow/features/security/views/security_settings_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class SecurityAndDataSection extends StatelessWidget {
  const SecurityAndDataSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        icon: FontAwesomeIcons.fingerprint,
        title: 'Fingerprint / PIN',
        subtitle: 'App lock, biometric and PIN settings',
        destination: const SecuritySettingsView(),
      ),
      (
        icon: FontAwesomeIcons.solidCloud,
        title: 'Backup Data',
        subtitle: 'Export JSON backup of your data',
        destination: const BackupView(),
      ),
      (
        icon: FontAwesomeIcons.rotateRight,
        title: 'Restore Data',
        subtitle: 'Restore from a JSON backup file',
        destination: const RestoreView(),
      ),
      (
        icon: FontAwesomeIcons.trash,
        title: 'Reset Data',
        subtitle: 'Permanently delete all data',
        destination: const ResetView(),
      ),
    ];

    return SettingsSection(
      title: 'Security & Data',
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const CustomDivider(),
            SettingsSectionItem(
              icon: items[i].icon,
              title: items[i].title,
              subtitle: items[i].subtitle,
              onTap: () => Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(builder: (_) => items[i].destination),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
