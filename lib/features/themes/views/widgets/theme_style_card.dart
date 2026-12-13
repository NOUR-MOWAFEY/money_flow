import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';

/// Selectable card displaying a mini visual preview of an [AppThemeStyle].
class ThemeStyleCard extends StatelessWidget {
  const ThemeStyleCard({
    super.key,
    required this.style,
    required this.primaryColor,
    required this.isSelected,
    required this.onTap,
  });

  final AppThemeStyle style;
  final Color primaryColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activePalette = context.palette;
    final samplePalette = AppPalette.from(
      style: style,
      primaryColor: primaryColor,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: activePalette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? activePalette.primary
                : activePalette.subtleBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            _StylePreviewBadge(
              samplePalette: samplePalette,
              isSelected: isSelected,
              activePrimary: activePalette.primary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: CustomText(
                          style.localizedLabel(context.l10n),
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (style.isDefault) ...[
                        const SizedBox(width: 4),
                        CustomText(
                          context.l10n.themeDefaultTag,
                          color: activePalette.textMuted,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  CustomText(
                    style.localizedSubtitle(context.l10n),
                    maxLines: 1,
                    color: activePalette.textMuted,
                    style: const TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StylePreviewBadge extends StatelessWidget {
  const _StylePreviewBadge({
    required this.samplePalette,
    required this.isSelected,
    required this.activePrimary,
  });

  final AppPalette samplePalette;
  final bool isSelected;
  final Color activePrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: samplePalette.bg,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: isSelected ? activePrimary : samplePalette.subtleBorder,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 11,
            width: double.infinity,
            decoration: BoxDecoration(
              color: samplePalette.surface,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: samplePalette.subtleBorder,
                width: 0.6,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 13,
                height: 4,
                decoration: BoxDecoration(
                  color: samplePalette.text.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: samplePalette.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
