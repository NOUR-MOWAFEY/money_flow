import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/widgets/custom_settings_tile.dart';

class SecuritySettingsTile extends StatelessWidget {
  const SecuritySettingsTile({
    super.key,
    required this.icon,
    this.iconSize = 18,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.isActive = false,
    this.isEnabled = true,
    this.onTap,
  });

  final FaIconData icon;
  final double iconSize;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final bool isActive;
  final bool isEnabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomSettingsTile(
      icon: icon,
      iconSize: iconSize,
      title: title,
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
      subtitle: subtitle,
      iconSpacing: 14,
      trailing: trailing,
      wrapInCard: true,
      isActive: isActive,
      isEnabled: isEnabled,
      onTap: onTap,
    );
  }
}
