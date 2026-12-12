import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_section_header.dart';
import 'package:money_flow/features/security/view_model/security_settings_actions.dart';
import 'package:money_flow/features/security/view_model/security_settings_cubit/security_settings_state.dart';
import 'package:money_flow/features/security/views/widgets/change_pin_tile.dart';

class SecurityPinSection extends StatelessWidget {
  const SecurityPinSection({super.key, required this.state});

  final SecuritySettingsState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomSectionHeader(title: 'PIN Management', isSmall: true),
        const SizedBox(height: 12),
        ChangePinTile(
          isAppLockEnabled: state.isAppLockEnabled,
          hasPin: state.hasPin,
          onTap: () => SecuritySettingsActions.handleChangePin(context),
        ),
      ],
    );
  }
}
