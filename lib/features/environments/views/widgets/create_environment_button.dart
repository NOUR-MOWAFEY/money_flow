import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_button.dart';

class CreateEnvironmentButton extends StatelessWidget {
  const CreateEnvironmentButton({
    super.key,
    required this.color,
    required this.onTap,
    this.title,
  });

  final Color color;
  final VoidCallback onTap;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      title: title ?? context.l10n.homeCreateEnvironment,
      color: color,
      onTap: onTap,
    );
  }
}
