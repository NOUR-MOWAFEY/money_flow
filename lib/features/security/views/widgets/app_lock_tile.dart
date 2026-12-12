import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/views/widgets/security_settings_tile.dart';

class AppLockTile extends StatelessWidget {
  const AppLockTile({
    super.key,
    required this.isAppLockEnabled,
    required this.onToggle,
  });

  final bool isAppLockEnabled;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return SecuritySettingsTile(
      icon: FontAwesomeIcons.shieldHalved,
      title: 'App Lock',
      subtitle: isAppLockEnabled
          ? 'App is protected with ${SecurityConstants.pinLengthLabel} PIN'
          : 'Enable ${SecurityConstants.pinLengthLabel} PIN to secure the app',
      isActive: isAppLockEnabled,
      trailing: CustomSwitch(value: isAppLockEnabled, onChanged: onToggle),
    );
  }
}
