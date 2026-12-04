import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/themes/views/widgets/custom_theme_color_tile.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_grid.dart';
import 'package:money_flow/features/themes/views/widgets/theme_preview_card.dart';

class ThemesViewBody extends StatelessWidget {
  const ThemesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final cubit = context.read<ThemeCubit>();

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          child: ListView(
            children: [
              const SizedBox(height: AppDimensions.topSpace),
              ThemePreviewCard(state: state),
              const SizedBox(height: AppDimensions.sectionsSpacing),
              const CustomText(
                'Primary Color',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ThemeColorGrid(
                selectedColor: state.primaryColor,
                onColorSelected: cubit.selectColor,
              ),
              const SizedBox(height: 12),
              CustomThemeColorTile(state: state),
              const SizedBox(height: AppDimensions.viewBottomSpace),
            ],
          ),
        );
      },
    );
  }
}
