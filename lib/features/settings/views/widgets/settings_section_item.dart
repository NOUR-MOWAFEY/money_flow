import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/widgets/custom_settings_tile.dart';

class SettingsSectionItem extends StatelessWidget {
  const SettingsSectionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final FaIconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomSettingsTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      subtitleMaxLines: 1,
      trailing: trailing,
      showChevronWhenNoTrailing: true,
      onTap: onTap,
    );
  }
}
