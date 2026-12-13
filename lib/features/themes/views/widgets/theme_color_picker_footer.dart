import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';

class ThemeColorPickerFooter extends StatelessWidget {
  const ThemeColorPickerFooter({super.key, required this.rawColor});

  final Color rawColor;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final effectiveColor = ThemeColorHelper.normalizeForDarkTheme(rawColor);
    final wasAdjusted = ThemeColorHelper.wasAdjustedForDarkTheme(
      rawColor,
      effectiveColor,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (wasAdjusted) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: effectiveColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.subtleBorder),
                ),
              ),
              const SizedBox(width: 8),
              CustomText(
                context.l10n.themeDarkenedContrast,
                color: palette.textMuted,
                style: const TextStyle(fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: CustomButton(
                title: context.l10n.commonCancel,
                height: 44,
                color: palette.surface,
                textColor: palette.text,
                onTap: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomButton(
                title: context.l10n.themeApply,
                height: 44,
                color: effectiveColor,
                textColor: Colors.white,
                onTap: () {
                  context.read<ThemeCubit>().selectColor(effectiveColor);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
