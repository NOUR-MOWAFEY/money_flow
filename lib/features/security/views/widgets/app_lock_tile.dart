import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/views/widgets/security_settings_tile.dart';

class AppLockTile extends StatelessWidget {
  const AppLockTile({
    super.key,
    required this.isAppLockEnabled,
    required this.pinLength,
    required this.onToggle,
  });

  final bool isAppLockEnabled;
  final int pinLength;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final lengthLabel = SecurityConstants.pinLengthLabel(pinLength);
    final l10n = context.l10n;

    return SecuritySettingsTile(
      icon: FontAwesomeIcons.shieldHalved,
      title: l10n.secAppLock,
      subtitle: isAppLockEnabled
          ? l10n.secAppLockActive(lengthLabel)
          : l10n.secAppLockInactive(lengthLabel),
      isActive: isAppLockEnabled,
      trailing: CustomSwitch(value: isAppLockEnabled, onChanged: onToggle),
    );
  }
}
