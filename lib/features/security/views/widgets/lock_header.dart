import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/security/data/security_constants.dart';

/// Header shown at the top of lock and PIN screens: icon, title, and subtitle.
class LockHeader extends StatelessWidget {
  const LockHeader({
    super.key,
    this.icon = FontAwesomeIcons.lock,
    this.title,
    this.subtitle,
  });

  final FaIconData icon;
  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final l10n = context.l10n;
    final defaultSubtitle = l10n.secEnterPinAccess(
      SecurityConstants.pinLengthLabel(SecurityConstants.defaultPinLength),
    );

    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: primaryColor.withAlpha(30),
            border: Border.all(color: primaryColor.withAlpha(80), width: 1.5),
          ),
          child: Center(child: FaIcon(icon, color: primaryColor, size: 28)),
        ),
        const SizedBox(height: 20),
        CustomText(
          title ?? l10n.secWelcomeBack,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        CustomText(
          subtitle ?? defaultSubtitle,
          textAlign: TextAlign.center,
          color: AppColors.grey,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}
