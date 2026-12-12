import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    this.icon = Icons.info_outline_rounded,
    required this.title,
    required this.description,
    this.accentColor,
    this.iconSize = 20,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color? accentColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = accentColor ?? Theme.of(context).primaryColor;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: effectiveColor.withAlpha(40),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: effectiveColor.withAlpha(40), width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: effectiveColor, size: iconSize),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: context.palette.text,
                  ),
                ),

                const SizedBox(height: 4),

                CustomText(
                  description,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                    color: effectiveColor.withAlpha(180),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
