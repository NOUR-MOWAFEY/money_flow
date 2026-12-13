import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_section_header.dart';
import 'package:money_flow/features/security/view_model/security_settings_actions.dart';
import 'package:money_flow/features/security/view_model/security_settings_cubit/security_settings_state.dart';
import 'package:money_flow/features/security/views/widgets/change_pin_tile.dart';
import 'package:money_flow/features/security/views/widgets/pin_length_tile.dart';

class SecurityPinSection extends StatelessWidget {
  const SecurityPinSection({super.key, required this.state});

  final SecuritySettingsState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSectionHeader(
          title: context.l10n.secPinManagement,
          isSmall: true,
        ),
        const SizedBox(height: 12),
        PinLengthTile(
          pinLength: state.pinLength,
          isAppLockEnabled: state.isAppLockEnabled,
          onChanged: (length) =>
              SecuritySettingsActions.handlePinLengthChange(context, length),
        ),
        const SizedBox(height: 16),
        ChangePinTile(
          isAppLockEnabled: state.isAppLockEnabled,
          hasPin: state.hasPin,
          pinLength: state.pinLength,
          onTap: () => SecuritySettingsActions.handleChangePin(context),
        ),
      ],
    );
  }
}
