import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';

class ThemesResetAction extends StatelessWidget {
  const ThemesResetAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        if (state.isDefault) {
          return const SizedBox.shrink();
        }
        return IconButton(
          tooltip: context.l10n.themeResetToDefault,
          icon: const Icon(Icons.restart_alt_rounded),
          onPressed: () => context.read<ThemeCubit>().resetToDefault(),
        );
      },
    );
  }
}
