import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/themes/views/widgets/custom_theme_color_tile.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_grid.dart';
import 'package:money_flow/features/themes/views/widgets/theme_preview_card.dart';
import 'package:money_flow/features/themes/views/widgets/theme_style_grid.dart';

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
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: SizedBox(height: AppDimensions.topSpace),
              ),
              SliverToBoxAdapter(child: ThemePreviewCard(state: state)),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppDimensions.sectionsSpacing),
              ),
              SliverToBoxAdapter(
                child: CustomText(
                  context.l10n.themeAppearance,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              ThemeStyleGrid(
                selectedStyle: state.style,
                primaryColor: state.primaryColor,
                onStyleSelected: cubit.selectStyle,
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppDimensions.sectionsSpacing),
              ),
              SliverToBoxAdapter(
                child: CustomText(
                  context.l10n.themePrimaryColor,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              ThemeColorGrid(
                selectedColor: state.primaryColor,
                onColorSelected: cubit.selectColor,
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverToBoxAdapter(child: CustomThemeColorTile(state: state)),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppDimensions.viewBottomSpace),
              ),
            ],
          ),
        );
      },
    );
  }
}
