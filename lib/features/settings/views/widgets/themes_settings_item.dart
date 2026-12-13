import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/themes/views/themes_view.dart';

class ThemesSettingsItem extends StatelessWidget {
  const ThemesSettingsItem({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final l10n = context.l10n;
        final styleLabel = state.style.localizedLabel(l10n);
        final colorLabel = ThemePresets.localizedLabelForColor(
          state.primaryColor,
          l10n,
        );
        return SettingsSectionItem(
          icon: FontAwesomeIcons.palette,
          title: l10n.settingsThemes,
          subtitle: '$styleLabel · $colorLabel',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: state.primaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.subtleBorder),
                ),
              ),
              const SizedBox(width: 10),
              FaIcon(
                isRtl
                    ? FontAwesomeIcons.chevronLeft
                    : FontAwesomeIcons.chevronRight,
                size: 16,
                color: context.palette.iconMuted,
              ),
              const SizedBox(width: 12),
            ],
          ),
          onTap: () => Navigator.of(
            context,
            rootNavigator: true,
          ).push(MaterialPageRoute(builder: (_) => const ThemesView())),
        );
      },
    );
  }
}
