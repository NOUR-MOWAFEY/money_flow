import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_layout.dart';

/// Selectable icon tile rendered inside the category icon picker grid.
class PickIconItem extends StatelessWidget {
  const PickIconItem({
    super.key,
    required this.item,
    required this.isSelected,
    required this.metrics,
    required this.onTap,
  });

  final CategoryIcon item;
  final bool isSelected;
  final IconTileMetrics metrics;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final primaryColor = palette.primary;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: double.infinity,
        padding: EdgeInsets.all(metrics.padding),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryColor.withValues(alpha: .4)
              : palette.surface,
          border: Border.all(
            color: isSelected ? primaryColor : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(metrics.borderRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: metrics.iconSize),
            SizedBox(height: metrics.spacing),
            _PickIconLabel(
              name: item.localizedName(context.l10n),
              fontSize: metrics.fontSize,
            ),
          ],
        ),
      ),
    );
  }
}

class _PickIconLabel extends StatelessWidget {
  const _PickIconLabel({required this.name, required this.fontSize});

  final String name;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final isSingleWord = !name.trim().contains(' ');

    return Flexible(
      child: AutoSizeText(
        name,
        maxLines: isSingleWord ? 1 : 2,
        minFontSize: 8,
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
      ),
    );
  }
}
