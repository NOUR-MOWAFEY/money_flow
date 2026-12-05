import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/security/view_model/pin_screen_controller.dart';
import 'package:money_flow/features/security/views/widgets/lock_header.dart';
import 'package:money_flow/features/security/views/widgets/lock_keypad.dart';
import 'package:money_flow/features/security/views/widgets/lock_pin_dots.dart';
import 'package:money_flow/features/security/views/widgets/pin_error_message.dart';

class PinScreenBody extends StatelessWidget {
  const PinScreenBody({super.key, required this.controller});

  final PinScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.viewPadding,
      ),
      child: Column(
        children: [
          const Spacer(flex: 3),

          ListenableBuilder(
            listenable: controller,
            builder: (context, _) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LockHeader(
                  icon: controller.stepIcon,
                  title: controller.stepTitle,
                  subtitle: controller.stepSubtitle,
                ),

                const SizedBox(height: 16),

                LockPinDots(
                  pinLength: controller.pinLength,
                  filledCount: controller.enteredPin.length,
                  isError: controller.errorMessage.isNotEmpty,
                  shakeAnimation: controller.shakeAnimation,
                ),

                PinErrorMessage(message: controller.errorMessage),
              ],
            ),
          ),

          const Spacer(flex: 2),

          LockKeypad(
            biometricEnabled: false,
            onDigit: controller.onDigit,
            onBackspace: controller.onBackspace,
            onClear: controller.onClear,
            onBiometric: () {},
          ),

          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
