import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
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
            title: 'Auto Show Keyboard',
            subtitle: isEnabled
                ? 'Focus amount in Add Transaction'
                : 'Tap amount field manually',
            onTap: () => context.read<AutoKeyboardCubit>().toggle(),
            trailing: FlutterSwitch(
              height: 28,
              width: 54,
              toggleSize: 22,
              activeColor: Theme.of(context).primaryColor,
              inactiveColor: AppColors.black2,
              value: isEnabled,
              onToggle: (value) =>
                  context.read<AutoKeyboardCubit>().setEnabled(value),
            ),
          );
        },
      ),
    );
  }
}
