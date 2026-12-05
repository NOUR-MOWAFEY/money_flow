import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/features/security/views/widgets/security_settings_tile.dart';

class BiometricTile extends StatelessWidget {
  const BiometricTile({
    super.key,
    required this.isAppLockEnabled,
    required this.isBiometricSupported,
    required this.isBiometricEnabled,
    required this.onToggle,
  });

  final bool isAppLockEnabled;
  final bool isBiometricSupported;
  final bool isBiometricEnabled;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = isAppLockEnabled && isBiometricSupported;

    return SecuritySettingsTile(
      icon: FontAwesomeIcons.fingerprint,
      iconSize: 20,
      title: 'Fingerprint / Biometrics',
      subtitle: !isBiometricSupported
          ? 'Biometrics not supported on this device'
          : !isAppLockEnabled
          ? 'Enable App Lock first'
          : 'Unlock using Fingerprint or Face ID',
      isActive: isBiometricEnabled && isAppLockEnabled,
      isEnabled: isEnabled,
      trailing: CustomSwitch(
        disabled: !isEnabled,
        value: isBiometricEnabled && isAppLockEnabled,
        onChanged: onToggle,
      ),
    );
  }
}
