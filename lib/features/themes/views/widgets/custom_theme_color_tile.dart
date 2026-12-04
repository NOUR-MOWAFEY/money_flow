import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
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
          color: AppColors.black1,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCustom ? state.primaryColor : Colors.white10,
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
                color: isCustom ? state.primaryColor : AppColors.black2,
                border: Border.all(color: Colors.white24),
              ),
              child: const Icon(
                Icons.colorize_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    'Custom Color',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  CustomText(
                    isCustom
                        ? 'Custom color active'
                        : 'Pick any primary color from the wheel',
                    color: Colors.white54,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}
