import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';

class ThemeColorPickerFooter extends StatelessWidget {
  const ThemeColorPickerFooter({super.key, required this.rawColor});

  final Color rawColor;

  @override
  Widget build(BuildContext context) {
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
                  border: Border.all(color: Colors.white24),
                ),
              ),
              const SizedBox(width: 8),
              const CustomText(
                'Darkened for button contrast',
                color: Colors.white60,
                style: TextStyle(fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: CustomButton(
                title: 'Cancel',
                height: 44,
                color: AppColors.black1,
                onTap: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomButton(
                title: 'Apply',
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
