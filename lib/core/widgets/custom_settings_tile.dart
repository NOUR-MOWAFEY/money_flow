import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CustomSettingsTile extends StatelessWidget {
  const CustomSettingsTile({
    super.key,
    required this.icon,
    this.iconSize = 20,
    required this.title,
    required this.subtitle,
    this.titleStyle = const TextStyle(fontWeight: FontWeight.bold),
    this.subtitleMaxLines,
    this.iconSpacing = 12,
    this.trailing,
    this.showChevronWhenNoTrailing = false,
    this.wrapInCard = false,
    this.isActive = false,
    this.isEnabled = true,
    this.onTap,
  });

  final FaIconData icon;
  final double iconSize;
  final String title;
  final String subtitle;
  final TextStyle titleStyle;
  final int? subtitleMaxLines;
  final double iconSpacing;
  final Widget? trailing;
  final bool showChevronWhenNoTrailing;
  final bool wrapInCard;
  final bool isActive;
  final bool isEnabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: AppColors.black2,
          child: FaIcon(icon, color: AppColors.icon, size: iconSize),
        ),
        SizedBox(width: iconSpacing),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(title, style: titleStyle),
              SizedBox(height: wrapInCard ? 4 : 2),
              CustomText(
                subtitle,
                color: AppColors.grey,
                maxLines: subtitleMaxLines,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          SizedBox(width: wrapInCard ? 8 : 4),
          trailing!,
        ] else if (showChevronWhenNoTrailing) ...[
          const SizedBox(width: 4),
          const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
          const SizedBox(width: 12),
        ],
      ],
    );

    if (!wrapInCard) {
      return InkWell(
        onTap: isEnabled ? onTap : null,
        borderRadius: BorderRadius.circular(20),
        child: isEnabled ? row : Opacity(opacity: 0.45, child: row),
      );
    }

    final container = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.black1,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive
              ? Theme.of(context).primaryColor.withAlpha(40)
              : Colors.white.withAlpha(10),
          width: 1.5,
        ),
      ),
      child: row,
    );

    final interactive = (onTap != null && isEnabled)
        ? Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onTap,
              child: container,
            ),
          )
        : container;

    return isEnabled ? interactive : Opacity(opacity: 0.45, child: interactive);
  }
}
