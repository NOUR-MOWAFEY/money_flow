import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/view_model/locale_cubit/locale_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

/// Settings tile for selecting the application's display language.
class LanguageSettingsItem extends StatelessWidget {
  const LanguageSettingsItem({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasCubit = _maybeReadCubit(context) != null;

    if (!hasCubit) {
      final current = HiveService.instance.userStorage.appLanguage;
      return SettingsSectionItem(
        icon: FontAwesomeIcons.language,
        title: l10n.settingsLanguage,
        subtitle: current.localizedLabel(l10n),
        onTap: () => _showLanguageSheet(context, current, null),
      );
    }

    return BlocBuilder<LocaleCubit, AppLanguage>(
      builder: (context, currentLanguage) {
        return SettingsSectionItem(
          icon: FontAwesomeIcons.language,
          title: l10n.settingsLanguage,
          subtitle: currentLanguage.localizedLabel(l10n),
          onTap: () => _showLanguageSheet(
            context,
            currentLanguage,
            context.read<LocaleCubit>(),
          ),
        );
      },
    );
  }

  LocaleCubit? _maybeReadCubit(BuildContext context) {
    try {
      return context.read<LocaleCubit>();
    } on ProviderNotFoundException {
      return null;
    }
  }

  void _showLanguageSheet(
    BuildContext context,
    AppLanguage currentLanguage,
    LocaleCubit? localeCubit,
  ) {
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return _LanguagePickerSheet(
          currentLanguage: currentLanguage,
          onSelected: (selected) async {
            Navigator.of(sheetContext).pop();
            if (localeCubit != null) {
              await localeCubit.setLanguage(selected);
            } else {
              await HiveService.instance.userStorage.setAppLanguage(selected);
            }
          },
        );
      },
    );
  }
}

class _LanguagePickerSheet extends StatelessWidget {
  const _LanguagePickerSheet({
    required this.currentLanguage,
    required this.onSelected,
  });

  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              l10n.settingsLanguage,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            for (final option in AppLanguage.values)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                title: CustomText(
                  option.localizedLabel(l10n),
                  style: TextStyle(
                    fontWeight: option == currentLanguage
                        ? FontWeight.bold
                        : FontWeight.w500,
                  ),
                ),
                subtitle: CustomText(
                  option.localizedSubtitle(l10n),
                  color: palette.textMuted,
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: option == currentLanguage
                    ? Icon(Icons.check_rounded, color: palette.primary)
                    : null,
                onTap: () => onSelected(option),
              ),
          ],
        ),
      ),
    );
  }
}
