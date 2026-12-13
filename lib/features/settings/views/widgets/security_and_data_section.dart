import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    final items = [
      (
        icon: FontAwesomeIcons.fingerprint,
        title: l10n.settingsFingerprintPin,
        subtitle: l10n.settingsFingerprintPinSubtitle,
        destination: const SecuritySettingsView(),
      ),
      (
        icon: FontAwesomeIcons.solidCloud,
        title: l10n.settingsBackupData,
        subtitle: l10n.settingsBackupDataSubtitle,
        destination: const BackupView(),
      ),
      (
        icon: FontAwesomeIcons.rotateRight,
        title: l10n.settingsRestoreData,
        subtitle: l10n.settingsRestoreDataSubtitle,
        destination: const RestoreView(),
      ),
      (
        icon: FontAwesomeIcons.trash,
        title: l10n.settingsResetData,
        subtitle: l10n.settingsResetDataSubtitle,
        destination: const ResetView(),
      ),
    ];

    return SettingsSection(
      title: l10n.settingsSecurityAndData,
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
