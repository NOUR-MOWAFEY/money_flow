import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/features/settings/view_model/auto_keyboard_cubit/auto_keyboard_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class AutoKeyboardPreferenceItem extends StatelessWidget {
  const AutoKeyboardPreferenceItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AutoKeyboardCubit(),
      child: BlocBuilder<AutoKeyboardCubit, bool>(
        builder: (context, isEnabled) {
          return SettingsSectionItem(
            icon: FontAwesomeIcons.keyboard,
            title: context.l10n.settingsAutoShowKeyboard,
            subtitle: isEnabled
                ? context.l10n.settingsAutoShowKeyboardOn
                : context.l10n.settingsAutoShowKeyboardOff,
            onTap: () => context.read<AutoKeyboardCubit>().toggle(),
            trailing: CustomSwitch(
              value: isEnabled,
              onChanged: (value) =>
                  context.read<AutoKeyboardCubit>().setEnabled(value),
            ),
          );
        },
      ),
    );
  }
}
