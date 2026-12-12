import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/security/view_model/pin_input_controller.dart';
import 'package:money_flow/features/security/views/widgets/lock_keypad.dart';
import 'package:money_flow/features/security/views/widgets/pin_status_display.dart';

/// Shared vertical layout for PIN entry screens ([LockView] and [PinView]).
class PinPadViewBody extends StatelessWidget {
  const PinPadViewBody({
    super.key,
    required this.controller,
    required this.header,
    this.biometricEnabled = false,
    this.onBiometric,
  });

  final PinInputController controller;
  final Widget header;
  final bool biometricEnabled;
  final VoidCallback? onBiometric;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.viewPadding,
            ),
            child: Column(
              children: [
                const Spacer(flex: 3),
                header,
                const SizedBox(height: 16),
                PinStatusDisplay(controller: controller),
                const Spacer(flex: 2),
                LockKeypad(
                  biometricEnabled: biometricEnabled,
                  onDigit: controller.onDigit,
                  onBackspace: controller.onBackspace,
                  onClear: controller.onClear,
                  onBiometric: onBiometric ?? () {},
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
