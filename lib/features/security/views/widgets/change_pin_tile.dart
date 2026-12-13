import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/views/widgets/security_settings_tile.dart';

class ChangePinTile extends StatelessWidget {
  const ChangePinTile({
    super.key,
    required this.isAppLockEnabled,
    required this.hasPin,
    required this.pinLength,
    required this.onTap,
  });

  final bool isAppLockEnabled;
  final bool hasPin;
  final int pinLength;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = isAppLockEnabled && hasPin;
    final lengthLabel = SecurityConstants.pinLengthLabel(pinLength);
    final l10n = context.l10n;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return SecuritySettingsTile(
      icon: FontAwesomeIcons.key,
      title: l10n.secChangePin,
      subtitle: isEnabled
          ? l10n.secChangePinActive(lengthLabel)
          : l10n.secChangePinInactive,
      isEnabled: isEnabled,
      onTap: onTap,
      trailing: Padding(
        padding: const EdgeInsetsDirectional.only(end: 4),
        child: FaIcon(
          isRtl ? FontAwesomeIcons.chevronLeft : FontAwesomeIcons.chevronRight,
          size: 16,
          color: AppColors.grey,
        ),
      ),
    );
  }
}
