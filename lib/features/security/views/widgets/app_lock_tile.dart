import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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

    return SecuritySettingsTile(
      icon: FontAwesomeIcons.shieldHalved,
      title: 'App Lock',
      subtitle: isAppLockEnabled
          ? 'App is protected with $lengthLabel PIN'
          : 'Enable $lengthLabel PIN to secure the app',
      isActive: isAppLockEnabled,
      trailing: CustomSwitch(value: isAppLockEnabled, onChanged: onToggle),
    );
  }
}
