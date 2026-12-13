import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/animations/dialog_open_animation.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_picker_dialog.dart';

class CustomThemeColorTile extends StatelessWidget {
  const CustomThemeColorTile({super.key, required this.state});

  final ThemeState state;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final isCustom = state.isCustom;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        final cubit = context.read<ThemeCubit>();
        showDialog(
          context: context,
          builder: (_) => BlocProvider.value(
            value: cubit,
            child: DialogOpenAnimation(
              child: ThemeColorPickerDialog(initialColor: state.primaryColor),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCustom ? state.primaryColor : palette.subtleBorder,
            width: isCustom ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCustom ? state.primaryColor : palette.surfaceElevated,
                border: Border.all(color: palette.subtleBorder),
              ),
              child: Icon(
                Icons.colorize_rounded,
                size: 18,
                color: isCustom ? palette.onPrimary : palette.icon,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    l10n.themeCustomColor,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  CustomText(
                    isCustom
                        ? l10n.themeCustomColorActive
                        : l10n.themeCustomColorPick,
                    color: palette.textMuted,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: palette.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
